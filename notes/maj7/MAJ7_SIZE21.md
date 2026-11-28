# Majority-7 size-21 AO circuit — VERIFIED

## Result
- **size 21**, fan-in-2 AND/OR only
- Full truth table: **128/128** correct
- File: `artifacts/maj7_size21.txt`

## Circuit
```
w7:  OR(0,1)
w8:  AND(1,0)
w9:  OR(7,2)
w10: AND(2,7)
w11: OR(10,8)
w12: OR(3,4)
w13: AND(4,3)
w14: AND(12,9)
w15: AND(5,14)
w16: OR(15,13)
w17: AND(15,13)
w18: OR(5,14)
w19: AND(18,16)
w20: AND(11,18)
w21: AND(6,20)
w22: OR(21,19)
w23: OR(20,17)
w24: AND(8,2)
w25: OR(22,24)
w26: OR(6,23)
w27: AND(26,25)  ← output
```

## How found
1. Local search reached 127/128 (fail only on m=7 = {x0,x1,x2})
2. Freezing first 12 gates of that circuit, SAT on free tail (9 gates) → 128/128
3. Cross-structure in tail + w24=AND(8,2) closes the last fail

## Prior bounds
- Separated 3+4 sort architecture: proven min 22 (subproblem SAT)
- size 21 requires cross edges (this circuit has them)
