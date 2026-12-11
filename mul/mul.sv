module serial_multiplier (
      input logic clk ,
      input logic rst_n ,
      input logic start_i,

      input logic [15:0]    op_A_i ,
      input logic [15:0]    op_B_i ,
      output logic done ,
      output logic [31 : 0] result 

       );


logic [3:0] count_d , count_q ;  
logic [15 :0] count_o;  

  
logic en_ciclo, en_count, en_load ,fine_Cont, clr_i,mul_res_valid,clr_reg  ;
logic [15 : 0] op_A , op_B ;
logic [31 : 0]    result_q ,result_d , mul_res_q, mul_res_d  ;
logic [16 : 0] sum ;

 typedef enum logic[1:0] {idle , elaborazione , stop  } state_t;  
      state_t cs , ns ;

//register operando A and B


always_ff@(posedge clk, negedge rst_n) begin   

   
        if (~rst_n)  begin
                 op_A <= '0;
                 op_B <= '0;
        end else if (en_load ) begin
                 op_A <= op_A_i ;
                 op_B <= op_B_i ;
          end  else if (en_ciclo)
         op_B <=  {1'b0 ,  op_B [15 : 1]} ;
    
end 

 //register d'uscita per il calcolo dei prodotti partiale 
 
always_ff@(posedge clk, negedge rst_n) begin

   
        if (~rst_n)
                  mul_res_q <= '0; 
        else if (clr_reg)                                              
                 mul_res_q <= '0; 
        else if (en_ciclo)                                                   
                  mul_res_q <= mul_res_d ;
          
end

//register d'uscita  per mantenere la valore dell'uscita 
 
always_ff@(posedge clk, negedge rst_n) begin

   
        if (~rst_n)
                  result_q <= '0; 
         
        else                                                 
                  result_q <= result_d ;
        
    
end



// contattore 

always_ff @(posedge clk, negedge rst_n) begin    

    if(~rst_n)
	 
      count_q <= '0;     

    else if (clr_i)        
    count_q <= '0;                    
     
    else if (en_count)               
		
        count_q <= count_d ;

    end

      assign count_d = count_q + 'd1 ;
      assign count_o = count_q ;                                                  
      assign fine_Cont = (count_o == 15 ) ? 1'b1 : 1'b0 ;
   
     

///fsm
      always @(posedge clk or negedge rst_n) begin 

        if(~rst_n)
           cs <= idle ;
        else 
           cs <= ns ;

      end 

 // bloc of transition 
        always_comb begin
       
         en_load  = 1'b0 ;
         en_ciclo = 1'b0 ;
         en_count = 1'b0 ;

         mul_res_valid  = 1'b0 ; 

         clr_reg = 0 ;
         clr_i = 0 ;                                  

         

          case (cs)

                idle : begin

                  clr_reg = 1 ;

                   if (start_i) begin 
                       en_load  = 1'b1; 
                        en_ciclo = 1'b1 ;                    
                       
                       ns = elaborazione ;
                      
                   end 
                    else 
                       ns = idle ;
                    end 
            
                elaborazione : begin 
                      
                       en_ciclo = 1'b1 ;
                       en_count = 1'b1 ;
                       
                    if (fine_Cont) begin
                        clr_i = 1 ;  
                       ns = stop  ;
                       
                    end 
                      else 

                       ns = elaborazione ;
                    end 

                  stop  :  begin 

                      mul_res_valid  = 1'b1 ;                  
                      clr_i = 1'b1;                                  


                      ns = idle  ;
                   
                  end         
                 default : 
                   ns = idle ;
          endcase
      
        end 

// calcolo della moltiplicazione 

always_comb
       begin 
        sum = 0 ;
        result_d = result_q ;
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
                result_d = {sum , mul_res_q[15 : 1]};

            end  

       stop : begin 
       end 
        endcase
    end 
    
    assign done = mul_res_valid ;
    assign result  =   ( mul_res_valid  == 1'b1 ) ? result_q  : '0 ;
    

endmodule 
