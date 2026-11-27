# Nand2Tetris — From Logic Gates to Computer Architecture

![Language](https://img.shields.io/badge/Language-Python-blue)
![Hardware](https://img.shields.io/badge/Hardware-HDL-orange)
![Architecture](https://img.shields.io/badge/Architecture-Hack-green)
![Course](https://img.shields.io/badge/Course-Nand2Tetris-purple)

An implementation-oriented exploration of computer architecture, digital logic design and low-level programming based on the Nand2Tetris curriculum.

This repository demonstrates the progressive construction of a computer system, beginning with fundamental Boolean logic and advancing towards hardware integration, machine language translation and interactive screen-based applications.

---

## Student Information

| Field | Details |
|---|---|
| Name | Aradhya Mathur |
| Programme | B.Tech CSE – Cybersecurity |
| University | K.R. Mangalam University |
| Course | Nand2Tetris |
| Course Code | ETCCNT301 |
| Assigned K Value | 29 |

---

## Learning Objectives

- Understand the fundamental principles of digital logic and computer architecture.
- Design hardware components using Hardware Description Language (HDL).
- Explore arithmetic operations, sequential logic and memory organization.
- Implement a functional two-pass assembler using Python.
- Establish interaction between hardware, machine language and memory-mapped input/output.

---

## Project Overview

| Module | Domain | Core Concepts |
|---|---|---|
| Project 1 | Boolean Logic | Logic gates, multiplexers and demultiplexers |
| Project 2 | Boolean Arithmetic | Binary addition and arithmetic logic unit |
| Project 3 | Sequential Logic | Registers, RAM and program counter |
| Project 5 | Computer Architecture | CPU, memory and complete computer integration |
| Assembler | Machine Language | Instruction translation and symbol resolution |
| Capstone | System Integration | Hardware, assembler and keyboard-controlled graphics |

---

## Technical Module Breakdown

### 01. Boolean Logic

Explores the construction of digital hardware using elementary logic gates.

**Core concepts:**

- NAND-based logic construction
- NOT, AND, OR and XOR gates
- Multiplexers and demultiplexers
- Multi-bit combinational circuits
- Boolean expressions and truth tables

### 02. Boolean Arithmetic and ALU

Focuses on the implementation of arithmetic and logical operations within a computer system.

**Core concepts:**

- Half Adder and Full Adder
- 16-bit binary addition
- Binary increment operations
- Arithmetic Logic Unit (ALU)
- Zero and negative output flags

### 03. Sequential Logic and Memory

Introduces state-based hardware components responsible for storing and retrieving information.

**Core concepts:**

- Data Flip-Flops
- Bit and register storage
- Hierarchical RAM architecture
- Memory addressing
- Program Counter operations
- Clock-driven execution

### 04. Computer Architecture

Integrates individual hardware components into the Hack computer architecture.

**Central Processing Unit (CPU)**

- Instruction decoding and execution
- A-register and D-register management
- ALU control
- Conditional and unconditional jumps
- Program Counter management

**Memory System**

- RAM16K integration
- Memory-mapped screen
- Keyboard input handling
- Address-based memory selection

**Computer Integration**

- ROM32K instruction memory
- CPU and memory communication
- Instruction execution cycle
- Complete hardware integration

---

## Capstone Project — Make the Computer Draw a Box

The capstone project integrates hardware design, machine language translation and interactive graphics into a functional Hack computer application.

### Part A — Hardware Implementation

The hardware implementation consists of three primary components:

| Component | Responsibility |
|---|---|
| CPU.hdl | Instruction execution and processing |
| Memory.hdl | RAM, screen and keyboard integration |
| Computer.hdl | Integration of CPU, ROM and memory |

### Part B — Two-Pass Python Assembler

A custom assembler developed in Python converts Hack assembly language into executable 16-bit binary machine instructions.

#### First Pass

- Removes comments and unnecessary whitespace.
- Identifies symbolic labels.
- Calculates instruction addresses.
- Constructs the symbol table.

#### Second Pass

- Translates A-instructions and C-instructions.
- Resolves predefined and user-defined symbols.
- Allocates variables starting from RAM address 16.
- Generates the corresponding binary machine code.

#### Additional Feature

Since K mod 3 = 2, the assembler includes duplicate label detection.

When a duplicate label is encountered, the assembler generates a warning and preserves the original label address.

---

### Part C — Interactive Box Rendering

A Hack assembly program that dynamically displays a black rectangular box based on keyboard input.

#### Project Specifications

| Parameter | Value |
|---|---|
| Assigned K | 29 |
| Starting row | 29 |
| Box width | 32 pixels |
| Box height | 20 pixels |
| Starting column | 0 |
| Starting screen address | 17312 |
| Screen words per row | 32 |
| Words occupied per box row | 2 |

#### Address Calculation

```text
Starting Address = SCREEN + (K × 32)
                 = 16384 + (29 × 32)
                 = 17312

Width = 16 × ((K mod 4) + 1)
      = 16 × (1 + 1)
      = 32 pixels
```

#### Working Mechanism

1. The program continuously monitors the keyboard memory address.
2. When a key is pressed, the program writes -1 to the designated screen memory locations.
3. A black rectangle is displayed at the calculated position.
4. When the key is released, the program writes 0 to the same locations.
5. The rectangle disappears, and the monitoring cycle continues.

---

## Capstone Directory Structure

```text
capstone/
│
├── CPU.hdl
├── Memory.hdl
├── Computer.hdl
├── assembler.py
├── Box.asm
├── Box.hack
├── README.md
│
└── screenshots/
    ├── CPU.png
    ├── Memory.png
    ├── ComputerAdd.png
    ├── ComputerMax.png
    ├── ComputerRect.png
    ├── Box(-1).png
    └── Box(0).png
```

---

## Testing and Validation

### Hardware Testing

The hardware components are evaluated using the standard Nand2Tetris test scripts.

| Test Script | Component Evaluated |
|---|---|
| CPU.tst | CPU instruction execution |
| Memory.tst | Memory and input/output operations |
| ComputerAdd.tst | Arithmetic program execution |
| ComputerMax.tst | Conditional program execution |
| ComputerRect.tst | Screen memory operations |

### Assembler Validation

The binary output generated by the custom Python assembler was compared with the official Nand2Tetris assembler.

| Test Program | Status |
|---|---|
| Add.asm | Passed |
| Max.asm | Passed |
| Rect.asm | Not tested |
| Pong.asm | Not tested |
| Duplicate label detection | Implemented |

### Interactive Box Validation

| Operation | Expected Result | Status |
|---|---|---|
| Key pressed | Black rectangle displayed | Passed |
| Key released | Rectangle cleared | Passed |
| Binary generation | Box.hack generated | Passed |

---

## Execution Screenshots

### Hardware Validation

**CPU Test**

![CPU Test](screenshots/CPU.png)

**Memory Test**

![Memory Test](screenshots/Memory.png)

**ComputerAdd Test**

![ComputerAdd Test](screenshots/ComputerAdd.png)

**ComputerMax Test**

![ComputerMax Test](screenshots/ComputerMax.png)

**ComputerRect Test**

![ComputerRect Test](screenshots/ComputerRect.png)

### Interactive Box Output

**Keyboard Pressed — Box Visible**

![Box Visible](screenshots/Box%28-1%29.png)

**Keyboard Released — Box Cleared**

![Box Cleared](screenshots/Box%280%29.png)

---

## How to Execute

### Generate Machine Code

Navigate to the capstone directory and execute:

```bash
python assembler.py Box.asm
```

The assembler generates the following machine language file:

```text
Box.hack
```

### Run the Program

1. Open the Nand2Tetris CPU Emulator.
2. Load the generated Box.hack file.
3. Run the program.
4. Enable keyboard input.
5. Press and hold any key to display the rectangle.
6. Release the key to clear the rectangle.

---

## Tools and Technologies

| Technology | Application |
|---|---|
| HDL | Digital hardware implementation |
| Python | Two-pass assembler development |
| Hack Assembly | Low-level application programming |
| Hardware Simulator | Hardware testing and validation |
| CPU Emulator | Machine language execution |
| Visual Studio Code | Code development |
| Git and GitHub | Version control and documentation |

---

## Learning Outcomes

Through this project, the following practical concepts were explored:

- Hardware abstraction and modular circuit design.
- Integration of processing and memory components.
- Instruction encoding and machine language execution.
- Symbol resolution and assembler design.
- Memory-mapped graphics and keyboard interaction.
- Hardware testing and systematic debugging.

---

