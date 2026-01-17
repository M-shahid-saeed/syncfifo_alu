`include "transaction.sv"

class coverage #(parameter N = 16);
  transaction #(N) tr;

  // 1. Covergroup define karna (Ye batata hai ke kya kya monitor karna hai)
  covergroup fifo_cg;
    
    // Data_in ke liye bins (Check karega ke different values aai ya nahi)
    cp_data: coverpoint tr.data_in {
      bins low    = { [0 : (2**N/4)-1] };        // Shuruati range
      bins mid    = { [2**N/4 : (2**N/2)-1] };   // Darmiyani range
      bins high   = { [2**N/2 : (2**N)-1] };     // Upper range
    }

    // Write aur Read enables ke combinations (Cross coverage)
    cp_write: coverpoint tr.write_en;
    cp_read:  coverpoint tr.read_en;

    // Industry Trick: Cross Coverage (Dono ka sath mein hona)
    cross_wr_rd: cross cp_write, cp_read;

    // FIFO Status Check (Sab se zaroori!)
    cp_full:  coverpoint tr.full {
      bins is_full  = {1};
      bins not_full = {0};
    }
    cp_empty: coverpoint tr.empty {
      bins is_empty  = {1};
      bins not_empty = {0};
    }

  endgroup

  // Constructor
  function new();
    fifo_cg = new(); // Covergroup initialize karna
  endfunction

  // Task: Jo har transaction par coverage sample karega
  function void sample(transaction #(N) t);
    this.tr = t;
    fifo_cg.sample(); // Asli sampling yahan hoti hai
  endfunction

endclass