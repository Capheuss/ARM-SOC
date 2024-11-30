// Cache/Memory Controller Module Test

module CacheMemoryController_test;
    reg clock;
    reg clear_b;
    reg [31:0] addr_in;
    reg [31:0] data_in;
    reg read_in;
    reg write_in;
    wire [31:0] data_out;
    wire transaction_done;

    wire l1_hit_in;
    wire l2_hit_in;
    wire l1_rw_out;
    wire l1_enable_out;
    wire l2_rw_out;
    wire l2_enable_out;
    wire mem_rw_out;
    wire mem_enable_out;
    wire [31:0] l1_l2_mem_addr_out;
    wire [31:0] l1_l2_mem_data_inout;

    initial begin
        clock = 1'b0;
        clear_b = 1'b0; // reset active low
        read_in = 1'b0;
        write_in = 1'b0;
        addr_in = 32'hDEADBEEF;
        data_in = 32'hDEADBEEF;
        @(posedge clock);
        @(posedge clock);
        clear_b = 1'b1;
        @(posedge clock);

        // Emulate a WISHBONE write to 0x08 (L1 miss, L2 miss)
        addr_in = 32'h008;
        data_in = 32'h1234ABCD;
        write_in = 1'b1;
        @(posedge clock);
        write_in = 1'b0;
        @(posedge transaction_done);

        // Stall for next test
        @(posedge clock);
        @(posedge clock);
        @(posedge clock);
        @(posedge clock);

        // Emulate a WISHBONE read from 0x08 (L1 hit)
        addr_in = 32'h008;
        read_in = 1'b1;
        @(posedge clock);
        read_in = 1'b0;
        @(posedge transaction_done);

        // Stall for next test
        @(posedge clock);
        @(posedge clock);
        @(posedge clock);
        @(posedge clock);

        // // Emulate a WISHBONE read from 0x120 (L1 hit)
        // // Read signal should only be active for a single clock cycle
        // // ADDR and DATA only need to be active for the same single clock cycle (they are buffered)
        // addr_in = 32'h120;
        // read_in = 1'b1;
        // @(posedge clock);
        // read_in = 1'b0;
        // @(posedge transaction_done);  // wait for the controller to finish the memory access

        // // Stall for next test
        // @(posedge clock);
        // @(posedge clock);
        // @(posedge clock);
        // @(posedge clock);

        // // Emulate a WISHBONE read from 0x124 (L1 miss, L2 hit)
        // addr_in = 32'h124;
        // read_in = 1'b1;
        // @(posedge clock);
        // read_in = 1'b0;
        // @(posedge transaction_done);  // wait for the controller to finish the memory access

        // // Stall for next test
        // @(posedge clock);
        // @(posedge clock);
        // @(posedge clock);
        // @(posedge clock);

        // // Emulate a WISHBONE read from 0x128 (L1 miss, L2 miss)
        // addr_in = 32'h128;
        // read_in = 1'b1;
        // @(posedge clock);
        // read_in = 1'b0;
        // @(posedge transaction_done);  // wait for the controller to finish the memory access

        // // Stall for next test
        // @(posedge clock);
        // @(posedge clock);
        // @(posedge clock);
        // @(posedge clock);

        // // Emulate a WISHBONE write to 0x200
        // addr_in = 32'h200;
        // data_in = 32'h1234ABCD;
        // write_in = 1'b1;
        // @(posedge clock);
        // data_in = 32'hDEADBEEF;
        // write_in = 1'b0;
        
        // // Stall for next test
        // @(posedge clock);
        // @(posedge clock);
        // @(posedge clock);
        // @(posedge clock);

    end

    always begin
        #20 clock = ~clock;
    end

    CacheMemoryController controller(
        .clk(clock),
        .reset_b(clear_b),
        // Wishbone signals
        .addr(addr_in),      // Memory will be 0x000 to 0x7FFF
        .data(data_in),
        .read(read_in),
        .write(write_in),
        .data_out(data_out),
        .transaction_done(transaction_done),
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

    // 8B Cache lines
    L1Cache l1cache(
        .clk(clock),
        .addr(l1_l2_mem_addr_out),
        .rw(l1_rw_out),
        .enable(l1_enable_out),
        .data_inout(l1_l2_mem_data_inout),
        .hit(l1_hit_in)
    );

    // 16B Cache lines
    L2Cache l2cache(
        .clk(clock),
        .addr(l1_l2_mem_addr_out),
        .rw(l2_rw_out),
        .enable(l2_enable_out),
        .data_inout(l1_l2_mem_data_inout),
        .hit(l2_hit_in)
    );

    mem mem(
        .dataBus(l1_l2_mem_data_inout),
        .addressBus(l1_l2_mem_addr_out),
        .clk(clock),
        .rw(mem_rw_out),
        .en(mem_enable_out)
    );

endmodule
