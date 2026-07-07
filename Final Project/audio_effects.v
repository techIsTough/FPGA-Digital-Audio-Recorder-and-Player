`timescale 1ns / 1ps

module audio_effects (
    // Clock -- must be the 37.5 MHz system clock (same domain as RAM FSM)
    input clk,

    // Audio codec handshake signals (from sockit_top / audio_codec)
    // sample_end : pulses high for one cycle when ADC has captured a sample
    // sample_req : pulses high for one cycle when DAC needs the next sample
    input sample_end,
    input sample_req,

    // Audio data
    output reg [15:0] audio_output,	// to DAC (via sockit_top)
    input [15:0] audio_input,		// from ADC (via sockit_top)

    // Mode control driven by top module
    // Only one of record_mode / play_mode should be high at a time
    // Both low = idle or paused (silence output)
    input record_mode,
    input play_mode,

    // Volume attenuation (0 = full volume, 7 = heavily attenuated)
    // Applied as arithmetic right-shift on the 16-bit output sample
    // PicoBlaze writes this via the top module port map.
    input [2:0] volume,

    // Record path to top module RAM FSM
    // sample_to_ram: 8-bit sample (audio_input[15:8]) ready to be written
    // sample_we: one-cycle pulse; top FSM should latch and write to RAM
    output reg [7:0] sample_to_ram,
    output reg sample_we,

    // Playback path from top module RAM FSM
    input [7:0] sample_from_ram,
    input sample_valid,
    output reg need_next
);

    // Internal registers

    // Holds the most recently pre-fetched 8-bit sample from RAM, sign-extended
    // to 16 bits and ready to be driven onto audio_output on the next sample_req.
    reg [15:0] prefetched;

    // Tracks whether a valid pre-fetched sample is sitting in "prefetched".
    reg prefetch_valid;

    // Pre-fetch capture
    always @(posedge clk) begin
        if (sample_valid) begin
            // Sign-extend: replicate bit 7 into upper byte
            prefetched <= { {8{sample_from_ram[7]}}, sample_from_ram };
            prefetch_valid <= 1'b1;
        end

        // On mode change away from play, invalidate the buffer so stale data
        // is never output if playback restarts at a different address.
        if (!play_mode)
            prefetch_valid <= 1'b0;
    end

    // Record path
    // On sample_end, capture audio_input[15:8] and pulse sample_we for one
    // cycle so the top FSM can write it to RAM.
    always @(posedge clk) begin
        sample_we <= 1'b0;  // default: de-assert

        if (record_mode && sample_end) begin
            sample_to_ram <= audio_input[15:8];
            sample_we <= 1'b1;
        end
    end

    // Playback path + audio output mux
    // Volume-scaled output (combinational helper)
    wire [15:0] scaled_output = $signed(prefetched) >>> volume;

    always @(posedge clk) begin
        need_next <= 1'b0;  // default: de-assert

        if (sample_req) begin
            if (play_mode && prefetch_valid) begin
                audio_output <= scaled_output;
                need_next <= 1'b1;   // ask top FSM for next sample
            end else begin
                // Idle, paused, recording, or first fetch not yet complete
                audio_output <= 16'd0;
            end
        end
    end

endmodule