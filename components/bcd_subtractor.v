//9's complement
module comp9(
    output [3:0]out,
    input [3:0]in
);
wire [3:0]b,c;
genvar i;
generate
    for (i=0;i<4;i=i+1) begin
        not g(b[i],in[i]);
    end
endgenerate
adder_b0 g1(.c(c[0]),.s(out[0]),.a(b[0]),.cin(1'b0));
adder_b1 g2(.c(c[1]),.s(out[1]),.a(b[1]),.cin(c[0]));
adder_b0 g3(.c(c[2]),.s(out[2]),.a(b[2]),.cin(c[1]));
adder_b1 g4(.c(c[3]),.s(out[3]),.a(b[3]),.cin(c[2]));
endmodule
//carry-in fuctions as borrow
//carry-out functions as sign-bit, high is negative
module bcd_subtractor(
    output [3:0]s,
    output c,
    input [3:0]a,b,
    input cin
);
wire [3:0]a1,s1,s2,s3,crry;
comp9 g1(.out(a1),.in(a));
bcd_adder g2(.c(c),.s(s1),.a(a1),.b(b),.cin(cin));
comp9 g3(.out(s2),.in(s1));
adder_b1 g4(.c(crry[0]),.s(s3[0]),.a(s1[0]),.cin(1'b0));
adder_b0 g5(.c(crry[1]),.s(s3[1]),.a(s1[1]),.cin(crry[0]));
adder_b0 g6(.c(crry[2]),.s(s3[2]),.a(s1[2]),.cin(crry[1]));
adder_b0 g7(.c(crry[3]),.s(s3[3]),.a(s1[3]),.cin(crry[2]));
genvar i;
generate
    for(i=0;i<4;i=i+1)begin
        to_mux g8(.out(s[i]),.in({s3[i],s2[i]}),.sel(c));
    end
endgenerate
endmodule