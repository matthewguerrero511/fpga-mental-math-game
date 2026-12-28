`timescale 1 ns/ 100 ps
module testbench_RNG();
  reg clk, rst;
  reg RNG_Gen_Push;
  wire [3:0] RNG_Num;

  RNGModule RNG_DUT(RNG_Gen_Push, RNG_Num, clk, rst);

  always begin
	clk = 1'b0;
	#10;
	clk = 1'b1;
	#10;
  end

  // Holds the active-low RNG button for different lengths of time; a new number appears on release
  initial begin
	rst = 1'b1; RNG_Gen_Push = 1'b1;
	@(posedge clk);
	#5 rst = 1'b0;
	repeat (3) @(posedge clk);
	#5 rst = 1'b1;
	repeat (2) @(posedge clk);
	#5 RNG_Gen_Push = 1'b0;
	repeat (4) @(posedge clk);
	#5 RNG_Gen_Push = 1'b1;
	repeat (2) @(posedge clk);
	#5 RNG_Gen_Push = 1'b0;
	repeat (5) @(posedge clk);
	#5 RNG_Gen_Push = 1'b1;
	repeat (2) @(posedge clk);
	#5 RNG_Gen_Push = 1'b0;
	repeat (10) @(posedge clk);
	#5 RNG_Gen_Push = 1'b1;
	repeat (2) @(posedge clk);
  end
endmodule
