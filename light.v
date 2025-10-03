module stairlight(
    	input downstairs, 
	input upstairs,
	output stair_light
);

    assign stair_light = downstairs ^ upstairs; //XOR

endmodule