module fetch(input logic clk, reset, stall,
				 input logic [63:0] PC,
				 output logic [31:0] Instr_F,
				 output logic [63:0] PCPlus4F);
				 
	logic [63:0] PCF;
	
	en_flop#(64)	pc_flop(.clk(clk), .reset(reset), .enable(~stall), .d(PC),
							     .q(PCF));
	
	imem 				i_mem(.a(PCF),
								.rd(Instr_F));
	
	adder#(64)		pc_4(.a(PCF), .b(64'd4),
							  .y(PCPlus4F));
	
endmodule					