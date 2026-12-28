module RNGModule(RNG_Gen_Push, RNG_Num, clk, rst);
  input clk, rst;
  input RNG_Gen_Push;
  output [3:0] RNG_Num;
  wire Count_in;
  wire [3:0] Count_out;
  LFSR4bit RandomNumberGen(Count_in, RNG_Num, clk, rst);
  assign Count_in = ~RNG_Gen_Push;
endmodule
