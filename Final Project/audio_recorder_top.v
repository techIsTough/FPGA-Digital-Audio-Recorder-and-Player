`timescale 1ns / 1ps

module audio_recorder_top (
    // Board signals
    input clk,               // 100 MHz crystal oscillator (UCF: D11)
    input reset,             // Active-low push button    (UCF: E6)

    // Serial terminal 9600 baud
    output rs232_tx,          // UCF: AB7
    input rs232_rx,          // UCF: AA8

    // User I/O
    input [3:0] buttons,           // Push buttons, active-low (UCF: V5,U4,V3,P4)
    input [3:0] sw,                // Slide switches (UCF: P8,P5,P6,R4)
    input [7:0] dip_sw,            // DIP switches (UCF: G6..D3)
    output [7:0] leds,

    // SSM2603 Audio CODEC (pin names ned to match UCF and audio_codec.v exactly)
    inout AUD_ADCLRCK,       // ADC LR clock
    input AUD_ADCDAT,        // ADC serial data
    inout AUD_DACLRCK,       // DAC LR clock
    output AUD_DACDAT,        // DAC serial data
    output AUD_XCK,           // CODEC master clock (11.2896 MHz)
    inout AUD_BCLK,          // Bit clock
    output AUD_I2C_SCLK,      // I2C clock
    inout AUD_I2C_SDAT,      // I2C data
    output AUD_MUTE,          // Active-low mute (held high = not muted)

    // DDR2 RAM physical pins (names must match ram_interface_wrapper and UCF)
    output hw_ram_rasn,
    output hw_ram_casn,
    output hw_ram_wen,
    output [2:0] hw_ram_ba,
    output hw_ram_udqs_p,
    output hw_ram_udqs_n,
    output hw_ram_ldqs_p,
    output hw_ram_ldqs_n,
    output hw_ram_udm,
    output hw_ram_ldm,
    output hw_ram_ck,
    output hw_ram_ckn,
    output hw_ram_cke,
    output hw_ram_odt,
    output [12:0] hw_ram_ad,
    inout [15:0] hw_ram_dq,
    inout hw_rzq_pin,
    inout hw_zio_pin
);

    // Reset conditioning
    // Board button is active-low. All submodules expect active-high reset.
    wire rst = ~reset;

    // Clock signals
    wire sys_clk;           // 37.5 MHz from RAM wrapper clkout (feedback + FSM)
    wire clk_100_audio;     // 100 MHz output 1 of clk_wiz_100 -> audio PLL input
    wire clk_100_pb;        // 100 MHz output 2 of clk_wiz_100 -> PicoBlaze + UART
    wire main_clk;          // 50 MHz from clk_wiz_v3_6 -> i2c_av_config
    wire audio_clk;         // 11.2896 MHz from clk_wiz_v3_6 -> audio_codec + AUD_XCK
    wire pll_locked;        // Audio PLL lock status

    clk_wiz_100 u_clk100 (
        .CLK_IN1  (sys_clk),        // 37.5 MHz from RAM wrapper
        .CLK_OUT1 (clk_100_audio),  // 100 MHz -> audio PLL
        .CLK_OUT2 (clk_100_pb)      // 100 MHz -> PicoBlaze + UART
    );

    // Audio PLL: 100 MHz -> 50 MHz + 11.2896 MHz  (pre-provided, do not modify)
    clk_wiz_v3_6 u_audio_pll (
        .CLK_IN1 (clk_100_audio),  // 100 MHz from new clock wizard
        .CLK_OUT1 (main_clk),       // 50 MHz  -> i2c_av_config
        .CLK_OUT2 (audio_clk),      // 11.2896 MHz -> audio_codec, AUD_XCK
        .RESET (rst),
        .LOCKED (pll_locked)
    );

    // Audio CODEC subsystem
    wire [1:0] sample_end;         // [1] = right channel end-of-sample (we use [1])
    wire [1:0] sample_req;         // [1] = right channel sample request
    wire [15:0] audio_output;       // 16-bit PCM to DAC (driven by audio_effects)
    wire [15:0] audio_input;        // 16-bit PCM from ADC (captured by audio_effects)
    wire [3:0] i2c_status;         // I2C configuration progress (for debugging)

    assign AUD_XCK  = audio_clk;   // CODEC master clock
    assign AUD_MUTE = 1'b1;        // Active-low: 1 = not muted

    // I2C: configures SSM2603 registers on startup. Runs at 50 MHz
    i2c_av_config av_config (
        .clk (main_clk),
        .reset (rst),
        .i2c_sclk (AUD_I2C_SCLK),
        .i2c_sdat (AUD_I2C_SDAT),
        .status (i2c_status)
    );

    // Serial/parallel audio interface; runs at 11.2896 MHz
    audio_codec ac (
        .clk (audio_clk),
        .reset (rst),
        .sample_end (sample_end),
        .sample_req (sample_req),
        .audio_output (audio_output),
        .audio_input (audio_input),
        .channel_sel (2'b10),
        .AUD_ADCLRCK (AUD_ADCLRCK),
        .AUD_ADCDAT (AUD_ADCDAT),
        .AUD_DACLRCK (AUD_DACLRCK),
        .AUD_DACDAT (AUD_DACDAT),
        .AUD_BCLK (AUD_BCLK)
    );

    reg se_ff1, se_ff2, se_ff3;
    reg sr_ff1, sr_ff2, sr_ff3;
    always @(posedge sys_clk) begin
        se_ff1 <= sample_end[1];
        se_ff2 <= se_ff1;
        se_ff3 <= se_ff2;
        sr_ff1 <= sample_req[1];
        sr_ff2 <= sr_ff1;
        sr_ff3 <= sr_ff2;
    end
    wire sample_end_s = se_ff2 & ~se_ff3;  // rising-edge pulse, sys_clk domain
    wire sample_req_s = sr_ff2 & ~sr_ff3;  // rising-edge pulse, sys_clk domain

    // RAM interface wrapper

    // User-facing control registers (driven exclusively by the RAM/system FSM)
    reg [25:0] ram_address;
    reg [7:0]  ram_data_in;
    reg ram_write_enable;
    reg ram_read_request;
    reg ram_read_ack;

    // RAM status outputs
    wire ram_rdy;            // 1 = DDR2 calibration complete, ready to use
    wire ram_rd_data_pres;   // 1 = read data waiting in FIFO
    wire [7:0]  ram_data_out;       // read data byte
    wire [25:0] max_ram_address;    // 26'h1FFFFFF when DATA_BYTE_WIDTH=1
    wire ram_led_unused;     // internal debug LED from wrapper (unused here)

    ram_interface_wrapper #(.DATA_BYTE_WIDTH(1)) u_ram (
        // User interface
        .address (ram_address),
        .data_in (ram_data_in),
        .write_enable (ram_write_enable),
        .read_request (ram_read_request),
        .read_ack (ram_read_ack),
        .data_out (ram_data_out),
        .rdy (ram_rdy),
        .rd_data_pres (ram_rd_data_pres),
        // Clocks
        .clk (clk),       // 100 MHz board clock (ONLY use of board clock)
        .clkout (sys_clk),   // 37.5 MHz output -> routed to sys_clk everywhere
        .sys_clk (sys_clk),   // 37.5 MHz feedback from clkout
        .reset (rst),
        // Status
        .max_ram_address(max_ram_address),
        .ledRAM (ram_led_unused),
        // DDR2 physical pins
        .hw_ram_rasn (hw_ram_rasn),
        .hw_ram_casn (hw_ram_casn),
        .hw_ram_wen (hw_ram_wen),
        .hw_ram_ba (hw_ram_ba),
        .hw_ram_udqs_p (hw_ram_udqs_p),
        .hw_ram_udqs_n (hw_ram_udqs_n),
        .hw_ram_ldqs_p (hw_ram_ldqs_p),
        .hw_ram_ldqs_n (hw_ram_ldqs_n),
        .hw_ram_udm (hw_ram_udm),
        .hw_ram_ldm (hw_ram_ldm),
        .hw_ram_ck (hw_ram_ck),
        .hw_ram_ckn (hw_ram_ckn),
        .hw_ram_cke (hw_ram_cke),
        .hw_ram_odt (hw_ram_odt),
        .hw_ram_ad (hw_ram_ad),
        .hw_ram_dq (hw_ram_dq),
        .hw_rzq_pin (hw_rzq_pin),
        .hw_zio_pin (hw_zio_pin)
    );

    // audio_effects interface wires
    // These connect audio_effects to the system FSM below.
    reg [7:0] ae_sample_from_ram; // sample byte presented to audio_effects
    reg ae_sample_valid;    // pulsed 1 cycle when ae_sample_from_ram is fresh
    wire [7:0] ae_sample_to_ram;   // sample byte audio_effects wants to record
    wire ae_sample_we;       // audio_effects pulses this when sample ready to write
    wire ae_need_next;       // audio_effects pulses this to request next playback byte

    // System mode signals (written only by the FSM below)
    reg record_mode;
    reg play_mode;
    reg paused;
    reg [2:0] volume;
    reg [1:0] sel_msg;             // currently active message slot (0-3)

    audio_effects ae (
        .clk (sys_clk),
        .sample_end (sample_end_s),
        .sample_req (sample_req_s),
        .audio_output (audio_output),
        .audio_input (audio_input),
        .record_mode (record_mode),
        .play_mode (play_mode & ~paused),  // pause = silence to DAC
        .volume (volume),
        .sample_to_ram (ae_sample_to_ram),
        .sample_we (ae_sample_we),
        .sample_from_ram (ae_sample_from_ram),
        .sample_valid (ae_sample_valid),
        .need_next (ae_need_next)
    );

    // PicoBlaze command interface
    // PicoBlaze (100 MHz domain) writes commands to a latch register.
    // The latch is then synchronized into sys_clk domain with a 2-FF sync,
    // and the FSM processes it for exactly one cycle before clearing.

    // Command constants (must match picoblaze_controller.psm)
    localparam CMD_NONE = 8'h00;
    localparam CMD_PLAY = 8'h01;
    localparam CMD_RECORD = 8'h02;
    localparam CMD_PAUSE = 8'h03;
    localparam CMD_STOP = 8'h04;
    localparam CMD_DELETE = 8'h05;
    localparam CMD_DELETE_ALL = 8'h06;
    localparam CMD_VOL_UP = 8'h07;
    localparam CMD_VOL_DOWN = 8'h08;

    reg [7:0] pb_cmd_latch;     // command byte, held until FSM acknowledges
    reg [1:0] pb_sel_latch;     // message select, held until changed

    // sys_clk domain: 2-FF synchronizers
    reg [7:0] cmd_ff1, cmd_ff2;
    reg [1:0] sel_ff1, sel_ff2;
    always @(posedge sys_clk) begin
        cmd_ff1 <= pb_cmd_latch;
        cmd_ff2 <= cmd_ff1;
        sel_ff1 <= pb_sel_latch;
        sel_ff2 <= sel_ff1;
    end

    // Message length table
    // msg_length[n] = number of samples stored in slot n
    // 0 means empty.  Max value = MAX_MSG_SAMPLES (2^23 = 8,388,608)
    localparam MAX_MSG_SAMPLES = 26'd8388608;  // 2^23 samples per slot

    reg [25:0] msg_length [0:3];

    // Absolute base address of the currently active message slot:
    // slot n starts at n * 2^23  ->  {1'b0, sel_msg[1:0], 23'b0}
    wire [25:0] msg_base = {1'b0, sel_msg, 23'b0};

    // Record and playback address pointers (offsets within the active slot)
    reg [25:0] record_ptr;      // current write offset (increments each sample)
    reg [25:0] play_ptr;        // current read offset  (increments each ae_need_next)

    // Addresses fed to RAM wrapper
    wire [25:0] rec_abs_addr = msg_base + record_ptr;
    wire [25:0] play_abs_addr = msg_base + play_ptr;

    // Combined system + RAM FSM   (runs on sys_clk = 37.5 MHz)
    localparam S_WAIT_RDY = 4'd0;  // Waiting for DDR2 calibration
    localparam S_IDLE = 4'd1;  // Idle -- waiting for command
    localparam S_REC_WAIT = 4'd2;  // Recording -- waiting for audio sample
    localparam S_REC_WRITE = 4'd3;  // Recording -- write sample to RAM (1 cycle)
    localparam S_PLAY_RD_REQ = 4'd4;  // Playback  -- issue read_request (1 cycle)
    localparam S_PLAY_RD_WAIT= 4'd5;  // Playback  -- wait for rd_data_pres
    localparam S_PLAY_RD_ACK = 4'd6;  // Playback  -- pulse read_ack, latch data
    localparam S_PLAY_WAIT_NX = 4'd7;  // Playback  -- wait for ae_need_next
    localparam S_PLAY_PAUSED = 4'd8;  // Playback paused -- waiting for resume/stop

    reg [3:0] state;

    integer idx;
    initial begin
        state = S_WAIT_RDY;
        record_mode = 1'b0;
        play_mode = 1'b0;
        paused = 1'b0;
        volume = 3'd2;
        sel_msg = 2'd0;
        record_ptr = 26'h0;
        play_ptr = 26'h0;
        ram_write_enable = 1'b0;
        ram_read_request = 1'b0;
        ram_read_ack = 1'b0;
        ae_sample_valid = 1'b0;
        for (idx = 0; idx < 4; idx = idx + 1)
            msg_length[idx] = 26'h0;
    end

    always @(posedge sys_clk) begin
        // Default: de-assert all one-cycle strobes every clock
        ram_write_enable <= 1'b0;
        ram_read_request <= 1'b0;
        ram_read_ack <= 1'b0;
        ae_sample_valid <= 1'b0;

        case (state)
            S_WAIT_RDY: begin
                // DDR2 MIG calibration in progress so do nothing until ready
                if (ram_rdy)
                    state <= S_IDLE;
            end

            S_IDLE: begin
                record_mode <= 1'b0;
                play_mode <= 1'b0;
                paused <= 1'b0;

                // Always accept message select and volume changes in IDLE
                case (cmd_ff2)

                    CMD_PLAY: begin
                        // Only play if the selected slot has content
                        if (msg_length[sel_ff2] != 26'h0) begin
                            sel_msg <= sel_ff2;
                            play_ptr <= 26'h0;
                            play_mode <= 1'b1;
                            record_mode <= 1'b0;
                            paused <= 1'b0;
                            state <= S_PLAY_RD_REQ;
                        end
                    end

                    CMD_RECORD: begin
                        sel_msg <= sel_ff2;
                        record_ptr <= 26'h0;
                        msg_length[sel_ff2]<= 26'h0;  // overwrite slot
                        record_mode <= 1'b1;
                        play_mode <= 1'b0;
                        paused <= 1'b0;
                        state <= S_REC_WAIT;
                    end

                    CMD_DELETE: begin
                        msg_length[sel_ff2] <= 26'h0;
                    end

                    CMD_DELETE_ALL: begin
                        msg_length[0] <= 26'h0;
                        msg_length[1] <= 26'h0;
                        msg_length[2] <= 26'h0;
                        msg_length[3] <= 26'h0;
                    end

                    CMD_VOL_UP: begin
                        if (volume > 3'd0) volume <= volume - 1'b1;
                    end

                    CMD_VOL_DOWN: begin
                        if (volume < 3'd7) volume <= volume + 1'b1;
                    end

                    default: ; // CMD_NONE or anything unexpected: do nothing
                endcase
            end

            // RECORD path
            S_REC_WAIT: begin
                // Waiting for audio_effects to present a new sample for recording.
                // Also watching for a STOP command from PicoBlaze
                if (cmd_ff2 == CMD_STOP) begin
                    // Save recorded length and return to idle
                    msg_length[sel_msg] <= record_ptr;
                    record_ptr <= 26'h0;
                    record_mode <= 1'b0;
                    state <= S_IDLE;
                end else if (ae_sample_we) begin
                    state <= S_REC_WRITE;
                end
            end

            S_REC_WRITE: begin
                // Write the captured sample byte to RAM (single-cycle operation)
                ram_address <= rec_abs_addr;
                ram_data_in <= ae_sample_to_ram;
                ram_write_enable <= 1'b1;

                if (record_ptr >= MAX_MSG_SAMPLES - 1) begin
                    // Slot is full -- auto-stop recording
                    msg_length[sel_msg] <= MAX_MSG_SAMPLES;
                    record_ptr <= 26'h0;
                    record_mode <= 1'b0;
                    state <= S_IDLE;
                end else begin
                    record_ptr <= record_ptr + 1'b1;
                    state <= S_REC_WAIT;
                end
            end

            // Playback path
            //
            // Flow: RD_REQ -> RD_WAIT -> RD_ACK -> WAIT_NX -> RD_REQ loop
            // On STOP -> IDLE
            // On PAUSE -> PAUSED
            // On end of message -> IDLE
            S_PLAY_RD_REQ begin
                // Check for stop/pause before issuing read
                if (cmd_ff2 == CMD_STOP) begin
                    play_mode <= 1'b0;
                    play_ptr <= 26'h0;
                    state <= S_IDLE;
                end else if (cmd_ff2 == CMD_PAUSE) begin
                    paused <= 1'b1;
                    state <= S_PLAY_PAUSED;
                end else if (play_ptr >= msg_length[sel_msg]) begin
                    // Reached end of message, stop cleanly
                    play_mode <= 1'b0;
                    play_ptr <= 26'h0;
                    state <= S_IDLE;
                end else begin
                    ram_address <= play_abs_addr;
                    ram_read_request <= 1'b1;
                    state <= S_PLAY_RD_WAIT;
                end
            end

            S_PLAY_RD_WAIT: begin
                // Wait for the RAM read FIFO to have data ready
                if (cmd_ff2 == CMD_STOP) begin
                    play_mode <= 1'b0;
                    play_ptr <= 26'h0;
                    state <= S_IDLE;
                end else if (cmd_ff2 == CMD_PAUSE) begin
                    paused <= 1'b1;
                    state <= S_PLAY_PAUSED;
                end else if (ram_rd_data_pres) begin
                    state <= S_PLAY_RD_ACK;
                end
            end

            S_PLAY_RD_ACK: begin
                // Acknowledge and capture the sample byte then signal audio_effects
                ram_read_ack <= 1'b1;               // held high exactly 1 cycle
                ae_sample_from_ram <= ram_data_out;     // latch byte from FIFO
                ae_sample_valid <= 1'b1;               // tell audio_effects: data ready
                state <= S_PLAY_WAIT_NX;
            end

            S_PLAY_WAIT_NX: begin
                if (cmd_ff2 == CMD_STOP) begin
                    play_mode <= 1'b0;
                    play_ptr <= 26'h0;
                    state <= S_IDLE;
                end else if (cmd_ff2 == CMD_PAUSE) begin
                    paused <= 1'b1;
                    state <= S_PLAY_PAUSED;
                end else if (ae_need_next) begin
                    play_ptr <= play_ptr + 1'b1;
                    if (play_ptr + 1 >= msg_length[sel_msg]) begin
                        // End of message
                        play_mode <= 1'b0;
                        play_ptr <= 26'h0;
                        state <= S_IDLE;
                    end else begin
                        state <= S_PLAY_RD_REQ;
                    end
                end
            end

            S_PLAY_PAUSED: begin
                // Playback is paused so audio_effects outputs silence (play_mode & ~paused = 0)
                if (cmd_ff2 == CMD_STOP) begin
                    play_mode <= 1'b0;
                    paused <= 1'b0;
                    play_ptr <= 26'h0;
                    state <= S_IDLE;
                end else if (cmd_ff2 == CMD_PAUSE) begin
                    // Treat second PAUSE as resume
                    paused <= 1'b0;
                    state <= S_PLAY_RD_REQ;    // re-fetch sample at current play_ptr
                end
            end

            default: state <= S_WAIT_RDY;

        endcase
    end

    // PicoBlaze + UART + LED driver  (100 MHz clock domain so clk_100_pb)

    // PicoBlaze bus
    wire [7:0] pb_port_id;
    wire [7:0] pb_out_port;
    reg [7:0] pb_in_port;
    wire pb_read_strobe;
    wire pb_write_strobe;
    reg read_from_uart;

    // PicoBlaze expects active-high reset
    wire pb_reset_h  = rst;
    wire pb_interrupt = 1'b0;

    picoblaze CPU (
        .port_id (pb_port_id),
        .read_strobe (pb_read_strobe),
        .in_port (pb_in_port),
        .write_strobe (pb_write_strobe),
        .out_port (pb_out_port),
        .interrupt (pb_interrupt),
        .interrupt_ack(),
        .reset (pb_reset_h),
        .clk (clk_100_pb)
    );

    // UART (active-high reset, same 100 MHz clock as PicoBlaze)
    wire [7:0] uart_rx_data;
    wire uart_data_present;
    wire uart_buffer_full;
    wire write_to_uart;

    assign write_to_uart = pb_write_strobe & (pb_port_id == 8'h03);

    rs232_uart UART (
        .tx_data_in (pb_out_port),
        .write_tx_data (write_to_uart),
        .tx_buffer_full (uart_buffer_full),
        .rx_data_out (uart_rx_data),
        .read_rx_data_ack(read_from_uart),
        .rx_data_present (uart_data_present),
        .rs232_tx (rs232_tx),
        .rs232_rx (rs232_rx),
        .reset (rst),
        .clk (clk_100_pb)
    );

    // LED driver (PicoBlaze controls lower 4 LEDs; hardware status drives upper 4)
    wire [7:0] pb_led_val;
    wire write_to_leds;

    assign write_to_leds = pb_write_strobe & (pb_port_id == 8'h01);

    led_driver_wrapper led_driver (
        .led_value (pb_out_port),
        .leds (pb_led_val),
        .write_to_leds(write_to_leds),
        .reset (rst),
        .clk (clk_100_pb)
    );

    // LED assignments:
    // [3:0] PicoBlaze-controlled (menu feedback, message number, etc.)
    // [4] RAM calibration done (goes high ~1 second after power-on)
    // [5] Recording in progress
    // [6] Playback in progress
    // [7] Paused
    assign leds[3:0] = pb_led_val[3:0];
    assign leds[4] = ram_rdy;
    assign leds[5] = record_mode;
    assign leds[6] = play_mode;
    assign leds[7] = paused;

    wire sel_msg_has_content = (msg_length[sel_ff2] != 26'h0);

    // Input port mux COMBINATORIAL so PicoBlaze reads valid data on the
    // same cycle read_strobe is asserted (required by KCPSM6)
    always @(*) begin
        case (pb_port_id)
            8'h00: pb_in_port = {sw, buttons};

            // UART received byte
            8'h02: pb_in_port = uart_rx_data;

            // UART status flags
            8'h04: pb_in_port = {7'b0, uart_data_present};
            8'h05: pb_in_port = {7'b0, uart_buffer_full};

            8'h06: pb_in_port = {3'b0, sel_msg_has_content,paused, play_mode, record_mode, ram_rdy};

            // Echo the currently active message slot index
            8'h0A: pb_in_port = {6'b0, sel_msg};

            default: pb_in_port = 8'h00;
        endcase
    end

    // Clocked: UART ACK + output port decode (writes from PicoBlaze)
    always @(posedge clk_100_pb or posedge rst) begin
        if (rst) begin
            read_from_uart <= 1'b0;
            pb_cmd_latch <= CMD_NONE;
            pb_sel_latch <= 2'd0;
        end else begin

            // UART RX FIFO dequeue, ACK fires when PicoBlaze reads port 02
            read_from_uart <= pb_read_strobe & (pb_port_id == 8'h02);

            if (pb_write_strobe && pb_port_id == 8'h07)
                pb_cmd_latch <= pb_out_port;
            else if (cmd_ff2 != CMD_NONE)
                pb_cmd_latch <= CMD_NONE;

            if (pb_write_strobe && pb_port_id == 8'h09)
                pb_sel_latch <= pb_out_port[1:0];
        end
    end

endmodule