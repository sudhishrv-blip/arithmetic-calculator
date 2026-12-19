CALCULATOR SPECIFICATIONS
```
This file defines the rules the calculator follows. The RTL, the testbenches
and the Python answer checker must all match it.

1. NUMBER FORMAT

Representation        BCD, 4 bits per decimal digit (0 to 9)
Operand size          Up to 4 digits (0 to 9999)
Result size           Up to 8 digits (a product of two 4-digit numbers always fits)
Sign                  Sign-magnitude: 1 sign bit plus the BCD magnitude
Decimals, fractions   Not supported


2. OPERATORS AND PRECEDENCE

- The calculater follows BODMAS arithmetic priority
- Unary minus is not supported. Use 0-number to get a negative number.


3. ARITHMETIC RULES

Addition        Digit-serial, one BCD digit per clock cycle, using the
                4-bit adder core with +6 correction.
Subtraction     10's complement internally, converted back to sign and
                magnitude.
Multiplication  Shift-and-add, multi-cycle, with start and done handshake.
                Result sign is the XOR of the operand signs.
Division        Integer division, truncating toward zero (7 / 2 = 3,
                0-7 / 2 = -3), multi-cycle, with start and done handshake.
                The remainder is available internally.
Signed values   Intermediate results may be negative (3 - 5 - 2 = -4), so
                every value on the operand stack carries a sign bit.


4. INPUT FORMAT

- Input arrives one ASCII character at a time.
- Accepted characters: digits 0-9, + - * /, ( ), space, and =
- Spaces are ignored.
- = ends the expression and starts evaluation. Characters after = are ignored
- Maximum expression length: 32 characters, including =.


5. TOKENS

The tokenizer converts characters into tokens. Both the tokenizer and the
converter use this format.

NUM      A number            Value: BCD number (up to 4 digits)
OP       An operator         Value: + = 0, - = 1, * = 2, / = 3
LPAREN   Left bracket (      Value unused
RPAREN   Right bracket )     Value unused
END      The = character     Value unused


6. ERRORS

err_div0     The divisor is zero
err_ovf      A result has more than 8 digits
err_syntax   Invalid character, mismatched brackets, missing operand, or
             nesting deeper than 4
err_len      The expression is longer than 32