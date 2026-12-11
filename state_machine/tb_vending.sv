`timescale 1ns/1ps

module testbench ();
   
logic clk;
logic rstn;
logic dime;
logic niche;
logic out;
   ;

   vending  DUT
                    (
                         .clk(clk),
                         .rstn(rstn),
                         .dime(dime),
                         .niche(niche),
                         .out(out)
         );
   
   always
     begin
        #5 clk = !clk;
     end
   
   initial
     begin
        clk   = 1'b0;
        rstn  = 1'b0;
        dime  = 1'b0;
	niche = 1'b0;

        #2 rstn = 1'b1;
        
        @(negedge clk);
        
        @(negedge clk);
        
        dime  = 1'b1;
	    niche = 1'b0;

        
        @(negedge clk);

        dime  = 1'b0;        
        niche = 1'b1;
        
        @(negedge clk);
        
        @(negedge clk);

        dime  = 1'b0;
        niche = 1'b1;
        
        @(negedge clk);
        
        dime  = 1'b0;        
        niche = 1'b1;
        
        @(negedge clk);
        
        dime  = 1'b0;        
        niche = 1'b1;

        @(negedge clk);
        
        $stop;
     end
   
endmodule
