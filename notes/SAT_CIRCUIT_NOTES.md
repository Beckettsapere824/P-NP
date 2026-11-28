# Circuit SAT (Direction-4) — do not skip

## Done (not abandoned)
1. `pip install python-sat` → Glucose3 works on Hades 1.2GiB
2. Correct Tseitin encoding (L/R per gate, one-hot wire select)
3. Verified: edge AND k=1; star k=2
4. **L-meta-11674**: SAT proves **AO ≤ 10** in 1.6s (cover construction was 11)
5. AO ≤ 7 UNSAT (~22s). AO 8–9 = harder UNSAT (minutes+)
6. AON search below 10 is the refute certificate path; UNSAT proofs need longer wall time

## Why random was insufficient
Random never found size 10; SAT did in seconds when the instance is SAT.

## Next time on lease
- Binary search AO min with SAT
- For each candidate AON size < ao_min, run Glucose with multi-minute timeout
- If AON SAT → extract gates → Lean Outside counterexample
- If all AON < ao_min UNSAT → supports prove direction (still not a Lean ∀ proof by itself)
AO9 Glucose killed before result (likely OOM/session); AO10 was SAT 1.6s
AON9 OOM on solve (UNSAT hard); AO10 SAT remains best positive
