`timescale 1ns/1ps
module tb_comp9;
    parameter n = 4;
    reg  [n-1:0] a,out;
    wire [n-1:0] s;
    integer i;
    integer errors;

    comp9 g(.out(s),.in(a));

    initial begin
        $dumpfile("comp9.vcd");
        $dumpvars(0, tb_comp9);
        errors = 0;
        for (i = 0; i < 10; i = i + 1)begin
                    a = i;
                    #1;
                    out= 9-i;
                    if (s != out) begin
                        $display("FAIL: %0d -> %0d (expected %0d)",
                                 a, s,out);
                        errors = errors + 1;
                    end
                end

        if (errors == 0) $display("PASS: all cases correct");
        else             $display("FAILED: %0d errors", errors);
        $finish;
    end
endmodule