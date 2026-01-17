`include "transaction.sv"

class monitor #(parameter N = 16);
  
  virtual fifo_intf #(N) vif; // Interface connection
  mailbox mon2scb;          // Scoreboard ko bhejney ke liye
  transaction #(N) tr;

  function new(virtual fifo_intf #(N) vif, mailbox mon2scb);
    this.vif = vif;
    this.mon2scb = mon2scb;
  endfunction

  task run();
    forever begin
      // 1. Clock edge ka intezar taake stable data mile
      @(posedge vif.clk);
      
      // 2. Industry Trick: Thora sa delay (#1) taake 
      // design ke update hone ke baad values sample hon (Race condition se bachne ke liye)
      #1; 

      tr = new();
      
      // 3. INTERFACE pins se data utha kar TRANSACTION class mein dalna
      tr.write_en = vif.write_en;
      tr.read_en  = vif.read_en;
      tr.data_in  = vif.data_in;
      tr.rst      = vif.rst;
      
      // Output pins sample karna
      tr.data_out = vif.data_out;
      tr.full     = vif.full;
      tr.empty    = vif.empty;

      // 4. Scoreboard ko bhej dena
      mon2scb.put(tr);
      
      // Display for debugging
      tr.display("MONITOR");
    end
  endtask
endclass