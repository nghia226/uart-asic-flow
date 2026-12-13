# UART ASIC — RTL-to-GDSII Physical Design Flow

A complete, reproducible RTL-to-GDSII implementation of an 8N1 UART on the open
**FreePDK45 / Nangate45** standard-cell library, built with
[OpenROAD Flow Scripts](https://github.com/The-OpenROAD-Project/OpenROAD-flow-scripts)
and signed off for timing, power, IR drop and DRC.

![Flow](https://img.shields.io/badge/flow-OpenROAD-blue)
![PDK](https://img.shields.io/badge/PDK-FreePDK45%20%2F%20Nangate45-green)
![Signoff](https://img.shields.io/badge/signoff-0%20setup%20%2F%200%20hold%20%2F%200%20DRC-brightgreen)

<p align="center">
  <img src="images/layout_full.webp" width="440" alt="Final routed layout with power grid">
  <img src="images/routing.webp" width="440" alt="Detailed routing">
</p>

## Design at a glance

| Item | Value |
|---|---|
| Function | UART 8N1 — transmitter, receiver, byte counter |
| RTL | Verilog-2001, synthesizable, no vendor primitives (`rtl/uart_top.v`) |
| Parameters | `CLK_HZ = 50 MHz`, `BAUD = 115200` → 434 clocks/bit |
| Process | FreePDK45, NangateOpenCellLibrary, typical corner |
| Constraint | 20 ns clock (50 MHz), input/output delay 2 ns |
| Die / core area | 2621.95 µm² / 2333.35 µm² |
| Standard cells | 590 (87 flip-flops, 10 clock buffers) |
| Cell area / utilization | 998.56 µm² / **42.8 %** |
| Power | 64.4 µW (internal 34.5, switching 10.9, leakage 18.9) |
| Achieved fmax | **411 MHz** (min period 2.43 ns) |
| Signoff | WNS 0.00, TNS 0.00, hold +0.031 ns, 0 DRC, 0 antenna, 0 DRV |

## Flow

```mermaid
flowchart LR
    RTL["uart_top.v<br/>RTL"] --> SYN["Synthesis<br/>Yosys + ABC"]
    SYN --> FP["Floorplan<br/>40 % core utilization"]
    FP --> PL["Placement<br/>global + detailed"]
    PL --> CTS["Clock tree synthesis"]
    CTS --> RT["Global + detailed routing"]
    RT --> FIN["Fill, merge, GDSII"]
    FIN --> SGN["Signoff<br/>STA · power · IR drop · DRC · LEC"]
```

Every stage is driven by OpenROAD's flow targets (`synth`, `floorplan`, `place`,
`cts`, `route`, `finish`) with the design settings in `config/config.mk` and the
timing constraints in `constraints/uart.sdc`. The stage-by-stage walkthrough,
including what each report answers, is in [`docs/flow.md`](docs/flow.md). The
full stage-by-stage QoR progression, routing statistics and clock tree data are
in [`docs/results.md`](docs/results.md).

## Quality of results

### Timing (post-route, `reports/stages/6_finish.rpt`)

| Check | Result |
|---|---|
| Setup WNS / TNS | 0.00 ns / 0.00 ns |
| Hold WNS | +0.031 ns |
| Worst setup slack | +17.57 ns (clock period 20 ns) |
| Max frequency | 411.35 MHz (period_min 2.43 ns) |
| Setup / hold clock skew | 0.20 ns / 0.05 ns |
| Max slew / cap / fanout violations | 0 / 0 / 0 |
| Setup / hold violation count | 0 / 0 |

### Area and power

| Metric | Value |
|---|---|
| Instance count | 1238 (590 std cells + 648 fill) |
| Sequential / combinational area | 462.84 µm² / 447.94 µm² |
| Utilization | 42.8 % of a 2333.35 µm² core |
| Internal / switching / leakage power | 34.5 µW / 10.9 µW / 18.9 µW |
| Total power | 64.4 µW |

### Reliability

| Check | Result |
|---|---|
| Detailed-route DRC | 0 violations (DRC report empty) |
| Antenna violations | 0 (global and detailed) |
| IR drop, VDD worst / average | 0.23 mV / 0.12 mV (1.1 V nominal) |
| IR drop, VSS worst | 0.37 mV |
| Logic equivalence (post-CTS, final) | Passed (Yosys `eqy`) |
| Flow errors | 0 |

## More views

<details>
<summary>Placement, clock tree, congestion, IR drop and worst path</summary>

| Placement | Clock tree |
|---|---|
| ![Placement](images/placement.webp) | ![Clock tree](images/clock_tree.webp) |

| Congestion | IR drop |
|---|---|
| ![Congestion](images/congestion.webp) | ![IR drop](images/ir_drop.webp) |

| Resizer | Worst setup path |
|---|---|
| ![Resizer](images/resizer.webp) | ![Worst path](images/worst_path.webp) |

</details>

## Reproduce

Requirements: Linux or WSL2 with Docker, and
[OpenROAD-flow-scripts](https://github.com/The-OpenROAD-Project/OpenROAD-flow-scripts)
(OpenROAD 26Q4 was used for the reported run).

```bash
# 1. Get the flow
git clone --depth 1 https://github.com/The-OpenROAD-Project/OpenROAD-flow-scripts.git
cd OpenROAD-flow-scripts && ./setup.sh   # or use the openroad/orfs Docker image

# 2. Register this design and run it
ORFS=$PWD /path/to/uart-asic-flow/scripts/run_orfs.sh

# 3. Read the result
make DESIGN_CONFIG=./designs/nangate45/uart_top/config.mk gui_final
```

`scripts/run_orfs.sh` copies `rtl/`, `constraints/` and `config/config.mk` into
`flow/designs/nangate45/uart_top/`, then invokes `make` with that config. With
Docker, mount the ORFS `flow/` directory into the `openroad/orfs` image and run
the same `make` command.

The RTL also contains a self-checking testbench; simulate it without any EDA
install:

```bash
iverilog -DSIM -o uart.vvp rtl/uart_top.v && vvp uart.vvp
```

## Repository layout

```text
uart-asic-flow/
├── config/config.mk          # ORFS design configuration (portable paths)
├── constraints/uart.sdc      # clock, I/O delays, false paths
├── rtl/uart_top.v            # synthesizable UART + self-checking testbench
├── scripts/run_orfs.sh       # one-command reproduction
├── results/                  # final GDS, DEF, netlist, SPEF, SDC
├── reports/
│   ├── stages/               # per-stage STA/DRC reports (8 files)
│   ├── metrics/              # per-stage metrics JSON from the run (16 files)
│   ├── synth_stat.txt        # synthesis cell statistics
│   └── synth_check.txt       # Yosys structural check
├── images/                   # layout, routing, clock tree, IR drop views
├── docs/flow.md              # stage-by-stage methodology
└── docs/results.md           # full QoR breakdown per stage
```

`results/6_final.*` is the delivered database: GDSII stream, DEF, gate-level
Verilog, parasitics (SPEF) and the final SDC. `reports/metrics/6_report.json`
holds the machine-readable QoR numbers used in the tables above.

## Scope and limitations

- Academic PDK only: no foundry signoff decks, no DRC/LVS against a commercial
  rule set, single typical corner (no multi-corner MCMM).
- The 20 ns constraint is deliberately relaxed; the design closes with 17.6 ns
  of slack and could be pushed to ~2.5 ns, but that was not explored here.
- No pad ring, ESD or package model — a core-level block, not a pad-limited chip.
- Power numbers are vectorless estimates at default switching activity, not
  gate-level simulation activity.

## Next steps

- Re-run at a tighter clock (2.5–3 ns) and compare area/power trade-offs.
- Add a second corner and enable multi-corner timing signoff.
- Push utilization to 55–60 % and measure routing congestion.
- Stream the GDS into KLayout and check the layout against the LEF abstract.

## License

MIT — see [LICENSE](LICENSE).
