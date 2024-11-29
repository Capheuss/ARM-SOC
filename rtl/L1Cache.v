module L1Cache(
    input wire clk,              
    input wire [31:0] addr,      
    input wire rw,               // 0: read, 1: write
    input wire enable,           
    input wire [31:0] data_in,   
    output reg [31:0] data_out,  
    output wire hit              
);

    parameter NUM_SETS = 16;     // 16 sets
    parameter LINE_SIZE = 2;     // 2 words per line (8 bytes)

    reg [24:0] tag_array [NUM_SETS-1:0];                 // Tag storage (25 bits per set)
    reg [31:0] data_array [NUM_SETS-1:0][LINE_SIZE-1:0]; // Data storage (2 words per line)
    reg [1:0] fill_counter;                              // Counter tracking writes for line fill

    wire [3:0] index = addr[6:3];  // log2(NUM_SETS) = 4
    wire [31:7] tag = addr[31:7];  // top bits of the address
    wire word_offset = addr[2];    // offset within the line (0 or 1)

    // Ensure fill_counter is initially 0
    initial begin
        fill_counter = 0;
    end

    assign hit = (tag_array[index] == tag) && (fill_counter == LINE_SIZE);

    always @(posedge clk) begin
        if (enable) begin
            if (rw) begin
                // Write 
                if (hit) begin
                    data_array[index][word_offset] <= data_in; // Write to cache line
                end else begin
                    // On miss: Start filling the cache line
                    if (fill_counter < LINE_SIZE) begin
                        data_array[index][fill_counter] <= data_in;
                        if (fill_counter == 0) tag_array[index] <= tag; // Update tag on first write
                        fill_counter <= fill_counter + 1;
                    end
                end
            end else begin
                // Read 
                if (hit) begin
                    data_out <= data_array[index][word_offset]; // Read from cache line
                end
            end
        end else begin
            fill_counter <= (fill_counter == LINE_SIZE) ? LINE_SIZE : 0; // Reset counter if needed
        end
    end

endmodule
