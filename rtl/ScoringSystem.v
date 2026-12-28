module ScoringSystem(ButtonPush, Digit, Score1, Score2, clk, rst);
	input ButtonPush;
	input [3:0] Digit;
	input clk, rst;
	output [3:0] Score1, Score2;
	reg [3:0] Score1, Score2;
	reg [2:0] counter;
	reg flag, button_was_pressed;
	always@(posedge clk) begin
		if(rst == 1'b0) begin
			Score1 <= 0;
			Score2 <= 0;
			flag <= 0;
			button_was_pressed <= 1'b0;
			counter <= 3'b000;
		end
		else begin
			if(ButtonPush == 1'b1) begin		// to wait a clock cycle to check digit
				button_was_pressed <= 1'b1;
				counter <= 0;
			end
			else if(button_was_pressed == 1'b1 && counter != 3'b111) begin
				counter <= counter + 1;
			end
			else if(button_was_pressed == 1'b1 && counter == 3'b111) begin
				button_was_pressed <= 1'b0;
				if(Digit == 4'b1111) begin
					if(flag == 1'b0) begin
						Score1 <= Score1 + 1;
						if(Score1 == 4'b1000) begin
							flag <= 1'b1;
						end
					end
					else begin
						if(Score2 != 4'b1001) begin
							Score2 <= Score2 + 1;
							Score1 <= 0;
							flag <= 1'b0;
						end
						else begin
							flag <= 1'b1;
							Score2 <= 4'b1001;
							Score1 <= 4'b1001;
						end
					end
				end
			end
		end
	end
endmodule
