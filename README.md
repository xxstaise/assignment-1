# Assignment 1: Numeric Data Inspector

**Student:** Mansur Konyrov  
**Course:** Assembly Language  
**Architecture:** x86-64  
**Assembler:** NASM  
**IDE:** SASM  
**Operating System:** Windows  

## A. Project Overview

This assignment is about basic assembly programming, data representation, registers, and memory.

The main goal of this project is to show how different values are stored in memory, how they are moved to registers, and how arithmetic operations work in x86-64 assembly.

The program does these tasks:

- declares variables and one constant;
- works with different data sizes;
- moves data between memory and registers;
- performs arithmetic operations;
- stores results in memory;
- checks values with the SASM debugger.

## B. Environment and Program Structure

### Development Environment

I used **SASM** as the IDE and **NASM** as the assembler in **x86-64** mode.  
I also used **GitHub Desktop** and **Visual Studio Code** to manage the project files and write the report.

### Initial Program

Before the main task, I created a simple program called `setup.asm`.  
This program moved the value `67` from memory to the `RAX` register and then stored it in another memory location.

![Environment Setup](docs/screenshots/setup.png)

### Program Sections

The assembly program has three main sections:

| Section | Description |
|---|---|
| `.data` | Contains initialized variables. |
| `.bss` | Reserves memory for uninitialized variables and results. |
| `.text` | Contains executable instructions. |

The `global main` line makes the entry point visible to the linker.  
The `main:` label shows where the program starts.

The instructions `push rbp` and `mov rbp, rsp` create the stack frame.  
At the end, `xor eax, eax` sets the return value to zero, `pop rbp` restores the base pointer, and `ret` finishes the program.

## C. Data Representation

### Declared Variables

| Variable | Directive | Initial value | Size |
|---|---|---|---|
| byte_value | db | 0x2A | 1 byte |
| word_value | dw | 0x1234 | 2 bytes |
| dword_value | dd | 0x12345678 | 4 bytes |
| qword_value | dq | 0x1122334455667788 | 8 bytes |
| first_number | dq | 125 | 8 bytes |
| second_number | dq | 8 | 8 bytes |
| signed_number | dq | -37 | 8 bytes |

The seven variables use **39 bytes** in total.

### Variables and Constants

A variable is a named place in memory. Its value can change during program execution.

A constant is a fixed value. In this program, the constant `MULTIPLIER` is defined with `equ` and has the value `3`.  
This constant does not reserve memory.

![Data Declaration](docs/screenshots/02_data_declaration.png)

### Data Representation Analysis

#### 1. What is the difference between binary, decimal, and hexadecimal number systems?

Binary is base 2 and uses only `0` and `1`.  
Decimal is base 10 and uses digits from `0` to `9`.  
Hexadecimal is base 16 and uses digits from `0` to `9` and letters from `A` to `F`.

#### 2. Convert 42 from decimal to binary and hexadecimal.

| Number system | Value |
|---|---|
| Decimal | 42 |
| Binary | 00101010 |
| Hexadecimal | 0x2A |

#### 3. How many bits are contained in a byte, word, doubleword, and quadword?

| Data type | Bytes | Bits |
|---|---|---|
| Byte | 1 | 8 |
| Word | 2 | 16 |
| Doubleword | 4 | 32 |
| Quadword | 8 | 64 |

#### 4. What is the difference between signed and unsigned integers?

Unsigned integers can store only zero and positive values.  
Signed integers can store negative values, zero, and positive values.

#### 5. How is a negative integer represented using two’s complement?

To represent a negative number using two's complement,
all bits of the positive number are inverted, and then
one is added. In 64-bit form, -37 is stored as
0xFFFFFFFFFFFFFFDB.

#### 6. Why does x86-64 use little-endian byte ordering?

In little-endian order, the lowest byte is stored at the lowest memory address.  
For the value `0x1122334455667788`, the bytes in memory are stored in reverse byte order:

`88 77 66 55 44 33 22 11`

x86-64 uses little-endian order because it follows the design of earlier x86 processors. This order allows the lowest part of a number to be accessed at its starting memory address.

#### 7. Explain the difference between a CPU register and a memory location.

A CPU register is a very small and very fast storage area inside the processor.  
A memory location is a place in RAM. Memory is bigger, but it is slower than registers.

#### 8. What happens when a value is loaded into a 64-bit register using MOVZX?

`MOVZX` copies a smaller value into a larger register and fills the upper bits with zeros.

#### 9. What is the difference between MOV and MOVZX?

`MOV` copies data from one place to another.  
`MOVZX` also copies data, but it adds zero extension when the source is smaller than the destination register.

#### 10. What is the role of the instruction pointer and general-purpose registers in program execution?

The instruction pointer (`RIP`) shows the address of the next instruction to execute.  
General-purpose registers store values, addresses, and results during the program.

## D. Implementation and Results

### Data Transfer Operations

In Part B, I loaded values from memory into registers and then stored them in new memory locations.

I used:

- `MOVZX` for `byte_value` and `word_value`
- `MOV` for the other values

The loaded register values were:

| Variable | Register | Actual value |
|---|---|---|
| byte_value | R8 | 42 |
| word_value | R9 | 4660 |
| dword_value | R10 | 305419896 |
| qword_value | R11 | 1234605616436508552 |
| first_number | RAX | 125 |
| second_number | RCX | 8 |

![Register Inspection](docs/screenshots/03_registers.png)

Then I stored these values in the `.bss` section:

- `byte_copy`
- `word_copy`
- `dword_copy`
- `qword_copy`
- `first_copy`
- `second_copy`

The memory check showed that all copied values were correct.

![Memory Inspection](docs/screenshots/04_memory.png)

### Arithmetic Operations

In Part C, I used registers to do arithmetic operations and saved each result in memory.

The program performed:
- ADD adds the second value to the first value.
- SUB subtracts the second value from the first value.
- IMUL multiplies two integer values.
- DIV performs unsigned division. RDX is cleared before division.
- Signed addition uses ADD to add a positive value to a negative value.

All results are stored in separate memory locations.

### Division Check

For division, the program divided `125` by `8`.  
The quotient was stored in `RAX` and the remainder was stored in `RDX`.

From the debugger:

- `RAX = 15`
- `RDX = 5`

![Division Results](docs/screenshots/05_division.png)

### Expected and Actual Results

| Operation | Instruction | Expected | Actual |
|---|---|---:|---:|
| Addition | ADD | 133 | 133 |
| Subtraction | SUB | 117 | 117 |
| Multiplication | IMUL | 1000 | 1000 |
| Division (Quotient) | DIV | 15 | 15 |
| Division (Remainder) | DIV | 5 | 5 |
| Signed Addition | ADD | -29 | -29 |

![Final Results](docs/screenshots/06_final_results.png)

### Program Verification

I used the SASM debugger to verify:

- register values;
- copied memory values;
- arithmetic results;
- division results;
- signed result.

All results matched the expected values.

## E. Instructions to Assemble and Run

1. Open **SASM**.
2. Go to build settings.
3. Select **NASM** as the assembler.
4. Select **x86-64** mode.
5. Open the file `src/numeric_inspector.asm`.
6. Build and run the program.
7. Use the debugger to inspect registers and memory.
8. Compare the results with the expected values.

The program does not need keyboard input or console output.

## F. Reflection

In this assignment, I learned the basic structure of an assembly program and how registers and memory work together.

I also learned how to use `MOV`, `MOVZX`, `ADD`, `SUB`, `IMUL`, and `DIV`.  
This assignment helped me understand how values are stored and changed step by step.

The most difficult part for me was checking the program in the debugger and understanding how division works with `RAX` and `RDX`.

Compared to high-level languages, assembly is really detailed and needs more attention.  
But because of this, I understood better how the processor works.