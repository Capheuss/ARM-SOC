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

// main memory from 0x000 - 0x7ff
// cache controller regs from 0x800 - 0x81B
// SSP transmit FIFO at 0x10000, receive FIFO at 0x10001
localparam mem_end = 26'h00081B,
        mem_start = 26'h0,
        ssp_tx_adr = 26'h0010000,
        ssp_rx_adr = 26'h0010001;

wire adr_valid = ((addressBus >= mem_start) && (addressBus <= mem_end)) ||
                 (addressBus == ssp_tx_adr) || (addressBus == ssp_rx_adr);

reg [25:0] prev_adr;
wire adr_done = (addressBus == prev_adr);

reg stb_o_buf;
wire cmd_done = (adr_done || stb_o_buf);

//adr_o 
assign adr_o = (stb_o_buf) ? addressBus : 32'bz;

//we_o control
assign we_o = (stb_o_buf) ? memoryWrite : 1'bz;

//dat_o control
assign dat_o = (stb_o && we_o) ? dataBus : 32'bz;

//stb_o control
assign stb_o = stb_o_buf;

//cyc_o control
assign cyc_o = stb_o_buf;

//dataBus output control
reg [31:0] dataBus_buf;
reg dataBus_en;
assign dataBus = (dataBus_en) ? dataBus_buf : 32'bz;

always @(posedge clk_i) begin
    if (!rst_i) begin
        dataBus_en <= 1'b0;
    end else begin
        if (memoryRead) begin
            dataBus_en <= 1'b1;
        end else if (memoryWrite) begin
            dataBus_en <= 1'b0;
        end
    end
end

//prev_adr control
always @(posedge clk_i) begin
    if (!rst_i) begin
        prev_adr <= 26'h3FFFFFF;
    end else begin
        if (ack_i) begin
           prev_adr <= addressBus; 
        end
    end
end

always @(posedge clk_i) begin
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

always @(posedge clk_i) begin
    if (!rst_i) begin
        dataBus_buf <= 32'bz;
    end else begin
        if (ack_i) dataBus_buf <= dat_i;
    end
end
    
endmodule


module SLAVE (
    input rst_i,
    input clk_i,

    //Master signals
    input [31:0] dat_i,
    input [25:0] adr_i,
    input tagn_i,
    input we_i,
    input stb_i,
    input cyc_i,

    output reg [31:0] dat_o,
    output tagn_o,
    output reg ack_o,

    //Cache Controller signals
    input [31:0] cmc_data_i,
    input transaction_done,

    output [31:0] cmc_adr_o,
    output [31:0] cmc_data_o,
    output reg cmc_r_o,
    output reg cmc_w_o,
    output reg wss,

    //SSP signals
    input [7:0] ssp_rdata_i,
    input ssp_tx_full,

    output reg ssp_sel_o,
    output reg ssp_w_o,
    output [7:0] ssp_wdata_o
);

localparam ssp_tx_adr = 26'h0010000,
        ssp_rx_adr = 26'h0010001;

wire access_ssp = (adr_i == ssp_tx_adr) || (adr_i == ssp_rx_adr);
// PSEL has been high across one PCLK edge, so the FIFO has pushed/popped
wire ssp_done = access_ssp && ssp_sel_o;
wire xfer_done = transaction_done || ssp_done;

// Only the low byte goes to the SSP
assign ssp_wdata_o = dat_i[7:0];

assign cmc_adr_o = (stb_i) ? {6'b0, adr_i} : 32'bz;
assign cmc_data_o = (stb_i && we_i) ? dat_i : 32'bz;

//set ack_o
always @(negedge clk_i) begin
    if (!rst_i) begin
        ack_o <= 1'b0;
    end else begin
        if (stb_i && xfer_done) begin
            ack_o <= 1'b1;
        end else if (!stb_i) begin
            ack_o <= 1'b0;
        end
    end
end

always @(negedge clk_i) begin
    if (!rst_i) begin
        dat_o <= 32'bz;
    end else begin
        if (transaction_done) begin
            dat_o <= cmc_data_i;
        end else if (ssp_done) begin
            dat_o <= {24'b0, ssp_rdata_i};
        end
    end
end

//set rw signals for cache controller
reg cmd_serv;
always @(negedge clk_i) begin
    if (!rst_i) begin
        cmc_r_o <= 1'b0;
        cmc_w_o <= 1'b0;
        cmd_serv <= 1'b0;
    end else begin
        if (stb_i && !cmd_serv && !access_ssp) begin
            cmc_r_o <= ~we_i;
            cmc_w_o <= we_i;
            cmd_serv <= 1'b1;
        end else if (cmd_serv) begin
            cmc_r_o <= 1'b0;
            cmc_w_o <= 1'b0;
        end 
        
        if (!stb_i) begin
            cmd_serv <= 1'b0;
        end
    end
end

//set pause signal for cmu
always @(negedge clk_i) begin
    if(!rst_i) begin
        wss <= 1'b0;
    end else begin
        if (stb_i && !xfer_done) begin
            wss <= 1'b1;
        end else if (xfer_done) begin
            wss <= 1'b0;
        end
    end
end

//set SSP select: one PCLK-cycle pulse per bus cycle, since the SSP FIFOs
//push/pop on every rising edge that PSEL is high. A write waits while the
//transmit FIFO is full instead of being dropped.
reg ssp_serv;
always @(negedge clk_i) begin
    if (!rst_i) begin
        ssp_sel_o <= 1'b0;
        ssp_w_o <= 1'b0;
        ssp_serv <= 1'b0;
    end else begin
        if (stb_i && access_ssp && !ssp_serv && !(we_i && ssp_tx_full)) begin
            ssp_sel_o <= 1'b1;
            ssp_w_o <= we_i;
            ssp_serv <= 1'b1;
        end else begin
            ssp_sel_o <= 1'b0;
            ssp_w_o <= 1'b0;
        end

        if (!stb_i) begin
            ssp_serv <= 1'b0;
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

    output [31:0] cmc_adr_o,
    output cmc_r_o,
    output cmc_w_o,
    output [31:0] cmc_data_o,

    output arm_pause,

    //SSP signals
    input [7:0] ssp_rdata_i,
    input ssp_tx_full,

    output ssp_sel_o,
    output ssp_w_o,
    output [7:0] ssp_wdata_o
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
    .tagn_i(),
    .we_i(we),
    .stb_i(stb),
    .cyc_i(cyc),

    .dat_o(dat_miso),
    .ack_o(ack),
    .tagn_o(),

    //Cache Controller signals
    .cmc_data_i(cmc_data_i),
    .transaction_done(cmc_data_ready),

    .cmc_adr_o(cmc_adr_o),
    .cmc_data_o(cmc_data_o),
    .cmc_r_o(cmc_r_o),
    .cmc_w_o(cmc_w_o),
    .wss(arm_pause),

    //SSP signals
    .ssp_rdata_i(ssp_rdata_i),
    .ssp_tx_full(ssp_tx_full),
    .ssp_sel_o(ssp_sel_o),
    .ssp_w_o(ssp_w_o),
    .ssp_wdata_o(ssp_wdata_o)
);
    
endmodule