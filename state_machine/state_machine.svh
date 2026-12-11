module vending
( 
      input logic 	clk,
      input logic 	rstn,
      input logic 	dime,
      input logic 	niche,
      output logic 	out
);

enum { S0, S1, S2, S3 } state, next_state;

always_ff@(posedge clk, negedge rstn)
begin
if (rstn==1'b0)
   state <= S0;
else
   state <= next_state; 
end

always_comb
begin
out = 0;
   case (state)
   S0: begin
          if (niche==1'b1)
             next_state = S1;
          else
	     if (dime ==1'b1)
                next_state = S2;
             else
                next_state = S0;
       end
   
   S1: begin
          if (niche==1'b1)
             next_state = S2;
          else
	     if (dime ==1'b1)
                next_state = S3;
             else
                next_state = S1;
       end
    
    S2: begin
          if (niche==1'b1 | dime ==1'b1)
                next_state = S3;
             else
                next_state = S2;
       end

    S3: begin
          out = 1;
          next_state = S0;
        end
	
    default: begin 
                next_state = S0;
             end

   endcase
end

endmodule

