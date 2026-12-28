module ButtonShaper(B_in, B_out, clk, rst);
  input B_in;
  input clk, rst;
  output B_out;
  reg B_out;
  parameter OFF = 0, ON = 1, WAIT = 2;
  reg [2:0] State, StateNext;

  always @(State, B_in) begin
	case(State)
		OFF: begin

			B_out = 1'b0;
			if(B_in == 1'b0) begin
				StateNext = ON;
			end
			else begin
				StateNext = OFF;
			end

		end

		ON: begin

			B_out = 1'b1;
			StateNext = WAIT;

		end

		WAIT: begin

			B_out = 1'b0;
			if(B_in == 1'b0) begin
				StateNext = WAIT;
			end
			else begin
				StateNext = OFF;
			end

		end

		default: begin
			
			B_out = 1'b0;
			StateNext = OFF;

			
		end
	endcase
  end

  always@(posedge clk) begin
	if(rst == 1'b0) begin
		State <= OFF;
	end
	else begin
		State <= StateNext;
	end
  end
endmodule
