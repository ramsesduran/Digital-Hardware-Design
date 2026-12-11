module out_counter  (
   output logic [7:0] ONE_HOT, 
   output logic [2 :0]  out ,
   input logic up_down,
   input logic en,
   input logic clk,
   input logic rst_n  );


logic [2:0] count_q ;



always_ff @(posedge clk or negedge rst_n) begin
    if (~rst_n)
        count_q <= '0; 
    else if (en) begin
        if (up_down)
            count_q <= count_q + 1; 
        else
            count_q <= count_q - 1; 
    end
end


always_comb
 begin 
          case (count_q)

        3'b000 : out = 000;
        3'b001 : out = 001;
        3'b010 : out = 011;
        3'b011 : out = 010;
        3'b100 : out = 110;
        3'b101 : out = 111 ;
        3'b110 : out = 101;
        3'b111 : out = 100;

     default : out = '0;
 
 endcase
 end 

always_comb
 begin 
          case (count_q)

        3'b000 : ONE_HOT = {7'b0, 1'b1};
        3'b001 : ONE_HOT = {6'b0, 1'b1, 1'b0};
        3'b010 : ONE_HOT = {5'b0, 1'b1, 2'b0};
        3'b011 : ONE_HOT = {4'b0, 1'b1, 3'b0};
        3'b100 : ONE_HOT = {3'b0, 1'b1, 4'b0};
        3'b101 : ONE_HOT = {2'b0, 1'b1, 5'b0};
        3'b110 : ONE_HOT = {1'b0, 1'b1, 6'b0};
        3'b111 : ONE_HOT = {1'b1, 7'b0};

     default : ONE_HOT = '0;
 
 endcase
 end 

endmodule 

