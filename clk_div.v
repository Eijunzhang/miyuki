module clk_div2
//=================< parameter=2>=========================
(#parameter DIV = 2)
//=================< port >=========================
(
	input clk,
	input resetn,
	output reg clk_div
);
//二分频直接每拍翻转一次即可
always@(posedge clk or negedge resetn)begin
	if(!resetn)
		clk_div <= 1'b0;
	else
		clk_div <= ~clk_div;
end	
endmodule

module clk_div_even
#(
    parameter DIV = 2
)
(
    input clk,
    input resetn,
    output reg clk_div
);

    // 计数器位宽
    reg [$clog2(DIV/2)-1:0] count;

    // 计数器
    always @(posedge clk or negedge resetn) begin
        if (!resetn)
            count <= 0;
        else if (count == DIV/2 - 1)
            count <= 0;
        else
            count <= count + 1;
    end

    // 分频输出
    always @(posedge clk or negedge resetn) begin
        if (!resetn)
            clk_div <= 0;
        else if (count == DIV/2 - 1)
            clk_div <= ~clk_div;
    end

endmodule


module clk_div_odd //初始为0时正确，1则不正确
#(
    parameter DIV = 3
)
(
    input clk,
    input resetn,
    output clk_div
);

    // 计数器位宽
    reg [$clog2(DIV-1):0] count;
	reg clk_p,clk_n;

    // 计数器
    always @(posedge clk or negedge resetn) begin
        if (!resetn)
            count <= 0;
        else if (count == DIV - 1)
            count <= 0;
        else
            count <= count + 1;
    end

    // 上下沿输出
    always @(posedge clk or negedge resetn) begin
        if (!resetn)
            clk_p <= 0;
        else if ((count == (DIV-1)/2) ||(count == (DIV - 1)))
            clk_p <= ~clk_p;
    end
	
	always @(negedge clk or negedge resetn) begin
        if (!resetn)
            clk_n <= 0;
        else if ((count == (DIV-1)/2) ||(count == (DIV - 1)))
            clk_n <= ~clk_n;
    end
	
	assign clk_div = clk_n | clk_p;

endmodule

module clk_div_odd
#(
    parameter DIV = 3
)
(
    input clk,
    input resetn,
    output reg clk_div
);

    reg [$clog2(DIV)-1:0] count;

    always @(posedge clk or negedge resetn) begin
        if(!resetn) begin
            count <= 0;
            clk_div <= 0;
        end
        else if(count == DIV-1) begin
            count <= 0;
            clk_div <= ~clk_div;
        end
        else begin
            count <= count + 1;
            if(count == (DIV-1)/2)
                clk_div <= ~clk_div; // 中间翻转一次
        end
    end

endmodule
