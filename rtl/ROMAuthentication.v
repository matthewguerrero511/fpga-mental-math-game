module ROMAuthentication(PassDigit, Logout_Player, Reset_Password, ROM_data, RAM_data_in, WritetoRAM, ButtonPush, ROM_addr, RAM_addr, RAM_data_out, AccessGranted, LoggedIn, LoggedOut, clk, rst);
	input [3:0] PassDigit, ROM_data, RAM_data_in;
	input ButtonPush, Logout_Player, Reset_Password;
	input clk, rst;
	output AccessGranted, LoggedIn, LoggedOut, WritetoRAM;
	output [4:0] ROM_addr, RAM_addr;
	output [3:0] RAM_data_out;
	reg [3:0] RAM_data_out;
	reg [1:0]  cnt;
	reg [4:0] ROM_addr, RAM_addr;
	reg AccessGranted, LoggedIn, LoggedOut, DigitWrong, flag, ReadFromRAM, WritetoRAM, WritingFlag;
	parameter Digit1 = 0, Digit2 = 1, Digit3 = 2, Digit4 = 3, Verify = 4, Success = 5;
	reg [2:0] State;
	//todo passwordreset and player_loggedout
	always @(posedge clk) begin
		if(rst == 1'b0) begin
			AccessGranted <= 1'b0;
			LoggedIn <= 1'b0;
			LoggedOut <= 1'b1;
			DigitWrong <= 1'b0;
			ReadFromRAM <= 1'b0;
			WritingFlag <= 1'b0;
			WritetoRAM <= 1'b0;
			cnt <= 3;
			flag <= 0;
			State <= Digit1;
		end
		else begin
			case(State)
				Digit1: begin
					LoggedOut <= 1'b1;  LoggedIn <= 1'b0; AccessGranted <= 1'b0; DigitWrong <= 1'b0; WritetoRAM <= 1'b0;// default values
					if(ReadFromRAM == 1'b0) begin
						if(ButtonPush == 1'b1) begin
							flag <= 1; ROM_addr <= 5'b00000;
						end
						else if(flag == 1 && cnt != 0) begin
							cnt <= cnt - 1;
						end								// if passdigit == romdata
						else if(flag == 1 && cnt == 0) begin
							flag <= 0; State <= Digit2;  cnt <= 3;
							if(PassDigit == ROM_data) begin end
							else begin DigitWrong <= 1'b1; end
						end
					end
					else begin
						if(ButtonPush == 1'b1) begin
							flag <= 1; RAM_addr <= 5'b00000;
						end
						else if(flag == 1 && cnt != 0) begin
							cnt <= cnt - 1;
						end								// if passdigit == romdata
						else if(flag == 1 && cnt == 0) begin
							flag <= 0; State <= Digit2;  cnt <= 3;
							if(PassDigit == RAM_data_in) begin end
							else begin DigitWrong <= 1'b1; end
						end
					end
				end
				Digit2: begin
					if(ReadFromRAM == 1'b0) begin
						if(ButtonPush == 1'b1) begin
							flag <= 1; ROM_addr <= 5'b00001;
						end
						else if(flag == 1 && cnt != 0) begin
							cnt <= cnt - 1;
						end								// if passdigit == romdata
						else if(flag == 1 && cnt == 0) begin
							flag <= 0; State <= Digit3;  cnt <= 3;
							if(PassDigit == ROM_data) begin end
							else begin DigitWrong <= 1'b1; end
						end
					end
					else begin
						if(ButtonPush == 1'b1) begin
							flag <= 1; RAM_addr <= 5'b00001;
						end
						else if(flag == 1 && cnt != 0) begin
							cnt <= cnt - 1;
						end								// if passdigit == romdata
						else if(flag == 1 && cnt == 0) begin
							flag <= 0; State <= Digit3;  cnt <= 3;
							if(PassDigit == RAM_data_in) begin end
							else begin DigitWrong <= 1'b1; end
						end
					end
				end
				Digit3: begin
					if(ReadFromRAM == 1'b0) begin
						if(ButtonPush == 1'b1) begin
							flag <= 1; ROM_addr <= 5'b00010;
						end
						else if(flag == 1 && cnt != 0) begin
							cnt <= cnt - 1;
						end								// if passdigit == romdata
						else if(flag == 1 && cnt == 0) begin
							flag <= 0; State <= Digit4;  cnt <= 3;
							if(PassDigit == ROM_data) begin end
							else begin DigitWrong <= 1'b1; end
						end
					end
					else begin
						if(ButtonPush == 1'b1) begin
							flag <= 1; RAM_addr <= 5'b00010;
						end
						else if(flag == 1 && cnt != 0) begin
							cnt <= cnt - 1;
						end								// if passdigit == romdata
						else if(flag == 1 && cnt == 0) begin
							flag <= 0; State <= Digit4;  cnt <= 3;
							if(PassDigit == RAM_data_in) begin end
							else begin DigitWrong <= 1'b1; end
						end
					end
				end
				Digit4: begin
					if(ReadFromRAM == 1'b0) begin
						if(ButtonPush == 1'b1) begin
							flag <= 1; ROM_addr <= 5'b00011;
						end
						else if(flag == 1 && cnt != 0) begin
							cnt <= cnt - 1;
						end								// if passdigit == romdata
						else if(flag == 1 && cnt == 0) begin
							flag <= 0; State <= Verify;  cnt <= 3;
							if(PassDigit == ROM_data) begin end
							else begin DigitWrong <= 1'b1; end
						end
					end
					else begin
						if(ButtonPush == 1'b1) begin
							flag <= 1; RAM_addr <= 5'b00011;
						end
						else if(flag == 1 && cnt != 0) begin
							cnt <= cnt - 1;
						end								// if passdigit == romdata
						else if(flag == 1 && cnt == 0) begin
							flag <= 0; State <= Verify;  cnt <= 3;
							if(PassDigit == RAM_data_in) begin end
							else begin DigitWrong <= 1'b1; end
						end
					end
				end
				Verify: begin
					if(DigitWrong == 1'b0) begin
						State <= Success;
					end
					else begin
						State <= Digit1;
					end
				end
				Success: begin
					AccessGranted <= 1'b1; LoggedIn <= 1'b1; LoggedOut <= 1'b0;
					State <= Success;
					if(WritingFlag == 1'b0) begin
						if(Logout_Player == 1'b1) begin
						State <= Digit1;
						AccessGranted <= 1'b0;
						end
						if(Reset_Password == 1'b1) begin
							WritingFlag <= 1'b1;
							RAM_addr <= 5'b00000;
							cnt <= 1;
							State <= Success;
						end
					end
					else begin// RAM_data_out <= PassDigit;
						State <= Success;
						if(ButtonPush == 1'b1) begin
							flag <= 1; 
						end		
						else if(flag == 1 && cnt != 0) begin
							cnt <= cnt - 1;
							RAM_data_out <= PassDigit;
						end								// if passdigit == romdata
						else if(flag == 1 && cnt == 0) begin
							flag <= 0; 
							State <= Success;  
							cnt <= 3; 
							WritetoRAM <= 1'b1;
						end
						else if (WritetoRAM == 1'b1) begin
							WritetoRAM <= 1'b0;         // Disable write in the *next* cycle
							RAM_addr <= RAM_addr + 1;   // Move to the next address after write
						end
						if(RAM_addr == 5'b00100) begin
							ReadFromRAM <= 1'b1;
							WritingFlag <= 1'b0;
						end
					end	
				end
				default: begin
					State <= Digit1;
				end
			endcase
		end
	end
endmodule
