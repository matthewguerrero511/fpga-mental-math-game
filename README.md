# Mental Math Game on an Intel FPGA (Verilog)

A single-player binary math game written in Verilog for the Terasic DE0-CV board (Intel Cyclone V). The player logs in with a 4-digit password stored in on-chip ROM, then races a 99-second countdown: for each random 4-bit number the board shows, the player sets the switches to the number that makes the sum exactly F (1111 in binary). Built up step by step over four labs in Advanced Digital Design (ECE 6370) at the University of Houston, Spring 2025.

> Demo video: [add link]  ·  Board: DE0-CV, Cyclone V 5CEBA4F23C7, 50 MHz clock  ·  Tools: Quartus Prime 23.1 Lite, ModelSim

## How the game plays

1. **Log in.** Enter the password one 4-bit digit at a time on SW9 to SW6, pressing KEY1 after each digit. The logged-in LED lights when all four digits match the ROM.
2. **Start.** Press KEY1 again to start the 99-second timer, shown on HEX5 and HEX4.
3. **Play.** Press KEY3 for a random number (HEX1). Set your answer on SW3 to SW0 and press KEY2 to load it (HEX0). The sum shows on HEX2, and the match LED lights when it equals F.
4. **Score.** Each correct load scores a point. When time runs out, HEX3 and HEX2 show the final score, up to 99.
5. **Again, log out or change the password.** After a game, KEY1 resets the timer, KEY2 logs out, and KEY3 starts a password change, which writes the new password to on-chip RAM.

## What it shows

- **FSM design.** Separate state machines for password checking, game control, scoring and button handling, each with a synchronous active-low reset.
- **On-chip memory.** The default password lives in a ROM initialized from a `.mif` file, and a password change is written to a RAM that is read on the next login.
- **LFSRs in two roles.** A 4-bit LFSR produces the random numbers. A 16-bit LFSR replaces a 16-bit binary counter as the 1 ms timer: it stops at the LFSR state reached after 50,000 clock cycles, which gives the same 1 ms period with simpler next-state logic than a binary counter.
- **Cascaded timers.** 1 ms LFSR, then count to 100, then count to 10 makes a one-second tick, and two chained `DigitTimer` modules count down from 99 with borrow signals between the digits.
- **Module-level verification.** Each building block has its own ModelSim testbench.

## Architecture

```
KEY1 ─ ButtonShaper ─┐
KEY2 ─ ButtonShaper ─┤                ┌─ Authentication ─ ROMAuthentication FSM ─ ROM_PSWD / RAM_PSWD
KEY3 ─ ButtonShaper ─┼─ AccessController
SW9..6 (password) ───┘                └─ GameController FSM ─ timer reconfig / enable, score display select, load enables

SW3..0 ─ LoadRegister ─┐
KEY3 ── RNGModule (LFSR4bit) ─┼─ Adder4Bit ─ LEDMatching (sum == F) ─ ScoringSystem ─ HEX3, HEX2
                        └─ HEX0, HEX1

OneSecondTimer (OneMS_LFSR16 → CountTo100 → CountTo10) → DigitTimer x2 → HEX5, HEX4
```

| Module | Role |
| --- | --- |
| `Lab4_GUERRERO_Matthew` | Top level |
| `AccessController` | Wraps the login (`Authentication`) and the `GameController` FSM |
| `ROMAuthentication` | Checks each password digit against ROM (or RAM after a change) and writes a new password to RAM |
| `GameController` | Game states: waiting for login, timer reset, ready, playing, game over |
| `ScoringSystem` | Two-digit score counter that adds a point when the sum is F |
| `RNGModule`, `LFSR4bit` | Random number generator |
| `OneSecondTimer`, `OneMS_LFSR16`, `CountTo100`, `CountTo10` | One-second tick |
| `DigitTimer` | One countdown digit with borrow in and out |
| `ButtonShaper` | Turns a held push button into a single one-clock pulse |
| `LoadRegister`, `Adder4Bit`, `LEDMatching`, `Multi4Bit2to1`, `SevenSegmentDecoder` | Datapath and display |

## Repository layout

```
rtl/        Verilog source
quartus/    Quartus project (.qpf, .qsf with DE0-CV pin assignments) and the ROM/RAM IP with the ROM's .mif/.hex
tb/         ModelSim testbenches, one per building block
sim/        run_tb.do
docs/       design document and user manual
```

`Counter.v` and `ShiftRegister.v` are from earlier labs and are in the Quartus project but not used by the final top level.

## Simulate

Requires ModelSim or Questa (the Intel FPGA editions work).

```
cd sim
vsim -c -do run_tb.do
```

Change the `TB` line in `run_tb.do` to pick a testbench. `testbench_OneMSTmeout` runs the LFSR timer and the binary-counter timer side by side. The script links `altera_mf_ver` for the ROM and RAM IP.

## Build and program

1. Open `quartus/Lab4_GUERRERO_Matthew.qpf` in Quartus Prime 23.1 Lite.
2. Compile (Processing > Start Compilation).
3. Program the DE0-CV with `quartus/output_files/Lab4_GUERRERO_Matthew.sof` using the Programmer.

## Controls

| Input | Use |
| --- | --- |
| SW9 to SW6 | Password digit |
| SW3 to SW0 | Your 4-bit answer |
| KEY0 | Reset |
| KEY1 | Enter a password digit, reset the timer, start the game |
| KEY2 | Load your answer (during a game), log out (before or after a game) |
| KEY3 | New random number (during a game), change the password (before or after a game) |
| LEDR0 / LEDR1 | Logged in / logged out |
| LEDR8 / LEDR9 | Sum is F / sum is not F |

## Author

Matthew Guerrero, University of Houston.
