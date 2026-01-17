`include "transaction.sv"

class driver #(parameter N = 16); 
  
  transaction #(N) tr;
  mailbox gen2driv;
  
  // Interface connection (FIFO ke liye)
  virtual fifo_intf #(N) vif; 

  function new(mailbox gen2driv, virtual fifo_intf #(N) vif);
    this.gen2driv = gen2driv;
    this.vif = vif;
  endfunction

  // Task to drive the signals
  task run();
    // --- Step 1: Initial Reset ---
    vif.rst      <= 1'b1;
    vif.write_en <= 1'b0;
    vif.read_en  <= 1'b0;
    vif.data_in  <= 0;
    
    repeat(5) @(posedge vif.clk);
    
    vif.rst <= 1'b0; // Reset khatam
    $display("[DRV] FIFO Reset Released. System Ready!");

    // --- Step 2: Driving Data ---
    forever begin
      gen2driv.get(tr); // Mailbox se packet uthaya
      
      @(posedge vif.clk); // Clock ke edge ka intezar
      
      // Interface pins par data bhejna
      vif.write_en <= tr.write_en;
      vif.read_en  <= tr.read_en;
      vif.data_in  <= tr.data_in;
      
    

      $display("[DRV] Driven: WR=%b, RD=%b, Din=%0h", tr.write_en, tr.read_en, tr.data_in);
    end
  endtask
endclass