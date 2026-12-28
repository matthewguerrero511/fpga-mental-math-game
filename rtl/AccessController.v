// 6370
// Author: Matthew Guerrero 4313
// AccessController
// Grants access to load numbers once password has been entered (4313). Each digit is entered one at a time followed 
// by a button press. An LED will indicated whether access has beeing granted or not(Login or logout).
// One Procedure FSM

module AccessController(PE_ButtonPush, LO_ButtonPush, PR_ButtonPush, PassDigit, Load1In, Load2In, Timeout, LoggedIn, LoggedOut, reconfig, timer_enable, score_enable, Load1Out, Load2Out, clk, rst);
   input Load1In, Load2In, PE_ButtonPush, LO_ButtonPush, PR_ButtonPush, Timeout, clk, rst;
   input [3:0] PassDigit;
   wire AccessGranted, Logout_Player, Reset_Password;
   output reconfig, timer_enable, score_enable, Load1Out, Load2Out, LoggedIn, LoggedOut;
   Authentication GameAccess(PassDigit, Logout_Player, Reset_Password, PE_ButtonPush, AccessGranted, LoggedIn, LoggedOut, clk, rst);
   GameController GamePlayAccess(AccessGranted, PE_ButtonPush, LO_ButtonPush, PR_ButtonPush, Timeout, Load1In, Load2In, reconfig, timer_enable, score_enable, Load1Out, Load2Out, Logout_Player, Reset_Password, clk, rst);
endmodule
