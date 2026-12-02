module neo_scratchpad #(parameter AW=8,DW=32)(input clk,we,input [AW-1:0] waddr,raddr,input [DW-1:0] wdata,output reg [DW-1:0] rdata);
reg [DW-1:0] mem[0:(1<<AW)-1];
always @(posedge clk) begin if(we) mem[waddr]<=wdata; rdata<=mem[raddr]; end
endmodule
