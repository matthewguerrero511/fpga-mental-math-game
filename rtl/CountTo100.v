module CountTo100(Enable, Timeout, clk, rst);
	input Enable;
	input clk, rst;
	output Timeout;
	reg Timeout;
	reg [6:0] counter;
	always @(posedge clk) begin
		if(rst == 1'b0) begin
			counter <= 0;
			Timeout <= 1'b0;
		end 
		else begin
			if(Enable == 1'b1) begin
				if(counter == 99) begin //100
					Timeout <= 1'b1;
					counter <= 0;
				end
				else begin
					counter <= counter +1;
					Timeout <= 1'b0;
				end
			end
			else begin
				Timeout <= 1'b0;
			end
		end
	end
endmodule
