`timescale 1ns/1ps
module tb_bcd_subtractor;
    reg  [3:0] a, b;
    reg        cin;
    wire [3:0] s;
    wire       c;
    integer i, j, k, errors, diff, exp_mag;
    reg exp_neg;

    bcd_subtractor dut (.s(s), .c(c), .a(a), .b(b), .cin(cin));

    initial begin
        $dumpfile("bcd_subtractor.vcd");
        $dumpvars(0, tb_bcd_subtractor);
        errors = 0;
        for (i = 0; i < 10; i = i + 1)
            for (j = 0; j < 10; j = j + 1)
                for (k = 0; k < 2; k = k + 1)
                    if (!(i == 0 && j == 9 && k == 1)) begin   // magnitude 10 does not fit one digit
                        a = i; b = j; cin = k;
                        #1;
                        diff    = i - j - k;
                        exp_neg = (diff < 0);
                        exp_mag = exp_neg ? -diff : diff;
                        if (s !== exp_mag || c !== exp_neg) begin
                            $display("FAIL: %0d - %0d - %0d -> neg %b mag %0d (expected neg %b mag %0d)",
                                     i, j, k, c, s, exp_neg, exp_mag);
                            errors = errors + 1;
                        end
                    end
        if (errors == 0) $display("PASS: all 199 cases correct");
        else             $display("FAILED: %0d errors", errors);
        $finish;
    end
endmodule