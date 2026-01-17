import alu_pkg::*;

interface alu_intf;
    // Inputs
    logic [15:0] A;
    logic [15:0] B;
    alu_op_t     OP; // Ab compiler ko 'alu_op_t' mil jayega

    // Outputs
    logic [15:0] RESULT;
    logic        CARRY;
    logic        ZERO;

    // Modports
    modport DRV (output A, B, OP, input RESULT, CARRY, ZERO);
    modport MON (input A, B, OP, RESULT, CARRY, ZERO);

endinterface