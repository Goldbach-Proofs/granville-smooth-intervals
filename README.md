# Smooth integers in every interval of square-root length

**lXiaoSel1** · 12 December 2026 · AI-assisted preprint, version 1

[Main paper (PDF)](granville.pdf) · [Counting supplement (PDF)](counting.pdf) · [Main source](granville.tex) · [Supplement source](counting.tex)

This repository presents a proposed proof of [Andrew Granville's Challenge Problem 2000, §4.1, p. 295, equation (4.4)](https://dms.umontreal.ca/~andrew/PDF/msrire.pdf#page=29). The argument has undergone internal AI-assisted checks. External peer review and proof-assistant verification are outstanding.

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

## Sources and credits

- [Andrew Granville](https://dms.umontreal.ca/~andrew/PDF/msrire.pdf) states the problem and reviews the fixed-exponent smooth-number asymptotic.
- [Glyn Harman, Theorem 1](https://matwbn.icm.edu.pl/ksiazki/aa/aa91/aa9137.pdf) covers the exact length for $\alpha>1/(4\sqrt{e})$.
- [Kaisa Matomäki and Maksym Radziwiłł](https://annals.math.princeton.edu/wp-content/uploads/annals-v183-n3-p06-p.pdf) give the one-variable short-interval theorem and the earlier result with a length constant depending on the exponent.
- [Matomäki, Radziwiłł and Terence Tao, corrected version 3, Theorem 1.7](https://arxiv.org/pdf/1503.05121v3#page=6) provide the averaged exponential-sum estimate.
- [OpenAI, Ordinary two-point correlations of multiplicative functions, Part I, §§4–8](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/Ordinary-two-point-correlations-of-multiplicative-functions-September-24-2026/final.pdf) provides the divisor graph and moment method.
- [Stefan Ringer, Appendix E, especially Proposition E.2](https://github.com/StefanRinger/erdos-borwein-lambert-digits/blob/c71cbfc0124c4b0a50bb669d94f092af56ac11f6/paper/sections/two_point_estimate.tex) develops the parameter-dependent approach and truncated prime supplies.
- [Dimitris Koukoulopoulos and Terence Tao, Theorem 1](https://arxiv.org/pdf/2306.08615v4#page=2) provide the mean bound for the Erdős–Hooley Delta function used in the supplement.

## Contributions and review status

lXiaoSel1 selected the problem, directed the project and authorized this release. OpenAI models developed the mathematical arguments, searched the literature, wrote the drafts and carried out separate internal reviews. The main draft and the counting argument were checked in separate passes. These checks are fallible. This repository makes no claim of established priority.

## Building the papers

Both documents are standalone XeLaTeX sources. From this directory, run each command twice.

~~~sh
xelatex -no-shell-escape granville.tex
xelatex -no-shell-escape counting.tex
~~~
