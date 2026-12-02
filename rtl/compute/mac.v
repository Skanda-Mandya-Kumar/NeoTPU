module neo_mac(input clk,rst,en,input signed [7:0] a,b,output reg signed [31:0] sum);
always @(posedge clk) if(rst) sum<=0; else if(en) sum<=sum+a*b;
endmodule
