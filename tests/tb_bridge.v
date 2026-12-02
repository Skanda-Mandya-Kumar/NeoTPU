module tb_bridge;
reg clk=0;always #5 clk=~clk;
reg rst=1,cyc=0,stb=0,we=0;
reg [31:0] addr=0,wdata=0;
wire [31:0] rdata;wire ack,err;
neotpu_bridge dut(clk,rst,addr,wdata,4'hf,cyc,stb,we,rdata,ack,err);
initial begin
repeat(3) @(negedge clk);rst=0;
@(negedge clk);addr=32'hf000000c;cyc=1;stb=1;
@(negedge clk);if(!ack||err||rdata!=4)$fatal(1,"dimension");
cyc=0;stb=0;
@(negedge clk);addr=32'hf0001000;cyc=1;stb=1;
#1;if(!err||ack)$fatal(1,"decode");
$display("bridge PASS");$finish;
end
initial begin #1000;$fatal(1,"timeout");end
endmodule
