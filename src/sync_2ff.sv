// Author: Alan (AIF31).
// Two flip-flop synchronizer for one asynchronous signal
module sync_2ff (
    input  logic clk,
    input  logic rst,
    input  logic async_in,      // a level or toggle; a pulse under one clk period can be missed
    output logic sync_out
);
    (* ASYNC_REG = "TRUE", SHREG_EXTRACT = "NO" *) logic meta = 1'b0, settled = 1'b0;

    always_ff @(posedge clk) begin
        if (rst) begin
            meta    <= 1'b0;
            settled <= 1'b0;
        end else begin
            meta    <= async_in;
            settled <= meta;
        end
    end

    assign sync_out = settled;
endmodule
