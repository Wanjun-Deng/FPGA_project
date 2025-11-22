module MusicPlayer(
input clk_raw,//50MHz
input reset_n,

input [3:0]col_raw,//7-4 r0-r3 3-0 c0-c3
output [3:0]row,

output out
//output [7:0]onote_test,
//output [6:0]addr_test,
//output [4:0]keyboard_test
);

wire clk;
wire [7:0]FS_sr_onote;
wire playing_ic;
wire lo_osc;

wire [6:0]mem_addr;
wire [7:0]q_inote;
wire clkk;
wire[3:0]col;
wire [4:0]keyboard;

//assign onote_test=FS_sr_onote;
//assign addr_test=mem_addr;
//assign keyboard_test=keyboard;

pll pll0(
.areset(!reset_n),
.inclk0(clk_raw),
.c0(clk)
);

FreqSynth FS(
.clk(clk),//50MHz
.reset_n(reset_n),
.playing(playing_ic),
.note(FS_sr_onote),//音符编码
.vib(out),//音符音高

//测试端口
.osc_test(lo_osc)
);



scorereader sr(
.clk(clk),
.reset_n(reset_n),
.osc(lo_osc),
.keybord(keyboard),
.inote(q_inote),
.addr(mem_addr),
.onote(FS_sr_onote),
.playing(playing_ic)

//,.btosc_test,
//.addr_cnt_test
);



score sc(
	.aclr(!reset_n),
	.address(mem_addr),
	.clock(clk),
	.q(q_inote)
);


key_filter kf0(
.clk(clk), 
.rst_n(reset_n), 
.key_n(col_raw[0]), 
.click_n(col[0])
);

key_filter kf1(
.clk(clk), 
.rst_n(reset_n), 
.key_n(col_raw[1]), 
.click_n(col[1])
);

key_filter kf2(
.clk(clk), 
.rst_n(reset_n), 
.key_n(col_raw[2]), 
.click_n(col[2])
);

key_filter kf3(
.clk(clk), 
.rst_n(reset_n), 
.key_n(col_raw[3]), 
.click_n(col[3])
);

keyboardScanner ks(
	.row(row),
	.col(col),
	.clk(clk),
	.resetn(reset_n),
	.keyout(keyboard)

);
endmodule