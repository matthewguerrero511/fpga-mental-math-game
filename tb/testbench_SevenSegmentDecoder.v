`timescale 1 ns/ 100 ps
module testbench_SevenSegmentDecoder();
  reg [3:0] num_in_s;
  wire [6:0] dis_out_s;
  integer i;

SevenSegmentDecoder DUT_SSD(num_in_s, dis_out_s);

  // Steps through all 16 input values, 10 ns apart
  initial begin 
	for (i = 0; i < 16; i = i + 1) begin
		num_in_s = i;
		#10;
	end
end
endmodule
