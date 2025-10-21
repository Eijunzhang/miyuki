module sync_fifo(
	input resetn,
	input clk,
	
	input w_enable,
	input [7:0] w_data,
	input r_enable,
	
	output reg [7:0] r_data,
	output full,
	output empty
);//depth=8,width=8

	reg [3:0] count;//number of data in FIFO
	reg [$clog2(8)-1:0] wpt,rpt;//pointers
	reg [7:0] fifo_mem [0:7];
	integer i;
	
	assign empty = (count == 4'd0)?1'b1:1'b0;
	assign full = (count == 4'd8)?1'b1:1'b0;
	
	always@(posedge clk or negedge resetn)begin //count update
		if(!resetn)
			count <= 4'd0;
		else if((!full&&w_enable)&&(!empty&&r_enable))
			count <= count;
		else if(!full&&w_enable)
			count <= count + 4'd1;
		else if(!empty&&r_enable)
			count <= count - 4'd1;
		else
			count <= count;
	end
	
	always@(posedge clk or negedge resetn)begin //read
		if(!resetn)
			r_data <= 8'd0;
		else if(!empty&&r_enable)
			r_data <= fifo_mem[rpt];
	end
	
	always@(posedge clk or negedge resetn)begin //write
		if(!resetn)begin
			for(i = 0; i<8; i++)begin 
				fifo_mem[i] <= 8'd0;
			end
		end
		else if(!full&&w_enable)
			fifo_mem[wpt] <= w_data;
		
	end
	
	always@(posedge clk or negedge resetn)begin //pointers update
		if(!resetn)begin
			wpt <= 3'd0;
			rpt <= 3'd0;
		end
		else begin 
			if(!full&&w_enable)
				wpt <= wpt + 1;
				
			if(!empty && r_enable)
				rpt <= rpt + 1;
		end
	end
	
endmodule