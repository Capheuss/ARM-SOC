# ARM-SOC
### VLSI Design I — Fall 2024 · The University of Texas at Austin
### Contributors: Christopher Rodolph · Jason Kacines · Chieh-An Chen · Logan Liberty

---

## Overview

This project builds a small system-on-chip around the course's pipelined ARM processor core. The SoC has three main parts:
- a **Wishbone bus interface** that connects the ARM core to the rest of the system
- a **cache/memory controller** that manages a two-level cache hierarchy (L1 and L2) and main memory
- an **SSP (Synchronous Serial Port)** peripheral for serial communication, with transmit and receive FIFOs

We wrote the design in Verilog, verified it in simulation with ARM assembly test programs, and synthesized it with Synopsys Design Compiler on the 45 nm `gscl45nm` standard-cell library. The synthesized netlist was then prepared for automatic place-and-route (APR).

```
┌─────────────┐  addr/data/r/w    ┌──────────────────┐    Wishbone   ┌────────────────────────┐
│  ARM core   │ ────────────────> │  WBBI            │ ────────────> │  Cache/Memory          │
│  (phi1/2)   │ <──────────────── │  Wishbone bus    │ <──────────── │  Controller            │
└──────^──────┘    read data      │  interface       │    data/ack   │  + perf counters       │
       │ phi1/phi2                │  (Master/Slave)  │               └───┬───────┬────────┬───┘
┌──────┴──────┐    arm_pause      │                  │                   │       │        │
│  CMU        │ <──────────────── │                  │                   v       v        v
│  (clocks)   │                   └────────┬─────────┘               ┌──────┐┌──────┐┌────────┐
└──────^──────┘                            │                         │ L1 $ ││ L2 $ ││ Memory │
       │                                   │                         └──────┘└──────┘└────────┘
       │ ssp_intr[1:0]                     │ ssp_sel -> PSEL, ssp_w -> PWRITE
       │ (TX FIFO full                     │ data[7:0] <-> PWDATA / PRDATA
       │  stalls ARM)                      v (TX 0x10000, RX 0x10001)
       │                          ┌──────────────────┐
       │                          │  SSP             │
       └──────────────────────────┤  TX/RX FIFOs +   │ <──> SSPTXD / SSPRXD / SSPCLK / SSPFSS
                                  │  serial TX/RX    │
                                  └──────────────────┘
```

---

## Architecture

### Clock Management Unit — `rtl/CMU.v`
The CMU generates the two-phase, non-overlapping clocks (`phi1` and `phi2`) that the ARM core needs, using a single system clock. It can freeze both phases through `phi_enable`. This lets the Wishbone interface pause the processor while a bus transaction is in flight, and the SSP pause it while its transmit FIFO is full (`SSPTXINTR`).

### Wishbone Bus Interface (WBBI) — `rtl/WBBI.v`
WBBI bridges the ARM core's memory bus to a Wishbone-style bus.
- **Master:** turns the ARM's `memoryRead`/`memoryWrite`/`addressBus`/`dataBus` signals into Wishbone `cyc`/`stb`/`we`/`adr`/`dat` cycles. It only issues a request for memory and controller addresses (`0x000`–`0x81B`) or the SSP (`0x10000` transmit, `0x10001` receive).
- **Slave:** forwards memory and controller requests to the cache/memory controller and returns `ack` once it signals `transaction_done`. SSP requests go to the SSP instead: the slave raises `PSEL` for exactly one clock (the FIFOs push or pop on every edge it is high), writes only the low byte, and returns reads zero-padded to 32 bits. A write to a full transmit FIFO waits until there is room.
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
| `0x814` | Controller config | R / W |
| `0x818` | Cycle counter | R |

Config bit 0 enables the counters. Writing bit 1 invalidates both caches and resets the counters; that bit clears itself. The cycle counter models the latency of each access: 1 cycle for L1, 10 for L2 and 100 for memory.

The Wishbone interface accepts addresses `0x000`–`0x81B`: main memory plus the controller registers.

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
The SSP gives the SoC a serial communication port. It is modeled on ARM's PrimeCell SSP and uses a matching peripheral-bus interface (`PSEL`, `PWRITE`, `PWDATA`, `PRDATA`):
- **Transmit and receive FIFOs** (`FIFO.v`): four 8-bit entries each. The transmit FIFO raises `SSPTXINTR` when it is full and the receive FIFO raises `SSPRXINTR` when it is full, so software knows when to stop writing or start reading.
- **Transmit/receive logic** (`TXRXL.v`): serializes bytes from the transmit FIFO onto `SSPTXD`. It generates the serial clock (`SSPCLKOUT`) and frame-sync pulse (`SSPFSSOUT`) and controls the output enable (`SSPOE_B`). On the receive side it samples `SSPRXD` using `SSPCLKIN`/`SSPFSSIN` and pushes complete bytes into the receive FIFO.
- **Top level** (`SSP.v`): connects the two and starts a transmission whenever the transmit FIFO is not empty.

The SSP is a Wishbone slave at `0x10000` (write: transmit FIFO) and `0x10001` (read: receive FIFO), following the course's lab 3b interface. In `main.v` its serial outputs are looped back to its inputs, so bytes written to it come back in the receive FIFO.

---

## Verification

Test benches in `rtl/` exercise the controller on its own and with caches and memory attached:
- `CacheMemoryController_test.v`
- `CacheMemoryController_w_caches_test.v`
- `CacheMemoryController_w_caches_and_mem_test.v`

The full-system test environment is `rtl/main.v`. It runs ARM assembly programs from `images/` on the core, through the bus and cache hierarchy:
- `simple_instruction_test.asm` — basic instruction and memory test
- `test_perf_1_stride4.asm`, `test_perf_2_stride8.asm`, `test_perf_3_stride16.asm` — memory-access patterns with strides of 4, 8 and 16 bytes. Each one enables the performance counters and then measures L1/L2 hit and miss behavior and the cycle count.
- `test_ssp_loopback.asm` — writes `0x41`–`0x44` to the SSP, waits, and reads them back through the loopback into R0–R3.
- `test_template.asm` — template for new tests. It invalidates the caches, then resets and enables the counters.

`images/asm_arm` assembles a `.asm` program and prints the hex image, which `memoryFile.v` loads from `images/mem.data`.

### ARM core — `rtl/arm_core/`
The pipelined ARM core (datapath, control, register file, ALU, shifter, and the `models2/` cell library it is built from) was provided by the course; the file headers credit David Van Campenhout. It is kept separate from the team's RTL in `rtl/arm_core/`. `main.v` takes `test.config`, `signal.defs` and `signals2.defs` from there through `+incdir+arm_core` in `rtl/master`.

### How to run
```bash
cd images && ./asm_arm test_perf_1_stride4.asm > mem.data
cd ../rtl && vcs -full64 -f master && ./simv -gui
```
`main.v` has no `$finish`: run until the core reaches the `END` loop, then read the counters from R0–R5 (R5 is the cycle counter at `0x818`). Running the three perf tests (checked with Cadence Xcelium) gives:

| Test | Mem accesses | L1 hits | L1 misses | L2 hits | L2 misses | Cycles |
|---|---|---|---|---|---|---|
| `test_perf_1_stride4` | 90 | 38 | 52 | 22 | 30 | 3,258 |
| `test_perf_2_stride8` | 90 | 34 | 56 | 22 | 34 | 3,654 |
| `test_perf_3_stride16` | 90 | 34 | 56 | 19 | 37 | 3,924 |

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

`FinalProject_TOP.v` is the synthesized gate-level netlist of the full SoC, used for APR. `DVE_FIles/` contains the RTL snapshot and Design Compiler logs used for the timing and APR runs. The synthesis top, `DVE_FIles/TOP.v`, now includes the SSP, but the netlist and the numbers above predate that change and have not been regenerated yet.

---

## Repository Layout

```
ARM-SOC/
├── rtl/                 # SoC RTL, cache variants, SSP, test benches, main.v test environment
│   └── arm_core/        # Course-provided ARM core RTL and models2/ cell library
├── images/              # ARM assembly test programs and the assembler
├── Final_Analysis/      # Design Compiler area/timing/power reports
├── DVE_FIles/           # RTL snapshot + DC logs for timing/APR runs
└── FinalProject_TOP.v   # Synthesized gate-level netlist of the full SoC
```
