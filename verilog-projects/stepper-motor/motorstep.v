module motorstep(clk, sw, res, Q);
 input clk, res;
input [2:0] sw;
 output [3:0] Q;
reg [3:0] state, nestate;
parameter S0 = 4'b1001, S1 = 4'b0011, S2 = 4'b0110, S3 = 4'b1100;
reg [19:0] clk_count;
wire clk_n;
reg [15:0] step_count, target_step;
 always @(posedge clk) begin
 clk_count <= clk_count + 1;
end
assign clk_n = clk_count[19];
always @(*) begin
  case(sw)
   0 : target_step = 0;
   1 : target_step = 2048;
   2 : target_step = 4096;
   3 : target_step = 6144;
   4 : target_step = 8192;
   5 : target_step = 10240;
   6 : target_step = 12288;
   7 : target_step = 14336;
   default : target_step = 0;
 endcase
end



always @(posedge clk_n) begin
if (res) begin state <= S0;
step_count <= 16'd0;
end
else if (step_count < target_step) begin
 state <= nestate;
 step_count <= step_count + 1;
 end
end
always @(state) begin
     case(state)
      S0 : nestate = S1;
      S1 : nestate = S2;
      S2 : nestate = S3;
      S3 : nestate = S0;
      default : nestate = S0;
     endcase
end
assign Q[0] = state[0];
 assign Q[1] = state[1];
assign Q[2] = state[2];
assign Q[3] = state[3];
endmodule
