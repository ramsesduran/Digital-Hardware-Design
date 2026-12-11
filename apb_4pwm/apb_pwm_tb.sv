
module testbench ();

logic 		 PCLK;
logic 		 PRESETn;
logic [31:0]	 PADDR;
logic    	 PSEL;
logic            PENABLE;
logic 		 PWRITE;
logic [31:0]     PWDATA;
logic        	 PREADY;
logic [31:0] 	 PRDATA;
logic        	 PSLAVEERR;

logic [3:0][7:0] PWM;

APB_4PWM DUT ( .PCLK(PCLK), .PRESETn(PRESETn), .PADDR(PADDR), .PSEL(PSEL), .PENABLE(PENABLE), .PWRITE(PWRITE), .PWDATA(PWDATA), .PREADY(PREADY), .PRDATA(PRDATA), .PSLAVEERR(PSLAVEERR), .PWM(PWM) );
   
   always
     begin
        #5 PCLK = !PCLK;
     end
   
   initial
     begin
        
	PCLK    = 0;
	PRESETn = 0;
	PADDR   = 0;
	PSEL    = 0;
	PENABLE = 0;
	PWRITE  = 0; 
	PWDATA  = 0;

        #2

	PRESETn = 1;

        @(negedge PCLK);
        @(negedge PCLK);
	
	PADDR   = 32'h00001000;
	PSEL    = 1;
	PENABLE = 0;
	PWRITE  = 1; 
	PWDATA  = 10;
        
        @(negedge PCLK);

	PADDR   = 32'h00001000;
	PSEL    = 1;
	PENABLE = 1;
	PWRITE  = 1; 
	PWDATA  = 10;

        @(negedge PCLK);

	PADDR   = 32'h00001004;
	PSEL    = 1;
	PENABLE = 0;
	PWRITE  = 1; 
	PWDATA  = 5;

        @(negedge PCLK);

	PADDR   = 32'h00001004;
	PSEL    = 1;
	PENABLE = 1;
	PWRITE  = 1; 
	PWDATA  = 5;
        
        @(negedge PCLK);
        
	PADDR   = 32'h00001008;
	PSEL    = 1;
	PENABLE = 0;
	PWRITE  = 1; 
	PWDATA  = 20;
        
        @(negedge PCLK);

	PADDR   = 32'h00001008;
	PSEL    = 1;
	PENABLE = 1;
	PWRITE  = 1; 
	PWDATA  = 20;
        
        @(negedge PCLK);

	PADDR   = 32'h0000100C;
	PSEL    = 1;
	PENABLE = 0;
	PWRITE  = 1; 
	PWDATA  = 1;
        
        @(negedge PCLK);

	PADDR   = 32'h0000100C;
	PSEL    = 1;
	PENABLE = 1;
	PWRITE  = 1; 
	PWDATA  = 1;
        
        @(negedge PCLK);

	PADDR   = 0;
	PSEL    = 0;
	PENABLE = 0;
	PWRITE  = 0; 
	PWDATA  = 0;
        
        @(negedge PCLK);
        @(negedge PCLK);
        @(negedge PCLK);
        @(negedge PCLK);

	@(negedge PCLK);

	PADDR   = 32'h0000101C;
	PSEL    = 1;
	PENABLE = 1;
	PWRITE  = 1; 
	PWDATA  = 1;

        #2000

        $stop;
     end
   
endmodule
