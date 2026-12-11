module testbench ();

logic         PCLK;
logic         PRESETn;
logic [31:0]  PADDR;
logic         PSEL;
logic         PENABLE;
logic         PWRITE;
logic [31:0]  PWDATA;
logic         PREADY;
logic [31:0]  PRDATA;
logic         PSLAVEERR;

logic [31:0]  PWM;
logic [31:0]  OUT;

APB_SERIAL_PWM DUT (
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
    .PWM(PWM),
    .OUT(OUT)
);

// Génération de l'horloge
always begin
    #5 PCLK = ~PCLK;
end

initial begin
    // Initialisation des signaux
    PCLK    = 0;
    PRESETn = 0;
    PADDR   = 0;
    PSEL    = 0;
    PENABLE = 0;
    PWRITE  = 0; 
    PWDATA  = 0;

    #2 PRESETn = 1;  

    
    @(negedge PCLK);
    @(negedge PCLK);


    // MUL configuration 
    PADDR   = 32'h0000_0000;  // opa_A
    PSEL    = 1;
    PWRITE  = 1; 
    PENABLE = 0;
    PWDATA  = 7;             
    @(negedge PCLK);
    
    PENABLE = 1; 

    @(negedge PCLK);

    PADDR   = 32'h0000_0004;  //  opa_B
    PSEL    = 1;
    PWRITE  = 1; 
    PENABLE = 0;
    PWDATA  = 6; 

    @(negedge PCLK);
    
    PENABLE = 1;  

    @(negedge PCLK);

    PADDR   = 32'h0000_000C;  // start_i
    PSEL    = 1;
    PWRITE  = 1; 
    PENABLE = 0;
    PWDATA  = 1; 

    @(negedge PCLK);

    PENABLE = 1 ; 

    @(negedge PCLK);  /// elaboration
    PADDR   = 0;
    PSEL    = 0;
    PWRITE  = 0; 
    PENABLE = 0;
    PWDATA  = 0; 

    repeat (17) @(negedge PCLK);     
    // Lecture 
    PADDR   = 32'h0000_0008;  
    PSEL    = 1;
    PWRITE  = 0; 
    PENABLE = 1;
    


 // Configuration du PWM//////////////////////

    @(negedge PCLK);
    
    PADDR   = 32'h0000_1000;  
    PSEL    = 1;
    PWRITE  = 1; 
    PENABLE = 0;
    PWDATA  = OUT;            
    @(negedge PCLK);

    PENABLE = 1;              
    @(negedge PCLK);

    PADDR   = 32'h0000_1004;  
    PSEL    = 1;
    PWRITE  = 1; 
    PENABLE = 0;
    PWDATA  = OUT >> 1;       
    @(negedge PCLK);

    PENABLE = 1;              
    @(negedge PCLK);

    PADDR   = 32'h0000_1008;  
    PSEL    = 1;
    PWRITE  = 1; 
    PENABLE = 0;
    PWDATA  = OUT >> 2;       
    @(negedge PCLK);

    PENABLE = 1;              
    @(negedge PCLK);

    PADDR   = 32'h0000_100C;  
    PSEL    = 1;
    PWRITE  = 1; 
    PENABLE = 0; 
    PWDATA  = 1;
    @(negedge PCLK);

    PENABLE = 1;              
    @(negedge PCLK);

    
    PADDR   = 0;
    PSEL    = 0;
    PENABLE = 0;
    PWRITE  = 0; 
    PWDATA  = 0;
    @(negedge PCLK);
    
    // Fin du test
    #2000;
    $stop;
end

endmodule