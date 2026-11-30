/*
 ****************************************************
 * Copyright (c) 2024 UPIIAP RTL Force             //
 * SPDX-License-Identifier: Apache-2.0             //
 ****************************************************
 *	PROYECTO:   TINY TAPEOUT 2026                  //
 *	ARCHIVO:    KOGGE STONE ADDER 7 BITS           //
 *	INSTITUTO:  INSTITUTO POLITECNICO NACIONAL     //
 *	AUTORES:    UPIIAP - RTL FORCE                 //
 *             LAGARTO - UPIIAP DIVISION           //
 *	TEAM LIDER: JOSE FLORES                        //
 *                                                 //
 ****************************************************
*/


`default_nettype none

module tt_um_ksa (
   input  wire [7:0] ui_in,    // Dedicated inputs
   output wire [7:0] uo_out,   // Dedicated outputs
   input  wire [7:0] uio_in,   // IOs: Input path
   output wire [7:0] uio_out,  // IOs: Output path
   output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
   input  wire       ena,      // always 1 when the design is powered, so you can ignore it
   input  wire       clk,      // clock
   input  wire       rst_n     // reset_n - low to reset
);

   //Este modulo instancia al top module del sumador.
   //Esto se puede ver como un wrapper
   adder_top_level  ksa_adder(
      .a_i          (ui_in[6:0]),
      .b_i          (uio_in[6:0]),
      .c_i          (ui_in[7]), 
      .s_o          (uo_out[6:0]),
      .c_o          (uo_out[7])
   );


  // All output pins must be assigned. If not used, assign to 0.
  //assign uo_out  = ui_in + uio_in;  // Example: ou_out is the sum of ui_in and uio_in
  assign uio_out = 8'b0;
  assign uio_oe  = 8'b0;

  // List all unused inputs to prevent warnings
  wire _unused = &{ena, clk, rst_n, 1'b0, uio_in[7]};

endmodule
