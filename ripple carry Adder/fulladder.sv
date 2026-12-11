
module half_adder
(

input logic A,
input logic B,
output logic SUM,
output logic COUT

);

assign SUM = A ^ B;
assign COUT = A & B;

endmodule


module full_adder
(
input logic A,
input logic B,
input logic CIN,
output logic SUM,
output logic COUT
);
logic S1,C1,C2;
half_adder ha_0_i ( .A(A), .B(CIN), .SUM(S1), .COUT(C1) );
half_adder ha_1_i ( .A(B), .B(S1), .SUM(SUM), .COUT(C2) );

assign COUT = C1 ^ C2;

endmodule


module ripple_carry_adder

 (

input logic [3:0] A,
input logic [3:0] B,
input logic CIN,
output logic [3:0] SUM,
output logic COUT

  );

logic [4:0] INT;
genvar i;

generate

 begin
    for ( i=0; i<4; i++ )
     begin
       full_adder fa_i ( .A(A[i]), .B(B[i]), .CIN(INT[i]), .SUM(SUM[i]), .COUT(INT[i+1]) );
    end
  end
endgenerate

assign INT[0] = CIN;
assign COUT = INT[4];

endmodule