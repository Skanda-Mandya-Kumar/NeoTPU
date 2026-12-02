module neo_requantize(input signed [31:0] value,input [4:0] shift,output reg signed [7:0] result);
reg signed [31:0] scaled;
always @* begin
scaled=value >>> shift;
if(scaled>127) result=127; else if(scaled< -128) result=-128; else result=scaled[7:0];
end
endmodule
