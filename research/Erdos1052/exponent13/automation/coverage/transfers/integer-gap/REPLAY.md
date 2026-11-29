# Replay the exact integer transfer

The [upstream-independent finite-complement module](https://github.com/masonhargrave/open-math-agents/tree/431acce87a67f2d3b39dd88b095c9f4e5b33bff6/research/Erdos1052/exponent13/automation/coverage/passes/20261129T030447Z/finite-complement) supplies the generic list inequality. Restore its source package and replay it with its provided script against the pinned Lean 4.33.1 and Mathlib manifest. Make the resulting five .olean files and the pinned Mathlib search paths visible to Lean. Place the new TailGap.lean in a separate directory, put that directory first on LEAN_PATH, and run the following there using the same compiler binaries.

```sh
lean -j1 -o TailGap.olean TailGap.lean
leanchecker -v TailGap
```

Source imports the verified FiniteComplement module plus three Mathlib files. Both public declarations use only propext, Classical.choice and Quot.sound. The [recorded output](TailGap.log) contains the compiler’s reports and replay result. The natural-number balance must account for the whole finite set. Applying the lemma to a charged subset requires first proving a strict deficit for that subset itself.
