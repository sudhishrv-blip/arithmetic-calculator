`timescale 1ns/1ps
module tb_bcd_adder;
    parameter n = 4;
    reg  [n-1:0] a, b;
    reg          cin;
    wire [n-1:0] s;
    wire         cf;
    integer i, j, k;
    integer errors;
    reg [n:0]    sum;
    reg [n-1:0]  exp_digit;
    reg          exp_carry;

    bcd_adder g(.s(s), .c(cf), .a(a), .b(b), .cin(cin));

    initial begin
        $dumpfile("bcd_adder.vcd");
        $dumpvars(0, tb_bcd_adder);
        errors = 0;
        for (i = 0; i < 10; i = i + 1)
            for (j = 0; j < 10; j = j + 1)
                for (k = 0; k < 2; k = k + 1) begin
                    a = i; b = j; cin = k;
                    #1;
                    sum       = i + j + k;
                    exp_digit = sum % 10;
                    exp_carry = (sum >= 10);
                    if (s !== exp_digit || cf !== exp_carry) begin
                        $display("FAIL: %0d + %0d + %0d -> carry %b digit %0d (expected carry %b digit %0d)",
                                 a, b, cin, cf, s, exp_carry, exp_digit);
                        errors = errors + 1;
                    end
                end

        if (errors == 0) $display("PASS: all 200 cases correct");
        else             $display("FAILED: %0d errors", errors);
        $finish;
    end
endmodule