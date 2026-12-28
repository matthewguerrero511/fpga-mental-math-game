// 6370
// Author: Matthew Guerrero 4313
// Adder4Bit
// Adds two 4-bit inputs and creates a 4-bit output.




module Adder4Bit(A,B,SUM);
  input [3:0] A, B;
  output [3:0] SUM;
  reg [3:0] SUM;
always @(A,B) begin
	SUM = A + B;
end
endmodule
