# 4-Bit Parallel-In Serial-Out (PISO) Register

A synthesizable 4-bit Parallel-In Serial-Out (PISO) register implemented in Verilog HDL. This project demonstrates broadside parallel data loading and sequential serial bit transmission over a single-channel output line.

---

## 📁 Repository Structure

```text
piso-4bit-register/
├── rtl/
│   └── piso_4bit.v        
├── tb/
│   └── tb_piso_4bit.v      
└── docs/
    └── simulation_waveform.png

---

## Design Specifications
1. Word Width: 4-bit
2. Control Modes: 1-bit selection (1=Parallel Load, 0=Serial Shift Out)
3. Reset Type: Asynchronous, Active-Low (rst_n)
4. Trigger Edge: Rising edge of clock (posedge clk)
5. Hardware Target: Synthesizable logic gate structure

---

## Toolchain Used
1. Editor: VS Code
2. Simulation Engine: ModelSim
3. Lanuage: Verilog HDL (IEEE 1364-2005)

---

##STEPS
1. Open ModelSim and create the physical library directory by executing vlib work in the console.
2. Compile both the design file and the testbench using the command vlog piso_4bit.v        tb_piso_4bit.v.
3. Load the testbench into the simulation environment by running vsim work.tb_piso_4bit.
4. Right-click your design signals in the Objects panel and select
and Add to -> Wave -> Signals in Region.
4. Execute run -all in the console to run the testbench vectors, then press F to zoom full and display the complete waveform timeline.