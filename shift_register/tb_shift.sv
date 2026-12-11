`timescale 1ns/1ps

module testbench ();
  
   logic rstn;
   logic clk;
   
   logic ser_in;
   logic ser_out;
   logic [7:0] par_in;
   logic [7:0] par_out;
   logic [1:0] ctrl;
      
   shift_register DUT ( .clk(clk), .rstn(rstn), .ctrl(ctrl), .par_in(par_in), .ser_in(ser_in), .par_out(par_out), .ser_out(ser_out) );
   
   always
     begin 
        #5 clk = !clk;
     end
   
   initial
     begin
        clk = 0;
        rstn = 0;
	par_in = 8'b10011000;

       ser_in = 1'b0;
	   ctrl = 2'b00;
        
        #2 rstn = 1;
        
        @(negedge clk);
        
        @(negedge clk);
        
        ctrl = 2'b11;
        
        @(negedge clk);

        ctrl = 2'b10;
        
        @(negedge clk);
        @(negedge clk);

        ctrl = 2'b01;
        
        @(negedge clk);
        @(negedge clk);

        $stop;
     end
   
endmodule
