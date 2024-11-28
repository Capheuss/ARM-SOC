module mem (
    inout [31:0] dataBus,
    input [31:0] addressBus,

    input clk, rw, en
);

`define memsize 2048 //2^11 address spaces

reg [31:0] memory [0 : `memsize - 1]; //memory goes from 0 to 0x7FF
reg [31:0] mem_data;

initial $readmemh("../images/mem.data", memory);

wire memory_read = !rw && en;
assign dataBus = (memory_read) ? mem_data : 32'bz;

//memory write
always @(posedge clk) begin
    if (rw && en) begin
        if (addressBus >= `memsize); //do nothing
        else memory[addressBus] = dataBus;
    end 
end

//memory read
always @(rw or en) begin
    #1 //wait for address bus to stabilize before reading
    if (en && !rw) begin
        if (addressBus >= `memsize); //do nothing
        else mem_data = memory[addressBus];
    end
end

    
endmodule