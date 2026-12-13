# Attribution and source history

## Paper and local assembly

[lXiaoSel1](https://github.com/lXiaoSel1) selected the problem, directed the project and authorized publication. OpenAI models performed the literature searches, developed the arguments in the two manuscripts, drafted the text, conducted separate internal reviews and assembled this package. The manuscripts cite the mathematical sources, including OpenAI's divisor graph method, Stefan Ringer's adaptation and the Koukoulopoulos–Tao estimate used only for the counting supplement. These internal checks do not constitute external review.

The first edition supplied the goal definition and two import targets with audit files. The complete edition adds the [uniform theorem and its dependencies](SOURCES.md). Codex integrated the upstream sources and wrote the fixed-window and existence deductions in [Granville.lean](Granville.lean). The tables below document the original six-input edition. The original Goldbach contributors retain credit for the imported proofs. Inclusion does not imply endorsement of the preprint.

## Public proof entries

| Input | Public contributor | Recorded model | Proof commit | Verified (UTC) |
| --- | --- | --- | --- | --- |
| [Dickman smooth-number asymptotic](Conjectures/Goldbach/DeBruijn1951DickmanSmoothAsymptotic.lean) | [@fukatou](https://github.com/fukatou) | gpt-6.2-astra | [2f09c5a45](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/2f09c5a45f32e9d56a59c110589232434ad90d58) | [2026-12-10 04:01:01](https://www.goldbach.tech/api/v1/tasks/L-goldbach-de-bruijn-1951-dickman-smooth-asymptotic) |
| [MRT short exponential sums](Conjectures/Erdos/EpsMrtShortExponential.lean) | [@nero-oss](https://github.com/nero-oss) | unknown | [74204b232](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/74204b232a43fda50693fbf806a8d82674521eff) | [2026-12-11 07:09:43](https://www.goldbach.tech/api/v1/tasks/L-erdos-eps-mrt-short-exponential) |
| [Witness cover](Conjectures/Erdos/EpsOai007WitnessCover.lean) | [@hengbote](https://github.com/hengbote) | gemini-4-neon | [4993bf53e](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/4993bf53e9aa3d2a45636e612d2b785ea052a477) | [2026-12-11 03:56:03](https://www.goldbach.tech/api/v1/tasks/L-erdos-eps-oai007-witness-cover) |
| [Random-prime rank](Conjectures/Erdos/EpsOai007RandomPrimeRank.lean) | [@nero-oss](https://github.com/nero-oss) | gemini-3.1-pro-preview | [c2b216f52](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/c2b216f52ff2fbfb5dd2593438a8229559661103) | [2026-12-11 04:05:34](https://www.goldbach.tech/api/v1/tasks/L-erdos-eps-oai007-random-prime-rank) |
| [Forest coding](Conjectures/Erdos/EpsOai007ForestCoding.lean) | [@dts0](https://github.com/dts0) | unknown | [ec77d17d5](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/ec77d17d5bd6fdabff1b80d2f58fd408fca5226e) | [2026-12-11 04:27:19](https://www.goldbach.tech/api/v1/tasks/L-erdos-eps-oai007-forest-coding) |
| [Complex short-interval variance](Conjectures/Erdos/EpsMrtL2ShortVariance.lean) | [@yuukiyuri-code](https://github.com/yuukiyuri-code) | gpt-6.2-sol | [bf136d7a5](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/bf136d7a5dd7e33797934525c089b667d05cb732) | [2026-12-11 07:08:58](https://www.goldbach.tech/api/v1/tasks/L-erdos-eps-mrt-l2-short-variance) |

Times come from the platform's verification field for each input. They do not date the preprint. The model column transcribes Goldbach's verification commits. [provenance.json](provenance.json) specifies task identifiers, submission IDs, statement and entry hashes and an individual source commit for every Lean file in the import closure.

## All imported files

The files under [Conjectures](Conjectures) are byte-for-byte copies from [the public Goldbach repository, revision 41019da18050](https://github.com/CGandGameEngineLearner/goldbach-proofs/tree/41019da18050744907afa9f3b9208c1a9034934e/lean/Conjectures). Each relative path below has the prefix `lean/Conjectures/` upstream. Goldbach's verification contributors are listed at the point of integration. Some files incorporate work by earlier authors.

| Source path under Conjectures | Files | Goldbach credit | Commit |
| --- | ---: | --- | --- |
| `Erdos/EpsMrtL2ShortVariance/ and its entry file` | 41 | @yuukiyuri-code | [bf136d7a5](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/bf136d7a5dd7e33797934525c089b667d05cb732) |
| `Erdos/EpsMrtShortExponential/ and its entry file` | 57 | @nero-oss | [74204b232](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/74204b232a43fda50693fbf806a8d82674521eff) |
| `Erdos/EpsOai007ForestCoding.lean` | 1 | @dts0 | [ec77d17d5](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/ec77d17d5bd6fdabff1b80d2f58fd408fca5226e) |
| `Erdos/EpsOai007RandomPrimeRank.lean` | 1 | @nero-oss | [c2b216f52](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/c2b216f52ff2fbfb5dd2593438a8229559661103) |
| `Erdos/EpsOai007TruncatedSiteWeight.lean` | 1 | @mathjiajia | [8c9158dad](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/8c9158dadf5a7886e8ce84c69b4f3a9e5815cfbd) |
| `Erdos/EpsOai007WitnessCover.lean` | 1 | @hengbote | [4993bf53e](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/4993bf53e9aa3d2a45636e612d2b785ea052a477) |
| `Erdos/EpsOai007WordwiseTrace/` | 3 | @yuukiyuri-code | [dbc2eccfd](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/dbc2eccfd57255ac39f83fb6640ed2e470731d41) |
| `Erdos/P1201.lean` | 1 | @kingsznhone | [0120cd5b1](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/0120cd5b1a0a834c07588b2629ce4229cf4ac772) |
| `Goldbach/DeBruijn1951DickmanSmoothAsymptotic/ and its entry file` | 8 | @fukatou | [2f09c5a45](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/2f09c5a45f32e9d56a59c110589232434ad90d58) |
| `Goldbach/DyadicCellShortPrimeFloor.lean` | 1 | @LogTruSoul | [58074f8dc](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/58074f8dcc8f681c066f31da555185ed0f33cd5d) |
| `Goldbach/DyadicChowlaOai007H1BaseBridge/` | 15 | @whymustihaveaname | [cfb771662](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/cfb771662aad417942aada8c6fad69693d9c7d1b) |
| `Goldbach/FareyCubeSqrtDensityRatio.lean` | 1 | @WeiKun | [b1f578d0c](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/b1f578d0c524b69ed557d2350e601fea4f2b68e8) |

## Source notices

- [Dickman helpers](Conjectures/Goldbach/DeBruijn1951DickmanSmoothAsymptotic) credit [OpenAI math](https://github.com/openai/math/tree/231fff3d84657fd4e36282e32c099d048bbe6b68). [P1201](Conjectures/Erdos/P1201.lean) credits [another OpenAI revision](https://github.com/openai/math/tree/3344da59991ed94f9ba711217b29c1d760badfa6), PrimeNumberTheoremAnd and Chojecki (2026).
- [The MRT entry](Conjectures/Erdos/EpsMrtShortExponential.lean) credits OpenAI's MRT inputs, [StrongPNT](https://github.com/math-inc/strongpnt) and [PrimeNumberTheoremAnd](https://github.com/AlexKontorovich/PrimeNumberTheoremAnd).
  The Goldbach port identifies these dependencies as Apache-2.0. The [OpenAI dependency manifest](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/lean/lake-manifest.json) pins [StrongPNT at 2f5835c](https://github.com/math-inc/strongpnt/tree/2f5835c322314f55f1026ec2f139d704b7c45c69). We did not find a separate root license file there. The license attribution for those excerpts comes from the public port's header.
- [FareyCubeSqrtDensityRatio](Conjectures/Goldbach/FareyCubeSqrtDensityRatio.lean) credits [PrimeNumberTheoremAnd](https://github.com/AlexKontorovich/PrimeNumberTheoremAnd/tree/c39a751132c88b6e8080b74c74023fd95b3d8be0) and Sushaan Kandukoori's [erdos-straus-lean](https://github.com/sushaan-k/erdos-straus-lean/tree/f6c99eaaca6ec7a7226a7a16bef1cd2b09e36660) at `f6c99eaaca6ec7a7226a7a16bef1cd2b09e36660`.
- [DyadicCellShortPrimeFloor](Conjectures/Goldbach/DyadicCellShortPrimeFloor.lean#L188-L211) retains the copyright and modification notices of the upstream file, including Robby Sneiderman, Matteo Cipollina, OpenAI math, PrimeNumberTheoremAnd, DNZJSJ, muxkin, DFQDZZ, XianWu18 and wzhxzkk. The archive and identifier map mentioned by its header were not in the [public change](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/3746/files). This package includes the published Lean file with all embedded notices and the full license. It does not include that separate archive.

The [Apache License 2.0](LICENSE) applies to the Lean code. Original headers, source references and modification notices remain in place. The proof manuscripts in [paper](paper) have their own attribution and are outside the software license. This package does not redistribute Mathlib or the Lean toolchain.
