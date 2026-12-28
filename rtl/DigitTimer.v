// 6370
// Author: Matthew Guerrero 4313
// DigitTimer
// Timer for 9 seconds can combine multiple to make longer timer

module DigitTimer(reconfig, Borrow_in, NoBorrow_in, Borrow_out, NoBorrow_out, Digit, rst, clk);
   input Borrow_in, NoBorrow_in, reconfig;
   input rst,clk;
   output Borrow_out, NoBorrow_out;
   output [3:0] Digit;
   reg Borrow_out, NoBorrow_out;
   reg [3:0] Digit;
   reg setDigit;

   always@(posedge clk) begin
		if(rst == 1'b0) begin
			Digit <= 0;
			NoBorrow_out <= 1'b0;
			Borrow_out <= 1'b0;
			setDigit <= 1'b0;
		end
		else begin
			if(reconfig == 1'b1) begin
				Digit <= 9;
				NoBorrow_out <= 1'b0;
				Borrow_out <= 1'b0;
				setDigit <= 1'b0;
			end
			else if(setDigit == 1'b1 && NoBorrow_in == 1'b0) begin
				setDigit <= 1'b0;
				Borrow_out <= 1'b0;
				NoBorrow_out <= 1'b0;
			end
			else if(Borrow_in == 1'b1) begin	// else if
				if(Digit != 0) begin
					Digit <= Digit - 1;
					Borrow_out <= 1'b0;
					NoBorrow_out <= 1'b0;
				end
				else begin
					Borrow_out <= 1'b1;
					if(NoBorrow_in == 1'b1) begin
						Digit <= 0;
						NoBorrow_out <= 1'b1;
					end
					else begin
						setDigit <= 1'b1;
						Digit <= 9;
					end
				end
			end
			else begin
				if(NoBorrow_in == 1'b1 && Digit == 0) begin
					Digit <= 0;
					NoBorrow_out <= 1'b1;
				end
			end
		end
   end
endmodule
