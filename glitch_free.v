module glitch_free(
	input clka,
	input clkb,
	input resetn,
	input sel,
	output clk_o
);

	reg clka_vr1, clka_vr2;
	reg clkb_vr1, clkb_vr2;
	
	always@(posedge clka or negedge resetn)begin
		if(!resetn)begin
			clka_vr1 <= 1'b0;
			clka_vr2 <= 1'b0;
		end
		else begin
			clka_vr1 <= sel & ~clkb_vr2;
			clka_vr2 <= clka_vr1;
		end
	end
	
	always@(posedge clkb or negedge resetn)begin
		if(!resetn)begin
			clkb_vr1 <= 1'b0;
			clkb_vr2 <= 1'b0;
		end
		else begin
			clkb_vr1 <= ~sel & ~clka_vr2;
			clkb_vr2 <= clkb_vr1;
		end
	end
	
	assign clk_o = (clka_vr2 & clka)|(clkb_vr2 & clkb);
endmodule
