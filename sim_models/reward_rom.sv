// Author: Alan (AIF31).
// Simulation stand-in for the reward_rom ROM IP (Block Memory Generator, 512 x 12), for testbenches only
// Same ports and 2-cycle read latency as the IP. The data is the .mem that build_game_top.tcl
// makes from sprites/reward_neon.coe, given with xsim -testplusarg reward_mem=<file>.
// Real builds create reward_rom from the IP Catalog, so a bench using this does not test the IP.
`timescale 1ns/1ps
module reward_rom (
    input  logic        clka,
    input  logic        ena,          // gates both stages, as in the IP; drawcon ties it to 1
    input  logic [8:0]  addra,        // {image, row, column}: 0 the +1 gem, 1 the +3 star
    output logic [11:0] douta         // RGB444 word, 2 clka cycles after addra
);
    logic [11:0] mem [0:511];
    logic [11:0] word = 12'h000;      // memory latch, first cycle
    logic [11:0] out_reg = 12'h000;   // primitive output register, second cycle
    string path;

    initial begin
        if (!$value$plusargs("reward_mem=%s", path))
            $fatal(1, "reward_rom stand-in: no sprite data; run xsim with -testplusarg reward_mem=<file>.mem");
        $readmemh(path, mem);
        foreach (mem[i])
            if ($isunknown(mem[i])) $fatal(1, "reward_rom stand-in: %s does not fill word %0d", path, i);
    end

    always_ff @(posedge clka) begin
        if (ena) begin
            word    <= mem[addra];
            out_reg <= word;
        end
    end

    assign douta = out_reg;
endmodule
