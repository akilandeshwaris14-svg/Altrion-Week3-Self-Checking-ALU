
module testbench;

reg [3:0] a, b;
reg [2:0] opcode;

wire [3:0] result;
wire zero, carry, overflow;

reg [3:0] expected_result;
reg expected_zero, expected_carry, expected_overflow;
reg [4:0] temp;

integer i, j, k;
integer errors;
integer total_tests;

alu DUT (
    .a(a),
    .b(b),
    .opcode(opcode),
    .result(result),
    .zero(zero),
    .carry(carry),
    .overflow(overflow)
);

initial begin

    $dumpfile("dump.vcd");
    $dumpvars(0, testbench);

    errors = 0;
    total_tests = 0;

    for (i = 0; i < 16; i = i + 1) begin
        for (j = 0; j < 16; j = j + 1) begin
            for (k = 0; k < 8; k = k + 1) begin

                a = i;
                b = j;
                opcode = k;

                expected_result = 4'b0000;
                expected_carry = 1'b0;
                expected_overflow = 1'b0;
                temp = 5'b00000;

                // Reference model
                case (opcode)

                    3'b000: begin
                        temp = {1'b0,a} + {1'b0,b};
                        expected_result = temp[3:0];
                        expected_carry = temp[4];
                        expected_overflow =
                        (~(a[3] ^ b[3])) &
                        (expected_result[3] ^ a[3]);
                    end

                    3'b001: begin
                        temp = {1'b0,a} + {1'b0,~b} + 5'b00001;
                        expected_result = temp[3:0];
                        expected_carry = temp[4];
                        expected_overflow =
                        (a[3] ^ b[3]) &
                        (expected_result[3] ^ a[3]);
                    end

                    3'b010:
                        expected_result = a & b;

                    3'b011:
                        expected_result = a | b;

                    3'b100:
                        expected_result = a ^ b;

                    3'b101: begin
                        expected_result = a << 1;
                        expected_carry = a[3];
                    end

                    3'b110: begin
                        expected_result = a >> 1;
                        expected_carry = a[0];
                    end

                    3'b111:
                        expected_result = 4'b0000;

                endcase

                expected_zero =
                (expected_result == 4'b0000);

                #10;

                total_tests = total_tests + 1;

                if ((result !== expected_result) ||
                    (zero !== expected_zero) ||
                    (carry !== expected_carry) ||
                    (overflow !== expected_overflow)) begin

                    errors = errors + 1;

                    $display(
                    "FAIL A=%d B=%d OP=%b RESULT=%b EXPECTED=%b",
                    a, b, opcode, result, expected_result
                    );

                    $display(
                    "FLAGS ACTUAL Z=%b C=%b V=%b EXPECTED Z=%b C=%b V=%b",
                    zero, carry, overflow,
                    expected_zero, expected_carry, expected_overflow
                    );

                end

            end
        end
    end

    $display("==============================");
    $display("TOTAL TESTS = %d", total_tests);
    $display("ERRORS      = %d", errors);

    if (errors == 0)
        $display("FINAL RESULT: ALL TESTS PASSED!");
    else
        $display("FINAL RESULT: TEST FAILED!");

    $display("==============================");

    $finish;

end

endmodule
