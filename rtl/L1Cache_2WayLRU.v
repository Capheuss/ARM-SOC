module L1Cache_2WayLRU(
    input wire clk,
    input wire reset_b,
    input wire [31:0] addr,
    input wire rw,
    input wire enable,
    inout wire [31:0] data_inout,
    output wire hit
);

    parameter NUM_SETS = 2;     // 2 sets
    parameter LINE_SIZE = 4;    // 4 words per line (16 bytes)
    parameter NUM_WAYS = 2;     // 2 ways

    reg [24:0] tag_array [NUM_SETS-1:0][NUM_WAYS-1:0];
    reg [31:0] data_array [NUM_SETS-1:0][NUM_WAYS-1:0][LINE_SIZE-1:0];
    reg valid_array [NUM_SETS-1:0][NUM_WAYS-1:0];
    reg lru_bit [NUM_SETS-1:0];

    wire index = addr[3];  // log2(NUM_SETS) = 2
    wire [26:0] tag = addr[31:4];
    wire word_offset = addr[2];

    reg [31:0] data_out;
    reg enable_sync;
    reg rw_sync;

    integer i, j;
    initial begin
        for (i = 0; i < NUM_SETS; i = i + 1) begin
            for (j = 0; j < NUM_WAYS; j = j + 1) begin
                valid_array[i][j] = 0;
            end
            lru_bit[i] = 0;
        end
    end

    wire way0_hit = (tag_array[index][0] == tag) && valid_array[index][0];
    wire way1_hit = (tag_array[index][1] == tag) && valid_array[index][1];
    assign hit = way0_hit || way1_hit;
    assign data_inout = (enable_sync && ~rw_sync) ? data_out : 32'hZZZZZZZZ;

    always @(posedge clk) begin
        if (~reset_b) begin
            for (i = 0; i < NUM_SETS; i = i + 1) begin
                for (j = 0; j < NUM_WAYS; j = j + 1) begin
                    valid_array[i][j] <= 0;
                end
                lru_bit[i] <= 0;
            end
        end else begin
            enable_sync <= enable;
            rw_sync <= rw;

            if (enable) begin
                if (rw) begin
                    if (way0_hit) begin
                        data_array[index][0][word_offset] <= data_inout;
                        lru_bit[index] <= 1; // Mark Way 0 as least recently used
                    end else if (way1_hit) begin
                        data_array[index][1][word_offset] <= data_inout;
                        lru_bit[index] <= 0; // Mark Way 1 as least recently used
                    end else begin
                        if (lru_bit[index] == 1) begin
                            data_array[index][0][word_offset] <= data_inout;
                            tag_array[index][0] <= tag;
                            valid_array[index][0] <= 1'b1;
                            lru_bit[index] <= 0;
                        end else begin
                            data_array[index][1][word_offset] <= data_inout;
                            tag_array[index][1] <= tag;
                            valid_array[index][1] <= 1'b1;
                            lru_bit[index] <= 1;
                        end
                    end
                end else begin
                    if (way0_hit) begin
                        data_out <= data_array[index][0][word_offset];
                        lru_bit[index] <= 1;
                    end else if (way1_hit) begin
                        data_out <= data_array[index][1][word_offset];
                        lru_bit[index] <= 0;
                    end
                end
            end
        end
    end

endmodule
