module MASTER (
    input rst_i,
    input clk_i,
    input memoryRead,
    input memoryWrite,
    input [25:0] addressBus,

    input [31:0] dat_i,
    input ack_i,
    input tagn_i,

    output [25:0] adr_o,
    output [31:0] dat_o,
    output we_o,
    output stb_o,
    output cyc_o,
    output tagn_o,

    inout [31:0] dataBus
);

localparam mem_end = 26'h0007ff,
        mem_start = 26'h0;

wire adr_valid = (addressBus >= mem_start) && (addressBus <= mem_end);

reg [25:0] prev_adr;
wire adr_done = (addressBus == prev_adr);

wire cmd_done = (adr_done || stb_o);

//set tagn_o to 0 (not user defined).
assign tagn_o = 1'b0;

//prev_adr control
always @(posedge clk_i ) begin
    if (!rst_i) begin
        prev_adr <= 26'h3FFFFFF;
    end else begin
        if (ack_i) begin
           prev_adr <= addressBus; 
        end
    end
end

//adr_o 
assign adr_o = (!ack_i) ? addressBus : 32'bz;

//we_o control
assign we_o = (memoryWrite) ? memoryWrite : memoryRead;

//dat_o control
assign dat_o = (memoryWrite) ? dataBus : 32'bz;

//stb_o control
reg stb_o_buf;
assign stb_o = stb_o_buf;

always @(posedge clk_i ) begin
    if (!rst_i) begin
        stb_o_buf <= 1'b0;
    end else begin
        if (!cmd_done && adr_valid) begin
            stb_o_buf <= 1'b1;
        end else if (ack_i) begin
            stb_o_buf <= 1'b0;
        end
    end
end

//cyc_o control
assign cyc_o = stb_o_buf;

//dataBus output control
reg [31:0] dataBus_buf;
assign dataBus = (memoryRead) ? dataBus_buf : 32'bz;

always @(posedge clk_i) begin
    if (!rst_i) begin
        dataBus_buf = 32'bz;
    end else begin
        if (memoryRead && ack_i) dataBus_buf <= dat_i;
    end
end
    
endmodule


module SLAVE (
    input rst_i,
    input clk_i,

    //Master signals
    input [31:0] dat_i,
    input [25:0] adr_i,
    input tag1_i,
    input we_i,
    input stb_i,
    input cyc_i,

    output reg [31:0] dat_o,
    output tag1_o,
    output ack_o,

    //Cache Controller signals
    input [31:0] cmc_data_i,

    output reg [31:0] cmc_adr_o,
    output [31:0] cmc_data_o,
    output cmc_r_o,
    output cmc_w_o
);

reg cmd_serv;
wire new_cmd = (stb_i && cyc_i);
wire cmd_done = (!stb_i && !cyc_i);

wire send_ack = (tag1_i && !we_i) || we_i;

assign cmc_data_o = (we_o) ? dat_i : 32'bz;
assign dat_o = (!we_i) ? cmc_data_i : 32'bz;

//set read/write signal
assign cmc_r_o = (!cmd_done) ? !we_i : 1'b0;
assign cmc_w_o = (new_cmd) ? we_i : 1'b0;

//set tag1_o to pause processor until data_out_ready signal
assign tag1_o = (!we_i && new_cmd) ? !tag1_i : 1'b0;

//set ack_o
assign ack_o = cmd_serv;
always @(negedge clk_i ) begin
    if (!rst_i) begin
        cmd_serv <= 1'b0;
    end else begin
        if (new_cmd && !cmd_serv && send_ack) begin
            cmd_serv <= 1'b1;
        end else if (cmd_done) begin
            cmd_serv <= 1'b0;
        end
    end
end

always @(negedge clk_i) begin
    if (!rst_i) begin
        dat_o <= 32'bz;
    end else begin
        if(new_cmd && !cmd_serv && !we_i && tag1_i) dat_o <= cmc_data_i;
    end
end

//set memory address to access
always @(negedge clk_i ) begin
    if (!rst_i) begin
       cmc_adr_o <= 32'bz; 
    end else begin
        if (new_cmd) begin
            cmc_adr_o <= {6'b0, adr_i};
        end
    end
end

endmodule


module wbbi (
    input clk_i,
    input rst_i,

    //Master signals
    input memoryRead,
    input memoryWrite,
    input [25:0] addressBus,
    inout [31:0] m_dataBus,

    //Slave signals
    input [31:0] cmc_data_i,
    input cmc_data_ready,

    output [25:0] cmc_adr_o,
    output cmc_r_o,
    output cmc_w_o,
    output [31:0] cmc_data_o

    output arm_pause
);

wire [31:0] dat_miso, dat_mosi;
wire [25:0] adr;
wire we, stb, ack, cyc;

MASTER wish_master (    
    .rst_i(rst_i),
    .clk_i(clk_i),
    .memoryRead(memoryRead),
    .memoryWrite(memoryWrite),
    .addressBus(addressBus),

    .dat_i(dat_miso),
    .ack_i(ack),
    .tagn_i(),

    .adr_o(adr),
    .dat_o(dat_mosi),
    .we_o(we),
    .stb_o(stb),
    .cyc_o(cyc),
    .tagn_o(),

    .dataBus(m_dataBus)
);

SLAVE wish_slave (
    .rst_i(rst_i),
    .clk_i(clk_i),

    //Master signals
    .dat_i(dat_mosi),
    .adr_i(adr),
    .tag1_i(),
    .we_i(we),
    .stb_i(stb),
    .cyc_i(cyc),

    .dat_o(dat_miso),
    .ack_o(ack),

    //Cache Controller signals
    .cmc_data_i(cmc_data_i),
    .tag1_i(cmc_data_ready),

    .tag1_o(arm_pause),
    .cmc_adr_o(cmc_adr_o),
    .cmc_data_o(cmc_data_o),
    .cmc_r_o(cmc_r_o),
    .cmc_w_o(cmc_w_o)
);
    
endmodule