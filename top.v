module top (
	input [7:0] sw,
	output [5:0] led
	
);

// Stairway Light

wire stair_light;
stairlight u_light (
		.downstairs(sw[0]),
		.upstairs(sw[1]),
		.stair_light(stair_light)

);

// Half Adder

wire ha_sum, ha_carry;
adder half_adder (
		.A(sw[2]),
		.B(sw[3]),
		.Y(ha_sum),
		.carry(ha_carry)

);

// Two bit adder with two full adders

wire A0 = sw[4];
wire A1 = sw[5];
wire B0 = sw[6];
wire B1 = sw[7];

wire s0, c0, s1, c1;

full_adder fa_LSB (
		.A(A0),
		.B(B0),
		.Cin(1'b0),
		.Y(s0),
		.Cout(c0)

);

full_adder fa_MSB (
		.A(A1),
		.B(B1),
		.Cin(c0),
		.Y(s1),
		.Cout(c1)

);

// LED assigns

assign led[0] = stair_light;  // stairway light
assign led[1] = ha_sum;	     // sum one bit adder
assign led[2] = ha_carry;    // Carry out one bit adder	
assign led[3] = s0;	     // LSB of two bit sum
assign led[4] = s1;	     // MSB of two bit sum
assign led[5] = c1;	     // Carry out of MSB adder




endmodule