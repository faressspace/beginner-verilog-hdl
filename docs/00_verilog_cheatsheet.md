# Verilog HDL Cheatsheet

## Data Types

| Type | Description | Example |
|------|-------------|---------|
| `wire` | Combinational net, no storage | `wire y;` |
| `reg` | Holds value inside `always` | `reg [3:0] count;` |
| `integer` | 32-bit signed (use in testbenches) | `integer i;` |
| `parameter` | Compile-time constant | `parameter WIDTH = 8;` |
| `localparam` | Local constant (no override) | `localparam S0 = 2'd0;` |

---

## Number Literals

```
<size>'<base><value>
```

| Example | Meaning |
|---------|---------|
| `4'b1010` | 4-bit binary `1010` |
| `8'hFF` | 8-bit hex `0xFF` |
| `8'd255` | 8-bit decimal `255` |
| `1'b0` | 1-bit zero |
| `'0` | All zeros (width inferred) |

---

## Operators

### Bitwise
| Op | Meaning |
|----|---------|
| `~a` | NOT |
| `a & b` | AND |
| `a \| b` | OR |
| `a ^ b` | XOR |
| `a ~^ b` | XNOR |

### Logical
| Op | Meaning |
|----|---------|
| `!a` | Logical NOT |
| `a && b` | Logical AND |
| `a \|\| b` | Logical OR |

### Arithmetic
`+`  `-`  `*`  `/`  `%`

### Relational
`==`  `!=`  `<`  `>`  `<=`  `>=`

### Shift
| Op | Meaning |
|----|---------|
| `a >> n` | Right shift (logical) |
| `a << n` | Left shift |
| `a >>> n` | Right shift (arithmetic, sign-extend) |

### Reduction (single-input, multi-bit)
```verilog
&a   // AND all bits
|a   // OR all bits
^a   // XOR all bits (parity)
```

### Concatenation & Replication
```verilog
{a, b}         // concatenate
{4{a}}         // replicate a four times
{2{a}, 3{b}}   // mix
```

---

## Module Definition & Instantiation

```verilog
// Definition
module adder #(parameter WIDTH = 4) (
    input  wire [WIDTH-1:0] a, b,
    input  wire             cin,
    output wire [WIDTH-1:0] sum,
    output wire             cout
);
    assign {cout, sum} = a + b + cin;
endmodule

// Instantiation (named port connections — always prefer this)
adder #(.WIDTH(8)) u_add (
    .a(x), .b(y), .cin(1'b0),
    .sum(result), .cout(carry)
);
```

---

## assign (Combinational)

```verilog
assign y = a & b;
assign y = sel ? a : b;          // ternary
assign {cout, sum} = a + b;      // multi-bit
```

---

## always Blocks

### Combinational
```verilog
always @(*) begin        // @(*) = sensitive to all inputs
    if (sel)
        y = a;
    else
        y = b;
end
```

### Sequential (clocked)
```verilog
always @(posedge clk or posedge rst) begin
    if (rst)
        q <= 1'b0;      // non-blocking assignment <=
    else
        q <= d;
end
```

> **Rule:** Use `=` (blocking) in combinational blocks, `<=` (non-blocking) in clocked blocks.

---

## if / else

```verilog
always @(*) begin
    if (a == 2'b00)      y = 4'b0001;
    else if (a == 2'b01) y = 4'b0010;
    else if (a == 2'b10) y = 4'b0100;
    else                 y = 4'b1000;
end
```

---

## case Statement

```verilog
always @(*) begin
    case (state)
        S0: next = S1;
        S1: next = S2;
        S2: next = S0;
        default: next = S0;
    endcase
end
```

Use `casez` when don't-cares (`?`) are needed:
```verilog
casez (opcode)
    4'b1???: out = A;   // matches any value starting with 1
    4'b01??: out = B;
    default: out = 0;
endcasez
```

---

## for Loop (synthesizable)

```verilog
integer i;
always @(*) begin
    for (i = 0; i < 8; i = i + 1)
        mem[i] = 0;
end
```

---

## generate (replicate hardware)

```verilog
genvar i;
generate
    for (i = 0; i < 4; i = i + 1) begin : gen_ff
        d_flip_flop u_ff (.clk(clk), .d(d[i]), .q(q[i]));
    end
endgenerate
```

---

## Testbench Essentials

```verilog
`timescale 1ns/1ps      // time unit / precision

// Clock generation
initial clk = 0;
always #5 clk = ~clk;   // 10ns period → 100 MHz

// Waveform dump
initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_name);  // 0 = dump all hierarchy
end

// Display/monitor
$display("msg %b %d %h", sig1, sig2, sig3);  // once
$monitor("t=%0t val=%b", $time, sig);         // on every change

// Timing
#10;                     // delay 10 time units
@(posedge clk);          // wait for rising clock edge
@(negedge clk);          // wait for falling clock edge

// End simulation
$finish;
```

---

## Common Mistakes

| Mistake | Fix |
|---------|-----|
| Using `=` in clocked always | Use `<=` (non-blocking) |
| Incomplete sensitivity list | Use `always @(*)` |
| Missing `default` in case | Always add `default:` |
| Driving a `wire` from `always` | Change `wire` to `reg` |
| Forgetting `timescale` in TB | Add `` `timescale 1ns/1ps `` |
| X/Z in output | Check uninitialized regs or floating wires |

---

## Synthesis vs Simulation

| Construct | Synthesizable? | Notes |
|-----------|---------------|-------|
| `assign` | ✅ | Always |
| `always @(posedge clk)` | ✅ | Registers |
| `always @(*)` | ✅ | Combinational logic |
| `initial` | ❌ (mostly) | Testbench only |
| `#delay` | ❌ | Testbench only |
| `$display` | ❌ | Testbench only |
| `for` loop | ✅ | Must be bounded |
| `while` loop | ⚠️ | Only if bounded |
