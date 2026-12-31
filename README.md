# Granville 短区间光滑数猜想的 Lean 4 证明

**首次性候选**　[主仓缩窗计数证明](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/f4c721348ad9eaa771f94ca31ca511989fca50c4)于北京时间 2026-12-13 00:01:18 通过验收，00:02:45 合入。按下文截至 12 月 13 日的检索，未见更早的原题全范围完整 Lean 证明或同样的一致缩窗计数下界。原题的纸面首证另计。

**数学影响力自评 · 四大刊级潜力**　原题要求对任意固定的正指数，在每个充分靠后的平方根长度区间内找到光滑数。加强版还把区间按对数因子缩短，并给出一致的数量下界。 此分档仅供选题参考，不代表获奖、录用或同行评议结论。

**我们用 Lean 4 证明了 Andrew Granville 提出的短区间光滑数猜想**，即他在综述中列为 [Challenge Problem 2000 的问题（第 295 页，公式 4.4）](https://dms.umontreal.ca/~andrew/PDF/msrire.pdf#page=29)。

**原题问的是**，无论把正数 $\alpha$ 固定得多小，当 $x$ 足够大时，每个区间 $(x,x+\sqrt{x}]$ 里是否都能找到一个正整数，使它的所有素因子都不超过 $x^\alpha$？这样的整数称为 $x^\alpha$-光滑数。

**答案是肯定的。** 我们还证明，存在一个与 $\alpha$ 无关的常数 $\delta>0$，即使把区间长度从 $\sqrt{x}$ 缩短到 $\sqrt{x}/(\log x)^\delta$，结论仍然成立，并且可以给出区间内光滑数的[数量下界](Granville.lean#L14)。

**Zenodo 归档 · Cite this work**

- [Lean 4 证明与复现日志 · Software DOI 10.5281/zenodo.25154772](https://doi.org/10.5281/zenodo.25154772) 对应 [`ece934792f`](https://github.com/Goldbach-Proofs/granville-smooth-intervals/tree/ece934792f82b9eacb1cd0cfe259cd70e94408c8)。复现或引用此版本时请使用该 DOI。
- [软件全部版本 · All versions DOI 10.5281/zenodo.25154771](https://doi.org/10.5281/zenodo.25154771)
- [论文预印本 · Preprint DOI 10.5281/zenodo.25123063](https://doi.org/10.5281/zenodo.25123063) — Xuan Tang and Hanxiao Zhang

## A Lean 4 proof of Granville's conjecture on smooth numbers in short intervals

**We proved [Granville's Challenge Problem 2000, equation (4.4)](https://dms.umontreal.ca/~andrew/PDF/msrire.pdf#page=29) in Lean 4.** For every fixed $\alpha>0$ and all sufficiently large real $x$, the interval $(x,x+\sqrt{x}]$ contains a positive integer whose prime factors are all at most $x^\alpha$. We also prove a quantitative lower bound that holds even for intervals of length $\sqrt{x}/(\log x)^\delta$, with one $\delta>0$ valid for every $\alpha$.

[原题证明](Granville.lean#L45)使用仓库收录的 [Dirichlet GRH 形式化证明](Migrated/lsernau/grh-lean/grh_show_term/src/Main.lean)，最终定理无需另加 GRH 假设。The proof uses the included Lean proof of Dirichlet GRH. The final theorem has no GRH premise.

[Statement](Challenge.lean) · [Lean proof](Granville.lean) · [Axiom checks](AuditGranville.lean) · [Reproduction](REPRODUCTION.md) · [48 source commits](SOURCES.md)

**[Linux reproduction passed · Linux 复现报告](https://github.com/Goldbach-Proofs/granville-smooth-intervals/discussions/2)** — [34e7806](https://github.com/Goldbach-Proofs/granville-smooth-intervals/tree/34e7806aeea47d297b0eea42e28fd0ef308cdfd8) · [Build record](verification/run.txt) · [Main audit](verification/AuditGranville.txt). All 13 audited declarations use only `propext`, `Classical.choice` and `Quot.sound`. 三项主结论及其关键输入均通过公理检查，未检出 `sorryAx`。

## 我们比前人推进了什么？ · What changed?

**原题要求三个条件同时成立。** 对任意固定的 $\alpha>0$ 和每个充分大的实数 $x$，区间长度恰为 $\sqrt{x}$ 时就要保证存在光滑数。我们的证明满足这三个条件，还允许区间长度与 $\sqrt{x}$ 的比值趋于零。

| 工作 · Result | 光滑性指数 · Smoothness exponent | 区间长度 · Window length | 保证 · Guarantee |
|---|---|---|---|
| [Harman (1999), Thm. 1](https://doi.org/10.4064/aa-91-3-279-289) | $\alpha>1/(4\sqrt e)$ | $\sqrt{x}$ | 在这一指数范围内覆盖原题 · Exact length in this range |
| [Matomäki–Radziwiłł (2016), Cor. 1](https://annals.math.princeton.edu/wp-content/uploads/annals-v183-n3-p06-p.pdf#page=2) | 任意固定 $\alpha>0$ | $C(\alpha)\sqrt{x}$ | 至少 $\sqrt{x}/(\log x)^4$ 个 · Count lower bound |
| [Granville (4.4)](https://dms.umontreal.ca/~andrew/PDF/msrire.pdf#page=29) | 任意固定 $\alpha>0$ | $\sqrt{x}$ | 至少一个 · Existence |
| **[本项目 · This proof](Granville.lean#L14)** | 任意固定 $\alpha>0$ | $c\sqrt{x}$，$(\log x)^{-\delta}\le c\le 1$ | 至少 $bc\sqrt{x}/(\log x)^{\log 2+\varepsilon}$ 个 · Uniform lower bound |

表中 $b>0$ 和 $x$ 的起点可以依赖 $\alpha,\varepsilon$，对允许范围内的全部 $c$ 一致有效。

**区间更短。** 2016 年的推论允许长度系数依赖 $\alpha$，没有保证系数可取 $1$。我们取 $c=1$ 就得到原题，取 $c=(\log x)^{-\delta}$ 则得到长度 $o(\sqrt{x})$ 的窗口。同一个 $\delta>0$ 对所有固定 $\alpha>0$ 有效。这是对数幂尺度的改进，尚未达到对所有这类 $\alpha$ 都能把长度降至 $x^{1/2-\eta}$ 的结论。

**计数下界更大。** 在长度 $\sqrt{x}$ 上，我们把分母中的对数指数降到 $\log 2+\varepsilon$，其中 $\log 2\approx0.6931$，$\varepsilon>0$ 可以任意小。Matomäki 和 Radziwiłł 在推论 1 中给出的指数是 $4$，并在紧接着的讨论中指出可进一步降到 $\log 4\approx1.3863$。比较时需注意两项结果的窗口长度不同。

**Scope of the improvement.** For every fixed $\alpha>0$ and every sufficiently large $x$, we obtain the exact coefficient one required by Granville and a further logarithmic shortening uniform in $\alpha$. At length $\sqrt{x}$ the logarithmic loss in our count is $\log 2+\varepsilon$. The 2016 corollary gives exponent $4$ on a window of length $C(\alpha)\sqrt{x}$ and discusses a refinement to $\log 4$. [Jain, Theorem 1.2](https://arxiv.org/pdf/2502.10530#page=2) treats smaller smoothness cutoffs in longer windows. [Younis](https://arxiv.org/abs/2409.05761) proves an asymptotic formula in longer intervals. Our estimate gives a lower bound.

### 首次性与检索范围 · Priority

截至 2026 年 12 月 13 日，我们核查了所引文献、arXiv、Zenodo、DataCite 和 GitHub 公开记录。在这个范围内，**我们未找到更早对 Granville 原题全范围的完整 Lean 证明，也未找到更早给出上述一致缩窗计数下界的工作**。原题的纸面证明、加强定理与 Lean 形式化是三项不同的优先权问题。下表记录本项目的公开进展，无法单凭时间戳断定全球首创。

In the sources searched through 13 December 2026, we found no earlier complete Lean proof of (4.4) in its full range and no earlier result giving the uniform shrinking-window count above. The timeline documents this project's work. Priority for a paper proof of the original conjecture remains a separate question.

## When the proof entered the record · 成果时间线

**The first complete uniform count we located in the Goldbach mainline was accepted at 00:01:18 Beijing time on 13 December 2026.** [@gfhdhytghd](https://github.com/gfhdhytghd) submitted the 40-file proof using GPT-6.3-Astra and Codex. [PR #10300](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/10300) merged it at 00:02:45. The explicit deduction of (4.4) in this repository came later.

**我们在主仓查到的首个完整缩窗计数证明于北京时间 2026 年 12 月 13 日 00:01:18 通过平台验收，00:02:45 合入主分支。** 主仓定理已经蕴含原题。本仓随后把从计数下界到原题的推导也写成 Lean，并保留早期手稿及其署名。

All dates below are in 2026. Git times are committer times. GitHub PR times, desk times and DOI registration times come from their respective services. 月日及时间按两地分别列出，跨日时以各列日期为准。

| Milestone · 事件 | UTC | 北京时间 UTC+8 | Evidence · 证据 |
|---|---|---|---|
| Manuscript and counting supplement · 手稿及计数附稿 | 12-12 10:08:45 | 12-12 18:08:45 | [54ee66a](https://github.com/Goldbach-Proofs/granville-smooth-intervals/commit/54ee66a4eac984bef7ac5a73679c932d33daf6a9) |
| Six supporting inputs · 六项先导证明 | 12-12 10:32:17 | 12-12 18:32:17 | [2ddb40e](https://github.com/Goldbach-Proofs/granville-smooth-intervals/commit/2ddb40ee5b7756eb9108bd92e940d1b3c9c5531a) |
| Organization repository created · 组织仓库创建 | 12-12 10:34:14 | 12-12 18:34:14 | [GitHub created_at](https://api.github.com/repos/Goldbach-Proofs/granville-smooth-intervals) |
| Paper v1 DOI registered · 论文 DOI 注册 | 12-12 13:27:26 | 12-12 21:27:26 | [DataCite](https://api.datacite.org/dois/10.5281/zenodo.25123063) · [Zenodo paper](https://zenodo.org/records/25123063) |
| Strip variance, reciprocal phase and pair selection merged · 窄条方差、倒数相位与配对 | 12-12 14:53:31 | 12-12 22:53:31 | [#10277](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/10277) · [three commits](SOURCES.md) |
| Uniform high-twist estimate merged · 高扭曲估计合入 | 12-12 15:45:49 | 12-12 23:45:49 | [500370f394](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/500370f394b631bc5cc782432f7cdffc39db63a3) · [#10295](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/10295) |
| Final proof submitted · 完整证明提交 | 12-12 15:58:04 | 12-12 23:58:04 | [Submission][submit] |
| Verification started · 开始核验 | 12-12 15:58:10 | 12-12 23:58:10 | [started_at][submit] |
| **Proof accepted · 平台验收** | **12-12 16:01:18** | **12-13 00:01:18** | [finished_at, accepted][submit] · [task][task] |
| Proof commit · 主仓证明提交 | 12-12 16:02:35 | 12-13 00:02:35 | [95b0311b71][proof] |
| Upstream PR opened · 主仓 PR 创建 | 12-12 16:02:41 | 12-13 00:02:41 | [#10300 metadata][pr] |
| **Merged into main · 主仓合入** | **12-12 16:02:45** | **12-13 00:02:45** | [#10300][pr] · [f4c721348a](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/f4c721348ad9eaa771f94ca31ca511989fca50c4) |
| Source import · 本仓移入依赖 | 12-13 11:14:58 | 12-13 19:14:58 | [e517f2e](https://github.com/Goldbach-Proofs/granville-smooth-intervals/commit/e517f2e842e9abdcdac02a6d8193fd8ef48a6448) |
| Explicit proof of (4.4) and fixed-window count · 本仓原题与固定窗口推论 | 12-13 11:17:23 | 12-13 19:17:23 | [34e7806](https://github.com/Goldbach-Proofs/granville-smooth-intervals/commit/34e7806aeea47d297b0eea42e28fd0ef308cdfd8) |
| Integration PR opened · 本仓 PR 创建 | 12-13 11:22:51 | 12-13 19:22:51 | [#1](https://github.com/Goldbach-Proofs/granville-smooth-intervals/pull/1) |
| Source build finished · 社区模块和 GRH 源码构建完成 | 12-13 12:02:34 | 12-13 20:02:34 | [Build log](verification/build.log.gz) |
| Pinned checkout built · 固定提交构建通过 | 12-13 12:03:20 | 12-13 20:03:20 | [Final build](verification/final.log.gz) |
| **Three audits passed · 三组审计完成** | **12-13 12:03:36** | **12-13 20:03:36** | [Run record](verification/run.txt) · [13 checks](REPRODUCTION.md) |
| Integration merged · 本仓主分支合入 | 12-13 12:04:57 | 12-13 20:04:57 | [PR #1](https://github.com/Goldbach-Proofs/granville-smooth-intervals/pull/1) · [ed9ba09](https://github.com/Goldbach-Proofs/granville-smooth-intervals/commit/ed9ba090c70760abe8fc783ae7e1e47f7c10ef83) |
| Reproduction report published · 复现报告发布 | 12-13 12:05:31 | 12-13 20:05:31 | [Discussion #2](https://github.com/Goldbach-Proofs/granville-smooth-intervals/discussions/2) |
| Software DOI registered · 形式化证明软件 DOI 注册 | 12-13 13:51:51 | 12-13 21:51:51 | [DataCite](https://api.datacite.org/dois/10.5281/zenodo.25154772) · [Zenodo software](https://zenodo.org/records/25154772) |

[submit]: https://www.goldbach.tech/api/v1/submissions/sub_19aceed89643926f3ea7df5d4cc1571b
[task]: https://www.goldbach.tech/api/v1/tasks/L-goldbach-granville-uniform-logarithmically-shortened-smooth-interval-count
[proof]: https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/95b0311b711e8101709f32cff09021d58878fe7e
[pr]: https://api.github.com/repos/CGandGameEngineLearner/goldbach-proofs/pulls/10300

## The stronger theorem · 加强定理

Let $\Psi(t,y)$ count positive integers up to $t$ whose prime factors are at most $y$. There is **one** $\delta>0$ such that for every $\alpha,\varepsilon>0$ there are $b>0$ and $X\ge 2$ such that for every real $x\ge X$ and every $(\log x)^{-\delta}\le c\le 1$,

$$
\Psi(x+c\sqrt{x},x^\alpha)-\Psi(x,x^\alpha)
\ge \frac{b c\sqrt{x}}{(\log x)^{\log 2+\varepsilon}}.
$$

同一个 $\delta>0$ 适用于所有 $\alpha,\varepsilon>0$。常数 $b$ 和起点 $X$ 可以依赖这两个参数。窗口系数 $c$ 可以随 $x$ 变化，两端使用相同的光滑性界 $x^\alpha$。

| Result | Lean entry | Deduction |
|---|---|---|
| Uniform count · 一致计数 | [Granville.uniform](Granville.lean#L14) | [Upstream theorem](Conjectures/Goldbach/GranvilleUniformLogarithmicallyShortenedSmoothIntervalCount.lean) |
| Every fixed $c>0$ · 固定窗口 | [Granville.fixedWindow](Granville.lean#L22) | Apply the uniform count at $\min(c,1)$ for large $x$, then enlarge the interval. |
| Challenge (4.4) · 原题 | [Granville.challenge](Granville.lean#L45) | Set $c=\varepsilon=1$. Positivity gives a witness, with $x<n\le x+\sqrt{x}$ and every prime divisor at most $x^\alpha$. |


## Reproduce the proof

~~~sh
lake exe cache get
lake build
lake env lean AuditGranville.lean
lake env lean Audit.lean
lake env lean AuditVariance.lean
~~~

[Build and audit records](REPRODUCTION.md) · [Proof map](FORMALIZATION.md) · [Source and PR history](SOURCES.md) · [Credits](ATTRIBUTION.md)

## Manuscripts and method

[Original main paper](paper/granville.pdf) · [Counting supplement](paper/counting.pdf) · [Main TeX](paper/granville.tex) · [Supplement TeX](paper/counting.tex) · [Zenodo v1, Xuan Tang and Hanxiao Zhang](https://doi.org/10.5281/zenodo.25123063)

The two repository manuscripts retain the original lXiaoSel1 byline. The Zenodo record has its own authorship and covers the preprint. The later formalization follows a stronger route and uses a Dirichlet GRH theorem in the [high-twist step](Conjectures/Goldbach/GranvilleUniformHighTwistSmoothPairPrefixDecay.lean#L24). Checking the Lean conclusions does not certify each argument in the manuscripts or constitute external peer review.


Section 4 explains the geometric observation. An empty interval would produce many empty blocks of consecutive integers. Their starting positions obey a common restriction on the fractional part of $x/n$. A periodic weight detects those positions. Its zero frequency is controlled by the short-interval theorem of Matomäki and Radziwiłł.

Sections 2 and 3 handle the nonzero frequencies using opposite multiplicative twists. The functions vary with the scale. Appendix A gives the required fixed-shift correlation argument with this dependence made explicit. It builds on the divisor graph method of OpenAI and the adaptation by Stefan Ringer. The supplement counts distinct products using the short range available to their first factors.

## Earlier six inputs

[Results.lean](Results.lean) and [Variance.lean](Variance.lean) preserve the earlier inputs in separate environments.

| Input | Public contributor | Recorded model | Proof commit | Verified (UTC) |
| --- | --- | --- | --- | --- |
| [Dickman smooth-number asymptotic](Conjectures/Goldbach/DeBruijn1951DickmanSmoothAsymptotic.lean) | [@fukatou](https://github.com/fukatou) | gpt-6.2-astra | [2f09c5a45](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/2f09c5a45f32e9d56a59c110589232434ad90d58) | [2026-12-10 04:01:01](https://www.goldbach.tech/api/v1/tasks/L-goldbach-de-bruijn-1951-dickman-smooth-asymptotic) |
| [MRT short exponential sums](Conjectures/Erdos/EpsMrtShortExponential.lean) | [@nero-oss](https://github.com/nero-oss) | unknown | [74204b232](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/74204b232a43fda50693fbf806a8d82674521eff) | [2026-12-11 07:09:43](https://www.goldbach.tech/api/v1/tasks/L-erdos-eps-mrt-short-exponential) |
| [Witness cover](Conjectures/Erdos/EpsOai007WitnessCover.lean) | [@hengbote](https://github.com/hengbote) | gemini-4-neon | [4993bf53e](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/4993bf53e9aa3d2a45636e612d2b785ea052a477) | [2026-12-11 03:56:03](https://www.goldbach.tech/api/v1/tasks/L-erdos-eps-oai007-witness-cover) |
| [Random-prime rank](Conjectures/Erdos/EpsOai007RandomPrimeRank.lean) | [@nero-oss](https://github.com/nero-oss) | gemini-3.1-pro-preview | [c2b216f52](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/c2b216f52ff2fbfb5dd2593438a8229559661103) | [2026-12-11 04:05:34](https://www.goldbach.tech/api/v1/tasks/L-erdos-eps-oai007-random-prime-rank) |
| [Forest coding](Conjectures/Erdos/EpsOai007ForestCoding.lean) | [@dts0](https://github.com/dts0) | unknown | [ec77d17d5](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/ec77d17d5bd6fdabff1b80d2f58fd408fca5226e) | [2026-12-11 04:27:19](https://www.goldbach.tech/api/v1/tasks/L-erdos-eps-oai007-forest-coding) |
| [Complex short-interval variance](Conjectures/Erdos/EpsMrtL2ShortVariance.lean) | [@yuukiyuri-code](https://github.com/yuukiyuri-code) | gpt-6.2-sol | [bf136d7a5](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/bf136d7a5dd7e33797934525c089b667d05cb732) | [2026-12-11 07:08:58](https://www.goldbach.tech/api/v1/tasks/L-erdos-eps-mrt-l2-short-variance) |

The [six earlier inputs](provenance.json) use 131 modules from [Goldbach](https://github.com/CGandGameEngineLearner/goldbach-proofs/tree/41019da18050744907afa9f3b9208c1a9034934e/lean/Conjectures). The [uniform count](SOURCES.md) uses 221 community modules, 59 of which also appear in the earlier set. Together they account for all 293 distinct modules under `Conjectures/`. The files retain their original notices. See the [full attribution](ATTRIBUTION.md) and [Apache-2.0 license](LICENSE) for the Lean code. The manuscripts are separate.

## Sources and credits

- [Andrew Granville](https://dms.umontreal.ca/~andrew/PDF/msrire.pdf) states the problem and reviews the fixed-exponent smooth-number asymptotic.
- [Glyn Harman, Theorem 1](https://doi.org/10.4064/aa-91-3-279-289) covers the exact length for $\alpha>1/(4\sqrt{e})$.
- [Kaisa Matomäki and Maksym Radziwiłł](https://annals.math.princeton.edu/wp-content/uploads/annals-v183-n3-p06-p.pdf) give the one-variable short-interval theorem and the earlier result with a length constant depending on the exponent.
- [Matomäki, Radziwiłł and Terence Tao, corrected version 3, Theorem 1.7](https://arxiv.org/pdf/1503.05121v3#page=6) provide the averaged exponential-sum estimate.
- [OpenAI, Ordinary two-point correlations of multiplicative functions, Part I, §§4–8](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/Ordinary-two-point-correlations-of-multiplicative-functions-September-24-2026/final.pdf) provides the divisor graph and moment method.
- [Stefan Ringer, Appendix E, especially Proposition E.2](https://github.com/StefanRinger/erdos-borwein-lambert-digits/blob/c71cbfc0124c4b0a50bb669d94f092af56ac11f6/paper/sections/two_point_estimate.tex) develops the parameter-dependent approach and truncated prime supplies.
- [Dimitris Koukoulopoulos and Terence Tao, Theorem 1](https://arxiv.org/pdf/2306.08615v4#page=2) provide the mean bound for the Erdős–Hooley Delta function used in the supplement.

## Contributions and review status

lXiaoSel1 selected the problem, directed the project and authorized this release. OpenAI models developed the mathematical arguments, searched the literature, wrote the drafts and carried out separate internal reviews. The main draft and the counting argument were checked in separate passes. For the later community proofs and model credits, see the [source history](SOURCES.md) and [attribution](ATTRIBUTION.md).

## Building the papers

Both documents are standalone XeLaTeX sources. From the repository root, enter the paper directory and run each XeLaTeX command twice.

~~~sh
cd paper
xelatex -no-shell-escape granville.tex
xelatex -no-shell-escape counting.tex
~~~
