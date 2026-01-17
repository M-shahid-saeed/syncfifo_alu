`include "transaction.sv"
class scoreboard;
    mailbox mon2scb;
    transaction tr;
    
    int pkt_count = 0;
    logic [15:0] expected_res;
    logic expected_carry;

    function new(mailbox mon2scb);
        this.mon2scb = mon2scb;
    endfunction

    task run();
        forever begin
            // 1. Monitor se transaction lena
            mon2scb.get(tr);
            pkt_count++;

            // 2. Reference Model: Khud calculation karna check karne ke liye
            case(tr.OP)
                ADD: {expected_carry, expected_res} = tr.A + tr.B;
                SUB: {expected_carry, expected_res} = tr.A - tr.B;
                AND: expected_res = tr.A & tr.B;
                OR:  expected_res = tr.A | tr.B;
                XOR: expected_res = tr.A ^ tr.B;
                SHIFT_LEFT:  expected_res = tr.A << tr.B[3:0];
                SHIFT_RIGHT: expected_res = tr.A >> tr.B[3:0];
                default: expected_res = 0;
            endcase

            // 3. Comparison: ALU ka result vs Hamara expected result
            if (tr.RESULT == expected_res)
                $display("[SCB] Pkt %0d: PASS | OP: %s | A:%0d B:%0d | Res:%0d", 
                          pkt_count, tr.OP.name(), tr.A, tr.B, tr.RESULT);
            else
                $display("[SCB] Pkt %0d: FAIL | OP: %s | Expected:%0d, Got:%0d", 
                          pkt_count, tr.OP.name(), expected_res, tr.RESULT);
        end
    endtask
endclass