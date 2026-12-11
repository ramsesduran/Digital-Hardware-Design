module APB_PWM (
    input  logic        PCLK,
    input  logic        PRESETn,
    input  logic [31:0] PADDR,
    input  logic        PSEL,
    input  logic        PENABLE,
    input  logic        PWRITE,
    input  logic [31:0] PWDATA,                      //OUT_MUL
    output logic        PREADY,
    output logic [31:0] PRDATA,
    output logic        PSLAVEERR,
    output logic [31:0]  PWM
);

 // declaration param
typedef enum logic[1:0] {idle, high, low} state_t;  
state_t cs, ns;

    logic [31:0] pwm_period;
    logic [31:0] pwm_pulse;
    logic [31:0]  pwm_size;
    logic        pwm_enable;

logic [31:0] count_d , count_q , clr_count ;  
logic en_period , en_pulse ,en_size ,en_pwm ;
   


//internal  REGISTERS

//period_reg
always_ff@(posedge PCLK, negedge PRESETn) begin   

   
        if (~PRESETn)
                 pwm_period <= '0;
          else if (en_period )
                 pwm_period <= PWDATA ;          // OUT_MUL
    
end 

//pulse_reg
always_ff@(posedge PCLK, negedge PRESETn) begin   

   
        if (~PRESETn)
                 pwm_pulse <= '0;
          else if (en_pulse )
                 pwm_pulse <= PWDATA ;  
    
end 

//size_reg
always_ff@(posedge PCLK, negedge PRESETn) begin   

   
        if (~PRESETn)
                 pwm_size <= '0;
          else if (en_size )
                 pwm_size <= PWDATA ; 
    
end 

//pwm_reg
always_ff@(posedge PCLK, negedge PRESETn) begin   

   
        if (~PRESETn)
                 pwm_enable <= '0;
          else if (en_pwm )
                 pwm_enable <= PWDATA [0] ;
   
end 


//counter 
always_ff @(posedge PCLK, negedge PRESETn) begin    

    if(~PRESETn)
	 
      count_q <= '0;                                     
     
	   else if (clr_count)
		  
	    count_q <= '0;

    	else                
		
        count_q <= count_d ;

    end

      assign count_d = count_q + 32'd1 ;
   
     
 // FSM state
 always @(posedge PCLK or negedge PRESETn) begin 

        if(~PRESETn)
           cs <= idle ;
        else 
           cs <= ns ;
      end 


 always_comb begin
        ns = idle;         
        PWM = 0;          
        clr_count = 0;   

        case (cs)
            idle: begin
                PWM = 0;
                if (pwm_enable == 1) begin
                    ns = high;
                    clr_count = 1;  
                end
            end

            high: begin
                PWM = pwm_size;
                if (pwm_enable == 0) begin
                    ns = idle;
                end else if (count_q == pwm_pulse) begin
                    ns = low;               
                end else 
                    ns = high;
            end

            low: begin
                PWM = 0;
                if (pwm_enable == 0) begin
                    ns = idle;
                end else if (count_q == pwm_period) begin
                    ns = high;
                    clr_count = 1;  
                end else 
                    ns = low;
            end

        endcase
    end


// DECODER
always_comb
begin

en_pulse  = 1'b0;
en_period = 1'b0;
en_size   = 1'b0;
en_pwm = 1'b0;

if ( (PENABLE == 1'b1) & (PWRITE == 1'b1) & (PSEL == 1'b1) )
   begin
      case ( PADDR[3:2] )
         2'b00: en_period = 1'b1;
         2'b01: en_pulse  = 1'b1;
         2'b10: en_size   = 1'b1;
         2'b11: en_pwm = 1'b1;
      endcase
   end
end

// READ LOGIC
always_comb
begin
PRDATA = '0;
   case ( PADDR [3:2] )
      2'b00: PRDATA = pwm_period;
      2'b01: PRDATA = pwm_pulse;
      2'b10: PRDATA = {24'd0,pwm_size};
      2'b11: PRDATA = {31'd0,en_pwm};
   endcase
end



assign PREADY    = PENABLE;

// ERROR MANAGEMENT
always_comb
begin
PSLAVEERR = 0;

if ( ( (PENABLE == 1'b1) & (PSEL == 1'b1) ) & ( PADDR[11:0] > 12'h00F ) )
   begin
      PSLAVEERR = 1;
   end
end

/* PADDR[11:0] > 12'h00F definir la plage d'adresse utilise et en occurence indique que seule les 16 premier
 adresse sont valides pour cette esclave
 0x0000_0000 a 0x0000_00000 equivaut a 16 (sur 32 disponible , zero pris en exemple voir librerie)

 apres conclusion le meme code pouvait gerer toutes les plages d'erreur et le faisais pour la car des 4 slave en utlisant juste les bits
 necessaire dans ce cas pas besoin de complique , cette logique fonctionne mais en utilisant la logique precedente elle fonctionnera aussi
 car 00001 0000 0000 0000 et 0001 1111 1111 1111  pour 0x1000 et 0x1FFF on juste besoin de verifier la plage 0x000 et 0xFFF
*/


endmodule