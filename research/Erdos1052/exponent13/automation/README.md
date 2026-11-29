# Resuming the exponent-13 research

The November 28 research assignment has entered handback. Read the [handback index, source links, and remaining mathematical obligations](HANDBACK.md) before taking a new lease.

[New researcher start here](RESEARCH-HANDOFF.md) · [Find a checked lemma by use](coverage/transfers/LEMMA-INDEX.md) · [Review new theorems across cases](coverage/transfers/WORKFLOW.md)

The authoritative copy is the research/erdos1052-exponent13 branch of masonhargrave/open-math-agents. Start each run from a newly resolved commit on this branch. The research directory is research/Erdos1052/exponent13. SUBMISSIONS.md tracks upstream targets, verified proofs, verdicts and open cases.

## Proof allocation

Begin with [active assignments](coverage/ALLOCATION.md) and run `python3 coverage/due.py`. Resume the named proof effort or the oldest unserved slot. Carry finished results to verification and publication, then reassign the worker. Use targeted overlap checks when choosing a new exact proof.

## Community work and literature

Consult the [exponent-13 coverage review](coverage/README.md) during each scheduled pass. It records open regions, which exact statements other contributors have proved, and published theorems that can replace work. Refresh a different open region in depth on successive passes and keep the certificate and submission queues moving. Use the [live case register](coverage/REGISTER.md) to assign open mathematical cells and check the exact official child index. Rotate the next available researcher onto the oldest unattended cell. Check other contributors’ exact hypotheses, current ownership and recent failed attempts before assigning a new subcase.

## High-even 383

In the automation directory, high-even/sources.zip contains all 444 local Lean modules, their dependency order, 148 original classifier fingerprints, verification logs, the Lean version and the Lake manifest. The external compiler and Mathlib packages are pinned to version and commit. The archive contains the original-number theorem conditional on the classifier, plus the proposed instantiation. A passing partial checkpoint certifies the listed modules. Verify the final theorem and its axiom report before calling the branch closed.

high-even/cache/index.json records compiler inputs, logs and exact products. Its immutable per-hash binary packs are in high-even/cache/blobs. Start from this index even when the machine has an old build. The first cache contains 274 audited modules from the full dependency graph; this count includes common prerequisites and differs from the 148 high-even classifier modules.

1. Read the backlog and obtain the current owner research branch SHA. Fetch automation/tools/fork_sync.py, checkpoint.py, runlog.py, high_even_pass.py and owner_identity.py from that exact commit. Download via GitHub, the connected GitHub app, or raw.githubusercontent.com. A blank working directory is sufficient.
2. Use the pinned Lean and Lake toolchain. The source archive includes lean-toolchain and lake-manifest.json. If neither program is installed, obtain the pinned official distribution before running a compiler. A matching local Mathlib build is an optional speedup. The default on a fresh system obtains the external dependencies from the lockfile.
3. Run the command below. Replace RUN_ID with a unique UTC time or invocation ID. The workspace directories are disposable. The journal persists to the owner's fork before and after the command. The proof runner verifies and restores the checked cache, replays missing modules in dependency order, independently audits the requested target, and pushes the new cache after each completed module. A concurrent index change causes a safe stop and a fresh restore. Use --restore-only on high_even_pass.py to test restoration without starting a proof.

```sh
python3 tools/runlog.py --run-id RUN_ID --stage high-even-383 \
  --completed 'See high-even/cache/index.json at the starting fork commit' \
  --recovery 'Restore the newest sources and cache in a fresh directory, read the previous output and rerun the first unverified module.' \
  --outbox ./outbox --timeout 600 -- \
  python3 tools/high_even_pass.py --work ./work --max-modules 2 --soft-seconds 300
```

For an existing Mathlib installation append --mathlib-root /path/to/pinned/project. Adjust a scheduled slice to the duration of the next module, or divide the numerical check into smaller kernel-verifiable certificates. Only successful Lean runs and their validated products enter the cache. If a deadline interrupts a long kernel check, keep that module pending and resume from its last durable prerequisite.

## Failures and publication

Use tools/runlog.py around research, checking or submission commands, supplying the actual completed work and concrete recovery instructions. It writes runs/RUN_ID/STEP/started.json first, then result.json with the exact command and arguments, elapsed-step timestamps, exit status and diagnostic, plus the compressed command output. A start record with no result identifies the interrupted step. Use authenticated helpers or credential stores for credentials. Never put secrets in command arguments or publish credentials in logs.

At startup and immediately before every upstream proof or reduction PR, run `python3 tools/owner_identity.py` with the active private `GH_CONFIG_DIR` or managed secret following [owner authentication](OWNER_AUTH.md). The underlying identity checks are `gh auth status --hostname github.com` and `gh api user --jq .login` in the same secure owner CLI session that will create the PR. A cross-run credential store has not been verified. Treat unavailable networking, an inaccessible environment or other transport failure separately from missing or expired credentials. Proceed only when the account query returns exactly `masonhargrave`. Verify the resulting author, head fork, exact proof file, and changed-file count. Check for duplicates again before retrying an uncertain submission. When owner authentication is lost, immediately alert Mason privately, name the affected verified proof and the required GitHub authorization step, and give only non-secret diagnostics. Keep credentials, session information, tokens, device codes and verification codes out of public run logs, the fork and PRs. Complete the secure flow directly at GitHub. The connected GitHub app may still archive validated files on Mason’s fork. Preserve unrelated files using fast-forward, conflict-aware writes and verify the resulting contents. Preserve a verified fork branch with a prefilled manual submission link, exact title and full description if upstream writes remain blocked. Never transfer submission to another contributor without Mason’s express approval.

## Other active work

The odd branch missing 23 and 31 has a complete 244-module proof in OddExponent13Forces23Or31.tar.xz in the parent directory. HighEvenOnly383.zip proves the previously established high-even reduction. OddTriple47Certificates.zip records checked prime restrictions in the joint branch. For the active joint-47 branch, use joint-47/sources.zip, joint-47/cache/index.json and joint-47/cache/blobs. The joint package contains 2,678 Lean sources, and its initial cache contains 968 checked objects. The same high_even_pass.py runner accepts --branch joint-47 and a target from its manifest. Keep new independent branches under their own folder with pinned inputs, logical hypotheses, exact arithmetic tables, replay scripts, command output, and manifest. Store completed and still-unverified modules separately. The pending numerical assertion for the joint odd 23,31,47 branch is a bound of 400. A branch must pass its complete Lean replay to count as a formal proof.

Check current registered statements, leases, duplicate PR paths and official verdicts each run. Submit eligible checked proofs only under @masonhargrave and track them in SUBMISSIONS.md. A merged reduction can register a child, while a successful CI job can precede registration. Official PRs #51917, #51942 and #52641 are Mason's reductions. #48667 is another contributor's low-even proof. The parent reductions have now merged. Monitor the two low-even solution PRs [#57047](https://github.com/lefttosolve2/open-math-agents/pull/57047) and [#57045](https://github.com/lefttosolve2/open-math-agents/pull/57045) for their official verdict artifacts. The odd H2 is registered; submit its compact file when it independently passes the official checker.
