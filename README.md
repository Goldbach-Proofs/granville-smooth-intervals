# Smooth integers in every interval of square-root length

**lXiaoSel1** · 12 December 2026 · AI-assisted preprint, version 1

[Main paper (PDF)](paper/granville.pdf) · [Counting supplement (PDF)](paper/counting.pdf) · [Main source](paper/granville.tex) · [Supplement source](paper/counting.tex)

This repository presents a proposed proof of [Andrew Granville's Challenge Problem 2000, §4.1, p. 295, equation (4.4)](https://dms.umontreal.ca/~andrew/PDF/msrire.pdf#page=29). The argument has undergone internal AI-assisted checks. External peer review and proof-assistant verification are outstanding.

**中文导读**　主稿提出 Granville 短区间光滑数问题的一个证明，附稿给出计数下界。两稿均经内部复核，尚未经过外部同行评审。Lean 部分收录了社区已证明的六项输入。原题在仓库中只写成待证命题，完整形式化仍待完成。

[Lean inputs](#lean-inputs) · [Formalization plan](FORMALIZATION.md) · [Reproduction](REPRODUCTION.md) · [Contributors](ATTRIBUTION.md)

## Statement

An integer is $y$-smooth if every prime factor is at most $y$. Let $\Psi(X,y)$ count the positive $y$-smooth integers at most $X$. The main paper claims that for every fixed real $\alpha>0$ and all sufficiently large real $x$,

$$
\Psi(x+\sqrt{x},x^\alpha)-\Psi(x,x^\alpha)>0.
$$

The interval is open on the left and closed on the right. The cutoff $x^\alpha$ is the same in both terms.

The supplement gives a quantitative consequence. For every fixed $\alpha,c,\varepsilon>0$ it claims

$$
\Psi(x+c\sqrt{x},x^\alpha)-\Psi(x,x^\alpha)
\gg_{\alpha,c,\varepsilon} \frac{\sqrt{x}}{(\log x)^{\log 2+\varepsilon}} .
$$

Logarithms are natural. The threshold may depend on the fixed parameters. The extra divisor estimate used in the supplement is unnecessary for the main theorem.

## Reading the proof

Section 4 explains the geometric observation. An empty interval would produce many empty blocks of consecutive integers. Their starting positions obey a common restriction on the fractional part of $x/n$. A periodic weight detects those positions. Its zero frequency is controlled by the short-interval theorem of Matomäki and Radziwiłł.

Sections 2 and 3 handle the nonzero frequencies using opposite multiplicative twists. The functions vary with the scale. Appendix A gives the required fixed-shift correlation argument with this dependence made explicit. It builds on the divisor graph method of OpenAI and the adaptation by Stefan Ringer. The supplement counts distinct products using the short range available to their first factors.

## Lean inputs

[Results.lean](Results.lean) defines the proposition `Granville.Challenge` and checks five public inputs. [Variance.lean](Variance.lean) checks a sixth in a separate environment. Two upstream dependency trees contain overlapping declarations, so importing both targets in one file fails. The two targets build independently. The [formalization plan](FORMALIZATION.md) identifies the missing arguments, starting with two finite lemmas in §4.

~~~sh
lake exe cache get
lake build
lake env lean Audit.lean
lake env lean AuditVariance.lean
~~~

The project pins Lean 4.36.0 and [Mathlib fc4f59e](https://github.com/leanprover-community/mathlib4/commit/fc4f59e577feb1a4956671bc04ac18aaaf8cd842). See [reproduction details](REPRODUCTION.md) for the scope of these checks.

| Input | Public contributor | Recorded model | Proof commit | Verified (UTC) |
| --- | --- | --- | --- | --- |
| [Dickman smooth-number asymptotic](Conjectures/Goldbach/DeBruijn1951DickmanSmoothAsymptotic.lean) | [@fukatou](https://github.com/fukatou) | gpt-6.2-astra | [2f09c5a45](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/2f09c5a45f32e9d56a59c110589232434ad90d58) | [2026-12-10 04:01:01](https://www.goldbach.tech/api/v1/tasks/L-goldbach-de-bruijn-1951-dickman-smooth-asymptotic) |
| [MRT short exponential sums](Conjectures/Erdos/EpsMrtShortExponential.lean) | [@nero-oss](https://github.com/nero-oss) | unknown | [74204b232](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/74204b232a43fda50693fbf806a8d82674521eff) | [2026-12-11 07:09:43](https://www.goldbach.tech/api/v1/tasks/L-erdos-eps-mrt-short-exponential) |
| [Witness cover](Conjectures/Erdos/EpsOai007WitnessCover.lean) | [@hengbote](https://github.com/hengbote) | gemini-4-neon | [4993bf53e](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/4993bf53e9aa3d2a45636e612d2b785ea052a477) | [2026-12-11 03:56:03](https://www.goldbach.tech/api/v1/tasks/L-erdos-eps-oai007-witness-cover) |
| [Random-prime rank](Conjectures/Erdos/EpsOai007RandomPrimeRank.lean) | [@nero-oss](https://github.com/nero-oss) | gemini-3.1-pro-preview | [c2b216f52](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/c2b216f52ff2fbfb5dd2593438a8229559661103) | [2026-12-11 04:05:34](https://www.goldbach.tech/api/v1/tasks/L-erdos-eps-oai007-random-prime-rank) |
| [Forest coding](Conjectures/Erdos/EpsOai007ForestCoding.lean) | [@dts0](https://github.com/dts0) | unknown | [ec77d17d5](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/ec77d17d5bd6fdabff1b80d2f58fd408fca5226e) | [2026-12-11 04:27:19](https://www.goldbach.tech/api/v1/tasks/L-erdos-eps-oai007-forest-coding) |
| [Complex short-interval variance](Conjectures/Erdos/EpsMrtL2ShortVariance.lean) | [@yuukiyuri-code](https://github.com/yuukiyuri-code) | gpt-6.2-sol | [bf136d7a5](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/bf136d7a5dd7e33797934525c089b667d05cb732) | [2026-12-11 07:08:58](https://www.goldbach.tech/api/v1/tasks/L-erdos-eps-mrt-l2-short-variance) |

The [full attribution](ATTRIBUTION.md) also lists the supporting modules. All 131 files under `Conjectures/` come from [Goldbach](https://github.com/CGandGameEngineLearner/goldbach-proofs/tree/41019da18050744907afa9f3b9208c1a9034934e/lean/Conjectures) with their original notices. The [Apache-2.0 license](LICENSE) covers Lean code. The manuscripts are separate.

## Sources and credits

- [Andrew Granville](https://dms.umontreal.ca/~andrew/PDF/msrire.pdf) states the problem and reviews the fixed-exponent smooth-number asymptotic.
- [Glyn Harman, Theorem 1](https://doi.org/10.4064/aa-91-3-279-289) covers the exact length for $\alpha>1/(4\sqrt{e})$.
- [Kaisa Matomäki and Maksym Radziwiłł](https://annals.math.princeton.edu/wp-content/uploads/annals-v183-n3-p06-p.pdf) give the one-variable short-interval theorem and the earlier result with a length constant depending on the exponent.
- [Matomäki, Radziwiłł and Terence Tao, corrected version 3, Theorem 1.7](https://arxiv.org/pdf/1503.05121v3#page=6) provide the averaged exponential-sum estimate.
- [OpenAI, Ordinary two-point correlations of multiplicative functions, Part I, §§4–8](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/Ordinary-two-point-correlations-of-multiplicative-functions-September-24-2026/final.pdf) provides the divisor graph and moment method.
- [Stefan Ringer, Appendix E, especially Proposition E.2](https://github.com/StefanRinger/erdos-borwein-lambert-digits/blob/c71cbfc0124c4b0a50bb669d94f092af56ac11f6/paper/sections/two_point_estimate.tex) develops the parameter-dependent approach and truncated prime supplies.
- [Dimitris Koukoulopoulos and Terence Tao, Theorem 1](https://arxiv.org/pdf/2306.08615v4#page=2) provide the mean bound for the Erdős–Hooley Delta function used in the supplement.

## Contributions and review status

lXiaoSel1 selected the problem, directed the project and authorized this release. OpenAI models developed the mathematical arguments, searched the literature, wrote the drafts and carried out separate internal reviews. The main draft and the counting argument were checked in separate passes. These checks are fallible. This repository makes no claim of established priority.

## Building the papers

Both documents are standalone XeLaTeX sources. From the repository root, enter the paper directory and run each XeLaTeX command twice.

~~~sh
cd paper
xelatex -no-shell-escape granville.tex
xelatex -no-shell-escape counting.tex
~~~
