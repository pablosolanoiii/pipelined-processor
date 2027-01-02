module imem(input logic [31:0] a,
				output logic [31:0] rd);

	logic [31:0] Instr [0:63];
	
	// Byte addressable memory
	assign rd = Instr[a[31:2]];
	
	initial begin 
		// This file is currently empty will load when necessary
		//$readmemh("mem.dat", Instr);
	end
endmodule