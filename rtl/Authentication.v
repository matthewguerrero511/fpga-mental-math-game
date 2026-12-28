module Authentication(PassDigit, Logout_Player, Reset_Password, ButtonPush, AccessGranted, LoggedIn, LoggedOut, clk, rst);
input [3:0] PassDigit;
input ButtonPush, Logout_Player, Reset_Password;
input clk, rst;
output LoggedIn, LoggedOut, AccessGranted;
wire [3:0] ROM_data, RAM_data_in, RAM_data_out;
wire [4:0] ROM_addr, RAM_addr;
wire ReadWrite;
ROMAuthentication Access_Granted_ROM(PassDigit, Logout_Player, Reset_Password, ROM_data, RAM_data_in, ReadWrite, ButtonPush, ROM_addr, RAM_addr, RAM_data_out,
 AccessGranted, LoggedIn, LoggedOut, clk, rst);
ROM_PSWD ROM_PasswordData(ROM_addr, clk, ROM_data);
RAM_PSWD RAM_PasswordData(RAM_addr, clk, RAM_data_out, ReadWrite, RAM_data_in);

endmodule
