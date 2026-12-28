// 6370
// Author: Matthew Guerrero 4313
// LEDMatching
// Takes a 4-bit input that checks for 4'b1111 and 
// creates two 1-bit outputs that will light up an LED.


module LEDMatching(sig_in,LED_Match,LED_Non_Match);
  input [3:0] sig_in;
  output LED_Match, LED_Non_Match;
  reg LED_Match, LED_Non_Match;
always @(sig_in) begin
	if(sig_in == 4'b1111) begin
		LED_Match = 1'b1;
		LED_Non_Match = 1'b0;
	end
	else begin
		LED_Match = 1'b0;
		LED_Non_Match = 1'b1;
	end
	
end
endmodule
