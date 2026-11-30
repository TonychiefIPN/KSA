/*
 ****************************************************
 * Copyright (c) 2024 UPIIAP RTL Force             //
 * SPDX-License-Identifier: Apache-2.0             //
 ****************************************************
 *	PROYECTO:   TINY TAPEOUT 2026                   //
 *	ARCHIVO:    KOGGE STONE ADDER 7 BITS            //
 *	INSTITUTO:  INSTITUTO POLITECNICO NACIONAL      //
 *	AUTORES:    UPIIAP - RTL FORCE                  //
 *             LAGARTO - UPIIAP DIVISION           //
 *	TEAM LIDER: JOSE FLORES                         //
 *                                                 //
 ****************************************************
*/

module adder_top_level						(
	input		[6:0] a_i						,
	input		[6:0] b_i						,
	input				c_i						, 
	output	[6:0] s_o						,
	output			c_o
);

	//Declaracion de señales internas 
	wire 		[6:0]	cin_w						;	//Acarreos de entrada para los sumadores 
	wire		[6:0] cout_w					;	//Acarreo de salida para los sumadoires

	//Asignacion del acarreo de salida
	assign c_o = cin_w [6]					;

	//Instancia del generador de acarreos 
	carry_generator	carry_generatorv	(
		.a_i				(a_i					),
	   .b_i				(b_i					),
	   .c_i				(c_i					),
	   .cin_o			(cin_w				)
	);
	
	//Instancia de los FA
	full_adder			full_adder0			(
		.a_i				(a_i				[0]),
	   .b_i				(b_i				[0]),		
      .c_i				(c_i					),
      .s_o				(s_o  			[0]),
      .c_o				(cout_w			[0])
	);
	
	full_adder			full_adder1			(
		.a_i				(a_i				[1]),
	   .b_i				(b_i				[1]),		
      .c_i				(cin_w			[0]),
      .s_o				(s_o  			[1]),
      .c_o				(cout_w			[1])
	);
	
	
	full_adder			full_adder2			(
		.a_i				(a_i				[2]),
	   .b_i				(b_i				[2]),		
      .c_i				(cin_w			[1]),
      .s_o				(s_o  			[2]),
      .c_o				(cout_w			[2])
	);
	
	full_adder			full_adder3			(
		.a_i				(a_i				[3]),
	   .b_i				(b_i				[3]),		
      .c_i				(cin_w			[2]),
      .s_o				(s_o  			[3]),
      .c_o				(cout_w        [3])
	);
	
	full_adder			full_adder4			(
		.a_i				(a_i				[4]),
	   .b_i				(b_i				[4]),		
      .c_i				(cin_w			[3]),
      .s_o				(s_o  			[4]),
      .c_o				(cout_w        [4])
	);
	
	full_adder			full_adder5			(
		.a_i				(a_i				[5]),
	   .b_i				(b_i				[5]),		
      .c_i				(cin_w			[4]),
      .s_o				(s_o  			[5]),
      .c_o				(cout_w        [5])
	);
	
	full_adder			full_adder6			(
		.a_i				(a_i				[6]),
	   .b_i				(b_i				[6]),		
      .c_i				(cin_w			[5]),
      .s_o				(s_o  			[6]),
      .c_o				(cout_w        [6])
	);
	
endmodule 


/*
 ****************************************************
 * Copyright (c) 2024 UPIIAP RTL Force             //
 * SPDX-License-Identifier: Apache-2.0             //
 ****************************************************
 *	PROYECTO:   TINY TAPEOUT 2026                   //
 *	ARCHIVO:    KOGGE STONE ADDER 7 BITS            //
 *	INSTITUTO:  INSTITUTO POLITECNICO NACIONAL      //
 *	AUTORES:    UPIIAP - RTL FORCE                  //
 *             LAGARTO - UPIIAP DIVISION           //
 *	TEAM LIDER: JOSE FLORES                         //
 *                                                 //
 ****************************************************
*/

module adder_top_level_tb(					);

	//Entradas pasan a aser reg 
	reg		[6:0] a_r						;
	reg		[6:0] b_r						;
	reg				c_r						;

	//Salidas pasan a ser wire 
	wire		[6:0] s_w						;
	wire				c_w						;
	
	//Instancia del modulo 
	adder_top_level	DUT					(
		.a_i				(a_r					),
		.b_i				(b_r					),
		.c_i				(c_r					),
		.s_o				(s_w					),
		.c_o				(c_w					)
	);

	//Bloque inicial 
	initial
	begin
		a_r	= 7'b0							;
		b_r	= 7'b0							;
		c_r	= 1'b0							;
		
	end 
	
	//Bloque alwayas para estimulos
	always 
	begin
		//Resultado = 7'h14
		//Cout		= 1'b0
		#100
			a_r	= 7'h0a						;
			b_r	= 7'h0a						;
			c_r	= 1'b0						;
		//Resultado = 7'h1e
		//Cout		= 1'b0
		#100
			a_r	= 7'h0f						;
			b_r	= 7'h0f						;
			c_r	= 1'b0						;
		//Resultado = 7'h4f
		//Cout		= 1'b1
		#100
			a_r	= 7'h58						;
			b_r	= 7'h77						;
			c_r	= 1'b0						;
		//Resultado = 7'h10
		//Cout		= 1'b1
		#100
			a_r	= 7'h2a						;
			b_r	= 7'h66						;
			c_r	= 1'b0						;
		//Resultado = 7'h78
		//Cout		= 1'b0
		#100
			a_r	= 7'h25						;
			b_r	= 7'h53						;
			c_r	= 1'b0						;
		//Resultado = 7'h10
		//Cout		= 1'b1
		#100
			a_r	= 7'h2a						;
			b_r	= 7'h66						;
			c_r	= 1'b0						;
		//Resultado = 7'h7f
		//Cout		= 1'b0
		#100
			a_r	= 7'h1c						;
			b_r	= 7'h63						;
			c_r	= 1'b0						;
		//Resultado = 7'h0a
		//Cout		= 1'b1
		#100
			a_r	= 7'h15						;
			b_r	= 7'h75						;
			c_r	= 1'b0						;
		//Resultado = 7'h4d
		//Cout		= 1'b0
		#100
			a_r	= 7'h13						;
			b_r	= 7'h3a						;
			c_r	= 1'b0						;
		//Resultado = 7'h7e
		//Cout		= 1'b1
		#100
			a_r	= 7'h7f						;
			b_r	= 7'h7f						;
			c_r	= 1'b0						;
	end 
endmodule 