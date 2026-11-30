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


module carry_generator(
	input		[6:0] a_i					,
	input		[6:0] b_i					,
	input				c_i					,
	output 	[6:0] cin_o
);

	//Seccion de declaracion de señales internas 
	wire 		[6:0] p_w					;
	wire 		[6:0] g_w					;
	wire 		[5:0] px1_w					;
	wire 		[5:0] gx1_w					;
	wire 		[4:0] px2_w					;
	wire 		[4:0] gx2_w					;
	wire		[2:0] px3_w					;
	wire		[2:0] gx3_w					;
	
	//Instancias para el primer calculo de pg
	pg					pg0					(	
		.a_i			(a_i				[0]),
	   .b_i			(b_i				[0]),
	   .p_o			(p_w				[0]),
	   .g_o			(g_w				[0])
	);
	
	pg					pg1					(	
		.a_i			(a_i				[1]),
	   .b_i			(b_i				[1]),
	   .p_o			(p_w				[1]),
	   .g_o			(g_w				[1])
	);
	
	pg					pg2					(	
		.a_i			(a_i				[2]),
	   .b_i			(b_i				[2]),
	   .p_o			(p_w				[2]),
	   .g_o			(g_w				[2])
	);
	
	pg					pg3					(	
		.a_i			(a_i				[3]),
	   .b_i			(b_i				[3]),
	   .p_o			(p_w				[3]),
	   .g_o			(g_w				[3])
	);
	
	pg					pg4					(	
		.a_i			(a_i				[4]),
	   .b_i			(b_i				[4]),
	   .p_o			(p_w				[4]),
	   .g_o			(g_w				[4])
	);
	
	pg					pg5					(	
		.a_i			(a_i				[5]),
	   .b_i			(b_i				[5]),
	   .p_o			(p_w				[5]),
	   .g_o			(g_w				[5])
	);
	
	pg					pg6					(	
		.a_i			(a_i				[6]),
	   .b_i			(b_i				[6]),
	   .p_o			(p_w				[6]),
	   .g_o			(g_w				[6])
	);
	
	//Instancias para el primer calculo de pgx
	pgx				pgx1_10				(
		.pprev_i		(p_w				[0]),
	   .gprev_i		(g_w				[0]),
	   .p_i			(p_w				[1]),
	   .g_i			(g_w				[1]),
	   .p_o			(px1_w			[0]),
	   .g_o			(gx1_w			[0])
	);
	
	pgx				pgx1_21				(
		.pprev_i		(p_w				[1]),
	   .gprev_i		(g_w				[1]),
	   .p_i			(p_w				[2]),
	   .g_i			(g_w				[2]),
	   .p_o			(px1_w			[1]),
	   .g_o			(gx1_w			[1])
	);
	
	pgx				pgx1_32				(
		.pprev_i		(p_w				[2]),
	   .gprev_i		(g_w				[2]),
	   .p_i			(p_w				[3]),
	   .g_i			(g_w				[3]),
	   .p_o			(px1_w			[2]),
	   .g_o			(gx1_w			[2])
	);
	
	pgx				pgx1_43				(
		.pprev_i		(p_w				[3]),
	   .gprev_i		(g_w				[3]),
	   .p_i			(p_w				[4]),
	   .g_i			(g_w				[4]),
	   .p_o			(px1_w			[3]),
	   .g_o			(gx1_w			[3])
	);
	
	pgx				pgx1_54				(
		.pprev_i		(p_w				[4]),
	   .gprev_i		(g_w				[4]),
	   .p_i			(p_w				[5]),
	   .g_i			(g_w				[5]),
	   .p_o			(px1_w			[4]),
	   .g_o			(gx1_w			[4])
	);
	
	pgx				pgx1_65				(
		.pprev_i		(p_w				[5]),
	   .gprev_i		(g_w				[5]),
	   .p_i			(p_w				[6]),
	   .g_i			(g_w				[6]),
	   .p_o			(px1_w			[5]),
	   .g_o			(gx1_w			[5])
	);
	
	//Instancias para el segundo calculo de pgx
	pgx				pgx2_20				(
		.pprev_i		(p_w				[0]),
	   .gprev_i		(g_w				[0]),
	   .p_i			(px1_w			[1]),
	   .g_i			(gx1_w			[1]),
	   .p_o			(px2_w			[0]),
	   .g_o			(gx2_w			[0])
	);
	
	pgx				pgx2_30				(
		.pprev_i		(px1_w			[0]),
	   .gprev_i		(gx1_w			[0]),
	   .p_i			(px1_w			[2]),
	   .g_i			(gx1_w			[2]),
	   .p_o			(px2_w			[1]),
	   .g_o			(gx2_w			[1])
	);
	
	pgx				pgx2_41				(
		.pprev_i		(px1_w			[1]),
	   .gprev_i		(gx1_w			[1]),
	   .p_i			(px1_w			[3]),
	   .g_i			(gx1_w			[3]),
	   .p_o			(px2_w			[2]),
	   .g_o			(gx2_w			[2])
	);
	
	pgx				pgx2_52				(
		.pprev_i		(px1_w			[2]),
	   .gprev_i		(gx1_w			[2]),
	   .p_i			(px1_w			[4]),
	   .g_i			(gx1_w			[4]),
	   .p_o			(px2_w			[3]),
	   .g_o			(gx2_w			[3])
	);
	
	pgx				pgx2_63				(
		.pprev_i		(px1_w			[3]),
	   .gprev_i		(gx1_w			[3]),
	   .p_i			(px1_w			[5]),
	   .g_i			(gx1_w			[5]),
	   .p_o			(px2_w			[4]),
	   .g_o			(gx2_w			[4])
	);
	
	//Instancias para el tercer calculo de pgx
	pgx				pgx3_40				(
		.pprev_i		(p_w				[0]),
	   .gprev_i		(g_w				[0]),
	   .p_i			(px2_w			[2]),
	   .g_i			(gx2_w			[2]),
	   .p_o			(px3_w			[0]),
	   .g_o			(gx3_w			[0])
	);
	
	pgx				pgx3_50				(
		.pprev_i		(px1_w			[0]),
	   .gprev_i		(gx1_w			[0]),
	   .p_i			(px2_w			[3]),
	   .g_i			(gx2_w			[3]),
	   .p_o			(px3_w			[1]),
	   .g_o			(gx3_w			[1])
	);
	
	pgx				pgx3_60				(
		.pprev_i		(px2_w			[0]),
	   .gprev_i		(gx2_w			[0]),
	   .p_i			(px2_w			[4]),
	   .g_i			(gx2_w			[4]),
	   .p_o			(px3_w			[2]),
	   .g_o			(gx3_w			[2])
	);
	
	//Instancias para el calculo de los acarreos 
	carry_calc		carry_calc1			(
		.p_i			(p_w				[0]),	
	   .g_i			(g_w				[0]),	
	   .c_i			(c_i					),	
	   .cin_o		(cin_o			[0])
	);
	
	carry_calc		carry_calc2			(
		.p_i			(px1_w			[0]),	
	   .g_i			(gx1_w			[0]),	
	   .c_i			(c_i					),	
	   .cin_o		(cin_o			[1])
	);
	
	carry_calc		carry_calc3			(
		.p_i			(px2_w			[0]),	
	   .g_i			(gx2_w			[0]),	
	   .c_i			(c_i					),	
	   .cin_o		(cin_o			[2])
	);
	
	carry_calc		carry_calc4			(
		.p_i			(px2_w			[1]),	
	   .g_i			(gx2_w			[1]),	
	   .c_i			(c_i					),	
	   .cin_o		(cin_o			[3])
	);
	
	carry_calc		carry_calc5			(
		.p_i			(px3_w			[0]),	
	   .g_i			(gx3_w			[0]),	
	   .c_i			(c_i					),	
	   .cin_o		(cin_o			[4])
	);
	
	carry_calc		carry_calc6			(
		.p_i			(px3_w			[1]),	
	   .g_i			(gx3_w			[1]),	
	   .c_i			(c_i					),	
	   .cin_o		(cin_o			[5])
	);
	
	carry_calc		carry_calc7			(
		.p_i			(px3_w			[2]),	
	   .g_i			(gx3_w			[2]),	
	   .c_i			(c_i					),	
	   .cin_o		(cin_o			[6])
	);
	
endmodule 