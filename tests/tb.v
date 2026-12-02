module tb;
reg clk=0; always #5 clk=~clk;
reg rst=1,cyc=0,stb=0,we=0;
reg [11:0] adr=0; reg [31:0] wdata=0;
wire [31:0] rdata; wire ack,err;
neotpu #(.N(2)) dut(clk,rst,cyc,stb,we,adr,wdata,4'hf,rdata,ack,err);
task wr(input [11:0] a,input [31:0] d);
begin @(negedge clk); adr=a;wdata=d;we=1;cyc=1;stb=1;
@(negedge clk); if(!ack||err) $fatal(1,"write failed");cyc=0;stb=0;
end endtask
task check(input [11:0] a,input [31:0] d);
begin @(negedge clk); adr=a;we=0;cyc=1;stb=1;
@(negedge clk); if(!ack||err||rdata!==d) $fatal(1,"read mismatch %h %h",rdata,d);cyc=0;stb=0;
end endtask
initial begin
repeat(2) @(negedge clk);rst=0;
wr('h100,1);wr('h104,-2);wr('h108,3);wr('h10c,4);
wr('h400,5);wr('h404,6);wr('h408,7);wr('h40c,8);
wr(0,0);repeat(8) @(negedge clk);
check(4,2);check(8,5);check('h700,-9);check('h704,-10);check('h708,43);check('h70c,50);
wr(0,2);repeat(3) @(negedge clk);check('h700,0);check('h708,43);
$display("PASS");$finish;
end
initial begin #10000; $fatal(1,"timeout"); end
endmodule
