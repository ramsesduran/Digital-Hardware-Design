`timescale 1ns/1ps

module testbench ();

logic [3:0] A;
logic [3:0] B;
logic [3:0] SUM;
logic CIN,COUT;

ripple_carry_adder DUT ( .A(A), .B(B), .CIN(CIN), .SUM(SUM), .COUT(COUT) );

initial

begin

  A = 0;
  B = 0;
  CIN = 0;

 #2;

  A = 2;
  B = 5;
  CIN = 0;

  #2;


  A = 5;
  B = 5;
  CIN = 0;                                           

  #2;
 

  A = 9;
  B = 5;
  CIN = 0;


  #2;


  A = 10;
  B = 5;
  CIN = 0;                                          

  #2;

#2;

  A = 10;
  B = 6;
  CIN = 0;

  #2;


  A = 2;
  B = 5;
  CIN = 0;                                             

  #2;

  A = 10;
  B = 7;
  CIN = 0;

  #2;



$stop;

end
endmodule