// 6370
// Author: Matthew Guerrero 4313
// Top Module
// math binary game with random number generator

module Lab4_GUERRERO_Matthew(P1_switch, Password_switch, LED_Match, LED_Non_Match, P1_display, RNG_display, P1_Button, RNG_Button, Access_Button, 
 LED_LoggedIn, LED_LoggedOut, Ones_display, Tens_display,Score2Display,SumorScore1_display, clk, rst);
  input [3:0] P1_switch, Password_switch;
  input P1_Button, RNG_Button, Access_Button;
  input clk, rst;
  output LED_Match, LED_Non_Match, LED_LoggedIn, LED_LoggedOut;
  output [6:0] P1_display, RNG_display, SumorScore1_display, Ones_display, Tens_display, Score2Display;
  
  
  wire [3:0] Adder_SUM, P1_Number, RNG_Number, Digit1, Digit2, Score1, Score2, AdderorScore1Digit, Score2Digit;
  wire Access_Button_Shaped, Logout_Button_Shaped, P1_Check_Access_Load, RNG_Check_Access_Load, score_enable,
  TimerEnable, OneSecondDone, ReconfigTimer, TimerDone,NoBorrowTenstoOnes, BorrowOnestoTens, Zero, P1_Button_Shaped;
  // Timer
	DigitTimer OnesDigit(ReconfigTimer, OneSecondDone, NoBorrowTenstoOnes, BorrowOnestoTens, TimerDone, Digit1,  rst, clk);
	DigitTimer tensDigit(ReconfigTimer, BorrowOnestoTens, 1'b1, Zero, NoBorrowTenstoOnes, Digit2, rst, clk);
	OneSecondTimer OneSec_Timer(TimerEnable,OneSecondDone, clk, rst);
	
	ScoringSystem Game_Scoring(P1_Check_Access_Load, Adder_SUM, Score1, Score2, clk, rst);
	Multi4Bit2to1 MultiScore1(score_enable, Adder_SUM, Score1, AdderorScore1Digit, clk, rst);
	Multi4Bit2to1 MultiScore2(score_enable, 1'b0, Score2, Score2Digit, clk, rst);
	
   ButtonShaper P1_Button_Shaper(P1_Button,P1_Button_Shaped, clk, rst);
   ButtonShaper Access_Button_Shaper(Access_Button, Access_Button_Shaped, clk, rst);
	ButtonShaper RNG_Button_Shaper(RNG_Button, RNG_Button_Shaped, clk, rst);
	
   AccessController Play_Game_Access_Controller(Access_Button_Shaped, P1_Button_Shaped, RNG_Button_Shaped, Password_switch, P1_Button_Shaped, RNG_Button, TimerDone, LED_LoggedIn, LED_LoggedOut, 
	ReconfigTimer, TimerEnable, score_enable, P1_Check_Access_Load, RNG_Check_Access_Load, clk, rst);
	
   LoadRegister P1_LoadRegister(P1_switch, P1_Number, clk, rst, P1_Check_Access_Load );
   RNGModule RNG_Game(RNG_Check_Access_Load,RNG_Number, clk, rst);
   
   SevenSegmentDecoder P1_7seg_decoder(P1_Number, P1_display);
   SevenSegmentDecoder RNG_7seg_decoder(RNG_Number, RNG_display);
	SevenSegmentDecoder Ones_7seg_decoder(Digit1, Ones_display);
   SevenSegmentDecoder Tens_7seg_decoder(Digit2, Tens_display);
	SevenSegmentDecoder Score2_7seg_decoder(Score2Digit, Score2Display);
   Adder4Bit SUM_adder(P1_Number, RNG_Number, Adder_SUM);
   SevenSegmentDecoder AdderorScore1_7seg_decoder(AdderorScore1Digit, SumorScore1_display);
   LEDMatching LED_SUM_Match(Adder_SUM, LED_Match, LED_Non_Match);
	
   assign Zero = 1'b0;
	
endmodule
