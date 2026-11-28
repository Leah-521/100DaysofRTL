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

    clk=0;
    a=0000;b=0000;cin=0;
    $monitor("time=%0d,a=%b,b=%b,cin=%b,sum=%b,cout=%b",
             $time,a,b,cin,sum,cout);#10;
    a=0000;b=0000;cin=1;
    $monitor("time=%0d,a=%b,b=%b,cin=%b,sum=%b,cout=%b",
             $time,a,b,cin,sum,cout);#10;

    a=1100;b=0011;cin=0;
    $monitor("time=%0d,a=%b,b=%b,cin=%b,sum=%b,cout=%b",
             $time,a,b,cin,sum,cout);#10;
    a=1100;b=0011;cin=1;
    $monitor("time=%0d,a=%b,b=%b,cin=%b,sum=%b,cout=%b",
             $time,a,b,cin,sum,cout);#10;

    a=1010;b=0101;cin=0;
    $monitor("time=%0d,a=%b,b=%b,cin=%b,sum=%b,cout=%b",
             $time,a,b,cin,sum,cout);#10;
    a=1010;b=0101;cin=1;
    $monitor("time=%0d,a=%b,b=%b,cin=%b,sum=%b,cout=%b",
             $time,a,b,cin,sum,cout);#10;

    a=1001;b=0110;cin=0;
    $monitor("time=%0d,a=%b,b=%b,cin=%b,sum=%b,cout=%b",
             $time,a,b,cin,sum,cout);#10;
    a=1001;b=0110;cin=1;
    $monitor("time=%0d,a=%b,b=%b,cin=%b,sum=%b,cout=%b",
             $time,a,b,cin,sum,cout);#10;
            
    $finish;

end


always begin
    #5 clk=~clk;
end


ahead_adder u_ahead_adder(
       .a(a),
       .b(b),
       .cin(cin),
       .sum(sum),
       .cout(cout)
);

endmodule