`timescale 1 ns/ 100 ps
module testbench_Adder4Bit();
  reg [3:0] A_s, B_s;
  wire [3:0] SUM_s;

Adder4Bit DUT_Adder4Bit(A_s, B_s, SUM_s);
  initial begin
	A_s = 4'b0001; B_s = 4'b1110;
	#10 A_s = 4'b0001; B_s = 4'b1100;
	#10 A_s = 4'b1111; B_s = 4'b1111;
end
endmodule
