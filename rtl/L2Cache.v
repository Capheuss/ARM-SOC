module L2Cache(
    input wire clk,              
    input wire [31:0] addr,      
    input wire rw,               // 0: read, 1: write
    input wire enable,        
    input wire [31:0] data_in, 
    output reg [31:0] data_out,  
    output wire hit             
);

    parameter NUM_SETS = 16;     // 16 sets
    parameter LINE_SIZE = 4;     // 4 words per line (16 bytes)
    parameter NUM_WAYS = 2;      // 2 ways

    reg [23:0] tag_array [NUM_SETS-1:0][NUM_WAYS-1:0];  // Tag storage (24 bits per way)
    reg [31:0] data_array [NUM_SETS-1:0][NUM_WAYS-1:0][LINE_SIZE-1:0]; // Data storage (4 words per line)
    reg lru_bit [NUM_SETS-1:0]; // LRU bit per set
    reg [2:0] fill_counter;     // track line fill

    wire [3:0] index = addr[6:3];  // log2(NUM_SETS) = 4
    wire [31:7] tag = addr[31:7];  // top bits of the address
    wire [1:0] word_offset = addr[3:2]; // Word offset within the line (0 to 3)

    initial begin
        fill_counter = 0;
    end

    wire way0_hit = (tag_array[index][0] == tag) && (fill_counter == LINE_SIZE);
    wire way1_hit = (tag_array[index][1] == tag) && (fill_counter == LINE_SIZE);
    assign hit = way0_hit || way1_hit;

    always @(posedge clk) begin
        if (enable) begin
            if (rw) begin
                // Write 
                if (way0_hit) begin
                    data_array[index][0][word_offset] <= data_in; // Write to Way 0
                    lru_bit[index] <= 1; // Update LRU
                end else if (way1_hit) begin
                    data_array[index][1][word_offset] <= data_in; // Write to Way 1
                    lru_bit[index] <= 0; // Update LRU
                end else begin
                    // On miss: Start filling the cache line
                    if (fill_counter < LINE_SIZE) begin
                        if (lru_bit[index] == 1) begin
                            data_array[index][0][fill_counter] <= data_in; // Fill Way 0
                            if (fill_counter == 0) tag_array[index][0] <= tag; // Update tag
                        end else begin
                            data_array[index][1][fill_counter] <= data_in; // Fill Way 1
                            if (fill_counter == 0) tag_array[index][1] <= tag; // Update tag
                        end
                        fill_counter <= fill_counter + 1;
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
        end else begin
            fill_counter <= (fill_counter == LINE_SIZE) ? LINE_SIZE : 0; // Reset counter if needed
        end
    end

endmodule
