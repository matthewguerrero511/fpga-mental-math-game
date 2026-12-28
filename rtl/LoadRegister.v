// 6370
// Author: Matthew Guerrero 4313
// LoadRegister
// Only loads 4-bit input to output when Load is 1'b1. Otherwise, the output is 0.

module LoadRegister(D_in,D_out,clk,rst,Load);
  input [3:0] D_in;
  output [3:0] D_out;
  reg [3:0] D_out;
  input Load;
  input clk, rst;

  always@(posedge clk) begin
	if(rst == 1'b0)
	   begin
	  	D_out <= 4'b0000;
	   end
	else
	   begin
		if(Load == 1'b1)
		   begin
	  		D_out <= D_in;
		   end
	    end
  end 
endmodule
