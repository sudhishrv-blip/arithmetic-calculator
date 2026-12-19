`timescale 1ns/1ps
module tb_adder4;
    parameter n = 4;
    reg [n-1:0] a, b;
    reg cin;
    wire [n-1:0] s;
    wire cf;
    integer i, j, k;
    integer errors;
    reg [n:0] sum;

    adder4 g(.s(s), .c(cf), .a(a), .b(b), .cin(cin));

    initial begin
        $dumpfile("adder4.vcd");
        $dumpvars(0, tb_adder4);
        errors = 0;
        for (i = 0; i < 2**n; i = i + 1)
            for (j = 0; j < 2**n; j = j + 1)
                for (k = 0; k < 2; k = k + 1) begin
                    a = i; b = j; cin = k;
                    #1;
                    sum = i + j + k;
                    if ({cf, s} !== sum) begin
                        $display("FAIL: %0d + %0d + %0d = %0d (sum %0d)",
                                 a, b, cin, {cf, s}, sum);
                        errors = errors + 1;
                    end
                end

        if (errors == 0) $display("PASS: all %0d cases correct", 2**(2*n+1));
        else             $display("FAILED: %0d errors", errors);
        $finish;
    end
endmodule