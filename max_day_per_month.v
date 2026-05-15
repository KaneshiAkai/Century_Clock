module max_day_per_month(month_i, low_part_of_year_number, day_max_o);
    input [3:0] month_i;
    input [6:0] low_part_of_year_number;
    output reg [4:0] day_max_o;

    always @(*) begin
        case (month_i)
            4'd1: day_max_o = 31;
            4'd2: day_max_o = (low_part_of_year_number[1:0] == 2'b00) ? 5'd29 : 5'd28;
            4'd3: day_max_o = 31;
            4'd4: day_max_o = 30;
            4'd5: day_max_o = 31;
            4'd6: day_max_o = 30;
            4'd7: day_max_o = 31;
            4'd8: day_max_o = 31;
            4'd9: day_max_o = 30;
            4'd10: day_max_o = 31;
            4'd11: day_max_o = 30;
            4'd12: day_max_o = 31;
            default: day_max_o = 5'd0;
        endcase
    end


endmodule