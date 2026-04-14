//car reversegear_system//
module car(input clk,rst,reverse_gear,output  reg buzzer, reg display);
always @(posedge clk)
begin
if(rst)begin
buzzer<=1'b0;
display<=1'b0;
end
else if(reverse_gear) //reverse gear on//
begin
buzzer<=1'b1;  //buzzer is on//
display<=1'b1;  //display is on//
end
else begin
buzzer<=1'b0;  //buzzer off//
display<=1'b0;  //display is off//
end
end
endmodule

//test_bench//
module tb_car;
reg clk,rst,reverse_gear;
wire buzzer;
wire display;
car dut(.*);
always #50 clk=~clk;
initial begin
$monitor("$time=%d,clk=%d,rst=%d,reverse_gear=%d,buzzer=%d,display=%d",$time,clk,rst,reverse_gear,buzzer,display);
clk=1'b0;
rst=1'b1;
reverse_gear=1'b1;
#200 rst=1'b0;reverse_gear=1'b1;
//$monitor("$time=%d,clk=%d,rst=%d,reverse_gear=%d,buzzer=%d,display=%d",$time,clk,rst,reverse_gear,buzzer,display);
end
endmodule


