`timescale 1 ns/ 100 ps
module testbench_ScoringSystem();
   reg ButtonPush, clk, rst;
   reg [3:0] Digit;
   wire [3:0] Score1, Score2;
   ScoringSystem Scoring_DUT(ButtonPush, Digit, Score1, Score2, clk, rst);
   always begin
	clk = 1'b0;
	#10;
	clk = 1'b1;
	#10;
   end

   initial begin
	rst = 1'b1;
	repeat (2) @(posedge clk);
	#10 rst = 1'b0;
	repeat (4) @(posedge clk);
	#10 rst = 1'b1; ButtonPush = 1'b0; Digit = 4'b1111;
	repeat (4) @(posedge clk);
	ButtonPush = 1'b0;
	@(posedge clk);
	repeat (13) begin
		ButtonPush = 1'b1;
		@(posedge clk);
		ButtonPush = 1'b0;
		@(posedge clk);
	end
   end
endmodule
