# Where KPZ scaling fails for heavy-tailed i.i.d. weights: numerical study

Status (2026-12-05, fourth update): numerical and heuristic, with one elementary proved lemma (Section 3), and in Section 5 one proved observation and one statement conditional on (KT1). Not refereed.
The Exp-bulk fork, the Pareto(5) ladder and round 2 (suna and work-comp) are complete. At $n=16384$ and at $n=32768$ all five laws land in the
ranges recorded in Section 8 before the data. No runs are pending.

## Question

Planar directed last-passage percolation with i.i.d. nonnegative weights $w$, tail $\bar F(s)=\mathbb P(w>s)$.
For which laws do the point-to-point passage time $T_n=L((1,1),(n,n))$ and the horizontal Busemann increments
show KPZ scaling (fluctuations $n^{1/3}$, transversal scale $n^{2/3}$, Tracy-Widom GUE one-point law,
Brownian Busemann increments)? In particular: is a finite fifth moment the right threshold?

## Summary

1. **Numerical.** Below $\alpha=5$ KPZ scaling fails, with the exponents of the Flory argument.
   For Pareto($\alpha$) weights, $2<\alpha<5$, the measured point-to-point $\chi$, $\xi$ and the Busemann
   local Hurst exponent $H$ agree with $\chi=3/(2\alpha-1)$, $\xi=(1+\alpha)/(2\alpha-1)$, $H=\chi/\xi=3/(1+\alpha)$
   (Section 2). These formulas are [Gueudré, Le Doussal, Bouchaud and Rosso, arXiv:1411.1242v1, Section II,
   Eqs. (6) and (7)], who credit the Flory argument to Zhang (1990) and Krug (1991).
2. **Numerical.** The contribution of weights above the fluctuation scale, measured exactly by paired clipped copies,
   grows like $n^{(5-\alpha)/3}$ for a tail $s^{-\alpha}$ and changes sign at $\alpha=5$. In a family where only the tail
   exponent changes, the fitted rates are $+0.140(9)$, $+0.101(13)$, $-0.013(11)$, $-0.078(22)$, $-0.157(22)$, $-0.345(44)$ for
   $\alpha=4.5,4.75,5,5.25,5.5,6$, against $+0.167$, $+0.083$, $0$, $-0.083$, $-0.167$, $-0.333$ (Section 1).
3. **Numerical.** For 16 laws, that contribution equals a slowly varying, nearly law-independent factor between 0.7 and 1.6
   times the explicit quantity $\Pi_n=n^{4/3}\,\mathbb E(w-c_n)_+$ with $c_n\asymp n^{1/3}$, while $\Pi_n$ ranges over five decades
   (Section 3).
4. **Proved (elementary).** $\Pi_n\to0$ if and only if $s^5\bar F(s)\to0$ (Section 3).
5. **Consequence (numerical plus heuristic).** The sharp dividing line is $s^5\bar F(s)\to0$, not $\mathbb E w^5<\infty$:
   - **Non-vanishing large-weight contribution:** the exact tail $0.02(s/u)^{-5}$. Its $G_n$ stays at $0.29$ to $0.31$ from $n=256$ to $32768$, and the standard deviation of $(T_n-T_n^{\rm clip})/n^{1/3}$ stays at $0.66$ to $0.68$,
     and its right tail at height $10\,n^{1/3}$ above the median does not shrink with $n$ (Section 5). Whether its one-point
     marginal has a Tracy-Widom limit is not settled; Section 5 gives a conditional answer.
   - **Decaying deviations:** laws with $s^5\bar F(s)\to0$. This includes a tail $s^{-5}/\log s$, which has $\mathbb E w^5=\infty$.
   - The direct evidence for the log-corrected tails is weak: their gain changes only logarithmically. The argument rests on items 3 and 4.
6. **Numerical, blind test.** $G_n$ for Pareto(5) was predicted from $\Pi_n$ and the Pareto $C_n$ before the run. All six sizes agree within $2.5$ percent (Section 8).
   Its tail $\mathbb P(T_n-\mathrm{median}>5n^{1/3})$ stays near $1.2\cdot10^{-3}$ from $n=256$ to $8192$ (Section 5).
7. **Numerical.** Lognormal weights show long superdiffusive and non-Tracy-Widom transients. These are explained quantitatively by the
   effective tail exponent at the fluctuation scale. $\Pi_n$ peaks at $n\approx1.3\cdot10^4$ for $\sigma=1$ and at $n\approx7\cdot10^6$ for $\sigma=1.25$
   (Section 4). The measured lognormal(1) gain has turned over, as recorded in advance in Section 8. Lognormal(1.25) is still rising, in line with its exact $\Pi_n$;
   that one was not a prediction recorded before the data.

## Models and observables

- Point-to-point LPP on $[1,n]^2$ (`planar_p2p.c`). Each sample carries $K=4$ copies of the same environment with weights clipped at
  $c=m+\sigma_w n^{0.25}$, $m+\sigma_w n^{0.30}$, $m+\tfrac12 \sigma_w n^{1/3}$, $m+2\sigma_w n^{1/3}$ ($m$, $\sigma_w$ the mean and standard deviation of the law).
  Every clipped passage value is exact and paired with $T_n$.
- Laws (`laws.py`):
  - controls: Exp(1), uniform, Gaussian;
  - Pareto($\alpha$), $\bar F(s)=s^{-\alpha}$ for $s>1$;
  - lognormal($\sigma$);
  - plog$\gamma$ and ptail$a$. Both have an Exp(1) bulk below $u=\ln 50$, with tails $0.02(s/u)^{-5}(1+\ln(s/u))^{-\gamma}$ and $0.02(s/u)^{-a}$ respectively.
    plog0 and ptail5 are the same law. Their $s^5\bar F(s)$ grows like $\log s$ ($\gamma=-1$), is constant ($\gamma=0$), or tends to $0$ ($\gamma=1,2$).
    $\mathbb E w^5$ is infinite for $\gamma\le1$ and finite for $\gamma=2$.
- $G_n=\mathbb E[T_n-T_n^{\le c_n}]/n^{1/3}$ with $c_n=m+2\sigma_w n^{1/3}$, where $T_n^{\le c}$ is the passage time with weights clipped at $c$;
  the ptail laws use the caps of plog0. Heuristically, KPZ scaling with an Airy profile needs the weights above $\kappa n^{1/3}$ to stop
  mattering, so $G_n\to0$. Compare the conditional statement in `astra_plan_kpz_threshold.md`, "What localization would buy above five".
- Point-to-point exponents:
  - local $\chi$ from $\mathrm{IQR}(T_{2n})/\mathrm{IQR}(T_n)$;
  - local $\xi$ from the interquartile range of the geodesic's crossing of the antidiagonal $x+y=n-1$.
- Busemann increments: a ring of length $L$ with stationary horizontal increments (`busemann_ring.c`, `br_heavy`).
  We measure the spectrum $S(q)$, the local Hurst exponent $H=(1-d\ln S/d\ln q)/2$, and the gain per octave
  $D(n)=[S(n)-S(n/2)]/\operatorname{Var}I_0$. A Brownian limit needs $D\to0$.

## 1. The fork at $\alpha=5$ (numerical)

Exp(1) bulk, tail $0.02(s/u)^{-\alpha}$ above $u=\ln50$, caps fixed. Only $\alpha$ changes. $n=256$ to $8192$, $4096$ to $32768$ samples per size,
and $n=16384$ with 2048 samples for $\alpha=4.5$ and $5.5$. For $\alpha=5$, round 2 adds $n=16384$ and $32768$ with 4096 and 1024 samples
and brings $n=8192$ to 4096 samples, so its fitted rate uses $n=1024$ to $32768$.

| $\alpha$ | $G_{256}$ | $G_{8192}$ | $G_{16384}$ | fitted $d\log G_n/d\log n$, $n\ge1024$ | heuristic $(5-\alpha)/3$ |
|---|---|---|---|---|---|
| 4.5 | 0.636(6) | 1.111(22) | 1.141(33) | +0.140(9) | +0.167 |
| 4.75 | 0.438(5) | 0.600(17) | | +0.101(13) | +0.083 |
| 5 | 0.301(4) | 0.296(10) | 0.294(10) | −0.013(11) | 0 |
| 5.25 | 0.206(3) | 0.164(8) | | −0.078(22) | −0.083 |
| 5.5 | 0.143(3) | 0.088(6) | 0.077(6) | −0.157(22) | −0.167 |
| 6 | 0.067(2) | 0.023(2) | | −0.345(44) | −0.333 |

The fitted rates are monotone in $\alpha$ and change sign between $4.75$ and $5.25$. At $\alpha=4.5$ the rate sits $3$ standard errors
below $1/6$. The decrease of $C_n$ in Section 3 predicts that: it lowers the expected rate by about $0.04$ at these sizes.

At $\alpha=5$, $G_n=0.3014$, $0.3015$, $0.3071$, $0.3048$, $0.3098$, $0.2959$, $0.2937$, $0.2989$ for $n=256$ to $32768$, a factor $128$ in $n$.
The standard errors at the last three sizes are $0.010$, $0.010$ and $0.021$.

The robust shape statistics agree with the gain:
- For $\alpha=5.5$ and $6$ they match Tracy-Widom within errors at all sizes: Kelly skewness $0.03$ to $0.06$ (TW $0.048$), tail ratio $1.90$ to $1.94$ (TW $1.903$), right-tail excess $1.2\pm0.2$.
- For $\alpha=4.5$ they do not: Kelly $0.075$ to $0.09$, right-tail excess about $1.6$.

Heuristic for the rate. The tube $|x-y|\le n^{2/3}$ has about $n^{5/3}$ sites, of which about $n^{5/3}c_n^{-\alpha}\asymp n^{(5-\alpha)/3}$ exceed the cap.
Each exceedance that the geodesic can reach contributes order $n^{1/3}$.

## 2. Pareto laws and the Flory exponents (numerical)

| $\alpha$ | $\chi$ (p2p, $n\ge1024$) | Flory $\chi$ | $\xi$ (p2p) | Flory $\xi$ | Busemann $H$, $n\in[60,400]$ | Flory $H$ | $G_n$ rate | $(5-\alpha)/3$ |
|---|---|---|---|---|---|---|---|---|
| 3 | 0.604(13) | 0.600 | 0.81 | 0.800 | 0.687(4), rising | 0.750 | +0.528(4) | +0.667 |
| 3.5 | 0.506(18) | 0.500 | 0.75 | 0.750 | 0.651(4) | 0.667 | +0.426(8) | +0.500 |
| 4 | 0.447(18) | 0.429 | 0.73 | 0.714 | 0.607(4) | 0.600 | +0.306(9) | +0.333 |
| 4.5 | 0.403(11) | 0.375 | 0.69 | 0.688 | 0.580(1) | 0.545 | +0.163(3) | +0.167 |
| 5 | 0.391(8) | 1/3 | 0.70 | 2/3 | | 1/2 | +0.064(5) | 0 |
| 5.25 | 0.380(11) | 1/3 | 0.69 | 2/3 | | 1/2 | −0.018(4) | −0.083 |
| 6 | 0.362(11) | 1/3 | 0.69 | 2/3 | 0.533(1) | 1/2 | −0.191(6) | −0.333 |
| 10 | 0.352(12) | 1/3 | 0.69 | 2/3 | 0.504(10) | 1/2 | −1.008(47) | −1.667 |
| Exp(1) | 0.342(11) | 1/3 | 0.66 | 2/3 | | 1/2 | | |

How the runs were made:
- Busemann rings: $L=16384$ for $\alpha\le4$, $L=65536$ for $\alpha=4.5$ and $6$, and $L=4096$ for $\alpha=10$. Pareto(5.5) at $L=65536$ gives $H=0.542(1)$ over the same window (Section 6).
- Pareto(3): local $H$ still rises across the window, from $0.66$ at $n=32$ to $0.72$ at $n=300$.

Pareto(5) has $131072$ to $4096$ samples at $n=256$ to $8192$ (Section 8). Pareto(4.5), (5.25), (6) and Exp(1) run to $n=32768$, with 4096 samples at $n=8192$ and $16384$ and 1024 at $32768$.

Agreement with the heuristic rate:
- For $\alpha\le4$ the rate is below the tube count. That count assumes $O(1)$ exceedances, which holds only near $\alpha=5$.
- For Pareto(5) and (5.25) the rates exceed the heuristic by about $0.065$ at these sizes, and for Pareto(6) and (10) by more. The cap $m+2\sigma_w n^{1/3}$ approaches its
  $n^{1/3}$ part slowly. For Pareto(5), exactly, $\Pi_n=\tfrac14(2\sigma_w)^{-4}(1+\tfrac{m}{2\sigma_w}n^{-1/3})^{-4}$ with $m/(2\sigma_w)=1.94$, which reaches $90$ percent
  of its limit only at $n\approx4\cdot10^5$. See also the ratio $C_n$ in Section 3.

## 3. $G_n$ is close to a fixed multiple of $\Pi_n$

**Numerical.** Let $\Pi_n=n^{4/3}\,\mathbb E(w-c_n)_+$, computed exactly from the law. It is the expected total excess above the cap
over $n^{5/3}$ sites, which is the size of a tube of width $n^{2/3}$ about the diagonal, in units of $n^{1/3}$. Across all 16 laws and sizes:
- $G_n$ runs from $0.002$ to $133$;
- $C_n=G_n/\Pi_n$ stays between $0.60$ and $1.59$ (`gain_collapse.py`, `figures/fig13_gain_collapse.png`).

For the Exp-bulk family (ptail and plog, all six tail exponents), a weighted fit gives $C_n=1.040(11)+2.54(10)\,n^{-1/3}$, with $\chi^2=53.7$ for 56 degrees of freedom.
For Pareto laws, $C_n$ falls from about $1.3$ at $n=256$ to $0.86$ to $0.89$ at $n=8192$, almost identically for $\alpha=4.5$, $5.25$ and $6$.
So the drift comes from the Pareto bulk, not from the tail exponent. Neither $a+bn^{-1/3}$ (giving $a=0.70$) nor a power $n^{-0.123}$ fits well
($\chi^2\approx110$ for 16 degrees of freedom). These sizes therefore do not decide whether $C_n$ has a positive limit for Pareto laws.
At $n=16384$ the two forms predict about $0.84$ and $0.80$. The measured values are $0.804(7)$ for Pareto(4.5), $0.818(11)$ for Pareto(5.25)
and $0.847(18)$ for Pareto(6). At $n=32768$ the forms predict about $0.82$ and $0.73$, and the measured values are $0.748(12)$, $0.809(25)$ and $0.818(35)$.
At both sizes Pareto(4.5) favors the power and Pareto(6) favors $a+bn^{-1/3}$, so the common Pareto drift splits by $\alpha$
and the question stays open. For the $s^{-5}$ Exp-bulk law, $C_{16384}=1.13(4)$ and $C_{32768}=1.13(8)$, against $1.14$ and $1.12$ from the Exp-bulk fit.
For lognormal laws $C_n$ falls to $0.60$ to $0.67$, but there the effective tail exponent at the cap changes with $n$, so no limit is expected at these sizes.

**Proved (elementary).** Let $w\ge0$ with $\mathbb Ew<\infty$, let $m\in\mathbb R$ and $\kappa>0$, and let $c_n:=m+\kappa n^{1/3}$. Then $\Pi_n\to0$ as $n\to\infty$ if and only if $s^5\bar F(s)\to0$ as $s\to\infty$.

*Proof.* With $t=c_n$ we have $n^{4/3}\sim t^4/\kappa^4$, and $t_{n+1}/t_n\to1$.
- Upper bound: $t^4\,\mathbb E(w-t)_+=t^4\int_t^\infty\bar F\le \sup_{s\ge t}s^5\bar F(s)\cdot t^4\int_t^\infty s^{-5}ds=\tfrac14\sup_{s\ge t}s^5\bar F(s)$.
- Lower bound: $t^4\int_t^\infty\bar F\ge t^5\bar F(2t)=2^{-5}(2t)^5\bar F(2t)$, using that $\bar F$ is nonincreasing.

Given $s$ large, take $t=c_n$ with $c_n\le s/2<c_{n+1}$. Then $s^5\bar F(s)\le (2c_{n+1})^5\bar F(2c_n)\le 2^{5}(c_{n+1}/c_n)^5\cdot c_n^4\int_{c_n}^\infty\bar F$. Both directions follow. $\square$

So $G_n\to0$ for every law with $s^5\bar F(s)\to0$, and $G_n\not\to0$ when $\limsup s^5\bar F(s)>0$,
**provided** $C_n$ stays bounded above, respectively bounded away from $0$. That proviso is supported only numerically.
The first direction, which is the one relevant to laws with more than five moments, needs only the upper bound; $C_n$ has decreased in every
law simulated. The second direction needs the lower bound, which the Exp-bulk fit supports and the Pareto data leave open. Heuristically,
$C_n$ is the fraction of that expected excess which the geodesic collects, and it should converge once the bulk is in its KPZ regime.

Exact values of $\Pi_n$ out to $n=10^{12}$, with no simulation, are in panel (c) of fig13:
- Pareto(4.5) grows like $n^{1/6}$; the $s^{-5}\log s$ tail grows like $\log n$.
- The exact $s^{-5}$ tail tends to a positive constant.
- The $s^{-5}/\log s$ tail decays like $1/\log n$; the $s^{-5}/\log^2 s$ and $s^{-5.5}$ tails decay.
- Lognormal($\sigma$) rises until the effective tail exponent at the cap, $-d\ln\bar F/d\ln s$, reaches about $5$, then decays faster than any power.

## 4. Borderline tails and lognormal crossovers (numerical)

- **$s^{-5}\log s$:** $G_n$ grows with local rates $+0.06$ to $+0.09$.
- **$s^{-5}$:** $G_n$ is flat (Section 1).
- **$s^{-5}/\log s$** ($\mathbb E w^5=\infty$, $s^5\bar F\to0$): $G_n$ goes $0.130\to0.103$ from $n=256$ to $2048$, then stays flat within errors.
  Over this range $\Pi_n$ decreases only by 15 percent, so this law alone cannot separate decay from a constant. The criterion rests on Section 3.
- **$s^{-5}/\log^2 s$:** $G_n$ goes $0.056\to0.031$.
- **Lognormal(1):** $G_n=7.62$, $8.89$, $9.78$, $10.30$, $10.12$, $9.70$, $9.10$, $7.91$ for $n=256$ to $32768$. The value at $n=16384$ is 12 standard errors below the maximum.
  - The local $\chi$ decreases from $0.43$ to between $0.27(6)$ and $0.38(4)$ for $n\ge4096$, and the skewness from $0.56$ to $0.25(4)$ at $n=16384$.
  - $\Pi_n$ is largest at $n\approx1.3\cdot10^4$. The measured turnover comes earlier because $C_n$ decreases.
- **Lognormal(1.25):** $G_n$ still grows, with local rates $+0.44$ falling to $+0.28$. $\Pi_n$ is largest at $n\approx7\cdot10^6$, far outside any simulation here.
  A lognormal law with all moments finite therefore shows apparent non-KPZ behavior over every accessible size. That behavior is a crossover, not a different limit.

## 5. Shape statistics and the large-weight count (numerical)

With $\Lambda_n(\theta)=2n^{5/3}\bar F(m+\theta\,\mathrm{IQR}(T_n))$ (`collapse.py`, `figures/fig11_collapse.png`), the right-tail excess
$P(Z>z_{0.01})/0.01-1$ of the standardized $T_n$ collapses as a function of $\Lambda_n(1)$ across laws.
The exception is Pareto(3), which is in the Flory regime with $\chi\approx0.6$.

### One-point right tail (numerical)

`onepoint_tail.py`: $Y_n=(T_n-\mathrm{median})/n^{1/3}$. The table gives $\mathbb P(Y_n>10)$ in units of $10^{-4}$, with event counts.
Samples are those of Section 1. Exp(1) and $\alpha=5$ have 4096 samples at $n=8192$ and $16384$, and 1024 at $n=32768$.

| $n$ | Exp(1) | $\alpha=4.5$ | $\alpha=5$ | $\alpha=5.5$ |
|---|---|---|---|---|
| 256 | 0.3 [1] | 25.3 [83] | 6.4 [21] | 3.7 [12] |
| 512 | 1.2 [4] | 24.7 [81] | 6.7 [22] | 2.7 [9] |
| 1024 | 0 [0] | 41.5 [68] | 7.3 [12] | 4.3 [7] |
| 2048 | 0 [0] | 26.9 [22] | 11.0 [9] | 4.9 [4] |
| 4096 | 2.4 [1] | 36.6 [15] | 9.8 [4] | 0 [0] |
| 8192 | 4.9 [2] | 53.7 [22] | 4.9 [2] | 0 [0] |
| 16384 | 2.4 [1] | 58.6 [12] | 4.9 [2] | 0 [0] |
| 32768 | 0 [0] | | 0 [0] | |

- At $\alpha=5$ the probability is $6$ to $11\cdot10^{-4}$ up to $n=4096$, several times the Exp(1) value, and $4.9\cdot10^{-4}$ at $n=8192$ and $16384$.
  Exp(1) has $2.4$ to $4.9\cdot10^{-4}$ at those two sizes. With one or two events per cell, height $10$ does not separate the two laws for $n\ge8192$.
- Height $8$ does. For $\alpha=5$, $\mathbb P(Y_n>8)=34$, $32$, $41$, $37$, $39$, $34$, $49$, $68$ (units of $10^{-4}$) for $n=256$ to $32768$, with $14$, $20$ and $7$ events at the last three sizes.
  Exp(1) has $9.8$, $7.3$ and $9.8$ there, with $4$, $3$ and $1$ events.
- At $\alpha=4.5$ it rises. At $\alpha=5.5$ there are no events in the $10240$ samples with $n\ge4096$, where a flat value of $3.7\cdot10^{-4}$
  would give about $3.8$ events, an outcome of probability about $0.02$.
- After standardizing by the interquartile range and comparing with Tracy-Widom GUE at upper levels $10^{-3}$ to $10^{-4}$,
  every heavy-tailed law exceeds Tracy-Widom at $n\le1024$, by factors of $1.5$ to $12$. The counts at $n\ge4096$ are too small to separate $\alpha=5$ from $5.5$.

Heuristic for the tail exponent. One weight of size $(x+\delta)n^{1/3}$ at transversal offset $un^{2/3}$ is collected when it beats a parabolic cost
of order $u^2n^{1/3}$, so $\mathbb P(Y_n>x)\approx C\,n^{(5-\alpha)/3}x^{1/2-\alpha}$ for large $x$. Here $\delta$ is the leg deficit, of order one.
At $\alpha=5$ the $n$-dependence drops out and the right tail is a power, which no Tracy-Widom law has.

**Pareto(5)**, a second law at $\alpha=5$, with all of its mass in the power tail:
- $\mathbb P(Y_n>5)=10.8$, $12.4$, $12.5$, $12.8$, $13.4$, $9.8$ (units of $10^{-4}$) for $n=256$ to $8192$, with $141$, $81$, $41$, $21$, $11$, $4$ events.
  $\mathbb P(Y_n>6)$ stays between $2.4$ and $4.3\cdot10^{-4}$ throughout. The tail at fixed height in units of $n^{1/3}$ does not move with $n$.
- The interquartile range grows from $1.52\,n^{1/3}$ to $1.87\,n^{1/3}$, roughly tracking $\Pi_n$, which still rises (Section 2). This is why the local $\chi$ is $0.39$.
- It is also why the standardized shape drifts toward Tracy-Widom at these sizes. Skewness goes from $0.63$ to $0.35$ (TW $0.224$) and Kelly skewness from $0.098$ to $0.05$ to $0.07$ (TW $0.048$).
  The right-tail excess $\mathbb P(Z>z_{0.01})/0.01$ goes from $1.75$ to about $1.3$.
- Heuristic reading: once $\Pi_n$ saturates, the interquartile range in units of $n^{1/3}$ should saturate too. The standardized law should then stop
  moving, at a law with a power right tail. These sizes do not reach that regime, so the standardized shape statistics cannot decide the one-point question here.

### Take-up of weights above the cap (numerical)

Let $c_n=m+2\sigma_w n^{1/3}$, and consider samples in which some weight in the tube $|x-y|\le n^{2/3}$ exceeds $c_n$. Among them, the fraction whose geodesic carries such a weight is:
- $\alpha=4.5$: $0.85$ at $n=256$, $0.86$ at $n=16384$;
- $\alpha=5$: $0.81$, $0.78$, $0.74$, $0.73$, $0.70$, $0.67$, $0.67$, $0.63$ for $n=256$ to $32768$;
- $\alpha=5.5$: $0.77$ to $0.66$; $\alpha=6$: $0.74$ to $0.62$;
- Pareto(5): $0.967$ rising to $0.991$. Pareto(5.25): $0.95$ to $0.97$ through $n=32768$. Pareto(6): $0.92$ falling to $0.73$ at $n=32768$. Pareto(10): $0.75$ to $0.49$. A weight above the cap exceeds it by about
  $c_n/(\alpha-1)$ on average, which shrinks relative to the cap as $\alpha$ grows.

A positive limit is plausible but not established.

### Spread of the large-weight contribution (numerical)

Standard deviation of $(T_n-T_n^{\rm clip})/n^{1/3}$, cap $c_n=m+2\sigma_w n^{1/3}$, for $n=256,512,\dots$ (last entry $n=16384$ or $32768$ where run):

| law | values | last $n$ |
|---|---|---|
| Exp bulk, $s^{-4.5}$ | 1.08, 1.17, 1.32, 1.24, 1.36, 1.43, 1.50 | 16384 |
| Pareto(4.5) | 0.936, 0.995, 1.099, 1.114, 1.182, 1.222, 1.308, 1.346 | 32768 |
| Exp bulk, $s^{-5}$ | 0.668, 0.675, 0.676, 0.676, 0.668, 0.664, 0.668, 0.662 | 32768 |
| Pareto(5) | 0.614, 0.635, 0.655, 0.643, 0.657, 0.660 | 8192 |
| Exp bulk, $s^{-5.25}$ | 0.572, 0.532, 0.517, 0.492, 0.512, 0.483 | 8192 |
| Exp bulk, $s^{-5.5}$ | 0.454, 0.403, 0.398, 0.387, 0.345, 0.355, 0.276 | 16384 |
| Exp bulk, $s^{-6}$ | 0.290, 0.250, 0.230, 0.191, 0.149, 0.154 | 8192 |
| Pareto(6) | 0.306, 0.301, 0.280, 0.265, 0.238, 0.230, 0.203, 0.174 | 32768 |
| Pareto(10) | 0.056, 0.043, 0.032, 0.023, 0.015, 0.011 | 8192 |

At $\alpha=5$ the random part of the large-weight contribution, not only its mean, stays of order $n^{1/3}$ over a factor $128$ in $n$.
Above $\alpha=5$ it decays, slowly near $5.25$. Pareto(5.25) stays at $0.48$ to $0.54$ through $n=32768$, which the rising Pareto $\Pi_n$ can explain (Section 2).

### Conditional statement for the diagonal marginal

In this subsection $T_n=L(0,(n,n))$, as in the plan; for the note's $T_n$ replace $ng$ by $(n-1)g$. Here $L(x,y)$ is the maximal weight of an up-right path from $x$ to $y$ with both endpoint weights included, $\omega_v$ is the weight $w$ at the site $v$, $g(\cdot)$ is the shape function, and $g:=g(1,1)=\lim_{n\to\infty}T_n/n$. `astra_plan_kpz_threshold.md`, Section B, "Proved consequence for the Airy profile" (unrefereed), derives a right-tail lower bound $c\,a^{-5}$ at height $(a-K)n^{1/3}$ for $T_n-ng$. Its only input is the following lower bound on two legs, condition (KT1): there are $K<\infty$, $p_0>0$, $v_0>0$, and $n_0$ such that for every $n\ge n_0$ there is a deterministic set $D_n$ of at least $v_0 n^{5/3}$ sites $v=(i,j)$ with $n/3\le i,j\le 2n/3$ and $|i-j|\le n^{2/3}$, and for every $v\in D_n$,
$$
\mathbb P\big(L(0,v-e_1)+L(v+e_1,(n,n))\ge(n-1)g-Kn^{1/3}\big)\ge p_0\,. \tag{KT1}
$$
The centering is $(n-1)g$, the sum of the two diagonal centerings, not the shape function at the endpoints of the legs. Profile convergence supplies (KT1). We do not know how to derive (KT1) from one-point convergence on the diagonal. A leg of length $m$ of order $n$ ending at $m(1+x,1-x)$ with $|x|$ of order $n^{-1/3}$ has shape deficit $m(g(1,1)-g(1+x,1-x))$, which concavity bounds by order $n^{2/3}$ and which is at most of order $n^{1/3}$ for all such legs if and only if $g(1,1)-g(1+x,1-x)\le Cx^2$ near $x=0$. Conversely, if the legs' upper fluctuations are of order $n^{1/3}$, then (KT1) implies that quadratic bound; see the Observation below.

**Observation (proved).** Let the weights be i.i.d. with $\mathbb E|\omega_0|<\infty$ and $g<\infty$, and assume (KT1). Assume also that the legs have upper fluctuations of order $n^{1/3}$, namely that there are $M<\infty$ and $n_1$ such that for every $n\ge n_1$, every $v\in D_n$, and both legs $(x,y)\in\{(0,v-e_1),(v+e_1,(n,n))\}$, $\mathbb P(L(x,y)-\mathbb EL(x,y)\ge Mn^{1/3})\le p_0/4$. Then there are $C<\infty$ and $y_0>0$ such that $g(1,1)-g(1+y,1-y)\le Cy^2$ for every $|y|\le y_0$.

*Proof.* Martin, `arXiv:math/0301055v4`, definition (2.3) at $n=1$ gives $\mathbb ET^{\mathrm M}(z)\le g(z)$ for $z\in\mathbb Z_{\ge0}^2$, where $T^{\mathrm M}$ omits the final site, hence $\mathbb EL(0,z)\le g(z)+\mathbb E|\omega_0|$. Fix $v\in D_n$, put $z_1:=v-e_1$, $z_2:=(n,n)-v-e_1$, and $m_k:=|z_k|_1/2$, so $m_1+m_2=n-1$. With probability at least $p_0/2$ the event of (KT1) holds and neither leg exceeds its expectation by $Mn^{1/3}$; on that event $(n-1)g-Kn^{1/3}\le g(z_1)+g(z_2)+2\mathbb E|\omega_0|+2Mn^{1/3}$, so this deterministic inequality holds. Concavity, symmetry, and positive $1$-homogeneity give $g(z_k)\le m_kg$, hence $m_1g-g(z_1)\le C_1n^{1/3}$ with $C_1:=K+2M+1$ for large $n$. At most $(2cn^{2/3}+1)(n/3+1)$ middle-third sites satisfy $|i-j|\le cn^{2/3}$; taking $c:=v_0/2$ leaves a site $v\in D_n$ with $|i-j|>cn^{2/3}$ for large $n$. Writing $z_1=m_1(1+x,1-x)$ gives $\frac c2n^{-1/3}\le|x|\le2n^{-1/3}$ and $g(1,1)-g(1+x,1-x)\le C_1n^{1/3}/m_1\le4C_1n^{-2/3}$ for large $n$. Because $y\mapsto g(1+y,1-y)$ is concave and even on $[-1,1]$, it is nonincreasing in $|y|$; given small $y>0$, taking $n:=\lfloor(c/(2y))^3\rfloor$ gives $y\le|x|\le8y/c$, hence $g(1,1)-g(1+y,1-y)\le4C_1n^{-2/3}\le2^{10}C_1c^{-2}y^2$. $\square$

**Conditional** on (KT1). Let the weights be i.i.d. with $g<\infty$ (for which $\int_0^\infty\bar F(s)^{1/2}\,ds<\infty$ suffices by Martin, `arXiv:math/0301055v4`, Lemma 3.5(iii)) and $\limsup_{s\to\infty}s^5\bar F(s)>0$, let $\delta:=\min\{1,\limsup_{s\to\infty}s^5\bar F(s)\}$, and assume (KT1). Then for every $a\ge a_0:=(v_0\delta/4)^{1/5}$, $\limsup_{n\to\infty}\mathbb P(T_n-ng>(a-K-1)n^{1/3})\ge c\,a^{-5}$ with $c:=p_0^2v_0\delta/8$. Consequently there exist no $\mu\in\mathbb R$ and $\sigma>0$ such that $(T_n-ng)/n^{1/3}$ converges in law to $\mu+\sigma\,\mathrm{TW}_{\mathrm{GUE}}$ (Dumaz and Virág, `arXiv:1102.4818v1`, Theorem 1). The same conclusion holds with the centering $\mathbb ET_n$ whenever $\mathbb E|\omega_0|<\infty$, because $\mathbb ET_n\le ng+\mathbb E|\omega_0|$.

Heuristic. The take-up fraction above is a numerical proxy for the two-leg bound, not the same event. At $\alpha=5$ the Flory exponents
$3/(2\alpha-1)$ and $(1+\alpha)/(2\alpha-1)$ equal $1/3$ and $2/3$. A failure at $\alpha=5$ would therefore show in the one-point law, not in the exponents.

## 6. Busemann increments on the ring (numerical)

- Uniform weights, $L=65536$: $S/\operatorname{Var}I_0$ has a plateau at about $0.48$, and $D(n)=0\pm0.003$ for $n$ from 230 to 5000. This is the Brownian behavior.
- Lognormal($\sigma$), $L=16384$: $D(n)$ peaks and then decays for every $\sigma$ from $0.6$ to $1.0$.
  - Peak heights: $0.029$, $0.055$, $0.087$, $0.126$ and $0.18$ for $\sigma=0.6$, $0.7$, $0.8$, $0.9$ and $1.0$ respectively.
  - For $\sigma=0.6$ and $0.7$, $D$ reaches $0$ by $n\approx150$ to $400$.
- Lognormal(1), $L=65536$, ten rings, five from flat and five from i.i.d. starts, which agree within errors.
  - $D(n)$ peaks at $0.177$ near $n=35$, then falls to $0.101(6)$ at $n\approx464$, $0.083(8)$ at $n\approx650$ and $0.057(24)$ at $n\approx1300$.
  - $S/\operatorname{Var}I_0=2.24(1)$, $2.25(2)$, $2.26(3)$, $2.31(4)$, $2.28(7)$ at $n\approx900$, $1300$, $1700$, $2600$, $5200$, flat within errors.
- Lognormal(0.8), $L=65536$, four rings: $D(n)$ peaks at $0.087$ near $n=15$ and is $0.009(7)$ at $n\approx464$. $S/\operatorname{Var}I_0$ stays between $1.50$ and $1.54$ for $n$ from $330$ to $1700$.
- Pareto(4.5): $D(n)$ grows from $0.10$ to $0.2$ to $0.3$. At $L=65536$ (two rings) it is $0.16$ near $n=21$, about $0.21$ from $n\approx117$ to $330$, and $0.26(3)$ and $0.34(7)$ at $n\approx900$ and $1300$.
  $S/\operatorname{Var}I_0$ reaches $3.3(2)$ at $n\approx5200$ with no plateau.
- Pareto(6), $L=65536$, four rings: $D(n)$ falls from $0.092$ near $n=21$ to $0.068(1)$ at $n\approx117$, $0.051(7)$ at $n\approx464$ and $0.024(10)$ at $n\approx650$.
  $S/\operatorname{Var}I_0$ is $1.61(1)$ at $n\approx464$ and $650$ and $1.70(5)$ at $n\approx2600$.
- Pareto(5.5), $L=65536$, four rings, two from flat and two from i.i.d. starts, which agree within errors.
  - $D(n)$ peaks at $0.111$ near $n=29$, then falls to $0.0945(14)$ at $n\approx117$ and $0.067(7)$ at $n\approx464$. These two octaves do not overlap, and their ratio gives $D(n)\propto n^{-0.25(8)}$.
  - Heuristic comparison: `codex-universality/REPORT.md`, Section A, recorded $C(k)\approx k^{(3-\alpha)/2}$ above five before these rings were analyzed. That gives $D(n)\propto n^{(5-\alpha)/2}=n^{-0.25}$ at $\alpha=5.5$.
    For Pareto(6) the same two octaves give $n^{-0.21(10)}$, against $n^{-0.5}$ from the heuristic, three errors away. So the agreement at $5.5$ does not confirm the heuristic's dependence on $\alpha$ at these sizes.
  - $S/\operatorname{Var}I_0=1.85(2)$, $1.81(4)$, $1.80(3)$, $1.87(5)$, $1.85(10)$ at $n\approx900$, $1300$, $1700$, $2600$, $5200$. This is flat within errors, as a finite diffusivity requires. The errors do not exclude the further growth of about $0.05$ per octave that the same power predicts at these $n$.
  - The local Hurst exponent averaged over $n\in[60,400]$ is $0.542(1)$; it falls from $0.561$ at $n\approx10$ to $0.52$ near $n=460$.
- Pareto(3) to (4): $H$ matches $3/(1+\alpha)$ (Section 2).

(`octave_figure.py`, `figures/fig10_octave_gain.png`, `figures/fig12_threshold.png` panel (d).)

## 7. Relation to proved statements and the literature

- `astra_plan_kpz_threshold.md` (Codex agent plan; its "proved" labels are unrefereed) states two relevant obstructions.
  `astra_plan_check.md` checks those arguments and their citations line by line and finds no error. That check is not an independent referee report.
  - **Airy profile.** Section B, "Two obstructions": the tangent-centered, locally uniform Airy$_2$-minus-parabola convergence requires
    $s^5\bar F(s)\to0$, so it fails for the exact $s^{-5}$ tail. That argument concerns the spatial profile. The isolated diagonal
    one-point marginal at $\alpha=5$ is stated there as open.
  - **Fifth moment of the fluctuations.** For Pareto(5.25), $\mathbb E[((T_n-ng)/n^{1/3})_+^5]\ge c n^{1/12}$, while weak Tracy-Widom
    convergence remains possible.
  - The numerics above are consistent with both. The flat $G_n$ at $s^{-5}$ is the mechanism behind the first.
- Gueudré et al. (arXiv:1411.1242v1) state the criterion as divergence of the fifth moment (abstract, Introduction, Conclusion). Their transfer-matrix
  estimates at $\mu=5$ are $\theta=0.36\pm0.03$, $\zeta=0.69\pm0.04$ (Table II). They do not consider log-corrected tails.
  The plog family separates the two criteria. The evidence here (Section 3, item 5 of the Summary) favors $s^5\bar F(s)\to0$.
- Random matrices have an exact analogue. Lee and Yin show that the largest eigenvalue of a Wigner matrix has a Tracy-Widom limit if and only if
  $\lim_{s\to\infty}s^4\mathbb P(|x_{12}|\ge s)=0$. Both directions are in one theorem
  ([Lee and Yin, Duke Math. J. 163 (2014) 117-173](https://arxiv.org/abs/1206.2251), arXiv v2, Theorem 1.2, condition (1.4)).
  - In the matrix case, $N^2$ entries compete at the edge threshold $\sqrt N$.
  - In LPP, about $n^{5/3}$ sites compete at the threshold $n^{1/3}$; the exponent 5 here plays the role of 4 there (heuristic).

## 8. Limits, open points, pending runs

Limits:
- Numerics cannot exclude a failure that sets in only at sizes beyond $n=32768$. Near $\alpha=5^+$ the deviations decay like $n^{-(\alpha-5)/3}$, which is slow.
- The step from "$G_n\not\to0$" to "no Tracy-Widom one-point limit" is not proved for the diagonal marginal. Section 5 states it conditionally.
- For Pareto laws, $C_n$ has not settled (Section 3).

Pending runs:
- **Round 2 on suna (finished 2026-12-05):** $n=16384$ (4096 samples) and $32768$ (1024 samples) for exp, Pareto(4.5), (5.25), (6), lognormal(1) and plog0, plus 3072 more samples at $n=8192$.
  All 228 jobs exited normally. The statistics are in `data/p2p/analysis.txt` and `data/p2p/p2p_summary.json`.
- **Round 2 on work-comp:** $L=65536$ rings for lognormal $\sigma=1$ and $0.8$, and for Pareto(4.5), (5.5) and (6), from flat and rough starts.
  Finished on 2026-12-05 after 25 hours; the results are in Section 6, and the per-ring metadata in `data/r2/`.
- **Pareto(5) ladder, local (finished):** $n=256$ to $8192$ with $131072$, $65536$, $32768$, $16384$, $8192$, $4096$ samples.
  Seeds are $99\,000\,000+10\,007\,n+c$ for chunk $c$; caps are those of Section "Models". The summary is `data/p2p/p2p_summary_pareto5.json`.

Predictions, recorded before the data:

| law | $G_{8192}$ measured | $n=16384$ | $n=32768$ | basis |
|---|---|---|---|---|
| plog0 ($s^{-5}$) | 0.273(19) | 0.28 to 0.30 | 0.28 to 0.30 | $\Pi_n$ times $C_n$, held fixed or from the Exp-bulk fit |
| Pareto(4.5) | 2.111(39) | 2.30 to 2.51 | 2.48 to 2.94 | $\Pi_n$ times $C_n$, held fixed (upper) or continuing as $n^{-0.123}$ (lower) |
| Pareto(5.25) | 0.569(14) | 0.54 to 0.58 | 0.50 to 0.59 | same |
| Pareto(6) | 0.176(7) | 0.143 to 0.156 | 0.115 to 0.136 | same |
| lognormal(1) | 9.75(16) | at most 9.84 | at most 9.44 | $\Pi_n$ peaks at $n\approx1.3\cdot10^4$ and $C_n$ falls |

For Pareto(5), $\Pi_n=0.50$, $0.61$, $0.71$, $0.82$, $0.91$, $1.00$ for $n=256$ to $8192$. It rises to $(2\sigma_w)^{-4}/4=1.44$ as the cap's $n^{1/3}$ part takes over.
With the common Pareto $C_n$, the prediction is $G_n\approx0.65$, $0.72$, $0.78$, $0.82$, $0.85$, $0.87$, within about 5 percent.
**Outcome:** the measured values are $0.651(2)$, $0.720(3)$, $0.780(4)$, $0.817(5)$, $0.854(7)$, $0.887(10)$, all within $2.5$ percent of the prediction.

**Outcome at $n=32768$** (1024 samples each, fetched before round 2 finished): plog0 $0.299(21)$, Pareto(4.5) $2.562(42)$,
Pareto(5.25) $0.545(17)$, Pareto(6) $0.125(5)$, lognormal(1) $7.91(13)$. All five are inside their recorded ranges.
The lognormal(1) gain has peaked: $10.30(6)$ at $n=2048$, then $10.12$, $9.70$, $9.10$, $7.91$.

**Outcome at $n=16384$** (4096 samples each): plog0 $0.294(10)$, Pareto(4.5) $2.346(20)$, Pareto(5.25) $0.547(8)$, Pareto(6) $0.149(3)$, lognormal(1) $9.10(8)$.
All five are inside their recorded ranges. With 4096 samples, the $n=8192$ values are $0.296(10)$, $2.117(19)$, $0.571(8)$, $0.174(4)$ and $9.70(8)$.

## Reproduction

- Point-to-point jobs: `p2p_jobs.py`, `ptail_jobs.py` (runs a and b), run with `run_jobs.py`. The Pareto(5) ladder is listed in Section 8.
- Analysis:
  - `p2p_analyze.py DATADIR FIGDIR` (statistics, `p2p_summary.json`);
  - `clipgain.py DIRS` (gains);
  - `gain_collapse.py FIGDIR DIRS` (fig13);
  - `threshold_figure.py FIGDIR --p2p DIRS --summary JSONS --ring data` (fig12);
  - `collapse.py JSONS FIGDIR` (fig11);
  - `onepoint_tail.py LAWS DIRS` (one-point right tail and take-up fraction, Section 5).
- Rings: `mk_ring_r2.py`, `heff_scan.py`, `octave_figure.py` (fig10).
- The raw point-to-point data (about 1.6 GB) are in the session scratchpad and on suna under `~/lpp-planar/data`; summaries are in `data/p2p/`.
