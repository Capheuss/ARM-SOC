module MASTER (
    input rst_i,
    input clk_i,
    input mem_req,
    input mwr_arm,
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

localparam read_ssp_adr = 26'h0010001,
        write_ssp_adr = 26'h0010000,
        access_mem_adr = 26'h000ffff;

wire read_ssp = (addressBus == read_ssp_adr);
wire write_ssp = (addressBus == write_ssp_adr);
wire access_mem = (26'h0000000 <= addressBus) && (addressBus <= access_mem_adr);

reg [25:0] prev_adr;
wire adr_done = (addressBus == prev_adr);
wire master_start = (read_ssp || write_ssp || access_mem);
wire mem_start_cond = (access_mem) ? memoryRead : master_start;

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
reg [25:0] adr_o_buf;
assign adr_o = adr_o_buf;
always @(posedge clk_i ) begin
    if (!rst_i) begin
        adr_o_buf <= 26'bz;
    end else if (!cyc_o && master_start && !adr_done && mem_start_cond) begin
        adr_o_buf <= addressBus;
    end 
end

//we_o control
reg we_o_buf;
assign we_o = we_o_buf;
always @(posedge clk_i ) begin
    if (!rst_i) begin
        we_o_buf <= 1'b0;
    end else begin
        if (write_ssp && !cyc_o && !adr_done) begin
            we_o_buf <= 1'b1;
        end else if (!write_ssp) begin
            we_o_buf <= 1'b0;
        end
    end
end

//dat_o control
assign dat_o = (we_o) ? dataBus : 32'bz;

//stb_o control
reg stb_o_buf;
assign stb_o = stb_o_buf;
always @(posedge clk_i ) begin
    if (!rst_i) begin
        stb_o_buf <= 1'b0;
    end else begin
        if (master_start && !cyc_o && !adr_done && mem_start_cond) begin
            stb_o_buf <= 1'b1;
        end else if (ack_i) begin
            stb_o_buf <= 1'b0;
        end
    end
end

//cyc_o control
reg cyc_o_buf;
assign cyc_o = cyc_o_buf;
always @(posedge clk_i ) begin
    if (!rst_i) begin
        cyc_o_buf <= 1'b0;
    end else begin
        if (master_start && !cyc_o && !adr_done && mem_start_cond) begin
            cyc_o_buf <= 1'b1;
        end else if (ack_i) begin
            cyc_o_buf <= 1'b0;
        end
    end
end

//dataBus output control
reg [31:0] dataBus_buf;
assign dataBus = (memoryRead) ? dataBus_buf : 32'bz;
always @(negedge clk_i ) begin
    if (!rst_i) begin
        dataBus_buf <= 32'bz;
    end else begin
        if ((read_ssp || access_mem) && ack_i) begin
            dataBus_buf <= dat_i;
        end
    end
end

    
endmodule


module SLAVE (
    input rst_i,
    input clk_i,
    input [31:0] dat_i,
    input [25:0] adr_i,
    input tagn_i,
    input we_i,
    input stb_i,
    input cyc_i,

    output [25:0] mem_adr_o,
    output mem_r_o,
    output mem_w_o,
    output ssp_sel_o,
    output ssp_w_o,
    output [31:0] dat_o,
    output tagn_o,
    output ack_o,

    inout [31:0] dataBus
);

localparam read_ssp_adr = 26'h0010001,
        write_ssp_adr = 26'h0010000,
        access_mem_adr = 26'h000ffff;

wire read_ssp = (adr_i == read_ssp_adr);
wire write_ssp = (adr_i == write_ssp_adr);
wire access_mem = (26'h0000000 <= adr_i) && (adr_i <= access_mem_adr);
wire access_ssp = (read_ssp || write_ssp);

reg cmd_serv;
wire new_cmd = (stb_i && cyc_i);
wire cmd_done = (!stb_i && !cyc_i);

wire [31:0] read_data = (read_ssp) ? {24'b0, dataBus[7:0]} : dataBus;
assign dataBus = (write_ssp) ? {24'b0, dat_i[7:0]} : 32'bz;

//set mem_w_o to zero (ARM core will never write to memory block)
assign mem_w_o = 1'b0;

//set tagn_o to zero (not user defined)
assign tagn_o = 1'b0;

//set value of dat_o
assign dat_o = (!write_ssp) ? read_data : 32'bz;

//set ack_o
assign ack_o = cmd_serv;
always @(negedge clk_i ) begin
    if (!rst_i) begin
        cmd_serv <= 1'b0;
    end else begin
        if (new_cmd && !cmd_serv) begin
            cmd_serv <= 1'b1;
        end else if (cmd_done) begin
            cmd_serv <= 1'b0;
        end
    end
end

//set memory address to access
reg [25:0] mem_adr_o_buf;
assign mem_adr_o = mem_adr_o_buf;
always @(negedge clk_i ) begin
    if (!rst_i) begin
       mem_adr_o_buf <= 26'bz; 
    end else begin
        if (new_cmd && access_mem) begin
            mem_adr_o_buf <= adr_i;
        end
    end
end

//set mem_r_o
reg mem_r_o_buf;
assign mem_r_o = mem_r_o_buf;
always @(negedge clk_i ) begin
    if (!rst_i) begin
        mem_r_o_buf <= 1'b0;
    end else begin
        if (access_mem && new_cmd && !cmd_serv) begin
            mem_r_o_buf <= 1'b1;
        end else if (!access_mem || cmd_done) begin
            mem_r_o_buf <= 1'b0;
        end
    end
end

//set ssp_sel_o
reg ssp_sel_o_buf;
assign ssp_sel_o = ssp_sel_o_buf;
always @(negedge clk_i ) begin
    if (!rst_i) begin
        ssp_sel_o_buf <= 1'b0;
    end else begin
        if (new_cmd && access_ssp && !cmd_serv) begin
            ssp_sel_o_buf <= 1'b1;
        end else if (!access_ssp || cmd_done) begin
            ssp_sel_o_buf <= 1'b0;
        end
    end
end

//set ssp_w_o
reg ssp_w_o_buf;
assign ssp_w_o = ssp_w_o_buf;
always @(negedge clk_i ) begin
    if (!rst_i) begin
        ssp_w_o_buf <= 1'b0;
    end else begin
        if (new_cmd && access_ssp && !cmd_serv) begin
            ssp_w_o_buf <= we_i;
        end else if (!access_ssp || cmd_done) begin
            ssp_w_o_buf <= 1'b0;
        end
    end
end


endmodule


module wbbi (
    input clk_i,
    input rst_i,
    input mem_req,
    input mwr_arm,
    input memoryRead,
    input memoryWrite,
    input [25:0] addressBus,

    output [25:0] mem_adr_o,
    output mem_r_o,
    output mem_w_o,
    output ssp_sel_o,
    output ssp_w_o,

    inout [31:0] m_dataBus,
    inout [31:0] s_dataBus
);

wire [31:0] dat_miso, dat_mosi;
wire [25:0] adr;
wire we, stb, ack, cyc, tagn_mosi, tagn_miso;

MASTER wish_master (    
    rst_i,
    clk_i,
    mem_req,
    mwr_arm,
    memoryRead,
    memoryWrite,
    addressBus,

    dat_miso,
    ack,
    tagn_miso,

    adr,
    dat_mosi,
    we,
    stb,
    cyc,
    tagn_mosi,

    m_dataBus
);

SLAVE wish_slave (
    rst_i,
    clk_i,
    dat_mosi,
    adr,
    tagn_mosi,
    we,
    stb,
    cyc,

    mem_adr_o,
    mem_r_o,
    mem_w_o,
    ssp_sel_o,
    ssp_w_o,
    dat_miso,
    tagn_miso,
    ack,

    s_dataBus
);
    
endmodule