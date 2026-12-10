// Author: Roman (romanmg00).
// Striped sun of the background: radius 160, centred on the Arena at (640, 432).
module sun_layer (
    input  logic        clk,
    input  logic [10:0] curr_x, curr_y,
    output logic        sun,        // the pixel is inside the sun and not in a stripe
    output logic [11:0] sun_color   // colour of the row
);
    // sun_rows_roman.mem has one 21-bit word per row, from y = 272 to y = 592:
    // {lit, half width [7:0], colour [11:0]}; lit = 0 for a cut row (a stripe).
    logic [20:0] sun_rom [0:320];
    initial $readmemh("sun_rows_roman.mem", sun_rom);

    logic        in_y;      // the row is inside the sun's rows
    logic [8:0]  sun_addr;  // row inside the sun: curr_y - 272
    logic [20:0] sun_word;  // that row's word
    logic        sun_lit;   // 1: the row is drawn, 0: a stripe
    logic [7:0]  sun_hw;    // half width of the row, in px
    logic [11:0] sun_col;   // colour of the row

    assign in_y     = (curr_y >= 11'd272) && (curr_y <= 11'd592);
    assign sun_addr = in_y ? 9'(curr_y - 11'd272) : 9'd0;
    assign sun_word = sun_rom[sun_addr];
    assign sun_lit  = sun_word[20];
    assign sun_hw   = sun_word[19:12];
    assign sun_col  = sun_word[11:0];

    // Worked out once per row, a cycle ahead: curr_y changes only in the blanking.
    logic        sun_on    = 1'b0;   // the row is inside the sun and lit
    logic [10:0] sun_left  = 11'd0;  // first sun pixel of the row: 640 - half width
    logic [10:0] sun_right = 11'd0;  // last sun pixel of the row: 640 + half width

    always_ff @(posedge clk) begin
        sun_on    <= in_y && sun_lit;
        sun_left  <= 11'd640 - {3'b0, sun_hw};
        sun_right <= 11'd640 + {3'b0, sun_hw};
        sun_color <= sun_col;
    end

    // Each pixel only compares curr_x with the row's two ends; both are included.
    assign sun = sun_on && (curr_x >= sun_left) && (curr_x <= sun_right);

endmodule
