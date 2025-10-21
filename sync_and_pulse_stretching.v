// single bit clock domain crossing
// two step synchronizer: if signal cross from slow domain to faster domain
// pulse stredtching: if from faster to slower, or designers don't know the specific relationship between the two domains

// two step synchronizer
module synchronizer(
	input clk, //slow clock
	input resetn,
	input d, //d is the output signal from faster clock domain
	output q
);
	reg q1;
	always@(posedge clk or negedge resetn)begin
		if(!resetn)begin
			q1 <= 1'b0;
			q <= 1'b0;
		end
		else begin
			q1 <= d;
			q <= q1;
		end
	end
endmodule

// asynchonous reset and synchronous release
// reset signal is synchronized by clk signal when release it, not when reset signal is coming 
module sync_release(
	input clk,
	input resetn,
	output rst_n
);
	reg q1,q2;
	assign rst_n = q2;
	always@(posedge clk or negedge resetn)begin
		if(!resetn)begin
			q1 <= 1'b0;
			q2 <= 1'b0;
		end
		else begin
			q1 <= 1'b1;
			q2 <= q1;
		end
	end
endmodule

// pulse stredtching/broadening, with hand shaking strategy
module sync_pulse(
	input clka,//clka is the original clk domain, fast clk
	input clkb,//clkb is the dominated clk domain, slow clk
	input resetn,
	input bit_a,// to be pass
	output bit_b
);

	reg req_a;
	reg ack_a;
	reg ack_a_r1;
	reg req_b;
	reg req_b_r1;
// a clock domain extend the pulse signal
always@(posedge clka or negedge resetn)begin
	if(!resetn)begin
		req_a <= 1'b0;
	end
	else if(bit_a)begin //detect bit_a, assert req_a and keep it
		req_a <= 1'b1;
	end
	else if(ack_a_r1)begin//detect ack, set req_a to 0
		req_a <= 1'b0;
	end
end

//synchronize reg_a to clock domain b, transmit req_a to req_b, two step
always@(posedge clkb or negedge resetn)begin
	if(!resetn)begin
		req_b <= 1'b0;
		req_b_r1 <= 1'b0;
	end
	else begin
		req_b <= req_a;
		req_b_r1 <= req_b;//req_b_r1 means the pulse is arrived and need to ack
	end
end

//trasmit req_b_r1 to clock domain a, let a know transfer is successful
always@(posedge clka or negedge resetn)begin
	if(!resetn)begin
		ack_a <= 1'b0;
		ack_a_r1 <= 1'b0;
	end
	else begin
		ack_a <= req_b_r1;
		ack_a_r1 <= ack_a;
	end
end

// detect the rising edge
assign bit_b = ~req_b_r1 & req_b;

endmodule