module mux2#(parameter WIDTH)(input logic s,
										input logic [WIDTH-1:0] a, b, 
										output logic [WIDTH-1:0] y);
	
	// if s = 1 -> a									
	assign y = s ? a : b;
endmodule