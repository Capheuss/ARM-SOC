# ARM-SOC
### VLSI Design I — Fall 2024 · The University of Texas at Austin
### Contributors: Christopher Rodolph · Jason Kacines · Chieh-An Chen · Logan Liberty

---

## Overview

This project builds a small system-on-chip around the course's pipelined ARM processor core. The ARM core talks to memory through a **Wishbone bus interface**. Behind the bus, a **cache/memory controller** manages a two-level cache hierarchy (L1 and L2) and main memory. The repository also includes an **SSP (Synchronous Serial Port)** peripheral with transmit/receive FIFOs.

We wrote the design in Verilog, verified it in simulation with ARM assembly test programs, and synthesized it with Synopsys Design Compiler on the 45 nm `gscl45nm` standard-cell library. The synthesized netlist was then prepared for automatic place-and-route (APR).

```
 ┌───────────┐  addr/data/r/w   ┌──────────────────────┐   Wishbone    ┌────────────────────────┐
 │  ARM core │ ───────────────▶ │  WBBI                │ ────────────▶ │  Cache/Memory          │
 │ (phi1/2)  │ ◀─────────────── │  Wishbone Bus        │ ◀──────────── │  Controller            │
 └─────▲─────┘   arm_pause      │  Interface           │  data/ack     │  + perf counters       │
       │                        │  (Master ◀──▶ Slave) │               └───┬───────┬───────┬────┘
 ┌─────┴─────┐                  └──────────────────────┘                   │       │       │
 │  CMU      │  two-phase clocks; stalls the core while                    ▼       ▼       ▼
 │ (clocks)  │  a memory transaction is in flight                    ┌───────┐┌───────┐┌────────┐
 └───────────┘                                                       │  L1 $ ││  L2 $ ││ Memory │
                                                                     └───────┘└───────┘└────────┘
```

---

## Architecture

### Clock Management Unit — `rtl/CMU.v`
The CMU generates the two-phase, non-overlapping clocks (`phi1` and `phi2`) that the ARM core needs, using a single system clock. It can freeze both phases through `phi_enable`. This lets the Wishbone interface pause the processor while a memory transaction is in flight.

### Wishbone Bus Interface (WBBI) — `rtl/WBBI.v`
WBBI bridges the ARM core's memory bus to a Wishbone-style bus.
- **Master:** turns the ARM's `memoryRead`/`memoryWrite`/`addressBus`/`dataBus` signals into Wishbone `cyc`/`stb`/`we`/`adr`/`dat` cycles. It only issues a request when the address falls in the valid range (`0x000`–`0x817`).
- **Slave:** forwards each request to the cache/memory controller and returns `ack` once the controller signals `transaction_done`.
- It asserts `arm_pause` to stall the core until the transaction completes.

### Cache/Memory Controller — `rtl/CacheMemoryController.v`
A state machine (wait for request → set access address → handle misses → read/write cache → return data) that services each Wishbone request against the cache hierarchy:
- It checks L1 first, then L2, then main memory.
- On a miss, it fills whole cache lines from the next level: 2 words per L1 line, 4 words per L2 line. It also handles evictions.
- It drives a shared address/data bus to L1, L2 and memory, with separate enable and read/write controls for each.
- It contains **memory-mapped performance counters** that ARM programs can read and write:

| Address | Register | Access |
|---|---|---|
| `0x800` | Memory access counter | R |
| `0x804` | L1 hit counter | R |
| `0x808` | L1 miss counter | R |
| `0x80C` | L2 hit counter | R |
| `0x810` | L2 miss counter | R |
| `0x814` | Cycle counter / controller config | R / W |

Config bit 0 enables the counters. Writing bit 1 invalidates both caches and resets the counters; that bit clears itself. The cycle counter models the latency of each access: 1 cycle for L1, 10 for L2 and 100 for memory.

### Caches — `rtl/L1Cache*.v`, `rtl/L2*Cache*.v`
We implemented and compared several cache organizations:

| File | Level | Organization | Line size | Replacement |
|---|---|---|---|---|
| `L1Cache.v` | L1 | 4 sets, direct-mapped | 8 B | — |
| `L1Cache_2WayFIFO.v` | L1 | 4 sets × 2 ways | 8 B | FIFO |
| `L1Cache_2WayLRU.v` | L1 | 2 sets × 2 ways | 16 B | LRU |
| `L2Cache.v` | L2 | 8 sets × 2 ways | 16 B | — |
| `L2_Cache_8WayFIFO.v` | L2 | 4 sets × 8 ways | 16 B | FIFO |
| `L2Cache_8WayLRU.v` | L2 | 4 sets × 8 ways | 16 B | LRU |

The top-level SoC uses `L1Cache.v` and `L2Cache.v`. The other variants share the same module interface, so they can be swapped in.

### Main Memory — `rtl/memoryFile.v`
This is a 2 KB synchronous memory model for addresses `0x000`–`0x7FF`. It is loaded from the assembled test program (`images/mem.data`).

### SSP Peripheral — `rtl/SSP.v`, `rtl/TXRXL.v`, `rtl/FIFO.v`
The SSP is a synchronous serial port with a PrimeCell-style interface (`PSEL`, `PWRITE`, `PWDATA`, `PRDATA`). It has 4-entry transmit and receive FIFOs, transmit/receive logic with frame-sync and serial clock generation, and TX/RX interrupt outputs. The SSP is not instantiated in `main.v`.

---

## Verification

Test benches in `rtl/` exercise the controller on its own and with caches and memory attached:
- `CacheMemoryController_test.v`
- `CacheMemoryController_w_caches_test.v`
- `CacheMemoryController_w_caches_and_mem_test.v`

The full-system test environment is `rtl/main.v`. It runs ARM assembly programs from `images/` on the core, through the bus and cache hierarchy:
- `simple_instruction_test.asm` — basic instruction and memory test
- `test_perf_1_stride4.asm`, `test_perf_2_stride8.asm`, `test_perf_3_stride16.asm` — memory-access patterns with strides of 4, 8 and 16 bytes. Each one enables the performance counters and then measures L1/L2 hit and miss behavior.
- `test_template.asm` — template for new tests. It invalidates the caches, then resets and enables the counters.

`images/asm_arm` assembles a `.asm` program into `mem.data`.

> **Note:** the ARM core's RTL was provided by the course. It is not stored in this repository. `rtl/src.ex` creates symlinks to it from the course directory on the UT ECE servers.

---

## Synthesis Results

Synopsys Design Compiler, `gscl45nm` library, 1.1 ns clock. All designs met timing (slack ≥ 0). Reports are in `Final_Analysis/`.

| Design | Cell area (µm²) |
|---|---|
| Cache/Memory Controller | 7,756 |
| L1 — direct-mapped | 7,292 |
| L1 — 2-way LRU | 7,923 |
| L1 — 2-way FIFO | 15,005 |
| L2 — 2-way | 46,265 |
| L2 — 8-way FIFO | 90,818 |
| L2 — 8-way LRU | 93,697 |
| **Full SoC (`TOP`)** | **427,813** |

The full SoC's total power was reported at about **287.6 mW**.

`FinalProject_TOP.v` is the synthesized gate-level netlist of the full SoC, used for APR. `DVE_FIles/` contains the RTL snapshot and Design Compiler logs used for the timing and APR runs.

---

## Repository Layout

```
ARM-SOC/
├── rtl/                 # SoC RTL, cache variants, SSP, test benches, main.v test environment
├── images/              # ARM assembly test programs and the assembler
├── Final_Analysis/      # Design Compiler area/timing/power reports
├── DVE_FIles/           # RTL snapshot + DC logs for timing/APR runs
└── FinalProject_TOP.v   # Synthesized gate-level netlist of the full SoC
```
