module LFSR4bit(Enable, q, clk, rst);
  input clk, rst;
  input Enable;
  output [3:0] q;
  reg [3:0] q;
  reg [3:0] LFSR;
  wire feedback = LFSR[3] ^ (LFSR[2:0]==3'b111);

  always @(posedge clk)
  begin
	if(rst == 1'b0) begin
		LFSR <= 0;
		q <= 0;
	end
	else begin
		if(Enable == 1'b1) begin
			 LFSR[0] <= ~LFSR[0] ^ LFSR[3] ^ (LFSR[2:0]==3'b111);
			 LFSR[3:1] <= LFSR[2:0];
		end
		else begin 
			q <= LFSR;
		end
	end
	
  end
//assign q = LFSR;
endmodule
