typedef enum logic [2:0] {
    ADD         = 3'b000,
    SUB         = 3'b001,
    AND         = 3'b010,
    OR          = 3'b011,
    XOR         = 3'b100,
    SHIFT_LEFT  = 3'b101,
    SHIFT_RIGHT = 3'b110
} alu_op_t;

module alu_16bit_fine_gated (
    input  logic [15:0] A, B,
    input  alu_op_t     OP,
    output logic [15:0] RESULT,
    output logic        CARRY,
    output logic        ZERO
);

    // Har unit ke liye alag gated inputs
    logic [15:0] a_add, b_add;
    logic [15:0] a_logic, b_logic;
    logic [15:0] a_shift, b_shift;

    // --- Fine-grained Gating Logic ---
    always_comb begin
        // Adder Gating: Sirf ADD/SUB par activate hoga
        if (OP inside {ADD ,SUB}) begin
            a_add = A;
            b_add = B;
        end else begin
            a_add = 16'b0;
            b_add = 16'b0;
        end

        // Logic Unit Gating: Sirf AND/OR/XOR par activate hoga
        if (OP inside {AND, OR, XOR}) begin
            a_logic = A;
            b_logic = B;
        end else begin
            a_logic = 16'b0;
            b_logic = 16'b0;
        end

        // Shifter Gating: Sirf Shifts par activate hoga
        if (OP  inside{ SHIFT_LEFT, SHIFT_RIGHT}) begin
            a_shift = A;
            b_shift = B;
        end else begin
            a_shift = 16'b0;
            b_shift = 16'b0;
        end
    end

    // --- Execution Units ---
    always_comb begin
        RESULT = 16'b0;
        CARRY  = 1'b0;

        case (OP)
            ADD: {CARRY, RESULT} = a_add + b_add;
            SUB: {CARRY, RESULT} = a_add - b_add;
            
            AND: RESULT = a_logic & b_logic;
            OR:  RESULT = a_logic | b_logic;
            XOR: RESULT = a_logic ^ b_logic;
            
            SHIFT_LEFT:  RESULT = a_shift << b_shift[3:0];
            SHIFT_RIGHT: RESULT = a_shift >> b_shift[3:0];
            
            default: RESULT = 16'b0;
        endcase
    end

    assign ZERO = (RESULT == 16'b0);

endmodule