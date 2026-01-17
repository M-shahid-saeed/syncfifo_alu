module sync_fifo #(
    parameter DEPTH = 16,        // Depth parameter (default 16)
    parameter WIDTH = 16         // Fixed at 16 bits
)(
    input  logic             clk,
    input  logic             rst,
    input  logic             write_en,
    input  logic             read_en,
    input  logic [WIDTH-1:0] data_in,
    output logic [WIDTH-1:0] data_out,
    output logic             full,
    output logic             empty
);

    // Internal Memory Array
    logic [WIDTH-1:0] fifo_mem [DEPTH];

    // Pointers and Counter
    // $clog2(DEPTH) automatically calculates the bits needed for the pointer
    logic [$clog2(DEPTH)-1:0] w_ptr; 
    logic [$clog2(DEPTH)-1:0] r_ptr;
    logic [$clog2(DEPTH):0]   count; // One extra bit to track full/empty

    // Full and Empty status logic
    assign full  = (count == DEPTH);
    assign empty = (count == 0);

    // Synchronous Write and Read Logic
    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            w_ptr <= 0;
            r_ptr <= 0;
            count <= 0;
            data_out <= 0;
        end else begin
            // Write Operation
            if (write_en && !full) begin
                fifo_mem[w_ptr] <= data_in;
                w_ptr <= w_ptr + 1;
                count <= count + 1;
            end
            
            // Read Operation
            if (read_en && !empty) begin
                data_out <= fifo_mem[r_ptr];
                r_ptr <= r_ptr + 1;
                count <= (write_en && !full) ? count : count - 1; 
                // Adjust count if both read and write happen simultaneously
            end
            
            // Simultaneous Write and Read adjustment for count
            if (write_en && !full && read_en && !empty) begin
                count <= count; // Count stays same
            end
        end
    end

endmodule