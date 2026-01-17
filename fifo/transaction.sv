`ifndef TRANSACTION_SV
`define TRANSACTION_SV

class transaction #(parameter N = 16);
  
  randc bit [N-1:0] data_in;
  rand bit         write_en;
  rand bit         read_en;
  
  // Non-rand variables
  bit              rst;
  bit [N-1:0]      data_out;
  bit              full;
  bit              empty;

  // Purane distributions (Weights)
  constraint wr_dist { 
      write_en dist { 1 := 65, 0 := 35 }; 
  }
    
  constraint rd_dist { 
      read_en  dist { 1 := 87, 0 := 13 }; 
  }

  // --- NEW CONSTRAINT ADDED HERE ---
  // Ye make sure karega ke ya to Write ho, ya Read ho, ya koi na ho.
  // Dono saath mein nahi honge.
  constraint one_op_at_a_time {
      !(write_en && read_en);
  }
  // ---------------------------------

  function void display(string name);
    $display("[%s] Reset=%b | WR=%b, RD=%b | Data_In=%0h, Data_Out=%0h | Full=%b, Empty=%b", 
              name, rst, write_en, read_en, data_in, data_out, full, empty);
  endfunction

endclass

`endif