# Results and signoff details

All numbers below come from a single run of the flow:

| Item | Value |
|---|---|
| Flow | OpenROAD Flow Scripts, OpenROAD 26Q4-2853 |
| Platform | nangate45 (FreePDK45), typical corner |
| Design | `uart_top`, 8N1 UART, CLK_HZ 50 MHz / BAUD 115200 |
| Clock | core_clock, 20 ns (50 MHz) |
| Core utilization target | 40 %, placement density 0.60 |
| Threads | 12 |
| Errors / warnings | 0 errors, 2 warnings (GUI plugin, STA activity) |

## Stage-by-stage progression

Every stage re-runs static timing on its own database, so the table shows how
implementation choices move area, timing and power.

| Stage | Instances | Cell area (µm²) | Utilization | Setup WS (ns) | Total power (µW) |
|---|---|---|---|---|---|
| Synthesis | 510 | 968.51 | — | — | — |
| Floorplan | 511 | 969.04 | 41.5 % | +17.55 | 46.6 |
| Global placement | 572 | 976.49 | 41.8 % | +17.52 | 47.0 |
| Detailed placement | 574 | 978.61 | 41.9 % | +17.52 | 47.1 |
| CTS | 590 | 998.56 | 42.8 % | +17.57 | 64.9 |
| Global route | 590 | 998.56 | 42.8 % | +17.56 | 65.1 |
| Finish (routed, extracted) | 590 + 648 fill | 998.56 | 42.8 % | +17.57 | 64.4 |

The step from placement to CTS adds 16 cells and ~18 µW: the clock tree is
buffered (10 clock buffers + 6 clock inverters), and the clock net now toggles
in the power estimate.

## Final timing

| Check | Value |
|---|---|
| Setup WNS / TNS | 0.00 ns / 0.00 ns |
| Hold WNS / TNS | +0.031 ns / 0.00 ns |
| Worst setup slack | +17.57 ns |
| Min clock period / fmax | 2.43 ns / 411.35 MHz |
| Setup clock skew | 0.20 ns |
| Hold clock skew | 0.05 ns |
| Max slew / cap / fanout violations | 0 / 0 / 0 |
| Setup / hold violation count | 0 / 0 |

The worst max-delay path starts at `rx_byte_count[3]` (`DFFE`) and ends at the
`rx_byte_count[3]` output port, i.e. it is an output-delay path, not an internal
register-to-register path. The tightest register-to-register path has even more
margin. Full paths: `reports/stages/6_finish.rpt`.

## Power

| Component | Power | Share |
|---|---|---|
| Internal | 34.5 µW | 53.7 % |
| Switching | 10.9 µW | 16.9 % |
| Leakage | 18.9 µW | 29.4 % |
| **Total** | **64.4 µW** | 100 % |

Sequential cells dominate (54 % of total) because the clock tree and 87
flip-flops dominate activity in a block this small. The estimate is vectorless
at the flow's default switching activity, not gate-level simulation.

## Routing

| Metric | Value |
|---|---|
| Detailed-route wirelength | 3946 µm |
| Vias | 3622 (all single-cut on nangate45) |
| DRC violations, iteration 0 → 3 | 70 → 37 → 26 → **0** |
| Antenna violations (global / detailed) | 0 / 0 |
| Antenna diodes inserted | 0 (no antenna cell in nangate45) |

The router needed four iterations to reach zero DRC; the wirelength settles at
3946 µm after iteration 1, so the cleanup iterations only move segments, not the
topology.

## Clock tree

| Metric | Value |
|---|---|
| Clock buffers / inverters | 10 / 6 |
| Setup skew | 0.20 ns |
| Hold skew | 0.05 ns |

| Clock distribution | Clock tree on layout |
|---|---|
| ![Clock distribution](../images/cts_clock.webp) | ![Clock tree layout](../images/cts_clock_layout.webp) |

## Synthesis cell mix (top cells)

| Cell | Count | Area (µm²) |
|---|---|---|
| DFFR_X1 | 72 | 383.04 |
| NAND2_X1 | 49 | 39.10 |
| MUX2_X1 | 47 | 87.51 |
| OAI21_X1 | 46 | 48.94 |
| AOI21_X1 | 38 | 40.43 |
| BUF_X1 | 36 | 28.73 |
| INV_X1 | 35 | 18.62 |
| NOR2_X1 | 28 | 22.34 |
| NAND3_X1 | 17 | 18.09 |
| DFFS_X1 | 15 | 79.80 |

Full breakdown: `reports/synth_stat.txt`; structural check: `reports/synth_check.txt`.

## Reliability

| Check | Result |
|---|---|
| IR drop VDD, worst / average | 0.23 mV / 0.12 mV (1.1 V nominal) |
| IR drop VSS, worst | 0.37 mV |
| Worst VDD at instance | 1.09977 V |
| Logic equivalence, post-CTS and final | Passed |

## Where each number comes from

| Question | File |
|---|---|
| Final timing, power, area | `reports/stages/6_finish.rpt` |
| Machine-readable QoR | `reports/metrics/6_report.json` |
| Per-stage metrics | `reports/metrics/*.json` |
| Stage STA reports | `reports/stages/*.rpt` |
| Routing DRC | `reports/stages/5_route_drc.rpt` (empty = clean) |
| Cell statistics | `reports/synth_stat.txt` |
| Layout screenshots | `images/` |
