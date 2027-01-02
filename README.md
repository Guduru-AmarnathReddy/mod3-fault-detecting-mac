# Fault-Detecting 8-bit MAC using Mod-3 Residue Checking

An 8-bit multiply-accumulate unit in Verilog that flags errors using a small mod-3 checker.

## How it works
- `mac_core` computes `acc = acc + a * b` (24-bit total).
- `residue_checker` predicts the total's remainder (mod 3) from the inputs.
- `mac_safe` compares the actual and predicted remainders. A mismatch sets `error = 1`.

## Verification (Icarus Verilog)
| Module | Test | Errors |
|---|---|---|
| mod3 (8-bit) | All 256 inputs | 0 |
| mac_core | 200 random inputs | 0 |
| residue_checker | 200 random inputs | 0 |
| mac_safe | 200 random inputs, no false alarms | 0 |

## Fault injection (bit flips in the total register)
| Fault | Tests | Detected |
|---|---|---|
| Single-bit | 240 | 240 (100%) |
| Two-bit | 2760 | 1391 (50.4%) |

## Cost (Yosys 0.72, generic gates)
| Measure | mac_core | mac_safe |
|---|---|---|
| Cells | 456 | 627 (+37.5%) |
| Flip-flops | 24 | 26 |
| Longest path (logic levels) | 43 | 48 |

## Limitations
- Faults were injected only into the total register.
- Some two-bit faults escape, when the value changes by a multiple of 3.
- The total must be cleared within 258 operations to avoid overflow.
- The 24-bit mod3 was not exhaustively tested on its own.
- Cell counts are not real chip area or timing.

## Author
Guduru Amarnath Reddy, 3rd year B.Tech (ECE)

## How to run
Simulation (Icarus Verilog), fault injection:
```
iverilog -g2012 -o sim rtl/mod3.v rtl/mac_core.v rtl/residue_checker.v rtl/mac_safe.v tb/tb_fault.v
vvp sim
```
For other tests, replace `tb/tb_fault.v` with another file from `tb`.

Synthesis (Yosys):
```
pip install yowasp-yosys
yowasp-yosys -s synth.ys
```
