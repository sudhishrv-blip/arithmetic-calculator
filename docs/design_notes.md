# Design Notes

## 4-bit adder core
Only a 4-bit ripple adder is used as the core of ALU instead of higher bit adders.
This saves area in exchange for a negligible delay.
Also provides exposure to synchronizing and reusing components using a clock, when handling multi-digit operations

## BCD correction using a 5-bit sum
Used 5 bit adder for bcd correction, 

## Subtraction by 9's complement
Reuses the BCD adder instead of building a borrow-based subtractor.
10's complement was not prefered to avoid edge cases developed when calculating complement of 0. 


## Minued is complemented instead of subtraheand
In order to utilize the carry function of a BCD adder as a borrow,
minued is complemented instad of subtrahend and sign of the final answer is inverted.
Due to which, when carry-in is the final output is one less than actual diffrence