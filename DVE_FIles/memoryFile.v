module mem (
    inout [31:0] dataBus,
    input [31:0] addressBus,

    input clk, rw, en
);

`define memsize 2048 // 2KB 2^11 address spaces

wire [29:0] memoryIndex = addressBus >> 2;

reg [31:0] memory [0 : (`memsize >> 2) - 1]; //memory goes from 0 to 0x7FF
reg [31:0] mem_data;

//initial $readmemh("../images/mem.data", memory);

reg rw_sync;
reg en_sync;

wire memory_read_bus = !rw_sync && en_sync;
assign dataBus = (memory_read_bus) ? mem_data : 32'bz;

//memory write
always @(posedge clk) begin
    rw_sync <= rw;
    en_sync <= en;

    // memory write
    if (rw && en) begin
        if (addressBus >= `memsize); //do nothing
        else memory[memoryIndex] <= dataBus;
    end

    // memory read
    if (!rw && en) begin
        if (addressBus >= `memsize); //do nothing
        else mem_data <= memory[memoryIndex];
    end
end
    
endmodule