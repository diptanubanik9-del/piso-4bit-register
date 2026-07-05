module piso_4bit (
    input  wire       clk,      // Clock signal
    input  wire       rst_n,    // Asynchronous active-low reset
    input  wire       load,     // 1 = Parallel Load, 0 = Shift Out
    input  wire [3:0] d,        // 4-bit Parallel data input
    output wire       ser_out   // Serial data output bit
);

    reg [3:0] shift_reg;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            shift_reg <= 4'b0000;
        end else begin
            if (load) begin
                shift_reg <= d;         // Parallel Load
            end else begin
                shift_reg <= {shift_reg[2:0], 1'b0}; // Shift Left, fill with 0
            end
        end
    end

    // Always output the Most Significant Bit (MSB) serially
    assign ser_out = shift_reg[3];

endmodule
