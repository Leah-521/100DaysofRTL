module tb_ahead_adder();

reg [3:0] a;
reg [3:0] b;
reg cin;
wire [3:0] sum;
wire cout;

reg clk;

initial begin
    $dumpfile("ahead_adder_wave.vcd");
    $dumpvars(0,tb_ahead_adder);
    #10;

    clk=0;
    a=4'b0000;b=4'b0000;cin=1'b0;#10;
    a=4'b0000;b=4'b0000;cin=1'b1;#10;
    
    a=4'b1100;b=4'b0011;cin=1'b0;#10;
    a=4'b1100;b=4'b0011;cin=1'b1;#10;

    a=4'b1010;b=4'b0101;cin=1'b0;#10;
    a=4'b1010;b=4'b0101;cin=1'b1;#10;
    
    a=4'b1001;b=4'b0110;cin=1'b0;#10;
    a=4'b1001;b=4'b0110;cin=1'b1;#10;
            
    $finish;

end


always begin
    #5 clk=~clk;
end

initial begin
    $monitor("time=%0d,a=%b,b=%b,cin=%b,sum=%b,cout=%b",
             $time,a,b,cin,sum,cout);

    #90;
    $finish;
     
end


ahead_adder u_ahead_adder(
       .a(a),
       .b(b),
       .cin(cin),
       .sum(sum),
       .cout(cout)
);

endmodule