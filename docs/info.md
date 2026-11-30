<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

El sumador Kogge-Stone (KSA) es una arquitectura de suma paralela que utiliza
una red de prefijos para calcular los acarreos. A diferencia del sumador Ripple
Carry Adder (RCA), donde los acarreos se propagan secuencialmente entre los bits,
el KSA calcula los acarreos mediante varias etapas de procesamiento paralelo.
La suma es llevada a cabo mediante la instancia de los full adders.
Para el calculo de los acarreos, la implementación propuesta recibe dos operandos
de 7 bits, y se divide en tres etapas principales: preprocesamiento, generación y
postprocesamiento. El resultado se representa mediante 8 bits para conservar el
acarreo final.
## How to test

El testbench es un entorno de prueba que se utiliza para verificar el correcto funcionamiento
del módulo. Se construyó utilizando un conjunto de señales de entrada
y salida que permiten simular diferentes condiciones de operación. Las señales de
entrada incluyen los operandos A, B y Cin. Las señales de salida incluyen el resultado
de la operación y el bit de acarreo.
## External hardware

Para llevar el sumador a la implementación y validación práctica, utilizamos la
tarjeta de desarrollo DE2, una plataforma orientada a fines educativos y de investigación,
equipada con la FPGA Cyclone II EP2C35F672C6. Esta elección nos permitió
verificar el funcionamiento correcto del sumador en hardware real.
