module key_filter
#(
    parameter TIME_20MS = 1000000, // 20ms 对应计数， 50Mhz
    parameter TIME_W    = 20,      // 计数器位宽
    parameter KEY_W     = 4        // 按键个数
)
(
    input  clk,                 // 时钟 50MHz
    input  rst_n,               // 复位，低有效
    input  [KEY_W-1:0] key,     // 按键输入
    output reg [KEY_W-1:0] key_vld  // 消抖后的按键输出
);

    // 同步寄存器，防亚稳态
    reg [KEY_W-1:0] key_r0, key_r1, key_r2;
    wire key_press;

    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            key_r0 <= 0;
            key_r1 <= 0;
            key_r2 <= 0;
        end else begin
            key_r0 <= key;
            key_r1 <= key_r0;
            key_r2 <= key_r1;
        end
    end

    assign key_press = key_r1 ^ key_r2; // 边沿检测

    // 20ms计数器
    reg [TIME_W-1:0] cnt;
    wire add_cnt, end_cnt;

    assign add_cnt = ~key_press;                 // 只有按键稳定时计数
    assign end_cnt = key_press || (cnt == TIME_20MS-1); // 按键变化或计满20ms清零

    always @(posedge clk or negedge rst_n) begin
        if(!rst_n)
            cnt <= 0;
        else if(add_cnt) begin
            if(end_cnt)
                cnt <= 0;
            else
                cnt <= cnt + 1;
        end else
            cnt <= 0;  // 按键变化时也清零
    end

    // 按键消抖输出
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n)
            key_vld <= 0;
        else if(cnt == TIME_20MS-1)
            key_vld <= key_r2; // 按键稳定，输出有效
        else
            key_vld <= key_vld; // 否则保持
    end

endmodule
