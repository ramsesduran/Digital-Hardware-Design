module APB_SERIAL_PWM
(
   input logic 		   PCLK,
   input logic 		   PRESETn,

   input logic  [31:0]      PADDR,
   input logic  	         PSEL,
   input logic             PENABLE,
   input logic 		   PWRITE,
   input logic  [31:0]      PWDATA,
   output logic        	   PREADY,
   output logic [31:0] 	   PRDATA,
   output logic            PSLAVEERR,

   output logic     [31:0]    PWM ,
   output logic	[31:0]	OUT
 
);



APB_BUS s_apb_slave ();             //slave to master bus 
APB_BUS s_serial_pwm_bus  [1:0](); //master to slave bus

assign s_apb_slave.paddr   = PADDR;
assign s_apb_slave.pwdata  = PWDATA;
assign s_apb_slave.pwrite  = PWRITE;
assign s_apb_slave.psel    = PSEL;
assign s_apb_slave.penable = PENABLE;
assign PRDATA              = s_apb_slave.prdata;
assign PREADY              = s_apb_slave.pready;
assign PSLAVEERR           = s_apb_slave.pslverr;

apb_node_wrap #(
     .APB_ADDR_WIDTH ( 32 ),
     .APB_DATA_WIDTH ( 32 )
) apb_node_i (
     .clk_i               ( PCLK        ),
     .rst_ni              ( PRESETn     ),

     .apb_slave           ( s_apb_slave ),

     .apb_masters         (  s_serial_pwm_bus  )   
    );

 
apb_pwm_wrap apb_pwm_wrap_i (
     .clk_i(PCLK),
     .rst_ni(PRESETn),
     
     .apb_slave(s_serial_pwm_bus[1]),
     
     .PWM(PWM)
     
);//apb_pwm_wrap

apb_serial_wrap apb_serial_wrap_i (
     .clk_i(PCLK),
     .rst_ni(PRESETn),
     
     .apb_slave(s_serial_pwm_bus[0]),
     
     .OUT(OUT)
     
); //apb_serial_wrap


endmodule

