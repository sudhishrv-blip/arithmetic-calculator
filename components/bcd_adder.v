module adder_b0(
    output s,c,
    input a,cin
);
xor g1(s,a,cin);
and g2(c,a,cin);
endmodule

module adder_b1(
output s,c,
input a,cin
);
xnor g1(s,a,cin);
or g2(c,a,cin);
endmodule

module six_adder (
    output [3:0]s,
    output c,
    input [3:0]a,
    input cin
);
wire [3:0]crry;
adder_b0 g1(.s(s[0]),.c(crry[0]),.a(a[0]),.cin(1'b0));
adder_b1 g2(.s(s[1]),.c(crry[1]),.a(a[1]),.cin(crry[0]));
adder_b1 g3(.s(s[2]),.c(crry[2]),.a(a[2]),.cin(crry[1]));
adder_b0 g4(.s(s[3]),.c(crry[3]),.a(a[3]),.cin(crry[2]));
or (c,crry[3],cin);

endmodule

//2:1 mux
module to_mux(
    output out,
    input sel,
    input [1:0]in
);
assign out= in[sel];
endmodule

module bcd_adder(
    output [3:0]s,
    output c,
    input [3:0]a,b,
    input cin
);
wire [3:0]s1,s2;
wire c1,c2;
adder4 g1(.c(c1),.s(s1),.a(a),.b(b),.cin(cin));
six_adder g2(.s(s2),.c(c2),.a(s1),.cin(c1));
genvar i;
generate
    for(i=0;i<4;i=i+1)begin
        to_mux g(.out(s[i]),.sel(c2),.in({s2[i],s1[i]}));
        end
endgenerate
to_mux g6(.out(c),.sel(c2),.in({c2,c1}));
endmodule