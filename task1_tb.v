module task1_tb;
reg clk,reset,enable,input_a,input_b;
wire expected_output;
task1 dut(.clk(clk),.reset(reset),.enable(enable),.input_a(input_a),.input_b(input_b),.expected_output(expected_output));
initial begin
$monitor("time=%0t  reset=%b  enable=%b  input_a=%d  input_b=%d  expected_output=%b",$time,reset,enable,input_a,input_b,expected_output);
clk=1;
end
always
#1 clk<=~clk;
initial begin
reset=0;enable=0;input_a=0;
//t02 missing input
#1 input_a=0;enable=1;
//t01:normal input
#1 enable=0;input_a=0;input_b=1;
#2 input_a=1;input_b=1;
reset=1;
#1 enable=1;input_a=1;input_b=0;
#2 input_a=1;input_b=1;
//t03:constrain violation
reset=0;
#2 enable=0;input_a=1'bx;input_b=0;
#1 input_a=1;input_b=1'bz;
#1 $finish;
end
endmodule
