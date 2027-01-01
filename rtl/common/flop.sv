module flop#(parameter WIDTH)(input logic clk, reset,
										input logic [WIDTH-1:0] d,
										output logic [WIDTH-1:0] q);
										 
	always@(posedge clk, posedge reset) begin 
		if(reset) 
			q <= '0;
		else
			q <= d;
	end 
endmodule