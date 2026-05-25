# 🔌 Beginner Digital IC Design with Verilog HDL

A structured, hands-on introduction to digital integrated circuit design using **Verilog HDL**. Each module builds on the previous, taking you from simple logic gates all the way to finite state machines and basic memory.

---

## 📚 Learning Roadmap

```
01_logic_gates      → AND, OR, NOT, NAND, NOR, XOR
02_combinational    → Adders, MUX, Decoder, Comparator
03_sequential       → Flip-Flops, Registers, Counters
04_fsm              → Mealy & Moore Finite State Machines
05_memory           → SRAM, ROM
docs/               → Cheatsheet & Simulation Guide
```

---

## 🛠️ Prerequisites

| Tool | Purpose | Free? |
|------|---------|-------|
| [Icarus Verilog](https://bleyer.org/icarus/) | Simulation / compilation | ✅ |
| [GTKWave](http://gtkwave.sourceforge.net/) | Waveform viewer | ✅ |
| [ModelSim (Student)](https://www.intel.com/content/www/us/en/software/programmable/quartus-prime/model-sim.html) | Industry simulator | ✅ |
| [EDA Playground](https://www.edaplayground.com/) | Browser-based, no install | ✅ |

---

## 🚀 Quick Start

### 1. Install Icarus Verilog
```bash
# Ubuntu/Debian
sudo apt install iverilog gtkwave

# macOS
brew install icarus-verilog gtkwave

# Windows → Download installer from https://bleyer.org/icarus/
```

### 2. Run your first simulation
```bash
cd 01_logic_gates
iverilog -o sim tb_gates.v and_gate.v or_gate.v not_gate.v nand_gate.v nor_gate.v xor_gate.v
vvp sim
gtkwave dump.vcd
```

### 3. General simulation pattern
```bash
cd <module_folder>
iverilog -o sim tb_<name>.v <design>.v
vvp sim          # runs simulation, prints results
gtkwave dump.vcd # view waveforms
```

---

## 📂 Module Overview

### 01 — Logic Gates
The building blocks of every digital circuit.
- `and_gate.v` · `or_gate.v` · `not_gate.v`
- `nand_gate.v` · `nor_gate.v` · `xor_gate.v`
- `tb_gates.v` — unified testbench for all gates

### 02 — Combinational Circuits
Circuits whose output depends only on current inputs.
- `half_adder.v` — 1-bit addition, produces Sum and Carry
- `full_adder.v` — 1-bit addition with carry-in
- `ripple_carry_adder.v` — 4-bit adder using full adders
- `mux_2to1.v` — 2-to-1 multiplexer
- `decoder_2to4.v` — 2-to-4 binary decoder
- `comparator_4bit.v` — 4-bit magnitude comparator

### 03 — Sequential Circuits
Circuits with memory — output depends on inputs **and** past state.
- `d_flip_flop.v` — basic D flip-flop with reset
- `jk_flip_flop.v` — JK flip-flop
- `t_flip_flop.v` — T flip-flop (toggle)
- `register_4bit.v` — 4-bit parallel register
- `counter_4bit.v` — 4-bit synchronous up-counter

### 04 — Finite State Machines
- `moore_fsm.v` — sequence detector (Moore style)
- `mealy_fsm.v` — sequence detector (Mealy style)
- `traffic_light_fsm.v` — 3-state traffic light controller

### 05 — Memory
- `sram_8x8.v` — synchronous 8×8 SRAM (8 words × 8 bits)
- `rom_8x8.v` — 8×8 Read-Only Memory

---

## 📐 Verilog Module Template

```verilog
module module_name (
    input  wire clk,
    input  wire rst,
    input  wire a,
    output reg  y
);

    // Your logic here
    always @(posedge clk or posedge rst) begin
        if (rst)
            y <= 1'b0;
        else
            y <= a;
    end

endmodule
```

---

## 🧪 Testbench Template

```verilog
`timescale 1ns/1ps

module tb_example;
    reg  clk, rst, a;
    wire y;

    // Instantiate design under test
    module_name uut (
        .clk(clk), .rst(rst), .a(a), .y(y)
    );

    // Clock generation: 10ns period
    initial clk = 0;
    always #5 clk = ~clk;

    // Dump waveforms
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_example);
    end

    // Stimulus
    initial begin
        rst = 1; a = 0;
        #10 rst = 0;
        #10 a = 1;
        #10 a = 0;
        #20 $finish;
    end

    // Monitor
    initial $monitor("t=%0t | a=%b y=%b", $time, a, y);

endmodule
```

---

## 📖 Key Verilog Concepts

| Concept | Description |
|---------|-------------|
| `wire` | Combinational signal (no storage) |
| `reg` | Holds a value (used in `always` blocks) |
| `assign` | Continuous assignment for combinational logic |
| `always @(*)` | Combinational always block |
| `always @(posedge clk)` | Sequential (clocked) always block |
| `#delay` | Time delay in testbenches |
| `$display` | Print to console |
| `$monitor` | Print whenever signals change |
| `$dumpvars` | Export signals to VCD for GTKWave |

---

## 🔗 Resources

- [HDLBits — Verilog Practice Problems](https://hdlbits.01xz.net/)
- [Nandland — Verilog Tutorials](https://www.nandland.com/verilog/tutorials/)
- [ASIC World Verilog Tutorial](https://www.asic-world.com/verilog/veritut.html)
- [EDA Playground (online simulator)](https://www.edaplayground.com/)
- [Digital Design & Computer Architecture — Harris & Harris](https://www.elsevier.com/books/digital-design-and-computer-architecture/harris/978-0-12-370497-9)

---

## 📄 License

MIT License — free to use, modify, and share.
