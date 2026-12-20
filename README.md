# Arithmetic Calculator

A BCD-based expression-evaluating calculator written in Verilog.

## Goal

Build a calculator in synthesizable Verilog that:

- Accepts expressions and follows BODMAS precedence
- Converts infix to postfix, then evaluates the expression
- Evaluates it with a stack and an ALU built around a clock-synchronized 4-bit adder core
- Supports `+ - * /`, with parentheses
- Reports errors (divide by zero, overflow, bad syntax) with flags

Full rules and limits will be in [docs/specs.md].

## Progress

- [x] 4-bit adder
- [x] BCD adder using 4-bit adder
- [ ] 10's complement converter and subtractor
- [ ] Multi-digit adder and subtractor
- [ ] Multiplier
- [ ] Divider
- [ ] Operation controller (FSM)
- [ ] Operand stack and operator stack
- [ ] Infix-to-postfix converter
- [ ] Expression string decoder (tokenizer)
- [ ] FIFO input buffer
- [ ] BCD-to-7-segment output driver
- [ ] Component integration
- [ ] Python random expression generator and checker

## Folder Structure

```
components/    synthesizable design files (one module per file)
testbenches/   testbenches (tb_<module>.v)
scripts/       Python answer checker and helper scripts
docs/          spec, block diagram, waveform screenshots
```

## How to Simulate

Example for the 4-bit adder:

```
iverilog -o sim testbenches/tb_adder4.v components/adder4.v
vvp sim
gtkwave dump.vcd
```

## Tools

- Verilog (RTL), Icarus Verilog, GTKWave
- Python (answer checker)
- Git and GitHub

## License

MIT License. See [LICENSE](LICENSE).