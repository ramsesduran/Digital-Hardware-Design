module testbench ();
    logic clk;
    logic rstn;
    logic red;
    logic yellow;
    logic green;
   
    traffic_light DUT (
        .clk(clk), 
        .rstn(rstn),
        .red(red), 
        .yellow(yellow),
        .green(green)
    );
   
  
    always begin
        #5 clk = ~clk;
    end
   
    // Initialisation
    initial begin
        clk   = 1'b0;  
        rstn  = 1'b0;

        #10;           
        rstn  = 1'b1;

        #1000;       
        $stop;
    end
endmodule