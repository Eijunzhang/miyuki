module csa(
    input a,
    input b,
    input c,
    output sum,
    output carry
);// this is a 1-bit csa,also a full adder

    assign sum = a^b^c;
    assign carry = (a&b)|(b&c)|(a&c);
endmodule

module half_adder(
    input a,
    input b,
    output sum,
    output carry
);// this is a 1-bit half adder, no carry in.

    assign sum = a^b;
    assign carry = a&b;
endmodule

module wallace_tree(
    input [3:0]a,
    input [3:0]b,
    output [7:0]product
);

    wire [7:0]pp0,pp1,pp2,pp3;
    wire [3:0]sum1,carry1,sum2,carry2;

    assign pp0 = b[0]?{4'd0,a}:8'd0;
    assign pp1 = b[1]?{3'd0,a,1'd0}:8'd0;
    assign pp2 = b[2]?{2'd0,a,2'd0}:8'd0;
    assign pp3 = b[3]?{1'd0,a,3'd0}:4'd0;

    // first layer
    csa4b a1();

endmodule

module booth(
	input resetn,
	input clk,
	input start,
	input signed [3:0] A,
	input signed [3:0] B,
	
	output valid,
	output signed [7:0] Z
);

	parameter s0=1'b0, s1=1'b1;

	reg signed [8:0] next_store, current_store ;
	reg [1:0] next_count, current_count;
	reg next_state, current_state;
	reg next_valid;
	reg signed [8:0] be_shift;
	
	assign Z = current_store[8:1];
	assign valid = current_valid;
	
	always@(posedge clk or negedge resetn)begin
		if(!resetn)begin
			current_state <= s0;
		end
		else begin
			current_state <= next_state;
		end
	end
	
	always@(*)begin
		next_state = current_state;
		next_store = current_store;
		be_shift = current_store;
		next_count = current_count;
		next_valid = 1'b0;
		
		case(current_state)
		s0:begin
			next_count = 2'd0;
			next_valid = 1'd0;
			if(start)begin
				next_state = s1;
				next_store = {4'd0, A, 1'b0}; //A is multiplier, B is multiplicand;
			end
			else begin
				next_state = s0;
				next_store = 9'd0;
			end
		end
		
		s1: begin
			case(current_store[1:0])
			2'b01: be_shift = {current_store[8:5] + B, current_store[4:0]};
			2'b10: be_shift = {current_store[8:5] - B, current_store[4:0]};
			default : be_shift = current_store;
		end
		
		next_store = be_shift >>> 1;
		next_count = current_count + 2'd1;
		if(&count)begin
			next_valid = 1'b1;
			next_state = s0;
		end
		else begin
			next_valid = 1'b0;
			next_state = s1;
		end
	end
endmodule