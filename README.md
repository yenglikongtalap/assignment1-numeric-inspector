# Assignment 1 – Numeric Inspector

## A. Project Overview

The purpose of this assignment is to practice basic x86-64 assembly programming using NASM syntax. The program demonstrates data declarations, data transfer between memory and registers, and arithmetic operations.

The program works with different data sizes: byte, word, doubleword, and quadword. It also performs arithmetic calculations with signed and unsigned numbers.

## B. Environment and Program Structure

**Development environment:**
- IDE: SASM
- Assembler: NASM
- Architecture: x86-64
- Syntax: Intel

**Project structure:**

```text
assignment1-numeric-inspector/
├── src/
│   └── numeric_inspector.asm
├── docs/
│   └── screenshots/
├── README.md
└── .gitignore
```

The source code is stored in `src/numeric_inspector.asm`. Screenshots of the program execution and debugging process are stored in `docs/screenshots/`.

## C. Data Representation

The program uses the following NASM data declaration directives:

| Directive | Size | Description |
|---|---:|---|
| `db` | 1 byte | Defines a byte |
| `dw` | 2 bytes | Defines a word |
| `dd` | 4 bytes | Defines a doubleword |
| `dq` | 8 bytes | Defines a quadword |
| `equ` | — | Defines a constant |

The decimal number 42 is represented as `00101010` in binary and `2A` in hexadecimal.

The qword value `0x1122334455667788` is stored in little-endian format. Its bytes are arranged in memory as:

`88 77 66 55 44 33 22 11`

Unsigned numbers represent non-negative values. Signed numbers can represent both positive and negative values. In x86-64, negative integers are commonly represented using two's complement.

For example, the signed number -37 is represented in a 64-bit register as:

`0xFFFFFFFFFFFFFFDB`

## D. Implementation and Results

### Data Transfer

The program uses `MOV` to transfer data between memory and registers. It uses `MOVZX` to load smaller unsigned values into larger registers while filling the unused upper bits with zeros.

The main data transfer instructions include:

- `MOVZX` for byte and word values.
- `MOV` for dword and qword values.
- Storing loaded values in reserved memory locations.

`MOV` copies data without performing zero extension. `MOVZX` copies the source value and fills the remaining upper bits with zeros.

### Arithmetic Operations

The program performs the following operations:

| Operation | Calculation | Result |
|---|---|---:|
| Addition | 125 + 8 | 133 |
| Subtraction | 125 - 8 | 117 |
| Multiplication | 125 × 8 | 1000 |
| Division | 125 ÷ 8 | Quotient: 15, Remainder: 5 |
| Signed addition | -37 + 8 | -29 |

For unsigned division, the program prepares the dividend in `RDX:RAX`. The `RDX` register is cleared before division. After the `DIV` instruction, the quotient is stored in `RAX` and the remainder in `RDX`.

The program uses separate memory variables to store the arithmetic results.

### Registers and Memory

Registers are small, fast storage locations inside the CPU. Memory stores program data and variables. General-purpose registers such as `RAX`, `RBX`, and `RDX` are used for calculations and data transfer.

The instruction pointer (`RIP`) stores the address of the next instruction to be executed.
 
### Debugging Screenshots

The following screenshots demonstrate the program execution and verification in SASM. They show the values loaded into registers, stored in memory, and the results of arithmetic operations.

**1. Data Declarations**

![Data Declarations](docs/screenshots/01-data-declarations.png)

**2. Byte and Word Transfer**

![Byte and Word Transfer](docs/screenshots/02-byte-word-transfer.png)

**3. Dword and Qword Transfer**

![Dword and Qword Transfer](docs/screenshots/03-dword-qword-transfer.png)

**4. Arithmetic Operations**

![Arithmetic Operations](docs/screenshots/04-arithmetic-operations.png)

**5. Division**

![Division](docs/screenshots/05-division.png)

**6. Signed Arithmetic**

![Signed Arithmetic](docs/screenshots/06-signed-arithmetic.png)


## E. Instructions to Assemble and Run

1. Open SASM.
2. Open `src/numeric_inspector.asm`.
3. Select NASM and the x86-64 architecture.
4. Build the program.
5. Run or debug the program.
6. Use the debugger to inspect registers and verify the results.

## F. Reflection

This assignment helped me understand how data is represented and stored in memory in x86-64 assembly. I practiced working with different data sizes and transferring values between memory and registers.

I also learned how arithmetic instructions work, how division uses specific registers for the quotient and remainder, and how negative numbers are represented using two's complement. Debugging helped me verify the program's operations step by step.