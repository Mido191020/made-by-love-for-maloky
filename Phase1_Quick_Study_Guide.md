# Phase 1 Quick Study Guide — 4-Bit Ripple-Carry Adder (`rca4`) in SystemVerilog

> **Topic:** Structural / Hierarchical Combinational Design (`half_adder` -> `full_adder` -> `rca4` -> `tb_rca4`)  
> **Interactive Simulator & Flashcards:** [`index.html`](./index.html) (*Lesson 10 · Made by love for Maloky*)  
> **Source:** `Phase1 Quick Study Guide.pdf` (Dec 5, 2026)

---

## 1. The Big Picture (Structural / Hierarchical Design)

We build a **4-bit Ripple-Carry Adder (`rca4`)** bottom-up from smaller combinational building blocks:
`2 half adders + OR -> full_adder` -> `4 full adders -> rca4` -> `tb_rca4` (simulation-only testbench).

- **Purely Combinational:** No clock, no memory; outputs depend **only** on the current inputs.

### Module Hierarchy

| File | Role | Internal Structure |
| :--- | :--- | :--- |
| `half_adder.sv` | Adds 2 bits (`a`, `b`) | `XOR` + `AND` |
| `full_adder.sv` | Adds 3 bits (`a`, `b`, `cin`) | 2 half adders + `OR` |
| `rca4.sv` | Adds two 4-bit numbers + `cin` | 4 full adders (`fa0`–`fa3`) |
| `tb_rca4.sv` | Tests `rca4` (simulation only) | 8 targeted checks |

---

## 2. Half Adder, Full Adder & SystemVerilog Syntax

### Half Adder (2 bits, no `cin`)
```systemverilog
module half_adder (
    input  logic a, b,
    output logic s, c
);
    assign s = a ^ b; // XOR (sum bit)
    assign c = a & b; // AND (carry bit)
endmodule
```
- **Example:** `1 + 1 -> s = 0, c = 1` (binary `10` = 2).

### Full Adder (3 bits: `a, b, cin` via 2 Half Adders)
```systemverilog
module full_adder (
    input  logic a, b, cin,
    output logic s, cout
);
    logic s1, c1, c2; // internal wires

    half_adder ha1 (.a(a),  .b(b),   .s(s1), .c(c1));
    half_adder ha2 (.a(s1), .b(cin), .s(s),  .c(c2));

    assign cout = c1 | c2; // c1 and c2 can never both be 1
endmodule
```
- **Boolean Formulas:**
  - `s = a ⊕ b ⊕ cin`
  - `cout = ab + cin(a ⊕ b)`
- **Example:** `1 + 1 + 1 -> ha1(s1=0, c1=1) -> ha2(s=1, c2=0) -> s = 1, cout = 1` (binary `11` = 3).

### Key SystemVerilog Syntax to Know
- `assign`: Continuous connection — output updates immediately whenever an input changes.
- `logic s1, c1, c2;`: Internal wires visible inside the module only.
- `half_adder ha1 (.a(a), .b(b), .s(s1), .c(c1));`: **Named port connection** (`.port(wire)`).

---

## 3. `rca4`: 4-Bit Ripple-Carry Adder

```text
           a[0] b[0]      a[1] b[1]      a[2] b[2]      a[3] b[3]
              |  |           |  |           |  |           |  |
              v  v           v  v           v  v           v  v
  cin -----> [ fa0 ] --c1-> [ fa1 ] --c2-> [ fa2 ] --c3-> [ fa3 ] -----> cout
               |              |              |              |
               v              v              v              v
              s[0]           s[1]           s[2]           s[3]
```
> *Each stage waits for the carry from the stage before it; worst case, a carry passes through all four.*

### Key Facts
- `logic [3:0] a`: 4-bit bus (`a[3]` = MSB, `a[0]` = LSB; unsigned range `0..15`).
- **Full Result (5 bits):** `{cout, s}` has unsigned range `0` to `15 + 15 + 1 = 31`.
- **Why "Ripple"?** Carry propagates stage-by-stage from bit 0 to bit 3, so delay grows **linearly** (`~N` stages for `N` bits).
- **Worst Case:** `1111 + 0001` (`15 + 1`) — carry ripples through all 4 full adders.
- **Example (`7 + 8 + 1`):** `0111 + 1000 + 1` -> every stage generates/propagates a carry -> `s = 0000, cout = 1` (= `16`).
- **Tradeoff:**
  - **Pro:** Simple and small hardware area.
  - **Con:** Slow for wide widths (32/64-bit).
  - **Faster Alternative:** **Carry-Lookahead Adder (CLA)**, which computes carries in parallel.

---

## 4. Testbench (`tb_rca4.sv`)

- **Simulation-only** (not synthesizable hardware). Feeds inputs into `dut`, waits `#10` ns, and compares against expected outputs -> prints `Finished: 0 errors`.
- Check signature: `check(a, b, cin, expected_s, expected_cout);`
  - Example: `check(4'b0111, 4'b1000, 1, 4'b0000, 1);` (`7 + 8 + 1 = 16`).
- **Self-Verification:** Intentionally broke `full_adder` and confirmed the testbench caught and reported errors.

### The 8 Targeted Test Vectors (out of `16 × 16 × 2 = 512` total combinations)

| # | Test Case | `a` (bin) | `b` (bin) | `cin` | Expected `s` | Expected `cout` | Purpose |
| :---: | :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| 1 | `0 + 0` | `0000` | `0000` | `0` | `0000` (0) | `0` | Zero case |
| 2 | `3 + 5` | `0011` | `0101` | `0` | `1000` (8) | `0` | Normal sum |
| 3 | `1 + 1 + 1` | `0001` | `0001` | `1` | `0011` (3) | `0` | Exercises `cin` |
| 4 | `7 + 8 + 1 = 16` | `0111` | `1000` | `1` | `0000` (0) | `1` | Full carry chain |
| 5 | `15 + 1 = 16` | `1111` | `0001` | `0` | `0000` (0) | `1` | Worst-case ripple through all 4 stages |
| 6 | `10 + 5 = 15` | `1010` | `0101` | `0` | `1111` (15) | `0` | Largest sum with no carry |
| 7 | `12 + 6 = 18` | `1100` | `0110` | `0` | `0010` (2) | `1` | Carry-out with non-zero sum |
| 8 | `15 + 15 + 1 = 31` | `1111` | `1111` | `1` | `1111` (15) | `1` | Maximum possible value |

### Testbench Code Reference

| Construct | Meaning |
| :--- | :--- |
| `module tb_rca4;` | Top-level simulation module (no ports) |
| `rca4 dut (...)` | Instantiates the **Device Under Test** |
| `task check(...)` | Reusable routine to drive inputs, wait, compare, and report |
| `#10;` | Wait 10 ns for combinational outputs to settle |
| `!==` | 4-state case inequality (catches unknown `X` and high-Z `Z` values) |
| `$display` | Prints formatted output (`%b` binary, `%0d` decimal) |
| `errors++` | Counts mismatches across all test vectors |
| `initial` | Simulation block that runs once starting at `t = 0` |
| `$finish` | Ends the simulation |

---

## 5. 16 Viva / Exam "Questions to Expect"

1. **Half adder vs. full adder?** Half adder adds 2 bits (no `cin`); full adder adds 3 bits (`a, b, cin`) so stages can be chained.
2. **Why not build `rca4` from half adders?** Bits 1–3 must also add the carry produced by the previous bit stage.
3. **Why is it called "ripple"?** The carry propagates sequentially stage-by-stage from bit 0 to bit 3.
4. **What is the worst-case delay?** When a carry ripples through all 4 stages (e.g., `1111 + 0001`); delay scales linearly with `N`.
5. **How can you make it faster?** Use a **Carry-Lookahead Adder (CLA)**, which computes carries in parallel.
6. **Why use OR for `cout`, not XOR?** `c1` and `c2` can never both be `1` at the same time, so OR suffices.
7. **What does `cout = 1` mean?** For unsigned addition, the result exceeded 15 and does not fit in 4 bits.
8. **Is `rca4` combinational or sequential?** Combinational — no clock, no memory; outputs depend only on current inputs.
9. **What does `` `timescale 1ns/1ps `` do?** Sets time unit = `1 ns` (so `#10` = 10 ns) and time precision = `1 ps`.
10. **What is `.a(a[0])`?** A named port connection wiring the instance's port `a` to bit `0` of bus `a`.
11. **Why `#10` in the testbench?** Gives combinational logic time to settle before checking outputs.
12. **Why `!==` instead of `!=`?** `!=` returns `X` when comparing `X`/`Z`, and `if (X)` is treated as false (hiding bugs); `!==` strictly catches `X`/`Z`.
13. **Task vs. function?** A `task` can contain time delays (`#10`); a `function` executes in zero simulation time.
14. **Can a testbench become hardware?** No — `initial`, `#10`, `$display`, and `$finish` are simulation-only constructs.
15. **How many total input combinations exist?** `16 × 16 × 2 = 512` combinations; 8 targeted vectors cover all key corner cases.
16. **How do you know the testbench actually works?** Intentionally mutate/break the DUT (e.g., `full_adder`) and verify the testbench catches and reports errors.

---

## 6. 6 Trick Questions & SystemVerilog Symbol Cheat Sheet

### 6 Trick Questions
1. **What if you remove `#10`?** Checks execute at `t = 0` on stale values before the outputs have updated.
2. **Port name mismatch (`.sum` instead of `.s`)?** Fails to compile.
3. **`fa1`'s `cin` accidentally wired to module `cin` instead of `c1`?** Carry from bit 0 is lost (`1 + 1` gives `0` instead of `2`).
4. **Is `cout` the same as overflow?** Yes for **unsigned** arithmetic; for **signed** two's-complement arithmetic, overflow is `V = c3 XOR cout`.
5. **What does `15 + 1` produce?** `s = 0000, cout = 1` (16 requires 5 bits: `5'b10000`).
6. **Can `rca4` subtract?** Yes! In two's complement, `a - b = a + (~b) + 1` — invert every bit of `b` and set `cin = 1`.

### SystemVerilog Symbol Cheat Sheet

| Symbol | Meaning |
| :--- | :--- |
| `^` `&` `\|` `~` | Bitwise XOR, AND, OR, NOT |
| `{cout, s}` | 5-bit concatenation (`cout` as MSB followed by 4-bit `s`) |
| `4'b0111` / `4'd7` | 4-bit binary literal (`0111`) / 4-bit decimal literal (`7`) |
| `[3:0]` / `#10` | 4-bit bus (MSB-first) / wait 10 time units |
