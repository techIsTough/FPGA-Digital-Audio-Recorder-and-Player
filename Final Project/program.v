//
///////////////////////////////////////////////////////////////////////////////////////////
// Copyright © 2010-2013, Xilinx, Inc.
// This file contains confidential and proprietary information of Xilinx, Inc. and is
// protected under U.S. and international copyright and other intellectual property laws.
///////////////////////////////////////////////////////////////////////////////////////////
//
// Disclaimer:
// This disclaimer is not a license and does not grant any rights to the materials
// distributed herewith. Except as otherwise provided in a valid license issued to
// you by Xilinx, and to the maximum extent permitted by applicable law: (1) THESE
// MATERIALS ARE MADE AVAILABLE "AS IS" AND WITH ALL FAULTS, AND XILINX HEREBY
// DISCLAIMS ALL WARRANTIES AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY,
// INCLUDING BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-INFRINGEMENT,
// OR FITNESS FOR ANY PARTICULAR PURPOSE; and (2) Xilinx shall not be liable
// (whether in contract or tort, including negligence, or under any other theory
// of liability) for any loss or damage of any kind or nature related to, arising
// under or in connection with these materials, including for any direct, or any
// indirect, special, incidental, or consequential loss or damage (including loss
// of data, profits, goodwill, or any type of loss or damage suffered as a result
// of any action brought by a third party) even if such damage or loss was
// reasonably foreseeable or Xilinx had been advised of the possibility of the same.
//
// CRITICAL APPLICATIONS
// Xilinx products are not designed or intended to be fail-safe, or for use in any
// application requiring fail-safe performance, such as life-support or safety
// devices or systems, Class III medical devices, nuclear facilities, applications
// related to the deployment of airbags, or any other applications that could lead
// to death, personal injury, or severe property or environmental damage
// (individually and collectively, "Critical Applications"). Customer assumes the
// sole risk and liability of any use of Xilinx products in Critical Applications,
// subject only to applicable laws and regulations governing limitations on product
// liability.
//
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS PART OF THIS FILE AT ALL TIMES.
//
///////////////////////////////////////////////////////////////////////////////////////////
//
//
// Definition of a program memory for KCPSM6 including generic parameters for the 
// convenient selection of device family, program memory size and the ability to include 
// the JTAG Loader hardware for rapid software development.
//
// This file is primarily for use during code development and it is recommended that the 
// appropriate simplified program memory definition be used in a final production design. 
//
//
//    Generic                  Values             Comments
//    Parameter                Supported
//  
//    C_FAMILY                 "S6"               Spartan-6 device
//                             "V6"               Virtex-6 device
//                             "7S"               7-Series device 
//                                                  (Artix-7, Kintex-7, Virtex-7 or Zynq)
//
//    C_RAM_SIZE_KWORDS        1, 2 or 4          Size of program memory in K-instructions
//
//    C_JTAG_LOADER_ENABLE     0 or 1             Set to '1' to include JTAG Loader
//
// Notes
//
// If your design contains MULTIPLE KCPSM6 instances then only one should have the 
// JTAG Loader enabled at a time (i.e. make sure that C_JTAG_LOADER_ENABLE is only set to 
// '1' on one instance of the program memory). Advanced users may be interested to know 
// that it is possible to connect JTAG Loader to multiple memories and then to use the 
// JTAG Loader utility to specify which memory contents are to be modified. However, 
// this scheme does require some effort to set up and the additional connectivity of the 
// multiple BRAMs can impact the placement, routing and performance of the complete 
// design. Please contact the author at Xilinx for more detailed information. 
//
// Regardless of the size of program memory specified by C_RAM_SIZE_KWORDS, the complete 
// 12-bit address bus is connected to KCPSM6. This enables the generic to be modified 
// without requiring changes to the fundamental hardware definition. However, when the 
// program memory is 1K then only the lower 10-bits of the address are actually used and 
// the valid address range is 000 to 3FF hex. Likewise, for a 2K program only the lower 
// 11-bits of the address are actually used and the valid address range is 000 to 7FF hex.
//
// Programs are stored in Block Memory (BRAM) and the number of BRAM used depends on the 
// size of the program and the device family. 
//
// In a Spartan-6 device a BRAM is capable of holding 1K instructions. Hence a 2K program 
// will require 2 BRAMs to be used and a 4K program will require 4 BRAMs to be used. It 
// should be noted that a 4K program is not such a natural fit in a Spartan-6 device and 
// the implementation also requires a small amount of logic resulting in slightly lower 
// performance. A Spartan-6 BRAM can also be split into two 9k-bit memories suggesting 
// that a program containing up to 512 instructions could be implemented. However, there 
// is a silicon errata which makes this unsuitable and therefore it is not supported by 
// this file.
//
// In a Virtex-6 or any 7-Series device a BRAM is capable of holding 2K instructions so 
// obviously a 2K program requires only a single BRAM. Each BRAM can also be divided into 
// 2 smaller memories supporting programs of 1K in half of a 36k-bit BRAM (generally 
// reported as being an 18k-bit BRAM). For a program of 4K instructions, 2 BRAMs are used.
//
//
// Program defined by 'Z:\home\joshua\Downloads\KCPSM6_Release9_30Sept14\program.psm'.
//
// Generated by KCPSM6 Assembler: 03 May 2026 - 01:11:35. 
//
// Assembler used ROM_form template: ROM_form_JTAGLoader_14March13.v
//
//
`timescale 1ps/1ps
module program (address, instruction, enable, rdl, clk);
//
parameter integer C_JTAG_LOADER_ENABLE = 1;                        
parameter         C_FAMILY = "S6";                        
parameter integer C_RAM_SIZE_KWORDS = 1;                        
//
input         clk;        
input  [11:0] address;        
input         enable;        
output [17:0] instruction;        
output        rdl;
//
//
wire [15:0] address_a;
wire        pipe_a11;
wire [35:0] data_in_a;
wire [35:0] data_out_a;
wire [35:0] data_out_a_l;
wire [35:0] data_out_a_h;
wire [35:0] data_out_a_ll;
wire [35:0] data_out_a_lh;
wire [35:0] data_out_a_hl;
wire [35:0] data_out_a_hh;
wire [15:0] address_b;
wire [35:0] data_in_b;
wire [35:0] data_in_b_l;
wire [35:0] data_in_b_ll;
wire [35:0] data_in_b_hl;
wire [35:0] data_out_b;
wire [35:0] data_out_b_l;
wire [35:0] data_out_b_ll;
wire [35:0] data_out_b_hl;
wire [35:0] data_in_b_h;
wire [35:0] data_in_b_lh;
wire [35:0] data_in_b_hh;
wire [35:0] data_out_b_h;
wire [35:0] data_out_b_lh;
wire [35:0] data_out_b_hh;
wire        enable_b;
wire        clk_b;
wire [7:0]  we_b;
wire [3:0]  we_b_l;
wire [3:0]  we_b_h;
//
wire [11:0] jtag_addr;
wire        jtag_we;
wire        jtag_clk;
wire [17:0] jtag_din;
wire [17:0] jtag_dout;
wire [17:0] jtag_dout_1;
wire [0:0]  jtag_en;
//
wire [0:0]  picoblaze_reset;
wire [0:0]  rdl_bus;
//
parameter integer BRAM_ADDRESS_WIDTH = addr_width_calc(C_RAM_SIZE_KWORDS);
//
//
function integer addr_width_calc;
  input integer size_in_k;
    if (size_in_k == 1) begin addr_width_calc = 10; end
      else if (size_in_k == 2) begin addr_width_calc = 11; end
      else if (size_in_k == 4) begin addr_width_calc = 12; end
      else begin
        if (C_RAM_SIZE_KWORDS != 1 && C_RAM_SIZE_KWORDS != 2 && C_RAM_SIZE_KWORDS != 4) begin
          //#0;
          $display("Invalid BlockRAM size. Please set to 1, 2 or 4 K words..\n");
          $finish;
        end
    end
endfunction
//
//
generate
  if (C_RAM_SIZE_KWORDS == 1) begin : ram_1k_generate 
    //
    if (C_FAMILY == "S6") begin: s6 
      //
      assign address_a[13:0] = {address[9:0], 4'b0000};
      assign instruction = {data_out_a[33:32], data_out_a[15:0]};
      assign data_in_a = {34'b0000000000000000000000000000000000, address[11:10]};
      assign jtag_dout = {data_out_b[33:32], data_out_b[15:0]};
      //
      if (C_JTAG_LOADER_ENABLE == 0) begin : no_loader
        assign data_in_b = {2'b00, data_out_b[33:32], 16'b0000000000000000, data_out_b[15:0]};
        assign address_b[13:0] = 14'b00000000000000;
        assign we_b[3:0] = 4'b0000;
        assign enable_b = 1'b0;
        assign rdl = 1'b0;
        assign clk_b = 1'b0;
      end // no_loader;
      //
      if (C_JTAG_LOADER_ENABLE == 1) begin : loader
        assign data_in_b = {2'b00, jtag_din[17:16], 16'b0000000000000000, jtag_din[15:0]};
        assign address_b[13:0] = {jtag_addr[9:0], 4'b0000};
        assign we_b[3:0] = {jtag_we, jtag_we, jtag_we, jtag_we};
        assign enable_b = jtag_en[0];
        assign rdl = rdl_bus[0];
        assign clk_b = jtag_clk;
      end // loader;
      // 
      RAMB16BWER #(.DATA_WIDTH_A        (18),
                   .DOA_REG             (0),
                   .EN_RSTRAM_A         ("FALSE"),
                   .INIT_A              (9'b000000000),
                   .RST_PRIORITY_A      ("CE"),
                   .SRVAL_A             (9'b000000000),
                   .WRITE_MODE_A        ("WRITE_FIRST"),
                   .DATA_WIDTH_B        (18),
                   .DOB_REG             (0),
                   .EN_RSTRAM_B         ("FALSE"),
                   .INIT_B              (9'b000000000),
                   .RST_PRIORITY_B      ("CE"),
                   .SRVAL_B             (9'b000000000),
                   .WRITE_MODE_B        ("WRITE_FIRST"),
                   .RSTTYPE             ("SYNC"),
                   .INIT_FILE           ("NONE"),
                   .SIM_COLLISION_CHECK ("ALL"),
                   .SIM_DEVICE          ("SPARTAN6"),
                   .INIT_00             (256'h202CD1332024D1322015D13100BB012600C5D00110012002D4019406D0011000),
                   .INIT_01             (256'h2009012600C000630214D20712012020D410940600952009204DD135203DD134),
                   .INIT_02             (256'hD15900BB027200952009012600C00085024AD207120200952009012600C00352),
                   .INIT_03             (256'hD15900BB02922009012600C002D1D20712052009012600C002BA2037D1792037),
                   .INIT_04             (256'hD12B00BB02FF2009012600C002E4D20712062009012600C002BA2047D1792047),
                   .INIT_05             (256'h204E0346D2071208204E033AD2071207204E2060D1712060D151205CD12D2058),
                   .INIT_06             (256'h207FD1532073D1702073D15091022063D00190042083D40494062009012600C0),
                   .INIT_07             (256'h12042063036B2063038D607DD4089406607695011508D20712032063207FD173),
                   .INIT_08             (256'hD20712042085208ED173208ED15391022085D0019004500003B25000039FD207),
                   .INIT_09             (256'h209620A6D13420A4D13320A2D13220A0D13100BB01EE500003BF609195011510),
                   .INIT_0A             (256'h112000B6116700B6117300B6114D00C0D309130320A7130220A7130120A71300),
                   .INIT_0B             (256'h5000910220BBD00190045000D10360B6D0019005500000C000B61131013000B6),
                   .INIT_0C             (256'h116900B6116400B6117500B6114100B61120010300C0500000B6110A00B6110D),
                   .INIT_0D             (256'h116700B6116100B6117300B6117300B6116500B6114D00B6112000B6116F00B6),
                   .INIT_0E             (256'h116400B6117200B6116F00B6116300B6116500B6115200B6112000B6116500B6),
                   .INIT_0F             (256'h00C000B6113000B6112E00B6113100B6117600B6112000B6117200B6116500B6),
                   .INIT_10             (256'h00B600B600B600B600B600B600B600B600B600B600B600B6113D500000C00103),
                   .INIT_11             (256'h00B600B600B600B600B600B600B600B600B600B600B600B600B600B600B600B6),
                   .INIT_12             (256'h116C00B6115000B6112000B6112900B6113100C0500000C000B600B600B600B6),
                   .INIT_13             (256'h117300B6116500B6116D00B6112000B6116100B6112000B6117900B6116100B6),
                   .INIT_14             (256'h00B6112000B6112900B6113200C000B6116500B6116700B6116100B6117300B6),
                   .INIT_15             (256'h00B6116100B6112000B6116400B6117200B6116F00B6116300B6116500B61152),
                   .INIT_16             (256'h00B6116500B6116700B6116100B6117300B6117300B6116500B6116D00B61120),
                   .INIT_17             (256'h117400B6116500B6116C00B6116500B6114400B6112000B6112900B6113300C0),
                   .INIT_18             (256'h117300B6117300B6116500B6116D00B6112000B6116100B6112000B6116500B6),
                   .INIT_19             (256'h00B6114400B6112000B6112900B6113400C000B6116500B6116700B6116100B6),
                   .INIT_1A             (256'h00B6116C00B6116100B6112000B6116500B6117400B6116500B6116C00B61165),
                   .INIT_1B             (256'h00B6116700B6116100B6117300B6117300B6116500B6116D00B6112000B6116C),
                   .INIT_1C             (256'h116C00B6116F00B6115600B6112000B6112900B6113500C000B6117300B61165),
                   .INIT_1D             (256'h117400B6116E00B6116F00B6116300B6112000B6116500B6116D00B6117500B6),
                   .INIT_1E             (256'h115300C0500000B6112000B6113E00C000C000B6116C00B6116F00B6117200B6),
                   .INIT_1F             (256'h117300B6116D00B6112000B6117400B6116300B6116500B6116C00B6116500B6),
                   .INIT_20             (256'h113A00B6112900B6113400B6112D00B6113100B6112800B6112000B6116700B6),
                   .INIT_21             (256'h00B6116E00B6116900B6117900B6116100B6116C00B61150500000B6112000B6),
                   .INIT_22             (256'h00B6117000B6113D00B6115000B6112000B6112E00B6112E00B6112E00B61167),
                   .INIT_23             (256'h00B6113D00B6115300B6112000B6112000B6116500B6117300B6117500B61161),
                   .INIT_24             (256'h00B6116300B6116500B61152500000C000B6117000B6116F00B6117400B61173),
                   .INIT_25             (256'h00B6112E00B6112E00B6116700B6116E00B6116900B6116400B6117200B6116F),
                   .INIT_26             (256'h00B6117000B6116F00B6117400B6117300B6113D00B6115300B6112000B6112E),
                   .INIT_27             (256'h113F00B6116500B6117400B6116500B6116C00B6116500B6114400C0500000C0),
                   .INIT_28             (256'h112000B6113A00B6112900B6114E00B6112F00B6115900B6112800B6112000B6),
                   .INIT_29             (256'h112000B6116500B6117400B6116500B6116C00B6116500B6114400C0500000B6),
                   .INIT_2A             (256'h112F00B6115900B6112800B6112000B6113F00B6114C00B6114C00B6114100B6),
                   .INIT_2B             (256'h116E00B6116100B6114300C0500000B6112000B6113A00B6112900B6114E00B6),
                   .INIT_2C             (256'h00C000B6112E00B6116400B6116500B6116C00B6116C00B6116500B6116300B6),
                   .INIT_2D             (256'h00B6116400B6116500B6117400B6116500B6116C00B6116500B6114400C05000),
                   .INIT_2E             (256'h116500B6116400B6112000B6116C00B6116C00B6114100C0500000C000B6112E),
                   .INIT_2F             (256'h00C0500000C000B6112E00B6116400B6116500B6117400B6116500B6116C00B6),
                   .INIT_30             (256'h00B6112000B6113A00B6116500B6116D00B6117500B6116C00B6116F00B61156),
                   .INIT_31             (256'h00B6113D00B6112D00B6112000B6112000B6117000B6117500B6113D00B6112B),
                   .INIT_32             (256'h00B6113D00B6115100B6112000B6112000B6116E00B6117700B6116F00B61164),
                   .INIT_33             (256'h00B6116C00B6116F00B61156500000C000B6116B00B6116300B6116100B61162),
                   .INIT_34             (256'h00B6112D00B6112000B6116C00B6116F00B61156500000C000B6112B00B61120),
                   .INIT_35             (256'h116D00B6116500B6112000B6117400B6116F00B6116C00B6115300C0500000C0),
                   .INIT_36             (256'h117500B6116100B61150500000C000B6112E00B6117900B6117400B6117000B6),
                   .INIT_37             (256'h117200B6113D00B6115000B6112000B6112E00B6116400B6116500B6117300B6),
                   .INIT_38             (256'h116500B61152500000C000B6116500B6116D00B6117500B6117300B6116500B6),
                   .INIT_39             (256'h00C0500000C000B6112E00B6116400B6116500B6116D00B6117500B6117300B6),
                   .INIT_3A             (256'h00B6112E00B6116400B6116500B6117000B6117000B6116F00B6117400B61153),
                   .INIT_3B             (256'h00C0500000C000B6112E00B6116500B6116E00B6116F00B6114400C0500000C0),
                   .INIT_3C             (256'h00000000500000C000B6112E00B6116400B6116500B6117600B6116100B61153),
                   .INIT_3D             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3E             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3F             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_00            (256'h2AB0D22DDDD30C2AA8A8B7776AAA2AB76AAA2AB76AAAA2AAAAA30ADDDDDAA308),
                   .INITP_01            (256'hA2222222222222222222222222222A888C2B0A9222228888B7776AB48B74C2AA),
                   .INITP_02            (256'h222222228888888888888888888A22222222222222222AAAAAAAAAAAAAAAAA2A),
                   .INITP_03            (256'h222222222A22A222222222222222228888888888888888888888A22222222222),
                   .INITP_04            (256'h2222222A8888888888888888888A88888888888888888888888888A222222222),
                   .INITP_05            (256'hAA222222222222A88888888AA2222222222A2222222222222222222A22222222),
                   .INITP_06            (256'h22222222222A22222222222A88888A88888A8888888888888888888888888888),
                   .INITP_07            (256'h0000000000000000000000000A888888AA22222A88888888AA22222222A22222))
       kcpsm6_rom( .ADDRA               (address_a[13:0]),
                   .ENA                 (enable),
                   .CLKA                (clk),
                   .DOA                 (data_out_a[31:0]),
                   .DOPA                (data_out_a[35:32]), 
                   .DIA                 (data_in_a[31:0]),
                   .DIPA                (data_in_a[35:32]), 
                   .WEA                 (4'b0000),
                   .REGCEA              (1'b0),
                   .RSTA                (1'b0),
                   .ADDRB               (address_b[13:0]),
                   .ENB                 (enable_b),
                   .CLKB                (clk_b),
                   .DOB                 (data_out_b[31:0]),
                   .DOPB                (data_out_b[35:32]), 
                   .DIB                 (data_in_b[31:0]),
                   .DIPB                (data_in_b[35:32]), 
                   .WEB                 (we_b[3:0]),
                   .REGCEB              (1'b0),
                   .RSTB                (1'b0));
    end // s6;
    // 
    //
    if (C_FAMILY == "V6") begin: v6 
      //
      assign address_a[13:0] = {address[9:0], 4'b1111};
      assign instruction = data_out_a[17:0];
      assign data_in_a[17:0] = {16'b0000000000000000, address[11:10]};
      assign jtag_dout = data_out_b[17:0];
      //
      if (C_JTAG_LOADER_ENABLE == 0) begin : no_loader
        assign data_in_b[17:0] = data_out_b[17:0];
        assign address_b[13:0] = 14'b11111111111111;
        assign we_b[3:0] = 4'b0000;
        assign enable_b = 1'b0;
        assign rdl = 1'b0;
        assign clk_b = 1'b0;
      end // no_loader;
      //
      if (C_JTAG_LOADER_ENABLE == 1) begin : loader
        assign data_in_b[17:0] = jtag_din[17:0];
        assign address_b[13:0] = {jtag_addr[9:0], 4'b1111};
        assign we_b[3:0] = {jtag_we, jtag_we, jtag_we, jtag_we};
        assign enable_b = jtag_en[0];
        assign rdl = rdl_bus[0];
        assign clk_b = jtag_clk;
      end // loader;
      // 
      RAMB18E1 #(.READ_WIDTH_A              (18),
                 .WRITE_WIDTH_A             (18),
                 .DOA_REG                   (0),
                 .INIT_A                    (18'b000000000000000000),
                 .RSTREG_PRIORITY_A         ("REGCE"),
                 .SRVAL_A                   (18'b000000000000000000),
                 .WRITE_MODE_A              ("WRITE_FIRST"),
                 .READ_WIDTH_B              (18),
                 .WRITE_WIDTH_B             (18),
                 .DOB_REG                   (0),
                 .INIT_B                    (18'b000000000000000000),
                 .RSTREG_PRIORITY_B         ("REGCE"),
                 .SRVAL_B                   (18'b000000000000000000),
                 .WRITE_MODE_B              ("WRITE_FIRST"),
                 .INIT_FILE                 ("NONE"),
                 .SIM_COLLISION_CHECK       ("ALL"),
                 .RAM_MODE                  ("TDP"),
                 .RDADDR_COLLISION_HWCONFIG ("DELAYED_WRITE"),
                 .SIM_DEVICE                ("VIRTEX6"),
                 .INIT_00                   (256'h202CD1332024D1322015D13100BB012600C5D00110012002D4019406D0011000),
                 .INIT_01                   (256'h2009012600C000630214D20712012020D410940600952009204DD135203DD134),
                 .INIT_02                   (256'hD15900BB027200952009012600C00085024AD207120200952009012600C00352),
                 .INIT_03                   (256'hD15900BB02922009012600C002D1D20712052009012600C002BA2037D1792037),
                 .INIT_04                   (256'hD12B00BB02FF2009012600C002E4D20712062009012600C002BA2047D1792047),
                 .INIT_05                   (256'h204E0346D2071208204E033AD2071207204E2060D1712060D151205CD12D2058),
                 .INIT_06                   (256'h207FD1532073D1702073D15091022063D00190042083D40494062009012600C0),
                 .INIT_07                   (256'h12042063036B2063038D607DD4089406607695011508D20712032063207FD173),
                 .INIT_08                   (256'hD20712042085208ED173208ED15391022085D0019004500003B25000039FD207),
                 .INIT_09                   (256'h209620A6D13420A4D13320A2D13220A0D13100BB01EE500003BF609195011510),
                 .INIT_0A                   (256'h112000B6116700B6117300B6114D00C0D309130320A7130220A7130120A71300),
                 .INIT_0B                   (256'h5000910220BBD00190045000D10360B6D0019005500000C000B61131013000B6),
                 .INIT_0C                   (256'h116900B6116400B6117500B6114100B61120010300C0500000B6110A00B6110D),
                 .INIT_0D                   (256'h116700B6116100B6117300B6117300B6116500B6114D00B6112000B6116F00B6),
                 .INIT_0E                   (256'h116400B6117200B6116F00B6116300B6116500B6115200B6112000B6116500B6),
                 .INIT_0F                   (256'h00C000B6113000B6112E00B6113100B6117600B6112000B6117200B6116500B6),
                 .INIT_10                   (256'h00B600B600B600B600B600B600B600B600B600B600B600B6113D500000C00103),
                 .INIT_11                   (256'h00B600B600B600B600B600B600B600B600B600B600B600B600B600B600B600B6),
                 .INIT_12                   (256'h116C00B6115000B6112000B6112900B6113100C0500000C000B600B600B600B6),
                 .INIT_13                   (256'h117300B6116500B6116D00B6112000B6116100B6112000B6117900B6116100B6),
                 .INIT_14                   (256'h00B6112000B6112900B6113200C000B6116500B6116700B6116100B6117300B6),
                 .INIT_15                   (256'h00B6116100B6112000B6116400B6117200B6116F00B6116300B6116500B61152),
                 .INIT_16                   (256'h00B6116500B6116700B6116100B6117300B6117300B6116500B6116D00B61120),
                 .INIT_17                   (256'h117400B6116500B6116C00B6116500B6114400B6112000B6112900B6113300C0),
                 .INIT_18                   (256'h117300B6117300B6116500B6116D00B6112000B6116100B6112000B6116500B6),
                 .INIT_19                   (256'h00B6114400B6112000B6112900B6113400C000B6116500B6116700B6116100B6),
                 .INIT_1A                   (256'h00B6116C00B6116100B6112000B6116500B6117400B6116500B6116C00B61165),
                 .INIT_1B                   (256'h00B6116700B6116100B6117300B6117300B6116500B6116D00B6112000B6116C),
                 .INIT_1C                   (256'h116C00B6116F00B6115600B6112000B6112900B6113500C000B6117300B61165),
                 .INIT_1D                   (256'h117400B6116E00B6116F00B6116300B6112000B6116500B6116D00B6117500B6),
                 .INIT_1E                   (256'h115300C0500000B6112000B6113E00C000C000B6116C00B6116F00B6117200B6),
                 .INIT_1F                   (256'h117300B6116D00B6112000B6117400B6116300B6116500B6116C00B6116500B6),
                 .INIT_20                   (256'h113A00B6112900B6113400B6112D00B6113100B6112800B6112000B6116700B6),
                 .INIT_21                   (256'h00B6116E00B6116900B6117900B6116100B6116C00B61150500000B6112000B6),
                 .INIT_22                   (256'h00B6117000B6113D00B6115000B6112000B6112E00B6112E00B6112E00B61167),
                 .INIT_23                   (256'h00B6113D00B6115300B6112000B6112000B6116500B6117300B6117500B61161),
                 .INIT_24                   (256'h00B6116300B6116500B61152500000C000B6117000B6116F00B6117400B61173),
                 .INIT_25                   (256'h00B6112E00B6112E00B6116700B6116E00B6116900B6116400B6117200B6116F),
                 .INIT_26                   (256'h00B6117000B6116F00B6117400B6117300B6113D00B6115300B6112000B6112E),
                 .INIT_27                   (256'h113F00B6116500B6117400B6116500B6116C00B6116500B6114400C0500000C0),
                 .INIT_28                   (256'h112000B6113A00B6112900B6114E00B6112F00B6115900B6112800B6112000B6),
                 .INIT_29                   (256'h112000B6116500B6117400B6116500B6116C00B6116500B6114400C0500000B6),
                 .INIT_2A                   (256'h112F00B6115900B6112800B6112000B6113F00B6114C00B6114C00B6114100B6),
                 .INIT_2B                   (256'h116E00B6116100B6114300C0500000B6112000B6113A00B6112900B6114E00B6),
                 .INIT_2C                   (256'h00C000B6112E00B6116400B6116500B6116C00B6116C00B6116500B6116300B6),
                 .INIT_2D                   (256'h00B6116400B6116500B6117400B6116500B6116C00B6116500B6114400C05000),
                 .INIT_2E                   (256'h116500B6116400B6112000B6116C00B6116C00B6114100C0500000C000B6112E),
                 .INIT_2F                   (256'h00C0500000C000B6112E00B6116400B6116500B6117400B6116500B6116C00B6),
                 .INIT_30                   (256'h00B6112000B6113A00B6116500B6116D00B6117500B6116C00B6116F00B61156),
                 .INIT_31                   (256'h00B6113D00B6112D00B6112000B6112000B6117000B6117500B6113D00B6112B),
                 .INIT_32                   (256'h00B6113D00B6115100B6112000B6112000B6116E00B6117700B6116F00B61164),
                 .INIT_33                   (256'h00B6116C00B6116F00B61156500000C000B6116B00B6116300B6116100B61162),
                 .INIT_34                   (256'h00B6112D00B6112000B6116C00B6116F00B61156500000C000B6112B00B61120),
                 .INIT_35                   (256'h116D00B6116500B6112000B6117400B6116F00B6116C00B6115300C0500000C0),
                 .INIT_36                   (256'h117500B6116100B61150500000C000B6112E00B6117900B6117400B6117000B6),
                 .INIT_37                   (256'h117200B6113D00B6115000B6112000B6112E00B6116400B6116500B6117300B6),
                 .INIT_38                   (256'h116500B61152500000C000B6116500B6116D00B6117500B6117300B6116500B6),
                 .INIT_39                   (256'h00C0500000C000B6112E00B6116400B6116500B6116D00B6117500B6117300B6),
                 .INIT_3A                   (256'h00B6112E00B6116400B6116500B6117000B6117000B6116F00B6117400B61153),
                 .INIT_3B                   (256'h00C0500000C000B6112E00B6116500B6116E00B6116F00B6114400C0500000C0),
                 .INIT_3C                   (256'h00000000500000C000B6112E00B6116400B6116500B6117600B6116100B61153),
                 .INIT_3D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_00                  (256'h2AB0D22DDDD30C2AA8A8B7776AAA2AB76AAA2AB76AAAA2AAAAA30ADDDDDAA308),
                 .INITP_01                  (256'hA2222222222222222222222222222A888C2B0A9222228888B7776AB48B74C2AA),
                 .INITP_02                  (256'h222222228888888888888888888A22222222222222222AAAAAAAAAAAAAAAAA2A),
                 .INITP_03                  (256'h222222222A22A222222222222222228888888888888888888888A22222222222),
                 .INITP_04                  (256'h2222222A8888888888888888888A88888888888888888888888888A222222222),
                 .INITP_05                  (256'hAA222222222222A88888888AA2222222222A2222222222222222222A22222222),
                 .INITP_06                  (256'h22222222222A22222222222A88888A88888A8888888888888888888888888888),
                 .INITP_07                  (256'h0000000000000000000000000A888888AA22222A88888888AA22222222A22222))
     kcpsm6_rom( .ADDRARDADDR               (address_a[13:0]),
                 .ENARDEN                   (enable),
                 .CLKARDCLK                 (clk),
                 .DOADO                     (data_out_a[15:0]),
                 .DOPADOP                   (data_out_a[17:16]), 
                 .DIADI                     (data_in_a[15:0]),
                 .DIPADIP                   (data_in_a[17:16]), 
                 .WEA                       (2'b00),
                 .REGCEAREGCE               (1'b0),
                 .RSTRAMARSTRAM             (1'b0),
                 .RSTREGARSTREG             (1'b0),
                 .ADDRBWRADDR               (address_b[13:0]),
                 .ENBWREN                   (enable_b),
                 .CLKBWRCLK                 (clk_b),
                 .DOBDO                     (data_out_b[15:0]),
                 .DOPBDOP                   (data_out_b[17:16]), 
                 .DIBDI                     (data_in_b[15:0]),
                 .DIPBDIP                   (data_in_b[17:16]), 
                 .WEBWE                     (we_b[3:0]),
                 .REGCEB                    (1'b0),
                 .RSTRAMB                   (1'b0),
                 .RSTREGB                   (1'b0));
    end // v6;  
    // 
    //
    if (C_FAMILY == "7S") begin: akv7 
      //
      assign address_a[13:0] = {address[9:0], 4'b1111};
      assign instruction = data_out_a[17:0];
      assign data_in_a[17:0] = {16'b0000000000000000, address[11:10]};
      assign jtag_dout = data_out_b[17:0];
      //
      if (C_JTAG_LOADER_ENABLE == 0) begin : no_loader
        assign data_in_b[17:0] = data_out_b[17:0];
        assign address_b[13:0] = 14'b11111111111111;
        assign we_b[3:0] = 4'b0000;
        assign enable_b = 1'b0;
        assign rdl = 1'b0;
        assign clk_b = 1'b0;
      end // no_loader;
      //
      if (C_JTAG_LOADER_ENABLE == 1) begin : loader
        assign data_in_b[17:0] = jtag_din[17:0];
        assign address_b[13:0] = {jtag_addr[9:0], 4'b1111};
        assign we_b[3:0] = {jtag_we, jtag_we, jtag_we, jtag_we};
        assign enable_b = jtag_en[0];
        assign rdl = rdl_bus[0];
        assign clk_b = jtag_clk;
      end // loader;
      // 
      RAMB18E1 #(.READ_WIDTH_A              (18),
                 .WRITE_WIDTH_A             (18),
                 .DOA_REG                   (0),
                 .INIT_A                    (18'b000000000000000000),
                 .RSTREG_PRIORITY_A         ("REGCE"),
                 .SRVAL_A                   (18'b000000000000000000),
                 .WRITE_MODE_A              ("WRITE_FIRST"),
                 .READ_WIDTH_B              (18),
                 .WRITE_WIDTH_B             (18),
                 .DOB_REG                   (0),
                 .INIT_B                    (18'b000000000000000000),
                 .RSTREG_PRIORITY_B         ("REGCE"),
                 .SRVAL_B                   (18'b000000000000000000),
                 .WRITE_MODE_B              ("WRITE_FIRST"),
                 .INIT_FILE                 ("NONE"),
                 .SIM_COLLISION_CHECK       ("ALL"),
                 .RAM_MODE                  ("TDP"),
                 .RDADDR_COLLISION_HWCONFIG ("DELAYED_WRITE"),
                 .SIM_DEVICE                ("7SERIES"),
                 .INIT_00                   (256'h202CD1332024D1322015D13100BB012600C5D00110012002D4019406D0011000),
                 .INIT_01                   (256'h2009012600C000630214D20712012020D410940600952009204DD135203DD134),
                 .INIT_02                   (256'hD15900BB027200952009012600C00085024AD207120200952009012600C00352),
                 .INIT_03                   (256'hD15900BB02922009012600C002D1D20712052009012600C002BA2037D1792037),
                 .INIT_04                   (256'hD12B00BB02FF2009012600C002E4D20712062009012600C002BA2047D1792047),
                 .INIT_05                   (256'h204E0346D2071208204E033AD2071207204E2060D1712060D151205CD12D2058),
                 .INIT_06                   (256'h207FD1532073D1702073D15091022063D00190042083D40494062009012600C0),
                 .INIT_07                   (256'h12042063036B2063038D607DD4089406607695011508D20712032063207FD173),
                 .INIT_08                   (256'hD20712042085208ED173208ED15391022085D0019004500003B25000039FD207),
                 .INIT_09                   (256'h209620A6D13420A4D13320A2D13220A0D13100BB01EE500003BF609195011510),
                 .INIT_0A                   (256'h112000B6116700B6117300B6114D00C0D309130320A7130220A7130120A71300),
                 .INIT_0B                   (256'h5000910220BBD00190045000D10360B6D0019005500000C000B61131013000B6),
                 .INIT_0C                   (256'h116900B6116400B6117500B6114100B61120010300C0500000B6110A00B6110D),
                 .INIT_0D                   (256'h116700B6116100B6117300B6117300B6116500B6114D00B6112000B6116F00B6),
                 .INIT_0E                   (256'h116400B6117200B6116F00B6116300B6116500B6115200B6112000B6116500B6),
                 .INIT_0F                   (256'h00C000B6113000B6112E00B6113100B6117600B6112000B6117200B6116500B6),
                 .INIT_10                   (256'h00B600B600B600B600B600B600B600B600B600B600B600B6113D500000C00103),
                 .INIT_11                   (256'h00B600B600B600B600B600B600B600B600B600B600B600B600B600B600B600B6),
                 .INIT_12                   (256'h116C00B6115000B6112000B6112900B6113100C0500000C000B600B600B600B6),
                 .INIT_13                   (256'h117300B6116500B6116D00B6112000B6116100B6112000B6117900B6116100B6),
                 .INIT_14                   (256'h00B6112000B6112900B6113200C000B6116500B6116700B6116100B6117300B6),
                 .INIT_15                   (256'h00B6116100B6112000B6116400B6117200B6116F00B6116300B6116500B61152),
                 .INIT_16                   (256'h00B6116500B6116700B6116100B6117300B6117300B6116500B6116D00B61120),
                 .INIT_17                   (256'h117400B6116500B6116C00B6116500B6114400B6112000B6112900B6113300C0),
                 .INIT_18                   (256'h117300B6117300B6116500B6116D00B6112000B6116100B6112000B6116500B6),
                 .INIT_19                   (256'h00B6114400B6112000B6112900B6113400C000B6116500B6116700B6116100B6),
                 .INIT_1A                   (256'h00B6116C00B6116100B6112000B6116500B6117400B6116500B6116C00B61165),
                 .INIT_1B                   (256'h00B6116700B6116100B6117300B6117300B6116500B6116D00B6112000B6116C),
                 .INIT_1C                   (256'h116C00B6116F00B6115600B6112000B6112900B6113500C000B6117300B61165),
                 .INIT_1D                   (256'h117400B6116E00B6116F00B6116300B6112000B6116500B6116D00B6117500B6),
                 .INIT_1E                   (256'h115300C0500000B6112000B6113E00C000C000B6116C00B6116F00B6117200B6),
                 .INIT_1F                   (256'h117300B6116D00B6112000B6117400B6116300B6116500B6116C00B6116500B6),
                 .INIT_20                   (256'h113A00B6112900B6113400B6112D00B6113100B6112800B6112000B6116700B6),
                 .INIT_21                   (256'h00B6116E00B6116900B6117900B6116100B6116C00B61150500000B6112000B6),
                 .INIT_22                   (256'h00B6117000B6113D00B6115000B6112000B6112E00B6112E00B6112E00B61167),
                 .INIT_23                   (256'h00B6113D00B6115300B6112000B6112000B6116500B6117300B6117500B61161),
                 .INIT_24                   (256'h00B6116300B6116500B61152500000C000B6117000B6116F00B6117400B61173),
                 .INIT_25                   (256'h00B6112E00B6112E00B6116700B6116E00B6116900B6116400B6117200B6116F),
                 .INIT_26                   (256'h00B6117000B6116F00B6117400B6117300B6113D00B6115300B6112000B6112E),
                 .INIT_27                   (256'h113F00B6116500B6117400B6116500B6116C00B6116500B6114400C0500000C0),
                 .INIT_28                   (256'h112000B6113A00B6112900B6114E00B6112F00B6115900B6112800B6112000B6),
                 .INIT_29                   (256'h112000B6116500B6117400B6116500B6116C00B6116500B6114400C0500000B6),
                 .INIT_2A                   (256'h112F00B6115900B6112800B6112000B6113F00B6114C00B6114C00B6114100B6),
                 .INIT_2B                   (256'h116E00B6116100B6114300C0500000B6112000B6113A00B6112900B6114E00B6),
                 .INIT_2C                   (256'h00C000B6112E00B6116400B6116500B6116C00B6116C00B6116500B6116300B6),
                 .INIT_2D                   (256'h00B6116400B6116500B6117400B6116500B6116C00B6116500B6114400C05000),
                 .INIT_2E                   (256'h116500B6116400B6112000B6116C00B6116C00B6114100C0500000C000B6112E),
                 .INIT_2F                   (256'h00C0500000C000B6112E00B6116400B6116500B6117400B6116500B6116C00B6),
                 .INIT_30                   (256'h00B6112000B6113A00B6116500B6116D00B6117500B6116C00B6116F00B61156),
                 .INIT_31                   (256'h00B6113D00B6112D00B6112000B6112000B6117000B6117500B6113D00B6112B),
                 .INIT_32                   (256'h00B6113D00B6115100B6112000B6112000B6116E00B6117700B6116F00B61164),
                 .INIT_33                   (256'h00B6116C00B6116F00B61156500000C000B6116B00B6116300B6116100B61162),
                 .INIT_34                   (256'h00B6112D00B6112000B6116C00B6116F00B61156500000C000B6112B00B61120),
                 .INIT_35                   (256'h116D00B6116500B6112000B6117400B6116F00B6116C00B6115300C0500000C0),
                 .INIT_36                   (256'h117500B6116100B61150500000C000B6112E00B6117900B6117400B6117000B6),
                 .INIT_37                   (256'h117200B6113D00B6115000B6112000B6112E00B6116400B6116500B6117300B6),
                 .INIT_38                   (256'h116500B61152500000C000B6116500B6116D00B6117500B6117300B6116500B6),
                 .INIT_39                   (256'h00C0500000C000B6112E00B6116400B6116500B6116D00B6117500B6117300B6),
                 .INIT_3A                   (256'h00B6112E00B6116400B6116500B6117000B6117000B6116F00B6117400B61153),
                 .INIT_3B                   (256'h00C0500000C000B6112E00B6116500B6116E00B6116F00B6114400C0500000C0),
                 .INIT_3C                   (256'h00000000500000C000B6112E00B6116400B6116500B6117600B6116100B61153),
                 .INIT_3D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_00                  (256'h2AB0D22DDDD30C2AA8A8B7776AAA2AB76AAA2AB76AAAA2AAAAA30ADDDDDAA308),
                 .INITP_01                  (256'hA2222222222222222222222222222A888C2B0A9222228888B7776AB48B74C2AA),
                 .INITP_02                  (256'h222222228888888888888888888A22222222222222222AAAAAAAAAAAAAAAAA2A),
                 .INITP_03                  (256'h222222222A22A222222222222222228888888888888888888888A22222222222),
                 .INITP_04                  (256'h2222222A8888888888888888888A88888888888888888888888888A222222222),
                 .INITP_05                  (256'hAA222222222222A88888888AA2222222222A2222222222222222222A22222222),
                 .INITP_06                  (256'h22222222222A22222222222A88888A88888A8888888888888888888888888888),
                 .INITP_07                  (256'h0000000000000000000000000A888888AA22222A88888888AA22222222A22222))
     kcpsm6_rom( .ADDRARDADDR               (address_a[13:0]),
                 .ENARDEN                   (enable),
                 .CLKARDCLK                 (clk),
                 .DOADO                     (data_out_a[15:0]),
                 .DOPADOP                   (data_out_a[17:16]), 
                 .DIADI                     (data_in_a[15:0]),
                 .DIPADIP                   (data_in_a[17:16]), 
                 .WEA                       (2'b00),
                 .REGCEAREGCE               (1'b0),
                 .RSTRAMARSTRAM             (1'b0),
                 .RSTREGARSTREG             (1'b0),
                 .ADDRBWRADDR               (address_b[13:0]),
                 .ENBWREN                   (enable_b),
                 .CLKBWRCLK                 (clk_b),
                 .DOBDO                     (data_out_b[15:0]),
                 .DOPBDOP                   (data_out_b[17:16]), 
                 .DIBDI                     (data_in_b[15:0]),
                 .DIPBDIP                   (data_in_b[17:16]), 
                 .WEBWE                     (we_b[3:0]),
                 .REGCEB                    (1'b0),
                 .RSTRAMB                   (1'b0),
                 .RSTREGB                   (1'b0));
    end // akv7;  
    // 
  end // ram_1k_generate;
endgenerate
//  
generate
  if (C_RAM_SIZE_KWORDS == 2) begin : ram_2k_generate 
    //
    if (C_FAMILY == "S6") begin: s6 
      //
      assign address_a[13:0] = {address[10:0], 3'b000};
      assign instruction = {data_out_a_h[32], data_out_a_h[7:0], data_out_a_l[32], data_out_a_l[7:0]};
      assign data_in_a = {35'b00000000000000000000000000000000000, address[11]};
      assign jtag_dout = {data_out_b_h[32], data_out_b_h[7:0], data_out_b_l[32], data_out_b_l[7:0]};
      //
      if (C_JTAG_LOADER_ENABLE == 0) begin : no_loader
        assign data_in_b_l = {3'b000, data_out_b_l[32], 24'b000000000000000000000000, data_out_b_l[7:0]};
        assign data_in_b_h = {3'b000, data_out_b_h[32], 24'b000000000000000000000000, data_out_b_h[7:0]};
        assign address_b[13:0] = 14'b00000000000000;
        assign we_b[3:0] = 4'b0000;
        assign enable_b = 1'b0;
        assign rdl = 1'b0;
        assign clk_b = 1'b0;
      end // no_loader;
      //
      if (C_JTAG_LOADER_ENABLE == 1) begin : loader
        assign data_in_b_h = {3'b000, jtag_din[17], 24'b000000000000000000000000, jtag_din[16:9]};
        assign data_in_b_l = {3'b000, jtag_din[8],  24'b000000000000000000000000, jtag_din[7:0]};
        assign address_b[13:0] = {jtag_addr[10:0], 3'b000};
        assign we_b[3:0] = {jtag_we, jtag_we, jtag_we, jtag_we};
        assign enable_b = jtag_en[0];
        assign rdl = rdl_bus[0];
        assign clk_b = jtag_clk;
      end // loader;
      // 
      RAMB16BWER #(.DATA_WIDTH_A        (9),
                   .DOA_REG             (0),
                   .EN_RSTRAM_A         ("FALSE"),
                   .INIT_A              (9'b000000000),
                   .RST_PRIORITY_A      ("CE"),
                   .SRVAL_A             (9'b000000000),
                   .WRITE_MODE_A        ("WRITE_FIRST"),
                   .DATA_WIDTH_B        (9),
                   .DOB_REG             (0),
                   .EN_RSTRAM_B         ("FALSE"),
                   .INIT_B              (9'b000000000),
                   .RST_PRIORITY_B      ("CE"),
                   .SRVAL_B             (9'b000000000),
                   .WRITE_MODE_B        ("WRITE_FIRST"),
                   .RSTTYPE             ("SYNC"),
                   .INIT_FILE           ("NONE"),
                   .SIM_COLLISION_CHECK ("ALL"),
                   .SIM_DEVICE          ("SPARTAN6"),
                   .INIT_00             (256'h0926C06314070120100695094D353D342C3324321531BB26C501010201060100),
                   .INIT_01             (256'h59BB920926C0D107050926C0BA37793759BB72950926C0854A0702950926C052),
                   .INIT_02             (256'h4E4607084E3A07074E607160515C2D582BBBFF0926C0E407060926C0BA477947),
                   .INIT_03             (256'h04636B638D7D08067601080703637F737F5373707350026301048304060926C0),
                   .INIT_04             (256'h96A634A433A232A031BBEE00BF9101100704858E738E530285010400B2009F07),
                   .INIT_05             (256'h0002BB01040003B6010500C0B63130B620B667B673B64DC00903A702A701A700),
                   .INIT_06             (256'h67B661B673B673B665B64DB620B66FB669B664B675B641B62003C000B60AB60D),
                   .INIT_07             (256'hC0B630B62EB631B676B620B672B665B664B672B66FB663B665B652B620B665B6),
                   .INIT_08             (256'hB6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B63D00C003),
                   .INIT_09             (256'h73B665B66DB620B661B620B679B661B66CB650B620B629B631C000C0B6B6B6B6),
                   .INIT_0A             (256'hB661B620B664B672B66FB663B665B652B620B629B632C0B665B667B661B673B6),
                   .INIT_0B             (256'h74B665B66CB665B644B620B629B633C0B665B667B661B673B673B665B66DB620),
                   .INIT_0C             (256'hB644B620B629B634C0B665B667B661B673B673B665B66DB620B661B620B665B6),
                   .INIT_0D             (256'hB667B661B673B673B665B66DB620B66CB66CB661B620B665B674B665B66CB665),
                   .INIT_0E             (256'h74B66EB66FB663B620B665B66DB675B66CB66FB656B620B629B635C0B673B665),
                   .INIT_0F             (256'h73B66DB620B674B663B665B66CB665B653C000B620B63EC0C0B66CB66FB672B6),
                   .INIT_10             (256'hB66EB669B679B661B66CB65000B620B63AB629B634B62DB631B628B620B667B6),
                   .INIT_11             (256'hB63DB653B620B620B665B673B675B661B670B63DB650B620B62EB62EB62EB667),
                   .INIT_12             (256'hB62EB62EB667B66EB669B664B672B66FB663B665B65200C0B670B66FB674B673),
                   .INIT_13             (256'h3FB665B674B665B66CB665B644C000C0B670B66FB674B673B63DB653B620B62E),
                   .INIT_14             (256'h20B665B674B665B66CB665B644C000B620B63AB629B64EB62FB659B628B620B6),
                   .INIT_15             (256'h6EB661B643C000B620B63AB629B64EB62FB659B628B620B63FB64CB64CB641B6),
                   .INIT_16             (256'hB664B665B674B665B66CB665B644C000C0B62EB664B665B66CB66CB665B663B6),
                   .INIT_17             (256'hC000C0B62EB664B665B674B665B66CB665B664B620B66CB66CB641C000C0B62E),
                   .INIT_18             (256'hB63DB62DB620B620B670B675B63DB62BB620B63AB665B66DB675B66CB66FB656),
                   .INIT_19             (256'hB66CB66FB65600C0B66BB663B661B662B63DB651B620B620B66EB677B66FB664),
                   .INIT_1A             (256'h6DB665B620B674B66FB66CB653C000C0B62DB620B66CB66FB65600C0B62BB620),
                   .INIT_1B             (256'h72B63DB650B620B62EB664B665B673B675B661B65000C0B62EB679B674B670B6),
                   .INIT_1C             (256'hC000C0B62EB664B665B66DB675B673B665B65200C0B665B66DB675B673B665B6),
                   .INIT_1D             (256'hC000C0B62EB665B66EB66FB644C000C0B62EB664B665B670B670B66FB674B653),
                   .INIT_1E             (256'h00000000000000000000000000000000000000C0B62EB664B665B676B661B653),
                   .INIT_1F             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_20             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_21             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_22             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_23             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_24             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_25             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_26             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_27             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_28             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_29             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2A             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2B             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2C             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2D             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2E             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2F             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_30             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_31             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_32             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_33             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_34             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_35             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_36             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_37             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_38             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_39             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3A             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3B             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3C             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3D             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3E             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3F             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_00            (256'h2AAAAAAAAAAAAAC54206AAD52AAB0B0A28615602442A88228822840540055500),
                   .INITP_01            (256'hAAAA8A2AAAAAAAA555555555552AAAAAAAAA5555555554AAAAAAAA8000000009),
                   .INITP_02            (256'h0AAAAAA155542AAAA8AAAAAAAAA8AAAAAAA8555555555455555555555552AAAA),
                   .INITP_03            (256'h00000000000005550AA855550AAAA2AAAAAAA8AAAAA855455455555555555555),
                   .INITP_04            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_05            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_06            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_07            (256'h0000000000000000000000000000000000000000000000000000000000000000))
     kcpsm6_rom_l( .ADDRA               (address_a[13:0]),
                   .ENA                 (enable),
                   .CLKA                (clk),
                   .DOA                 (data_out_a_l[31:0]),
                   .DOPA                (data_out_a_l[35:32]), 
                   .DIA                 (data_in_a[31:0]),
                   .DIPA                (data_in_a[35:32]), 
                   .WEA                 (4'b0000),
                   .REGCEA              (1'b0),
                   .RSTA                (1'b0),
                   .ADDRB               (address_b[13:0]),
                   .ENB                 (enable_b),
                   .CLKB                (clk_b),
                   .DOB                 (data_out_b_l[31:0]),
                   .DOPB                (data_out_b_l[35:32]), 
                   .DIB                 (data_in_b_l[31:0]),
                   .DIPB                (data_in_b_l[35:32]), 
                   .WEB                 (we_b[3:0]),
                   .REGCEB              (1'b0),
                   .RSTB                (1'b0));
      // 
      RAMB16BWER #(.DATA_WIDTH_A        (9),
                   .DOA_REG             (0),
                   .EN_RSTRAM_A         ("FALSE"),
                   .INIT_A              (9'b000000000),
                   .RST_PRIORITY_A      ("CE"),
                   .SRVAL_A             (9'b000000000),
                   .WRITE_MODE_A        ("WRITE_FIRST"),
                   .DATA_WIDTH_B        (9),
                   .DOB_REG             (0),
                   .EN_RSTRAM_B         ("FALSE"),
                   .INIT_B              (9'b000000000),
                   .RST_PRIORITY_B      ("CE"),
                   .SRVAL_B             (9'b000000000),
                   .WRITE_MODE_B        ("WRITE_FIRST"),
                   .RSTTYPE             ("SYNC"),
                   .INIT_FILE           ("NONE"),
                   .SIM_COLLISION_CHECK ("ALL"),
                   .SIM_DEVICE          ("SPARTAN6"),
                   .INIT_00             (256'h10000000016909906A4A001090E890E890E890E890E80000006808906A4A6808),
                   .INIT_01             (256'hE800011000000169091000000190E890E8000100100000000169090010000001),
                   .INIT_02             (256'h10016909100169091090E890E890E890E800011000000169091000000190E890),
                   .INIT_03             (256'h0910011001B06A4AB0CA0A69091090E890E890E890E848906848906A4A100000),
                   .INIT_04             (256'h1090E890E890E890E800002801B0CA0A69091090E890E8489068482801280169),
                   .INIT_05             (256'h28489068482868B0684828000088000008000800080008006909100910091009),
                   .INIT_06             (256'h0800080008000800080008000800080008000800080008000800002800080008),
                   .INIT_07             (256'h0000080008000800080008000800080008000800080008000800080008000800),
                   .INIT_08             (256'h0000000000000000000000000000000000000000000000000000000008280000),
                   .INIT_09             (256'h0800080008000800080008000800080008000800080008000800280000000000),
                   .INIT_0A             (256'h0008000800080008000800080008000800080008000800000800080008000800),
                   .INIT_0B             (256'h0800080008000800080008000800080000080008000800080008000800080008),
                   .INIT_0C             (256'h0008000800080008000008000800080008000800080008000800080008000800),
                   .INIT_0D             (256'h0008000800080008000800080008000800080008000800080008000800080008),
                   .INIT_0E             (256'h0800080008000800080008000800080008000800080008000800080000080008),
                   .INIT_0F             (256'h0800080008000800080008000800080008002800080008000000080008000800),
                   .INIT_10             (256'h0008000800080008000800082800080008000800080008000800080008000800),
                   .INIT_11             (256'h0008000800080008000800080008000800080008000800080008000800080008),
                   .INIT_12             (256'h0008000800080008000800080008000800080008000828000008000800080008),
                   .INIT_13             (256'h0800080008000800080008000800280000080008000800080008000800080008),
                   .INIT_14             (256'h0800080008000800080008000800280008000800080008000800080008000800),
                   .INIT_15             (256'h0800080008002800080008000800080008000800080008000800080008000800),
                   .INIT_16             (256'h0008000800080008000800080008002800000800080008000800080008000800),
                   .INIT_17             (256'h0028000008000800080008000800080008000800080008000800080028000008),
                   .INIT_18             (256'h0008000800080008000800080008000800080008000800080008000800080008),
                   .INIT_19             (256'h0008000800082800000800080008000800080008000800080008000800080008),
                   .INIT_1A             (256'h0800080008000800080008000800280000080008000800080008280000080008),
                   .INIT_1B             (256'h0800080008000800080008000800080008000800082800000800080008000800),
                   .INIT_1C             (256'h0028000008000800080008000800080008000828000008000800080008000800),
                   .INIT_1D             (256'h0028000008000800080008000800280000080008000800080008000800080008),
                   .INIT_1E             (256'h0000000000000000000000000000000000002800000800080008000800080008),
                   .INIT_1F             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_20             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_21             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_22             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_23             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_24             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_25             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_26             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_27             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_28             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_29             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2A             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2B             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2C             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2D             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2E             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2F             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_30             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_31             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_32             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_33             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_34             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_35             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_36             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_37             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_38             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_39             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3A             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3B             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3C             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3D             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3E             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3F             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_00            (256'hD55555555555557AA73955AAD57CB49F7C96A927EED57F7D7F7D7FDFFD3AABD2),
                   .INITP_01            (256'h555575D55555555AAAAAAAAAAAD555555555AAAAAAAAAB555555557FFFFFFFF7),
                   .INITP_02            (256'hF555555EAAABD55557555555555755555557AAAAAAAAABAAAAAAAAAAAAAD5555),
                   .INITP_03            (256'h0000000000003AAAF557AAAAF5555D55555557555557AABAABAAAAAAAAAAAAAA),
                   .INITP_04            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_05            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_06            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_07            (256'h0000000000000000000000000000000000000000000000000000000000000000))
     kcpsm6_rom_h( .ADDRA               (address_a[13:0]),
                   .ENA                 (enable),
                   .CLKA                (clk),
                   .DOA                 (data_out_a_h[31:0]),
                   .DOPA                (data_out_a_h[35:32]), 
                   .DIA                 (data_in_a[31:0]),
                   .DIPA                (data_in_a[35:32]), 
                   .WEA                 (4'b0000),
                   .REGCEA              (1'b0),
                   .RSTA                (1'b0),
                   .ADDRB               (address_b[13:0]),
                   .ENB                 (enable_b),
                   .CLKB                (clk_b),
                   .DOB                 (data_out_b_h[31:0]),
                   .DOPB                (data_out_b_h[35:32]), 
                   .DIB                 (data_in_b_h[31:0]),
                   .DIPB                (data_in_b_h[35:32]), 
                   .WEB                 (we_b[3:0]),
                   .REGCEB              (1'b0),
                   .RSTB                (1'b0));
    end // s6;
    // 
    // 
    if (C_FAMILY == "V6") begin: v6 
      //
      assign address_a = {1'b1, address[10:0], 4'b1111};
      assign instruction = {data_out_a[33:32], data_out_a[15:0]};
      assign data_in_a = {35'b00000000000000000000000000000000000, address[11]};
      assign jtag_dout = {data_out_b[33:32], data_out_b[15:0]};
      //
      if (C_JTAG_LOADER_ENABLE == 0) begin : no_loader
        assign data_in_b = {2'b00, data_out_b[33:32], 16'b0000000000000000, data_out_b[15:0]};
        assign address_b = 16'b1111111111111111;
        assign we_b = 8'b00000000;
        assign enable_b = 1'b0;
        assign rdl = 1'b0;
        assign clk_b = 1'b0;
      end // no_loader;
      //
      if (C_JTAG_LOADER_ENABLE == 1) begin : loader
        assign data_in_b = {2'b00, jtag_din[17:16], 16'b0000000000000000, jtag_din[15:0]};
        assign address_b = {1'b1, jtag_addr[10:0], 4'b1111};
        assign we_b = {jtag_we, jtag_we, jtag_we, jtag_we, jtag_we, jtag_we, jtag_we, jtag_we};
        assign enable_b = jtag_en[0];
        assign rdl = rdl_bus[0];
        assign clk_b = jtag_clk;
      end // loader;
      // 
      RAMB36E1 #(.READ_WIDTH_A              (18),
                 .WRITE_WIDTH_A             (18),
                 .DOA_REG                   (0),
                 .INIT_A                    (36'h000000000),
                 .RSTREG_PRIORITY_A         ("REGCE"),
                 .SRVAL_A                   (36'h000000000),
                 .WRITE_MODE_A              ("WRITE_FIRST"),
                 .READ_WIDTH_B              (18),
                 .WRITE_WIDTH_B             (18),
                 .DOB_REG                   (0),
                 .INIT_B                    (36'h000000000),
                 .RSTREG_PRIORITY_B         ("REGCE"),
                 .SRVAL_B                   (36'h000000000),
                 .WRITE_MODE_B              ("WRITE_FIRST"),
                 .INIT_FILE                 ("NONE"),
                 .SIM_COLLISION_CHECK       ("ALL"),
                 .RAM_MODE                  ("TDP"),
                 .RDADDR_COLLISION_HWCONFIG ("DELAYED_WRITE"),
                 .EN_ECC_READ               ("FALSE"),
                 .EN_ECC_WRITE              ("FALSE"),
                 .RAM_EXTENSION_A           ("NONE"),
                 .RAM_EXTENSION_B           ("NONE"),
                 .SIM_DEVICE                ("VIRTEX6"),
                 .INIT_00                   (256'h202CD1332024D1322015D13100BB012600C5D00110012002D4019406D0011000),
                 .INIT_01                   (256'h2009012600C000630214D20712012020D410940600952009204DD135203DD134),
                 .INIT_02                   (256'hD15900BB027200952009012600C00085024AD207120200952009012600C00352),
                 .INIT_03                   (256'hD15900BB02922009012600C002D1D20712052009012600C002BA2037D1792037),
                 .INIT_04                   (256'hD12B00BB02FF2009012600C002E4D20712062009012600C002BA2047D1792047),
                 .INIT_05                   (256'h204E0346D2071208204E033AD2071207204E2060D1712060D151205CD12D2058),
                 .INIT_06                   (256'h207FD1532073D1702073D15091022063D00190042083D40494062009012600C0),
                 .INIT_07                   (256'h12042063036B2063038D607DD4089406607695011508D20712032063207FD173),
                 .INIT_08                   (256'hD20712042085208ED173208ED15391022085D0019004500003B25000039FD207),
                 .INIT_09                   (256'h209620A6D13420A4D13320A2D13220A0D13100BB01EE500003BF609195011510),
                 .INIT_0A                   (256'h112000B6116700B6117300B6114D00C0D309130320A7130220A7130120A71300),
                 .INIT_0B                   (256'h5000910220BBD00190045000D10360B6D0019005500000C000B61131013000B6),
                 .INIT_0C                   (256'h116900B6116400B6117500B6114100B61120010300C0500000B6110A00B6110D),
                 .INIT_0D                   (256'h116700B6116100B6117300B6117300B6116500B6114D00B6112000B6116F00B6),
                 .INIT_0E                   (256'h116400B6117200B6116F00B6116300B6116500B6115200B6112000B6116500B6),
                 .INIT_0F                   (256'h00C000B6113000B6112E00B6113100B6117600B6112000B6117200B6116500B6),
                 .INIT_10                   (256'h00B600B600B600B600B600B600B600B600B600B600B600B6113D500000C00103),
                 .INIT_11                   (256'h00B600B600B600B600B600B600B600B600B600B600B600B600B600B600B600B6),
                 .INIT_12                   (256'h116C00B6115000B6112000B6112900B6113100C0500000C000B600B600B600B6),
                 .INIT_13                   (256'h117300B6116500B6116D00B6112000B6116100B6112000B6117900B6116100B6),
                 .INIT_14                   (256'h00B6112000B6112900B6113200C000B6116500B6116700B6116100B6117300B6),
                 .INIT_15                   (256'h00B6116100B6112000B6116400B6117200B6116F00B6116300B6116500B61152),
                 .INIT_16                   (256'h00B6116500B6116700B6116100B6117300B6117300B6116500B6116D00B61120),
                 .INIT_17                   (256'h117400B6116500B6116C00B6116500B6114400B6112000B6112900B6113300C0),
                 .INIT_18                   (256'h117300B6117300B6116500B6116D00B6112000B6116100B6112000B6116500B6),
                 .INIT_19                   (256'h00B6114400B6112000B6112900B6113400C000B6116500B6116700B6116100B6),
                 .INIT_1A                   (256'h00B6116C00B6116100B6112000B6116500B6117400B6116500B6116C00B61165),
                 .INIT_1B                   (256'h00B6116700B6116100B6117300B6117300B6116500B6116D00B6112000B6116C),
                 .INIT_1C                   (256'h116C00B6116F00B6115600B6112000B6112900B6113500C000B6117300B61165),
                 .INIT_1D                   (256'h117400B6116E00B6116F00B6116300B6112000B6116500B6116D00B6117500B6),
                 .INIT_1E                   (256'h115300C0500000B6112000B6113E00C000C000B6116C00B6116F00B6117200B6),
                 .INIT_1F                   (256'h117300B6116D00B6112000B6117400B6116300B6116500B6116C00B6116500B6),
                 .INIT_20                   (256'h113A00B6112900B6113400B6112D00B6113100B6112800B6112000B6116700B6),
                 .INIT_21                   (256'h00B6116E00B6116900B6117900B6116100B6116C00B61150500000B6112000B6),
                 .INIT_22                   (256'h00B6117000B6113D00B6115000B6112000B6112E00B6112E00B6112E00B61167),
                 .INIT_23                   (256'h00B6113D00B6115300B6112000B6112000B6116500B6117300B6117500B61161),
                 .INIT_24                   (256'h00B6116300B6116500B61152500000C000B6117000B6116F00B6117400B61173),
                 .INIT_25                   (256'h00B6112E00B6112E00B6116700B6116E00B6116900B6116400B6117200B6116F),
                 .INIT_26                   (256'h00B6117000B6116F00B6117400B6117300B6113D00B6115300B6112000B6112E),
                 .INIT_27                   (256'h113F00B6116500B6117400B6116500B6116C00B6116500B6114400C0500000C0),
                 .INIT_28                   (256'h112000B6113A00B6112900B6114E00B6112F00B6115900B6112800B6112000B6),
                 .INIT_29                   (256'h112000B6116500B6117400B6116500B6116C00B6116500B6114400C0500000B6),
                 .INIT_2A                   (256'h112F00B6115900B6112800B6112000B6113F00B6114C00B6114C00B6114100B6),
                 .INIT_2B                   (256'h116E00B6116100B6114300C0500000B6112000B6113A00B6112900B6114E00B6),
                 .INIT_2C                   (256'h00C000B6112E00B6116400B6116500B6116C00B6116C00B6116500B6116300B6),
                 .INIT_2D                   (256'h00B6116400B6116500B6117400B6116500B6116C00B6116500B6114400C05000),
                 .INIT_2E                   (256'h116500B6116400B6112000B6116C00B6116C00B6114100C0500000C000B6112E),
                 .INIT_2F                   (256'h00C0500000C000B6112E00B6116400B6116500B6117400B6116500B6116C00B6),
                 .INIT_30                   (256'h00B6112000B6113A00B6116500B6116D00B6117500B6116C00B6116F00B61156),
                 .INIT_31                   (256'h00B6113D00B6112D00B6112000B6112000B6117000B6117500B6113D00B6112B),
                 .INIT_32                   (256'h00B6113D00B6115100B6112000B6112000B6116E00B6117700B6116F00B61164),
                 .INIT_33                   (256'h00B6116C00B6116F00B61156500000C000B6116B00B6116300B6116100B61162),
                 .INIT_34                   (256'h00B6112D00B6112000B6116C00B6116F00B61156500000C000B6112B00B61120),
                 .INIT_35                   (256'h116D00B6116500B6112000B6117400B6116F00B6116C00B6115300C0500000C0),
                 .INIT_36                   (256'h117500B6116100B61150500000C000B6112E00B6117900B6117400B6117000B6),
                 .INIT_37                   (256'h117200B6113D00B6115000B6112000B6112E00B6116400B6116500B6117300B6),
                 .INIT_38                   (256'h116500B61152500000C000B6116500B6116D00B6117500B6117300B6116500B6),
                 .INIT_39                   (256'h00C0500000C000B6112E00B6116400B6116500B6116D00B6117500B6117300B6),
                 .INIT_3A                   (256'h00B6112E00B6116400B6116500B6117000B6117000B6116F00B6117400B61153),
                 .INIT_3B                   (256'h00C0500000C000B6112E00B6116500B6116E00B6116F00B6114400C0500000C0),
                 .INIT_3C                   (256'h00000000500000C000B6112E00B6116400B6116500B6117600B6116100B61153),
                 .INIT_3D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_40                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_41                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_42                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_43                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_44                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_45                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_46                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_47                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_48                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_49                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_50                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_51                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_52                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_53                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_54                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_55                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_56                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_57                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_58                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_59                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_60                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_61                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_62                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_63                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_64                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_65                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_66                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_67                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_68                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_69                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_70                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_71                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_72                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_73                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_74                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_75                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_76                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_77                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_78                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_79                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_00                  (256'h2AB0D22DDDD30C2AA8A8B7776AAA2AB76AAA2AB76AAAA2AAAAA30ADDDDDAA308),
                 .INITP_01                  (256'hA2222222222222222222222222222A888C2B0A9222228888B7776AB48B74C2AA),
                 .INITP_02                  (256'h222222228888888888888888888A22222222222222222AAAAAAAAAAAAAAAAA2A),
                 .INITP_03                  (256'h222222222A22A222222222222222228888888888888888888888A22222222222),
                 .INITP_04                  (256'h2222222A8888888888888888888A88888888888888888888888888A222222222),
                 .INITP_05                  (256'hAA222222222222A88888888AA2222222222A2222222222222222222A22222222),
                 .INITP_06                  (256'h22222222222A22222222222A88888A88888A8888888888888888888888888888),
                 .INITP_07                  (256'h0000000000000000000000000A888888AA22222A88888888AA22222222A22222),
                 .INITP_08                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_09                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0A                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0B                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0C                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0D                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0E                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0F                  (256'h0000000000000000000000000000000000000000000000000000000000000000))
     kcpsm6_rom( .ADDRARDADDR               (address_a),
                 .ENARDEN                   (enable),
                 .CLKARDCLK                 (clk),
                 .DOADO                     (data_out_a[31:0]),
                 .DOPADOP                   (data_out_a[35:32]), 
                 .DIADI                     (data_in_a[31:0]),
                 .DIPADIP                   (data_in_a[35:32]), 
                 .WEA                       (4'b0000),
                 .REGCEAREGCE               (1'b0),
                 .RSTRAMARSTRAM             (1'b0),
                 .RSTREGARSTREG             (1'b0),
                 .ADDRBWRADDR               (address_b),
                 .ENBWREN                   (enable_b),
                 .CLKBWRCLK                 (clk_b),
                 .DOBDO                     (data_out_b[31:0]),
                 .DOPBDOP                   (data_out_b[35:32]), 
                 .DIBDI                     (data_in_b[31:0]),
                 .DIPBDIP                   (data_in_b[35:32]), 
                 .WEBWE                     (we_b),
                 .REGCEB                    (1'b0),
                 .RSTRAMB                   (1'b0),
                 .RSTREGB                   (1'b0),
                 .CASCADEINA                (1'b0),
                 .CASCADEINB                (1'b0),
                 .CASCADEOUTA               (),
                 .CASCADEOUTB               (),
                 .DBITERR                   (),
                 .ECCPARITY                 (),
                 .RDADDRECC                 (),
                 .SBITERR                   (),
                 .INJECTDBITERR             (1'b0),       
                 .INJECTSBITERR             (1'b0));   
    end // v6;  
    // 
    // 
    if (C_FAMILY == "7S") begin: akv7 
      //
      assign address_a = {1'b1, address[10:0], 4'b1111};
      assign instruction = {data_out_a[33:32], data_out_a[15:0]};
      assign data_in_a = {35'b00000000000000000000000000000000000, address[11]};
      assign jtag_dout = {data_out_b[33:32], data_out_b[15:0]};
      //
      if (C_JTAG_LOADER_ENABLE == 0) begin : no_loader
        assign data_in_b = {2'b00, data_out_b[33:32], 16'b0000000000000000, data_out_b[15:0]};
        assign address_b = 16'b1111111111111111;
        assign we_b = 8'b00000000;
        assign enable_b = 1'b0;
        assign rdl = 1'b0;
        assign clk_b = 1'b0;
      end // no_loader;
      //
      if (C_JTAG_LOADER_ENABLE == 1) begin : loader
        assign data_in_b = {2'b00, jtag_din[17:16], 16'b0000000000000000, jtag_din[15:0]};
        assign address_b = {1'b1, jtag_addr[10:0], 4'b1111};
        assign we_b = {jtag_we, jtag_we, jtag_we, jtag_we, jtag_we, jtag_we, jtag_we, jtag_we};
        assign enable_b = jtag_en[0];
        assign rdl = rdl_bus[0];
        assign clk_b = jtag_clk;
      end // loader;
      // 
      RAMB36E1 #(.READ_WIDTH_A              (18),
                 .WRITE_WIDTH_A             (18),
                 .DOA_REG                   (0),
                 .INIT_A                    (36'h000000000),
                 .RSTREG_PRIORITY_A         ("REGCE"),
                 .SRVAL_A                   (36'h000000000),
                 .WRITE_MODE_A              ("WRITE_FIRST"),
                 .READ_WIDTH_B              (18),
                 .WRITE_WIDTH_B             (18),
                 .DOB_REG                   (0),
                 .INIT_B                    (36'h000000000),
                 .RSTREG_PRIORITY_B         ("REGCE"),
                 .SRVAL_B                   (36'h000000000),
                 .WRITE_MODE_B              ("WRITE_FIRST"),
                 .INIT_FILE                 ("NONE"),
                 .SIM_COLLISION_CHECK       ("ALL"),
                 .RAM_MODE                  ("TDP"),
                 .RDADDR_COLLISION_HWCONFIG ("DELAYED_WRITE"),
                 .EN_ECC_READ               ("FALSE"),
                 .EN_ECC_WRITE              ("FALSE"),
                 .RAM_EXTENSION_A           ("NONE"),
                 .RAM_EXTENSION_B           ("NONE"),
                 .SIM_DEVICE                ("7SERIES"),
                 .INIT_00                   (256'h202CD1332024D1322015D13100BB012600C5D00110012002D4019406D0011000),
                 .INIT_01                   (256'h2009012600C000630214D20712012020D410940600952009204DD135203DD134),
                 .INIT_02                   (256'hD15900BB027200952009012600C00085024AD207120200952009012600C00352),
                 .INIT_03                   (256'hD15900BB02922009012600C002D1D20712052009012600C002BA2037D1792037),
                 .INIT_04                   (256'hD12B00BB02FF2009012600C002E4D20712062009012600C002BA2047D1792047),
                 .INIT_05                   (256'h204E0346D2071208204E033AD2071207204E2060D1712060D151205CD12D2058),
                 .INIT_06                   (256'h207FD1532073D1702073D15091022063D00190042083D40494062009012600C0),
                 .INIT_07                   (256'h12042063036B2063038D607DD4089406607695011508D20712032063207FD173),
                 .INIT_08                   (256'hD20712042085208ED173208ED15391022085D0019004500003B25000039FD207),
                 .INIT_09                   (256'h209620A6D13420A4D13320A2D13220A0D13100BB01EE500003BF609195011510),
                 .INIT_0A                   (256'h112000B6116700B6117300B6114D00C0D309130320A7130220A7130120A71300),
                 .INIT_0B                   (256'h5000910220BBD00190045000D10360B6D0019005500000C000B61131013000B6),
                 .INIT_0C                   (256'h116900B6116400B6117500B6114100B61120010300C0500000B6110A00B6110D),
                 .INIT_0D                   (256'h116700B6116100B6117300B6117300B6116500B6114D00B6112000B6116F00B6),
                 .INIT_0E                   (256'h116400B6117200B6116F00B6116300B6116500B6115200B6112000B6116500B6),
                 .INIT_0F                   (256'h00C000B6113000B6112E00B6113100B6117600B6112000B6117200B6116500B6),
                 .INIT_10                   (256'h00B600B600B600B600B600B600B600B600B600B600B600B6113D500000C00103),
                 .INIT_11                   (256'h00B600B600B600B600B600B600B600B600B600B600B600B600B600B600B600B6),
                 .INIT_12                   (256'h116C00B6115000B6112000B6112900B6113100C0500000C000B600B600B600B6),
                 .INIT_13                   (256'h117300B6116500B6116D00B6112000B6116100B6112000B6117900B6116100B6),
                 .INIT_14                   (256'h00B6112000B6112900B6113200C000B6116500B6116700B6116100B6117300B6),
                 .INIT_15                   (256'h00B6116100B6112000B6116400B6117200B6116F00B6116300B6116500B61152),
                 .INIT_16                   (256'h00B6116500B6116700B6116100B6117300B6117300B6116500B6116D00B61120),
                 .INIT_17                   (256'h117400B6116500B6116C00B6116500B6114400B6112000B6112900B6113300C0),
                 .INIT_18                   (256'h117300B6117300B6116500B6116D00B6112000B6116100B6112000B6116500B6),
                 .INIT_19                   (256'h00B6114400B6112000B6112900B6113400C000B6116500B6116700B6116100B6),
                 .INIT_1A                   (256'h00B6116C00B6116100B6112000B6116500B6117400B6116500B6116C00B61165),
                 .INIT_1B                   (256'h00B6116700B6116100B6117300B6117300B6116500B6116D00B6112000B6116C),
                 .INIT_1C                   (256'h116C00B6116F00B6115600B6112000B6112900B6113500C000B6117300B61165),
                 .INIT_1D                   (256'h117400B6116E00B6116F00B6116300B6112000B6116500B6116D00B6117500B6),
                 .INIT_1E                   (256'h115300C0500000B6112000B6113E00C000C000B6116C00B6116F00B6117200B6),
                 .INIT_1F                   (256'h117300B6116D00B6112000B6117400B6116300B6116500B6116C00B6116500B6),
                 .INIT_20                   (256'h113A00B6112900B6113400B6112D00B6113100B6112800B6112000B6116700B6),
                 .INIT_21                   (256'h00B6116E00B6116900B6117900B6116100B6116C00B61150500000B6112000B6),
                 .INIT_22                   (256'h00B6117000B6113D00B6115000B6112000B6112E00B6112E00B6112E00B61167),
                 .INIT_23                   (256'h00B6113D00B6115300B6112000B6112000B6116500B6117300B6117500B61161),
                 .INIT_24                   (256'h00B6116300B6116500B61152500000C000B6117000B6116F00B6117400B61173),
                 .INIT_25                   (256'h00B6112E00B6112E00B6116700B6116E00B6116900B6116400B6117200B6116F),
                 .INIT_26                   (256'h00B6117000B6116F00B6117400B6117300B6113D00B6115300B6112000B6112E),
                 .INIT_27                   (256'h113F00B6116500B6117400B6116500B6116C00B6116500B6114400C0500000C0),
                 .INIT_28                   (256'h112000B6113A00B6112900B6114E00B6112F00B6115900B6112800B6112000B6),
                 .INIT_29                   (256'h112000B6116500B6117400B6116500B6116C00B6116500B6114400C0500000B6),
                 .INIT_2A                   (256'h112F00B6115900B6112800B6112000B6113F00B6114C00B6114C00B6114100B6),
                 .INIT_2B                   (256'h116E00B6116100B6114300C0500000B6112000B6113A00B6112900B6114E00B6),
                 .INIT_2C                   (256'h00C000B6112E00B6116400B6116500B6116C00B6116C00B6116500B6116300B6),
                 .INIT_2D                   (256'h00B6116400B6116500B6117400B6116500B6116C00B6116500B6114400C05000),
                 .INIT_2E                   (256'h116500B6116400B6112000B6116C00B6116C00B6114100C0500000C000B6112E),
                 .INIT_2F                   (256'h00C0500000C000B6112E00B6116400B6116500B6117400B6116500B6116C00B6),
                 .INIT_30                   (256'h00B6112000B6113A00B6116500B6116D00B6117500B6116C00B6116F00B61156),
                 .INIT_31                   (256'h00B6113D00B6112D00B6112000B6112000B6117000B6117500B6113D00B6112B),
                 .INIT_32                   (256'h00B6113D00B6115100B6112000B6112000B6116E00B6117700B6116F00B61164),
                 .INIT_33                   (256'h00B6116C00B6116F00B61156500000C000B6116B00B6116300B6116100B61162),
                 .INIT_34                   (256'h00B6112D00B6112000B6116C00B6116F00B61156500000C000B6112B00B61120),
                 .INIT_35                   (256'h116D00B6116500B6112000B6117400B6116F00B6116C00B6115300C0500000C0),
                 .INIT_36                   (256'h117500B6116100B61150500000C000B6112E00B6117900B6117400B6117000B6),
                 .INIT_37                   (256'h117200B6113D00B6115000B6112000B6112E00B6116400B6116500B6117300B6),
                 .INIT_38                   (256'h116500B61152500000C000B6116500B6116D00B6117500B6117300B6116500B6),
                 .INIT_39                   (256'h00C0500000C000B6112E00B6116400B6116500B6116D00B6117500B6117300B6),
                 .INIT_3A                   (256'h00B6112E00B6116400B6116500B6117000B6117000B6116F00B6117400B61153),
                 .INIT_3B                   (256'h00C0500000C000B6112E00B6116500B6116E00B6116F00B6114400C0500000C0),
                 .INIT_3C                   (256'h00000000500000C000B6112E00B6116400B6116500B6117600B6116100B61153),
                 .INIT_3D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_40                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_41                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_42                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_43                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_44                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_45                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_46                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_47                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_48                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_49                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_50                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_51                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_52                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_53                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_54                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_55                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_56                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_57                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_58                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_59                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_60                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_61                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_62                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_63                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_64                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_65                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_66                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_67                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_68                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_69                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_70                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_71                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_72                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_73                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_74                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_75                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_76                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_77                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_78                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_79                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_00                  (256'h2AB0D22DDDD30C2AA8A8B7776AAA2AB76AAA2AB76AAAA2AAAAA30ADDDDDAA308),
                 .INITP_01                  (256'hA2222222222222222222222222222A888C2B0A9222228888B7776AB48B74C2AA),
                 .INITP_02                  (256'h222222228888888888888888888A22222222222222222AAAAAAAAAAAAAAAAA2A),
                 .INITP_03                  (256'h222222222A22A222222222222222228888888888888888888888A22222222222),
                 .INITP_04                  (256'h2222222A8888888888888888888A88888888888888888888888888A222222222),
                 .INITP_05                  (256'hAA222222222222A88888888AA2222222222A2222222222222222222A22222222),
                 .INITP_06                  (256'h22222222222A22222222222A88888A88888A8888888888888888888888888888),
                 .INITP_07                  (256'h0000000000000000000000000A888888AA22222A88888888AA22222222A22222),
                 .INITP_08                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_09                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0A                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0B                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0C                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0D                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0E                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0F                  (256'h0000000000000000000000000000000000000000000000000000000000000000))
     kcpsm6_rom( .ADDRARDADDR               (address_a),
                 .ENARDEN                   (enable),
                 .CLKARDCLK                 (clk),
                 .DOADO                     (data_out_a[31:0]),
                 .DOPADOP                   (data_out_a[35:32]), 
                 .DIADI                     (data_in_a[31:0]),
                 .DIPADIP                   (data_in_a[35:32]), 
                 .WEA                       (4'b0000),
                 .REGCEAREGCE               (1'b0),
                 .RSTRAMARSTRAM             (1'b0),
                 .RSTREGARSTREG             (1'b0),
                 .ADDRBWRADDR               (address_b),
                 .ENBWREN                   (enable_b),
                 .CLKBWRCLK                 (clk_b),
                 .DOBDO                     (data_out_b[31:0]),
                 .DOPBDOP                   (data_out_b[35:32]), 
                 .DIBDI                     (data_in_b[31:0]),
                 .DIPBDIP                   (data_in_b[35:32]), 
                 .WEBWE                     (we_b),
                 .REGCEB                    (1'b0),
                 .RSTRAMB                   (1'b0),
                 .RSTREGB                   (1'b0),
                 .CASCADEINA                (1'b0),
                 .CASCADEINB                (1'b0),
                 .CASCADEOUTA               (),
                 .CASCADEOUTB               (),
                 .DBITERR                   (),
                 .ECCPARITY                 (),
                 .RDADDRECC                 (),
                 .SBITERR                   (),
                 .INJECTDBITERR             (1'b0),       
                 .INJECTSBITERR             (1'b0));   
    end // akv7;  
    // 
  end // ram_2k_generate;
endgenerate              
//
generate
  if (C_RAM_SIZE_KWORDS == 4) begin : ram_4k_generate 
    if (C_FAMILY == "S6") begin: s6 
      //
      assign address_a[13:0] = {address[10:0], 3'b000};
      assign data_in_a = 36'b000000000000000000000000000000000000;
      //
      FD s6_a11_flop ( .D      (address[11]),
                       .Q      (pipe_a11),
                       .C      (clk));
      //
      LUT6_2 # (       .INIT   (64'hFF00F0F0CCCCAAAA))
       s6_4k_mux0_lut( .I0     (data_out_a_ll[0]),
                       .I1     (data_out_a_hl[0]),
                       .I2     (data_out_a_ll[1]),
                       .I3     (data_out_a_hl[1]),
                       .I4     (pipe_a11),
                       .I5     (1'b1),
                       .O5     (instruction[0]),
                       .O6     (instruction[1]));
      //
      LUT6_2 # (       .INIT   (64'hFF00F0F0CCCCAAAA))
       s6_4k_mux2_lut( .I0     (data_out_a_ll[2]),
                       .I1     (data_out_a_hl[2]),
                       .I2     (data_out_a_ll[3]),
                       .I3     (data_out_a_hl[3]),
                       .I4     (pipe_a11),
                       .I5     (1'b1),
                       .O5     (instruction[2]),
                       .O6     (instruction[3]));
      //
      LUT6_2 # (       .INIT   (64'hFF00F0F0CCCCAAAA))
       s6_4k_mux4_lut( .I0     (data_out_a_ll[4]),
                       .I1     (data_out_a_hl[4]),
                       .I2     (data_out_a_ll[5]),
                       .I3     (data_out_a_hl[5]),
                       .I4     (pipe_a11),
                       .I5     (1'b1),
                       .O5     (instruction[4]),
                       .O6     (instruction[5]));
      //
      LUT6_2 # (       .INIT   (64'hFF00F0F0CCCCAAAA))
       s6_4k_mux6_lut( .I0     (data_out_a_ll[6]),
                       .I1     (data_out_a_hl[6]),
                       .I2     (data_out_a_ll[7]),
                       .I3     (data_out_a_hl[7]),
                       .I4     (pipe_a11),
                       .I5     (1'b1),
                       .O5     (instruction[6]),
                       .O6     (instruction[7]));
      //
      LUT6_2 # (       .INIT   (64'hFF00F0F0CCCCAAAA))
       s6_4k_mux8_lut( .I0     (data_out_a_ll[32]),
                       .I1     (data_out_a_hl[32]),
                       .I2     (data_out_a_lh[0]),
                       .I3     (data_out_a_hh[0]),
                       .I4     (pipe_a11),
                       .I5     (1'b1),
                       .O5     (instruction[8]),
                       .O6     (instruction[9]));
      //
      LUT6_2 # (       .INIT   (64'hFF00F0F0CCCCAAAA))
      s6_4k_mux10_lut( .I0     (data_out_a_lh[1]),
                       .I1     (data_out_a_hh[1]),
                       .I2     (data_out_a_lh[2]),
                       .I3     (data_out_a_hh[2]),
                       .I4     (pipe_a11),
                       .I5     (1'b1),
                       .O5     (instruction[10]),
                       .O6     (instruction[11]));
      //
      LUT6_2 # (       .INIT   (64'hFF00F0F0CCCCAAAA))
      s6_4k_mux12_lut( .I0     (data_out_a_lh[3]),
                       .I1     (data_out_a_hh[3]),
                       .I2     (data_out_a_lh[4]),
                       .I3     (data_out_a_hh[4]),
                       .I4     (pipe_a11),
                       .I5     (1'b1),
                       .O5     (instruction[12]),
                       .O6     (instruction[13]));
      //
      LUT6_2 # (       .INIT   (64'hFF00F0F0CCCCAAAA))
      s6_4k_mux14_lut( .I0     (data_out_a_lh[5]),
                       .I1     (data_out_a_hh[5]),
                       .I2     (data_out_a_lh[6]),
                       .I3     (data_out_a_hh[6]),
                       .I4     (pipe_a11),
                       .I5     (1'b1),
                       .O5     (instruction[14]),
                       .O6     (instruction[15]));
      //
      LUT6_2 # (       .INIT   (64'hFF00F0F0CCCCAAAA))
      s6_4k_mux16_lut( .I0     (data_out_a_lh[7]),
                       .I1     (data_out_a_hh[7]),
                       .I2     (data_out_a_lh[32]),
                       .I3     (data_out_a_hh[32]),
                       .I4     (pipe_a11),
                       .I5     (1'b1),
                       .O5     (instruction[16]),
                       .O6     (instruction[17]));
      //
      if (C_JTAG_LOADER_ENABLE == 0) begin : no_loader
        assign data_in_b_ll = {3'b000, data_out_b_ll[32], 24'b000000000000000000000000, data_out_b_ll[7:0]};
        assign data_in_b_lh = {3'b000, data_out_b_lh[32], 24'b000000000000000000000000, data_out_b_lh[7:0]};
        assign data_in_b_hl = {3'b000, data_out_b_hl[32], 24'b000000000000000000000000, data_out_b_hl[7:0]};
        assign data_in_b_hh = {3'b000, data_out_b_hh[32], 24'b000000000000000000000000, data_out_b_hh[7:0]};
        assign address_b[13:0] = 14'b00000000000000;
        assign we_b_l[3:0] = 4'b0000;
        assign we_b_h[3:0] = 4'b0000;
        assign enable_b = 1'b0;
        assign rdl = 1'b0;
        assign clk_b = 1'b0;
        assign jtag_dout = {data_out_b_h[32], data_out_b_h[7:0], data_out_b_l[32], data_out_b_l[7:0]};
      end // no_loader;
      //
      if (C_JTAG_LOADER_ENABLE == 1) begin : loader
        assign data_in_b_lh = {3'b000, jtag_din[17], 24'b000000000000000000000000, jtag_din[16:9]};
        assign data_in_b_ll = {3'b000, jtag_din[8],  24'b000000000000000000000000, jtag_din[7:0]};
        assign data_in_b_hh = {3'b000, jtag_din[17], 24'b000000000000000000000000, jtag_din[16:9]};
        assign data_in_b_hl = {3'b000, jtag_din[8],  24'b000000000000000000000000, jtag_din[7:0]};
        assign address_b[13:0] = {jtag_addr[10:0], 3'b000};
        //
        LUT6_2 # (         .INIT   (64'h8000000020000000))
        s6_4k_jtag_we_lut( .I0     (jtag_we),
                           .I1     (jtag_addr[11]),
                           .I2     (1'b1),
                           .I3     (1'b1),
                           .I4     (1'b1),
                           .I5     (1'b1),
                           .O5     (jtag_we_l),
                           .O6     (jtag_we_h));
        //
        assign we_b_l[3:0] = {jtag_we_l, jtag_we_l, jtag_we_l, jtag_we_l};
        assign we_b_h[3:0] = {jtag_we_h, jtag_we_h, jtag_we_h, jtag_we_h};
        //
        assign enable_b = jtag_en[0];
        assign rdl = rdl_bus[0];
        assign clk_b = jtag_clk;
        //
        LUT6_2 # (            .INIT   (64'hFF00F0F0CCCCAAAA))
         s6_4k_jtag_mux0_lut( .I0     (data_out_b_ll[0]),
                              .I1     (data_out_b_hl[0]),
                              .I2     (data_out_b_ll[1]),
                              .I3     (data_out_b_hl[1]),
                              .I4     (jtag_addr[11]),
                              .I5     (1'b1),
                              .O5     (jtag_dout[0]),
                              .O6     (jtag_dout[1]));
        //
        LUT6_2 # (            .INIT   (64'hFF00F0F0CCCCAAAA))
         s6_4k_jtag_mux2_lut( .I0     (data_out_b_ll[2]),
                              .I1     (data_out_b_hl[2]),
                              .I2     (data_out_b_ll[3]),
                              .I3     (data_out_b_hl[3]),
                              .I4     (jtag_addr[11]),
                              .I5     (1'b1),
                              .O5     (jtag_dout[2]),
                              .O6     (jtag_dout[3]));
        //
        LUT6_2 # (            .INIT   (64'hFF00F0F0CCCCAAAA))
         s6_4k_jtag_mux4_lut( .I0     (data_out_b_ll[4]),
                              .I1     (data_out_b_hl[4]),
                              .I2     (data_out_b_ll[5]),
                              .I3     (data_out_b_hl[5]),
                              .I4     (jtag_addr[11]),
                              .I5     (1'b1),
                              .O5     (jtag_dout[4]),
                              .O6     (jtag_dout[5]));
        //
        LUT6_2 # (            .INIT   (64'hFF00F0F0CCCCAAAA))
         s6_4k_jtag_mux6_lut( .I0     (data_out_b_ll[6]),
                              .I1     (data_out_b_hl[6]),
                              .I2     (data_out_b_ll[7]),
                              .I3     (data_out_b_hl[7]),
                              .I4     (jtag_addr[11]),
                              .I5     (1'b1),
                              .O5     (jtag_dout[6]),
                              .O6     (jtag_dout[7]));
        //
        LUT6_2 # (            .INIT   (64'hFF00F0F0CCCCAAAA))
         s6_4k_jtag_mux8_lut( .I0     (data_out_b_ll[32]),
                              .I1     (data_out_b_hl[32]),
                              .I2     (data_out_b_lh[0]),
                              .I3     (data_out_b_hh[0]),
                              .I4     (jtag_addr[11]),
                              .I5     (1'b1),
                              .O5     (jtag_dout[8]),
                              .O6     (jtag_dout[9]));
        //
        LUT6_2 # (            .INIT   (64'hFF00F0F0CCCCAAAA))
        s6_4k_jtag_mux10_lut( .I0     (data_out_b_lh[1]),
                              .I1     (data_out_b_hh[1]),
                              .I2     (data_out_b_lh[2]),
                              .I3     (data_out_b_hh[2]),
                              .I4     (jtag_addr[11]),
                              .I5     (1'b1),
                              .O5     (jtag_dout[10]),
                              .O6     (jtag_dout[11]));
        //
        LUT6_2 # (            .INIT   (64'hFF00F0F0CCCCAAAA))
        s6_4k_jtag_mux12_lut( .I0     (data_out_b_lh[3]),
                              .I1     (data_out_b_hh[3]),
                              .I2     (data_out_b_lh[4]),
                              .I3     (data_out_b_hh[4]),
                              .I4     (jtag_addr[11]),
                              .I5     (1'b1),
                              .O5     (jtag_dout[12]),
                              .O6     (jtag_dout[13]));
        //
        LUT6_2 # (            .INIT   (64'hFF00F0F0CCCCAAAA))
        s6_4k_jtag_mux14_lut( .I0     (data_out_b_lh[5]),
                              .I1     (data_out_b_hh[5]),
                              .I2     (data_out_b_lh[6]),
                              .I3     (data_out_b_hh[6]),
                              .I4     (jtag_addr[11]),
                              .I5     (1'b1),
                              .O5     (jtag_dout[14]),
                              .O6     (jtag_dout[15]));
        //
        LUT6_2 # (            .INIT   (64'hFF00F0F0CCCCAAAA))
        s6_4k_jtag_mux16_lut( .I0     (data_out_b_lh[7]),
                              .I1     (data_out_b_hh[7]),
                              .I2     (data_out_b_lh[32]),
                              .I3     (data_out_b_hh[32]),
                              .I4     (jtag_addr[11]),
                              .I5     (1'b1),
                              .O5     (jtag_dout[16]),
                              .O6     (jtag_dout[17]));
        //
      end // loader;
      // 
      RAMB16BWER #(.DATA_WIDTH_A        (9),
                   .DOA_REG             (0),
                   .EN_RSTRAM_A         ("FALSE"),
                   .INIT_A              (9'b000000000),
                   .RST_PRIORITY_A      ("CE"),
                   .SRVAL_A             (9'b000000000),
                   .WRITE_MODE_A        ("WRITE_FIRST"),
                   .DATA_WIDTH_B        (9),
                   .DOB_REG             (0),
                   .EN_RSTRAM_B         ("FALSE"),
                   .INIT_B              (9'b000000000),
                   .RST_PRIORITY_B      ("CE"),
                   .SRVAL_B             (9'b000000000),
                   .WRITE_MODE_B        ("WRITE_FIRST"),
                   .RSTTYPE             ("SYNC"),
                   .INIT_FILE           ("NONE"),
                   .SIM_COLLISION_CHECK ("ALL"),
                   .SIM_DEVICE          ("SPARTAN6"),
                   .INIT_00             (256'h0926C06314070120100695094D353D342C3324321531BB26C501010201060100),
                   .INIT_01             (256'h59BB920926C0D107050926C0BA37793759BB72950926C0854A0702950926C052),
                   .INIT_02             (256'h4E4607084E3A07074E607160515C2D582BBBFF0926C0E407060926C0BA477947),
                   .INIT_03             (256'h04636B638D7D08067601080703637F737F5373707350026301048304060926C0),
                   .INIT_04             (256'h96A634A433A232A031BBEE00BF9101100704858E738E530285010400B2009F07),
                   .INIT_05             (256'h0002BB01040003B6010500C0B63130B620B667B673B64DC00903A702A701A700),
                   .INIT_06             (256'h67B661B673B673B665B64DB620B66FB669B664B675B641B62003C000B60AB60D),
                   .INIT_07             (256'hC0B630B62EB631B676B620B672B665B664B672B66FB663B665B652B620B665B6),
                   .INIT_08             (256'hB6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B63D00C003),
                   .INIT_09             (256'h73B665B66DB620B661B620B679B661B66CB650B620B629B631C000C0B6B6B6B6),
                   .INIT_0A             (256'hB661B620B664B672B66FB663B665B652B620B629B632C0B665B667B661B673B6),
                   .INIT_0B             (256'h74B665B66CB665B644B620B629B633C0B665B667B661B673B673B665B66DB620),
                   .INIT_0C             (256'hB644B620B629B634C0B665B667B661B673B673B665B66DB620B661B620B665B6),
                   .INIT_0D             (256'hB667B661B673B673B665B66DB620B66CB66CB661B620B665B674B665B66CB665),
                   .INIT_0E             (256'h74B66EB66FB663B620B665B66DB675B66CB66FB656B620B629B635C0B673B665),
                   .INIT_0F             (256'h73B66DB620B674B663B665B66CB665B653C000B620B63EC0C0B66CB66FB672B6),
                   .INIT_10             (256'hB66EB669B679B661B66CB65000B620B63AB629B634B62DB631B628B620B667B6),
                   .INIT_11             (256'hB63DB653B620B620B665B673B675B661B670B63DB650B620B62EB62EB62EB667),
                   .INIT_12             (256'hB62EB62EB667B66EB669B664B672B66FB663B665B65200C0B670B66FB674B673),
                   .INIT_13             (256'h3FB665B674B665B66CB665B644C000C0B670B66FB674B673B63DB653B620B62E),
                   .INIT_14             (256'h20B665B674B665B66CB665B644C000B620B63AB629B64EB62FB659B628B620B6),
                   .INIT_15             (256'h6EB661B643C000B620B63AB629B64EB62FB659B628B620B63FB64CB64CB641B6),
                   .INIT_16             (256'hB664B665B674B665B66CB665B644C000C0B62EB664B665B66CB66CB665B663B6),
                   .INIT_17             (256'hC000C0B62EB664B665B674B665B66CB665B664B620B66CB66CB641C000C0B62E),
                   .INIT_18             (256'hB63DB62DB620B620B670B675B63DB62BB620B63AB665B66DB675B66CB66FB656),
                   .INIT_19             (256'hB66CB66FB65600C0B66BB663B661B662B63DB651B620B620B66EB677B66FB664),
                   .INIT_1A             (256'h6DB665B620B674B66FB66CB653C000C0B62DB620B66CB66FB65600C0B62BB620),
                   .INIT_1B             (256'h72B63DB650B620B62EB664B665B673B675B661B65000C0B62EB679B674B670B6),
                   .INIT_1C             (256'hC000C0B62EB664B665B66DB675B673B665B65200C0B665B66DB675B673B665B6),
                   .INIT_1D             (256'hC000C0B62EB665B66EB66FB644C000C0B62EB664B665B670B670B66FB674B653),
                   .INIT_1E             (256'h00000000000000000000000000000000000000C0B62EB664B665B676B661B653),
                   .INIT_1F             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_20             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_21             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_22             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_23             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_24             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_25             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_26             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_27             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_28             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_29             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2A             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2B             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2C             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2D             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2E             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2F             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_30             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_31             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_32             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_33             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_34             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_35             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_36             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_37             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_38             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_39             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3A             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3B             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3C             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3D             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3E             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3F             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_00            (256'h2AAAAAAAAAAAAAC54206AAD52AAB0B0A28615602442A88228822840540055500),
                   .INITP_01            (256'hAAAA8A2AAAAAAAA555555555552AAAAAAAAA5555555554AAAAAAAA8000000009),
                   .INITP_02            (256'h0AAAAAA155542AAAA8AAAAAAAAA8AAAAAAA8555555555455555555555552AAAA),
                   .INITP_03            (256'h00000000000005550AA855550AAAA2AAAAAAA8AAAAA855455455555555555555),
                   .INITP_04            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_05            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_06            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_07            (256'h0000000000000000000000000000000000000000000000000000000000000000))
    kcpsm6_rom_ll( .ADDRA               (address_a[13:0]),
                   .ENA                 (enable),
                   .CLKA                (clk),
                   .DOA                 (data_out_a_ll[31:0]),
                   .DOPA                (data_out_a_ll[35:32]), 
                   .DIA                 (data_in_a[31:0]),
                   .DIPA                (data_in_a[35:32]), 
                   .WEA                 (4'b0000),
                   .REGCEA              (1'b0),
                   .RSTA                (1'b0),
                   .ADDRB               (address_b[13:0]),
                   .ENB                 (enable_b),
                   .CLKB                (clk_b),
                   .DOB                 (data_out_b_ll[31:0]),
                   .DOPB                (data_out_b_ll[35:32]), 
                   .DIB                 (data_in_b_ll[31:0]),
                   .DIPB                (data_in_b_ll[35:32]), 
                   .WEB                 (we_b_l[3:0]),
                   .REGCEB              (1'b0),
                   .RSTB                (1'b0));
      // 
      RAMB16BWER #(.DATA_WIDTH_A        (9),
                   .DOA_REG             (0),
                   .EN_RSTRAM_A         ("FALSE"),
                   .INIT_A              (9'b000000000),
                   .RST_PRIORITY_A      ("CE"),
                   .SRVAL_A             (9'b000000000),
                   .WRITE_MODE_A        ("WRITE_FIRST"),
                   .DATA_WIDTH_B        (9),
                   .DOB_REG             (0),
                   .EN_RSTRAM_B         ("FALSE"),
                   .INIT_B              (9'b000000000),
                   .RST_PRIORITY_B      ("CE"),
                   .SRVAL_B             (9'b000000000),
                   .WRITE_MODE_B        ("WRITE_FIRST"),
                   .RSTTYPE             ("SYNC"),
                   .INIT_FILE           ("NONE"),
                   .SIM_COLLISION_CHECK ("ALL"),
                   .SIM_DEVICE          ("SPARTAN6"),
                   .INIT_00             (256'h10000000016909906A4A001090E890E890E890E890E80000006808906A4A6808),
                   .INIT_01             (256'hE800011000000169091000000190E890E8000100100000000169090010000001),
                   .INIT_02             (256'h10016909100169091090E890E890E890E800011000000169091000000190E890),
                   .INIT_03             (256'h0910011001B06A4AB0CA0A69091090E890E890E890E848906848906A4A100000),
                   .INIT_04             (256'h1090E890E890E890E800002801B0CA0A69091090E890E8489068482801280169),
                   .INIT_05             (256'h28489068482868B0684828000088000008000800080008006909100910091009),
                   .INIT_06             (256'h0800080008000800080008000800080008000800080008000800002800080008),
                   .INIT_07             (256'h0000080008000800080008000800080008000800080008000800080008000800),
                   .INIT_08             (256'h0000000000000000000000000000000000000000000000000000000008280000),
                   .INIT_09             (256'h0800080008000800080008000800080008000800080008000800280000000000),
                   .INIT_0A             (256'h0008000800080008000800080008000800080008000800000800080008000800),
                   .INIT_0B             (256'h0800080008000800080008000800080000080008000800080008000800080008),
                   .INIT_0C             (256'h0008000800080008000008000800080008000800080008000800080008000800),
                   .INIT_0D             (256'h0008000800080008000800080008000800080008000800080008000800080008),
                   .INIT_0E             (256'h0800080008000800080008000800080008000800080008000800080000080008),
                   .INIT_0F             (256'h0800080008000800080008000800080008002800080008000000080008000800),
                   .INIT_10             (256'h0008000800080008000800082800080008000800080008000800080008000800),
                   .INIT_11             (256'h0008000800080008000800080008000800080008000800080008000800080008),
                   .INIT_12             (256'h0008000800080008000800080008000800080008000828000008000800080008),
                   .INIT_13             (256'h0800080008000800080008000800280000080008000800080008000800080008),
                   .INIT_14             (256'h0800080008000800080008000800280008000800080008000800080008000800),
                   .INIT_15             (256'h0800080008002800080008000800080008000800080008000800080008000800),
                   .INIT_16             (256'h0008000800080008000800080008002800000800080008000800080008000800),
                   .INIT_17             (256'h0028000008000800080008000800080008000800080008000800080028000008),
                   .INIT_18             (256'h0008000800080008000800080008000800080008000800080008000800080008),
                   .INIT_19             (256'h0008000800082800000800080008000800080008000800080008000800080008),
                   .INIT_1A             (256'h0800080008000800080008000800280000080008000800080008280000080008),
                   .INIT_1B             (256'h0800080008000800080008000800080008000800082800000800080008000800),
                   .INIT_1C             (256'h0028000008000800080008000800080008000828000008000800080008000800),
                   .INIT_1D             (256'h0028000008000800080008000800280000080008000800080008000800080008),
                   .INIT_1E             (256'h0000000000000000000000000000000000002800000800080008000800080008),
                   .INIT_1F             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_20             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_21             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_22             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_23             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_24             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_25             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_26             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_27             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_28             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_29             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2A             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2B             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2C             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2D             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2E             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2F             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_30             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_31             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_32             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_33             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_34             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_35             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_36             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_37             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_38             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_39             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3A             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3B             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3C             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3D             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3E             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3F             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_00            (256'hD55555555555557AA73955AAD57CB49F7C96A927EED57F7D7F7D7FDFFD3AABD2),
                   .INITP_01            (256'h555575D55555555AAAAAAAAAAAD555555555AAAAAAAAAB555555557FFFFFFFF7),
                   .INITP_02            (256'hF555555EAAABD55557555555555755555557AAAAAAAAABAAAAAAAAAAAAAD5555),
                   .INITP_03            (256'h0000000000003AAAF557AAAAF5555D55555557555557AABAABAAAAAAAAAAAAAA),
                   .INITP_04            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_05            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_06            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_07            (256'h0000000000000000000000000000000000000000000000000000000000000000))
    kcpsm6_rom_lh( .ADDRA               (address_a[13:0]),
                   .ENA                 (enable),
                   .CLKA                (clk),
                   .DOA                 (data_out_a_lh[31:0]),
                   .DOPA                (data_out_a_lh[35:32]), 
                   .DIA                 (data_in_a[31:0]),
                   .DIPA                (data_in_a[35:32]), 
                   .WEA                 (4'b0000),
                   .REGCEA              (1'b0),
                   .RSTA                (1'b0),
                   .ADDRB               (address_b[13:0]),
                   .ENB                 (enable_b),
                   .CLKB                (clk_b),
                   .DOB                 (data_out_b_lh[31:0]),
                   .DOPB                (data_out_b_lh[35:32]), 
                   .DIB                 (data_in_b_lh[31:0]),
                   .DIPB                (data_in_b_lh[35:32]), 
                   .WEB                 (we_b_l[3:0]),
                   .REGCEB              (1'b0),
                   .RSTB                (1'b0));
      // 
      RAMB16BWER #(.DATA_WIDTH_A        (9),
                   .DOA_REG             (0),
                   .EN_RSTRAM_A         ("FALSE"),
                   .INIT_A              (9'b000000000),
                   .RST_PRIORITY_A      ("CE"),
                   .SRVAL_A             (9'b000000000),
                   .WRITE_MODE_A        ("WRITE_FIRST"),
                   .DATA_WIDTH_B        (9),
                   .DOB_REG             (0),
                   .EN_RSTRAM_B         ("FALSE"),
                   .INIT_B              (9'b000000000),
                   .RST_PRIORITY_B      ("CE"),
                   .SRVAL_B             (9'b000000000),
                   .WRITE_MODE_B        ("WRITE_FIRST"),
                   .RSTTYPE             ("SYNC"),
                   .INIT_FILE           ("NONE"),
                   .SIM_COLLISION_CHECK ("ALL"),
                   .SIM_DEVICE          ("SPARTAN6"),
                   .INIT_00             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_01             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_02             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_03             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_04             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_05             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_06             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_07             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_08             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_09             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_0A             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_0B             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_0C             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_0D             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_0E             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_0F             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_10             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_11             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_12             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_13             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_14             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_15             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_16             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_17             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_18             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_19             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_1A             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_1B             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_1C             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_1D             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_1E             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_1F             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_20             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_21             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_22             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_23             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_24             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_25             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_26             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_27             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_28             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_29             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2A             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2B             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2C             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2D             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2E             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2F             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_30             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_31             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_32             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_33             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_34             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_35             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_36             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_37             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_38             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_39             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3A             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3B             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3C             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3D             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3E             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3F             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_00            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_01            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_02            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_03            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_04            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_05            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_06            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_07            (256'h0000000000000000000000000000000000000000000000000000000000000000))
    kcpsm6_rom_hl( .ADDRA               (address_a[13:0]),
                   .ENA                 (enable),
                   .CLKA                (clk),
                   .DOA                 (data_out_a_hl[31:0]),
                   .DOPA                (data_out_a_hl[35:32]), 
                   .DIA                 (data_in_a[31:0]),
                   .DIPA                (data_in_a[35:32]), 
                   .WEA                 (4'b0000),
                   .REGCEA              (1'b0),
                   .RSTA                (1'b0),
                   .ADDRB               (address_b[13:0]),
                   .ENB                 (enable_b),
                   .CLKB                (clk_b),
                   .DOB                 (data_out_b_hl[31:0]),
                   .DOPB                (data_out_b_hl[35:32]), 
                   .DIB                 (data_in_b_hl[31:0]),
                   .DIPB                (data_in_b_hl[35:32]), 
                   .WEB                 (we_b_h[3:0]),
                   .REGCEB              (1'b0),
                   .RSTB                (1'b0));
      // 
      RAMB16BWER #(.DATA_WIDTH_A        (9),
                   .DOA_REG             (0),
                   .EN_RSTRAM_A         ("FALSE"),
                   .INIT_A              (9'b000000000),
                   .RST_PRIORITY_A      ("CE"),
                   .SRVAL_A             (9'b000000000),
                   .WRITE_MODE_A        ("WRITE_FIRST"),
                   .DATA_WIDTH_B        (9),
                   .DOB_REG             (0),
                   .EN_RSTRAM_B         ("FALSE"),
                   .INIT_B              (9'b000000000),
                   .RST_PRIORITY_B      ("CE"),
                   .SRVAL_B             (9'b000000000),
                   .WRITE_MODE_B        ("WRITE_FIRST"),
                   .RSTTYPE             ("SYNC"),
                   .INIT_FILE           ("NONE"),
                   .SIM_COLLISION_CHECK ("ALL"),
                   .SIM_DEVICE          ("SPARTAN6"),
                   .INIT_00             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_01             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_02             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_03             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_04             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_05             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_06             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_07             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_08             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_09             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_0A             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_0B             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_0C             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_0D             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_0E             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_0F             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_10             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_11             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_12             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_13             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_14             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_15             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_16             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_17             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_18             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_19             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_1A             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_1B             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_1C             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_1D             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_1E             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_1F             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_20             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_21             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_22             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_23             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_24             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_25             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_26             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_27             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_28             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_29             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2A             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2B             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2C             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2D             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2E             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_2F             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_30             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_31             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_32             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_33             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_34             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_35             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_36             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_37             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_38             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_39             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3A             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3B             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3C             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3D             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3E             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INIT_3F             (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_00            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_01            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_02            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_03            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_04            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_05            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_06            (256'h0000000000000000000000000000000000000000000000000000000000000000),
                   .INITP_07            (256'h0000000000000000000000000000000000000000000000000000000000000000))
    kcpsm6_rom_hh( .ADDRA               (address_a[13:0]),
                   .ENA                 (enable),
                   .CLKA                (clk),
                   .DOA                 (data_out_a_hh[31:0]),
                   .DOPA                (data_out_a_hh[35:32]), 
                   .DIA                 (data_in_a[31:0]),
                   .DIPA                (data_in_a[35:32]), 
                   .WEA                 (4'b0000),
                   .REGCEA              (1'b0),
                   .RSTA                (1'b0),
                   .ADDRB               (address_b[13:0]),
                   .ENB                 (enable_b),
                   .CLKB                (clk_b),
                   .DOB                 (data_out_b_hh[31:0]),
                   .DOPB                (data_out_b_hh[35:32]), 
                   .DIB                 (data_in_b_hh[31:0]),
                   .DIPB                (data_in_b_hh[35:32]), 
                   .WEB                 (we_b_h[3:0]),
                   .REGCEB              (1'b0),
                   .RSTB                (1'b0));
      //
    end // s6;
    //
    //
    if (C_FAMILY == "V6") begin: v6 
      //
      assign address_a = {1'b1, address[11:0], 3'b111};
      assign instruction = {data_out_a_h[32], data_out_a_h[7:0], data_out_a_l[32], data_out_a_l[7:0]};
      assign data_in_a = 36'b00000000000000000000000000000000000;
      assign jtag_dout = {data_out_b_h[32], data_out_b_h[7:0], data_out_b_l[32], data_out_b_l[7:0]};
      //
      if (C_JTAG_LOADER_ENABLE == 0) begin : no_loader
        assign data_in_b_l = {3'b000, data_out_b_l[32], 24'b000000000000000000000000, data_out_b_l[7:0]};
        assign data_in_b_h = {3'b000, data_out_b_h[32], 24'b000000000000000000000000, data_out_b_h[7:0]};
        assign address_b = 16'b1111111111111111;
        assign we_b = 8'b00000000;
        assign enable_b = 1'b0;
        assign rdl = 1'b0;
        assign clk_b = 1'b0;
      end // no_loader;
      //
      if (C_JTAG_LOADER_ENABLE == 1) begin : loader
        assign data_in_b_h = {3'b000, jtag_din[17], 24'b000000000000000000000000, jtag_din[16:9]};
        assign data_in_b_l = {3'b000, jtag_din[8],  24'b000000000000000000000000, jtag_din[7:0]};
        assign address_b = {1'b1, jtag_addr[11:0], 3'b111};
        assign we_b = {jtag_we, jtag_we, jtag_we, jtag_we, jtag_we, jtag_we, jtag_we, jtag_we};
        assign enable_b = jtag_en[0];
        assign rdl = rdl_bus[0];
        assign clk_b = jtag_clk;
      end // loader;
      // 
      RAMB36E1 #(.READ_WIDTH_A              (9),
                 .WRITE_WIDTH_A             (9),
                 .DOA_REG                   (0),
                 .INIT_A                    (36'h000000000),
                 .RSTREG_PRIORITY_A         ("REGCE"),
                 .SRVAL_A                   (36'h000000000),
                 .WRITE_MODE_A              ("WRITE_FIRST"),
                 .READ_WIDTH_B              (9),
                 .WRITE_WIDTH_B             (9),
                 .DOB_REG                   (0),
                 .INIT_B                    (36'h000000000),
                 .RSTREG_PRIORITY_B         ("REGCE"),
                 .SRVAL_B                   (36'h000000000),
                 .WRITE_MODE_B              ("WRITE_FIRST"),
                 .INIT_FILE                 ("NONE"),
                 .SIM_COLLISION_CHECK       ("ALL"),
                 .RAM_MODE                  ("TDP"),
                 .RDADDR_COLLISION_HWCONFIG ("DELAYED_WRITE"),
                 .EN_ECC_READ               ("FALSE"),
                 .EN_ECC_WRITE              ("FALSE"),
                 .RAM_EXTENSION_A           ("NONE"),
                 .RAM_EXTENSION_B           ("NONE"),
                 .SIM_DEVICE                ("VIRTEX6"),
                 .INIT_00                   (256'h0926C06314070120100695094D353D342C3324321531BB26C501010201060100),
                 .INIT_01                   (256'h59BB920926C0D107050926C0BA37793759BB72950926C0854A0702950926C052),
                 .INIT_02                   (256'h4E4607084E3A07074E607160515C2D582BBBFF0926C0E407060926C0BA477947),
                 .INIT_03                   (256'h04636B638D7D08067601080703637F737F5373707350026301048304060926C0),
                 .INIT_04                   (256'h96A634A433A232A031BBEE00BF9101100704858E738E530285010400B2009F07),
                 .INIT_05                   (256'h0002BB01040003B6010500C0B63130B620B667B673B64DC00903A702A701A700),
                 .INIT_06                   (256'h67B661B673B673B665B64DB620B66FB669B664B675B641B62003C000B60AB60D),
                 .INIT_07                   (256'hC0B630B62EB631B676B620B672B665B664B672B66FB663B665B652B620B665B6),
                 .INIT_08                   (256'hB6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B63D00C003),
                 .INIT_09                   (256'h73B665B66DB620B661B620B679B661B66CB650B620B629B631C000C0B6B6B6B6),
                 .INIT_0A                   (256'hB661B620B664B672B66FB663B665B652B620B629B632C0B665B667B661B673B6),
                 .INIT_0B                   (256'h74B665B66CB665B644B620B629B633C0B665B667B661B673B673B665B66DB620),
                 .INIT_0C                   (256'hB644B620B629B634C0B665B667B661B673B673B665B66DB620B661B620B665B6),
                 .INIT_0D                   (256'hB667B661B673B673B665B66DB620B66CB66CB661B620B665B674B665B66CB665),
                 .INIT_0E                   (256'h74B66EB66FB663B620B665B66DB675B66CB66FB656B620B629B635C0B673B665),
                 .INIT_0F                   (256'h73B66DB620B674B663B665B66CB665B653C000B620B63EC0C0B66CB66FB672B6),
                 .INIT_10                   (256'hB66EB669B679B661B66CB65000B620B63AB629B634B62DB631B628B620B667B6),
                 .INIT_11                   (256'hB63DB653B620B620B665B673B675B661B670B63DB650B620B62EB62EB62EB667),
                 .INIT_12                   (256'hB62EB62EB667B66EB669B664B672B66FB663B665B65200C0B670B66FB674B673),
                 .INIT_13                   (256'h3FB665B674B665B66CB665B644C000C0B670B66FB674B673B63DB653B620B62E),
                 .INIT_14                   (256'h20B665B674B665B66CB665B644C000B620B63AB629B64EB62FB659B628B620B6),
                 .INIT_15                   (256'h6EB661B643C000B620B63AB629B64EB62FB659B628B620B63FB64CB64CB641B6),
                 .INIT_16                   (256'hB664B665B674B665B66CB665B644C000C0B62EB664B665B66CB66CB665B663B6),
                 .INIT_17                   (256'hC000C0B62EB664B665B674B665B66CB665B664B620B66CB66CB641C000C0B62E),
                 .INIT_18                   (256'hB63DB62DB620B620B670B675B63DB62BB620B63AB665B66DB675B66CB66FB656),
                 .INIT_19                   (256'hB66CB66FB65600C0B66BB663B661B662B63DB651B620B620B66EB677B66FB664),
                 .INIT_1A                   (256'h6DB665B620B674B66FB66CB653C000C0B62DB620B66CB66FB65600C0B62BB620),
                 .INIT_1B                   (256'h72B63DB650B620B62EB664B665B673B675B661B65000C0B62EB679B674B670B6),
                 .INIT_1C                   (256'hC000C0B62EB664B665B66DB675B673B665B65200C0B665B66DB675B673B665B6),
                 .INIT_1D                   (256'hC000C0B62EB665B66EB66FB644C000C0B62EB664B665B670B670B66FB674B653),
                 .INIT_1E                   (256'h00000000000000000000000000000000000000C0B62EB664B665B676B661B653),
                 .INIT_1F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_20                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_21                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_22                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_23                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_24                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_25                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_26                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_27                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_28                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_29                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_2A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_2B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_2C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_2D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_2E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_2F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_30                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_31                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_32                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_33                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_34                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_35                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_36                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_37                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_38                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_39                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_40                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_41                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_42                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_43                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_44                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_45                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_46                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_47                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_48                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_49                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_50                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_51                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_52                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_53                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_54                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_55                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_56                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_57                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_58                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_59                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_60                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_61                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_62                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_63                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_64                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_65                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_66                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_67                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_68                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_69                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_70                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_71                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_72                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_73                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_74                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_75                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_76                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_77                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_78                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_79                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_00                  (256'h2AAAAAAAAAAAAAC54206AAD52AAB0B0A28615602442A88228822840540055500),
                 .INITP_01                  (256'hAAAA8A2AAAAAAAA555555555552AAAAAAAAA5555555554AAAAAAAA8000000009),
                 .INITP_02                  (256'h0AAAAAA155542AAAA8AAAAAAAAA8AAAAAAA8555555555455555555555552AAAA),
                 .INITP_03                  (256'h00000000000005550AA855550AAAA2AAAAAAA8AAAAA855455455555555555555),
                 .INITP_04                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_05                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_06                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_07                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_08                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_09                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0A                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0B                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0C                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0D                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0E                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0F                  (256'h0000000000000000000000000000000000000000000000000000000000000000))
   kcpsm6_rom_l( .ADDRARDADDR               (address_a),
                 .ENARDEN                   (enable),
                 .CLKARDCLK                 (clk),
                 .DOADO                     (data_out_a_l[31:0]),
                 .DOPADOP                   (data_out_a_l[35:32]), 
                 .DIADI                     (data_in_a[31:0]),
                 .DIPADIP                   (data_in_a[35:32]), 
                 .WEA                       (4'b0000),
                 .REGCEAREGCE               (1'b0),
                 .RSTRAMARSTRAM             (1'b0),
                 .RSTREGARSTREG             (1'b0),
                 .ADDRBWRADDR               (address_b),
                 .ENBWREN                   (enable_b),
                 .CLKBWRCLK                 (clk_b),
                 .DOBDO                     (data_out_b_l[31:0]),
                 .DOPBDOP                   (data_out_b_l[35:32]), 
                 .DIBDI                     (data_in_b_l[31:0]),
                 .DIPBDIP                   (data_in_b_l[35:32]), 
                 .WEBWE                     (we_b),
                 .REGCEB                    (1'b0),
                 .RSTRAMB                   (1'b0),
                 .RSTREGB                   (1'b0),
                 .CASCADEINA                (1'b0),
                 .CASCADEINB                (1'b0),
                 .CASCADEOUTA               (),
                 .CASCADEOUTB               (),
                 .DBITERR                   (),
                 .ECCPARITY                 (),
                 .RDADDRECC                 (),
                 .SBITERR                   (),
                 .INJECTDBITERR             (1'b0),      
                 .INJECTSBITERR             (1'b0));   
      //
      RAMB36E1 #(.READ_WIDTH_A              (9),
                 .WRITE_WIDTH_A             (9),
                 .DOA_REG                   (0),
                 .INIT_A                    (36'h000000000),
                 .RSTREG_PRIORITY_A         ("REGCE"),
                 .SRVAL_A                   (36'h000000000),
                 .WRITE_MODE_A              ("WRITE_FIRST"),
                 .READ_WIDTH_B              (9),
                 .WRITE_WIDTH_B             (9),
                 .DOB_REG                   (0),
                 .INIT_B                    (36'h000000000),
                 .RSTREG_PRIORITY_B         ("REGCE"),
                 .SRVAL_B                   (36'h000000000),
                 .WRITE_MODE_B              ("WRITE_FIRST"),
                 .INIT_FILE                 ("NONE"),
                 .SIM_COLLISION_CHECK       ("ALL"),
                 .RAM_MODE                  ("TDP"),
                 .RDADDR_COLLISION_HWCONFIG ("DELAYED_WRITE"),
                 .EN_ECC_READ               ("FALSE"),
                 .EN_ECC_WRITE              ("FALSE"),
                 .RAM_EXTENSION_A           ("NONE"),
                 .RAM_EXTENSION_B           ("NONE"),
                 .SIM_DEVICE                ("VIRTEX6"),
                 .INIT_00                   (256'h10000000016909906A4A001090E890E890E890E890E80000006808906A4A6808),
                 .INIT_01                   (256'hE800011000000169091000000190E890E8000100100000000169090010000001),
                 .INIT_02                   (256'h10016909100169091090E890E890E890E800011000000169091000000190E890),
                 .INIT_03                   (256'h0910011001B06A4AB0CA0A69091090E890E890E890E848906848906A4A100000),
                 .INIT_04                   (256'h1090E890E890E890E800002801B0CA0A69091090E890E8489068482801280169),
                 .INIT_05                   (256'h28489068482868B0684828000088000008000800080008006909100910091009),
                 .INIT_06                   (256'h0800080008000800080008000800080008000800080008000800002800080008),
                 .INIT_07                   (256'h0000080008000800080008000800080008000800080008000800080008000800),
                 .INIT_08                   (256'h0000000000000000000000000000000000000000000000000000000008280000),
                 .INIT_09                   (256'h0800080008000800080008000800080008000800080008000800280000000000),
                 .INIT_0A                   (256'h0008000800080008000800080008000800080008000800000800080008000800),
                 .INIT_0B                   (256'h0800080008000800080008000800080000080008000800080008000800080008),
                 .INIT_0C                   (256'h0008000800080008000008000800080008000800080008000800080008000800),
                 .INIT_0D                   (256'h0008000800080008000800080008000800080008000800080008000800080008),
                 .INIT_0E                   (256'h0800080008000800080008000800080008000800080008000800080000080008),
                 .INIT_0F                   (256'h0800080008000800080008000800080008002800080008000000080008000800),
                 .INIT_10                   (256'h0008000800080008000800082800080008000800080008000800080008000800),
                 .INIT_11                   (256'h0008000800080008000800080008000800080008000800080008000800080008),
                 .INIT_12                   (256'h0008000800080008000800080008000800080008000828000008000800080008),
                 .INIT_13                   (256'h0800080008000800080008000800280000080008000800080008000800080008),
                 .INIT_14                   (256'h0800080008000800080008000800280008000800080008000800080008000800),
                 .INIT_15                   (256'h0800080008002800080008000800080008000800080008000800080008000800),
                 .INIT_16                   (256'h0008000800080008000800080008002800000800080008000800080008000800),
                 .INIT_17                   (256'h0028000008000800080008000800080008000800080008000800080028000008),
                 .INIT_18                   (256'h0008000800080008000800080008000800080008000800080008000800080008),
                 .INIT_19                   (256'h0008000800082800000800080008000800080008000800080008000800080008),
                 .INIT_1A                   (256'h0800080008000800080008000800280000080008000800080008280000080008),
                 .INIT_1B                   (256'h0800080008000800080008000800080008000800082800000800080008000800),
                 .INIT_1C                   (256'h0028000008000800080008000800080008000828000008000800080008000800),
                 .INIT_1D                   (256'h0028000008000800080008000800280000080008000800080008000800080008),
                 .INIT_1E                   (256'h0000000000000000000000000000000000002800000800080008000800080008),
                 .INIT_1F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_20                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_21                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_22                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_23                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_24                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_25                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_26                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_27                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_28                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_29                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_2A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_2B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_2C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_2D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_2E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_2F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_30                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_31                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_32                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_33                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_34                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_35                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_36                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_37                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_38                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_39                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_40                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_41                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_42                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_43                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_44                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_45                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_46                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_47                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_48                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_49                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_50                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_51                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_52                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_53                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_54                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_55                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_56                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_57                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_58                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_59                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_60                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_61                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_62                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_63                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_64                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_65                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_66                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_67                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_68                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_69                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_70                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_71                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_72                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_73                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_74                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_75                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_76                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_77                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_78                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_79                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_00                  (256'hD55555555555557AA73955AAD57CB49F7C96A927EED57F7D7F7D7FDFFD3AABD2),
                 .INITP_01                  (256'h555575D55555555AAAAAAAAAAAD555555555AAAAAAAAAB555555557FFFFFFFF7),
                 .INITP_02                  (256'hF555555EAAABD55557555555555755555557AAAAAAAAABAAAAAAAAAAAAAD5555),
                 .INITP_03                  (256'h0000000000003AAAF557AAAAF5555D55555557555557AABAABAAAAAAAAAAAAAA),
                 .INITP_04                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_05                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_06                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_07                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_08                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_09                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0A                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0B                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0C                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0D                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0E                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0F                  (256'h0000000000000000000000000000000000000000000000000000000000000000))
   kcpsm6_rom_h( .ADDRARDADDR               (address_a),
                 .ENARDEN                   (enable),
                 .CLKARDCLK                 (clk),
                 .DOADO                     (data_out_a_h[31:0]),
                 .DOPADOP                   (data_out_a_h[35:32]), 
                 .DIADI                     (data_in_a[31:0]),
                 .DIPADIP                   (data_in_a[35:32]), 
                 .WEA                       (4'b0000),
                 .REGCEAREGCE               (1'b0),
                 .RSTRAMARSTRAM             (1'b0),
                 .RSTREGARSTREG             (1'b0),
                 .ADDRBWRADDR               (address_b),
                 .ENBWREN                   (enable_b),
                 .CLKBWRCLK                 (clk_b),
                 .DOBDO                     (data_out_b_h[31:0]),
                 .DOPBDOP                   (data_out_b_h[35:32]), 
                 .DIBDI                     (data_in_b_h[31:0]),
                 .DIPBDIP                   (data_in_b_h[35:32]), 
                 .WEBWE                     (we_b),
                 .REGCEB                    (1'b0),
                 .RSTRAMB                   (1'b0),
                 .RSTREGB                   (1'b0),
                 .CASCADEINA                (1'b0),
                 .CASCADEINB                (1'b0),
                 .CASCADEOUTA               (),
                 .CASCADEOUTB               (),
                 .DBITERR                   (),
                 .ECCPARITY                 (),
                 .RDADDRECC                 (),
                 .SBITERR                   (),
                 .INJECTDBITERR             (1'b0),      
                 .INJECTSBITERR             (1'b0));  
    end // v6;  
    //
    //
    if (C_FAMILY == "7S") begin: akv7 
      //
      assign address_a = {1'b1, address[11:0], 3'b111};
      assign instruction = {data_out_a_h[32], data_out_a_h[7:0], data_out_a_l[32], data_out_a_l[7:0]};
      assign data_in_a = 36'b00000000000000000000000000000000000;
      assign jtag_dout = {data_out_b_h[32], data_out_b_h[7:0], data_out_b_l[32], data_out_b_l[7:0]};
      //
      if (C_JTAG_LOADER_ENABLE == 0) begin : no_loader
        assign data_in_b_l = {3'b000, data_out_b_l[32], 24'b000000000000000000000000, data_out_b_l[7:0]};
        assign data_in_b_h = {3'b000, data_out_b_h[32], 24'b000000000000000000000000, data_out_b_h[7:0]};
        assign address_b = 16'b1111111111111111;
        assign we_b = 8'b00000000;
        assign enable_b = 1'b0;
        assign rdl = 1'b0;
        assign clk_b = 1'b0;
      end // no_loader;
      //
      if (C_JTAG_LOADER_ENABLE == 1) begin : loader
        assign data_in_b_h = {3'b000, jtag_din[17], 24'b000000000000000000000000, jtag_din[16:9]};
        assign data_in_b_l = {3'b000, jtag_din[8],  24'b000000000000000000000000, jtag_din[7:0]};
        assign address_b = {1'b1, jtag_addr[11:0], 3'b111};
        assign we_b = {jtag_we, jtag_we, jtag_we, jtag_we, jtag_we, jtag_we, jtag_we, jtag_we};
        assign enable_b = jtag_en[0];
        assign rdl = rdl_bus[0];
        assign clk_b = jtag_clk;
      end // loader;
      // 
      RAMB36E1 #(.READ_WIDTH_A              (9),
                 .WRITE_WIDTH_A             (9),
                 .DOA_REG                   (0),
                 .INIT_A                    (36'h000000000),
                 .RSTREG_PRIORITY_A         ("REGCE"),
                 .SRVAL_A                   (36'h000000000),
                 .WRITE_MODE_A              ("WRITE_FIRST"),
                 .READ_WIDTH_B              (9),
                 .WRITE_WIDTH_B             (9),
                 .DOB_REG                   (0),
                 .INIT_B                    (36'h000000000),
                 .RSTREG_PRIORITY_B         ("REGCE"),
                 .SRVAL_B                   (36'h000000000),
                 .WRITE_MODE_B              ("WRITE_FIRST"),
                 .INIT_FILE                 ("NONE"),
                 .SIM_COLLISION_CHECK       ("ALL"),
                 .RAM_MODE                  ("TDP"),
                 .RDADDR_COLLISION_HWCONFIG ("DELAYED_WRITE"),
                 .EN_ECC_READ               ("FALSE"),
                 .EN_ECC_WRITE              ("FALSE"),
                 .RAM_EXTENSION_A           ("NONE"),
                 .RAM_EXTENSION_B           ("NONE"),
                 .SIM_DEVICE                ("7SERIES"),
                 .INIT_00                   (256'h0926C06314070120100695094D353D342C3324321531BB26C501010201060100),
                 .INIT_01                   (256'h59BB920926C0D107050926C0BA37793759BB72950926C0854A0702950926C052),
                 .INIT_02                   (256'h4E4607084E3A07074E607160515C2D582BBBFF0926C0E407060926C0BA477947),
                 .INIT_03                   (256'h04636B638D7D08067601080703637F737F5373707350026301048304060926C0),
                 .INIT_04                   (256'h96A634A433A232A031BBEE00BF9101100704858E738E530285010400B2009F07),
                 .INIT_05                   (256'h0002BB01040003B6010500C0B63130B620B667B673B64DC00903A702A701A700),
                 .INIT_06                   (256'h67B661B673B673B665B64DB620B66FB669B664B675B641B62003C000B60AB60D),
                 .INIT_07                   (256'hC0B630B62EB631B676B620B672B665B664B672B66FB663B665B652B620B665B6),
                 .INIT_08                   (256'hB6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B6B63D00C003),
                 .INIT_09                   (256'h73B665B66DB620B661B620B679B661B66CB650B620B629B631C000C0B6B6B6B6),
                 .INIT_0A                   (256'hB661B620B664B672B66FB663B665B652B620B629B632C0B665B667B661B673B6),
                 .INIT_0B                   (256'h74B665B66CB665B644B620B629B633C0B665B667B661B673B673B665B66DB620),
                 .INIT_0C                   (256'hB644B620B629B634C0B665B667B661B673B673B665B66DB620B661B620B665B6),
                 .INIT_0D                   (256'hB667B661B673B673B665B66DB620B66CB66CB661B620B665B674B665B66CB665),
                 .INIT_0E                   (256'h74B66EB66FB663B620B665B66DB675B66CB66FB656B620B629B635C0B673B665),
                 .INIT_0F                   (256'h73B66DB620B674B663B665B66CB665B653C000B620B63EC0C0B66CB66FB672B6),
                 .INIT_10                   (256'hB66EB669B679B661B66CB65000B620B63AB629B634B62DB631B628B620B667B6),
                 .INIT_11                   (256'hB63DB653B620B620B665B673B675B661B670B63DB650B620B62EB62EB62EB667),
                 .INIT_12                   (256'hB62EB62EB667B66EB669B664B672B66FB663B665B65200C0B670B66FB674B673),
                 .INIT_13                   (256'h3FB665B674B665B66CB665B644C000C0B670B66FB674B673B63DB653B620B62E),
                 .INIT_14                   (256'h20B665B674B665B66CB665B644C000B620B63AB629B64EB62FB659B628B620B6),
                 .INIT_15                   (256'h6EB661B643C000B620B63AB629B64EB62FB659B628B620B63FB64CB64CB641B6),
                 .INIT_16                   (256'hB664B665B674B665B66CB665B644C000C0B62EB664B665B66CB66CB665B663B6),
                 .INIT_17                   (256'hC000C0B62EB664B665B674B665B66CB665B664B620B66CB66CB641C000C0B62E),
                 .INIT_18                   (256'hB63DB62DB620B620B670B675B63DB62BB620B63AB665B66DB675B66CB66FB656),
                 .INIT_19                   (256'hB66CB66FB65600C0B66BB663B661B662B63DB651B620B620B66EB677B66FB664),
                 .INIT_1A                   (256'h6DB665B620B674B66FB66CB653C000C0B62DB620B66CB66FB65600C0B62BB620),
                 .INIT_1B                   (256'h72B63DB650B620B62EB664B665B673B675B661B65000C0B62EB679B674B670B6),
                 .INIT_1C                   (256'hC000C0B62EB664B665B66DB675B673B665B65200C0B665B66DB675B673B665B6),
                 .INIT_1D                   (256'hC000C0B62EB665B66EB66FB644C000C0B62EB664B665B670B670B66FB674B653),
                 .INIT_1E                   (256'h00000000000000000000000000000000000000C0B62EB664B665B676B661B653),
                 .INIT_1F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_20                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_21                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_22                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_23                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_24                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_25                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_26                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_27                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_28                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_29                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_2A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_2B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_2C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_2D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_2E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_2F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_30                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_31                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_32                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_33                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_34                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_35                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_36                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_37                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_38                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_39                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_40                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_41                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_42                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_43                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_44                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_45                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_46                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_47                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_48                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_49                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_50                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_51                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_52                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_53                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_54                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_55                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_56                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_57                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_58                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_59                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_60                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_61                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_62                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_63                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_64                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_65                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_66                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_67                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_68                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_69                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_70                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_71                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_72                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_73                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_74                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_75                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_76                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_77                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_78                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_79                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_00                  (256'h2AAAAAAAAAAAAAC54206AAD52AAB0B0A28615602442A88228822840540055500),
                 .INITP_01                  (256'hAAAA8A2AAAAAAAA555555555552AAAAAAAAA5555555554AAAAAAAA8000000009),
                 .INITP_02                  (256'h0AAAAAA155542AAAA8AAAAAAAAA8AAAAAAA8555555555455555555555552AAAA),
                 .INITP_03                  (256'h00000000000005550AA855550AAAA2AAAAAAA8AAAAA855455455555555555555),
                 .INITP_04                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_05                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_06                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_07                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_08                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_09                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0A                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0B                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0C                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0D                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0E                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0F                  (256'h0000000000000000000000000000000000000000000000000000000000000000))
   kcpsm6_rom_l( .ADDRARDADDR               (address_a),
                 .ENARDEN                   (enable),
                 .CLKARDCLK                 (clk),
                 .DOADO                     (data_out_a_l[31:0]),
                 .DOPADOP                   (data_out_a_l[35:32]), 
                 .DIADI                     (data_in_a[31:0]),
                 .DIPADIP                   (data_in_a[35:32]), 
                 .WEA                       (4'b0000),
                 .REGCEAREGCE               (1'b0),
                 .RSTRAMARSTRAM             (1'b0),
                 .RSTREGARSTREG             (1'b0),
                 .ADDRBWRADDR               (address_b),
                 .ENBWREN                   (enable_b),
                 .CLKBWRCLK                 (clk_b),
                 .DOBDO                     (data_out_b_l[31:0]),
                 .DOPBDOP                   (data_out_b_l[35:32]), 
                 .DIBDI                     (data_in_b_l[31:0]),
                 .DIPBDIP                   (data_in_b_l[35:32]), 
                 .WEBWE                     (we_b),
                 .REGCEB                    (1'b0),
                 .RSTRAMB                   (1'b0),
                 .RSTREGB                   (1'b0),
                 .CASCADEINA                (1'b0),
                 .CASCADEINB                (1'b0),
                 .CASCADEOUTA               (),
                 .CASCADEOUTB               (),
                 .DBITERR                   (),
                 .ECCPARITY                 (),
                 .RDADDRECC                 (),
                 .SBITERR                   (),
                 .INJECTDBITERR             (1'b0),      
                 .INJECTSBITERR             (1'b0));   
      //
      RAMB36E1 #(.READ_WIDTH_A              (9),
                 .WRITE_WIDTH_A             (9),
                 .DOA_REG                   (0),
                 .INIT_A                    (36'h000000000),
                 .RSTREG_PRIORITY_A         ("REGCE"),
                 .SRVAL_A                   (36'h000000000),
                 .WRITE_MODE_A              ("WRITE_FIRST"),
                 .READ_WIDTH_B              (9),
                 .WRITE_WIDTH_B             (9),
                 .DOB_REG                   (0),
                 .INIT_B                    (36'h000000000),
                 .RSTREG_PRIORITY_B         ("REGCE"),
                 .SRVAL_B                   (36'h000000000),
                 .WRITE_MODE_B              ("WRITE_FIRST"),
                 .INIT_FILE                 ("NONE"),
                 .SIM_COLLISION_CHECK       ("ALL"),
                 .RAM_MODE                  ("TDP"),
                 .RDADDR_COLLISION_HWCONFIG ("DELAYED_WRITE"),
                 .EN_ECC_READ               ("FALSE"),
                 .EN_ECC_WRITE              ("FALSE"),
                 .RAM_EXTENSION_A           ("NONE"),
                 .RAM_EXTENSION_B           ("NONE"),
                 .SIM_DEVICE                ("7SERIES"),
                 .INIT_00                   (256'h10000000016909906A4A001090E890E890E890E890E80000006808906A4A6808),
                 .INIT_01                   (256'hE800011000000169091000000190E890E8000100100000000169090010000001),
                 .INIT_02                   (256'h10016909100169091090E890E890E890E800011000000169091000000190E890),
                 .INIT_03                   (256'h0910011001B06A4AB0CA0A69091090E890E890E890E848906848906A4A100000),
                 .INIT_04                   (256'h1090E890E890E890E800002801B0CA0A69091090E890E8489068482801280169),
                 .INIT_05                   (256'h28489068482868B0684828000088000008000800080008006909100910091009),
                 .INIT_06                   (256'h0800080008000800080008000800080008000800080008000800002800080008),
                 .INIT_07                   (256'h0000080008000800080008000800080008000800080008000800080008000800),
                 .INIT_08                   (256'h0000000000000000000000000000000000000000000000000000000008280000),
                 .INIT_09                   (256'h0800080008000800080008000800080008000800080008000800280000000000),
                 .INIT_0A                   (256'h0008000800080008000800080008000800080008000800000800080008000800),
                 .INIT_0B                   (256'h0800080008000800080008000800080000080008000800080008000800080008),
                 .INIT_0C                   (256'h0008000800080008000008000800080008000800080008000800080008000800),
                 .INIT_0D                   (256'h0008000800080008000800080008000800080008000800080008000800080008),
                 .INIT_0E                   (256'h0800080008000800080008000800080008000800080008000800080000080008),
                 .INIT_0F                   (256'h0800080008000800080008000800080008002800080008000000080008000800),
                 .INIT_10                   (256'h0008000800080008000800082800080008000800080008000800080008000800),
                 .INIT_11                   (256'h0008000800080008000800080008000800080008000800080008000800080008),
                 .INIT_12                   (256'h0008000800080008000800080008000800080008000828000008000800080008),
                 .INIT_13                   (256'h0800080008000800080008000800280000080008000800080008000800080008),
                 .INIT_14                   (256'h0800080008000800080008000800280008000800080008000800080008000800),
                 .INIT_15                   (256'h0800080008002800080008000800080008000800080008000800080008000800),
                 .INIT_16                   (256'h0008000800080008000800080008002800000800080008000800080008000800),
                 .INIT_17                   (256'h0028000008000800080008000800080008000800080008000800080028000008),
                 .INIT_18                   (256'h0008000800080008000800080008000800080008000800080008000800080008),
                 .INIT_19                   (256'h0008000800082800000800080008000800080008000800080008000800080008),
                 .INIT_1A                   (256'h0800080008000800080008000800280000080008000800080008280000080008),
                 .INIT_1B                   (256'h0800080008000800080008000800080008000800082800000800080008000800),
                 .INIT_1C                   (256'h0028000008000800080008000800080008000828000008000800080008000800),
                 .INIT_1D                   (256'h0028000008000800080008000800280000080008000800080008000800080008),
                 .INIT_1E                   (256'h0000000000000000000000000000000000002800000800080008000800080008),
                 .INIT_1F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_20                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_21                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_22                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_23                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_24                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_25                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_26                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_27                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_28                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_29                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_2A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_2B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_2C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_2D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_2E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_2F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_30                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_31                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_32                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_33                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_34                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_35                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_36                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_37                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_38                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_39                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_3F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_40                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_41                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_42                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_43                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_44                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_45                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_46                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_47                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_48                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_49                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_4F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_50                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_51                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_52                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_53                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_54                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_55                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_56                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_57                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_58                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_59                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_5F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_60                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_61                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_62                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_63                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_64                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_65                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_66                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_67                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_68                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_69                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_6F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_70                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_71                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_72                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_73                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_74                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_75                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_76                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_77                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_78                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_79                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7A                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7B                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7C                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7D                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7E                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INIT_7F                   (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_00                  (256'hD55555555555557AA73955AAD57CB49F7C96A927EED57F7D7F7D7FDFFD3AABD2),
                 .INITP_01                  (256'h555575D55555555AAAAAAAAAAAD555555555AAAAAAAAAB555555557FFFFFFFF7),
                 .INITP_02                  (256'hF555555EAAABD55557555555555755555557AAAAAAAAABAAAAAAAAAAAAAD5555),
                 .INITP_03                  (256'h0000000000003AAAF557AAAAF5555D55555557555557AABAABAAAAAAAAAAAAAA),
                 .INITP_04                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_05                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_06                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_07                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_08                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_09                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0A                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0B                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0C                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0D                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0E                  (256'h0000000000000000000000000000000000000000000000000000000000000000),
                 .INITP_0F                  (256'h0000000000000000000000000000000000000000000000000000000000000000))
   kcpsm6_rom_h( .ADDRARDADDR               (address_a),
                 .ENARDEN                   (enable),
                 .CLKARDCLK                 (clk),
                 .DOADO                     (data_out_a_h[31:0]),
                 .DOPADOP                   (data_out_a_h[35:32]), 
                 .DIADI                     (data_in_a[31:0]),
                 .DIPADIP                   (data_in_a[35:32]), 
                 .WEA                       (4'b0000),
                 .REGCEAREGCE               (1'b0),
                 .RSTRAMARSTRAM             (1'b0),
                 .RSTREGARSTREG             (1'b0),
                 .ADDRBWRADDR               (address_b),
                 .ENBWREN                   (enable_b),
                 .CLKBWRCLK                 (clk_b),
                 .DOBDO                     (data_out_b_h[31:0]),
                 .DOPBDOP                   (data_out_b_h[35:32]), 
                 .DIBDI                     (data_in_b_h[31:0]),
                 .DIPBDIP                   (data_in_b_h[35:32]), 
                 .WEBWE                     (we_b),
                 .REGCEB                    (1'b0),
                 .RSTRAMB                   (1'b0),
                 .RSTREGB                   (1'b0),
                 .CASCADEINA                (1'b0),
                 .CASCADEINB                (1'b0),
                 .CASCADEOUTA               (),
                 .CASCADEOUTB               (),
                 .DBITERR                   (),
                 .ECCPARITY                 (),
                 .RDADDRECC                 (),
                 .SBITERR                   (),
                 .INJECTDBITERR             (1'b0),      
                 .INJECTSBITERR             (1'b0));  
    end // akv7;  
    //
  end // ram_4k_generate;
endgenerate      
//
// JTAG Loader 
//
generate
  if (C_JTAG_LOADER_ENABLE == 1) begin: instantiate_loader
    jtag_loader_6  #(  .C_FAMILY              (C_FAMILY),
                       .C_NUM_PICOBLAZE       (1),
                       .C_JTAG_LOADER_ENABLE  (C_JTAG_LOADER_ENABLE),        
                       .C_BRAM_MAX_ADDR_WIDTH (BRAM_ADDRESS_WIDTH),        
                       .C_ADDR_WIDTH_0        (BRAM_ADDRESS_WIDTH))
    jtag_loader_6_inst(.picoblaze_reset       (rdl_bus),
                       .jtag_en               (jtag_en),
                       .jtag_din              (jtag_din),
                       .jtag_addr             (jtag_addr[BRAM_ADDRESS_WIDTH-1 : 0]),
                       .jtag_clk              (jtag_clk),
                       .jtag_we               (jtag_we),
                       .jtag_dout_0           (jtag_dout),
                       .jtag_dout_1           (jtag_dout),  // ports 1-7 are not used
                       .jtag_dout_2           (jtag_dout),  // in a 1 device debug 
                       .jtag_dout_3           (jtag_dout),  // session.  However, Synplify
                       .jtag_dout_4           (jtag_dout),  // etc require all ports are
                       .jtag_dout_5           (jtag_dout),  // connected
                       .jtag_dout_6           (jtag_dout),
                       .jtag_dout_7           (jtag_dout));  
    
  end //instantiate_loader
endgenerate 
//
//
endmodule
//
//
//
//
///////////////////////////////////////////////////////////////////////////////////////////
//
// JTAG Loader 
//
///////////////////////////////////////////////////////////////////////////////////////////
//
//
// JTAG Loader 6 - Version 6.00
//
// Kris Chaplin - 4th February 2010
// Nick Sawyer  - 3rd March 2011 - Initial conversion to Verilog
// Ken Chapman  - 16th August 2011 - Revised coding style
//
`timescale 1ps/1ps
module jtag_loader_6 (picoblaze_reset, jtag_en, jtag_din, jtag_addr, jtag_clk, jtag_we, jtag_dout_0, jtag_dout_1, jtag_dout_2, jtag_dout_3, jtag_dout_4, jtag_dout_5, jtag_dout_6, jtag_dout_7);
//
parameter integer C_JTAG_LOADER_ENABLE = 1;
parameter         C_FAMILY = "V6";
parameter integer C_NUM_PICOBLAZE = 1;
parameter integer C_BRAM_MAX_ADDR_WIDTH = 10;
parameter integer C_PICOBLAZE_INSTRUCTION_DATA_WIDTH = 18;
parameter integer C_JTAG_CHAIN = 2;
parameter [4:0]   C_ADDR_WIDTH_0 = 10;
parameter [4:0]   C_ADDR_WIDTH_1 = 10;
parameter [4:0]   C_ADDR_WIDTH_2 = 10;
parameter [4:0]   C_ADDR_WIDTH_3 = 10;
parameter [4:0]   C_ADDR_WIDTH_4 = 10;
parameter [4:0]   C_ADDR_WIDTH_5 = 10;
parameter [4:0]   C_ADDR_WIDTH_6 = 10;
parameter [4:0]   C_ADDR_WIDTH_7 = 10;
//
output [C_NUM_PICOBLAZE-1:0]                    picoblaze_reset;
output [C_NUM_PICOBLAZE-1:0]                    jtag_en;
output [C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-1:0] jtag_din;
output [C_BRAM_MAX_ADDR_WIDTH-1:0]              jtag_addr;
output                                          jtag_clk ;
output                                          jtag_we;  
input  [C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-1:0] jtag_dout_0;
input  [C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-1:0] jtag_dout_1;
input  [C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-1:0] jtag_dout_2;
input  [C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-1:0] jtag_dout_3;
input  [C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-1:0] jtag_dout_4;
input  [C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-1:0] jtag_dout_5;
input  [C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-1:0] jtag_dout_6;
input  [C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-1:0] jtag_dout_7;
//
//
wire   [2:0]                                    num_picoblaze;        
wire   [4:0]                                    picoblaze_instruction_data_width; 
//
wire                                            drck;
wire                                            shift_clk;
wire                                            shift_din;
wire                                            shift_dout;
wire                                            shift;
wire                                            capture;
//
reg                                             control_reg_ce;
reg    [C_NUM_PICOBLAZE-1:0]                    bram_ce;
wire   [C_NUM_PICOBLAZE-1:0]                    bus_zero;
wire   [C_NUM_PICOBLAZE-1:0]                    jtag_en_int;
wire   [7:0]                                    jtag_en_expanded;
reg    [C_BRAM_MAX_ADDR_WIDTH-1:0]              jtag_addr_int;
reg    [C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-1:0] jtag_din_int;
wire   [C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-1:0] control_din;
wire   [C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-1:0] control_dout;
reg    [7:0]                                    control_dout_int;
wire   [C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-1:0] bram_dout_int;
reg                                             jtag_we_int;
wire                                            jtag_clk_int;
wire                                            bram_ce_valid;
reg                                             din_load;
//                                                
wire   [C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-1:0] jtag_dout_0_masked;
wire   [C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-1:0] jtag_dout_1_masked;
wire   [C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-1:0] jtag_dout_2_masked;
wire   [C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-1:0] jtag_dout_3_masked;
wire   [C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-1:0] jtag_dout_4_masked;
wire   [C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-1:0] jtag_dout_5_masked;
wire   [C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-1:0] jtag_dout_6_masked;
wire   [C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-1:0] jtag_dout_7_masked;
reg    [C_NUM_PICOBLAZE-1:0]                    picoblaze_reset_int;
//
initial picoblaze_reset_int = 0;
//
genvar i;
//
generate
  for (i = 0; i <= C_NUM_PICOBLAZE-1; i = i+1)
    begin : npzero_loop
      assign bus_zero[i] = 1'b0;
    end
endgenerate
//
generate
  //
  if (C_JTAG_LOADER_ENABLE == 1)
    begin : jtag_loader_gen
      //
      // Insert BSCAN primitive for target device architecture.
      //
      if (C_FAMILY == "S6")
        begin : BSCAN_SPARTAN6_gen
          BSCAN_SPARTAN6 # (.JTAG_CHAIN (C_JTAG_CHAIN))
          BSCAN_BLOCK_inst (.CAPTURE    (capture),
                            .DRCK       (drck),
                            .RESET      (),
                            .RUNTEST    (),
                            .SEL        (bram_ce_valid),
                            .SHIFT      (shift),
                            .TCK        (),
                            .TDI        (shift_din),
                            .TMS        (),
                            .UPDATE     (jtag_clk_int),
                            .TDO        (shift_dout)); 
            
        end 
      //
      if (C_FAMILY == "V6")
        begin : BSCAN_VIRTEX6_gen
          BSCAN_VIRTEX6 # ( .JTAG_CHAIN   (C_JTAG_CHAIN),
                            .DISABLE_JTAG ("FALSE"))
          BSCAN_BLOCK_inst (.CAPTURE      (capture),
                            .DRCK         (drck),
                            .RESET        (),
                            .RUNTEST      (),
                            .SEL          (bram_ce_valid),
                            .SHIFT        (shift),
                            .TCK          (),
                            .TDI          (shift_din),
                            .TMS          (),
                            .UPDATE       (jtag_clk_int),
                            .TDO          (shift_dout));
        end 
      //
      if (C_FAMILY == "7S")
        begin : BSCAN_7SERIES_gen
          BSCANE2 # (       .JTAG_CHAIN   (C_JTAG_CHAIN),
                            .DISABLE_JTAG ("FALSE"))
          BSCAN_BLOCK_inst (.CAPTURE      (capture),
                            .DRCK         (drck),
                            .RESET        (),
                            .RUNTEST      (),
                            .SEL          (bram_ce_valid),
                            .SHIFT        (shift),
                            .TCK          (),
                            .TDI          (shift_din),
                            .TMS          (),
                            .UPDATE       (jtag_clk_int),
                            .TDO          (shift_dout));
        end 
      //
      // Insert clock buffer to ensure reliable shift operations.
      //
      BUFG upload_clock (.I (drck), .O (shift_clk));
      //        
      //
      // Shift Register 
      //
      always @ (posedge shift_clk) begin
        if (shift == 1'b1) begin
          control_reg_ce <= shift_din;
        end
      end
      // 
      always @ (posedge shift_clk) begin
        if (shift == 1'b1) begin
          bram_ce[0] <= control_reg_ce;
        end
      end 
      //
      for (i = 0; i <= C_NUM_PICOBLAZE-2; i = i+1)
      begin : loop0 
        if (C_NUM_PICOBLAZE > 1) begin
          always @ (posedge shift_clk) begin
            if (shift == 1'b1) begin
              bram_ce[i+1] <= bram_ce[i];
            end
          end
        end 
      end
      // 
      always @ (posedge shift_clk) begin
        if (shift == 1'b1) begin
          jtag_we_int <= bram_ce[C_NUM_PICOBLAZE-1];
        end
      end
      // 
      always @ (posedge shift_clk) begin 
        if (shift == 1'b1) begin
          jtag_addr_int[0] <= jtag_we_int;
        end
      end
      //
      for (i = 0; i <= C_BRAM_MAX_ADDR_WIDTH-2; i = i+1)
      begin : loop1
        always @ (posedge shift_clk) begin
          if (shift == 1'b1) begin
            jtag_addr_int[i+1] <= jtag_addr_int[i];
          end
        end 
      end
      // 
      always @ (posedge shift_clk) begin 
        if (din_load == 1'b1) begin
          jtag_din_int[0] <= bram_dout_int[0];
        end
        else if (shift == 1'b1) begin
          jtag_din_int[0] <= jtag_addr_int[C_BRAM_MAX_ADDR_WIDTH-1];
        end
      end       
      //
      for (i = 0; i <= C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-2; i = i+1)
      begin : loop2
        always @ (posedge shift_clk) begin
          if (din_load == 1'b1) begin
            jtag_din_int[i+1] <= bram_dout_int[i+1];
          end
          if (shift == 1'b1) begin
            jtag_din_int[i+1] <= jtag_din_int[i];
          end
        end 
      end
      //
      assign shift_dout = jtag_din_int[C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-1];
      //
      //
      always @ (bram_ce or din_load or capture or bus_zero or control_reg_ce) begin
        if ( bram_ce == bus_zero ) begin
          din_load <= capture & control_reg_ce;
        end else begin
          din_load <= capture;
        end
      end
      //
      //
      // Control Registers 
      //
      assign num_picoblaze = C_NUM_PICOBLAZE-3'h1;
      assign picoblaze_instruction_data_width = C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-5'h01;
      //
      always @ (posedge jtag_clk_int) begin
        if (bram_ce_valid == 1'b1 && jtag_we_int == 1'b0 && control_reg_ce == 1'b1) begin
          case (jtag_addr_int[3:0]) 
            0 : // 0 = version - returns (7:4) illustrating number of PB
                // and [3:0] picoblaze instruction data width
                control_dout_int <= {num_picoblaze, picoblaze_instruction_data_width};
            1 : // 1 = PicoBlaze 0 reset / status
                if (C_NUM_PICOBLAZE >= 1) begin 
                  control_dout_int <= {picoblaze_reset_int[0], 2'b00, C_ADDR_WIDTH_0-5'h01};
                end else begin
                  control_dout_int <= 8'h00;
                end
            2 : // 2 = PicoBlaze 1 reset / status
                if (C_NUM_PICOBLAZE >= 2) begin 
                  control_dout_int <= {picoblaze_reset_int[1], 2'b00, C_ADDR_WIDTH_1-5'h01};
                end else begin
                  control_dout_int <= 8'h00;
                end
            3 : // 3 = PicoBlaze 2 reset / status
                if (C_NUM_PICOBLAZE >= 3) begin 
                  control_dout_int <= {picoblaze_reset_int[2], 2'b00, C_ADDR_WIDTH_2-5'h01};
                end else begin
                  control_dout_int <= 8'h00;
                end
            4 : // 4 = PicoBlaze 3 reset / status
                if (C_NUM_PICOBLAZE >= 4) begin 
                  control_dout_int <= {picoblaze_reset_int[3], 2'b00, C_ADDR_WIDTH_3-5'h01};
                end else begin
                  control_dout_int <= 8'h00;
                end
            5:  // 5 = PicoBlaze 4 reset / status
                if (C_NUM_PICOBLAZE >= 5) begin 
                  control_dout_int <= {picoblaze_reset_int[4], 2'b00, C_ADDR_WIDTH_4-5'h01};
                end else begin
                  control_dout_int <= 8'h00;
                end
            6 : // 6 = PicoBlaze 5 reset / status
                if (C_NUM_PICOBLAZE >= 6) begin 
                  control_dout_int <= {picoblaze_reset_int[5], 2'b00, C_ADDR_WIDTH_5-5'h01};
                end else begin
                  control_dout_int <= 8'h00;
                end
            7 : // 7 = PicoBlaze 6 reset / status
                if (C_NUM_PICOBLAZE >= 7) begin 
                  control_dout_int <= {picoblaze_reset_int[6], 2'b00, C_ADDR_WIDTH_6-5'h01};
                end else begin
                  control_dout_int <= 8'h00;
                end
            8 : // 8 = PicoBlaze 7 reset / status
                if (C_NUM_PICOBLAZE >= 8) begin 
                  control_dout_int <= {picoblaze_reset_int[7], 2'b00, C_ADDR_WIDTH_7-5'h01};
                end else begin
                  control_dout_int <= 8'h00;
                end
            15 : control_dout_int <= C_BRAM_MAX_ADDR_WIDTH -1;
            default : control_dout_int <= 8'h00;
            //
          endcase
        end else begin
          control_dout_int <= 8'h00;
        end
      end 
      //
      assign control_dout[C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-1:C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-8] = control_dout_int;
      //
      always @ (posedge jtag_clk_int) begin
        if (bram_ce_valid == 1'b1 && jtag_we_int == 1'b1 && control_reg_ce == 1'b1) begin
          picoblaze_reset_int[C_NUM_PICOBLAZE-1:0] <= control_din[C_NUM_PICOBLAZE-1:0];
        end
      end     
      //
      //
      // Assignments 
      //
      if (C_PICOBLAZE_INSTRUCTION_DATA_WIDTH > 8) begin
        assign control_dout[C_PICOBLAZE_INSTRUCTION_DATA_WIDTH-9:0] = 10'h000;
      end
      //
      // Qualify the blockram CS signal with bscan select output
      assign jtag_en_int = (bram_ce_valid) ? bram_ce : bus_zero;
      //
      assign jtag_en_expanded[C_NUM_PICOBLAZE-1:0] = jtag_en_int; 
      //
      for (i = 7; i >= C_NUM_PICOBLAZE; i = i-1)
        begin : loop4 
          if (C_NUM_PICOBLAZE < 8) begin : jtag_en_expanded_gen
            assign jtag_en_expanded[i] = 1'b0;
          end
        end
      //
      assign bram_dout_int = control_dout | jtag_dout_0_masked | jtag_dout_1_masked | jtag_dout_2_masked | jtag_dout_3_masked | jtag_dout_4_masked | jtag_dout_5_masked | jtag_dout_6_masked | jtag_dout_7_masked;
      //
      assign control_din = jtag_din_int;
      //
      assign jtag_dout_0_masked = (jtag_en_expanded[0]) ? jtag_dout_0 : 18'h00000;
      assign jtag_dout_1_masked = (jtag_en_expanded[1]) ? jtag_dout_1 : 18'h00000;
      assign jtag_dout_2_masked = (jtag_en_expanded[2]) ? jtag_dout_2 : 18'h00000;
      assign jtag_dout_3_masked = (jtag_en_expanded[3]) ? jtag_dout_3 : 18'h00000;
      assign jtag_dout_4_masked = (jtag_en_expanded[4]) ? jtag_dout_4 : 18'h00000;
      assign jtag_dout_5_masked = (jtag_en_expanded[5]) ? jtag_dout_5 : 18'h00000;
      assign jtag_dout_6_masked = (jtag_en_expanded[6]) ? jtag_dout_6 : 18'h00000;
      assign jtag_dout_7_masked = (jtag_en_expanded[7]) ? jtag_dout_7 : 18'h00000;
      //       
      assign jtag_en = jtag_en_int;
      assign jtag_din = jtag_din_int;
      assign jtag_addr = jtag_addr_int;
      assign jtag_clk = jtag_clk_int;
      assign jtag_we = jtag_we_int;
      assign picoblaze_reset = picoblaze_reset_int;
      //
    end
endgenerate
   //
endmodule
//
///////////////////////////////////////////////////////////////////////////////////////////
//
//  END OF FILE program.v
//
///////////////////////////////////////////////////////////////////////////////////////////
//
