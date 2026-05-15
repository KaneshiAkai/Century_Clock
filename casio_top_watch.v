module casio_top_watch(
    input clk,
    input rst_n,
    input set,
    input incr, 
    output [6:0] HEX0,
    output [6:0] HEX1,
    output [6:0] HEX2,
    output [6:0] HEX3,
    output [6:0] HEX4,
    output [6:0] HEX5,
    output [6:0] HEX6,
    output [6:0] HEX7
);

    wire one_sec_pulse;
    wire half_sec_pulse;
    wire [4:0] day_max;
    wire hour_or_month_display;

    wire min_cnt_en_pre;
    wire hour_cnt_en_pre;
    wire day_cnt_en_pre;
    wire month_cnt_en_pre;
    wire low_part_year_cnt_en_pre;
    wire high_part_year_cnt_en_pre;
    wire sec_cnt_en;
    wire min_cnt_en;
    wire hour_cnt_en;
    wire day_cnt_en;
    wire month_cnt_en;
    wire low_part_year_cnt_en;
    wire high_part_year_cnt_en;

    wire [5:0] sec;
    wire [5:0] min;
    wire [4:0] hour;
    wire [4:0] day;
    wire [3:0] month;
    wire [6:0] low_part_year;
    wire [6:0] high_part_year;

    wire [3:0] HEX0_i;
    wire [3:0] HEX1_i;
    wire [3:0] HEX2_i;
    wire [3:0] HEX3_i;
    wire [3:0] HEX4_i;
    wire [3:0] HEX5_i;
    wire [3:0] HEX6_i;
    wire [3:0] HEX7_i;

    wire hex_01_display_en;
    wire hex_23_display_en;
    wire hex_45_display_en;
    wire hex_67_display_en;

    frequency_divider #(.P_CLK_FREQ_DESTINATION(1)) one_sec_pulse_inst (
        .clk(clk),
        .rst_n(rst_n),
        .clk_en_o(one_sec_pulse)
    );

    frequency_divider #(.P_CLK_FREQ_DESTINATION(2)) half_sec_pulse_inst (
        .clk(clk),  
        .rst_n(rst_n),
        .clk_en_o(half_sec_pulse)
    );

    max_day_per_month day_per_month_calc_inst(
        .month_i(month),
        .low_part_of_year_number(low_part_year),
        .day_max_o(day_max)
    );

    item_counter #(.P_ITEM_BITWIDTH(6), .P_ITEM_MIN(0)) sec_cnt_inst(
        .clk(clk),
        .rst_n(rst_n),
        .cnt_en_i(sec_cnt_en),
        .cnt_max_i(6'd59),
        .item_o(sec),
        .next_item_cnt_en_o(min_cnt_en_pre)   //có 2 min_cnt_en là pre với không pre
    );

    item_counter #(.P_ITEM_BITWIDTH(6), .P_ITEM_MIN(0)) min_cnt_inst(
        .clk(clk),
        .rst_n(rst_n),
        .cnt_en_i(min_cnt_en),
        .cnt_max_i(6'd59),
        .item_o(min),
        .next_item_cnt_en_o(hour_cnt_en_pre)
    );

    item_counter #(.P_ITEM_BITWIDTH(5), .P_ITEM_MIN(0)) hour_cnt_inst(
        .clk(clk),
        .rst_n(rst_n),
        .cnt_en_i(hour_cnt_en),
        .cnt_max_i(5'd23),
        .item_o(hour),
        .next_item_cnt_en_o(day_cnt_en_pre)
    );

    item_counter #(.P_ITEM_BITWIDTH(5), .P_ITEM_MIN(1)) day_cnt_inst(
        .clk(clk),
        .rst_n(rst_n),
        .cnt_en_i(day_cnt_en),
        .cnt_max_i(day_max),
        .item_o(day),
        .next_item_cnt_en_o(month_cnt_en_pre)
    );

    item_counter #(.P_ITEM_BITWIDTH(4), .P_ITEM_MIN(1)) month_cnt_inst(
        .clk(clk),
        .rst_n(rst_n),
        .cnt_en_i(month_cnt_en),
        .cnt_max_i(4'd12),
        .item_o(month),
        .next_item_cnt_en_o(low_part_year_cnt_en_pre)
    );

    item_counter #(.P_ITEM_BITWIDTH(7), .P_ITEM_MIN(0)) low_part_year_cnt_inst(
        .clk(clk),
        .rst_n(rst_n),
        .cnt_en_i(low_part_year_cnt_en),
        .cnt_max_i(7'd99),
        .item_o(low_part_year),
        .next_item_cnt_en_o(high_part_year_cnt_en_pre)
    );

    item_counter #(.P_ITEM_BITWIDTH(7), .P_ITEM_MIN(0)) high_part_year_cnt_inst(
        .clk(clk),
        .rst_n(rst_n),
        .cnt_en_i(high_part_year_cnt_en),
        .cnt_max_i(7'd99),
        .item_o(high_part_year)
    );

    bin_dec_convert hex0_1(
        .bin0_i(low_part_year),
        .bin1_i(7'd0),
        .sel_i(hour_or_month_display),
        .dec_dozen_o(HEX1_i),
        .dec_unit_o(HEX0_i)
    );
    bin_dec_convert hex2_3(
        .bin0_i(high_part_year),
        .bin1_i(sec),
        .sel_i(hour_or_month_display),
        .dec_dozen_o(HEX3_i),
        .dec_unit_o(HEX2_i)
    );
    bin_dec_convert hex4_5(
        .bin0_i(month),
        .bin1_i(min),
        .sel_i(hour_or_month_display),
        .dec_dozen_o(HEX5_i),
        .dec_unit_o(HEX4_i)
    );
    bin_dec_convert hex6_7(
        .bin0_i(day),
        .bin1_i(hour),
        .sel_i(hour_or_month_display),
        .dec_dozen_o(HEX7_i),
        .dec_unit_o(HEX6_i)
    );

    display_7_seg HEX0_inst(
        .in(HEX0_i),
        .en(hex_01_display_en),
        .out(HEX0)
    );

    display_7_seg HEX1_inst(
        .in(HEX1_i),
        .en(hex_01_display_en),
        .out(HEX1)
    );

    display_7_seg HEX2_inst(
        .in(HEX2_i),
        .en(hex_23_display_en),
        .out(HEX2)
    );

    display_7_seg HEX3_inst(
        .in(HEX3_i),
        .en(hex_23_display_en),
        .out(HEX3)
    );

    display_7_seg HEX4_inst(
        .in(HEX4_i),
        .en(hex_45_display_en),
        .out(HEX4)
    );

    display_7_seg HEX5_inst(
        .in(HEX5_i),
        .en(hex_45_display_en),
        .out(HEX5)
    );

    display_7_seg HEX6_inst(
        .in(HEX6_i),
        .en(hex_67_display_en),
        .out(HEX6)
    );

    display_7_seg HEX7_inst(
        .in(HEX7_i),
        .en(hex_67_display_en),
        .out(HEX7)
    );

    controller ctr_inst(
        .clk(clk),
        .rst_n(rst_n),
        .set(set),
        .incr(incr),
        .one_second_pulse_i(one_sec_pulse),
        .half_second_pulse_i(half_sec_pulse),
        .min_cnt_en_i(min_cnt_en_pre),
        .hour_cnt_en_i(hour_cnt_en_pre),
        .day_cnt_en_i(day_cnt_en_pre),
        .month_cnt_en_i(month_cnt_en_pre),
        .low_part_year_cnt_en_i(low_part_year_cnt_en_pre),
        .high_part_year_cnt_en_i(high_part_year_cnt_en_pre),
        .sec_cnt_en_o(sec_cnt_en),
        .min_cnt_en_o(min_cnt_en),
        .hour_cnt_en_o(hour_cnt_en),
        .day_cnt_en_o(day_cnt_en),
        .month_cnt_en_o(month_cnt_en),
        .low_part_year_cnt_en_o(low_part_year_cnt_en),
        .high_part_year_cnt_en_o(high_part_year_cnt_en),
        .hour_or_month_display(hour_or_month_display),
        .hex_01_display_en_o(hex_01_display_en),
        .hex_23_display_en_o(hex_23_display_en),
        .hex_45_display_en_o(hex_45_display_en),
        .hex_67_display_en_o(hex_67_display_en)
    );


endmodule
