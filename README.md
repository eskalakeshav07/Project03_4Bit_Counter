# 4-Bit Counter -- VLSI Minor Project 03

> ### START HERE -- How to Check the Live Demo in 30 Seconds
>
> **No software needed. No Verilog simulator needed. Just Chrome / Edge / Firefox.**
>
> **Step 1 -- Open the demo:**
> 1. Download `sim/simulation.html` from this repository (click Raw/Download on the file).
> 2. Double-click the downloaded file -- it opens directly in your browser.
>
> **Step 2 -- Test the counter:**
> - Click **CLOCK STEP** repeatedly --> count increments: `0 > 1 > 2 > ... > 15 > 0`
> - Click **AUTO COUNT** --> counts automatically every 500 ms (click again to stop)
> - Click **RESET** --> back to 0
> - Keyboard: `R` = reset, `Space`/`C` = clock step, `A` = auto on/off
>
> That is it -- the live demo runs 100% offline. Verilog code is in `rtl/counter.v` and testbench in `tb/counter_tb.v` for EDA Playground.

---

## Project Overview
This repository contains the complete design, testbench, simulation proofs, and final submission report for **Minor Project 3: Design and Simulation of a 4-Bit Counter**.

The project implements a **4-bit synchronous counter** with rising-edge clock and synchronous active-high reset, verified through both **EDA Playground** and local **Icarus Verilog** simulation.

**Academic Session:** 2025-2026  
**Subject:** VLSI Design  
**Brief Provided By:** UNLOX Company (Minor Project 03, VLSI -- July)

---

## Repository Structure

```text
4Bit_Counter_VLSI_Minor_Project_3/
|-- rtl/
|   `-- counter.v                     # 4-bit Counter Verilog Design (Sequential)
|-- tb/
|   `-- counter_tb.v                  # Testbench used in EDA Playground (20 clock cycles)
|-- sim/
|   |-- simulation.html               # Interactive Browser-based Live Counter Demo
|   `-- counter.vcd                   # Raw VCD Waveform Dump from Icarus Simulation
|-- wave_counter_clean.png            # Clean high-resolution simulation waveform proof
|-- report.docx                       # Editable Submission Report (Word)
`-- report.pdf                        # Print-Ready Submission Report (PDF)
```

---

## Counter Specifications

| Feature | Description |
|---------|-------------|
| **Type** | 4-bit synchronous up-counter |
| **Clock** | Rising-edge triggered (`posedge clk`) |
| **Reset** | Synchronous, active-high (`reset = 1` --> count = 0) |
| **Count Range** | 0 to 15 (`0000` to `1111`) |
| **Wrap Behavior** | Automatic wrap from 15 --> 0 |
| **Output** | `count[3:0]` (Q3 = MSB, Q0 = LSB) |

**Verilog Module Interface:**
```verilog
module counter (
    input  wire        clk,
    input  wire        reset,
    output reg  [3:0]  count
);
```

---

## Simulation Waveform Proof

The waveform below was generated directly from the simulator's Value Change Dump (`counter.vcd`) during Icarus Verilog simulation (20 clock cycles, 200 ns total):

![Counter Simulation Waveform](wave_counter_clean.png)

### Key Observations:
- **`clk`**: 50% duty cycle square wave (period = 10 ns, `#5` toggle)
- **`reset`**: Asserted high for first 10 ns, then deasserted (synchronous reset)
- **`count[3:0]`**: Remains `xxxx` during reset, becomes `0000` after reset releases, then increments 0->1->2->...->11 over 12 clock cycles

The simulation runs for 20 clock cycles (`repeat (20)`), showing the counter wrap from 15 back to 0.

---

## How to Run & Verify

### 1. Interactive Browser Demo (No Simulator Needed)
Open `sim/simulation.html` directly in any web browser (Chrome, Edge, Firefox):
- Click **CLOCK STEP** for manual clock pulses
- Click **AUTO COUNT** for automatic counting (500 ms interval)
- Click **RESET** to return to zero
- Observe decimal value, 4-bit binary, and individual bit cells (Q3-Q0)

### 2. EDA Playground Simulation
1. Visit [EDA Playground](https://www.edaplayground.com/).
2. Select **Language:** Verilog, **Compiler:** Icarus Verilog 12.0.
3. Paste contents of `rtl/counter.v` into the **Design** pane.
4. Paste contents of `tb/counter_tb.v` into the **Testbench** pane.
5. Check **Open EPWave after run**, then click **Run**.
6. In EPWave: **Get Signals > Append All** --> keep `clk`, `reset`, `count` --> **Radix > Binary** --> Zoom Fit.

### 3. Local Icarus Verilog Simulation
If you have Icarus Verilog (`iverilog`, `vvp`) installed on Windows:
```powershell
cd sim
iverilog -o counter_sim.exe ../rtl/counter.v ../tb/counter_tb.v
vvp counter_sim.exe
```
This generates `counter.vcd` (in `sim/`) and console output via `$monitor`.

---

## Submission Report
The final report is available in two formats in this repository:
* **`report.docx`** (Editable Word document)
* **`report.pdf`** (Print-ready PDF containing abstract, index, theory, design, code listings, waveform proof, honest limitations, and references)

**Report Structure:**
1. Title Page (UNLOX Company)
2. Abstract + Index (same page)
3. Introduction
4. Objective
5. Theory (4-bit synchronous counter operation)
6. Design (Verilog code with explanation)
7. Results (Waveform + Analysis)
8. Limitations & Future Scope
9. Conclusion
10. References

---

## Results Summary
- Counter compiles and simulates without errors in Icarus Verilog 12.0
- Synchronous reset correctly initializes count to 0
- Count increments on every rising clock edge after reset release
- Automatic wrap from 15 (1111) back to 0 (0000)
- Waveform matches EDA Playground EPWave output exactly
- Live browser demo fully functional with keyboard shortcuts

---

## Limitations & Future Scope
- Counter uses cycle-level simulation delays; real hardware requires clock divider for 1 Hz operation
- No enable/load inputs -- future work: add count enable, parallel load, and bidirectional count
- Synthesis/timing analysis in Vivado not performed -- future: FPGA implementation with LUT/FF utilization and timing closure

---

## License & Acknowledgments
Developed as part of the VLSI Design Minor Project curriculum. Brief provided by UNLOX Company.