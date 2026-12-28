module OneMS_LFSR16(Enable, Timeout, clk, rst);
  input clk,rst;
  input Enable;
  output Timeout;
  reg Timeout;

  reg [15:0] LFSR;
  wire feedback = LFSR[15];

  always @(posedge clk) begin
   if(rst == 1'b0) begin
	Timeout = 1'b0;
	LFSR = 0;
   end
   else begin
	Timeout = 1'b0;
	if(Enable == 1'b1) begin
		if( LFSR == 16'b1011110100110001) begin
			Timeout = 1'b1;
			LFSR = 0;
		end
		else begin
    			LFSR[0] <= ~LFSR[1] ^ LFSR[2] ^ LFSR[4] ^ LFSR[15];
   			LFSR[15:1] <= LFSR[14:0];
		end
		
	end
 
   end
  end

endmodule
