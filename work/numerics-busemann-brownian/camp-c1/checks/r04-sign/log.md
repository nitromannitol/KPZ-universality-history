# Sign of the transmitted covariance

## 2026-12-11 22:30 UTC

Read BRIEF, LESSONS, checkpoint, inputs AGENTS/README/RESULTS/writing-style, the Dec 7 addendum, applicable controls, primary-goal entries in PROGRESS, 01 to 07, the author checks and the down-right corner notes. R37 has a partial check and R38 is unrefereed. No inference from either report is used without proof. The first unresolved estimate is (B4) for the upper-row predictors. All new claims here are author claims pending the parent's check.

The first approach will decompose the transmitted covariance by replacing one antidiagonal layer of the future at a time. Conditional on the unreplaced upper levels, the expected endpoint response is expected to have a spatial profile. An increasing slab height should first remove a negative contribution near the shared endpoint and eventually remove a positive one. Monotonicity of the full predictor covariance is therefore not expected. I will seek a conservation identity for the integrated signed responses. No numerical work yet.

## 2026-12-11 22:36 UTC

The antidiagonal derivative calculation duplicates the identity in the diffusivity log, Dec 11 at 22:02. Writing the marked positions of two independent evolutions started from the same slope as $X_i,X_i'$, the squared gradient energy of the expected terminal slope block of length $n$ equals $2\mathbb E[\min(n,|X_i-X_{i-1}'|)-\min(n,|X_i-X_i'|)]$. The loss of the derivative martingale also weights sites by the number of arrivals, possibly zero. Thus it gives no unweighted estimate on this expression alone. For the horizontal queue one instead has $\partial_{W_j}I=e_j-e_{\pi(j-1)}$ and $\partial_{A_j}I=e_{\pi(j)}$, where $\pi(j)$ is the latest index through $j$ with positive idle time. These identities follow by differentiating the queue recursion until the first idle index. As in the antidiagonal version, the forward arrivals in one step may vanish, which rules out dividing by that count pointwise. This does not refute an averaged identity.

A different sign test takes two independent copies of the vertex heights pinned at the central site. A desired lower covariance bound is an upper bound on the expected product of the two signed height differences at the outer endpoints. Conditional on unordered pairs of heights, uniform support constraints can force equalities of signs between parent and child, and inequalities of signs between siblings. The pin alone does not enforce conditional independence. The local obstruction in the parent log at 21:49 applies. No bound on connected components of the equality constraints has been proved here.

Moving to the size of the correction in (B3) as a function of $T$. If $\sup_{n\geq1}v(n)/n=\infty$, the variance criterion of the brief gives a negative answer along a subsequence. Under the opposite hypothesis, the AD4 and AD5 mean displacement estimate and the weighted path test bound $k_T(0)$ below by $c T^{1/3}\log^{-5/3}(2T)$. Directional convergence alone gives $k_T(0)/\log T\to\infty$. For an upper bound, separate two tubes at transverse distance $d$ and restrict the covariance of the two heights to path excursions away from the corresponding tubes. The ordinary concentration bound and a dyadic maximal bound under $v(n)\leq Cn$ should give a cost at most $C T^{3/4}$ up to logarithms. No numerics run.

## 2026-12-11 22:39 UTC

Stronger unconditional upper bound by a random translation method. For each physical start $s$ keep the same **relative** upper boundary $H_0(r)$, then average the maxima over $M=\lfloor T^{1/4}\rfloor$ starts. The difference from the original maximum has $L^2$ norm at most $CM\log^4(2T)$ by comparison to the true top boundary at $s+r$ on $r\le T^2$, plus the tails of 05. Conditional on the upper profile, each fresh service then has a small first derivative in mean by translation of the slab weights. Expand uniforms into bits and split at Walsh degree $c\log(2T)$. The low degrees cost $O(3^{c\log(2T)}T\log^3(2T)/\sqrt M)$ by the fourth-moment inequality. The higher degrees cost $O(T/\log(2T))$ by the squared influence bound for single-bit flips. No spatial independence of the conditional maximizing paths is needed.

Conditional refinement under the linear upper variance bound. Outside an upper-profile event of probability $O(T^2\log^2(2T)/d^3+\log^2(2T)/T)$, ordinary concentration confines all slab prefixes up to column $T^2$ to a tube of width $d/3$ when $d\ge C T^{3/4}\log^{1/4}(2T)$. In the exceptional event pay $T$ times the probability plus $\mathbb E[K_T;K_T>C T]=O(\log(2T))$ by the linear upper variance bound and the proof of (B8). The good-event covariance is negligible by independence of restricted tubes. Hence $k_T(d)\le C(T^3\log^2(2T)/d^3+\log^2(2T))$. Taking $d\asymp T^{3/4}\log^{1/2}(2T)$ and comparing $2(k_T(0)-k_T(d))\le v(d)$ gives the new upper bound. Taking $d\gg T^{8/9}\log^{11/9}(2T)$ makes the far covariance negligible against the lower bound. No numerical work.

## 2026-12-11 22:43 UTC

Author proofs written in REPORT.md (SG1) to (SG9), and conditional.md (SC1) to (SC8). In particular, under the linear upper bound, (SC4) makes the negative correction of order at least $T^{1/3}\ell_T^{-5/3}$ for $\min(m,n)\geq C T^{8/9}\ell_T^{11/9}$. Therefore (SG3) and (SC1) together would force a strictly positive predictor covariance over the range in (SC5). A direct proof of the predictor lower bound remains missing.

Checks made here. The law of each $F_s$ in the proof of (SG1) is unchanged given the entire upper profile, since only the slab weights are translated. The bit at the higher value costs the extra factor two in the visit probability, canceled by taking half the flip difference. The Walsh polynomial inequality uses the fourth moment bound with exponent $L$ for the squared fourth norm, yielding the factor $3^L$ after duality. For (SC3), it is enough to require that the top profile lie below the indicated parabola in absolute value and to pay $T$ times the probability of failure. On large displacements the improved (B8) under (SC1) pays only the additional logarithm. On good profiles the two tubes are disjoint in each row, and the slabs use all weights below the top. These are author checks only. No numerics.

## 2026-12-11 22:45 UTC. Numerical plan S1 before simulation

Estimate the two terms in (B3) by paired continuations of the same upper profile in a periodic queue. Ring width 8192 with fixed mean horizontal gap $0.8$ or $1.35$ for the uniform law. These are finite diagnostics and neither is identified with $t_*$. Use eight seeds per mean, 32768 rows of burn and 64 pairs of continuations of 512 rows each. Each first continuation supplies the next starting state. For $T=1,2,4,\ldots,512$ and $N=1,2,4,\ldots,128$, estimate $k_T(d)$ via half the spatial product at separation $d$ of the two vertical-sum differences. Estimate $C_T(N,N)$ via cross products between the two copies and $C(N,N)$ via within-copy products. Check (B3) numerically at all equal lengths.

Predictions, heuristic only. I expect $k_T(0)$ of order $T^{2/3}$ up to the observed scale, with the empirical ratio on doubling $T$ between 1.3 and 1.9 for $T\geq16$. I expect $k_T(d)$ nonnegative up to sampling noise, decaying to small values for $d$ several times $T^{2/3}$ at mean $0.8$, faster at $1.35$. For $N=8,16,32$, I expect $C_T(N,N)$ positive at intermediate $T$, increasing until $T$ is of order $N^{3/2}$ and then decreasing. At $T=1$ I expect negative $C_T(N,N)$ for at least one of $N=32,64,128$. In particular uniform positivity at every height seems unlikely. Finite-size corrections of order $N^2/L$ may affect signs for large $N$ and will be listed as a heuristic using the observed variance per site at length 128. No asymptotic inference or assertion of equilibrium on the plane is intended.

## 2026-12-11 22:48 UTC. Numerical S1 results

Reproduce within this directory.

```bash
gcc -std=c11 -O3 -Wall -Wextra split.c -lm -o split
for mean in 0.8 1.35; do
    for seed in 31047 145891 902361 778122 239871 405272 593399 716923; do
        nice -n 12 ./split "$mean" "$seed" || exit 1
    done
done > split.tsv
python3 read_split.py >split.out
```

The ring recursion and random number generator in split.c follow [checks/ring.c](../../checks/ring.c). Each continuation sees fresh weights. Cross products of the two outputs estimate products of predictions given the common input. The identity (B3) is checked sample by sample on averaging both within-copy products and symmetrizing the two cross products, in double arithmetic to tolerances printed in the code. It is checked again on the stored TSV. The precision of that identity is a consistency test only. The standard errors below come from the eight seed means.

Numerical only. At ring mean 0.8, $k_T(0)$ went from $0.753762\pm0.000985$ at 16 to $6.020033\pm0.040921$ at 512, and the ratios for 16 to 32 through 256 to 512 were 1.482 to 1.557. At ring mean 1.35 the corresponding values were $0.836452\pm0.000650$ to $8.383180\pm0.021938$, with ratios 1.572 to 1.610. For $T=512$ the ratio $k_T(64)/k_T(0)$ at 0.8 was $0.391158\pm0.003853$, versus $0.006050\pm0.001599$ at 1.35. At mean 0.8 the equal-length prediction covariance for $N=16$ was $-0.035367\pm0.011510$ at $T=1$, $0.502069\pm0.008509$ at $T=32$, and $0.157175\pm0.011584$ at $T=512$. The peaks sampled for $N=8,16,32$ occurred at $T=16,32,128$. At mean 1.35 the peak occurred later, and for $N=32$ the predictor was still increasing through $T=512$. The negative sign at $T=1$ for some $N=32,64,128$ is weak at 0.8 and is not resolved at 1.35, where the three empirical standard errors are at least $0.305$. The unproved size adjustment at mean 0.8, $N=16,T=1$ gives $-0.030666\pm0.011641$. There is no control of approach to equilibrium, of finite-volume errors, or of the value of the actual mean at $t_*$ in this computation.

No result about the plane follows from these diagnostics. In particular an inequality $C_T\geq0$ uniformly in the block lengths and $T$ is much stronger than (SG3), and the small-height samples do not support pursuing that assertion as stated.

## 2026-12-11 22:57 UTC

Passed an adaptive tilt idea to the nondegeneracy helper. Heuristic only. At scale $n$ and horizon $s=n^{5/3}$ put a tilt of size $n^{-4/3}$ on a tube of width $Cn$ above the cell of the old maximizing entrance, partitioning sites into cells of length $n$. A gain of order $n^{1/3}$ on the old maximizing path forces the new maximizing path to use at least $cs$ tilted sites. The number of possible input cells producing one output field with this gain is at most $C$ times the length of the new path up to height $s$ divided by $s$, by counting how many translated tubes contain each visited site. No proof of the resulting change of law is claimed here. See [the other approach to the endpoint](../nondegeneracy/critical.md).

Failed universal comparison for a proposed power gain. For arbitrary independent random profiles $X_i,Y_i$ and $W=\arg\max_i(X_i+Y_i)$ one cannot improve the trivial collision probability of order $1/N$ by any uniform power, even for both conditional laws given $X$ or given $Y$. Take independent $X,Y$ uniform on integers $1,\ldots,M$, $i=1,\ldots,2M$, and $X_i=2iX-i^2/2$, $Y_i=2iY-i^2/2$. Then $W=X+Y$ and the two conditional collision probabilities are exactly $1/M$.

The possible power gain for actual last-passage profiles would need the structure of their fluctuations on many scales. In particular, the deterministic tube of the endpoint proof has tilt cost times squared amplitude of order $n^{3\beta/2-1}$ to produce a gain $n^{\beta/2}$ over height $n^{2-\beta/2}$. This cost is unbounded for $\beta>2/3$. Studying alternatives via conditional collision probabilities, and the adjacent-block covariance from transport of pairs of opposite one-row derivatives. No new numerical work.

## 2026-12-11 23:05 UTC

[Theorem 1, (CL1)](clipping.md) is an author proof pending check. It compares a row sum with ordinary point-to-line differences by testing the drops of truncated losses at a terminal column threshold. At first I tried to use a fixed threshold above a high quantile of the exit. An ordinary maximum constrained by this threshold can have unbounded loss in the lower tail. Choosing the threshold at the actual stationary exit makes its loss at the relevant start at most the ordinary cost of that exit. Monotonicity and translation give total expected drop $nM$. Initially I priced the random threshold by an $L^2$ collision estimate and paid for the full $M$ in both factors of the square root. Using the indicator of the drop above $u$ directly in the martingale test reduces the second factor to the price of $u$. The path count for sites with $\omega(1-\omega)<\eta$ uses the two ordered coordinate lists and gives a fraction of order $\sqrt{\eta}$.

Corollary 2 is conditional on $v(n)\leq C n^\beta$ with $2/3\leq\beta<1$. It gives a common-slab approximation down to error $n T^{-\lambda+\epsilon}$ in probability when this is below $T^\omega$, for $\lambda$ approaching $2/5$ as $\beta$ decreases to $2/3$ and $a$ decreases to $1/3$. This rate is for the average on $m\in[T,2T)$ in (CL1). The common-slab comparison between two versions of the stationary sum follows for each fixed $2T$. No numerics.
