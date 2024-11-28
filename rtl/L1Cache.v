module L1Cache(
    input wire clk,              
    input wire [31:0] addr,      
    input wire rw,               // 0: read, 1: write
    input wire enable,        
    input wire [31:0] data_in,   
    output reg [31:0] data_out,  
    output wire hit              
);

    parameter NUM_SETS = 16;  
    parameter LINE_SIZE = 8;     

    reg [24:0] tag_array [NUM_SETS-1:0];              
    reg [31:0] data_array [NUM_SETS-1:0][LINE_SIZE-1:0]; 

    wire [3:0] index = addr[6:3];  // log2(NUM_SETS) = 4
    wire [31:7] tag = addr[31:7]; 

    assign hit = (tag_array[index] == tag);

    always @(posedge clk) begin
        if (enable) begin
            if (rw) begin
                // Write
                if (hit) begin
                    data_array[index][addr[2:0]] <= data_in; 
                end else begin
                    tag_array[index] <= tag; // if miss, update tag 
                    data_array[index][addr[2:0]] <= data_in; // write data
                end
            end else if (hit) begin
                // Read
                data_out <= data_array[index][addr[2:0]];
            end
        end
    end

endmodule
