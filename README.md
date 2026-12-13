# MIPS Assembly: Instruction Decoder and Recursion

MIPS assembly programs that take raw 32-bit machine instructions apart, classify them by opcode, and print what they found. Made for **CS 2810** at Weber State University (Fall 2022).

## What it does

**`ca/ca.asm`: MIPS instruction parser**

- Loops over a table of encoded instructions (`0x01095020` and others) and prints each one in hex.
- `decode_instruction` extracts the opcode from the instruction word with shifts and masks.
- `print_opcode_type` and `process_instruction` classify the instruction as R-type, unconditional jump, conditional jump or unsupported, and print a message through a jump table.
- Procedures call other procedures, so it saves and restores registers and the return address on the stack, following MIPS calling conventions.
- `ca/test_ca.asm` is the course's test harness for it.

**`la/`: practice programs**

- `recursiveMultiply.asm`: multiplication implemented recursively
- `nestedFunctions.asm`: nested procedure calls and stack frames
- `utilities.asm`: a small library (print string, int and hex, read int, print array, exit)

## Run it

Needs Java. The [MARS 4.5](http://courses.missouristate.edu/kenvollmar/mars/) MIPS simulator is included in `bin/`.

```bash
java -jar bin/mars-4-5.jar ca/ca.asm
```

Or run the course's autograder script: `bin/test.sh`.

## Tech

MIPS32 assembly, MARS simulator

## Credits

The assignment description in `HOWTO.md` and the test harness are from the course. The assembly code is my own.
