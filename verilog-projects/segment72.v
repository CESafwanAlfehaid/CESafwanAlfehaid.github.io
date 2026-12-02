module segment72 (sw, seg);
    input [3:0] sw;
    output reg [7:0] seg;

    always @(*) begin
        case (sw)
            4'd0: seg = 8'b11000000;
            4'd1: seg = 8'b11110001;
            4'd2: seg = 8'b10100100;
            4'd3: seg = 8'b01100000;
            4'd4: seg = 8'b01000110;
            4'd5: seg = 8'b10001010;
            4'd6: seg = 8'b10000100;
            4'd7: seg = 8'b11111000;
            4'd8: seg = 8'b10000000;
            4'd9: seg = 8'b10010000;
            default: seg = 8'b11111111;
        endcase
    end
endmodule
