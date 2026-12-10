# ⌚ Digital Watch Controller — FSM Front-End Design

A Verilog implementation of a 4-digit (`hh:mm`), 24-hour digital watch controller driven by an FSM and operated with only **two push-buttons**. The design is inspired by the CASIO QW-1275 module, but implements only the features required by the project specification.

> **Course project:** *Project 1 — FSM Front-End Design* (team of 3)

---

## 📑 Table of Contents

- [Overview](#-overview)
- [Features](#-features)
- [Modes & Button Behavior](#-modes--button-behavior)
- [FSM Design](#-fsm-design)
- [Interface](#-interface)
- [Repository Structure](#-repository-structure)
- [Getting Started](#-getting-started)
- [Verification](#-verification)
- [Simulation Results](#-simulation-results)
- [Team](#-team)

---

## 🔍 Overview

The watch controller is a front-end FSM that:

1. Keeps and displays the current time in `hh:mm` (24h) format.
2. Lets the user set the time and an alarm, one digit at a time.
3. Provides a stopwatch (`mm:ss`) with start/stop and split-time.
4. Is controlled by just two buttons: **`mode`** and **`set`**.

All required peripherals (display driver, 1 Hz tick / clock source, buzzer, button debouncing) and their interfaces are **assumed** to exist; this project focuses on the control FSM and datapath behind them.

---

## ✨ Features

- 4 operating modes: Normal, Set Time, Set Alarm, Stopwatch
- Digit-by-digit editing, left → right (`H₁ H₀ : M₁ M₀`)
- 24-hour format with valid-range handling (hours `00–23`, minutes `00–59`)
- Stopwatch in `mm:ss` with start/stop and split-time display
- Single-bit-per-button interface (debounced, edge-detected pulses assumed)
- Self-checking testbench with automatic pass/fail reporting

---

## 🎛 Modes & Button Behavior

| Button | Function |
|--------|----------|
| **`mode`** | Cycles sequentially through the 4 modes, and advances through the digits when in a set mode |
| **`set`**  | Increments the currently selected digit (in set modes) |

### Mode sequence

```
 ┌────────┐   mode   ┌───────────┐   mode   ┌─────────────┐   mode   ┌───────────┐
 │ NORMAL │ ───────▶ │ SET TIME  │ ───────▶ │  SET ALARM  │ ───────▶ │ STOPWATCH │
 └────────┘          └───────────┘          └─────────────┘          └───────────┘
      ▲                                                                     │
      └─────────────────────────────── mode ────────────────────────────────┘
```

### Per-mode behavior

| Mode | Display | `mode` button | `set` button |
|------|---------|---------------|--------------|
| **Normal** | Current time `hh:mm` | Go to Set Time | — |
| **Set Time** | Time with selected digit active | Select next digit (L→R); after last digit, go to Set Alarm | Increment selected digit |
| **Set Alarm** | Alarm time `hh:mm` with selected digit active | Select next digit (L→R); after last digit, go to Stopwatch | Increment selected digit |
| **Stopwatch** | Elapsed time `mm:ss` | Go to Normal | Start / Stop / Split *(see design notes)* |

> 📝 **Design note:** Update the table above to match your final FSM (e.g., how split and clear are triggered with a single `set` button, and whether the alarm triggers while in other modes).

---

## 🧠 FSM Design

*Add your FSM diagram here, e.g. `docs/fsm_diagram.png`.*

```markdown
![FSM Diagram](docs/fsm_diagram.png)
```

Suggested content for this section:

- State list and encoding (e.g., `NORMAL`, `SET_TIME_D0..D3`, `SET_ALARM_D0..D3`, `SW_IDLE`, `SW_RUN`, `SW_SPLIT`, `SW_STOP`)
- State transition table
- Output logic (display select, digit-blink/select, alarm trigger)
- Block diagram of the full system (FSM + time counters + alarm register + stopwatch counter + display mux)

---

## 🔌 Interface

*Adjust to match your top-level module.*

| Signal | Dir | Width | Description |
|--------|-----|-------|-------------|
| `clk` | in | 1 | System clock |
| `rst_n` | in | 1 | Active-low reset |
| `tick_1hz` | in | 1 | 1-second enable pulse (assumed peripheral) |
| `btn_mode` | in | 1 | Debounced `mode` button pulse |
| `btn_set` | in | 1 | Debounced `set` button pulse |
| `disp_digits` | out | 16 | Four BCD digits to the display driver |
| `mode_out` | out | 2 | Current mode (for display/indicator) |
| `digit_sel` | out | 2 | Digit currently being edited |
| `alarm_out` | out | 1 | Alarm active (to buzzer) |

---

## 📂 Repository Structure

```
.
├── README.md
├── docs/
│   ├── Gxx_project1.pdf        # Full project report
│   ├── fsm_diagram.png         # FSM diagram
│   └── system_diagram.png      # System block diagram
├── rtl/
│   └── watch_controller.v      # RTL design
├── tb/
│   └── watch_controller_tb.v   # Self-checking testbench
├── sim/
│   ├── run.do                  # Simulation script
│   └── waveforms/              # Waveform screenshots / outputs
└── files/                      # Other source and output files
```

*Rename files/folders to match your actual layout.*

---

## 🚀 Getting Started

### Prerequisites

- A Verilog simulator (e.g., QuestaSim / ModelSim, Icarus Verilog, or Vivado XSim)

### Run the simulation

**ModelSim / QuestaSim**

```bash
vlib work
vlog rtl/*.v tb/*.v
vsim -c work.watch_controller_tb -do "run -all; quit"
```

**Icarus Verilog + GTKWave**

```bash
iverilog -o sim.out rtl/*.v tb/*.v
vvp sim.out
gtkwave dump.vcd
```

---

## ✅ Verification

### Test strategy

The testbench applies directed scenarios and compares DUT outputs against a reference model/expected values, printing `PASS`/`FAIL` automatically.

### Test scenarios

| # | Scenario | Expected result |
|---|----------|-----------------|
| 1 | Reset | Time = `00:00`, mode = Normal |
| 2 | Normal timekeeping | Time advances correctly, including minute and hour rollover and `23:59 → 00:00` |
| 3 | Mode cycling | `mode` walks Normal → Set Time → Set Alarm → Stopwatch → Normal |
| 4 | Set time, each digit | `set` increments the selected digit; `mode` moves L→R; values wrap/limit correctly |
| 5 | Set time, invalid ranges | Hours never exceed `23`, minutes never exceed `59` |
| 6 | Set alarm | Alarm register updates independently of the current time |
| 7 | Alarm trigger | `alarm_out` asserts when time matches alarm |
| 8 | Stopwatch start/stop | Counts in `mm:ss`, holds when stopped |
| 9 | Stopwatch split | Display freezes on split while internal count continues |
| 10 | Stopwatch rollover | Behaves correctly at maximum count |
| 11 | Time keeps running in other modes | Normal time is not lost while editing or using the stopwatch |

*Edit this list to reflect your final test plan.*

---

## 📊 Simulation Results

*Add waveform screenshots and comments here.*

```markdown
![Waveform](sim/waveforms/waveform_normal_mode.png)
```

Suggested sections: normal mode, set time, set alarm, stopwatch (start/stop/split), and the final PASS/FAIL transcript.

---

## 👥 Team

| Name | Email | Role |
|------|-------|------|
| *Member 1* | *email* | *e.g., FSM design* |
| *Member 2* | *email* | *e.g., RTL* |
| *Member 3* | *email* | *e.g., Testbench* |

**Department:** *Your department / university*

---

## 📜 License

This project was developed for educational purposes. Add a license (e.g., MIT) if you plan to share it publicly.
