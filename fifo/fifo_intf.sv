interface fifo_intf #(parameter N = 16) (input logic clk);
  
  // --- YAHAN MISSING THAY SIGNALS ---
  logic [N-1:0] data_in;  // Ye zaroori hai!
  logic [N-1:0] data_out; // Ye bhi zaroori hai!
  
  logic         rst;
  logic         write_en;
  logic         read_en;
  logic         full;
  logic         empty;

  // ---------------------------------------------------------
  // ASSERTIONS SECTION (Wahi rahegi jo aapne likhi thi)
  // ---------------------------------------------------------

  property p_full_no_write;
    @(posedge clk) disable iff (rst)
    full |-> !write_en;
  endproperty
  
  a_full_no_write: assert property (p_full_no_write) 
                   else $error("[ASSERT] FIFO Full hai phir bhi Write kiya gaya!");

  property p_empty_no_read;
    @(posedge clk) disable iff (rst)
    empty |-> !read_en;
  endproperty

  a_empty_no_read: assert property (p_empty_no_read)
                   else $error("[ASSERT] FIFO Empty hai phir bhi Read kiya gaya!");

  property p_reset_state;
    @(posedge clk) rst |=> (!full && empty);
  endproperty

  a_reset_state: assert property (p_reset_state)
                 else $error("[ASSERT] Reset ke baad FIFO sahi state mein nahi hai!");

endinterface