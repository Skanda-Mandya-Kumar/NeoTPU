module neotpu_bridge #(parameter BASE=32'hf0000000, N=4)(
 input clk,rst, input [31:0] addr,wdata,input [3:0] sel,input cyc,stb,we,
 output [31:0] rdata,output ack,err);
 wire hit=addr[31:12]==BASE[31:12];
 wire local_err;
 neotpu #(.N(N)) core(.clk(clk),.rst(rst),.cyc(cyc&&hit),.stb(stb&&hit),.we(we),.adr(addr[11:0]),.wdata(wdata),.sel(sel),.rdata(rdata),.ack(ack),.err(local_err));
 assign err=local_err|(cyc&&stb&&!hit);
endmodule
