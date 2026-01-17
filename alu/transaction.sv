`ifndef TRANSACTION_SV
`define TRANSACTION_SV

import alu_pkg::*;
class transaction;
    // Rand variables
    randc logic [15:0] A;
    randc logic [15:0] B;
    rand  alu_op_t     OP;

    // Outputs for Scoreboard
    logic [15:0] RESULT;
    logic        CARRY;
    logic        ZERO;

    // --- Constraints ---

    // 1. Shifter Constraint
    constraint shift_limit {
        if (OP == SHIFT_LEFT || OP == SHIFT_RIGHT) {
            B >= 0;
            B <= 15;
        }
    }

    // 2. No Zero Operands
    constraint no_zero_operands {
        A > 0;
        B > 0;
    }

    // 3. Distribution Constraint (Syntax Fixed)
    constraint op_distribution {
        OP dist {
            ADD         := 40,
            SUB         := 20,
            [AND:SHIFT_RIGHT] :/ 40  // Range mein sirf ek colon ':' aata hai
        };
    }

    // Display function
    function void display(string name);
        $display("[%s] OP=%s, A=%0d, B=%0d", name, OP.name(), A, B);
    endfunction
endclass

`endif