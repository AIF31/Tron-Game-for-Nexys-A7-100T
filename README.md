# Two-Player Tron for the Nexys A7-100T

Alan Iván Flores Juárez, with Roman Mandujano González. Nexys A7-100T (`xc7a100tcsg324-1`), 1280 × 800 VGA at 60 Hz.

The first line of each `.sv` file gives its author and co-author; the second says what it does.

## Folders

| Path | Contents |
|---|---|
| `src/` | The 27 design files, one module each. `game_top` is the top module. |
| `testbenches/` | The testbenches. `game_top_tb` runs the whole design in 12 scenarios (`+scenario=<name>`). |
| `sim_models/`, `sim_clocks/` | Simulation stand-ins for the sprite ROMs and the Clocking Wizard, used only by the testbenches. |
| `constraints/` | `game_top.xdc` (pins) and `game_top_timing.xdc` (clocks and clock-crossing constraints). |
| `ip/` | IP settings: `clk_wiz_0` (pixel clock, 83.456 MHz) and the `bike_rom` and `reward_rom` Block Memory Generator ROMs. |
| `sprites/` | Sprite and memory files: `bike_synth.coe`, `reward_neon.coe`, `hud_icons.mem`, `sun_rows_roman.mem`. |
| `tools/sun_table.py` | Makes the sun table: `python3 tools/sun_table.py sprites/sun_rows_roman.mem`. |
| `web/p2_controller.html` | Player 2's web page (Chrome or Edge, Web Serial, 115200 baud). |
| `build_game_top.tcl` | Builds the design from these files, with no Vivado project. |
| `bitstream/game_top.bit` | The bitstream of the game, ready to program the board. |

## Play

Program the Nexys A7-100T with `bitstream/game_top.bit` from the Vivado Hardware Manager, connect a VGA monitor, and open `web/p2_controller.html` for Player 2. This bitstream was tested on the board; it was built just before the final update to the sun drawing (`sun_layer`), so it has the earlier version of the sun. Build the source to get the final one.

## Build

```
vivado -mode batch -source build_game_top.tcl -tclargs OUT_DIR full
```

`full` runs all the testbenches alongside synthesis and implementation, checks timing and the clock crossings, and writes `OUT_DIR/game_top.bit` only if everything passes. `sim` runs only the testbenches, and `quick` skips the 12 whole-game scenarios. The script needs Linux (it starts the simulations with `sh`) and was run with Vivado 2025.2.

## Controls

| Input | Action |
|---|---|
| BTNU, BTND, BTNL, BTNR | Player 1 turns up, down, left, right |
| BTNC | Start |
| W, A, S, D on the web page | Player 2 turns up, left, down, right |
| Space or Enter on the web page | Start |
| SW0 | Pause |
| SW15, SW14 | Points Goal: 10, 20, 30 or 40 (set between Matches) |
| CPU_RESET | Reset |
