# Exponential LPP and exponential FPP against Tracy–Widom GUE

Every statement in this folder is numerical: a sanity check, not a proof. One run, 2026-12-04; all samples are saved in `data/`.

## The objects

Let $\omega_v$, $v \in \{1,\dots,n\}^2$, be i.i.d. $\mathrm{Exp}(1)$ vertex weights, and let $L(n,n)$ be the maximum of $\sum_{v \in \pi} \omega_v$ over up-right paths $\pi$ from $(1,1)$ to $(n,n)$, both endpoint weights included. We study
$$\chi_n := \frac{L(n,n) - 4n}{2^{4/3} n^{1/3}}.$$

Let $\tau_e$, for $e$ a nearest-neighbour edge of $\mathbb Z^2$, be i.i.d. $\mathrm{Exp}(1)$ edge weights, and let $T(0, ne_1)$ be the first-passage time from $0$ to $(n,0)$. The simulation computes $T_h(0,ne_1)$, the minimum over paths that stay in the box $[-h, n+h] \times [-h, h]$ with $h = \lceil 3 n^{2/3} \rceil$. Restricting the paths can only increase the minimum, so $T_h \geq T$.

Let $F_2(s) := \det(I - K_{\mathrm{Ai}})_{L^2(s,\infty)}$ be the Tracy–Widom GUE distribution function, with mean $-1.7711$, variance $0.8132$, skewness $0.2241$ and excess kurtosis $0.0934$.

## Results

The following is observed numerically.

1. Exponential LPP. The law of $\chi_n$ approaches $F_2$. The Kolmogorov–Smirnov distance $\sup_s |\mathbb P(\chi_n \leq s) - F_2(s)|$ falls from $0.041$ at $n = 25$ to $0.0035$ at $n = 800$, with log-log slope $-0.663$ over $25 \leq n \leq 400$. For $n \in \{800, 1600, 3200\}$ the KS test against $F_2$ does not reject, with $p = 0.18$, $0.80$ and $0.43$. For $n \in \{1600, 3200\}$ the mean, variance, skewness and excess kurtosis of $\chi_n$ agree with those of $F_2$ to within two bootstrap standard errors. At $n = 800$ the variance is still $3.6$ standard errors below $0.8132$, and the variance approaches its limit from below throughout.
2. The observed rate matches the proved one. Over $25 \leq n \leq 400$, the log-log slopes of the KS distance, of $|\mathbb E\chi_n + 1.7711|$ and of $|\operatorname{Var}\chi_n - 0.8132|$ are $-0.663$, $-0.736$ and $-0.645$, against the proved rate $n^{-2/3}$ described below.
3. Exponential FPP. The centering and scaling constants are unknown, so only the shape of the standardized law $(T - \mathbb E T)/\sqrt{\operatorname{Var} T}$ is tested, against the standardized law of $-\mathrm{TW}_{\mathrm{GUE}}$, which has skewness $-0.2241$ and excess kurtosis $0.0934$. As $n$ goes from $32$ to $1024$, the skewness moves monotonically from $+0.011$ to $-0.204 \pm 0.018$ and the excess kurtosis rises from $0.006$ to $0.105 \pm 0.042$. At $n = 1024$ the KS distance of the standardized law to standardized $-\mathrm{TW}_{\mathrm{GUE}}$ is $0.0039$, against $0.0169$ to the standard Gaussian; the two distances cross near $n = 128$. The local variance exponents $\log_2(\operatorname{Var} T_{2n} / \operatorname{Var} T_n)$ rise from $0.573$ to $0.655$, toward $2/3$.
4. Convergence is visibly slower in FPP than in LPP. Whether the FPP skewness converges to $-0.2241$ is not settled by these data: the weighted fit $\mathrm{skew}(n) = s_\infty + a n^{-\beta}$ on $n \geq 64$ gives $s_\infty = -0.222 \pm 0.009$ if $\beta = 2/3$ and $s_\infty = -0.300 \pm 0.016$ if $\beta = 1/3$. This extrapolation is heuristic.

## Where each part comes from

Johansson proved that $\chi_n \to F_2$ in distribution [J, Theorem 1.6, eq. (1.22), with $\gamma = 1$ and $a_N = d_N = 0$]. His paths run from $(1,1)$ to $(M,N)$ and include both endpoint weights [J, eq. (1.1) and (1.17)], as in our simulation. He also showed that $L(n,n)$ has the law of the largest eigenvalue of $X^*X$ for an $n \times n$ matrix $X$ of i.i.d. complex Gaussian entries with $\mathbb E|X_{ij}|^2 = 1$ [J, Proposition 1.4 and Remark 1.5].

El Karoui proved a rate for exactly this eigenvalue [EK, Theorem 2]: there are explicit sequences $\tilde\mu_{n,N}$, $\tilde\sigma_{n,N}$ such that, for every $s_0$, the bound $N^{2/3} |\mathbb P((l_1 - \tilde\mu_{n,N})/\tilde\sigma_{n,N} \leq s) - F_2(s)| \leq M(s_0) e^{-s}$ holds for all $s \geq s_0$ once $N \geq N(s_0, \gamma)$. His entries are $\mathcal N_{\mathbb C}(0,1)$, that is $(Z_1 + iZ_2)/\sqrt 2$ with $Z_1, Z_2$ i.i.d. $\mathcal N(0,1)$, which is the normalization above. In the square case $n = N$ his sequences reduce to $\tilde\mu_{n,n} = (\sqrt{n - 1/2} + \sqrt{n + 1/2})^2 = 4n + O(1/n)$ and $\tilde\sigma_{n,n} = 2^{4/3} n^{1/3}(1 + O(n^{-2}))$. Changing to Johansson's $4n$ and $2^{4/3} n^{1/3}$ moves the distribution function by $O(n^{-4/3})$, so $|\mathbb P(\chi_n \leq s) - F_2(s)| = O(n^{-2/3})$ uniformly on every half-line $[s_0, \infty)$. This is the rate in item 2.

We compute $F_2$ by Bornemann's Nyström method with Gauss–Legendre quadrature [B]. `python3 tw.py` recomputes the four moments of $F_2$ from the quadrature; they agree with the standard values to $10^{-10}$.

For FPP with i.i.d. edge weights, convergence of $(T(0,ne_1) - \mathbb E T)/\sqrt{\operatorname{Var} T}$ to standardized $-\mathrm{TW}_{\mathrm{GUE}}$ is a conjecture from KPZ universality and is not proved. The minus sign comes from the minimum in $T$, whereas $L$ is a maximum.

## Tables

$\chi_n$ for exponential LPP. The standard errors are bootstrap standard errors from 200 resamples. The KS p-values are valid because $F_2$ is fully specified. For reference, the expected KS distance from sampling noise alone is about $0.87/\sqrt N$, which is $0.0027$ for $N = 99{,}984$ and $0.0043$ for $N = 39{,}984$.

| $n$ | samples | mean | variance | skewness | excess kurtosis | KS distance to $F_2$ | KS p-value |
|---|---|---|---|---|---|---|---|
| 25 | 99,984 | −1.7095 ± 0.0028 | 0.7089 ± 0.0032 | 0.3331 ± 0.0087 | 0.2120 ± 0.0268 | 0.0408 | 4 × 10⁻¹⁴⁵ |
| 50 | 99,984 | −1.7347 ± 0.0026 | 0.7469 ± 0.0037 | 0.2842 ± 0.0077 | 0.1577 ± 0.0230 | 0.0230 | 3 × 10⁻⁴⁶ |
| 100 | 99,984 | −1.7472 ± 0.0027 | 0.7694 ± 0.0036 | 0.2655 ± 0.0077 | 0.1308 ± 0.0223 | 0.0160 | 1 × 10⁻²² |
| 200 | 99,984 | −1.7570 ± 0.0030 | 0.7841 ± 0.0033 | 0.2411 ± 0.0086 | 0.0965 ± 0.0187 | 0.0095 | 3 × 10⁻⁸ |
| 400 | 99,984 | −1.7634 ± 0.0030 | 0.7964 ± 0.0033 | 0.2473 ± 0.0089 | 0.1354 ± 0.0203 | 0.0064 | 6 × 10⁻⁴ |
| 800 | 99,984 | −1.7699 ± 0.0030 | 0.8011 ± 0.0034 | 0.2367 ± 0.0080 | 0.1226 ± 0.0223 | 0.0035 | 0.18 |
| 1600 | 99,984 | −1.7707 ± 0.0028 | 0.8086 ± 0.0035 | 0.2371 ± 0.0079 | 0.0951 ± 0.0195 | 0.0020 | 0.80 |
| 3200 | 39,984 | −1.7646 ± 0.0044 | 0.8119 ± 0.0057 | 0.2248 ± 0.0127 | 0.0980 ± 0.0293 | 0.0044 | 0.43 |
| $F_2$ | | −1.7711 | 0.8132 | 0.2241 | 0.0934 | | |

$T_h(0, ne_1)$ for exponential FPP, $h = \lceil 3n^{2/3} \rceil$. The standardization uses the sample mean and variance, so standard KS p-values would be invalid and only distances are reported.

| $n$ | $h$ | samples | $\mathbb E T / n$ | $\operatorname{Var} T$ | skewness | excess kurtosis | KS to std. $-\mathrm{TW}$ | KS to Gaussian |
|---|---|---|---|---|---|---|---|---|
| 32 | 31 | 99,984 | 0.47474 | 2.266 | 0.0112 ± 0.0085 | 0.0059 ± 0.0155 | 0.0163 | 0.0021 |
| 64 | 48 | 99,984 | 0.45013 | 3.370 | −0.0731 ± 0.0080 | 0.0237 ± 0.0171 | 0.0102 | 0.0063 |
| 128 | 77 | 99,984 | 0.43373 | 5.025 | −0.1273 ± 0.0079 | 0.0476 ± 0.0172 | 0.0081 | 0.0089 |
| 256 | 121 | 99,984 | 0.42322 | 7.678 | −0.1600 ± 0.0076 | 0.0824 ± 0.0203 | 0.0043 | 0.0118 |
| 512 | 192 | 49,992 | 0.41632 | 11.761 | −0.1865 ± 0.0110 | 0.0573 ± 0.0238 | 0.0039 | 0.0130 |
| 1024 | 305 | 19,992 | 0.41195 | 18.516 | −0.2035 ± 0.0181 | 0.1049 ± 0.0422 | 0.0039 | 0.0169 |
| $-\mathrm{TW}_{\mathrm{GUE}}$ | | | | | −0.2241 | 0.0934 | | |

Box check at $n = 128$. Doubling the box half-width leaves every moment unchanged within $1.3$ combined standard errors.

| $h$ | mean | variance | skewness | excess kurtosis |
|---|---|---|---|---|
| 77 ($c = 3$) | 55.5170 ± 0.0075 | 5.0247 ± 0.0223 | −0.1273 ± 0.0079 | 0.0476 ± 0.0172 |
| 153 ($c = 6$) | 55.5221 ± 0.0070 | 5.0362 ± 0.0232 | −0.1298 ± 0.0082 | 0.0183 ± 0.0156 |

`output/results.md` and `output/results.json` hold these tables to full precision, together with the KS distances of the standardized LPP law to standardized TW-GUE and to the Gaussian, which put LPP on the same footing as the FPP test.

## Figures

![Histogram of chi_n at n = 3200 against the TW-GUE density and a Gaussian with the same mean and variance](output/fig1_lpp_histogram.png)

Figure 1. The histogram of $\chi_{3200}$ with the TW-GUE density and the Gaussian density of the same mean and variance, on linear and logarithmic scales. The logarithmic panel shows the asymmetric tails of $F_2$, which the Gaussian misses.

![Convergence of LPP statistics to TW-GUE as n grows](output/fig2_lpp_convergence.png)

Figure 2. Left: the KS distance to $F_2$ and the mean error against $n$ on log-log axes, with a reference slope $n^{-2/3}$ and the sampling-noise level. Middle and right: skewness and excess kurtosis of $\chi_n$ against the TW-GUE values.

![FPP standardized skewness, kurtosis and density against -TW-GUE](output/fig3_fpp_shape.png)

Figure 3. Skewness and excess kurtosis of the FPP passage time against $n$, with the sign-flipped LPP values for comparison, and the standardized FPP density at $n = 1024$ against standardized $-\mathrm{TW}_{\mathrm{GUE}}$ and the standard Gaussian.

## Method

The random numbers come from xoshiro256\*\* seeded by splitmix64, with $\mathrm{Exp}(1)$ variables $-\log(1 - U)$. `lpp_exp.c` computes $L(n,n)$ by the recursion $L(i,j) = \omega_{(i,j)} + \max\{L(i-1,j), L(i,j-1)\}$, one row at a time. `fpp_exp.c` runs Dijkstra's algorithm with a binary heap in the box and stops when $(n,0)$ is settled. Each $(n, h)$ job is split into $24$ chunks of $\lfloor N/24 \rfloor$ samples, so a requested $N = 10^5$ gives $99{,}984$ samples. Chunk $k$ is seeded with $10^6 n + k$ for LPP and with $10^7 c + 10^6 n + k$ for FPP with $h = \lceil c\, n^{2/3} \rceil$, so a rerun on the same platform reproduces the samples.

## Open points

- Settling the FPP skewness limit needs larger $n$, or an independent estimate of the correction exponent $\beta$.
- A direct check of the $n^{1/3}$ scaling in FPP, rather than of the shape only, needs an accurate value of the time constant in direction $e_1$.
- The same code can test the testbeds of this repository, perturbed exponential LPP $\mathrm{Exp}(1) + \varepsilon V$ and Gaussian LPP, where Tracy–Widom fluctuations are expected but not proved; in particular it can test `R6(ii)` in [RESULTS.md](../../RESULTS.md) numerically.

## Reproducing

- Only the analysis, from the saved samples, takes about two minutes: `python3 analyze.py data output`.
- Everything, rebuilding the simulators and regenerating every sample, takes about 45 minutes on 12 cores: `./reproduce.sh`.
- The analysis was run with Python 3.7, NumPy 1.18, SciPy 1.4 and Matplotlib 3.1.

## Files

| File | Contents |
|---|---|
| `lpp_exp.c` | Exponential LPP simulator. Usage: `lpp_exp n nsamples seed outfile`. |
| `fpp_exp.c` | Exponential FPP simulator in a box. Usage: `fpp_exp n h nsamples seed outfile`. |
| `rng.h` | Random number generator shared by the two simulators. |
| `tw.py` | $F_2$ by Bornemann's method; `python3 tw.py` checks its moments. |
| `run_sims.py` | Runs every simulation job in parallel chunks and writes `data/*.npy`. |
| `analyze.py` | Computes the statistics, fits, tables and figures from `data/` into `output/`. |
| `reproduce.sh` | Rebuilds, reruns and reanalyzes everything. |
| `data/` | Raw samples as float64 `.npy`: `lpp_n{n}.npy` holds $L(n,n)$, and `fpp_n{n}_c{c}.npy` holds $T_h(0, ne_1)$ with $h = \lceil c\, n^{2/3} \rceil$. |
| `output/` | `results.md`, `results.json` and the three figures. |

## References

- [J] K. Johansson, Shape fluctuations and random matrices, Comm. Math. Phys. 209 (2000), 437–476, arXiv:math/9903134. The locators above were checked against arXiv v2.
- [EK] N. El Karoui, A rate of convergence result for the largest eigenvalue of complex white Wishart matrices, Ann. Probab. 34 (2006), no. 6, 2077–2117, arXiv:math/0409610. Theorem 2 was checked against arXiv v2.
- [B] F. Bornemann, On the numerical evaluation of Fredholm determinants, Math. Comp. 79 (2010), 871–915.
