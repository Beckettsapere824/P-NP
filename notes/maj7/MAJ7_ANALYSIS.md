# Majority-7 fan-in-2 AO — decomposed lower bounds

## Verified constructions
| size | method |
|------|--------|
| 24 | thermometer 3+4 |
| **22** | **sort 3 + sort 4 + combine** (optimal under split) |

## Exact subproblem minima (SAT-proved)
| subproblem | min size | notes |
|------------|----------|-------|
| T1,T2 on 2 inputs | **2** | trivial AND+OR |
| T1,T2,T3 on 3 inputs | **6** | matches 3-sort; k=5 UNSAT |
| T1..T4 on 4 inputs | **10** | matches 4-sort; k=9 UNSAT |
| combine of 7 threshold wires | **6** | k=5 UNSAT; 4 products + OR-tree |

## Consequence
Under **separated** left/right/combine architecture:
**6 + 10 + 6 = 22 is optimal.**

Any size-21 circuit **must** have cross edges: at least one gate whose two inputs come from different sides of a 3+4 partition (or a completely different topology).
