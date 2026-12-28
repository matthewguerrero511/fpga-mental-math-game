// 6370
// Author: Matthew Guerrero 4313
// Multi4Bit2to1
// Outputs a choice of two 4-bit digits based on select.

module Multi4Bit2to1(select, Dig1, Dig2, DigitOut, clk, rst);
	input select;
	input clk, rst;
	input [3:0] Dig1, Dig2;
	output [3:0] DigitOut;
	reg [3:0] DigitOut;
	
	always@(posedge clk) begin
		if(rst == 1'b0) begin
			DigitOut <= 0;
		end
		else begin
			if(select == 1'b1) begin
				DigitOut <= Dig2;
			end
			else begin
				DigitOut <= Dig1;
			end
		end
	end
endmodule
