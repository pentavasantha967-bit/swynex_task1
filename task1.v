module task1(input clk,reset,enable,input_a,input_b,output reg expected_output);
always@(posedge clk)begin
if(reset)
expected_output<=1'b0;
else begin
casex({input_a,input_b})
2'b00,2'b10,2'b01:expected_output<=1'b0;
2'b11:expected_output<=enable;
2'bxx:expected_output<=1'b0;
endcase
end
end
endmodule
