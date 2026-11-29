# First compact certificate checkpoint for odd H2

This checkpoint covers the candidate decision data for both odd seeds, 281 and 383. It contains the four original search input files, their generator, the serialized output, the first two Lean verification modules, and their replay logs. It is part of Mason Hargrave's packaging work for H2 of upstream PR 52641.

## Reproduce the data

With Python 3 and SymPy 1.14.0, run the following in this directory.

```sh
sha256sum -c SHA256SUMS
python3 build_data.py
sha256sum -c SHA256SUMS
```

The generator checks closure and source conflicts against the supplied rows as it traverses the original trees. It also checks the two-way integer encoding and strictly forward stage references. The four files yield 295 stages, 619 distinct primes, 3,808 binary splits, 1,155 local witnesses and 293 forward transitions. The encoded field values total 108,953 ASCII bytes. The JSON file with field names and delimiters is 109,062 bytes. This is the decision data only.

## Reproduce the Lean checks

Restore the original 244-module proof archive from commit 77db26e2780e538cb628c4ad0dd1f656e79f9d9a in masonhargrave/open-math-agents, under research/Erdos1052/exponent13/OddExponent13Forces23Or31.tar.xz. Its SHA-256 is be06ff433a49feb63ea613e34af6334421219b04efbd36096137a80e97f4eff2. Use its replay.sh with its matching Mathlib Lake project. Set LEAN_BIN to the absolute Lean 4.33.1 executable and ODD_LEAN_PATH to the absolute replay-objects directory followed by the Mathlib Lake search paths, separated by colons. Run the following here.

```sh
bash replay.sh /tmp/odd-h2-compact-objects
```

The two modules separately prove soundness of the finite decision tree under an admissible row and leaf test and soundness of a successful rational upper-bound test under its arithmetic hypotheses. Both declarations were separately rebuilt and audited with the three standard axioms. The actual axiom report is in logs/Audit.log.

## What remains

The generic tree theorem does not assert that the encoded bytes, primes, transitions and all arithmetic tests satisfy its conditions. Its initial four-tag demonstration decoder is not the final decoder. The production parser needs the actual parity and prime-index encoding, must handle indexed local witnesses and forward stages, and must reject malformed input. The remaining work includes replaying the numerical tests in Lean, joining them to the original odd-branch assumptions and checking the single file with the project's checker. Follow later checkpoints for the active packaging work before recomputing anything.
