`timescale 1ns/1ps

module tb_pwm();

// Internal signals
logic PCLK;               
logic PRESETn;            
logic [31:0] PADDR;       
logic PSEL;               
logic PENABLE;            
logic PWRITE;             
logic [31:0] PWDATA;      
logic PREADY;             
logic [31:0] PRDATA;      
logic PSLAVEERR;          
logic [7:0] PWM;          

// Instantiate the Device Under Test (DUT) - APB_PWM module
APB_PWM DUT (
    .PCLK(PCLK),
    .PRESETn(PRESETn),
    .PADDR(PADDR),
    .PSEL(PSEL),
    .PENABLE(PENABLE),
    .PWRITE(PWRITE),
    .PWDATA(PWDATA),
    .PREADY(PREADY),
    .PRDATA(PRDATA),
    .PSLAVEERR(PSLAVEERR),
    .PWM(PWM)
);

// Clock generation
always 

#5 PCLK = ~PCLK;

// Testbench process
 initial
     begin
        
        // Initialize all signals to their default values
        PCLK    = 0;
        PRESETn = 0;
        PADDR   = 0;
        PSEL    = 0;
        PENABLE = 0;
        PWRITE  = 0; 
        PWDATA  = 0;
    
        #2;
    
        PRESETn = 1;

       repeat(2) @(negedge PCLK);
	
        // writing  the 'pwm_period' register (Address 0)
        PADDR   = 0;
        PSEL    = 1;
        PENABLE = 0;
        PWRITE  = 1; 
        PWDATA  = 10;    

        @(negedge PCLK);

       //reading the value of the period
        PADDR   = 0;
        PSEL    = 1;
        PENABLE = 1;
        PWRITE  = 1; 
        PWDATA  = 10;    
        @(negedge PCLK);

        //writing  the 'pwm_pulse' register (Address 4)
        PADDR   = 4;
        PSEL    = 1;
        PENABLE = 0;
        PWRITE  = 1; 
        PWDATA  = 5;     
        @(negedge PCLK);

       //reading the value of the pwm_pulse
        PADDR   = 4;
        PSEL    = 1;
        PENABLE = 1;
        PWRITE  = 1; 
        PWDATA  = 5;    
        @(negedge PCLK);
        
        // writing the 'pwm_size' register (Address 8)
        PADDR   = 8;
        PSEL    = 1;
        PENABLE = 0;
        PWRITE  = 1; 
        PWDATA  = 20;    
        @(negedge PCLK);

       //reading the value of the size
        PADDR   = 8;
        PSEL    = 1;
        PENABLE = 1;
        PWRITE  = 1; 
        PWDATA  = 20;    
        @(negedge PCLK);

        // writing the 'pwm_enable' register (Address 12)
        PADDR   = 12;
        PSEL    = 1;
        PENABLE = 0;
        PWRITE  = 1; 
        PWDATA  = 1;     

        //reading the value of PWN_enable
        @(negedge PCLK);

        PADDR   = 12;
        PSEL    = 1;
        PENABLE = 1;
        PWRITE  = 1; 
        PWDATA  = 1;   
        @(negedge PCLK);

        // Disable APB slave interface and reset other signals
        PADDR   = 0;
        PSEL    = 0;
        PENABLE = 0;
        PWRITE  = 0; 
        PWDATA  = 0;
        
        repeat(4) @(negedge PCLK);
    
        // simulate time for PWM signal generation
        #200;

        // Stop the simulation
        $stop;
     end

endmodule
