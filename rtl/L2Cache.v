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
    parameter LINE_SIZE = 16;    // 16 bytes per line
    parameter NUM_WAYS = 2;      // 2-way

    reg [23:0] tag_array [NUM_SETS-1:0][NUM_WAYS-1:0]; // Tag storage (24 bits per way)
    reg [31:0] data_array [NUM_SETS-1:0][NUM_WAYS-1:0][LINE_SIZE-1:0]; // Data storage
    reg lru_bit [NUM_SETS-1:0];  // LRU bit per set (1 bit per set)

    wire [3:0] index = addr[7:4];  //log2(NUM_SETS) = 4
    wire [31:8] tag = addr[31:8];

    wire way0_hit = (tag_array[index][0] == tag);
    wire way1_hit = (tag_array[index][1] == tag);
    assign hit = way0_hit || way1_hit;

    always @(posedge clk) begin
        if (enable) begin
            if (rw) begin
                // Write 
                if (way0_hit) begin
                    data_array[index][0][addr[3:0]] <= data_in; // Write to Way 0
                    lru_bit[index] <= 1; // Update LRU: Way 1 becomes LRU
                end else if (way1_hit) begin
                    data_array[index][1][addr[3:0]] <= data_in; // Write to Way 1
                    lru_bit[index] <= 0; // Update LRU: Way 0 becomes LRU
                end else begin
                    // On miss: Update the LRU way
                    if (lru_bit[index] == 1) begin
                        tag_array[index][0] <= tag;
                        data_array[index][0][addr[3:0]] <= data_in; // Write data
                        lru_bit[index] <= 0; // Update LRU
                    end else begin
                        tag_array[index][1] <= tag;
                        data_array[index][1][addr[3:0]] <= data_in;
                        lru_bit[index] <= 1; 
                    end
                end
            end else begin
                // Read 
                if (way0_hit) begin
                    data_out <= data_array[index][0][addr[3:0]]; // Read from Way 0
                    lru_bit[index] <= 1; // Update LRU: Way 1 becomes LRU
                end else if (way1_hit) begin
                    data_out <= data_array[index][1][addr[3:0]]; // Read from Way 1
                    lru_bit[index] <= 0; // Update LRU: Way 0 becomes LRU
                end
            end
        end
    end

endmodule
