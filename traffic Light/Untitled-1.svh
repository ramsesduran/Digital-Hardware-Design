module traffic_light (
    input logic clk,
    input logic rstn,
    output logic red,
    output logic yellow,
    output logic green
);

    typedef enum logic[2:0] {s0, s1, s2, s3} state_t;  
    state_t cs, ns;


    logic [8:0] count_d, count_q; 
    logic clr_i, en_count; 

    // Compteur
    always_ff @(posedge clk or negedge rstn) begin
        if (!rstn)
            count_q <= 9'd0;
        else if (clr_i)
            count_q <= 9'd0;
        else if (en_count)
            count_q <= count_d;
    end

    assign count_d = count_q + 9'd1;

    // FSM : état courant
    always_ff @(posedge clk or negedge rstn) begin
        if (!rstn)
            cs <= s0;
        else
            cs <= ns;
    end

    // FSM :
    always_comb begin
   
    red = 1'b0;
    green = 1'b0;
    yellow = 1'b0;
    en_count = 1'b0;
    clr_i = 1'b0;
      
  
        ns = cs;

        case (cs)
            s0: begin 
                red = 1'b1;
                en_count = 1'b1;
                if (count_d == 9'd99)
                    ns = s1; 
            end

            s1: begin 
                yellow = 1'b1;
                en_count = 1'b1;
                if (count_d == 9'd109)
                    ns = s2; 
            end

            s2: begin 
                green = 1'b1;
                en_count = 1'b1;
                if (count_d == 9'd309)
                    ns = s3; 
            end

            s3: begin 
                green = 1'b1;
                en_count = 1'b1;
                if (count_d == 9'd319) begin
                    ns = s0;
                  clr_i = 1'b1; 
                end 
            end

            default: ns = s0; 
        endcase
    end

endmodule