# From the uniform count to Granville (4.4)

[Granville.lean](Granville.lean) proves [the original proposition](Challenge.lean). The proof uses [the uniform count](Conjectures/Goldbach/GranvilleUniformLogarithmicallyShortenedSmoothIntervalCount.lean) accepted in [upstream PR #10300](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/10300). This document follows the Lean dependencies. The original paper and supplement are preserved separately.

## Quantifiers and conventions

* The exponent $\delta>0$ is chosen before $\alpha$ and $\varepsilon$. The lower-bound constant and threshold may depend on $\alpha$ and $\varepsilon$. The window coefficient may vary with $x$ throughout $[(\log x)^{-\delta},1]$.
* [Mathlib at the locked revision](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/NumberTheory/SmoothNumbers.lean#L241) defines membership by a strict bound on prime factors. For a prime $p$, the test $p<\lfloor x^\alpha\rfloor+1$ is exactly $p\le x^\alpha$. The filtered integer interval begins at $\lfloor x\rfloor+1$ and ends at $\lfloor x+c\sqrt{x}\rfloor$.
* [The fixed-window corollary](Granville.lean#L22) takes $d=\min(c,1)>0$. Eventually $(\log x)^{-\delta}\le d$. The smaller window embeds into the requested one and the new constant is $bd$.
* [The existence proof](Granville.lean#L45) sets $c=\varepsilon=1$ and obtains an integer from a positive finite count. It converts both floor inequalities and the prime-factor condition back to real inequalities.

## Analytic inputs

1. The [high-twist proof](Conjectures/Goldbach/GranvilleUniformHighTwistSmoothPairPrefixDecay.lean) combines a correlation estimate with a short-sum bound using [LFunction_eq_zero_re](Migrated/lsernau/grh-lean/grh_show_term/src/Main.lean). This theorem is derived from [New.grh](Migrated/lsernau/grh-lean/grh_show_term/src/New/Main.lean). The GRH module is compiled as source. The submission metadata field uses_grh does not describe all transitive imports.
2. [Slim.matching](Conjectures/Goldbach/GranvilleUniformLogarithmicallyShortenedSmoothIntervalCount/Matching.lean#L20) selects a common shortening exponent, then chooses the block length for each smoothness exponent. The zero-frequency, strip and high-frequency bounds control the moving windows.
3. [Slim.from_matching](Conjectures/Goldbach/GranvilleUniformLogarithmicallyShortenedSmoothIntervalCount/Interval.lean#L8) converts these pairs to a bound on the count of distinct integers. [ThinSample](Conjectures/Goldbach/GranvilleUniformLogarithmicallyShortenedSmoothIntervalCount/ThinSample.lean) supplies the selection estimates.
4. [AuditGranville.lean](AuditGranville.lean) prints the original proposition, checks the three results, the two upstream endpoints and the two GRH declarations, and reports the axioms used by each.

## Import environments

The two earlier groups [Results](Results.lean) and [Variance](Variance.lean) are separate Lake targets. Combining them would introduce overlapping declarations. [Challenge](Challenge.lean) holds the shared target so that the new proof can import the statement without importing all five historical inputs. The default build includes the new proof and both earlier targets.

[Source index](SOURCES.md) · [Reproduction](REPRODUCTION.md) · [Earlier plan at 2ddb40e](https://github.com/Goldbach-Proofs/granville-smooth-intervals/blob/2ddb40ee5b7756eb9108bd92e940d1b3c9c5531a/FORMALIZATION.md)
