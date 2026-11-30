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


module carry_calc(
	input 	p_i	,
	input 	g_i	,
	input 	c_i	,
	output 	cin_o
);

	//Asignacion del valor de los acarreos 
	assign cin_o = (p_i & c_i) | (g_i);

endmodule 