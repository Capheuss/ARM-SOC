module L1Cache(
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

    parameter NUM_SETS = 4;     // 4 sets
    parameter LINE_SIZE = 2;     // 2 words per line (8 bytes), 3 offset bits

    reg [24:0] tag_array [NUM_SETS-1:0];                 // Tag storage (25 bits per set)
    reg [31:0] data_array [NUM_SETS-1:0][LINE_SIZE-1:0]; // Data storage (2 words per line)
    reg valid_array [NUM_SETS-1:0];
    reg [1:0] fill_counter;                              // Counter tracking writes for line fill

    wire [1:0] index = addr[4:3];  // log2(NUM_SETS) = 4, 2 index bits
    wire [26:0] tag = addr[31:5];  // top bits of the address, 27 tag bits
    wire word_offset = addr[2];    // offset within the line (0 or 1)

    reg [31:0] data_out;
    // clock enable and rw so that data is placed on the bus on the correct cycle
    reg enable_sync;
    reg rw_sync;

    integer i;
    initial begin
        // initialize valid array to 0 to ensure first access results in miss
        for (i = 0; i < NUM_SETS; i = i + 1) begin
            valid_array[i] = 0;
        end
    end

    assign hit = (tag_array[index] == tag) && (valid_array[index] == 1'b1);
    assign data_inout = (enable_sync && ~rw_sync) ? data_out : 32'hZZZZZZZZ;

    always @(posedge clk) begin
        if ( ~reset_b ) begin
            for (i = 0; i < NUM_SETS; i = i + 1) begin
                valid_array[i] <= 0;
            end
        end else begin
            enable_sync <= enable;
            rw_sync <= rw;

            if (enable) begin
                if (rw) begin
                    // Write 
                    if (hit) begin
                        data_array[index][word_offset] <= data_inout; // Write to cache line
                    end else begin
                        // On miss: Start filling the cache line
                        data_array[index][word_offset] <= data_inout;
                        tag_array[index] <= tag;
                        valid_array[index] <= 1'b1; // once a cache line is written to, it is valid
                    end
                end else begin
                    // Read 
                    if (hit) begin
                        data_out <= data_array[index][word_offset]; // Read from cache line
                    end
                end
            end
        end
    end

endmodule
