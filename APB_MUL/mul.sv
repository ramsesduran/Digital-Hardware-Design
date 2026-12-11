module APB_SERIAL_MUL
(
   input logic 	      	PCLK,
   input logic 	       	PRESETn,
   input logic 	[31:0]	PADDR,
   input logic  	      PSEL,
   input logic          PENABLE,
   input logic 		      PWRITE,
   input logic  [31:0]  PWDATA,
   output logic        	PREADY,
   output logic [31:0] 	PRDATA,
   output logic        	PSLAVEERR,
   
   output logic	[31:0]	OUT
);


       logic start_i;
       logic done ;
  
logic [3:0] count_d , count_q ;  
logic [15 :0] count_o;  

logic en_load_opa,en_load_opb , en_start_i ;
logic en_ciclo, en_count ,fine_Cont, clr_i,mul_res_valid,clr_reg  ;
logic [15 : 0] op_A , op_B ;
logic [31 : 0] OUT_d , mul_res_q, mul_res_d  ;
logic [16 : 0] sum ; //  17 bit

 typedef enum logic[1:0] {idle ,load, elaborazione , stop  } state_t;  
      state_t cs , ns ;



//register operando A 
always_ff@(posedge PCLK, negedge PRESETn) begin   
 
   
        if (~PRESETn)  begin
                 op_A <= '0;
      
        end else if (en_load_opa ) begin

                 op_A <= PWDATA ;

          end  
    
end 

//register operando  B
always_ff@(posedge PCLK, negedge PRESETn) begin   

   
        if (~PRESETn)  begin
                 op_B <= '0;
        end else if (en_load_opb ) begin
                 op_B <= PWDATA ;
          end  else if (en_ciclo)
         op_B <=  {1'b0 ,  op_B [15 : 1]} ;
    
end 

//start_reg
always_ff @ (posedge PCLK, negedge PRESETn)
begin
   if ( PRESETn == 1'b0 )
         start_i <= '0;
   else
      if (en_start_i == 1'b1)
         start_i <= PWDATA[0];
end


 //register d'uscita per il calcolo dei prodotti partiale 
always_ff@(posedge PCLK, negedge PRESETn) begin

   
        if (~PRESETn)
                  mul_res_q <= '0; 
        else if (clr_reg)                                              
                 mul_res_q <= '0; 
        else if (en_ciclo)                                                   
                  mul_res_q <= mul_res_d ;
          
end

//register d'uscita  per mantenere la valore dell'uscita (changer cette phrase fausse )
 
always_ff@(posedge PCLK, negedge PRESETn) begin

   
        if (~PRESETn) begin
                 // result_q <= '0; 
                 OUT <= '0; 
         
        end else if (mul_res_valid )                                                
                 // result_q <= result_d ;
                 OUT <= OUT_d;       
    
end



// contattore 
always_ff @(posedge PCLK, negedge PRESETn) begin    

    if(~PRESETn)
	 
      count_q <= '0;     

    else if (clr_i)        
    count_q <= '0;                    
     
    else if (en_count)               
		
        count_q <= count_d ;

    end

      assign count_d = count_q + 'd1 ;
      assign count_o = count_q ;                                                  
      assign fine_Cont = (count_o == 15 ) ? 1'b1 : 1'b0 ;
   
     

// FSM
always_ff @(posedge PCLK, negedge PRESETn) begin
    if (~PRESETn)
        cs <= idle;
    else
        cs <= ns;
end

// Bloc of transition
always_comb begin
    // Initialisation des signaux
    en_ciclo = 1'b0;
    en_count = 1'b0;
    mul_res_valid = 1'b0;
    clr_reg = 1'b0;
    clr_i = 1'b0;

    en_load_opa = 1'b0;
    en_load_opb = 1'b0;
    en_start_i = 1'b0;
     PRDATA ='0;
    // Transitions et opérations
    case (cs)

        idle: begin
            clr_reg = 1'b1;
            if (start_i) begin
               // en_ciclo = 1'b1;
                ns = elaborazione;
            end else if (PSEL && PENABLE) begin
                if (PWRITE) begin
                    // Écriture
                    case (PADDR[3:2])
                        2'b00: en_load_opa = 1'b1;
                        2'b01: en_load_opb = 1'b1;
                        2'b11: en_start_i = 1'b1;
                    endcase
               end
            end else
                ns = idle;
        end

        elaborazione: begin
            en_ciclo = 1'b1;
            en_count = 1'b1;
            if (fine_Cont) begin
                clr_i = 1'b1;
                mul_res_valid = 1'b1;
                ns = stop;
            end else
                ns = elaborazione;
        end

        stop: begin
            
            clr_i = 1'b1;
            if ((PENABLE == 1'b1) & (PWRITE == 1'b0) & (PSEL == 1'b1)) begin
                // Gestion de la lecture
                case ( PADDR [3:2] )

                 2'b10: PRDATA = OUT;

                endcase

            end
            ns = idle;
        end

        default: ns = idle;
    endcase
end

// calcolo della moltiplicazione 

always_comb
       begin 
        sum = 0 ;
       // result_d = result_q ;
        mul_res_d = mul_res_q ;
      

        case (cs)

          idle: begin 
          end

          elaborazione: begin 
            if (op_B [0] == 1'b1 )
               sum =  mul_res_q [31 : 16] + op_A  ;
            else 
                sum =  mul_res_q [31 : 16] ;

                mul_res_d = {sum , mul_res_q[15 : 1]};
               // result_d = {sum , mul_res_q[15 : 1]};
               OUT_d = {sum , mul_res_q[15 : 1]};

            end  

       stop : begin 
       end 
        endcase
    end 
    
assign done = mul_res_valid ; // en_out == mul_res_valid
 
//assign PREADY    =  ( mul_res_valid  == 1'b1 ) ? PENABLE  : '0 ;
assign PREADY    =  ( cs == idle | cs == stop) ? PENABLE  : '0 ;


// ERROR MANAGEMENT
always_comb
begin
PSLAVEERR = 0;
if ( ( (PENABLE == 1'b1) & (PSEL == 1'b1) ) & ( PADDR[11:0] > 12'h00F ) )
   begin
      PSLAVEERR = 1;
   end
end


endmodule 
