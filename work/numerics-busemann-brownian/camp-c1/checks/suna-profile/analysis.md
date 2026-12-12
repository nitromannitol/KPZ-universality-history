# Adjacent increments in the Suna endpoint profiles

**Numerical only, 2026-12-12.** I read the saved [analysis](../../inputs/suna-data/lpp-planar/analysis.txt), [expanded analysis](../../inputs/suna-data/lpp-planar/analysis_r2.txt), [C simulation](../../inputs/suna-data/lpp-planar/src/planar_p2p.c), [profile analyzer](../../inputs/suna-data/lpp-planar/numerics-busemann-brownian/p2p_analyze.py) and its [Tracy–Widom reference code](../../inputs/suna-data/lpp-planar/numerics-tracy-widom/tw.py). The [prediction](../../log.md) at 14:12 UTC precedes the computation of the adjacent statistic. The printed profile variance at separation near $n^{2/3}$ was already known.

## What is recorded

The supplied simulation fixes the start at the origin and includes both endpoint weights. For each independent simulation sample write $G_j$ for the value to $(n-1+j,n-1-j)$ minus the value at $j=0$. The first weight is common and cancels. The saved profile uses single precision for these differences and the symmetric grid $j\in s\mathbb Z$ with $|j|\le J$, where $s$ is the recorded stride. The loop in the C file starts at $-\lfloor J/s\rfloor s$, which can differ from $-J$.

In each record I use all centers $a$ on this grid with $|a|\le n^{2/3}/4$. For $k=s,2s,4s,8s,16s$ compute
$$
 X_{a,k}=G_a-G_{a-k},\qquad Y_{a,k}=G_{a+k}-G_a .
$$
I center the two variables separately by their sample means at each $a$. Let $V$ be the average of the two sample variances, averaged also over centers. Let $C$ be the similarly averaged sample covariance, using divisor $N-1$ across samples. The statistic $C/V$ uses a mean of the two variances in the denominator. It need not equal a Pearson correlation. Approximate standard errors treat each full profile as one independent unit. For the ratio I use the centered per-profile contribution of $C-(C/V)V$ divided by the mean variance. Nearby centers and the different spacings are dependent. This analysis does not test the random number generator.

## Results at the smallest recorded spacing

| $n$ | Uniform samples | Exp samples | $k$ | Uniform $V/k$ | Uniform $C/V$ | Exp $V/k$ | Exp $C/V$ |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 256 | 32768 | 32768 | 1 | 0.4074 ± 0.0008 | -0.1498 ± 0.0011 | 7.6736 ± 0.0203 | -0.0140 ± 0.0012 |
| 512 | 32768 | 32768 | 2 | 0.3516 ± 0.0008 | -0.1494 ± 0.0013 | 7.7269 ± 0.0201 | -0.0194 ± 0.0014 |
| 1024 | 16384 | 16384 | 3 | 0.3231 ± 0.0009 | -0.1396 ± 0.0018 | 7.7696 ± 0.0249 | -0.0168 ± 0.0019 |
| 2048 | 8192 | 8192 | 5 | 0.2941 ± 0.0012 | -0.1218 ± 0.0026 | 7.7877 ± 0.0331 | -0.0195 ± 0.0026 |
| 4096 | 4096 | 4096 | 8 | 0.2721 ± 0.0016 | -0.0950 ± 0.0038 | 7.8353 ± 0.0481 | -0.0222 ± 0.0040 |
| 8192 | 1024 | 4096 | 12 | 0.2571 ± 0.0028 | -0.1004 ± 0.0073 | 7.7944 ± 0.0428 | -0.0139 ± 0.0038 |

See [all spacings and errors](profiles.csv). The relative covariance is more negative at the smallest spacing for uniform weights at all six matched sizes. There is a decrease in the magnitude of the uniform statistic between the first and last sizes. At $n=8192$ the relative covariance at spacing 192 is about $-0.211$ for uniform and $-0.163$ for exponential. Its magnitude at the largest spacing exceeds that at the smallest in both models. The dependence on spacing is not monotone in the uniform data. The short-spacing uniform variance is in the predicted range except the first size where it exceeds 0.4 slightly. The exponential values at the shortest scale are close to eight.

These are finite point-to-point profiles in the region of **zero slope**. In particular the smallest spacing grows with $n$ and is roughly $0.03 n^{2/3}$. This experiment does not take a fixed-block Busemann limit first and measures antidiagonal displacements near the diagonal. The stationary question (B4) concerns horizontal blocks at $t_*$. Even the exponential control has negative covariance here. One cannot read off a stationary sign or exponent or simply subtract the two laws' statistics. The difference at short spacings motivates checking both the effect of stationary negative covariances and the approximation error of such finite profiles. The fixed fraction of $n^{2/3}$ makes it especially useful to distinguish a local limit on smaller windows from a statement on these growing windows.

## Reproducibility

The [script](../suna-profile.py) uses only the Python standard library. From the C1 root run `python3 -B checks/suna-profile.py` with the authorized SSH access. It streams only the indicated metadata and raw chunks through SSH from the project on Suna using `cd` and `cat`. No raw binary files are saved here. For 64 chunks and 198,656 profiles across the two laws, local and remote metadata matched byte for byte. Sample counts, passage-time means and standard deviations, and the two-sided variance statistic from [the pooled summary](../../inputs/suna-data/lpp-planar/data/p2p_summary.json) agreed to the stated tolerances in the script. The common center sample was exactly zero in every record. The [raw SHA-256 manifest](raw.sha256) contains only checksums and filenames. Neither the simulation nor its original analysis script was run on Suna.
