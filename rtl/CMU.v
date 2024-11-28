module cmu (
    input clk_i,
    input clear_i,
    input [1:0] ssp_intr_i,

    output phi1,
    output phi2,
    output clear_o,
    output clk_o
);

assign clk_o = clk_i;
assign clear_o = clear_i;

reg [1:0] clk_cnt;
assign phi1 = (~clk_cnt[1] && ~clk_cnt[0]);
assign phi2 = (clk_cnt[1] && ~clk_cnt[0]);

always @(posedge clk_i ) begin
    if(!clear_i) clk_cnt <= 2'b00;
    else clk_cnt <= clk_cnt + (!ssp_intr_i[1]);
end

endmodule