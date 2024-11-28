module ssp (
    input PCLK,
    input CLEAR_B,
    input SSPCLKIN,
    input PSEL,
    input PWRITE,
    input SSPFSSIN,
    input SSPRXD,
    input [7:0] PWDATA,

    output SSPCLKOUT, 
    output SSPFSSOUT, 
    output SSPTXD, 
    output SSPOE_B,
    output SSPTXINTR,
    output SSPRXINTR,
    output [7:0] PRDATA
);

wire [7:0] TxData, RxDATA;
wire startTX, TxReady, isEmpty;
wire [3:0] state;
wire RxDVALID;

assign startTX = ~isEmpty;

TxRx_FIFO fifol1 (.PCLK(PCLK), .PSEL(PSEL), .PWRITE(PWRITE), .CLEAR_B(CLEAR_B), .TxReady(TxReady),
        .RxDVALID(RxDVALID), .RXDATA(RxDATA), .state(state), .PWDATA(PWDATA), .isEmpty(isEmpty),
        .SSPTXINTR(SSPTXINTR), .TXDATA(TxData), .SSPRXINTR(SSPRXINTR), .PRDATA(PRDATA));

TxRx_Logic txrxl1 (.PCLK(PCLK), .SSPCLKIN(SSPCLKIN), .CLEAR_B(CLEAR_B), .SSPRXD(SSPRXD), .SSPFSSIN(SSPFSSIN),
        .startTX(startTX), .TxData(TxData), .RxDVALID(RxDVALID), .RxDATA(RxDATA), .SSPOE_B(SSPOE_B),
        .SSPTXD(SSPTXD), .SSPFSSOUT(SSPFSSOUT), .SSPCLKOUT(SSPCLKOUT), .TxReady(TxReady), .currstate(state));
    
endmodule