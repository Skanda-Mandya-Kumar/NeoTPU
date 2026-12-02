module neo_buffer_select(input clk,rst,swap,output reg compute_bank,output load_bank);
always @(posedge clk) if(rst) compute_bank<=0;else if(swap) compute_bank<=~compute_bank;
assign load_bank=~compute_bank;
endmodule
