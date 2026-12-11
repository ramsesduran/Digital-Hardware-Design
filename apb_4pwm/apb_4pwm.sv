module APB_PWM4
(
   input logic 		   PCLK,
   input logic 		   PRESETn,

   input logic 	[31:0]   PADDR,
   input logic  	         PSEL,
   input logic             PENABLE,
   input logic 		   PWRITE,
   input logic  [31:0]     PWDATA,
   output logic        	   PREADY,
   output logic [31:0] 	   PRDATA,
   output logic            PSLAVEERR,

   output logic [7:0] PWM
 
);

genvar i;

APB_BUS s_apb_slave (); // creer une instance de l'interface APB_BUS appeler s_apb_slave pour regrouper les signaux de l'esclave relative a la question 1 (slave interne)
APB_BUS s_pwm_bus   [3:0]();  // crée un tableau d'instances de l'interface APB_BUS pour connecter chaque signal de l'esclave à un bus spécifique pour les modules PWM

assign s_apb_slave.paddr   = PADDR;
assign s_apb_slave.pwdata  = PWDATA;
assign s_apb_slave.pwrite  = PWRITE;
assign s_apb_slave.psel    = PSEL;
assign s_apb_slave.penable = PENABLE;
assign PRDATA              = s_apb_slave.prdata;
assign PREADY              = s_apb_slave.pready;
assign PSLAVEERR           = s_apb_slave.pslverr;

/*apb_node_wrap permet la connection entre le slave (testbench) et le master choisir en connectant apb_slave a s_apb_slave instancier dans apb_node_wrap 

*/
apb_node_wrap #(
     .APB_ADDR_WIDTH ( 32 ),
     .APB_DATA_WIDTH ( 32 )
) apb_node_i (
     .clk_i               ( PCLK        ),
     .rst_ni              ( PRESETn     ),

     .apb_slave           ( s_apb_slave ),

     .apb_masters         ( s_pwm_bus   )
    );

/*connecte s_pwm_bus le bus de tranfert de de donner au slave connaissant que se dernier est deja connecte au master
*/
generate
for (i = 0; i<4; i++)
begin
   apb_pwm_wrap apb_pwm_wrap_i (
     .clk_i(PCLK),
     .rst_ni(PRESETn),
     
     .apb_slave(s_pwm_bus[i]),
     
     .PWM(PWM[i])
);
end
endgenerate

endmodule


// differncier les nodes des bus (slite)