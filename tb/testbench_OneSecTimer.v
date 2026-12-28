`timescale 1 ns/ 100 ps
module testbench_OneSecTimer();
  reg enable, clk, rst;
  wire OneSecTimeout;
	
  OneSecondTimer OneSecTimer_DUT(enable, OneSecTimeout, clk, rst);

  always begin
	clk = 1'b0;
	#10;
	clk = 1'b1;
	#10;
  end

  initial begin
	rst = 1'b1; enable = 1'b0;
	repeat (2) @(posedge clk);
	#10 rst = 1'b0;
	repeat (3) @(posedge clk);
	#10 rst = 1'b1; enable =1'b1;
	repeat (50) @(posedge clk);
	#10 enable = 1'b0;
	repeat (5) @(posedge clk);
  end
endmodule
