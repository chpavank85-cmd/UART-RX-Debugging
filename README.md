# RTL Debugging Challenges

### Learning RTL Design and Verification Through Practical Debugging

This repository documents my journey of improving my RTL design and verification skills through practical debugging challenges.

Instead of only studying Verilog and SystemVerilog concepts, I am working with buggy RTL designs, identifying functional and timing issues, understanding their root causes, implementing fixes, and verifying the corrected designs through simulation.

My goal is to develop a strong foundation in **RTL Design, Functional Verification, Debugging, and Waveform Analysis**.

---

## What This Repository Contains

Each debugging challenge follows a practical engineering workflow:

1. **Problem Identification** – Understand the design specification and observe the incorrect behaviour.
2. **RTL Analysis** – Analyse the Verilog code and identify potential design issues.
3. **Root Cause Analysis** – Understand why the design is not behaving as expected.
4. **RTL Correction** – Modify the design to fix the identified issue.
5. **Testbench Development** – Create test cases using SystemVerilog.
6. **Simulation and Debugging** – Analyse simulation results and waveforms.
7. **Verification** – Compare actual results with expected results.

---

## Debugging Challenge Series

I will continuously add new challenges as I progress.

| No. | Challenge | Main Concepts | Status |
|---|---|---|---|
| 01 | UART RX Timing Bug | UART, FSM, Baud Rate, Counter Logic, Sampling | Completed |

*More challenges will be added as I work through them.*

---

## Repository Structure

```text
RTL-Debugging-Challenges/
│
├── README.md
│
├── Challenge-01-UART-RX/
│   ├── README.md
│   ├── Problem/
│   │   └── problem_statement.md
│   ├── RTL/
│   │   ├── uart_rx_buggy.v
│   │   └── uart_rx_fixed.v
│   ├── Testbench/
│   │   └── uart_rx_tb.sv
│   └── Waveforms/
│       ├── buggy_waveform.png
│       └── fixed_waveform.png
│
├── Challenge-02/
│   └── ...
│
└── Challenge-03/
    └── ...
```

---

## Skills I Am Developing

- Verilog HDL
- SystemVerilog
- RTL Design and Debugging
- Finite State Machines (FSM)
- Timing Analysis
- Counter and Sequential Logic
- Testbench Development
- Functional Verification
- Simulation and Waveform Analysis
- Problem-Solving and Root Cause Analysis

---

## Tools and Technologies

- **HDL:** Verilog, SystemVerilog
- **Simulation:** Vivado Simulator (XSim), QuestaSim / ModelSim
- **Waveform Analysis:** GTKWave
- **Version Control:** Git and GitHub

---

## My Learning Approach

I believe understanding why a design fails is just as important as knowing how to implement it correctly.

For every challenge, I aim to document:

- What was the problem?
- Why did the original RTL fail?
- How did I identify the root cause?
- What changes fixed the issue?
- How did I verify the corrected design?

I will maintain this repository as a record of my practical learning, debugging experience, and progress towards becoming an RTL Design and Verification Engineer.

---

## Progress

This is an ongoing learning project. New debugging challenges, RTL implementations, testbenches, waveforms, and verification results will be added regularly.

**The objective is not just to write RTL that works, but to understand, debug, and verify why it works.**
