module motor1(CLKN, res, pwm);

input res, CLKN;

reg [21:0] qn;

reg [3:0] Q;

output pwm;

wire CLK;

always @(posedge CLKN) begin

qn <= qn + 1'b1;

end

assign CLK = qn[21];

always @(posedge CLK or posedge res) begin

if (res) Q <= 0;

else Q <= Q + 1'b1;

end

assign pwm = (Q <= 6) ? 1'b1 : 1'b0;

endmodule
