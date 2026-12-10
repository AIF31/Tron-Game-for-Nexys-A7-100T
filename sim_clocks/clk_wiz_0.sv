// Author: Alan (AIF31).
// Simulation stand-in for the pixel-clock Wizard, for testbenches only: an ideal 83.456 MHz clock
// Real builds use the Vivado-generated IP, so a bench using this does not test the Wizard.
`timescale 1ns/1ps
module clk_wiz_0 (input logic clk_in1, output logic clk_out1);
    logic clk = 1'b0;
    always #5.991 clk = ~clk;
    assign clk_out1 = clk;
endmodule
