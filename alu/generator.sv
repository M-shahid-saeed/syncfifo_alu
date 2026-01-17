`include "transaction.sv"

class generator;
    
    // Yahan 'alu_transaction' ki jagah sirf 'transaction' likhen
    transaction tr; 
    
    mailbox gen2drv;    
    event ended;        

    // Constructor
    function new(mailbox gen2drv);
        this.gen2drv = gen2drv;
    endfunction
    
    // Main Task
    task main();
        for (int i = 0; i < 500; i++) begin
            tr = new(); // Ab compiler ko pata hai ke 'tr' ek transaction class hai
            
            if (!tr.randomize()) 
                $fatal("Gen: Randomization fail ho gayi!");
            
            gen2drv.put(tr);
            
            $display("[GEN] Transaction No: %0d", i+1);
            tr.display("GEN"); // Transaction ke display function ko call karna behtar hai
        end
        
        -> ended;
    endtask
    
endclass