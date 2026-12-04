# MPU

**Custom AI accelerator — engineered from the logic gate up.**

`SystemVerilog` · `RTL` · `INT8` · `Binary Weights` · `Discrete Logic`

## Overview

MPU is a hardware engineering project focused on designing, implementing, and verifying a custom AI accelerator optimized for low-precision neural network computation.

The architecture targets binary-weight matrix-vector operations with signed INT8 activations, replacing conventional multiplication in the dot-product datapath with conditional negation and addition.

The project explores the complete hardware development process, from numerical representation and RTL design to microarchitecture, memory management, host communication, and physical implementation using discrete digital logic.

## Contributors

<!-- ALL-CONTRIBUTORS-LIST:START - Do not remove or modify this section -->
<!-- prettier-ignore-start -->
<!-- markdownlint-disable -->
<table>
  <tbody>
    <tr>
      <td align="center" valign="top" width="14.28%"><a href="https://github.com/Lieth-gh"><img src="https://avatars.githubusercontent.com/u/184989905?v=4" width="100px;" alt="Lieth-gh"/><br /><sub><b>Lieth-gh</b></sub></a><br /><a href="#infra-Lieth-gh" title="Infrastructure (Hosting, Build-Tools, etc)">🚇</a> <a href="#doc-Lieth-gh" title="Documentation">📖</a></td>
      <td align="center" valign="top" width="14.28%"><a href="https://github.com/anas-lowlevel"><img src="https://avatars.githubusercontent.com/u/298854046?v=4" width="100px;" alt="anas-lowlevel"/><br /><sub><b>anas-lowlevel</b></sub></a><br /><a href="#infra-anas-lowlevel" title="Infrastructure (Hosting, Build-Tools, etc)">🚇</a> <a href="#test-anas-lowlevel" title="Tests">⚠️</a> <a href="#code-anas-lowlevel" title="Code">💻</a></td>
    </tr>
  </tbody>
</table>

<!-- markdownlint-restore -->
<!-- prettier-ignore-end -->

<!-- ALL-CONTRIBUTORS-LIST:END -->

## Design Philosophy

- Build from fundamental digital logic.
- Reduce unnecessary arithmetic complexity.
- Prioritize correctness before performance.
- Exploit parallelism through dedicated hardware.
- Maintain explicit, predictable control over execution.
- Verify every subsystem independently before integration.
- Bridge the gap between RTL simulation and physical hardware.

## Target Architecture

| Specification | Proposed design |
|---|---|
| Compute architecture | Parallel matrix-vector accelerator |
| Compute lanes | 64 |
| Activation precision | Signed INT8 |
| Weight precision | 1-bit, representing −1 or +1 |
| Arithmetic | Conditional negation and addition |
| Reduction | Pipelined adder tree |
| Accumulation | Wide signed accumulator |
| Control | Programmable microcoded sequencer |
| Instruction width | 64-bit, provisional |
| Memory | SRAM and SDRAM |
| Host interface | FT601 USB 3.0 FIFO |
| RTL language | SystemVerilog |
| Physical implementation | Discrete digital logic |
| Target clock frequency | 50–66 MHz, subject to validation |

Specifications are architectural targets and remain subject to engineering review.

## System Architecture

The MPU architecture is divided into five principal subsystems.

### 1. Compute Engine

The arithmetic core responsible for neural network computation.

- Parallel conditional negation units
- 64-lane dot-product engine
- Balanced reduction tree
- Pipelined arithmetic stages
- Multi-block accumulation
- Output scaling and rounding

### 2. Control Unit

A programmable microcoded sequencer responsible for coordinating accelerator operations.

- Program counter
- Instruction register
- Instruction decoder
- Execution state machine
- Datapath scheduling
- Memory synchronization

### 3. Memory Subsystem

Responsible for storing and transporting instructions, model weights, activations, and computation results.

- SRAM interface
- SDRAM controller
- Packed binary-weight storage
- Data buffering
- Memory transaction management
- Bandwidth optimization

### 4. Host Interface

Provides communication between the accelerator and an external host computer.

- FT601 FIFO interface
- USB communication
- Command and packet decoding
- Host-side software API
- Execution status and result readback

### 5. Verification Infrastructure

Ensures functional correctness throughout development.

- Independent Python reference model
- Self-checking SystemVerilog testbenches
- Protocol assertions
- Randomized testing
- Regression testing
- Performance instrumentation

## Computational Model

For an activation vector `x` and binary-weight vector `w`, MPU computes:

`y = Σ(w[i] × x[i])`

Where:

- `x[i]` is a signed 8-bit integer.
- `w[i]` is either −1 or +1.

Consequently, each multiplication becomes a sign-selection operation:

`w[i] = +1 → x[i]`

`w[i] = −1 → −x[i]`

The resulting values are combined using a pipelined reduction tree and accumulated across multiple computation blocks.

This eliminates the need for general-purpose multipliers in the binary-weight dot-product engine.

## Proposed Instruction Set

| Instruction | Description |
|---|---|
| `LOAD_SDRAM` | Load data from external memory. |
| `MAC_EXEC` | Execute a binary-weight dot-product operation. |
| `APPLY_SCALE` | Apply the specified output scaling operation. |
| `STORE_SDRAM` | Store computation results in memory. |
| `HALT` | Terminate program execution. |

The instruction encoding, addressing model, accumulator-clear behavior, and execution semantics are subject to the final architecture specification.

## Repository Structure

Proposed repository organization:

| Directory | Purpose |
|---|---|
| `rtl/datapath/` | Arithmetic and computation modules |
| `rtl/control/` | Instruction decoding and control logic |
| `rtl/memory/` | Memory controllers and buffers |
| `rtl/interface/` | Host communication interfaces |
| `tb/` | Testbenches and verification |
| `refmodel/` | Python numerical reference model |
| `software/` | Host-side software |
| `scripts/` | Simulation, linting, and regression tools |
| `docs/` | Architecture and engineering documentation |

## Development Roadmap

- [ ] Phase 0 — Numerical and interface specifications
- [ ] Phase 1 — Sequential RTL and fundamental building blocks
- [ ] Phase 2 — Arithmetic datapath and reduction pipeline
- [ ] Phase 3 — Microcoded control unit
- [ ] Phase 4 — Verification infrastructure
- [ ] Phase 5 — Memory subsystem and bandwidth analysis
- [ ] Phase 6 — FT601 and host communication
- [ ] Phase 7 — Integrated 64-lane accelerator
- [ ] Phase 8 — Physical implementation readiness

The initial integration milestone is an 8-lane binary-weight dot-product module validated against an independent Python reference model.

## Development Tools

| Tool | Purpose |
|---|---|
| SystemVerilog | RTL modeling and hardware description |
| Verilator | RTL simulation and linting |
| Python | Numerical reference modeling |
| cocotb | Python-based verification option |
| C / Rust | Proposed host software implementation |

## Engineering References

The design is supported by the following technical literature:

1. Stuart Sutherland — *RTL Modeling with SystemVerilog for Simulation and Synthesis* (2017).

2. Sarah L. Harris and David Money Harris — *Digital Design and Computer Architecture: RISC-V Edition*.

3. Behrooz Parhami — *Computer Arithmetic: Algorithms and Hardware Designs*, Second Edition (2010).

4. Chris Spear and Greg Tumbush — *SystemVerilog for Verification*, Third Edition (2012).

5. FTDI — FT600Q/FT601Q IC Datasheet.

6. Selected SRAM, SDRAM, and 74LVC-series digital logic datasheets.

Detailed subsystem specifications, engineering decisions, timing constraints, and verification results are maintained as part of the project's engineering documentation.

## Project Scope

MPU initially targets the acceleration of binary-weight matrix-vector computation. Full neural network inference, additional numerical formats, multi-engine architectures, and broader model compatibility remain potential extensions.

---

**MPU — Intelligence, built gate by gate.**
