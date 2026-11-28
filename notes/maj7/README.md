# Majority-7 monotone circuit upper bound

## Certificate
**size 21** fan-in-2 AND/OR circuit computing majority of 7 bits (threshold-4).

- File: `maj7_size21.txt`
- Verified: full 128-row truth table (Python), 128/128
- JSON: `maj_best_128.json`

## Circuit (output = last wire w27)
```
w7  = OR(0,1)
w8  = AND(1,0)
w9  = OR(7,2)
w10 = AND(2,7)
w11 = OR(10,8)
w12 = OR(3,4)
w13 = AND(4,3)
w14 = AND(12,9)
w15 = AND(5,14)
w16 = OR(15,13)
w17 = AND(15,13)
w18 = OR(5,14)
w19 = AND(18,16)
w20 = AND(11,18)
w21 = AND(6,20)
w22 = OR(21,19)
w23 = OR(20,17)
w24 = AND(8,2)
w25 = OR(22,24)
w26 = OR(6,23)
w27 = AND(26,25)   # output
```

## Related constructions
| size | file | method |
|------|------|--------|
| 24 | maj7_size24.txt | thermometer 3+4 |
| 22 | maj7_size22.txt | sorting network 3+4 (optimal under split) |
| **21** | **maj7_size21.txt** | local search → freeze-12 + SAT tail |

## Lower-bound notes (subproblem SAT)
- T1..T3 on 3 inputs: min 6
- T1..T4 on 4 inputs: min 10
- Combine of 7 threshold wires: min 6
- Separated architecture ⇒ **22 optimal**; size 21 needs cross edges (this circuit has them)

## Platform
Target gap class: majority / threshold upper bound ≤21 (e.g. L-meta-18380 style).
When desk issues such a gap: formalize as Outside Circuit + `decide`, submit reason=submitted.
