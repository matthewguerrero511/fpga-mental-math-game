// Compares the 16-bit LFSR 1 ms timer with the original 16-bit binary counter version
module testbench_OneMSTmeout();
  reg enable, clk, rst;
  wire timeout_1ms_old;
  wire timeout_1ms_new;

  OneMSTimer old_1ms(enable, timeout_1ms_old, clk, rst);
  OneMS_LFSR16 new_1ms(enable, timeout_1ms_new, clk, rst);

  always begin
	clk = 1'b0;
	#10;
	clk = 1'b1;
	#10;
  end

  initial begin
	rst = 1'b1; enable = 1'b0;
	@(posedge clk);
	@(posedge clk);
	#5 rst = 1'b0;
	@(posedge clk);
	@(posedge clk);
	@(posedge clk);
	#5 rst = 1'b1; 
	@(posedge clk);
	@(posedge clk);
	#5 enable = 1'b1;
	@(posedge clk);
	@(posedge clk);
	@(posedge clk);
	@(posedge clk);
	@(posedge clk);
	@(posedge clk);
	@(posedge clk);
	@(posedge clk);
	@(posedge clk);
	@(posedge clk);
	@(posedge clk);
	
	
  end
endmodule
