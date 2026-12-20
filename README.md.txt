# UART Receiver (RX) Debugging Challenge

## Project Overview

This project focuses on identifying and debugging a timing issue in a UART receiver implemented using Verilog HDL.

The receiver is designed to receive serial data using the UART 8N1 communication protocol. However, due to an incorrect sampling delay in the receiver FSM, the received data does not match the transmitted data.

The objective is to identify the root cause, modify the RTL design, and verify the corrected implementation using a SystemVerilog testbench.

## Problem Specifications

| Parameter | Value |
|---|---|
| Clock Frequency | 50 MHz |
| Baud Rate | 115200 |
| Clock Period | 20 ns |
| Bit Period | Approximately 8.68 µs |
| Protocol | UART |
| Data Width | 8 bits |
| Parity | None |
| Stop Bits | 1 |
| Transmitted Data | 0xA5 |
| Expected Received Data | 0xA5 |
| Actual Received Data | 0xD2 |

## Bug Description

The UART receiver uses a finite state machine with the following states:

- IDLE
- START
- DATA

After detecting the falling edge of the start bit, the receiver waits for an incorrect amount of time before entering the DATA state.

As a result, the receiver samples the incoming serial data at incorrect positions, causing data corruption.

## Debugging Objectives

1. Understand the UART 8N1 communication protocol.
2. Calculate the clock cycles required for one UART bit.
3. Identify the incorrect sampling delay in the START state.
4. Understand why UART data must be sampled near the centre of each bit.
5. Modify the receiver RTL to correct the sampling timing.
6. Verify the corrected design using a SystemVerilog testbench.

## Clock Cycle Calculation

Given:

- Clock frequency = 50 MHz
- Baud rate = 115200

Clock period:

Tclk = 1 / 50 MHz = 20 ns

UART bit period:

Tbit = 1 / 115200 = 8.6805 µs

Clock cycles per bit:

BIT_CNT = 50,000,000 / 115200

BIT_CNT ≈ 434 cycles

Half-bit delay:

HALF_BIT_CNT = 434 / 2 = 217 cycles

The receiver should validate the start bit after approximately 217 clock cycles and sample the first data bit after another 434 clock cycles.

## Root Cause

The original RTL waits for a complete bit period in the START state instead of waiting for half a bit period.

This shifts the first data sampling position and causes incorrect data reception.

## Solution

The START-state timing is modified to:

1. Wait for half a bit period.
2. Verify that the RX line is still LOW.
3. Reset the counter.
4. Move to the DATA state.
5. Sample each data bit at one-bit intervals.

The corrected design also requires proper stop-bit checking and a valid-data indication.

## Verification Plan

The testbench should verify:

- Reception of 0xA5.
- Reception of 0x55.
- Reception of 0xAA.
- Reception of 0x00.
- Reception of 0xFF.
- Rejection of false start pulses.
- Detection of an invalid stop bit.

## Project Files

| File | Description |
|---|---|
| `uart_rx_buggy.v` | Original UART receiver containing the timing bug |
| `uart_rx_fixed.v` | Corrected UART receiver |
| `uart_rx_tb.sv` | SystemVerilog verification testbench |
| `buggy_waveform.png` | Waveform showing the original issue |
| `fixed_waveform.png` | Waveform showing corrected operation |

## Expected Result

For a transmitted data byte of 0xA5:

Expected RX data = 0xA5

The corrected receiver should capture the transmitted byte correctly and assert its data-valid signal.

## Key Learning Outcomes

- UART serial communication.
- FSM-based RTL design.
- Baud-rate timing calculations.
- Counter-based timing control.
- Nonblocking assignment behaviour.
- RTL debugging.
- SystemVerilog testbench development.
- Waveform analysis.

## Tools

- Verilog HDL
- SystemVerilog
- QuestaSim / ModelSim
- GTKWave

---

**Project Type:** RTL Design and Verification  
**Interface:** UART Receiver  
**Focus:** Timing Bug Identification and Verification