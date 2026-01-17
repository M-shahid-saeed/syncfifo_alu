`include "generator.sv"
`include "driver.sv"
`include "monitor.sv"
`include "scoreboard.sv"
`include "coverage.sv"

class environment #(parameter N = 16);
  
  // 1. Saare Components ke handles
  generator #(N)  gen;
  driver    #(N)  driv;
  monitor   #(N)  mon;
  scoreboard #(N) scb;
  coverage   #(N) cov;
  
  // 2. Communication ke liye Mailboxes aur Events
  mailbox gen2driv;
  mailbox mon2scb;
  event gen_done;
  
  // 3. Interface (Virtual)
  virtual fifo_intf #(N) vif;

  // Constructor
  function new(virtual fifo_intf #(N) vif);
    this.vif = vif;
    
    // Mailboxes initialize karein
    gen2driv = new();
    mon2scb  = new();
    
    // Saare components ko "new" (memory allocate) karein
    gen  = new(gen2driv, gen_done);
    driv = new(gen2driv, vif);
    mon  = new(vif, mon2scb);
    scb  = new(mon2scb);
    cov  = new();
  endfunction

  // 4. Test Task: Sab ko parallel chalana
  task test();
    fork
      gen.run();    // Generator shuru
      driv.run();   // Driver pins hila raha hai
      mon.run();    // Monitor data pakar raha hai
      scb.run();    // Scoreboard check kar raha hai
    join_any        // Jaise hi koi ek (Generator) khatam ho, agay barho
  endtask
  
  // 5. Post-Test Task: Coverage sample karna aur finish karna
  task post_test();
    wait(gen_done.triggered);
    $display("[ENV] All Packets Sent! Simulation Completed Shahid King.");
    #100; // Thora intezar taake aakhri packet bhi process ho jaye
    $finish;
  endtask

  // Main Run Task
  task run();
    test();
    post_test();
  endtask

endclass