module L2Cache_8WayLRU(
    input wire clk,
    input wire reset_b,
    input wire [31:0] addr,
    input wire rw,
    input wire enable,
    inout wire [31:0] data_inout,
    output wire hit
);

    parameter NUM_SETS = 4;     // 4 sets
    parameter LINE_SIZE = 4;    // 4 words per line (16 bytes)
    parameter NUM_WAYS = 8;     // 8 ways

    reg [23:0] tag_array [NUM_SETS-1:0][NUM_WAYS-1:0];     // Tag storage
    reg [31:0] data_array [NUM_SETS-1:0][NUM_WAYS-1:0][LINE_SIZE-1:0]; // Data storage
    reg valid_array [NUM_SETS-1:0][NUM_WAYS-1:0];          // Valid bit for each way
    reg [2:0] lru_array [NUM_SETS-1:0][NUM_WAYS-1:0];      // LRU counters per set

    wire [1:0] index = addr[5:4];  // log2(NUM_SETS) = 4
    wire [23:0] tag = addr[31:6];
    wire [1:0] word_offset = addr[3:2];

    reg [31:0] data_out;
    reg enable_sync;
    reg rw_sync;

    integer i, j;
    initial begin
        for (i = 0; i < NUM_SETS; i = i + 1) begin
            for (j = 0; j < NUM_WAYS; j = j + 1) begin
                valid_array[i][j] = 0;
                lru_array[i][j] = j; // Initialize LRU with unique priorities
            end
        end
    end

    wire [NUM_WAYS-1:0] way_hit;
    reg [2:0] replace_way;

    // Check for a hit in any way
    generate
        genvar k;
        for (k = 0; k < NUM_WAYS; k = k + 1) begin
            assign way_hit[k] = (tag_array[index][k] == tag) && valid_array[index][k];
        end
    endgenerate

    assign hit = |way_hit;  // Hit occurs if any way matches
    assign data_inout = (enable_sync && ~rw_sync) ? data_out : 32'hZZZZZZZZ;

    // Find the LRU way
    always @(*) begin
        replace_way = 0;
        for (j = 1; j < NUM_WAYS; j = j + 1) begin
            if (lru_array[index][j] > lru_array[index][replace_way]) begin
                replace_way = j;
            end
        end
    end

    // Update LRU priorities
    task update_lru;
        input [1:0] set;
        input [2:0] accessed_way;
        integer w;
        begin
            for (w = 0; w < NUM_WAYS; w = w + 1) begin
                if (lru_array[set][w] < lru_array[set][accessed_way]) begin
                    lru_array[set][w] = lru_array[set][w] + 1;
                end
            end
            lru_array[set][accessed_way] = 0;
        end
    endtask

    always @(posedge clk) begin
        if (~reset_b) begin
            for (i = 0; i < NUM_SETS; i = i + 1) begin
                for (j = 0; j < NUM_WAYS; j = j + 1) begin
                    valid_array[i][j] <= 0;
                    lru_array[i][j] <= j;
                end
            end
        end else begin
            enable_sync <= enable;
            rw_sync <= rw;

            if (enable) begin
                if (rw) begin
                    if (hit) begin
                        for (j = 0; j < NUM_WAYS; j = j + 1) begin
                            if (way_hit[j]) begin
                                data_array[index][j][word_offset] <= data_inout;
                                update_lru(index, j);
                            end
                        end
                    end else begin
                        // Write to the least recently used way
                        data_array[index][replace_way][word_offset] <= data_inout;
                        tag_array[index][replace_way] <= tag;
                        valid_array[index][replace_way] <= 1'b1;
                        update_lru(index, replace_way);
                    end
                end else begin
                    if (hit) begin
                        for (j = 0; j < NUM_WAYS; j = j + 1) begin
                            if (way_hit[j]) begin
                                data_out <= data_array[index][j][word_offset];
                                update_lru(index, j);
                            end
                        end
                    end
                end
            end
        end
    end

endmodule
