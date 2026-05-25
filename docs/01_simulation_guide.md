# Simulation Guide

## Tool Setup

### Icarus Verilog + GTKWave (Recommended for Beginners)

**Ubuntu / Debian**
```bash
sudo apt update
sudo apt install iverilog gtkwave
```

**macOS**
```bash
brew install icarus-verilog gtkwave
```

**Windows**
Download the installer from: https://bleyer.org/icarus/  
GTKWave is bundled with the Windows installer.

Verify installation:
```bash
iverilog -v   # should print version
vvp -v
gtkwave       # should open GUI
```

---

## Simulation Workflow

Every simulation follows the same three steps:

```
Compile  →  Run  →  View
iverilog    vvp    gtkwave
```

### Step 1 — Compile
```bash
iverilog -o <output_name> <testbench.v> <design1.v> <design2.v> ...
```
- `-o sim` names the compiled output `sim`
- List the **testbench first**, then all design files it depends on
- Example:
  ```bash
  iverilog -o sim tb_gates.v and_gate.v or_gate.v not_gate.v nand_gate.v nor_gate.v xor_gate.v
  ```

### Step 2 — Run
```bash
vvp sim
```
- Executes the simulation
- Prints `$display` / `$monitor` output to the terminal
- Generates `dump.vcd` (if your testbench calls `$dumpfile` and `$dumpvars`)

### Step 3 — View Waveforms
```bash
gtkwave dump.vcd
```
- Opens the GTKWave GUI
- In the left panel, expand the hierarchy and drag signals to the waveform window
- Use `Ctrl+Shift+F` to fit the full time range

---

## Module-by-Module Commands

### 01 — Logic Gates
```bash
cd 01_logic_gates
iverilog -o sim tb_gates.v and_gate.v or_gate.v not_gate.v nand_gate.v nor_gate.v xor_gate.v
vvp sim
gtkwave dump.vcd
```

### 02 — Combinational Circuits
```bash
cd 02_combinational
iverilog -o sim tb_combinational.v half_adder.v full_adder.v ripple_carry_adder.v mux_2to1.v decoder_2to4.v comparator_4bit.v
vvp sim
gtkwave dump.vcd
```

### 03 — Sequential Circuits
```bash
cd 03_sequential
iverilog -o sim tb_sequential.v d_flip_flop.v jk_flip_flop.v t_flip_flop.v register_4bit.v counter_4bit.v
vvp sim
gtkwave dump.vcd
```

### 04 — FSM
```bash
cd 04_fsm
iverilog -o sim tb_fsm.v moore_fsm.v mealy_fsm.v traffic_light_fsm.v
vvp sim
gtkwave dump.vcd
```

### 05 — Memory
```bash
cd 05_memory
iverilog -o sim tb_memory.v sram_8x8.v rom_8x8.v
vvp sim
gtkwave dump.vcd
```

---

## Using EDA Playground (No Install Required)

1. Go to https://www.edaplayground.com
2. Sign in (free account)
3. Select **Icarus Verilog** as the simulator
4. Paste your design in the left panel, testbench in the right panel
5. Click **Run**

---

## Reading Simulation Output

A typical terminal output looks like:
```
=== Logic Gates Truth Table ===
A B | AND OR NOT NAND NOR XOR
----|------------------------
0 0 |  0   0   1    1    1   0
0 1 |  0   1   1    1    0   1
1 0 |  0   1   0    1    0   1
1 1 |  1   1   0    0    0   0
=== Simulation Complete ===
```

If you see **X** (unknown) or **Z** (high-impedance) in outputs:
- **X** → uninitialized register; add a reset or initial value
- **Z** → floating wire; check that all ports are connected

---

## GTKWave Tips

| Action | How |
|--------|-----|
| Add signals | Drag from Signal panel to waveform area |
| Zoom to fit | `Ctrl + Shift + F` |
| Zoom in/out | Mouse scroll or `+` / `-` |
| Measure time | Click and drag on waveform |
| Change radix | Right-click signal → Data Format |
| Save layout | File → Write Save File (.gtkw) |

---

## Common Errors & Fixes

| Error | Cause | Fix |
|-------|-------|-----|
| `Unknown module` | Design file not included | Add `.v` file to iverilog command |
| `Undefined variable` | Typo or missing declaration | Check signal names and declarations |
| `Cannot open input file` | Wrong path | Run from the correct directory |
| Output always X | Undriven/floating signal | Check connections and resets |
| `$finish` not reached | Simulation hangs | Check for infinite loops or missing `$finish` |
| VCD file not created | Missing `$dumpfile`/`$dumpvars` | Add to testbench `initial` block |

---

## Timescale Reference

```verilog
`timescale 1ns/1ps
//          ^   ^
//          |   precision (smallest time step)
//          time unit (what #1 means)
```

Common choices:
| Timescale | `#1` means | `#5` means |
|-----------|-----------|-----------|
| `1ns/1ps` | 1 ns | 5 ns |
| `1us/1ns` | 1 µs | 5 µs |
| `1ns/100ps` | 1 ns | 5 ns |

Always put `` `timescale `` at the top of your testbench file.
