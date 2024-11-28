module clk_div (
    input clk_in,
    input enable_B, 
    output clk_out
);

reg counter;

always @(posedge clk_in ) begin
   if (!enable_B) begin
    counter <= 0;   
   end else begin
    counter <= ~counter;
   end 
end

assign clk_out = counter;

endmodule


module transmit_logic (
    input [7:0] TxData, 
    input CLEAR_B, 
    input PCLK,
    input startTX,
    output SSPOE_B,
    output SSPTXD,
    output SSPFSSOUT,
    output SSPCLKOUT,
    output TxReady,
    output [3:0] currstate
);

reg SSPOE_B_buf;
reg SSPTXD_buf;
reg SSPFSSOUT_buf;
reg TxReady_buf;
reg setOE;

clk_div clk1 (.clk_in(PCLK), .enable_B(CLEAR_B), .clk_out(SSPCLKOUT));

localparam start = 4'd0,
        TxBit7 = 4'd1,
        TxBit6 = 4'd2,
        TxBit5 = 4'd3,
        TxBit4 = 4'd4,
        TxBit3 = 4'd5,
        TxBit2 = 4'd6,
        TxBit1 = 4'd7,
        TxBit0 = 4'd8,
        TxWait = 4'd9;

reg [3:0] currstate_buf;
reg setFinishTX, finishTX;
reg cycle_cnt;

assign SSPFSSOUT = SSPFSSOUT_buf;
assign SSPOE_B = SSPOE_B_buf;
assign SSPTXD = SSPTXD_buf;
assign currstate = currstate_buf;
assign TxReady = TxReady_buf;

wire xor_finishTX = (finishTX ^ setFinishTX);
wire transition_state = (!cycle_cnt && !SSPCLKOUT);

always @(posedge PCLK) begin
    if (!CLEAR_B) begin
        SSPFSSOUT_buf <= 0;
        currstate_buf <= TxWait;
        TxReady_buf <= 1'b1;
        setOE <= 1'b1;
        setFinishTX <= 1'b0;
        cycle_cnt <= 1'b0;

    end else if(transition_state) begin
            if (finishTX) begin
                case (currstate_buf)
                    start: begin
                        SSPFSSOUT_buf <= 1'b1;
                        TxReady_buf <= 1'b0;
                        setOE <= 1'b0;
                        currstate_buf <= TxBit7;
                    end
                    
                    TxBit7: begin
                        SSPFSSOUT_buf <= 1'b0;
                        SSPTXD_buf <= TxData[7];
                        TxReady_buf <= 1'b0;
                        currstate_buf <= TxBit6;
                    end

                    TxBit6: begin
                        SSPTXD_buf <= TxData[6];
                        currstate_buf <= TxBit5;
                    end

                    TxBit5: begin
                        SSPTXD_buf <= TxData[5];
                        currstate_buf <= TxBit4;
                    end

                    TxBit4: begin
                        SSPTXD_buf <= TxData[4];
                        currstate_buf <= TxBit3;
                    end

                    TxBit3: begin
                        SSPTXD_buf <= TxData[3];
                        currstate_buf <= TxBit2;
                    end

                    TxBit2: begin
                        SSPTXD_buf <= TxData[2];
                        currstate_buf <= TxBit1;
                    end

                    TxBit1: begin
                        SSPTXD_buf <= TxData[1];
                        currstate_buf <= TxBit0;
                    end

                    TxBit0: begin
                        SSPFSSOUT_buf <= startTX;
                        SSPTXD_buf <= TxData[0];
                        TxReady_buf <= 1'b1;
                        setFinishTX <= startTX;
                        currstate_buf <= (startTX) ? TxBit7 : TxWait;
                    end

                    TxWait: begin
                        SSPTXD_buf <= 1'bz;
                        TxReady_buf <= 1'b1;
                        setOE <= 1'b1;
                        setFinishTX <= startTX;
                        currstate_buf <= (startTX) ? start : TxWait;
                    end

                    default: begin
                        SSPTXD_buf <= 1'bz;
                        currstate_buf <= TxWait;
                        TxReady_buf <= 1'b1;
                        setOE <= 1'b1;
                    end
                endcase

            end else if (currstate_buf == TxWait) begin
                SSPTXD_buf <= 1'bz;
                TxReady_buf <= 1'b1;
                setOE <= 1'b1;
                setFinishTX <= startTX;
                currstate_buf <= (startTX) ? start : TxWait;
            end

            cycle_cnt <= 1'b1;

    end else cycle_cnt <= 1'b0;
end

always @(posedge PCLK) begin
    if(!CLEAR_B) begin
        SSPOE_B_buf <= 1'b1;
        finishTX <= 1'b0;
    end else begin
        SSPOE_B_buf <= setOE;

        if (startTX) begin
            finishTX <= 1'b1;
        end else if (xor_finishTX) begin
            finishTX <= setFinishTX;
        end
    end
end

endmodule


module recieve_logic (
    input PCLK,
    input SSPCLKIN,
    input CLEAR_B,
    input SSPRXD,
    input SSPFSSIN,

    output RxDVALID,
    output [7:0] RxDATA
);

localparam RxWait = 0,
        RxBit7 = 4'd1,
        RxBit6 = 4'd2,
        RxBit5 = 4'd3,
        RxBit4 = 4'd4,
        RxBit3 = 4'd5,
        RxBit2 = 4'd6,
        RxBit1 = 4'd7,
        RxBit0 = 4'd8,
        bits = 4'd8;

reg RxDVALID_buf;
reg [7:0] RXDATA_buf;
reg [3:0] currstate;
reg [3:0] bitCnt;
reg [7:0] temp_buf;

assign RxDATA = RXDATA_buf;
assign RxDVALID = RxDVALID_buf;

always @(posedge SSPCLKIN) begin
    if (!CLEAR_B) begin
        RXDATA_buf <= 8'bz;
        currstate <= RxWait;
    end else begin
        case (currstate)
            RxWait: begin
                bitCnt <= 3'b0;
                currstate <= (SSPFSSIN) ? RxBit7 : RxWait;
            end

            RxBit7: begin
                temp_buf <= {temp_buf[6:0], SSPRXD};
                bitCnt <= 1'd1;
                currstate <= RxBit6;
            end

            RxBit6: begin
                temp_buf <= {temp_buf[6:0], SSPRXD};
                currstate <= RxBit5;
                bitCnt <= bitCnt + 1;
            end

            RxBit5: begin
                temp_buf <= {temp_buf[6:0], SSPRXD};;
                currstate <= RxBit4;
                bitCnt <= bitCnt + 1;
            end

            RxBit4: begin
                temp_buf <= {temp_buf[6:0], SSPRXD};
                currstate <= RxBit3;
                bitCnt <= bitCnt + 1;
            end

            RxBit3: begin
                temp_buf <= {temp_buf[6:0], SSPRXD};
                currstate <= RxBit2;
                bitCnt <= bitCnt + 1;
            end

            RxBit2: begin
                temp_buf <= {temp_buf[6:0], SSPRXD};
                currstate <= RxBit1;
                bitCnt <= bitCnt + 1;
            end

            RxBit1: begin
                temp_buf <= {temp_buf[6:0], SSPRXD};
                currstate <= RxBit0;
                bitCnt <= bitCnt + 1;
            end

            RxBit0: begin
                RXDATA_buf <= {temp_buf[6:0], SSPRXD};
                bitCnt <= bitCnt + 1;
                currstate <= (SSPFSSIN) ? RxBit7 : RxWait;
            end

            default: begin
                RXDATA_buf <= 8'bz;
                currstate <= (SSPFSSIN) ? RxBit7 : RxWait;
                bitCnt <= 4'b0;
            end
        endcase
    end
end

always @(posedge PCLK) begin
    if (!CLEAR_B) begin
        RxDVALID_buf <= 0;
    end else RxDVALID_buf <= (bitCnt == 8);
end
    
endmodule


module TxRx_Logic (
    input PCLK,
    input SSPCLKIN, 
    input CLEAR_B,
    input SSPRXD,
    input SSPFSSIN,

    input startTX,
    input [7:0] TxData,

    output RxDVALID,
    output [7:0] RxDATA,

    output SSPOE_B,
    output SSPTXD,
    output SSPFSSOUT,
    output SSPCLKOUT,
    output TxReady,
    output [3:0] currstate
);

transmit_logic Txl1 (.TxData(TxData), .CLEAR_B(CLEAR_B), .PCLK(PCLK), .startTX(startTX), .SSPOE_B(SSPOE_B),
                .SSPTXD(SSPTXD), .SSPFSSOUT(SSPFSSOUT), .SSPCLKOUT(SSPCLKOUT), .TxReady(TxReady), .currstate(currstate));

recieve_logic Rxl1 (.PCLK(PCLK), .SSPCLKIN(SSPCLKIN), .CLEAR_B(CLEAR_B), .SSPRXD(SSPRXD), .SSPFSSIN(SSPFSSIN),
                .RxDVALID(RxDVALID), .RxDATA(RxDATA));
    
endmodule