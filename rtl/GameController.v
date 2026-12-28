module GameController(AccessGranted, PE_ButtonPush, LO_Button, PR_Button, Timeout, Load1In, Load2In, reconfig, TimerEnable, ScoreEnable, Load1Out, Load2Out, LO_Player, Reset_Password, clk ,rst);
	input AccessGranted, PE_ButtonPush, Timeout, Load1In, Load2In, LO_Button, PR_Button;
	input clk, rst;
	output reconfig, TimerEnable, ScoreEnable, Load1Out, Load2Out, LO_Player, Reset_Password;
	reg reconfig, TimerEnable, ScoreEnable, Load1Out, Load2Out, LO_Player, Reset_Password;
	parameter GamePlay = 0, Reconfig = 1, TimerSet = 2, GameStart = 3, GameEnd = 4;
	reg [2:0] State;
	reg [2:0] ResettingPassword;
	always@(posedge clk) begin
		if(rst == 1'b0) begin
			reconfig <= 1'b0;
			TimerEnable <= 1'b0;
			ScoreEnable <= 1'b0;
			Load1Out <= 1'b0;
			Load2Out <= 1'b1;
			LO_Player <= 1'b0;
			Reset_Password <= 1'b0;
			ResettingPassword <= 3'b000;
			State <= GamePlay;
		end
		else begin
			case(State)
				GamePlay: begin
					reconfig <= 1'b0; TimerEnable <= 1'b0; Load1Out <= 1'b0; Load2Out <= 1'b1;ScoreEnable <= 1'b0; ResettingPassword <= 3'b000; Reset_Password <= 1'b0;
					if(LO_Player == 1'b1) begin
						State <= GamePlay;
					end
					else if(AccessGranted == 1'b1) 
						State <= Reconfig;
					else
						State <= GamePlay;
						
					LO_Player <= 1'b0;
				end
				Reconfig: begin
					reconfig <= 1'b1; TimerEnable <= 1'b0; Load1Out <= 1'b0; Load2Out <= 1'b1; ScoreEnable <= 1'b0;		
					State <= TimerSet;
				end
				TimerSet: begin	// player_loggedout state? passreset state?
					reconfig <= 1'b0;
					if(ResettingPassword == 3'b000) begin
						if(PE_ButtonPush == 1'b1) begin
							TimerEnable = 1'b1;
							State <= GameStart;
						end
						else if(LO_Button == 1'b1)begin
							LO_Player <= 1'b1;
							State <= GamePlay;
						end
						else if(PR_Button == 1'b1) begin
							Reset_Password <= 1'b1;
							ResettingPassword <= 3'b100;
							State <= TimerSet;
						end
						else begin
							State <= TimerSet;
						end
					end
					else begin
						Reset_Password <= 1'b0;
						if(PE_ButtonPush == 1'b1) 
							ResettingPassword <= ResettingPassword - 1;
					end
				end
				GameStart: begin
					Load1Out <= Load1In; Load2Out <= Load2In;				
					if(Timeout == 1'b1) begin
						State <= GameEnd;
					end
					else begin
						State <= GameStart;
					end
				end
				GameEnd: begin	// todo passreset state?
					Load1Out <= 1'b0; Load2Out <= 1'b1;TimerEnable <= 1'b0; ScoreEnable <= 1'b1;			
					if(ResettingPassword == 3'b000) begin
						if(PE_ButtonPush == 1'b1) begin
							State <= Reconfig;
						end
						else if(LO_Button == 1'b1)begin
							LO_Player <= 1'b1;
							State <= GamePlay;
						end
						else if(PR_Button == 1'b1) begin
								Reset_Password <= 1'b1;
								ResettingPassword <= 3'b100;
								State <= GameEnd;
						end
						else begin
							State <= GameEnd;
						end
					end
					else begin
						Reset_Password <= 1'b0;
						if(PE_ButtonPush == 1'b1) 
							ResettingPassword <= ResettingPassword - 1;
					end
				end 
				default: begin 
					State <= GamePlay;
				end
			endcase
		end
	end
endmodule
