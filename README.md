# Group G15 – Task 15: ASIC Layout Submission

## 1. Design Information

- Task: Task 15 – System Bus and Data RAM Controller
- ASIC top module: `g15_asic_top`
- Process Design Kit: SkyWater SKY130
- Standard-cell library: `sky130_fd_sc_hd`
- EDA flow: OpenLane 2
- Clock frequency: 50 MHz
- Clock period: 20 ns

## 2. Submitted RTL

- `rtl/bus.v` – System bus address decoder and response multiplexer.
- `rtl/dmem_ctrl.v` – Data RAM controller logic.
- `rtl/g15_asic_top.v` – ASIC integration top module.
- `include/rv16_defs.vh` – Shared project definitions.

The RAM storage array is excluded from this ASIC implementation. The RAM controller exposes an external memory interface.

## 3. Physical Design Configuration

- Die sizing: Fixed-size fallback
- Die dimensions: 850 × 850 µm
- Configured core utilization: 40%
- Placement target density: 45%
- Input delay: 4 ns
- Output delay: 4 ns

Automatic die sizing was attempted but placement and I/O pin constraints prevented successful completion. The successful layout therefore uses a fixed 850 × 850 µm die.

## 4. Final Physical Design Results

| Parameter | Result |
|---|---:|
| Die area | 722,500 µm² |
| Core area | 693,405 µm² |
| Standard-cell area | 15,517.4 µm² |
| Final reported utilization | 2.24% |
| Standard-cell instances | 10,595 |
| Sequential cells | 1 |
| Memory macros | 0 |
| Unmapped cells | 0 |
| Routed wire length | 33,614 µm |

Note: The configured core utilization of 40% is not the same as the final reported standard-cell utilization of 2.24%.

## 5. Timing Results

Final timing metrics:

| Corner | Setup slack | Hold slack |
|---|---:|---:|
| TT nominal | +8.300 ns | +0.723 ns |
| SS nominal | +4.875 ns | +1.456 ns |
| FF nominal | +9.736 ns | +0.460 ns |

- Setup violations: 0
- Hold violations: 0
- Setup TNS: 0
- Hold TNS: 0

The final metrics also report maximum-slew and maximum-capacitance violations in some corners. These are disclosed rather than treated as clean sign-off.

## 6. Physical Verification

| Check | Result |
|---|---|
| Magic DRC | 0 errors |
| KLayout DRC | 0 errors |
| LVS | Clean |
| Antenna violations | 0 |
| Unmapped cells | 0 |
| Disconnected pins | 0 |

## 7. Submission Contents

- `rtl/` – ASIC RTL source files
- `include/` – Shared definitions
- `config/` – OpenLane configuration and timing constraints
- `layout/` – GDS, DEF, LEF, ODB, MAG, SDC and layout screenshot
- `reports/` – Final metrics, timing, DRC, LVS and antenna reports

## 8. Limitations and Notes

1. The RAM storage array is excluded; only the RAM controller logic and external memory interface are implemented in this ASIC top.
2. Automatic die sizing did not complete successfully because of placement and I/O pin constraints. A fixed 850 × 850 µm die was used for the successful run.
3. Final reported standard-cell utilization is approximately 2.24%, not 40%.
4. Maximum-slew and maximum-capacitance violations remain in some timing corners.


## 9. Final Layout

See `layout/g15_asic_top_layout.png` for the KLayout screenshot.

