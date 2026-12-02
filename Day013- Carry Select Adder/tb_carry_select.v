module tb_carry_select();

reg [3:0] A;
reg [3:0] B;
reg Carry;
wire [3:0] Sum;
wire Cout;

reg clk;

initial begin
    clk=0;
    A=4'b0000;B=4'b1111;Carry=1'b0;#10
    A=4'b0000;B=4'b1111;Carry=1'b1;#10

    A=4'b1100;B=4'b0011;Carry=1'b0;#10
    A=4'b1100;B=4'b0011;Carry=1'b1;#10

    A=4'b1001;B=4'b0110;Carry=1'b0;#10
    A=4'b1001;B=4'b0110;Carry=1'b1;#10

    A=4'b1010;B=4'b0101;Carry=1'b0;#10
    A=4'b1010;B=4'b0101;Carry=1'b1;#10
    $finish;

end

always begin
    #5 clk=~clk;
end

initial begin
    $dumpfile("carry_select.vcd");
    $dumpvars(0,tb_carry_select);


    $monitor("time=%-4d | A=%04b | B=%04b | Carry=%1b | Sum = %04b | Cout=%1b",
              $time,A,B,Carry,Sum,Cout);

    #90
    $finish;
end


carry_select u_carry_select(
    .A(A),
    .B(B),
    .Carry(Carry),
    .Sum(Sum),
    .Cout(Cout)
);


endmodule