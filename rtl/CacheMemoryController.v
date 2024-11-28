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
    output reg data_out_ready,
    // Cache/Memory signals
    output reg [31:0] l1_l2_mem_addr,
    inout [31:0] l1_l2_mem_data,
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

    // Performance counter regs
    reg [31:0] MEM_ACCESS_COUNTER;
    reg [31:0] L1_HIT_COUNTER;
    reg [31:0] L1_MISS_COUNTER;
    reg [31:0] L2_HIT_COUNTER;
    reg [31:0] L2_MISS_COUNTER;
    parameter MEM_ACCESS_COUNTER_ADDR = 32'h800;
    parameter L1_HIT_COUNTER_ADDR = 32'h804;
    parameter L1_MISS_COUNTER_ADDR = 32'h808;
    parameter L2_HIT_COUNTER_ADDR = 32'h80C;
    parameter L2_MISS_COUNTER_ADDR = 32'h810;
    
    // State machine regs
    reg [2:0] STATE;
    reg RW;
    reg [31:0] addr_buffer;
    reg [31:0] data_buffer;
    reg [31:0] l1_l2_mem_data_buffer;
    parameter WAIT_FOR_WISHBONE_REQUEST = 3'b000;
    parameter SET_ACCESS_ADDR = 3'b001;
    parameter SEND_CACHE_MEM_ACCESS_REQUEST = 3'b010;
    parameter RESET_AND_WAIT_FOR_DATA = 3'b011;
    parameter SEND_DATA_TO_WISHBONE = 3'b100;

    always @ ( posedge clk ) begin
        if ( !reset_b ) begin
            // Negative logic reset signal
            STATE <= 2'b00;
            MEM_ACCESS_COUNTER <= 32'd0;
            L1_HIT_COUNTER <= 32'd0;
            L1_MISS_COUNTER <= 32'd0;
            L2_HIT_COUNTER <= 32'd0;
            L2_MISS_COUNTER <= 32'd0;
            data_out <= 32'd0;
            data_out_ready <= 1'b0;
            l1_l2_mem_addr <= 32'd0;
            l1_rw <= 1'b0;
            l1_enable <= 1'b0;
            l2_rw <= 1'b0;
            l2_enable <= 1'b0;
            mem_rw <= 1'b0;
            mem_enable <= 1'b0;
        end else begin
            // Cache/Memory Controller State Machine
            case ( STATE )
                // WAIT_FOR_WISHBONE_REQUEST
                //      Wait for a read/write signal from WISHBONE
                WAIT_FOR_WISHBONE_REQUEST: begin
                    data_out_ready <= 1'b0;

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
                        STATE <= SEND_CACHE_MEM_ACCESS_REQUEST;
                        
                        l1_l2_mem_addr <= addr_buffer;
                        MEM_ACCESS_COUNTER <= MEM_ACCESS_COUNTER + 1'b1;
                    end else begin
                        // If accessing registers, immediately send data back to WISHBONE
                        STATE <= WAIT_FOR_WISHBONE_REQUEST;
                        data_out_ready <= 1'b1;

                        if ( addr_buffer == MEM_ACCESS_COUNTER_ADDR ) data_out <= MEM_ACCESS_COUNTER;
                        else if ( addr_buffer == L1_HIT_COUNTER_ADDR ) data_out <= L1_HIT_COUNTER;
                        else if ( addr_buffer == L1_MISS_COUNTER_ADDR ) data_out <= L1_MISS_COUNTER;
                        else if ( addr_buffer == L2_HIT_COUNTER_ADDR ) data_out <= L2_HIT_COUNTER;
                        else if ( addr_buffer == L2_MISS_COUNTER_ADDR ) data_out <= L2_MISS_COUNTER;
                    end
                end

                // SEND_CACHE_MEM_ACCESS_REQUEST
                //      If L1 hit, increase L1 hit counter, else increase L1 miss counter
                //      If L1 miss: If L2 hit, increase L2 hit counter, else increase L2 miss counter
                //          NOTE: only update L2 counters upon an L1 miss
                //      If write, set all write signals (L1, L2, Mem) with data and enable all modules
                //      If read,
                //          If L1 hit, enable L1 and read L1
                //          If L1 miss and L2 hit, enable L2 and read L2
                //          If L1 miss and L2 miss, enable MEM and read MEM
                SEND_CACHE_MEM_ACCESS_REQUEST: begin
                    STATE <= RESET_AND_WAIT_FOR_DATA;

                    // Update performance counters
                    if ( l1_hit ) begin
                        L1_HIT_COUNTER <= L1_HIT_COUNTER + 1'b1;
                    end else if ( l2_hit ) begin
                        L1_MISS_COUNTER <= L1_MISS_COUNTER + 1'b1;
                        L2_HIT_COUNTER <= L2_HIT_COUNTER + 1'b1;
                    end else begin
                        L1_MISS_COUNTER <= L1_MISS_COUNTER + 1'b1;
                        L2_MISS_COUNTER <= L2_MISS_COUNTER + 1'b1;
                    end

                    // Only get to this state on a valid memory address
                    // Send write/read request
                    if ( RW == 1'b0 ) begin
                        // Memory read
                        if ( l1_hit ) begin
                            l1_rw <= 1'b0;
                            l1_enable <= 1'b1;
                        end else if ( l2_hit ) begin
                            l2_rw <= 1'b0;
                            l2_enable <= 1'b1;
                        end else begin
                            mem_rw <= 1'b0;
                            mem_enable <= 1'b1;
                        end
                    end else if ( RW == 1'b1 ) begin
                        // Memory write, writethrough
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
                end

                // SEND_DATA_TO_WISHBONE
                //      Grab the data off the cache/memory bus and send to WISHBONE
                SEND_DATA_TO_WISHBONE: begin
                    STATE <= WAIT_FOR_WISHBONE_REQUEST;

                    if ( RW == 1'b0 && addr_buffer <= 32'h7FF ) begin
                        // Memory read, send data to WISHBONE
                        data_out <= l1_l2_mem_data;
                        data_out_ready <= 1'b1;
                    end
                end
            endcase
        end
    end

    // If the controller is writing, set the bus to the internal buffer
    assign l1_l2_mem_data = ( RW == 1'b1 ) ? l1_l2_mem_data_buffer : 32'hZZZZZZZZ;

endmodule
