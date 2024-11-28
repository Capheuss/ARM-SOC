module L1Cache(
    input wire clk,                 
    input wire [31:0] addr,       
    input wire rw,                  // 0: read, 1: write
    input wire enable,             
    input wire [31:0] data_in,      
    input wire [255:0] line_fill,   // Full cache line
    output reg [31:0] data_out,     
    output wire hit                 
);

    parameter NUM_SETS = 16;        // 16 sets
    parameter LINE_SIZE = 8;        // 8 words per line (256 bits)

    reg [24:0] tag_array [NUM_SETS-1:0];                // 25 bits per set
    reg [31:0] data_array [NUM_SETS-1:0][LINE_SIZE-1:0];

    wire [3:0] index = addr[6:3];  
    wire [31:7] tag = addr[31:7];  

    assign hit = (tag_array[index] == tag);

    always @(posedge clk) begin
        if (enable) begin
            if (rw) begin
                // Write
                if (hit) begin
                    data_array[index][addr[2:0]] <= data_in;
                end else begin
                    // On miss, update tag and fetch the entire line
                    tag_array[index] <= tag;
                    data_array[index] <= line_fill; // Fill cache line
                end
            end else if (hit) begin
                // Read
                data_out <= data_array[index][addr[2:0]];
            end else begin
                // On miss, update tag and fetch the entire line
                tag_array[index] <= tag;
                data_array[index] <= line_fill; // Fill cache line
                data_out <= line_fill[addr[2:0] * 32 +: 32]; // Output requested data
            end
        end
    end

endmodule
