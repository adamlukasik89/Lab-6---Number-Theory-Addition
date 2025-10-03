module adder(
    	input A,
	input B,
	output Y, 	 // sum
	output carry // carry out
   
);

assign Y = A ^ B;	// XOR
assign carry = A & B;	// AND

endmodule