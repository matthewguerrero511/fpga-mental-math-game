module OneSecondTimer(Enable, OneSecTimeout, clk, rst);
	input Enable;
	input clk, rst;
	output OneSecTimeout;
	wire oneMS_Timeout, CountTo100_Timeout;
	OneMS_LFSR16 MS_counter(Enable, oneMS_Timeout, clk, rst);
	CountTo100 CountTo100_counter(oneMS_Timeout, CountTo100_Timeout, clk, rst);
	CountTo10 CountTo10_counter(CountTo100_Timeout, OneSecTimeout, clk, rst);

endmodule
