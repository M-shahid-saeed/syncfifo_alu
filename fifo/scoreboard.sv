`include "transaction.sv"

class scoreboard #(parameter N = 16);
  mailbox mon2scb;
  transaction #(N) tr;

  // Industry Trick: Software Queue jo asli FIFO ki tarah behave karegi
  bit [N-1:0] scb_fifo[$]; 
  bit [N-1:0] expected_val;

  function new(mailbox mon2scb);
    this.mon2scb = mon2scb;
  endfunction

  task run();
    forever begin
      mon2scb.get(tr); // Monitor se data liya

      // 1. Reset Logic
      if (tr.rst) begin
        scb_fifo.delete();
        $display("[SCB] Reset Detected. Queue Cleared.");
      end 

      // 2. Write Logic: Agar write_en hai aur FIFO full nahi tha
      else if (tr.write_en && !tr.full) begin
        scb_fifo.push_back(tr.data_in);
        $display("[SCB] Data Written to Model: %h", tr.data_in);
      end

      // 3. Read Logic: Agar read_en hai aur FIFO empty nahi tha
      if (tr.read_en && !tr.empty) begin
        if (scb_fifo.size() > 0) begin
          expected_val = scb_fifo.pop_front(); // First-In First-Out logic

          if (tr.data_out === expected_val)
            $display("[SCB] PASS! RTL_Out:%h | Exp_Out:%h", tr.data_out, expected_val);
          else
            $error("[SCB] FAIL! RTL_Out:%h | Exp_Out:%h", tr.data_out, expected_val);
        end
      end
    end
  endtask
endclass