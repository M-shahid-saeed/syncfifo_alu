`include "transaction.sv"
`include "generator.sv"
`include "driver.sv"
`include "monitor.sv"
`include "scoreboard.sv"

class environment;
    generator  gen;
    driver     driv;
    monitor    mon;
    scoreboard scb;

    mailbox gen2driv;
    mailbox mon2scb;

    virtual alu_intf vif;

    function new(virtual alu_intf vif);
        this.vif = vif;
        gen2driv = new();
        mon2scb  = new();

        gen  = new(gen2driv);
        driv = new(gen2driv, vif);
        mon  = new(mon2scb,  vif);
        scb  = new(mon2scb);
    endfunction

    // 4. Test Task: Ismein join_any ke baad thora wait lazmi hai
    task test();
        fork
            gen.main();  
            driv.run();  
            mon.run();   
            scb.run();   
        join_any         // Jaise hi generator 500 packets bhej kar rukega...
    endtask

    task post_test();
        // Generator ke 'ended' event ka intezar karein
        wait(gen.ended.triggered);
        
        // Sabse important: Thora extra time dein taake Scoreboard 
        // aakhri packet ko process karke print kar sake
        #100; 
        $display("[ENV] Test Completed. 500 Transactions Processed.");
    endtask

    task run();
        test();
        post_test();
        $finish; // Ab ye scoreboard ke prints ke baad khatam hoga
    endtask

endclass