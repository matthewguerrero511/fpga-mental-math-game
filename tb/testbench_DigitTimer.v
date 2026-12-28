`timescale 1 ns/ 100 ps
module testbench_DigitTimer();
   reg reconfig, Borrow_in, clk, rst;
   wire [3:0] Digit1, Digit2;
   wire NoBorrowTenstoOnes;
   wire BorrowOnestoTens, timeout;
   wire Borrow_nothing;
   

   DigitTimer onesDigit(reconfig, Borrow_in, NoBorrowTenstoOnes, BorrowOnestoTens, timeout, Digit1, rst, clk);
   DigitTimer tensDigit(reconfig, BorrowOnestoTens, 1'b1, Borrow_nothing, NoBorrowTenstoOnes, Digit2, rst, clk);
   always begin
	clk = 1'b0;
	#10;
	clk = 1'b1;
	#10;
   end

   // Loads 99, then sends one-second "borrow" pulses so the ones digit wraps 0 -> 9 and borrows from the tens digit
   initial begin
	rst = 1'b1;
	repeat (2) @(posedge clk);
	#10 rst = 1'b0;
	repeat (4) @(posedge clk);
	#10 rst = 1'b1; Borrow_in = 1'b0; reconfig = 1'b1;
	@(posedge clk);
	#10 reconfig = 1'b0; 
	repeat (3) @(posedge clk);
	repeat (16) begin
		#10 Borrow_in = 1'b1;
		@(posedge clk);
		#10 Borrow_in = 1'b0;
		repeat (4) @(posedge clk);
	end
   end
endmodule
