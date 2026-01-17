`timescale 1ns/1ps
import alu_pkg::*; // Package import karna zaroori hai

module tb_alu_normal;

    // 1. Signals declare karein
    logic [15:0] A, B;
    alu_op_t     OP;
    logic [15:0] RESULT;
    logic        CARRY;
    logic        ZERO;

    // 2. Unit Under Test (UUT) ko instantiate karein
    alu_16bit_fine_gated dut (
        .A(A),
        .B(B),
        .OP(OP),
        .RESULT(RESULT),
        .CARRY(CARRY),
        .ZERO(ZERO)
    );

    // 3. Stimulus Generation
    initial begin
        // Waveform files (agar GTKWave ya Modelsim use kar rahe hain)
        $dumpfile("alu_test.vcd");
        $dumpvars(0, tb_alu_normal);

        $display("-------------------------------------------");
        $display("TIME | OP | A | B | RESULT | C | Z");
        $display("-------------------------------------------");

        // Test Case 1: Addition
        A = 16'd10; B = 16'd20; OP = ADD;
        #10;
        check_result(16'd30);

        // Test Case 2: Subtraction
        A = 16'd50; B = 16'd20; OP = SUB;
        #10;
        check_result(16'd30);

        // Test Case 3: Logical AND
        A = 16'hAAAA; B = 16'h5555; OP = AND;
        #10;
        check_result(16'h0000);

        // Test Case 4: Logical OR
        A = 16'hF0F0; B = 16'h0F0F; OP = OR;
        #10;
        check_result(16'hFFFF);

        // Test Case 5: Shift Left (B[3:0] use hoga)
        A = 16'd1; B = 16'd4; OP = SHIFT_LEFT;
        #10;
        check_result(16'd16);

        // Test Case 6: Shift Right
        A = 16'd32; B = 16'd2; OP = SHIFT_RIGHT;
        #10;
        check_result(16'd8);

        $display("-------------------------------------------");
        $display("All basic tests completed!");
        $finish;
    end

    // 4. Chota sa function result display karne ke liye
    task check_result(input [15:0] expected);
        $display("%0t | %s | %d | %d | %d | %b | %b", 
                  $time, OP.name(), A, B, RESULT, CARRY, ZERO);
        if (RESULT !== expected)
            $display("ERROR: Expected %d, Got %d", expected, RESULT);
    endtask

endmodule