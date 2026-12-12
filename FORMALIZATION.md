# From the preprint to a Lean theorem

The goal is §4.1, equation (4.4) in [Granville's survey](https://dms.umontreal.ca/~andrew/PDF/msrire.pdf#page=29). The definition **Granville.Challenge** in [Results.lean](Results.lean) records the target as a proposition. The proof is open in this repository. The stronger counting statement is a separate project.

## What the imports supply

| File | Input | Intended use | What a formal proof must add |
| --- | --- | --- | --- |
| Results | Dickman asymptotic | Long averages in (1.1) | Match moving cutoffs, interval differences and positivity. Handle the endpoint and the range where the cutoff is larger than the factors separately. |
| Results | MRT short exponential sums | Averaged exponential estimate | Match real and integer windows, the function extension, the normalization and the order of limits. |
| Results | Random-prime rank | Appendix A, suppression of high-rank patterns | Extract an integer minor independent of the sampled column. Check the atom, support and size bounds before applying the estimate. |
| Results | Witness cover | Appendix A, singleton residues | Construct the Boolean tests and bound their supports. Use the private singleton guaranteed for each selected test. The lemma does not say that the selected tests cover all singletons. |
| Results | Forest coding | Appendix A, counting patterns | Build the blocks, prove the nonvanishing step sums and bound the exceptional sites. |
| Variance | Complex short-interval variance | Zero frequency in (4.1) | Pass from a complex model to the nonnegative indicator, control the boundary cells and take the limits in the prescribed order. |

See [the attribution table](ATTRIBUTION.md) for individual sources and [the manifest](provenance.json) for the exact names. The two entry files use separate Lean environments. The original variance dependency and a Dickman dependency both define `OAI.JointDickman.largePrimeSet`. A joint proof will require reconciling those definitions, for example by porting one set of helpers to a fresh namespace, then rechecking the bridge theorems.

## A finite starting point in §4

Take real $N\ge 2$, natural $H\ge5$, $x=N^2$ and $T=x^\alpha$. Use the integer cutoff $Y=\lfloor T\rfloor+1$ since Mathlib tests prime factors strictly below $Y$. Let $S$ consist of the smooth integers in $[N/(3H),N/(2H)]$. Let $I$ consist of the integers in $[2HN,4HN]$.

1. **Construct disjoint blocks.** For $m\in S$ use the $H$ consecutive starts $J_m$ beginning at $\lceil x/m\rceil$. The interval $[x/m,(x+N)/m]$ has length at least $2H$. Thus for each start $n$, all $m(n+i)$ with $1\le i\le H$ belong to $(x,x+N]$. Also $n\in I$ and $|x/n-m|\le 1/H$. For $m<m'$ the inequality $Nm<x(m'-m)$ separates their start intervals. Disjointness is needed for starts only.
2. **Charge empty blocks.** Write $A(n)$ for the fraction of smooth integers among $n+1,\ldots,n+H$. Suppose $d>0$, $H|S|\ge dN/12$, and $W$ is nonnegative and equals one within $1/H$ of each integer. Suppose also that

$$
\sum_{n\in I} W(x/n)(A(n)-d)^2 < d^3 N/12.
$$

An empty target interval forces $A(n)=0$ at every constructed start by multiplicative closure. The starts alone then contribute $d^2 H|S|\ge d^3 N/12$, a contradiction. This implication is conditional on the two estimates. The finite argument does not establish either estimate.

## Another bridge for the zero frequency

For a nonnegative indicator, write $D$ for its long mean. The complex approximant $Z$ in the variance theorem has $|Z|\le D$ by the triangle inequality. Let $A$ be the real short mean over a window of length $H$ with normalized integration over $[X,2X]$. If the mean square of $A-Z$ is at most $b$, then the normalized $L^2$ norm of $A$ is at most $D+\sqrt b$. If $|\mathbb E A-D|\le e$, expanding the square gives

$$
\mathbb E(A-D)^2\le 2D\sqrt b+b+2De .
$$

For integer $10\le H\le X$ each shift by $i$ costs at most $i/X$ in the mean. Two endpoint cells cost at most $2/X$, giving $e\le(H+5)/(2X)$. The step function and the discrete second moment around the limiting density differ by at most another $2/X$. Put $X=2HN$, take $N$ to infinity at fixed $H$, then let $H$ grow. Formalizing this step would use the hypotheses on the indicator and the long mean.

## Remaining mathematical work

The central obligation is the fixed-shift estimate uniform in the moving functions of Appendix A. It requires the prime supplies, centering and deletion estimates, graph moment bounds and passage to directed sums. The rank, witness and coding results only handle pieces of this argument. The twist separation in §2, reciprocal-phase cancellation in §3, and the Fourier approximation and assembly in §4 also need formal proofs. A proof for a typical interval alone would leave the all-interval quantifier open.
