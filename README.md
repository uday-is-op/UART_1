<p align="center">
  <img src="https://img.shields.io/badge/HDL-Verilog-543978" alt="Verilog" />
  <img src="https://img.shields.io/badge/Protocol-UART-0A7B83" alt="UART" />
  <img src="https://img.shields.io/badge/Data%20width-8--bit-blue" alt="8-bit data" />
</p>

## Signal flow

```mermaid
flowchart LR
    CLK[System clock and reset] --> BRG[Baud-rate enable generator]
    BRG -->|tx_en| TX[Transmitter]
    BRG -->|rx_en| RX[Receiver]
    DATA[tx_data and tx_start] --> TX
    TX -->|serial tx| PIN[Serial link]
    PIN -->|serial rx| RX
    RX -->|rx_data and rx_done| DATAOUT[Received data interface]
```

# UART Transmitter and Receiver

A Verilog UART implementation with separate transmit and receive datapaths, a baud-rate enable generator and a top-level module connecting the blocks.

## Features

- 8-bit transmit data input.
- Serial TX output and transmitter busy status.
- Serial RX input and 8-bit received data output.
- Receive-ready flag with a clear input.
- Separate baud-rate enables for transmit and receive logic.
- Finite-state-machine-based TX and RX control.

## Architecture

```text
                 +----------------+
 clk, rst ------>|  baudrate_gen  |---- tx_en
                 |                |---- rx_en
                 +----------------+
                         |
       +-----------------+-----------------+
       |                                   |
+--------------+                    +--------------+
| transmitter  |                    |   receiver   |
|              |                    |              |
| tx_data      |                    | rx           |
| tx_start     |                    | rx_clr       |
| tx           |                    | rx_data      |
| tx_busy      |                    | rx_done      |
+--------------+                    +--------------+
```

## Source files

| File | Purpose |
|---|---|
| `UART_top.v` | Connects the baud generator, transmitter and receiver |
| `baudrate_gen.v` | Generates periodic TX and RX clock-enable pulses |
| `transmitter.v` | Serialises an 8-bit word using an FSM |
| `reciever.v` | Samples incoming serial data and raises the ready flag |

## Interface

The top-level module is `uart_top`. It accepts `clk`, `rst`, `tx_data`, `tx_start`, `rx` and `rx_clr`. Outputs include `tx`, `tx_busy`, `rx_data` and `rx_done`.

## Simulation and verification

Use a Verilog simulator such as Icarus Verilog or Questa/ModelSim. A useful testbench should:

1. Reset the design.
2. Transmit known byte patterns.
3. Loop TX back to RX or drive RX independently.
4. Check received bytes and ready-flag behaviour.
5. Test back-to-back transfers and reset during idle.

## Important configuration note

The baud-rate counter terminal values in `baudrate_gen.v` determine the generated enable rates. Confirm these values against the actual input clock frequency and desired UART baud rate before using the design on hardware.

---
