`timescale 1 ns/100 ps
module testbench_LoadRegister();
  reg clk;
  reg  rst, Load;
  reg [3:0] D_in;
  wire [3:0] D_out;

  always			// No @() forces it to keep repeating
    begin
	clk = 1'b0;
	#10;
	clk = 1'b1;
	#10;
    end

  LoadRegister LoadRegister_DUT(D_in, D_out, clk, rst,Load);

  initial begin
	rst = 1'b1; D_in = 4'b0000; Load = 1'b0;
	repeat (2) @(posedge clk);
	#5 rst = 1'b0; 			// Checking reset
	repeat (4) @(posedge clk);
	#5 rst = 1'b1;
	repeat (4) @(posedge clk);
	#5 D_in = 4'b0001; 		// Entering binary number
	@(posedge clk);
	#5 Load = 1'b1;			// Simulating button push pulse
	@(posedge clk);
	#5 Load = 1'b0;
	@(posedge clk);		
	#5 D_in = 4'b1111; 		// Entering number with no button push
	repeat (3) @(posedge clk);
	#5 D_in = 4'b0111;		// Entering number
	repeat (2) @(posedge clk);
	#5 Load = 1'b1;			// Simulating button push pulse
	@(posedge clk);
	#5 Load = 1'b0;
	@(posedge clk);
  end
endmodule
