module L2Cache_8WayFIFO(
    input wire clk,
    input wire reset_b,
    input wire [31:0] addr,
    input wire rw,
    input wire enable,
    inout wire [31:0] data_inout,
    output wire hit
);

    parameter NUM_SETS = 4;      // 4 sets
    parameter LINE_SIZE = 4;     // 4 words per line (16 bytes)
    parameter NUM_WAYS = 8;      // 8 ways

    reg [23:0] tag_array [NUM_SETS-1:0][NUM_WAYS-1:0];     // Tag storage
    reg [31:0] data_array [NUM_SETS-1:0][NUM_WAYS-1:0][LINE_SIZE-1:0]; // Data storage
    reg valid_array [NUM_SETS-1:0][NUM_WAYS-1:0];          // Valid bit for each way
    reg [2:0] fifo_pointer [NUM_SETS-1:0];                 // FIFO pointer per set

    wire [1:0] index = addr[5:4];  // log2(NUM_SETS) = 4
    wire [23:0] tag = addr[31:6];
    wire [1:0] word_offset = addr[3:2];

    reg [31:0] data_out;
    reg enable_sync;
    reg rw_sync;

    integer i, j;
    initial begin
        // Initialize all valid bits and FIFO pointers
        for (i = 0; i < NUM_SETS; i = i + 1) begin
            for (j = 0; j < NUM_WAYS; j = j + 1) begin
                valid_array[i][j] = 0;
            end
            fifo_pointer[i] = 0; // FIFO pointer starts at 0 for each set
        end
    end

    wire [NUM_WAYS-1:0] way_hit;

    // Check for a hit in any way
    generate
        genvar k;
        for (k = 0; k < NUM_WAYS; k = k + 1) begin
            assign way_hit[k] = (tag_array[index][k] == tag) && valid_array[index][k];
        end
    endgenerate

    assign hit = |way_hit;  // Hit occurs if any way matches
    assign data_inout = (enable_sync && ~rw_sync) ? data_out : 32'hZZZZZZZZ;

    always @(posedge clk) begin
        if (~reset_b) begin
            // Reset valid bits and FIFO pointers
            for (i = 0; i < NUM_SETS; i = i + 1) begin
                for (j = 0; j < NUM_WAYS; j = j + 1) begin
                    valid_array[i][j] <= 0;
                end
                fifo_pointer[i] <= 0;
            end
        end else begin
            enable_sync <= enable;
            rw_sync <= rw;

            if (enable) begin
                if (rw) begin
                    // Write operation
                    if (hit) begin
                        for (j = 0; j < NUM_WAYS; j = j + 1) begin
                            if (way_hit[j]) begin
                                data_array[index][j][word_offset] <= data_inout; // Write to the hit way
                            end
                        end
                    end else begin
                        // Write to the FIFO-selected way
                        data_array[index][fifo_pointer[index]][word_offset] <= data_inout;
                        tag_array[index][fifo_pointer[index]] <= tag;
                        valid_array[index][fifo_pointer[index]] <= 1'b1;
                        fifo_pointer[index] <= (fifo_pointer[index] + 1) % NUM_WAYS; // Update FIFO pointer
                    end
                end else begin
                    // Read operation
                    if (hit) begin
                        for (j = 0; j < NUM_WAYS; j = j + 1) begin
                            if (way_hit[j]) begin
                                data_out <= data_array[index][j][word_offset]; // Read from the hit way
                            end
                        end
                    end
                end
            end
        end
    end

endmodule
