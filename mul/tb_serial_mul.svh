`timescale 1ns/1ps

module tb_serial_multiplier  ();

 localparam int unsigned N_TESTS = 10 ;


 // internal signal
 logic clk;
 logic rst_n;
 logic done;
 logic start_i;

 logic [15:0] op_A_i;
 logic [15:0]  op_B_i;
 logic [31:0]  result;

 // istantiation 

     serial_multiplier # (
        
     
              ) DUT (

              .clk(clk),
              .rst_n(rst_n),
              .done(done),
              .start_i(start_i),

              .op_A_i(op_A_i),       
              .op_B_i(op_B_i),                 
              .result( result)

              );


      // clock generation

      always begin 

           #5 clk = ~clk ;

            end 


       initial   begin 

                // initialize signals

              
        clk = 1'b0;
        rst_n = 1'b0;
        start_i = 1'b0;
         op_A_i = 0;
         op_B_i = 0;
             

             

        repeat (1) @( negedge clk) ;         /// wait for 4 clk negedge egde then release reset
        rst_n = 1'b1;

       

        @( negedge clk) ;
        start_i = 1;

        op_A_i = 3'b011;
        op_B_i = 3'b100;               // result = 12
        @( negedge clk) 
        start_i = 0;

        repeat (16 + 2) @( negedge clk) ;

        start_i = 1;

        op_A_i = 3'b011;
        op_B_i = 3'b011;               // result = 9
        @( negedge clk) 
        start_i = 0;

        repeat (16 + 2) @( negedge clk) ;



       repeat (N_TESTS) begin 

        start_i = 1 ;

        op_A_i = $urandom_range(1, 50);  // Random operand A
        op_B_i = $urandom_range(1, 50);   // Random operand B        

        @(negedge clk) ; 
        start_i = 0 ;

        repeat (16 + 2) @( negedge clk) ;

        @(negedge clk) ;


       end   

      repeat(4) @ (negedge clk) ;
      $stop;

    end
endmodule 