/*
 * Copyright (c) 2024 Alexis Cruz Zabalegui
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_deco7seg (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);
    reg[6:0] seg;  //valor del segmento (tamaño de indices) vamos del 0 al 6
    always @(*) case (ui_in[3:0])
        begin
            case (ui_in[3:0])
                4'd0: seg=7'b0111111; 
                4'd1: seg=7'b0000110;
                4'd2: seg=7'b1011011;
                4'd3: seg=7'b1001111;
                4'd4: seg=7'b1100110;
                4'd5: seg=7'b1101101;
                4'd6: seg=7'b1111101;
                4'd7: seg=7'b0000111;
                4'd8: seg=7'b1111111;
                4'd9: seg=7'b1101111;
                default: seg=7'b1000000;
            endcase
        end
    
    assign uo_out[6:0]  = seg;
    assign uo_out[7]  = 1'b0;
    assign uio_out = 8'b0;
    assign uio_oe  = 8'b0;
    
          
  // List all unused inputs to prevent warnings
        wire _unused = &{ena, clk, rst_n, ui_in[7:4], uio_in};
        

endmodule
