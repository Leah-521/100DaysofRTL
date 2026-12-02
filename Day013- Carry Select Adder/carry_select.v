module full_adder(
    input wire a,
    input wire b,
    input wire cin,
    output reg sum,
    output reg cout
);

always @(*)begin
    sum = a^b^cin;
    cout = a&b | ((a^b)&cin);
end

endmodule


module mux(
    input wire a,
    input wire b,
    input wire sel,
    output reg y
);

always @(*)begin
    y = sel?b:a;
end

endmodule


module carry_select(
    input wire [3:0] A,
    input wire [3:0] B,
    input wire Carry,
    output reg [3:0] Sum,
    output reg Cout  
);

reg [16:1] w;

full_adder f1(
      .a(A[0]),
      .b(B[0]),
      .cin(1'b0),
      .sum(w[1]),
      .cout(w[2]));
full_adder f2(
      .a(A[1]),
      .b(B[1]),
      .cin(w[2]),
      .sum(w[3]),
      .cout(w[4]));
full_adder f3(
      .a(A[2]),
      .b(B[2]),
      .cin(w[4]),
      .sum(w[5]),
      .cout(w[6]));
full_adder f4(
      .a(A[3]),
      .b(B[3]),
      .cin(w[6]),
      .sum(w[7]),
      .cout(w[8]));

full_adder f5(
      .a(A[0]),
      .b(B[0]),
      .cin(1'b1),
      .sum(w[9]),
      .cout(w[10]));
full_adder f6(
      .a(A[1]),
      .b(B[1]),
      .cin(w[10]),
      .sum(w[11]),
      .cout(w[12]));
full_adder f7(
      .a(A[2]),
      .b(B[2]),
      .cin(w[12]),
      .sum(w[13]),
      .cout(w[14]));
full_adder f8(
      .a(A[3]),
      .b(B[3]),
      .cin(w[14]),
      .sum(w[15]),
      .cout(w[16]));


mux m1(
      .a(w[1]),
      .b(w[9]),
      .sel(Carry),
      .y(Sum[0]));
mux m2(
      .a(w[3]),
      .b(w[11]),
      .sel(Carry),
      .y(Sum[1]));
mux m3(
      .a(w[5]),
      .b(w[13]),
      .sel(Carry),
      .y(Sum[2]));
mux m4(
      .a(w[7]),
      .b(w[15]),
      .sel(Carry),
      .y(Sum[3]));

mux m5(
      .a(w[8]),
      .b(w[16]),
      .sel(carry),
      .y(Cout));


endmodule