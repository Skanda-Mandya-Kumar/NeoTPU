module neo_fifo #(parameter AW=2,DW=32)(input clk,rst,push,pop,input [DW-1:0] din,output [DW-1:0] dout,output full,empty);
reg [DW-1:0] mem[0:(1<<AW)-1];reg [AW-1:0] rd,wr;reg [AW:0] count;
assign full=count==(1<<AW);assign empty=count==0;assign dout=mem[rd];
wire p=push&&!full,q=pop&&!empty;
always @(posedge clk) if(rst) begin rd<=0;wr<=0;count<=0;end else begin
if(p) begin mem[wr]<=din;wr<=wr+1'b1;end
if(q) rd<=rd+1'b1;
case({p,q}) 2'b10:count<=count+1'b1;2'b01:count<=count-1'b1;default:count<=count;endcase
end
endmodule
