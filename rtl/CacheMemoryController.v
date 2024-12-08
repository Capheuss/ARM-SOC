// Cache/Memory Controller Module

module CacheMemoryController (
    input clk,
    input reset_b,
    // Wishbone signals
    input [31:0] addr,      // Memory will be 0x000 to 0x7FFF
    input [31:0] data,
    input read,
    input write,
    output reg [31:0] data_out,
    output reg transaction_done,
    // Cache/Memory signals
    output reg [31:0] l1_l2_mem_addr,
    inout [31:0] l1_l2_mem_data,
    output reg invalidate_caches,
    // L1 signals
    input l1_hit,
    output reg l1_rw,
    output reg l1_enable,
    // L2 signals
    input l2_hit,
    output reg l2_rw,
    output reg l2_enable,
    // Memory signals
    output reg mem_rw,
    output reg mem_enable
);

    // L1 and L2 cache parameters (determine how many writes per miss)
    // NOTE: L2_CACHELINE_SIZE should always be larger than L1_CACHELINE_SIZE
    parameter L1_CACHELINE_BYTE_SIZE = 8'd8; // 8B cache line (2 writes per miss)
    parameter L2_CACHELINE_BYTE_SIZE = 8'd16; // 16B cache line (4 writes per miss)
    `define L1_OFFSET_MASK (L1_CACHELINE_BYTE_SIZE - 1'b1)
    `define L2_OFFSET_MASK (L2_CACHELINE_BYTE_SIZE - 1'b1)
    `define L1_CACHELINE_WORDS_SIZE (L1_CACHELINE_BYTE_SIZE >> 2)
    `define L2_CACHELINE_WORDS_SIZE (L2_CACHELINE_BYTE_SIZE >> 2)
    reg [7:0] remaining_l1_writes;
    reg [7:0] remaining_l2_writes;
    reg [31:0] start_write_addr;

    // Performance counter regs
    reg [31:0] MEM_ACCESS_COUNTER;
    reg [31:0] L1_HIT_COUNTER;
    reg [31:0] L1_MISS_COUNTER;
    reg [31:0] L2_HIT_COUNTER;
    reg [31:0] L2_MISS_COUNTER;
    reg [31:0] CYCLE_COUNTER;
    reg [31:0] CONTROLLER_CONFIG;
    wire enable_perf_counters = CONTROLLER_CONFIG[0];
    // Performance counters, read-only
    parameter MEM_ACCESS_COUNTER_ADDR = 32'h800;
    parameter L1_HIT_COUNTER_ADDR = 32'h804;
    parameter L1_MISS_COUNTER_ADDR = 32'h808;
    parameter L2_HIT_COUNTER_ADDR = 32'h80C;
    parameter L2_MISS_COUNTER_ADDR = 32'h810;
    parameter CYCLE_COUNTER_ADDR = 32'h814;
    `define L1_ACCESS_CYCLES 1
    `define L2_ACCESS_CYCLES 10
    `define MEM_ACCESS_CYCLES 100
    // Config Read/write
    // Bit 0 - enable performance counters
    // Bit 1 - invalidate all caches and reset counters, will automatically clear when set
    `define CONTROLLER_CONFIG_EN_PERF_COUNTERS_MASK (32'b1)
    `define CONTROLLER_CONFIG_INVALIDATE_RESET_MASK (32'b1 << 1)
    `define CONTROLLER_CONFIG_WRITE_MASK (`CONTROLLER_CONFIG_EN_PERF_COUNTERS_MASK)
    parameter CONTROLLER_CONFIG_ADDR = 32'h814;
    
    // State machine regs
    reg [3:0] STATE;
    reg RW;
    reg [31:0] addr_buffer;
    reg [31:0] data_buffer;
    reg [31:0] l1_l2_mem_data_buffer;
    localparam WAIT_FOR_WISHBONE_REQUEST = 4'd0;
    localparam SET_ACCESS_ADDR = 4'd1;
    localparam HANDLE_MISSES_INIT = 4'd2;
    localparam HANDLE_MISSES_LOOP_READ = 4'd3;
    localparam HANDLE_MISSES_LOOP_READ_STALL = 4'd4;
    localparam HANDLE_MISSES_LOOP_WRITE = 4'd5;
    localparam READ_WRITE_DATA_CACHE = 4'd6;
    localparam RESET_AND_WAIT_FOR_DATA = 4'd7;
    localparam SEND_DATA_TO_WISHBONE = 4'd8;

    always @ ( posedge clk ) begin
        if ( !reset_b ) begin
            // Negative logic reset signal
            STATE <= 2'b00;
            MEM_ACCESS_COUNTER <= 32'd0;
            L1_HIT_COUNTER <= 32'd0;
            L1_MISS_COUNTER <= 32'd0;
            L2_HIT_COUNTER <= 32'd0;
            L2_MISS_COUNTER <= 32'd0;
            CYCLE_COUNTER <= 32'd0;
            CONTROLLER_CONFIG <= 32'b0;
            data_out <= 32'd0;
            transaction_done <= 1'b0;
            l1_l2_mem_addr <= 32'd0;
            l1_rw <= 1'b0;
            l1_enable <= 1'b0;
            l2_rw <= 1'b0;
            l2_enable <= 1'b0;
            mem_rw <= 1'b0;
            mem_enable <= 1'b0;
            remaining_l1_writes <= 8'd0;
            remaining_l2_writes <= 8'd0;
            start_write_addr <= 32'b0;
            invalidate_caches <= 1'b0;
        end else begin
            // Cache/Memory Controller State Machine
            case ( STATE )
                // WAIT_FOR_WISHBONE_REQUEST
                //      Wait for a read/write signal from WISHBONE
                WAIT_FOR_WISHBONE_REQUEST: begin
                    transaction_done <= 1'b0;
                    invalidate_caches <= 1'b0;

                    if ( read | write ) begin
                        STATE <= SET_ACCESS_ADDR;

                        addr_buffer <= addr;
                        data_buffer <= data;
                        
                        if ( read ) RW <= 1'b0;
                        else RW <= 1'b1;
                    end
                end
                
                // SET_ACCESS_ADDR
                //      Set the address being accessed so cache hits can be checked
                //      Skip immediately if performance counters are being accessed
                SET_ACCESS_ADDR: begin
                    if ( addr_buffer <= 32'h7FF ) begin
                        // If accessing memory, continue to memory access states
                        STATE <= HANDLE_MISSES_INIT;
                        
                        l1_l2_mem_addr <= addr_buffer;
                    end else begin
                        // If accessing registers, immediately send data back to WISHBONE
                        STATE <= WAIT_FOR_WISHBONE_REQUEST;
                        transaction_done <= 1'b1;

                        if ( addr_buffer == MEM_ACCESS_COUNTER_ADDR ) data_out <= MEM_ACCESS_COUNTER;
                        else if ( addr_buffer == L1_HIT_COUNTER_ADDR ) data_out <= L1_HIT_COUNTER;
                        else if ( addr_buffer == L1_MISS_COUNTER_ADDR ) data_out <= L1_MISS_COUNTER;
                        else if ( addr_buffer == L2_HIT_COUNTER_ADDR ) data_out <= L2_HIT_COUNTER;
                        else if ( addr_buffer == L2_MISS_COUNTER_ADDR ) data_out <= L2_MISS_COUNTER;
                        else if ( addr_buffer == CYCLE_COUNTER_ADDR ) data_out <= CYCLE_COUNTER;
                        else if ( addr_buffer == CONTROLLER_CONFIG_ADDR ) begin
                            if ( RW == 1'b1 ) begin
                                // can only write to bit 0
                                CONTROLLER_CONFIG <= data_buffer & `CONTROLLER_CONFIG_WRITE_MASK;

                                // bit 1 invalidates caches
                                if ( data_buffer & ` CONTROLLER_CONFIG_INVALIDATE_RESET_MASK ) begin
                                    // invalidate caches and reset counters
                                    invalidate_caches <= 1'b1;
                                    MEM_ACCESS_COUNTER <= 32'b0;
                                    L1_HIT_COUNTER <= 32'b0;
                                    L1_MISS_COUNTER <= 32'b0;
                                    L2_HIT_COUNTER <= 32'b0;
                                    L2_MISS_COUNTER <= 32'b0;
                                    CYCLE_COUNTER <= 32'b0;
                                end
                            end else if ( RW == 1'b0 ) begin
                                data_out <= CONTROLLER_CONFIG;
                            end
                        end

                    end
                end

                HANDLE_MISSES_INIT: begin
                    if ( enable_perf_counters ) MEM_ACCESS_COUNTER <= MEM_ACCESS_COUNTER + 1'b1;
                    if ( l1_hit ) begin
                        if ( enable_perf_counters ) L1_HIT_COUNTER <= L1_HIT_COUNTER + 1'b1;
                        if ( enable_perf_counters ) CYCLE_COUNTER <= CYCLE_COUNTER + `L1_ACCESS_CYCLES;
                        // do nothing, inclusive cache
                        STATE <= READ_WRITE_DATA_CACHE;
                    end else if ( l2_hit ) begin
                        if ( enable_perf_counters ) L1_MISS_COUNTER <= L1_MISS_COUNTER + 1'b1;
                        if ( enable_perf_counters ) L2_HIT_COUNTER <= L2_HIT_COUNTER + 1'b1;
                        if ( enable_perf_counters ) CYCLE_COUNTER <= CYCLE_COUNTER + `L2_ACCESS_CYCLES;
                        // get data from L2 and fill L1 cache line
                        STATE <= HANDLE_MISSES_LOOP_READ;
                        remaining_l1_writes <= `L1_CACHELINE_WORDS_SIZE;
                        remaining_l2_writes <= 8'd0;
                        start_write_addr <= addr_buffer & (~`L1_OFFSET_MASK);
                    end else begin
                        if ( enable_perf_counters ) L1_MISS_COUNTER <= L1_MISS_COUNTER + 1'b1;
                        if ( enable_perf_counters ) L2_MISS_COUNTER <= L2_MISS_COUNTER + 1'b1;
                        if ( enable_perf_counters ) CYCLE_COUNTER <= CYCLE_COUNTER + `MEM_ACCESS_CYCLES;
                        // get data from MEM and fill L1 and L2 cache line
                        STATE <= HANDLE_MISSES_LOOP_READ;
                        remaining_l1_writes <= `L1_CACHELINE_WORDS_SIZE;
                        remaining_l2_writes <= `L2_CACHELINE_WORDS_SIZE;
                        start_write_addr <= addr_buffer & (~`L2_OFFSET_MASK);
                    end
                end

                HANDLE_MISSES_LOOP_READ: begin
                    l1_rw <= 1'b0;
                    l1_enable <= 1'b0;
                    l2_rw <= 1'b0;
                    l2_enable <= 1'b0;

                    if ( remaining_l1_writes == 8'd0 && remaining_l2_writes == 8'd0 ) begin
                        STATE <= READ_WRITE_DATA_CACHE;
                    end else begin
                        STATE <= HANDLE_MISSES_LOOP_READ_STALL;
                        l1_l2_mem_addr <= start_write_addr;

                        if ( remaining_l2_writes == 8'd0 ) begin
                            // read from L2
                            l2_enable <= 1'b1;
                            l2_rw <= 1'b0;
                        end else begin
                            // read from MEM
                            mem_enable <= 1'b1;
                            mem_rw <= 1'b0;
                        end
                    end
                end

                HANDLE_MISSES_LOOP_READ_STALL: begin
                    STATE <= HANDLE_MISSES_LOOP_WRITE;

                    // Disable all memory modules to prevent double read/write
                    l1_enable <= 1'b0;
                    l2_enable <= 1'b0;
                    mem_enable <= 1'b0;
                end

                HANDLE_MISSES_LOOP_WRITE: begin
                    STATE <= HANDLE_MISSES_LOOP_READ;
                    start_write_addr <= start_write_addr + 4;

                    

                    // write to L1 if the appropriate address is being used
                    // the data being written will currently be on the l1_l2_mem_data bus
                    if ( remaining_l1_writes ) begin
                        // if our current write addr is within the correct L1 cache line, write
                        if ( (start_write_addr & (~`L1_OFFSET_MASK)) == (addr_buffer & (~`L1_OFFSET_MASK)) ) begin
                            remaining_l1_writes <= remaining_l1_writes - 1'b1;

                            l1_l2_mem_addr <= start_write_addr;
                            l1_l2_mem_data_buffer <= l1_l2_mem_data;
                            l1_rw <= 1'b1;
                            l1_enable <= 1'b1;
                        end
                    end

                    if ( remaining_l2_writes ) begin
                        // guaranteed to be in L2 cache line if L2 cache line size is always > L1 cache line size
                        remaining_l2_writes <= remaining_l2_writes - 1'b1;

                        l1_l2_mem_addr <= start_write_addr;
                        l1_l2_mem_data_buffer <= l1_l2_mem_data;
                        l2_rw <= 1'b1;
                        l2_enable <= 1'b1;
                    end
                end

                // READ_WRITE_DATA_CACHE
                //      If read, read data from L1 (guaranteed to be a hit now)
                //      If write, write data to L1, L2 and MEM (writethrough)
                READ_WRITE_DATA_CACHE: begin
                    STATE <= RESET_AND_WAIT_FOR_DATA;
                    l1_l2_mem_addr <= addr_buffer;

                    if ( RW == 1'b0 ) begin
                        // Memory read
                        l1_rw <= 1'b0;
                        l1_enable <= 1'b1;
                    end else begin
                        // Memory write (writethrough)
                        l1_rw <= 1'b1;
                        l1_enable <= 1'b1;
                        l2_rw <= 1'b1;
                        l2_enable <= 1'b1;
                        mem_rw <= 1'b1;
                        mem_enable <= 1'b1;
                        l1_l2_mem_data_buffer <= data_buffer;
                    end
                end

                // RESET_AND_WAIT_FOR_DATA
                //      Only here if data is being read from cache/memory, disable modules
                //      This state exists as a stall since cache/memory access is clocked
                RESET_AND_WAIT_FOR_DATA: begin
                    STATE <= SEND_DATA_TO_WISHBONE;
                    
                    // Disable all memory modules
                    l1_enable <= 1'b0;
                    l2_enable <= 1'b0;
                    mem_enable <= 1'b0;

                    // TODO:
                    // NOTE: also resetting RW signals (unnecessarily) for easier debugging
                    l1_rw <= 1'b0;
                    l2_rw <= 1'b0;
                    mem_rw <= 1'b0;
                end

                // SEND_DATA_TO_WISHBONE
                //      Grab the data off the cache/memory bus and send to WISHBONE
                SEND_DATA_TO_WISHBONE: begin
                    STATE <= WAIT_FOR_WISHBONE_REQUEST;
                    // transaction done
                    //      write - L1, L2 and MEM writes are done
                    //      read - data is ready for WISHBONE slave
                    transaction_done <= 1'b1;

                    if ( RW == 1'b0 && addr_buffer <= 32'h7FF ) begin
                        // Memory read, send data to WISHBONE
                        data_out <= l1_l2_mem_data;
                    end
                end
            endcase
        end
    end

    // If the controller is writing, set the bus to the internal buffer
    assign l1_l2_mem_data = ( (l1_enable && l1_rw) || (l2_enable && l2_rw) || (mem_enable && mem_rw) ) ? l1_l2_mem_data_buffer : 32'hZZZZZZZZ;

endmodule
