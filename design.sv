// 8-bit combinational ALU
// op codes:
//  0000 ADD   0001 SUB   0010 AND   0011 OR
//  0100 XOR   0101 NOT A 0110 SHL   0111 SHR
//  1000 INC   1001 DEC   1010 NAND  1011 NOR
//  1100 XNOR  1101 ROL   1110 ROR   1111 PASS B
// Flags: carry (carry out for ADD/INC, borrow for SUB/DEC, shifted-out bit for shifts/rotates),
//        overflow (signed overflow for ADD/SUB/INC/DEC), zero, negative
module alu8 (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire [3:0] op,
    output reg  [7:0] y,
    output reg        carry,
    output reg        overflow,
    output wire       zero,
    output wire       negative
);
    localparam ADD  = 4'b0000, SUB  = 4'b0001, AND_ = 4'b0010, OR_  = 4'b0011,
               XOR_ = 4'b0100, NOT_ = 4'b0101, SHL  = 4'b0110, SHR  = 4'b0111,
               INC  = 4'b1000, DEC  = 4'b1001, NAND = 4'b1010, NOR  = 4'b1011,
               XNOR = 4'b1100, ROL  = 4'b1101, ROR  = 4'b1110, PASS = 4'b1111;

    always @* begin
        y        = 8'h00;
        carry    = 1'b0;
        overflow = 1'b0;
        case (op)
            ADD: begin
                {carry, y} = {1'b0, a} + {1'b0, b};
                overflow   = (a[7] == b[7]) && (y[7] != a[7]);
            end
            SUB: begin
                {carry, y} = {1'b0, a} - {1'b0, b};   // carry = borrow
                overflow   = (a[7] != b[7]) && (y[7] != a[7]);
            end
            AND_: y = a & b;
            OR_:  y = a | b;
            XOR_: y = a ^ b;
            NOT_: y = ~a;
            SHL: begin y = {a[6:0], 1'b0}; carry = a[7]; end
            SHR: begin y = {1'b0, a[7:1]}; carry = a[0]; end
            INC: begin
                {carry, y} = {1'b0, a} + 9'd1;
                overflow   = (a == 8'h7F);
            end
            DEC: begin
                {carry, y} = {1'b0, a} - 9'd1;
                overflow   = (a == 8'h80);
            end
            NAND: y = ~(a & b);
            NOR:  y = ~(a | b);
            XNOR: y = ~(a ^ b);
            ROL: begin y = {a[6:0], a[7]}; carry = a[7]; end
            ROR: begin y = {a[0], a[7:1]}; carry = a[0]; end
            PASS: y = b;
            default: y = 8'h00;
        endcase
    end

    assign zero     = (y == 8'h00);
    assign negative = y[7];
endmodule
