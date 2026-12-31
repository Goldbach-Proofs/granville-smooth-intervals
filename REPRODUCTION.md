# Linux reproduction of Granville (4.4)

**Passed on 13 December 2026.** The [tested revision](https://github.com/Goldbach-Proofs/granville-smooth-intervals/tree/34e7806aeea47d297b0eea42e28fd0ef308cdfd8) is `34e7806aeea47d297b0eea42e28fd0ef308cdfd8`. The checked proof sources and Lake configuration are unchanged in the documentation update. The verification files were added afterwards.

## Repeat in a fresh directory

~~~sh
git clone https://github.com/Goldbach-Proofs/granville-smooth-intervals.git
cd granville-smooth-intervals
git checkout --detach 34e7806aeea47d297b0eea42e28fd0ef308cdfd8
export LEAN_NUM_THREADS=10
lake env lean --version
lake exe cache get
lake build
lake env lean AuditGranville.lean
lake env lean Audit.lean
lake env lean AuditVariance.lean
~~~

Use a smaller thread count if memory is limited. The first build can take substantial time. The checked revision predates the refreshed checksums. Use the documentation revision for the source checks below.

## What ran

The machine was x86_64 Linux. The [run record](verification/run.txt) includes Lean 4.36.0 (611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9), the manifest SHA-256 and the Git revisions of all nine packages, including Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. All nine matched the lock file. A prepared package cache replaced the first network bootstrap. Project-level builds used the following two stages on the same host. All times are UTC on 13 December 2026.

| Stage | Time | Result | Evidence |
|---|---|---|---|
| Source build from [e517f2e](https://github.com/Goldbach-Proofs/granville-smooth-intervals/commit/e517f2e842e9abdcdac02a6d8193fd8ef48a6448) | 11:15:29–12:02:34 | exit 0, 20,450 Lake jobs | [Full output, gzip](verification/build.log.gz) |
| Independent checkout of 34e7806, incremental `lake build` | 12:03:01–12:03:20 | exit 0, 20,452 Lake jobs | [Full output, gzip](verification/final.log.gz) |
| Three Lean audit commands | finished by 12:03:36 | all exit 0 | [Run record](verification/run.txt) |

Stage one unpacked a Git archive into an isolated directory without any project build products. It compiled 293 community modules, 803 GRH modules and three root modules from source. Its Granville entry checked the already proved upstream estimate. Stage two used a clean Git checkout from a bundle. It copied the first stage's package cache and build products, then Lake compiled Challenge, Results and Granville, including the new deductions. The worktree was clean before and after. Lake job counts include dependency work. They do not count new theorems. Both logs include upstream warnings, including module-system and linter diagnostics.

## Axioms

| Audit | Checked declarations | Output |
|---|---:|---|
| [AuditGranville.lean](AuditGranville.lean) | 7 | [Statement, types and axioms](verification/AuditGranville.txt) |
| [Audit.lean](Audit.lean) | 5 | [Five earlier inputs](verification/Audit.txt) |
| [AuditVariance.lean](AuditVariance.lean) | 1 | [Variance input](verification/AuditVariance.txt) |

Every printed list was exactly `[propext, Classical.choice, Quot.sound]`. No `sorryAx` or additional axiom occurred. The seven main checks cover the challenge, both counts, the upstream count and high-twist estimate, `LFunction_eq_zero_re` and `New.grh`. The output explicitly prints the real-interval proposition. This run checked Lean compilation and transitive axioms. It did not perform a second-kernel replay, a clean download of Mathlib, or peer review of the manuscript.

## Earlier six-input release, 12 December 2026 (UTC)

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

After an edit, including a README change, run this read-only check from the repository root in Bash with GNU tools. It recomputes the manifest from tracked paths in Git order, so it also detects missing or extra entries. It ignores untracked files, including local `.lake/` artifacts.

~~~bash
set -o pipefail
git ls-files -z -- ':(top,exclude,literal)SHA256SUMS' |
  xargs -0 -r sha256sum --text -- |
  diff -u SHA256SUMS -
~~~

Review the diff, update only the intended entries in `SHA256SUMS`, then rerun the check. Success produces no output and exits with status zero.
