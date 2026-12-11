
module apb_pwm_wrap (
   input logic clk_i,
   input logic rst_ni,

   APB_BUS.Slave apb_slave,
   
   output [7:0]  PWM
);

APB_PWM apb_pwm_i (
   .PCLK     ( clk_i             ), 
   .PRESETn  ( rst_ni            ),
    
   .PADDR    ( apb_slave.paddr   ),
   .PSEL     ( apb_slave.psel    ),
   .PENABLE  ( apb_slave.penable ),
   .PWRITE   ( apb_slave.pwrite  ),
   .PWDATA   ( apb_slave.pwdata  ),
   .PREADY   ( apb_slave.pready  ),
   .PRDATA   ( apb_slave.prdata  ),
   .PSLAVEERR( apb_slave.pslverr ),
   
   .PWM      ( PWM                 )

);
   
endmodule


//ce module creer les ports d'entre de notre slave final qui sera connecte au bus , celui ci (bus) etant connecter au master 
//  la declaration des clk clk_i et rst_ni c'es t juste pour ne pas s'embrouiller a confondre les signaux
// donc permet de faire une distintion meilleurs des signaux