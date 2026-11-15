`timescale 1ns/1ps
// Self-checking testbench: exhaustive over all a, b, op (16 * 65536 cases)
module tb_alu8;
    reg  [7:0] a, b;
    reg  [3:0] op;
    wire [7:0] y;
    wire       carry, overflow, zero, negative;

    alu8 dut (.a(a), .b(b), .op(op), .y(y), .carry(carry),
              .overflow(overflow), .zero(zero), .negative(negative));

    integer ia, ib, iop;
    integer errors, checks;
    integer sa, sb, full;
    reg [7:0] exp_y;
    reg       exp_c, exp_v;

    // Reference model (written with integer arithmetic, independent of the DUT)
    task compute_expected;
        begin
            sa = (a > 127) ? a - 256 : a;
            sb = (b > 127) ? b - 256 : b;
            exp_c = 0; exp_v = 0; exp_y = 0;
            case (op)
                4'b0000: begin full = a + b; exp_y = full % 256; exp_c = (full > 255);
                               exp_v = ((sa + sb) > 127) || ((sa + sb) < -128); end
                4'b0001: begin full = a - b; exp_y = (full + 256) % 256; exp_c = (a < b);
                               exp_v = ((sa - sb) > 127) || ((sa - sb) < -128); end
                4'b0010: exp_y = a & b;
                4'b0011: exp_y = a | b;
                4'b0100: exp_y = a ^ b;
                4'b0101: exp_y = ~a;
                4'b0110: begin exp_y = (a * 2) % 256; exp_c = (a >= 128); end
                4'b0111: begin exp_y = a / 2;         exp_c = (a % 2); end
                4'b1000: begin exp_y = (a + 1) % 256; exp_c = (a == 255);
                               exp_v = ((sa + 1) > 127); end
                4'b1001: begin exp_y = (a + 255) % 256; exp_c = (a == 0);
                               exp_v = ((sa - 1) < -128); end
                4'b1010: exp_y = ~(a & b);
                4'b1011: exp_y = ~(a | b);
                4'b1100: exp_y = ~(a ^ b);
                4'b1101: begin exp_y = ((a * 2) % 256) | (a / 128); exp_c = (a >= 128); end
                4'b1110: begin exp_y = (a / 2) | ((a % 2) * 128);   exp_c = (a % 2); end
                4'b1111: exp_y = b;
            endcase
        end
    endtask

    task check;
        begin
            compute_expected;
            checks = checks + 1;
            if (y !== exp_y || carry !== exp_c || overflow !== exp_v ||
                zero !== (exp_y == 0) || negative !== exp_y[7]) begin
                errors = errors + 1;
                if (errors <= 20)
                    $display("FAIL op=%b a=%h b=%h | y=%h c=%b v=%b z=%b n=%b | exp y=%h c=%b v=%b",
                             op, a, b, y, carry, overflow, zero, negative, exp_y, exp_c, exp_v);
            end
        end
    endtask

    initial begin
        $dumpfile("alu8.vcd");
        $dumpvars(0, tb_alu8);
        errors = 0; checks = 0;

        for (iop = 0; iop < 16; iop = iop + 1)
            for (ia = 0; ia < 256; ia = ia + 1)
                for (ib = 0; ib < 256; ib = ib + 1) begin
                    op = iop; a = ia; b = ib;
                    #1;
                    check;
                end

        $display("--------------------------------------------");
        $display("Checks run: %0d   Errors: %0d", checks, errors);
        if (errors == 0) $display("*** ALL TESTS PASSED ***");
        else             $display("*** TESTS FAILED ***");
        $finish;
    end
endmodule
