`include "transaction.sv"
class driver;
    // Transaction object aur Mailbox
    transaction tr;
    mailbox gen2driv;
    
    // Virtual Interface (Pins ko control karne ke liye)
    virtual alu_intf.DRV vif;
    // Constructor
    function new(mailbox gen2driv, virtual alu_intf.DRV vif);
        this.gen2driv = gen2driv;
        this.vif = vif;
    endfunction

    // Task: Run
    task run();
        $display("[DRV] Driver started...");
        
        // Initial state
        vif.A <= 0; 
        vif.B <= 0; 
        vif.OP <= ADD;

        // Reset phase (Agar ALU clocked hota toh yahan reset logic aata)
        #10; 

        forever begin
            // 1. Mailbox se transaction lena
            gen2driv.get(tr);
            
            // 2. Drive Inputs to Virtual Interface
            // Non-blocking assignments use ki hain
            vif.A  <= tr.A;
            vif.B  <= tr.B;
            vif.OP <= tr.OP;

            // 3. Wait for combinational settling
            // ALU foran result deta hai isliye chota delay kaafi hai
            #10;
            
            $display("[DRV] Applied: OP=%s, A=%0d, B=%0d", tr.OP.name(), tr.A, tr.B);
        end
    endtask
endclass