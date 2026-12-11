`timescale 1ns/1ps

module gray_counter_tb ();


  logic [7:0] ONE_HOT;
  logic [2:0] out;
  logic up_down;
  logic en;
  logic clk;
  logic rst_n;

  out_counter DUT (
      .ONE_HOT(ONE_HOT),
      .out(out),
      .up_down(up_down),
      .en(en),
      .clk(clk),
      .rst_n(rst_n)
  );

  always begin
    #5 clk = ~clk;
  end

  
  initial begin
    
    clk = 0;
    rst_n = 1'b0;
    en = 0;

    
    #5 rst_n = 1'b1;

   
    @(negedge clk);
    en = 1;
    up_down = 1;

    
    repeat (3) @(negedge clk);

   
    up_down = 0;
    repeat (3) @(negedge clk);

    up_down = 1;
    @(negedge clk);

    
    $stop;
  end

endmodule