module neo_completion_irq(input clk,rst,complete,clear,enable,output irq);
reg pending;
always @(posedge clk) if(rst) pending<=0;else if(complete) pending<=1;else if(clear) pending<=0;
assign irq=pending&&enable;
endmodule
