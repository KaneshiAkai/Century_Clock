module item_counter(clk, rst_n, cnt_en_i, cnt_max_i, item_o, next_item_cnt_en_o);
    parameter P_ITEM_BITWIDTH = 6;
    parameter P_ITEM_MIN = 0;

    input clk, rst_n, cnt_en_i;
    input [(P_ITEM_BITWIDTH-1):0] cnt_max_i;
    output reg [(P_ITEM_BITWIDTH-1):0] item_o;
    output next_item_cnt_en_o;

    always @(posedge clk or negedge rst_n) begin
        if (~rst_n) begin
            item_o <= P_ITEM_MIN;
        end
        else if (!cnt_en_i) begin
            item_o <= item_o;
        end
        else if (item_o >= cnt_max_i) begin
            item_o <= P_ITEM_MIN;
        end
        else if (item_o < cnt_max_i && cnt_en_i) begin
            item_o <= item_o + 1'b1;
        end
        else begin
            item_o <= P_ITEM_MIN;
        end
    end

    assign next_item_cnt_en_o = (item_o >= cnt_max_i && cnt_en_i) ? 1'b1 : 1'b0;

endmodule  