`include "transaction.sv"

class monitor;
    transaction tr;
    mailbox mon2scb;
    virtual alu_intf.MON vif;

    function new(mailbox mon2scb, virtual alu_intf.MON vif);
        this.mon2scb = mon2scb;
        this.vif = vif;
    endfunction

    task run();
        $display("[MON] Monitor started...");
        
        forever begin
            // DRIVER #10 par data bhejta hai, hum #15 par sample karenge 
            // taake ALU ka RESULT stable ho chuka ho.
            #15; 

            tr = new();
            
            // Interface se data capture karna
            tr.A      = vif.A;
            tr.B      = vif.B;
            tr.OP     = vif.OP;
            tr.RESULT = vif.RESULT; 
            tr.CARRY  = vif.CARRY;  
            tr.ZERO   = vif.ZERO;   

            // Scoreboard ko bhej dena
            mon2scb.put(tr);
            
            $display("[MON] Captured: A=%0d, B=%0d, OP=%s, RES=%0d", tr.A, tr.B, tr.OP.name(), tr.RESULT);
        end
    endtask
endclass