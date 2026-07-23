`timescale 1ns/1ps
module tb_dadda_8x8;
    reg  [7:0] a, b;
    wire [15:0] p;
    integer i, j, errors;

    dadda_multiplier_8x8 dut (.a(a), .b(b), .p(p));

    initial begin
        errors = 0;
        for (i = 0; i < 256; i = i + 1) begin
            for (j = 0; j < 256; j = j + 1) begin
                a = i; b = j;
                #1;
                if (p !== (i * j)) begin
                    errors = errors + 1;
                    if (errors < 10)
                        $display("MISMATCH a=%0d b=%0d got=%0d expected=%0d", a, b, p, i*j);
                end
            end
        end
        if (errors == 0)
            $display("ALL 65536 CASES PASSED");
        else
            $display("TOTAL ERRORS: %0d / 65536", errors);
        $finish;
    end
endmodule
