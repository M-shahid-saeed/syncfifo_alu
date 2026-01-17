`include "alu_intf.sv"
`include "environment.sv"

module tb_top;

    // 1. Interface ka instance
    alu_intf pif();

    // 2. Design Under Test (DUT) ko connect karna
    alu_16bit_fine_gated dut (
        .A      (pif.A),
        .B      (pif.B),
        .OP     (pif.OP),
        .RESULT (pif.RESULT),
        .CARRY  (pif.CARRY),
        .ZERO   (pif.ZERO)
    );

    // 3. Environment ka object
    environment env;

    initial begin
        // Environment create karna aur interface pass karna
        env = new(pif);
        
        // Test run karna
        env.run();
    end

    // Waveform dekhne ke liye (Optional: Modelsim/Questasim ke liye)
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_top);
    end

endmodule