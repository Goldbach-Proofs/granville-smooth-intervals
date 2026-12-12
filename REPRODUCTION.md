# Reproducing the Standalone Lean Checks

## Scope

The two Lake targets check six public results in separate Lean environments. The 131 upstream Lean files are unchanged. The local files define a target proposition, import the inputs and inspect their types and axioms. No theorem here proves `Granville.Challenge` or the quantitative supplement.

Use [elan](https://github.com/leanprover/elan) and Git with the version in [lean-toolchain](lean-toolchain). Lean 4.36.0 and the nine dependencies in [lake-manifest.json](lake-manifest.json) are pinned. From a checkout of this repository, run the following commands.

~~~sh
lake exe cache get
lake build
lake env lean Audit.lean
lake env lean AuditVariance.lean
~~~

The first command fetches the Mathlib cache. In a prepared environment with those dependencies already built, it can be omitted. If memory is limited, set the environment variable `LEAN_NUM_THREADS` to 2 before building. Both targets are built by default. For separate builds use `lake build Results` and `lake build Variance`.

## Recorded checks on 12 December 2026 (UTC)

We reused the pinned dependency packages and compiled the imported project sources in a separate local Lake build directory on Windows. The first pair of imports built in about 17 minutes 40 seconds and the remaining four in about 13 minutes, with the builds overlapping. After assembling the two final targets, an incremental `lake build` succeeded in 33.5 seconds. Lake emitted warnings from upstream modules, including module-system and linter warnings. This was a local build with an existing dependency cache. A network bootstrap on another machine and independent kernel replay were not tested.

The two audit commands exited with status zero. Their combined output was

~~~text
'Conjectures.Goldbach.DeBruijn1951DickmanSmoothAsymptotic' depends on axioms: [propext, Classical.choice, Quot.sound]
'Conjectures.Erdos.EpsMrtShortExponential' depends on axioms: [propext, Classical.choice, Quot.sound]
'Conjectures.Erdos.EpsOai007WitnessCover' depends on axioms: [propext, Classical.choice, Quot.sound]
'Conjectures.Erdos.EpsOai007RandomPrimeRank' depends on axioms: [propext, Classical.choice, Quot.sound]
'Conjectures.Erdos.EpsOai007ForestCoding' depends on axioms: [propext, Classical.choice, Quot.sound]
'Conjectures.Erdos.EpsMrtL2ShortVariance' depends on axioms: [propext, Classical.choice, Quot.sound]
~~~

The axiom lists describe only the named declarations. The individual hypotheses are visible via the `#check` commands in each entry file. No third-party checker or Goldbach verification of this combined repository is claimed.

## Why there are two entry files

A test importing `Conjectures.Erdos.P1201` followed by `Conjectures.Goldbach.DeBruijn1951DickmanSmoothAsymptotic.PrimeAverages` failed with a duplicate declaration of `OAI.JointDickman.largePrimeSet`. The two dependency families are kept intact. Select **one** entry in a downstream Lean file. A proof using both families in the same environment will require a compatibility port.

## Source checks

[provenance.json](provenance.json) records paths relative to this repository. Prefix upstream paths with `lean/` at the stated revision. File hashes use SHA-256 and Git blob IDs use the original bytes. [SHA256SUMS](SHA256SUMS) covers all tracked files except itself. On a system with GNU coreutils, use `sha256sum -c SHA256SUMS` on a checkout with LF line endings. The manuscript PDFs are supplied for reading. Recompiling XeLaTeX can change the PDF metadata.
