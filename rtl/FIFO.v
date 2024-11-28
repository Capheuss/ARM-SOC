module RxFIFO (
    input PCLK,
    input PSEL,
    input PWRITE,
    input RxDVALID,
    input CLEAR_B,
    input [7:0] RXDATA,

    output SSPRXINTR,
    output [7:0] PRDATA
);

parameter fifo_size = 4;
reg [7:0] FIFO [fifo_size - 1 : 0];
reg [2:0] readptr;
reg [2:0] writeptr;


reg [7:0] PRDATA_buf;
reg newRXD, ackRXD;

wire wrap = (readptr[2] ^ writeptr[2]);
wire isFull = (wrap & (readptr[1:0] == writeptr[1:0]));
assign SSPRXINTR = isFull;

wire isEmpty = (readptr == writeptr);

assign PRDATA = (!PWRITE && PSEL) ? PRDATA_buf : 8'bz;

always @(posedge PCLK) begin
    if (!CLEAR_B) begin
        writeptr <= 3'b0;
        readptr <= 3'b0;
        newRXD <= 1'b0;
        ackRXD <= 1'b0;
    end else begin
        if (RxDVALID && !ackRXD) begin
            newRXD <= 1'b1;
        end else if (ackRXD) begin
            newRXD <= 1'b0;   
        end

        if (!isFull && newRXD && !ackRXD) begin
            FIFO[writeptr[1:0]] <= RXDATA;
            writeptr <= writeptr + 1;
            ackRXD <= 1'b1;
        end else if (ackRXD) ackRXD <= 1'b0;

        if (PSEL && !PWRITE && !isEmpty) begin
            PRDATA_buf <= FIFO[readptr[1:0]];
            readptr <= readptr + 1;
        end else if (PSEL && !PWRITE && isEmpty) PRDATA_buf <= PRDATA_buf;
        else PRDATA_buf <= 8'bz;
    end  
end

endmodule


module TxFIFO (
    input PCLK,
    input PSEL,
    input PWRITE,
    input CLEAR_B,
    input TxReady,

    input [3:0] state,
    input [7:0] PWDATA,

    output isEmpty,
    output SSPTXINTR,
    output [7:0] TXDATA
);

parameter fifo_size = 4;
reg [7:0] FIFO [fifo_size - 1 : 0];
reg [2:0] readptr;
reg [2:0] writeptr;

reg [7:0] TXDATA_buf;

wire wrap;

reg startTX;

assign wrap = (readptr[2] ^ writeptr[2]);
assign SSPTXINTR = (wrap & (readptr[1:0] == writeptr[1:0]));

assign isEmpty = (readptr == writeptr);

assign TXDATA = TXDATA_buf;


always @(posedge PCLK) begin
    if (!CLEAR_B) begin
        writeptr <= 3'b0;
        readptr <= 3'b0;

        TXDATA_buf <= 8'bz;

        startTX <= 1'b0;

    end else begin
        if (PSEL && PWRITE && !SSPTXINTR) begin
            FIFO[writeptr[1:0]] <= PWDATA;
            writeptr <= writeptr + 1;
        end

        if (TxReady && !startTX && !isEmpty) begin
            TXDATA_buf <= FIFO[readptr[1:0]];
            readptr <= readptr + 1;
            startTX <= 1'b1;
        end else if (state == 2) begin
                startTX <= 1'b0;
        end
    end
end
    
endmodule


module TxRx_FIFO (
    input PCLK,
    input PSEL,
    input PWRITE,
    input CLEAR_B,
    input TxReady,
    
    input RxDVALID,
    input [7:0] RXDATA,

    input [3:0] state,
    input [7:0] PWDATA,

    output isEmpty,
    output SSPTXINTR,
    output [7:0] TXDATA,

    output SSPRXINTR,
    output [7:0] PRDATA
);

    TxFIFO fifo_1 (.PCLK(PCLK), .PSEL(PSEL), .PWRITE(PWRITE), .CLEAR_B(CLEAR_B),
    .TxReady(TxReady), .state(state), .PWDATA(PWDATA), 
    .isEmpty(isEmpty), .SSPTXINTR(SSPTXINTR), .TXDATA(TXDATA));

    RxFIFO fifo_2 (.PCLK(PCLK), .PSEL(PSEL), .CLEAR_B(CLEAR_B),
    .PWRITE(PWRITE), .RxDVALID(RxDVALID), .RXDATA(RXDATA), .SSPRXINTR(SSPRXINTR),
    .PRDATA(PRDATA));

endmodule