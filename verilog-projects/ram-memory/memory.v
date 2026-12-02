module segment72 (clk, WE, RE, Din, Dout, Wadd, Radd);

  input clk, WE, RE;       // write and read enable

  input [1:0] Din;

  output reg [1:0] Dout;
  input [1:0] Wadd, Radd;       // write and read address



  reg [1:0] mem [3:0];            // memory array: 4 addresses

  reg [20:0] clk_c;

  always @(posedge clk) begin       // Clock divider

    clk_c <= clk_c + 1;

  end
  assign clk_n = clk_c[20];



  // Read and Write logic using the slow clock

  always @(posedge clk_n) begin

    if (WE) mem[Wadd] <= Din;

    else if (RE) Dout <= mem[Radd];

  end
endmodule
