
/*
cette partie definir les ports implicites ou de maniere genereale les signaux (nom) d'entres et sortis des master et slave et l'espace memoire 
ou elles sont stocker conduit pas les bus et est utiliser 
dans le code 
NB: il s'agit d'une librairie qui defnir comment sont les ports et les memoires associer
*/


interface APB_BUS
#(
    parameter APB_ADDR_WIDTH = 32,
    parameter APB_DATA_WIDTH = 32
);

    logic [APB_ADDR_WIDTH-1:0]                                        paddr;
    logic [APB_DATA_WIDTH-1:0]                                        pwdata;
    logic                                                             pwrite;
    logic                                                             psel;
    logic                                                             penable;
    logic [APB_DATA_WIDTH-1:0]                                        prdata;
    logic                                                             pready;
    logic                                                             pslverr;

   // Master Side
   //***************************************
   modport Master
   (
      output      paddr,  pwdata,  pwrite, psel,  penable,
      input       prdata,          pready,        pslverr
   );

   // Slave Side
   //***************************************
   modport Slave
   (
      input      paddr,  pwdata,  pwrite, psel,  penable,
      output     prdata,          pready,        pslverr
   );

endinterface

// SOC PERIPHERALS APB BUS PARAMETRES
`define NB_MASTER  4                          //Cela signifie que NB_MASTER est une constante égale à 4. Chaque fois que NB_MASTER

// MASTER PORT 0
`define PWM0_START_ADDR          32'h0000_0000
`define PWM0_END_ADDR            32'h0000_0FFF

// MASTER PORT 1
`define PWM1_START_ADDR          32'h0000_1000
`define PWM1_END_ADDR            32'h0000_1FFF

// MASTER PORT 2
`define PWM2_START_ADDR          32'h0000_2000
`define PWM2_END_ADDR            32'h0000_2FFF

// MASTER PORT 3
`define PWM3_START_ADDR          32'h0000_3000
`define PWM3_END_ADDR            32'h0000_3FFF

