# 10-to-4 BCD Priority Encoder

## Overview
This repository contains the SystemVerilog RTL and testbench for a 10-line to 4-line Binary-Coded Decimal (BCD) Priority Encoder. 

Unlike a standard encoder that assumes only one input is active at a time, this *priority* encoder is designed to handle conditions where multiple input lines are asserted simultaneously. It resolves conflicts by assigning the highest priority to the input with the highest index (`A9`), down to the lowest priority (`A0`).

## Module Interface

| Port | Direction | Size | Description |
| :--- | :--- | :--- | :--- |
| `A0` to `A9` | Input | 1-bit | 10 individual input lines. `A9` has the highest priority, `A0` the lowest. |
| `out` | Output | 4-bit | 4-bit BCD output representing the active input with the highest priority. |

## Design Architecture
The logic is implemented using behavioral modeling inside an `always_comb` block. The priority mechanism is inferred directly by the synthesis tool via a cascaded `if-else if` structure. 

For example, if `A9` is high, the output immediately evaluates to `4'b1001` (9) and bypasses the rest of the conditions, completely ignoring the states of inputs `A8` through `A0`. If no inputs are active, the output safely defaults to `4'b0000`.

## Testbench Verification (`BCD_pri_enc_tb`)
The included testbench verifies the hardware behavior using directed stimulus:
* **One-hot vectors:** Asserts each input individually to confirm standard BCD mapping.
* **Multi-hot vectors:** Asserts multiple inputs simultaneously (e.g., `A5`, `A7`, and `A9` high) to explicitly test the priority resolution logic.
* **Corner cases:** Verifies the all-zeros baseline and the all-ones (`10'b11_1111_1111`) maximum conflict scenario.
