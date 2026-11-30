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


module pgx(
	input		pprev_i							,
	input		gprev_i							,
	input		p_i								,
	input		g_i								,
	output	p_o								,
	output	g_o		
);

	//Calculo de p
	assign p_o = p_i & pprev_i				;
	
	//Calculo de g
	assign g_o = (p_i & gprev_i) | g_i	;
	
endmodule 