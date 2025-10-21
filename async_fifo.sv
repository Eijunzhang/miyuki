module async_fifo #(parameter DEPTH=8,WIDTH=8)(
	input resetn_w,
	input resetn_r,
	input clk_w,
	input clk_r,
	
	input w_enable,
	input [WIDTH-1:0] w_data,
	input r_enable,
	
	output reg [WIDTH-1:0] r_data,
	output full,
	output empty
);//depth=8,width=8

	wire [$clog2(DEPTH)-1:0] w_addr, r_addr;
	wire [$clog2(DEPTH):0] wpt, rpt;
	wire [$clog2(DEPTH):0] w2rpt,r2wpt;
	
	// sync rpt to write clock domain
	syn_r2w inst_sync_r2w();
	// sync wpt to read clock domain
	syn_w2r inst_sync_w2r();
	// dual port ram
	dual_ram inst_dual_ram();
	// 
	r_empty inst_r_empty();
	
	w_full inst_w_full();
	
endmodule

//sync rpt to write clock domain
module syn_r2w();
	always@(posedge clk_w or negedge resetn_w)begin
	
	end

endmodule

//sync wpt to read clock domain
module syn_w2r();
	always@(posedge clk_r or negedge resetn_r)begin
	
	end

endmodule

// dual ram
module dual_ram #(parameter DEPTH = 8, WIDTH = 8)(
	input clk_w,
	input clk_r,
	input 
);
	
endmodule