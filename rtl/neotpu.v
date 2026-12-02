// Classic Wishbone slave; byte addresses relative to a 4 KiB aperture.
module neotpu #(parameter N=4)(input clk, rst, input cyc, stb, we,
 input [11:0] adr, input [31:0] wdata, input [3:0] sel,
 output reg [31:0] rdata, output reg ack, err);
localparam L=N*N;
reg signed [7:0] a[0:L-1], b[0:L-1];
reg signed [31:0] c[0:L-1];
reg signed [7:0] x[0:L-1], y[0:L-1];
reg busy, done; reg [1:0] op; integer t; reg [31:0] cycles;
integer i,j,k,p; integer idx;
always @(posedge clk) begin
 if(rst) begin ack<=0; err<=0; rdata<=0; busy<=0; done<=0; t<=0; cycles<=0; op<=0;
 for(i=0;i<L;i=i+1) begin a[i]<=0; b[i]<=0; c[i]<=0; x[i]<=0; y[i]<=0; end
 end else begin
 ack<=0; err<=0;
 if(busy) begin
 cycles<=cycles+1;
 if(op==0) begin
 for(i=0;i<N;i=i+1) for(j=0;j<N;j=j+1) begin
 p=i*N+j;
 if(j==0) begin k=t-i; if(k>=0 && k<N) x[p]<=a[i*N+k]; else x[p]<=0; end
 else x[p]<=x[p-1];
 if(i==0) begin k=t-j; if(k>=0 && k<N) y[p]<=b[k*N+j]; else y[p]<=0; end
 else y[p]<=y[p-N];
 c[p]<=c[p]+$signed(x[p])*$signed(y[p]);
 end
 if(t==3*N-2) begin busy<=0; done<=1; end else t<=t+1;
 end else begin
 for(i=0;i<L;i=i+1) begin
 if(op==1) c[i]<= $signed({{24{a[i][7]}},a[i]}) + $signed({{24{b[i][7]}},b[i]});
 else if(op==2) begin if(c[i]<0) c[i]<=0; end
 else c[i]<= $signed(a[i])*$signed(b[i]);
 end
 busy<=0; done<=1;
 end
 end
 if(cyc && stb && !ack && !err) begin
 if(adr[1:0]!=0 || (we && sel!=4'b1111)) err<=1;
 else if(adr==0 && we && !busy && wdata<=3) begin
 ack<=1; busy<=1; done<=0; op<=wdata[1:0]; t<=0; cycles<=0;
 for(i=0;i<L;i=i+1) begin x[i]<=0; y[i]<=0; if(wdata==0) c[i]<=0; end
 end else if(!we && adr==4) begin ack<=1; rdata<={30'b0,done,busy}; end
 else if(!we && adr==8) begin ack<=1; rdata<=cycles; end
 else if(!we && adr==12) begin ack<=1; rdata<=N; end
 else if(!busy && adr>=12'h100 && adr<12'h100+4*L) begin
 idx=(adr-12'h100)/4; ack<=1; if(we) a[idx]<=wdata[7:0]; else rdata<={{24{a[idx][7]}},a[idx]}; end
 else if(!busy && adr>=12'h400 && adr<12'h400+4*L) begin
 idx=(adr-12'h400)/4; ack<=1; if(we) b[idx]<=wdata[7:0]; else rdata<={{24{b[idx][7]}},b[idx]}; end
 else if(!busy && !we && adr>=12'h700 && adr<12'h700+4*L) begin ack<=1; rdata<=c[(adr-12'h700)/4]; end
 else err<=1;
 end
 end
end
endmodule
