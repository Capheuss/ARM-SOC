module L1Cache(
    input wire clk,           
    input wire [31:0] addr,   
    input wire rw,            // 0: read, 1: write
    input wire enable,        
    output reg [7:0] data_out,
    output wire hit          
);

    parameter NUM_SETS = 16;  // 16 sets
    parameter LINE_SIZE = 8;  // 8 bytes per line

    reg [24:0] tag_array [NUM_SETS-1:0];              // Tag storage (25 bits per set)
    reg [7:0] data_array [NUM_SETS-1:0][LINE_SIZE-1:0]; // Data storage

    wire [3:0] index = addr[6:3];  // log2(NUM_SETS) = 4
    wire [31:7] tag = addr[31:7];  

    assign hit = (tag_array[index] == tag);

    always @(posedge clk) begin
        if (enable) begin
            if (rw && hit) begin
                data_array[index][addr[2:0]] <= addr[7:0]; 
            end else if (!rw && hit) begin
                data_out <= data_array[index][addr[2:0]];
            end else if (!hit) begin
                tag_array[index] <= tag;
            end
        end
    end

endmodule

