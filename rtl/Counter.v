module Counter(Count_in, Count_out, clk, rst);
  input clk, rst;
  input Count_in;
  output [3:0] Count_out;
  reg [3:0] Count_out;
  reg [3:0] random_counter;
  always@(posedge clk) begin
		if(rst == 1'b0) begin
			Count_out <= 4'b0000;
			random_counter <= 4'b0000;
		end
		else begin
			if(Count_in == 1'b1) begin
				random_counter <= random_counter + 4'b0001;
			end
			else begin
				Count_out <= random_counter;
			end
		end
  end
  
endmodule
