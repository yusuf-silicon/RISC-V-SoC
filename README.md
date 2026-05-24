# RISC-V SoC 
> FPGA-Oriented RISC-V SoC Featuring Memory-Mapped ChaCha20 Hardware Acceleration, Integration-Oriented Compute Architecture, and Modular RTL Subsystem Organization

---
**Full Name:** Memory-Mapped RISC-V SoC with Integrated ChaCha20 Hardware Accelerator  
**Status:** Active / Research & Architectural Integration Project  
**Duration:** January 04, 2026 - February 18, 2026  

---
## Primary Objective:
> To design and verify a fully functional single-cycle RISC-V SoC architecture featuring memory-mapped ChaCha20 hardware acceleration, software-visible peripheral interaction, and FPGA-oriented subsystem integration.

## Engineering Purpose:
> To explore processor-centric hardware acceleration, memory-mapped subsystem interfacing, hardware/software interaction methodologies, accelerator-oriented datapath coordination, and reusable SoC-level RTL integration architectures within an FPGA-oriented implementation environment.
---
# Project Context:
## 1. Architectural Roadmap Context
**Planned Processor Architecture Project**
* The RISC-V processor architecture had originally been planned as part of a long-term RTL and computer architecture development roadmap focused on CPU design, subsystem integration, and accelerator-oriented hardware exploration.
* Initial roadmap direction focused primarily on a traditional pipelined RISC-V processor implementation.
* During architectural planning and portfolio evaluation, emphasis gradually shifted toward subsystem-level integration and SoC-oriented architectural experimentation in order to explore more integration-heavy hardware design methodologies.
* The project later evolved into a processor-centric accelerator platform integrating a reusable ChaCha20 cryptographic subsystem within a software-visible memory-mapped execution model.
## 2. NTCC Major Project & Thesis Context
**Academic Major Project Revision**
* The project was later selected and expanded as the primary NTCC major project and thesis implementation platform.
* Unlike standalone processor implementations, this revision focused on:
  * hardware accelerator integration,
  * processor-peripheral coordination,
  * memory-mapped transaction architecture,
  * and software-controlled accelerator execution behavior.
* The project additionally explored FPGA-oriented architectural evaluation involving:
  * logic utilization,
  * subsystem organization,
  * synthesis-aware RTL structuring,
  * and integration-oriented hardware composition methodologies.
## 3. ChaCha20 Accelerator Integration Context
**Memory-Mapped Accelerator Integration Revision**
* The ChaCha20 hardware accelerator integrated within the SoC architecture originated from a previously developed standalone cryptographic engine and later evolved into a pipelined accelerator-oriented subsystem.
* Instead of tightly coupling cryptographic execution directly into the processor datapath, the accelerator was architected as a reusable memory-mapped hardware peripheral operating through software-visible control and status interaction.
* Architectural integration introduced:
  * address-space partitioning,
  * accelerator-local memory abstraction,
  * control/status register coordination,
  * software-triggered execution flow,
  * and subsystem-level transaction routing.
* The processor interacted with the accelerator through programmed memory transactions involving:
  * plaintext loading,
  * nonce transmission,
  * execution triggering,
  * status polling,
  * and encrypted output retrieval.
## 4. Hardware / Software Interaction Context
**Software-Orchestrated Accelerator Execution**
* One of the major architectural goals of the project involved exploring interaction between processor-level software execution and dedicated hardware acceleration.
* Initial architectural plans aimed toward implementing higher-level Assembly-oriented accelerator execution behavior involving more abstract processor-accelerator interaction models.
* Due to implementation time constraints, the architecture was later restructured into a simplified but fully functional memory-mapped execution model where the processor treated the accelerator subsystem as part of extended addressable memory space.
* Machine-code instruction sequences were directly initialized within instruction memory, enabling deterministic execution of:
  * arithmetic operations,
  * memory transactions,
  * branch handling,
  * accelerator coordination,
  * and software-driven cryptographic execution flow.
# Version & Development Timeline
## v1.0 - Standalone Processor Architecture Revision
* Single-cycle RISC-V processor architecture implemented
* RV32I-compatible datapath and controller organization added
* Instruction memory and data memory subsystems integrated
* Register file, ALU, branch, jump, and immediate-extension logic implemented
* FPGA-oriented RTL structuring and simulation validation performed
* Processor execution validation through machine-code initialized instruction memory completed
## v2.0 - Accelerator Integration Revision
* Memory-mapped ChaCha20 accelerator integration introduced
* Address decode and transaction routing architecture implemented
* Accelerator-local addressing abstraction added
* Software-visible control/status interaction model integrated
* Processor-controlled accelerator execution sequencing implemented
* Hardware/software coordinated execution flow validated
## v3.0 - SoC Evaluation & Architectural Exploration Revision
* Integration-oriented subsystem restructuring refined
* FPGA synthesis and utilization analysis performed
* Accelerator transaction coordination improved
* Software polling-based synchronization behavior validated
* Reusable subsystem-level SoC organization expanded
* Architectural exploration involving processor-centric acceleration methodologies completed

| Version | Duration | Context | Description |
| --- | --- | --- | --- |
| v1.0 | January 04, 2026 - January 18, 2026 | Standalone Processor Architecture Revision | Single-cycle RISC-V processor architecture featuring RV32I-compatible execution logic, instruction/data memory organization, processor datapath integration, and FPGA-oriented RTL implementation exploration. |
| v2.0 | January 19, 2026 - February 05, 2026 | Accelerator Integration Revision | Memory-mapped ChaCha20 accelerator integration involving software-visible hardware interaction, address-space partitioning, transaction routing, and processor-controlled cryptographic execution coordination. |
| v3.0 | February 06, 2026 - February 18, 2026 | SoC Evaluation & Architectural Exploration Revision | FPGA-oriented SoC refinement involving subsystem-level architectural organization, accelerator transaction coordination, synthesis-aware evaluation, software-controlled synchronization behavior, and reusable integration-oriented RTL structuring. |
---

## 2. Repository Folder Structure

```
RISC-V SoC/  
│  
├── build/  
│   └── vivado/  
│  
├── constraints/  
│   └── constraints.xdc  
│  
├── data/  
│   ├── assembly code.txt  
│   ├── chacha20_instr - dev.txt  
│   └── instr_mem.txt  
│  
├── docs/  
│   │── complete_code.txt  
│   │── power - route design.txt  
│   │── route status.txt  
│   │── synthesis report.txt  
│   └── utilizations report.txt    
│  
├── results/  
│   ├── ChaCha20 input & output.png  
│   ├── Encrypted Result in Memory.png  
│   └── schematic_landscape.png  
│  
├── rtl/  
│   ├── additional components/  
│   │   │── 2to1_inline_mux.sv  
│   │   │── 2to1_mux.sv  
│   │   │── 3to1_mux.sv  
│   │   │── adder.sv  
│   │   │── extend_unit.sv  
│   │   │── resettable_ff.sv  
│   │   └── resettable_ff_with_enable.sv  
│   ├── chacha20/  
│   │   │── chacha20_top.sv  
│   │   │── core.sv  
│   │   │── key_manager.sv  
│   │   │── quarter_round.sv  
│   │   └── single_cycle_riscv_if.sv  
│   ├── riscv components/  
│   │   │── alu.sv  
│   │   │── alu_decoder.sv  
│   │   │── controller.sv  
│   │   │── data_memory.sv  
│   │   │── data_path.sv  
│   │   │── instruction_memory.sv  
│   │   │── main_decoder.sv  
│   │   │── register_file.sv  
│   │   └── single_cycle_processor.sv  
│   └── top.sv  
│  
├── tb/  
│   ├── main.sv  
│   └── single_cycle_riscv_if_tb.sv  
│  
├── .gitignore  
└── README.md  
```

---

# 3. Design Architecture

## 3.1 High-Level Architecture

The RISC-V SoC architecture was designed as a **processor-centric hardware acceleration platform** integrating a custom single-cycle RISC-V processor with a memory-mapped ChaCha20 cryptographic accelerator subsystem. Unlike standalone processor implementations, the architecture focused on:

* software-visible accelerator interaction,
* subsystem-level transaction coordination,
* modular RTL composition,
* and reusable accelerator-oriented architectural organization.

The primary architectural challenge addressed by this design was enabling reliable processor-controlled cryptographic execution while maintaining subsystem separation between:

* processor execution infrastructure,
* memory transaction routing,
* and computational accelerator hardware.

Rather than tightly coupling the accelerator into the processor datapath, the architecture adopted a **memory-mapped accelerator integration methodology** where the processor interacted with the accelerator through structured address-space communication behavior.

---

### System-Level Architectural Organization

| Subsystem | Architectural Responsibility |
| --- | --- |
| RISC-V Processor Core | Instruction execution, arithmetic operations, branch handling, memory transaction generation |
| Instruction Memory | Machine-code program storage and instruction fetch behavior |
| Data Memory | Runtime data storage and processor-accessible memory interaction |
| Address Decode Logic | Transaction routing between standard memory and accelerator-visible regions |
| ChaCha20 Interface Layer | Accelerator communication coordination and memory-mapped interaction management |
| ChaCha20 Accelerator Core | Cryptographic transformation execution and ciphertext generation |
| Key Management Infrastructure | Internal key scheduling and transformation-state organization |

---

### Processor-to-Accelerator Communication Flow

The architecture follows a software-controlled accelerator interaction model where the processor coordinates all cryptographic execution behavior through memory-visible transaction sequencing.

The communication flow operates as follows:

1. Machine-code instructions are fetched from instruction memory.
2. The processor executes memory write transactions targeting accelerator-visible address regions.
3. Address decode infrastructure routes accelerator-bound transactions into the ChaCha20 interface subsystem.
4. Plaintext, nonce, and execution-control information are transferred into accelerator-local storage regions.
5. The ChaCha20 subsystem performs staged cryptographic transformation operations.
6. Completion status becomes visible through software-readable status registers.
7. The processor retrieves encrypted output data using synchronized memory-read transactions.

This organization intentionally separates:

* execution orchestration,
* transaction coordination,
* and cryptographic computation

into independently structured architectural regions.

---

### Architectural Flow Overview

```text
Instruction Fetch
        ↓
Processor Execution
        ↓
Memory Transaction Generation
        ↓
Address Decode & Transaction Routing
        ↓
ChaCha20 Interface Coordination
        ↓
Cryptographic Transformation Execution
        ↓
Status Synchronization & Output Retrieval
```

---

### Unified Clocking Architecture

The architecture operates using a unified FPGA-oriented synchronous clock domain shared across:

* processor execution,
* memory infrastructure,
* transaction routing logic,
* and accelerator coordination behavior.

This approach avoids introducing:

* cross-domain synchronization complexity,
* asynchronous transaction coordination,
* and multi-clock timing hazards

during early-stage SoC architectural experimentation.

Reset behavior is globally coordinated in order to initialize:

* processor execution state,
* accelerator control infrastructure,
* memory-visible interaction registers,
* and sequential transformation coordination logic

into deterministic startup conditions.

---

## 3.2 Module Hierarchy

The RTL hierarchy follows a modular subsystem-oriented architectural organization where processor execution, memory infrastructure, and cryptographic acceleration remain structurally separated while interacting through memory-mapped transaction coordination.

The top-level architecture integrates:

* processor execution infrastructure,
* memory subsystems,
* transaction-routing logic,
* and accelerator-oriented cryptographic hardware.

---

### Hierarchical RTL Organization

| Module / Subsystem | Functional Responsibility |
| --- | --- |
| `riscvsingle` | Top-level processor execution subsystem |
| `datapath` | Arithmetic execution, operand routing, and writeback coordination |
| `controller` | Instruction decode and execution-control generation |
| `regfile` | General-purpose register storage and operand access |
| `alu` | Arithmetic and logical computation infrastructure |
| `imem` | Instruction-memory subsystem |
| `dmem` | Data-memory subsystem |
| `addr_decode` | Memory-space partitioning and transaction routing |
| `sc_riscv_if` | Processor-to-accelerator communication coordination |
| `chacha20_top` | Top-level accelerator subsystem |
| `quarter_round` | ChaCha20 transformation-stage computation |
| `key_manager` | Internal key scheduling and state organization |

---

### Inter-Module Connectivity Strategy

Inter-module communication primarily occurs through:

* address buses,
* write-data paths,
* read-data return paths,
* execution-control signaling,
* and memory-visible synchronization behavior.

The architecture intentionally avoids monolithic integration and instead emphasizes:

* subsystem isolation,
* reusable architectural composition,
* verification-friendly hierarchy separation,
* and integration-oriented modularity.

This structural organization simplifies:

* subsystem scalability,
* accelerator replacement or extension,
* architectural debugging,
* and future SoC-level experimentation.

---

## 3.3 FSM Architecture

The architecture contains multiple sequential coordination regions responsible for processor execution, accelerator orchestration, and staged cryptographic transformation behavior.

Within the processor subsystem, sequential control behavior governs:

* instruction fetch progression,
* program-counter updates,
* branch and jump coordination,
* register writeback sequencing,
* and memory transaction execution.

The processor follows a single-cycle execution methodology where arithmetic, control, and memory operations complete within a unified execution cycle.

---

### Accelerator Sequential Coordination

The ChaCha20 subsystem internally transitions through multiple operational stages involving:

| FSM Stage | Operational Responsibility |
| --- | --- |
| Idle State | Waits for software-triggered execution requests |
| Input Acquisition | Captures plaintext, nonce, and control information |
| Initialization | Organizes transformation-state vectors and key material |
| Transformation Execution | Performs staged quarter-round cryptographic operations |
| Completion Coordination | Finalizes ciphertext generation and output availability |
| Output Visibility | Exposes encrypted data through memory-visible output registers |

---

### Processor-Accelerator Synchronization Model

Synchronization between processor execution and accelerator behavior is achieved using:

* software-triggered control writes,
* status-register polling,
* completion visibility logic,
* and memory-oriented synchronization behavior.

Unlike interrupt-driven coordination architectures, the current implementation adopts:

* polling-oriented synchronization,
* deterministic sequential execution,
* and software-controlled accelerator orchestration.

This approach simplifies:

* integration behavior,
* timing predictability,
* and architectural observability

during FPGA-oriented architectural experimentation.

---

## 3.4 Data Flow

The architecture implements a processor-controlled cryptographic dataflow model organized around memory-mapped subsystem interaction.

Input data originates from processor-executed machine-code instruction sequences responsible for:

* plaintext transmission,
* nonce loading,
* execution triggering,
* and encrypted output retrieval.

---

### Cryptographic Data Movement Flow

```text
Processor Execution
        ↓
Memory Write Transactions
        ↓
Address Decode Infrastructure
        ↓
Accelerator Input Buffering
        ↓
ChaCha20 Transformation Execution
        ↓
Ciphertext Generation
        ↓
Status Synchronization
        ↓
Processor Output Retrieval
```

---

### Internal Accelerator Data Handling

Within the accelerator subsystem:

* plaintext data is buffered,
* nonce values are organized,
* key scheduling infrastructure initializes internal state vectors,
* and staged quarter-round transformations progressively modify computational state.

Processed ciphertext data is later exposed through:

* accelerator-visible output registers,
* memory-readable output regions,
* and software-controlled retrieval behavior.

The architecture intentionally separates:

* computational transformation flow,
* processor execution flow,
* and transaction-routing infrastructure

in order to preserve subsystem modularity and architectural clarity.

---

## 3.5 Design Decisions

Several architectural decisions were intentionally made to balance:

* subsystem modularity,
* implementation simplicity,
* integration-oriented experimentation,
* and FPGA-aware architectural feasibility.

---

### Major Architectural Design Choices

| Design Decision | Engineering Motivation |
| --- | --- |
| Single-Cycle Processor Architecture | Prioritized architectural visibility and simplified integration behavior |
| Memory-Mapped Accelerator Integration | Preserved subsystem separation and reusable accelerator composition |
| Software-Controlled Synchronization | Simplified coordination behavior during early-stage SoC experimentation |
| Unified Clock Domain | Avoided CDC complexity and asynchronous timing hazards |
| Address-Space Partitioning | Enabled scalable processor-to-accelerator communication behavior |
| Modular RTL Hierarchy | Improved verification isolation and subsystem scalability |
| Polling-Based Completion Model | Simplified synchronization observability and execution coordination |

---

The architecture intentionally avoided:

* interrupt infrastructure,
* multi-master arbitration,
* cache-coherent memory systems,
* and deeply pipelined execution behavior

in order to prioritize:

* architectural understanding,
* subsystem interaction visibility,
* and integration-oriented experimentation.

The ChaCha20 subsystem was specifically selected because:

* it already existed from earlier architectural revisions,
* it had evolved through standalone and pipelined implementations,
* and it provided meaningful computational workload integration inside the SoC environment.

---

## 3.6 Assumptions and Constraints

The architecture operates under a synchronous FPGA-oriented execution environment where all integrated subsystems share a common clock domain.

The design assumes:

* stable clock distribution,
* deterministic synchronous execution behavior,
* and globally coordinated reset infrastructure.

---

### Architectural Constraints

| Constraint Category | Architectural Assumption |
| --- | --- |
| Clocking | Unified single-clock synchronous operation |
| Reset Behavior | Global deterministic reset initialization |
| Data Width | 32-bit processor and memory interaction infrastructure |
| Execution Model | Machine-code preloaded instruction execution |
| Synchronization | Polling-based accelerator coordination |
| Memory Behavior | Static instruction memory initialization |
| FPGA Target | Artix-7 oriented implementation environment |
| Operating Environment | Bare-metal execution without OS abstraction |

---

The architecture does not currently implement:

* virtual memory support,
* interrupt-driven execution,
* cache hierarchies,
* multi-core coordination,
* or dynamic runtime program loading.

The implementation primarily targets:

* architectural experimentation,
* processor/accelerator interaction analysis,
* FPGA-oriented subsystem integration,
* and reusable SoC-level architectural exploration

rather than production-grade deployment environments.

---

# 4. Verification Strategy

The verification methodology for the RISC-V SoC Accelerator Platform primarily focused on:

* processor execution correctness,
* memory-mapped accelerator interaction,
* transaction-routing consistency,
* and software-controlled cryptographic execution behavior.

Unlike earlier projects involving full UVM-oriented infrastructure, this project intentionally adopted a more architecture-oriented verification methodology centered around:

* subsystem interaction visibility,
* execution-flow validation,
* processor/accelerator coordination,
* and waveform-driven architectural analysis.

The verification environment emphasized:

* machine-code driven execution,
* memory-transaction observability,
* accelerator interaction validation,
* and deterministic software-controlled execution behavior.

## 4.1 Testbench Methodology

The verification environment utilized a directed architecture-oriented simulation methodology built around processor-executed machine-code instruction sequences.

Rather than validating isolated RTL modules independently, the environment focused on validating complete architectural interaction flow involving:

* processor execution,
* memory transaction generation,
* accelerator communication,
* status synchronization,
* and encrypted output retrieval.

This represented an important transition from:

> isolated RTL subsystem validation

toward:

> processor-centric architectural interaction verification.

The verification environment was organized around:

* instruction-memory initialized execution flow,
* processor-driven memory transactions,
* accelerator interaction monitoring,
* and waveform-level subsystem observation.

The directed verification environment implemented:

* machine-code initialized instruction execution,
* processor-controlled accelerator triggering,
* structured memory transaction flow,
* and software-visible synchronization behavior.

Simulation execution primarily focused on validating:

* plaintext loading,
* nonce transmission,
* accelerator start-control interaction,
* status polling behavior,
* and ciphertext output retrieval.

The simulation environment was developed using:

* Verilog/SystemVerilog RTL simulation,
* ModelSim-based execution analysis,
* and Vivado-oriented architectural validation methodologies.

## 4.2 Functional Verification

Functional verification focused primarily on validating:

* processor execution behavior,
* address decode correctness,
* memory-mapped transaction routing,
* and accelerator-controlled cryptographic execution flow.

The verification environment validated:

* instruction execution sequencing,
* arithmetic and branch operation behavior,
* memory-read and memory-write interaction,
* and processor-visible accelerator communication.

The architecture additionally verified:

* plaintext loading correctness,
* nonce transmission behavior,
* execution-trigger coordination,
* status-register visibility,
* and encrypted output retrieval consistency.

Memory-mapped communication validation included verification of:

* standard data-memory interaction,
* accelerator-visible address-space routing,
* and processor-controlled subsystem interaction behavior.

The ChaCha20 subsystem itself was validated through:

* staged cryptographic transformation execution,
* processor-controlled execution flow,
* and deterministic ciphertext generation behavior.

Functional simulation additionally confirmed:

* successful processor and accelerator subsystem integration,
* stable transaction-routing behavior,
* and deterministic software-controlled execution coordination.

## 4.3 Edge Case Validation

The verification strategy primarily focused on architectural interaction correctness rather than exhaustive constrained-random protocol stress testing.

Boundary-oriented validation focused on observing behavior during:

* repeated accelerator execution,
* sequential memory transactions,
* processor-controlled synchronization flow,
* and repeated software-visible interaction sequences.

The architecture validated:

* repeated plaintext loading behavior,
* consecutive accelerator-trigger execution,
* synchronized status polling,
* and output retrieval following cryptographic completion.

The implementation additionally validated:

* correct address-space partitioning,
* stable transaction-routing behavior,
* and deterministic accelerator visibility through memory-mapped interaction infrastructure.

The architecture operates entirely within:

* a unified synchronous clock domain

and therefore:

* no CDC verification,
* asynchronous timing validation,
* or metastability-oriented synchronization testing

was implemented during this project.

The implementation also did not include:

* interrupt-driven synchronization,
* speculative execution behavior,
* or cache-coherent memory interaction,

therefore simplifying subsystem-level interaction validation.

## 4.4 Timing Verification

The project primarily focused on architectural execution correctness rather than timing-closure-oriented optimization or STA-driven timing analysis.

Timing-oriented verification therefore focused mainly on:

* deterministic execution sequencing,
* memory-transaction ordering,
* accelerator synchronization visibility,
* and processor-controlled interaction consistency.

The verification environment observed:

* instruction execution progression,
* memory-transaction timing behavior,
* address decode consistency,
* and synchronized processor/accelerator interaction flow.

Particular attention was given to:

* software-triggered accelerator execution,
* completion-status visibility,
* and synchronized ciphertext retrieval behavior.

The architecture operates entirely within:

* a single synchronous FPGA-oriented clock domain

and therefore:

* no asynchronous synchronization validation,
* multi-clock timing interaction,
* or CDC timing analysis

was required during this project.

Waveform-level analysis was primarily used to observe:

* transaction propagation behavior,
* subsystem interaction consistency,
* and deterministic execution coordination across integrated architectural regions.

## 4.5 Assertions and Checks

The project did not implement:

* formal SVA-based assertion infrastructure,
* protocol assertion libraries,
* or industrial property-verification methodologies.

Instead, the verification methodology focused on:

* architectural observability,
* waveform-oriented validation,
* subsystem interaction monitoring,
* and deterministic execution analysis.

The verification environment performed:

* processor execution observation,
* memory-transaction validation,
* address-routing correctness checking,
* and accelerator interaction monitoring.

The architectural flow additionally monitored:

* execution-trigger behavior,
* status-register synchronization,
* ciphertext output visibility,
* and processor-visible interaction consistency.

Waveform-level analysis was used to observe:

* sequential execution progression,
* memory-mapped communication behavior,
* subsystem interaction timing,
* and deterministic processor-controlled cryptographic execution flow.

The verification methodology intentionally prioritized:

* architectural interaction correctness,
* subsystem-level execution visibility,
* and processor/accelerator coordination analysis

over heavily abstracted transaction-level automation infrastructure.

---

# 5. Implementation Results

The RISC-V SoC Accelerator Platform was synthesized and evaluated as a complete FPGA-oriented processor/accelerator integration architecture involving:

* processor execution infrastructure,
* memory-mapped transaction coordination,
* software-visible accelerator interaction,
* and cryptographic subsystem integration.

Unlike standalone RTL subsystem experimentation, this implementation phase focused on validating:

* architectural integration feasibility,
* synchronous subsystem interaction stability,
* FPGA-oriented implementation behavior,
* and reusable SoC-level architectural organization.

The implementation flow successfully demonstrated integration of:

* a custom single-cycle RISC-V processor,
* instruction and data memory infrastructure,
* address decode and transaction-routing logic,
* and a memory-mapped ChaCha20 accelerator subsystem

within a unified RTL-based FPGA-oriented hardware architecture.

## 5.1 Synthesis Results

The architecture was synthesized targeting:

* Xilinx Artix-7 FPGA architecture
* Device: `xc7a35tcpg236-1`

using:

* Vivado 2025.1 synthesis and implementation flow.

The synthesized implementation successfully integrated:

* processor execution logic,
* memory infrastructure,
* software-visible accelerator communication,
* transaction-routing coordination,
* and ChaCha20 cryptographic acceleration hardware

within a modular subsystem-oriented RTL architecture.

The synthesis flow primarily evaluated:

* subsystem integration feasibility,
* implementation-oriented architectural correctness,
* RTL hierarchy organization,
* and FPGA-oriented scalability behavior.

The implementation completed successfully through:

* synthesis,
* placement,
* routing,
* and implementation generation stages.

The final synthesized implementation demonstrated:

* stable processor and accelerator subsystem integration,
* modular RTL composition,
* and lightweight FPGA-oriented architectural organization.

## 5.2 Timing Analysis

Timing-oriented implementation analysis focused on validating:

* deterministic processor execution behavior,
* stable subsystem interaction timing,
* synchronized accelerator coordination,
* and memory-mapped transaction consistency.

The architecture operated entirely within:

* a unified synchronous FPGA-oriented clock domain

therefore simplifying:

* subsystem timing coordination,
* execution predictability,
* and processor-visible synchronization behavior.

Timing analysis primarily observed:

* instruction execution sequencing,
* address decode propagation behavior,
* transaction-routing consistency,
* accelerator execution coordination,
* and synchronized ciphertext retrieval flow.

The implementation demonstrated:

* stable synchronous architectural interaction,
* deterministic execution behavior,
* and reliable processor-controlled accelerator communication flow

throughout the integrated FPGA-oriented implementation environment.

## 5.3 STA Summary

Static Timing Analysis (STA) was performed as part of the FPGA-oriented implementation flow to evaluate:

* synchronous timing feasibility,
* subsystem interaction consistency,
* and implementation-level architectural stability.

The architecture intentionally avoided introducing:

* asynchronous clock domains,
* CDC synchronization infrastructure,
* multi-clock interaction behavior,
* and arbitration-heavy subsystem coordination

therefore simplifying implementation-oriented timing organization.

The STA flow validated:

* stable synchronous subsystem interaction,
* deterministic processor execution coordination,
* and implementation-feasible accelerator communication behavior.

The implementation completed:

* synthesis,
* placement,
* routing,
* and timing-oriented architectural validation

without major timing instability across integrated RTL subsystems.

## 5.4 Resource Utilization

The synthesized implementation demonstrated relatively lightweight FPGA resource utilization despite integrating:

* a complete single-cycle RISC-V processor,
* memory infrastructure,
* transaction-routing logic,
* and a memory-mapped ChaCha20 accelerator subsystem.

Final FPGA resource utilization results included:

| Resource Type | Utilization |
| --- | --- |
| Slice LUTs | 1777 |
| Slice Registers | 1799 |
| LUT Utilization | 8.54% |
| Register Utilization | 4.32% |
| DSP Blocks | 0 |
| Block RAM | 0 |

The implementation primarily emphasized:

* modular subsystem organization,
* reusable RTL partitioning,
* lightweight transaction-routing infrastructure,
* and FPGA-oriented architectural simplicity.

The absence of DSP and BRAM utilization additionally reflected the architecture's focus on:

* logic-oriented subsystem organization,
* memory-visible interaction behavior,
* and lightweight processor/accelerator integration experimentation.

## 5.5 Power Analysis

Power-oriented implementation observations were evaluated following synthesis and routing completion within the FPGA implementation flow.

The implementation primarily focused on maintaining:

* lightweight architectural organization,
* simplified synchronous subsystem interaction,
* and resource-aware RTL composition.

Architectural decisions contributing toward lightweight implementation behavior included:

* unified synchronous clock organization,
* modular subsystem partitioning,
* simplified single-cycle processor execution,
* and memory-mapped accelerator interaction methodology.

The architecture intentionally avoided introducing:

* deep pipeline infrastructure,
* multi-clock synchronization logic,
* speculative execution mechanisms,
* and arbitration-heavy communication behavior

therefore reducing unnecessary implementation overhead during FPGA-oriented experimentation.

Power-oriented architectural observations primarily reflected:

* lightweight logic utilization,
* stable synchronous subsystem operation,
* and implementation-oriented architectural simplicity.

## 5.6 Performance Metrics

The implementation primarily focused on validating:

* architectural correctness,
* subsystem-level integration,
* and processor-controlled accelerator interaction

rather than maximum-throughput FPGA optimization.

Performance-oriented architectural observations included:

* stable machine-code driven processor execution,
* deterministic software-controlled accelerator coordination,
* successful memory-mapped transaction behavior,
* and reliable ciphertext generation visibility through processor-accessible interaction flow.

The architecture successfully demonstrated:

* processor-centric hardware acceleration,
* reusable subsystem integration,
* software-visible cryptographic execution coordination,
* and FPGA-oriented SoC architectural feasibility.

From an implementation perspective, the project validated:

* successful processor and accelerator subsystem integration,
* stable synchronous architectural behavior,
* lightweight FPGA resource utilization,
* and modular RTL-based SoC organization

within a processor-centric hardware acceleration environment.

---

# 6. Engineering Challenges & Lessons Learned

The RISC-V SoC Accelerator Platform became significantly more valuable as an engineering exercise because the architecture repeatedly exposed subsystem-level integration and processor/accelerator coordination problems that were not immediately visible during early standalone RTL experimentation.

One of the earliest architectural challenges involved realizing that:

> building a functional processor and building a functional processor-centric system are fundamentally different engineering problems.

Early development initially focused primarily on:

* processor execution correctness,
* arithmetic operation behavior,
* and standalone subsystem functionality.

However, once the architecture evolved toward:

* memory-mapped accelerator integration,
* processor-visible hardware interaction,
* and software-controlled cryptographic execution,

multiple architectural coordination challenges began appearing simultaneously.

This became the project’s first major engineering lesson:

> subsystem integration complexity emerges from interaction behavior, not isolated RTL correctness.

A major architectural challenge involved designing reliable memory-mapped accelerator communication behavior.

Early architectural assumptions implicitly treated the accelerator similarly to a conventional RTL computation block. Later implementation stages revealed that processor-integrated accelerator systems require careful coordination involving:

* address-space partitioning,
* transaction-routing behavior,
* software-visible synchronization,
* and deterministic processor-controlled execution sequencing.

This became one of the most important conceptual transitions within the project:

> hardware accelerators become architectural subsystems once software-visible interaction is introduced.

Another important challenge involved coordinating:

* processor execution flow,
* accelerator execution triggering,
* completion-status visibility,
* and ciphertext retrieval synchronization.

Because the architecture intentionally avoided:

* interrupt-driven synchronization,
* complex bus arbitration,
* and multi-clock execution behavior,

the processor relied entirely on:

* software-controlled transaction sequencing,
* status polling,
* and deterministic memory-visible interaction flow.

This forced the architecture toward:

* more explicit execution coordination,
* clearer subsystem separation,
* and more carefully structured processor/accelerator interaction behavior.

The project additionally became an important debugging exercise in:

* memory-transaction visibility,
* address-routing correctness,
* and processor-controlled subsystem interaction reasoning.

Unlike standalone RTL modules where behavior is often locally observable, the SoC architecture required reasoning across:

* instruction execution flow,
* memory interaction behavior,
* transaction-routing infrastructure,
* and cryptographic transformation sequencing

simultaneously.

A major architectural transition occurred during the evolution from:

> isolated subsystem development

toward:

> processor-centric hardware orchestration and software-visible accelerator coordination.

Initially, the processor and accelerator existed as conceptually separate architectures. However, once integration began, the project required deeper understanding of:

* execution-flow dependency,
* memory-visible hardware interaction,
* software-controlled synchronization behavior,
* and reusable subsystem-oriented architectural organization.

This became another major engineering milestone:

> understanding interaction architecture rather than only subsystem functionality.

Another important challenge involved balancing:

* architectural modularity,
* subsystem separation,
* implementation simplicity,
* and FPGA-oriented feasibility

without introducing unnecessary architectural complexity during early-stage SoC experimentation.

The architecture intentionally avoided:

* pipelined processor execution,
* cache-coherent interaction,
* interrupt-driven coordination,
* and advanced bus protocols

in order to preserve:

* architectural visibility,
* subsystem observability,
* and manageable integration complexity.

Although the project did not implement:

* formal SoC verification infrastructure,
* cache hierarchies,
* advanced arbitration protocols,
* or production-oriented CPU microarchitecture,

it established foundational understanding in:

* processor-centric accelerator integration,
* memory-mapped hardware interaction,
* software-visible subsystem orchestration,
* transaction-routing infrastructure,
* and FPGA-oriented SoC architectural organization.

From a long-term engineering perspective, the RISC-V SoC project became one of the earliest repositories where:

> architectural interaction became more important than individual subsystem implementation.

The project ultimately marked the transition from:

> developing isolated RTL components

toward:

> engineering coordinated processor-centric hardware systems involving software-visible architectural interaction and reusable subsystem-level integration.

---

# 7. Tools Used

## EDA & RTL Development Tools

The project was developed primarily as a processor-centric SoC integration and architectural exploration platform focused on:

* memory-mapped accelerator interaction,
* processor/accelerator coordination,
* software-visible subsystem behavior,
* and FPGA-oriented architectural integration.

The RTL architecture, transaction-routing infrastructure, and accelerator-oriented subsystem organization were developed using industry-standard HDL design and FPGA implementation tooling focused on:

* processor execution analysis,
* subsystem-level interaction debugging,
* memory-mapped transaction coordination,
* and FPGA-oriented architectural validation.

### RTL Design & Development

* Verilog
* SystemVerilog

### FPGA Synthesis & Implementation

* Vivado 2025.1
* Xilinx Artix-7 FPGA Implementation Flow

### Simulation & Verification Tools

* ModelSim
* Vivado Simulator
* Waveform Viewer Infrastructure

### Architectural Verification Workflow

* Machine-code driven processor execution validation
* Memory-mapped transaction verification
* Processor/accelerator interaction debugging
* Waveform-level subsystem analysis
* Software-controlled synchronization validation

### Processor & Accelerator Integration Workflow

* Address-space partitioning analysis
* Transaction-routing validation
* Processor-visible accelerator coordination
* Software-triggered execution flow debugging
* Cryptographic output retrieval verification

### Version Control & Repository Management

* Git
* GitHub



# Repository

GitHub Repository:

```text
https://github.com/yusuf-silicon/RISC-V-SoC
```


# Notes

The project primarily focused on:

* processor-centric hardware integration,
* memory-mapped accelerator architecture,
* software-visible subsystem interaction,
* and FPGA-oriented SoC experimentation.

The repository therefore emphasizes:

* subsystem-level architectural organization,
* processor/accelerator coordination,
* memory-visible hardware interaction,
* and reusable RTL-based SoC integration

rather than:

* production-oriented CPU microarchitecture,
* advanced cache-coherent systems,
* interrupt-driven operating environments,
* or high-performance throughput optimization.

---

# 8. Publication / Research Association

> No publications was done with regards to this project

---

# 9. Author

## Yusuf Ahmad

B.Tech Electronics & Communication Engineering  
Amity University Lucknow

Focused on:

* RTL Design
* Processor-Centric SoC Architecture
* Hardware Accelerator Integration
* FPGA-Oriented System Design
* Processor & Accelerator Interaction Methodology

---

### Roles & Contributions

#### RTL Design

* Single-cycle RISC-V processor architecture development
* Memory-mapped ChaCha20 accelerator integration
* Address decode and transaction-routing infrastructure
* Processor-visible accelerator communication architecture
* Software-controlled subsystem interaction logic

#### Verification

* Machine-code driven architectural validation
* Memory-mapped transaction verification
* Processor/accelerator interaction debugging
* Waveform-level subsystem analysis
* Software-controlled synchronization validation

#### Documentation & Engineering Analysis

* Architectural documentation
* SoC integration methodology documentation
* Processor/accelerator interaction analysis
* FPGA-oriented implementation analysis
* Historical project evolution preservation

---

### Engineering Focus Areas

* Processor-Centric SoC Architecture
* Hardware Accelerator Integration
* Memory-Mapped Subsystem Design
* FPGA-Oriented RTL Systems
* Processor/Accelerator Coordination
* Software-Visible Hardware Interaction

---

### Professional Links

LinkedIn:
[https://www.linkedin.com/in/yusuf-silicon/]

GitHub Repository:
[https://github.com/yusuf-silicon/RISC-V-SoC]

GitHub Profile:
[https://github.com/yusuf-silicon]

---
