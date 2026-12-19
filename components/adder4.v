module fulladder(c,s,a,b,cin);
output c,s;
input a,b,cin;
wire a1,a2,a3;
xor g1(a1,a,b);
xor g2(s,a1,cin);
and g3(a2,a,b);
and g4(a3,a1,cin);
or g5(c,a2,a3);
endmodule
module adder4(c,s,a,b,cin);
input [3:0]a,b;
input cin;
output c;
output [3:0]s;
wire [4:0]z;
assign z[0]=cin;
assign c=z[4];
genvar i;
generate
    for (i=0;i<4;i=i+1) begin
        fulladder g(.c(z[i+1]),.s(s[i]),.a(a[i]),.b(b[i]),.cin(z[i]));
    end
endgenerate
endmodule
