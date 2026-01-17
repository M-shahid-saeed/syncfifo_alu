`include "fifo_intf.sv"        // Interface file
`include "environment.sv"      // Environment file

module tb_top;
  // 1. Parameters
  parameter N = 16;
  
  // 2. Clock aur Reset Signals
  bit clk;
  bit rst;

  // Clock Generation (10ns period - 100MHz)
  always #5 clk = ~clk;

  // 3. Interface Instance
  fifo_intf #(N) intf(clk);

  // 4. DUT (Design Under Test) Connection
  // Yahan aap apne FIFO module ka naam likhenge (e.g., fifo_rtl)
  sync_fifo #(N) DUT (
    .clk(intf.clk),
    .rst(intf.rst),
    .write_en(intf.write_en),
    .read_en(intf.read_en),
    .data_in(intf.data_in),
    .data_out(intf.data_out),
    .full(intf.full),
    .empty(intf.empty)
  );

  // 5. Environment Handle
  environment #(N) env;

  // 6. Test execution
  initial begin
    // Environment ko interface ka pata dena
    env = new(intf);
    
    // Simulation shuru
    $display("[TOP] Simulation Started Shahid King! Chalo shuru karte hain...");
    
    env.run(); // Ye Generator, Driver, Monitor sab ko chala dega
    
    // Simulation finish (Waise to env.run mein $finish hai, par safety ke liye)
    #100;
    $finish;
  end

  // 7. Waveform Generation (Optional - for GTKWave or Verdi)
  initial begin
    $dumpfile("fifo_test.vcd");
    $dumpvars(0, tb_top);
  end

endmodule