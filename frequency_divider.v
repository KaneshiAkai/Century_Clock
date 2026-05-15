module frequency_divider(
    input clk, rst_n,
    output clk_en_o
);

    parameter P_CLK_FREQ_SOURCE = 50_000_000;
    parameter P_CLK_FREQ_DESTINATION = 1;
    parameter P_CLK_RATIO = P_CLK_FREQ_SOURCE / P_CLK_FREQ_DESTINATION;
    parameter P_COUNTER_MAX = P_CLK_RATIO - 1;
    parameter P_COUNTER_BITWIDTH = $clog2(P_COUNTER_MAX) + 1;

    reg [(P_COUNTER_BITWIDTH-1):0] cnt;

    always @(posedge clk or negedge rst_n) begin
        if (~rst_n)
            cnt <= {P_COUNTER_BITWIDTH{1'b0}}; 
        else if (cnt >= P_COUNTER_MAX)
            cnt <= {P_COUNTER_BITWIDTH{1'b0}}; 
        else
            cnt <= cnt + 1'b1;
    end

    assign clk_en_o = (cnt == P_COUNTER_MAX);
endmodule