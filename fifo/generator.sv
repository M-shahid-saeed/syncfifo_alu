`include "transaction.sv"

class generator #(parameter N = 16);
  transaction #(N) tr;
  mailbox gen2driv; // Transaction bhejne ke liye pipeline
  event done;       // Test khatam hone ka ishara

  function new(mailbox gen2driv, event done);
    this.gen2driv = gen2driv;
    this.done = done;
  endfunction

  task run();
    // Industry Trick: Packets ki tadaad ko hum variable bhi rakh sakte hain
    for(int i=0; i<500; i++) begin
      tr = new();
      
      // Industry Method: randomize() function constraints ko follow karta hai
      if(!tr.randomize()) begin
        $fatal("[GENERATOR] Randomization failed at packet %0d", i);
      end
      
      // Data bhejte waqt reset ko 0 rakhna zaroori hai (shuruati reset ke baad)
      tr.rst = 0; 
      
      gen2driv.put(tr);
      
      $display("[GENERATOR] Packet %0d sent | WR=%b, RD=%b, Data=%0h", 
                i, tr.write_en, tr.read_en, tr.data_in);
    end

    // Jab saare packets khatam ho jayein
    ->done;
    $display("Kamaal kar diya Shahid King! FIFO ke 100 packets bhej diye.");
  endtask 
endclass