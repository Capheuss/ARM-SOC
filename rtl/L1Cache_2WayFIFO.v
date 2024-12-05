module L1Cache_2WayFIFO(
    input wire clk,
    input wire reset_b,
    input wire [31:0] addr,
    input wire rw,               // 0: read, 1: write
    input wire enable,        
    inout wire [31:0] data_inout,
    output wire hit
);

    parameter NUM_SETS = 4;      // 4 sets
    parameter LINE_SIZE = 2;     // 2 words per line (8 bytes)
    parameter NUM_WAYS = 2;      // 2 ways

    reg [24:0] tag_array [NUM_SETS-1:0][NUM_WAYS-1:0];    // Tag storage (25 bits per way)
    reg [31:0] data_array [NUM_SETS-1:0][NUM_WAYS-1:0][LINE_SIZE-1:0]; // Data storage (2 words per line)
    reg valid_array [NUM_SETS-1:0][NUM_WAYS-1:0];         // Valid bit for each way
    reg fifo_bit [NUM_SETS-1:0];                          // FIFO bit to track replacement

    wire [1:0] index = addr[4:3];   // log2(NUM_SETS) = 4, 2 index bits
    wire [24:0] tag = addr[31:5];   // top bits of the address, 25 tag bits
    wire word_offset = addr[2];     // offset within the line (0 or 1)

    reg [31:0] data_out;
    reg enable_sync;
    reg rw_sync;

    integer i, j;
    initial begin
        // Initialize valid array and FIFO bits
        for (i = 0; i < NUM_SETS; i = i + 1) begin
            for (j = 0; j < NUM_WAYS; j = j + 1) begin
                valid_array[i][j] = 0;
            end
            fifo_bit[i] = 0;
        end
    end

    // Check for a hit in any way
    wire way0_hit = (tag_array[index][0] == tag) && valid_array[index][0];
    wire way1_hit = (tag_array[index][1] == tag) && valid_array[index][1];
    assign hit = way0_hit || way1_hit;
    assign data_inout = (enable_sync && ~rw_sync) ? data_out : 32'hZZZZZZZZ;

    always @(posedge clk) begin
        if (~reset_b) begin
            // Reset valid bits and FIFO state
            for (i = 0; i < NUM_SETS; i = i + 1) begin
                for (j = 0; j < NUM_WAYS; j = j + 1) begin
                    valid_array[i][j] <= 0;
                end
                fifo_bit[i] <= 0;
            end
        end else begin
            enable_sync <= enable;
            rw_sync <= rw;

            if (enable) begin
                if (rw) begin
                    // Write operation
                    if (way0_hit) begin
                        data_array[index][0][word_offset] <= data_inout; // Write to Way 0
                    end else if (way1_hit) begin
                        data_array[index][1][word_offset] <= data_inout; // Write to Way 1
                    end else begin
                        // On miss, replace the FIFO-selected way
                        if (fifo_bit[index] == 0) begin
                            data_array[index][0][word_offset] <= data_inout;
                            tag_array[index][0] <= tag;
                            valid_array[index][0] <= 1'b1;
                        end else begin
                            data_array[index][1][word_offset] <= data_inout;
                            tag_array[index][1] <= tag;
                            valid_array[index][1] <= 1'b1;
                        end
                        fifo_bit[index] <= ~fifo_bit[index]; // Toggle FIFO bit
                    end
                end else begin
                    // Read operation
                    if (way0_hit) begin
                        data_out <= data_array[index][0][word_offset]; // Read from Way 0
                    end else if (way1_hit) begin
                        data_out <= data_array[index][1][word_offset]; // Read from Way 1
                    end
                end
            end
        end
    end

endmodule
