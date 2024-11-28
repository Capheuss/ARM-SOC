// Cache/Memory Controller Module Test

module CacheMemoryController_test;
    reg clock;
    reg clear_b;
    reg [31:0] addr_in;
    reg [31:0] data_in;
    reg read_in;
    reg write_in;
    reg l1_hit_in;
    reg l2_hit_in;
    wire l1_rw_out;
    wire l1_enable_out;
    wire l2_rw_out;
    wire l2_enable_out;
    wire mem_rw_out;
    wire mem_enable_out;
    wire [31:0] data_out;
    wire data_out_ready;
    wire [31:0] l1_l2_mem_addr_out;
    wire [31:0] l1_l2_mem_data_inout;
    reg [31:0] l1_l2_mem_data_buffer;
    reg use_data_bus;
    // TODO: more regs

    initial begin
        clock = 1'b0;
        clear_b = 1'b0; // reset active low
        read_in = 1'b0;
        write_in = 1'b0;
        addr_in = 32'hDEADBEEF;
        data_in = 32'hDEADBEEF;
        l1_hit_in = 1'b0;
        l2_hit_in = 1'b0;
        l1_l2_mem_data_buffer = 32'hZZZZZZZZ;
        use_data_bus = 1'b0;
        @(posedge clock);
        @(posedge clock);
        clear_b = 1'b1;
        @(posedge clock);

        // Emulate a WISHBONE read from 0x120 (L1 hit)
        // Read signal should only be active for a single clock cycle
        // ADDR and DATA only need to be active for the same single clock cycle (they are buffered)
        addr_in = 32'h120;
        read_in = 1'b1;
        @(posedge clock);
        l1_hit_in = 1'b1; // emulate an L1 hit
        l2_hit_in = 1'b1; // shouldn't matter what L2 hit/miss status is
        read_in = 1'b0;
        use_data_bus = 1'b1;
        l1_l2_mem_data_buffer <= 32'hFFFFFFFF;
        @(posedge data_out_ready);  // wait for the controller to finish the memory access
        use_data_bus = 1'b0;

        // Stall for next test
        @(posedge clock);
        @(posedge clock);
        @(posedge clock);
        @(posedge clock);

        // Emulate a WISHBONE read from 0x124 (L1 miss, L2 hit)
        addr_in = 32'h124;
        read_in = 1'b1;
        @(posedge clock);
        l1_hit_in = 1'b0; // emulate an L1 miss
        l2_hit_in = 1'b1; // emulate an L2 hit
        read_in = 1'b0;
        use_data_bus = 1'b1;
        l1_l2_mem_data_buffer <= 32'hAAAAAAAA;
        @(posedge data_out_ready);  // wait for the controller to finish the memory access
        use_data_bus = 1'b0;

        // Stall for next test
        @(posedge clock);
        @(posedge clock);
        @(posedge clock);
        @(posedge clock);

        // Emulate a WISHBONE read from 0x128 (L1 miss, L2 miss)
        addr_in = 32'h128;
        read_in = 1'b1;
        @(posedge clock);
        l1_hit_in = 1'b0; // emulate an L1 miss
        l2_hit_in = 1'b0; // emulate an L2 miss
        read_in = 1'b0;
        use_data_bus = 1'b1;
        l1_l2_mem_data_buffer <= 32'hBBBBBBBB;
        @(posedge data_out_ready);  // wait for the controller to finish the memory access
        use_data_bus = 1'b0;

        // Stall for next test
        @(posedge clock);
        @(posedge clock);
        @(posedge clock);
        @(posedge clock);

        // Emulate a WISHBONE write to 0x200
        addr_in = 32'h200;
        data_in = 32'h1234ABCD;
        write_in = 1'b1;
        @(posedge clock);
        data_in = 32'hDEADBEEF;
        l1_hit_in = 1'b0; // emulate an L1 miss (doesn't matter for write)
        l2_hit_in = 1'b1; // emulate an L2 hit (doesn't matter for write)
        write_in = 1'b0;
        
        // Stall for next test
        @(posedge clock);
        @(posedge clock);
        @(posedge clock);
        @(posedge clock);

    end

    always begin
        #20 clock = ~clock;
    end

    assign l1_l2_mem_data_inout = (use_data_bus) ? l1_l2_mem_data_buffer : 32'hZZZZZZZZ;

    CacheMemoryController controller(
        .clk(clock),
        .reset_b(clear_b),
        // Wishbone signals
        .addr(addr_in),      // Memory will be 0x000 to 0x7FFF
        .data(data_in),
        .read(read_in),
        .write(write_in),
        .data_out(data_out),
        .data_out_ready(data_out_ready),
        // Cache/Memory signals
        .l1_l2_mem_addr(l1_l2_mem_addr_out),
        .l1_l2_mem_data(l1_l2_mem_data_inout),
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

endmodule
