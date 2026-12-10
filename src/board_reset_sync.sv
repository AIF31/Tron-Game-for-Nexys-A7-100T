// Author: Alan (AIF31).
// Brings the board's reset request into one clock domain
module board_reset_sync (
    input  logic clk,
    input  logic async_reset,
    output logic rst
);
    (* ASYNC_REG = "TRUE", SHREG_EXTRACT = "NO" *) logic meta = 1'b1, settled = 1'b1;   // in reset after configuration

    always_ff @(posedge clk) begin
        meta    <= async_reset;
        settled <= meta;
    end

    assign rst = settled;
endmodule
