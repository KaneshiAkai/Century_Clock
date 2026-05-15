module bin_dec_convert(bin0_i, bin1_i, sel_i, dec_dozen_o, dec_unit_o);
    input [6:0] bin0_i, bin1_i;
    input sel_i;
    output reg [3:0] dec_dozen_o;
    output [3:0] dec_unit_o;

    wire [6:0] selected_bin;
    reg [6:0] subtract_in;

    assign selected_bin = (sel_i) ? bin1_i : bin0_i;

    always @(*) begin 
        if (selected_bin >= 90) 
            subtract_in <= 7'd90;
        else if (selected_bin >= 80)
            subtract_in <= 7'd80;
        else if (selected_bin >= 70)
            subtract_in <= 7'd70;
        else if (selected_bin >= 60)
            subtract_in <= 7'd60;
        else if (selected_bin >= 50)
            subtract_in <= 7'd50;
        else if (selected_bin >= 40)
            subtract_in <= 7'd40;
        else if (selected_bin >= 30)
            subtract_in <= 7'd30;
        else if (selected_bin >= 20)
            subtract_in <= 7'd20;
        else if (selected_bin >= 10)
            subtract_in <= 7'd10;
        else
            subtract_in <= 7'd0;
    end

    assign dec_unit_o = selected_bin - subtract_in;

    always @(*) begin
        if (selected_bin >= 90) 
            dec_dozen_o <= 4'd9;
        else if (selected_bin >= 80)
            dec_dozen_o <= 4'd8;
        else if (selected_bin >= 70)
            dec_dozen_o <= 4'd7;
        else if (selected_bin >= 60)
            dec_dozen_o <= 4'd6;
        else if (selected_bin >= 50)
            dec_dozen_o <= 4'd5;
        else if (selected_bin >= 40)
            dec_dozen_o <= 4'd4;
        else if (selected_bin >= 30)
            dec_dozen_o <= 4'd3;
        else if (selected_bin >= 20)
            dec_dozen_o <= 4'd2;
        else if (selected_bin >= 10)
            dec_dozen_o <= 4'd1;
        else
            dec_dozen_o <= 7'd0;
    end

endmodule