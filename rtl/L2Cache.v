module L2Cache(
    input wire clk,
    input wire reset_b,
    input wire [31:0] addr,      
    input wire rw,               // 0: read, 1: write
    input wire enable,        
    inout wire [31:0] data_inout,
    // input wire [31:0] data_in, 
    // output reg [31:0] data_out,  
    output wire hit             
);

    parameter NUM_SETS = 8;     // 8 sets
    parameter LINE_SIZE = 4;     // 4 words per line (16 bytes), 4 offset bits
    parameter NUM_WAYS = 2;      // 2 ways

    reg [23:0] tag_array [NUM_SETS-1:0][NUM_WAYS-1:0];  // Tag storage (24 bits per way)
    reg [31:0] data_array [NUM_SETS-1:0][NUM_WAYS-1:0][LINE_SIZE-1:0]; // Data storage (4 words per line)
    reg valid_array [NUM_SETS-1:0][NUM_WAYS-1:0]; // valid bit per cache line
    reg lru_bit [NUM_SETS-1:0]; // LRU bit per set, 2 ways = 1 bit
    reg [2:0] fill_counter;     // track line fill

    wire [2:0] index = addr[6:4];  // log2(NUM_SETS) = 8, 3 index bits
    wire [26:0] tag = addr[31:7];  // top bits of the address, 25 tag bits
    wire [1:0] word_offset = addr[3:2]; // Word offset within the line (0 to 3)

    reg [31:0] data_out;
    // clock enable and rw so that data is placed on the bus on the correct cycle
    reg enable_sync;
    reg rw_sync;

    integer i;
    integer j;
    initial begin
        // initialize valid array to 0 to ensure first access results in miss
        for (i = 0; i < NUM_SETS; i = i + 1) begin
            for (j = 0; j < NUM_WAYS; j = j + 1) begin
                valid_array[i][j] = 0;
            end
        end

        // initialize lru_bits to 0 arbitrarily
        for (i = 0; i < NUM_SETS; i = i + 1) begin
            lru_bit[i] = 0;
        end
    end

    wire way0_hit = (tag_array[index][0] == tag) && (valid_array[index][0] == 1'b1);
    wire way1_hit = (tag_array[index][1] == tag) && (valid_array[index][1] == 1'b1);
    assign hit = way0_hit || way1_hit;
    assign data_inout = (enable_sync && ~rw_sync) ? data_out : 32'hZZZZZZZZ;

    always @(posedge clk) begin
        if ( ~reset_b ) begin
            for (i = 0; i < NUM_SETS; i = i + 1) begin
                for (j = 0; j < NUM_WAYS; j = j + 1) begin
                    valid_array[i][j] <= 0;
                end
            end

            for (i = 0; i < NUM_SETS; i = i + 1) begin
                lru_bit[i] <= 0;
            end
        end else begin
            enable_sync <= enable;
            rw_sync <= rw;

            if (enable) begin
                if (rw) begin
                    // Write 
                    if (way0_hit) begin
                        data_array[index][0][word_offset] <= data_inout; // Write to Way 0
                        lru_bit[index] <= 1; // Update LRU
                    end else if (way1_hit) begin
                        data_array[index][1][word_offset] <= data_inout; // Write to Way 1
                        lru_bit[index] <= 0; // Update LRU
                    end else begin
                        // On miss: Start filling the cache line
                        if (lru_bit[index] == 1) begin
                            data_array[index][0][word_offset] <= data_inout; // Fill Way 0
                            tag_array[index][0] <= tag; // Update tag
                            valid_array[index][0] <= 1'b1; // once a cache line is written to, it is valid
                        end else begin
                            data_array[index][1][word_offset] <= data_inout; // Fill Way 1
                            tag_array[index][1] <= tag; // Update tag
                            valid_array[index][1] <= 1'b1; // once a cache line is written to, it is valid
                        end
                    end
                end else begin
                    // Read operation
                    if (way0_hit) begin
                        data_out <= data_array[index][0][word_offset]; // Read from Way 0
                        lru_bit[index] <= 1; // Update LRU
                    end else if (way1_hit) begin
                        data_out <= data_array[index][1][word_offset]; // Read from Way 1
                        lru_bit[index] <= 0; // Update LRU
                    end
                end
            end
        end
    end

endmodule
