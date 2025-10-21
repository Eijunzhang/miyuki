// bubble sort
module bubble_sort(
	input clk,
	input rst,
	input load,
	input [3:0] d0,d1,d2,d3,d4,d5,d6,d7,
	output [3:0] q0,q1,q2,q3,q4,q5,q6,q7
);

	parameter s0=2'b00,s1=2'b01,s2=2'b10,s3=2'b11;
	reg [1:0] next_state, current_state;
	reg [3:0] data_fifo [0:7];
	
	always@(posedge clk or posedge rst)begin
		if(rst)
			current_state <= s0;
		else
			current_state <= next_state;
	end
	
	always@(*)begin
		next_state = current_state;
		case(current_state)
			s0:begin//waiting data
				if(load) begin //if load is one clock period
					data_fifo[0] = d0;
					data_fifo[1] = d1;
					data_fifo[2] = d2;
					data_fifo[3] = d3;
					data_fifo[4] = d4;
					data_fifo[5] = d5;
					data_fifo[6] = d6;
					data_fifo[7] = d7;
					next_state = s1;
				end
			end
			
			s1:begin //first comp
				
			end
		endcase
	end
	
endmodule