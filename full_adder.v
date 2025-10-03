module full_adder(
    	input A,
	input B,
	input Cin,
	output Y, 	 // sum
	output Cout // carry out
   
);

assign Y = A ^ B ^ Cin;	// XOR
assign Cout = (A & B) | // SOP
	    (A & Cin) |
	    (B & Cin);	

endmodule