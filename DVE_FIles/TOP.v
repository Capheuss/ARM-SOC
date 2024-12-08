module TOP (clear,clock,armadr,dataBus,memread,memwrite,phi1,phi2);

input clear;
input clock;

input [25:0] armadr;
inout [31:0] dataBus;
input memread;
input memwrite;

output phi1;
output phi2;

// shared signals
	wire clk, reset_b;

	// ARM / WISHBONE signals
	wire [31:0] cmc_dataBus, dataBus_slave, cmc_addressBus;
	wire cmc_read, cmc_write, arm_pause, cmc_data_ready;

	// Cache Controller signals
	wire [31:0] l1_l2_mem_addr_out;
	wire [31:0] l1_l2_mem_data_inout;
	wire invalidate_caches;
	wire l1_hit_in;
    wire l2_hit_in;
    wire l1_rw_out;
    wire l1_enable_out;
    wire l2_rw_out;
    wire l2_enable_out;
    wire mem_rw_out;
    wire mem_enable_out;

	wire phi_enable = ~arm_pause;

	cmu CMU (	
		.clk_i(clock), 
		.clear_i(clear), 
		.phi_enable(phi_enable), 
		.phi1(phi1), 
		.phi2(phi2), 
		.clear_o(reset_b), 
		.clk_o(clk)
	);

	wbbi WBBI (	
		.clk_i(clk),
		.rst_i(reset_b),

		//Master signals
		.memoryRead(memread),
		.memoryWrite(memwrite),
		.addressBus(armadr),
		.m_dataBus(dataBus),

		//Slave signals
		.cmc_data_i(dataBus_slave),
		.cmc_data_ready(cmc_data_ready),

		.cmc_adr_o(cmc_addressBus),
		.cmc_r_o(cmc_read),
		.cmc_w_o(cmc_write),
		.cmc_data_o(cmc_dataBus),

		.arm_pause(arm_pause)
	);
	
    CacheMemoryController controller(
        .clk(clk),
        .reset_b(reset_b),
        // Wishbone signals
        .addr(cmc_addressBus),      // Memory will be 0x000 to 0x7FFF
        .data(cmc_dataBus),
        .read(cmc_read),
        .write(cmc_write),
        .data_out(dataBus_slave),
        .transaction_done(cmc_data_ready),
        // Cache/Memory signals
        .l1_l2_mem_addr(l1_l2_mem_addr_out),
        .l1_l2_mem_data(l1_l2_mem_data_inout),
		.invalidate_caches(invalidate_caches),
        // L1 signals
        .l1_hit(l1_hit_in),
        .l1_rw(l1_rw_out),
        .l1_enable(l1_enable_out),
        // L2 signals
        .l2_hit(l2_hit_in),
        .l2_rw(l2_rw_out),
        .l2_enable(l2_enable_out),
        // Memory signals
        .mem_rw(mem_rw_out),
        .mem_enable(mem_enable_out)
    );

    // 8B Cache lines
    L1Cache l1cache(
        .clk(clk),
		.reset_b(~invalidate_caches & reset_b),
        .addr(l1_l2_mem_addr_out),
        .rw(l1_rw_out),
        .enable(l1_enable_out),
        .data_inout(l1_l2_mem_data_inout),
        .hit(l1_hit_in)
    );

    // 16B Cache lines
    L2Cache l2cache(
        .clk(clk),
		.reset_b(~invalidate_caches & reset_b),
        .addr(l1_l2_mem_addr_out),
        .rw(l2_rw_out),
        .enable(l2_enable_out),
        .data_inout(l1_l2_mem_data_inout),
        .hit(l2_hit_in)
    );

	mem mem(
        .dataBus(l1_l2_mem_data_inout),
        .addressBus(l1_l2_mem_addr_out),
        .clk(clk),
        .rw(mem_rw_out),
        .en(mem_enable_out)
    );

endmodule