module decode(
	input [1:0] sel,
	input enable,
	output reg[3:0]data_out
);

always@(*)begin
	if(enable == 1'b1)
		case(sel)
			2'b00: data_out = 4'b0001;
			2'b01: data_out = 4'b0010;
			2'b10: data_out = 4'b0100;
			2'b11: data_out = 4'b1000;
		endcase
	else
		data_out = 4'd0;
end
endmodule

module BCD_decoder(
	input [3:0] data_in,
	output [9:0] data_out
);

always@(*)begin
	case(data_in)
		4'b0000: data_out = 10'b1111_1111_10;
		4'b0001: data_out = 10'b1111_1111_01;
		4'b0010: data_out = 10'b1111_1110_11;
		4'b0011: data_out = 10'b1111_1101_11;
		4'b0100: data_out = 10'b1111_1011_11;
		4'b0101: data_out = 10'b1111_0111_11;
		4'b0110: data_out = 10'b1110_1111_11;
		4'b0111: data_out = 10'b1101_1111_11;
		4'b1000: data_out = 10'b1011_1111_11;
		4'b1001: data_out = 10'b0111_1111_11;
		default: data_out = 10'b1111_1111_11;
	endcase
end
endmodule