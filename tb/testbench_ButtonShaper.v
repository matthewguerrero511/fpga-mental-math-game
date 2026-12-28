`timescale 1 ns/ 100 ps
module testbench_ButtonShaper();
   reg clk, rst;
   reg B_in;
   wire B_out;

   always begin
   	clk = 1'b0;
	#10;
	clk = 1'b1;
	#10;
   end

   ButtonShaper ButtonShaper_DUT(B_in, B_out, clk, rst);

   // Holds the active-low button down for several cycles; B_out should pulse for exactly one clock each press
   initial begin
	rst = 1'b1; B_in = 1'b1;
	repeat (2) @(posedge clk);
	#5 rst = 1'b0;
	repeat (4) @(posedge clk);
	#5 rst = 1'b1;
	repeat (4) @(posedge clk);
	#5 B_in = 0;
	repeat (6) @(posedge clk);
	#5 B_in = 1;
	repeat (5) @(posedge clk);
	#5 B_in = 0;
	repeat (5) @(posedge clk);
	#5 B_in = 1;
	repeat (2) @(posedge clk);
   end
endmodule
