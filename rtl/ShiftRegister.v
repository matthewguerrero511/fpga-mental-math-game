module ShiftLoadReg(D_in, ShiftRight, Load, Data_Shift_in, Q, clk, rst);
	input [3:0] D_in;
	input Load, Data_Shift_in, ShiftRight;
	input clk, rst;
	output [3:0] Q;
	reg [3:0] R;
	
	always@(posedge clk) begin
		if(rst == 1'b0) begin
			R <= 4'b0000;
		end
		else begin
			if(Load == 1'b1) begin
				R <= D_in;
			end
			else if(ShiftRight == 1'b1) begin
				R[3] <= Data_Shift_in; R[2] <= R[3]; R[1] <= R[2]; R[0] <= R[1];
			end	
		end
	end
	
	assign Q = R;

endmodule
