// Author: Roman (romanmg00).
// Round control: waits for Start, runs the Bikes and stops them on a Crash
module round_fsm (
    input  logic       clk, rst, s, c, t,   // s Start, c Crash or Match over, t Crash pause over
    output logic       load, run            // load: Bikes held at their starts; run: Bikes move
);

    typedef enum logic [1:0] {s_wait, s_run, s_crash, s_release} state_t; // state names
    state_t nst, st;

    always_ff @(posedge clk) begin
        if(rst)
            st <= s_release;
        else
            st <= nst;
    end

    always_comb begin
        nst = st;
        case(st)
            s_wait: nst = (s)? s_run: s_wait;
            s_run:  nst = (c)? s_crash: s_run;
            s_crash: nst = (t)? s_release: s_crash;
            // A held Start cannot start a new Round.
            s_release: nst = (!s)? s_wait: s_release;
            default: nst = s_release;
        endcase
    end

    assign run = (st == s_run);
    assign load = (st == s_wait || st == s_release);

endmodule
