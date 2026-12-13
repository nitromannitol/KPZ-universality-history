# Absolute localization at the characteristic from one spatial quantile

Take the laws and stationary fields of [263](../263-median-origin/proof.md). As there, $\mathcal I_j^d(t)$ is the set of all maximizing input stations on cut zero at slope $d$ for station $j$ on cut $t$. Use $v(d)=-b'(d)$ and $m(d,h)=v(d-h)-v(d+h)$. Fix $d$, $0<h\le1$ and $t\ge1$ integer. In this result $c_t(e)$ is the lower median of minus the smallest winning input at station zero.

**Theorem.** There are numerical constants $\epsilon_*>0,C<\infty$ with the following property. Fix $0\le\beta<1$ and $B\ge1$. Suppose on the band $[d-h,d+h]$ that
$$
     \mathbb P\{|Z_k^e|> B k^\beta\}\le\epsilon_*
            \qquad(k\ge1),\qquad Z_k^e=H_k^e(0)-H_0^e(0)-ek .    \tag{AC1}
$$
Then with a constant $C_\beta$ depending only on $\beta$ and the numerical constants,
$$
 \begin{split}
       |c_t(d)-t v(d)|&\le C_\beta
                   \left((B/h)^{1/(1-\beta)}+t m(d,h)\right),\\
  \mathbb P\!\left\{\max_{i\in\mathcal I_j^d(t)}|i-j+tv(d)|
           > C_\beta\left((B/h)^{1/(1-\beta)}+t m(d,h)\right)\right\}
                                     &\le 1/20 .                 \tag{AC2}
 \end{split}
$$
For a tail without a fixed probability cost, add $96R$ to the first radius in (AC2) and then the error is bounded by $C\delta$ of 263 at length $R$ and slope step $h/2$, for **any** integer $R\ge1$. In particular under just the local bound $\mathbb P(|Z_k^e|>u)\le B^2 k/u^2$ on the band,
$$
   \mathbb P\left\{\max_{i\in\mathcal I_j^d(t)}|i-j+tv(d)|>R\right\}
                      \le\frac{C}{R}\left(\frac{B^2}{h^2}+t m(d,h)\right)
                                         \qquad(R>0).           \tag{AC3}
$$
The center in these estimates is the actual limiting direction. At $\beta=1/2$ the bound has the width $h^{-2}+t m(d,h)$ for bounded $B$. There is no logarithmic cost or doubling assumption.

The hypothesis for some $\beta<1$ is unconditional locally by [158](../158-stationary-power/proof.md). The square root case of (AC1) remains open for the general weight law.

## 1. Deterministic median comparisons

If two slopes satisfy $a<b_*$, couple them on the common weights. The difference of their input profiles, higher minus lower, is nondecreasing in station by [117](../117-limits/proof.md). Thus the smallest maximizing input for $a$ is at most that for $b_*$. Otherwise the two optimality inequalities force equality and the smaller station is also a winner at $a$. Consequently $c_t$ is nonincreasing, in particular Borel measurable. For fixed $e$,
$$
                         \lim_{t\to\infty} c_t(e)/t=v(e).       \tag{AC4}
$$
Indeed each maximizing ancestry can be continued to a recovering path in the whole stationary field. The stationary shape estimate in 117 and strict concavity in [149](../149-strict/proof.md) force all the displacements divided by $t$ to converge to $v(e)$, in probability for the experiments with varying cuts by stationarity. More explicitly translate the terminal to time zero and use the common full stationary field for all depths. At every recovering endpoint the ordinary and stationary shapes agree up to $o(t)$ simultaneously by (U4) and the ordinary shape test. This excludes every closed fraction set separated from $v(e)$. It also forces convergence of the medians.

Take $e\in[d-h/2,d+h/2]$ and $0<\rho\le h/4$. There is an integer
$$
       r_s=\left\lceil C'_\beta
                      \left((B/\rho)^{1/(1-\beta)}
                                   +s m(e,2\rho)\right)\right\rceil
$$
for each integer $s\ge1$ such that
$$
  \mathbb P\left\{\max_{i\in\mathcal I_j^e(s)}
                   |i-j+c_s(e)|>r_s\right\}\le1/20 .            \tag{AC5}
$$
In fact in (MC2) take $R$ the ceiling of the larger of
$(B/(\epsilon_*\rho))^{1/(1-\beta)}$ and $s m(e,2\rho)/\epsilon_*$. The spatial hypothesis covers all five labels. Use (MC1) and choose $\epsilon_*$ small enough that its numerical constant times $2\epsilon_*$ is at most $1/20$. The displayed radius absorbs $96R$.

We show
$$
               |c_{2s}(e)-2c_s(e)|\le 2r_s+r_{2s}.             \tag{AC6}
$$
Use a common stationary array of duration $2s$, with the same $\rho$ for both durations. Consider output zero at time $2s$. By (AC5) the smallest winning input at the middle cut is in the interval of integer stations $[-c_s(e)-r_s,-c_s(e)+r_s]$ except with probability $1/20$. Apply (AC5) also at the two deterministic ends of this interval as outputs of the first half-slab. The smallest winning input is nondecreasing in the output station, by intersecting paths and interchanging their tails. Thus the first-half smallest input for the selected middle station lies in $[-2c_s(e)-2r_s,-2c_s(e)+2r_s]$. Concatenation produces a winner for the full duration. By a fourth use of (AC5), now with duration $2s$, that winner is within $r_{2s}$ of $-c_{2s}(e)$. The tests succeed jointly with positive probability by a union bound. Both centers are deterministic, proving (AC6). No independence of the intermediate selection and the earlier slab is used.

## 2. Summation in a band before returning to the label

Let $p=1/(1-\beta)$, $s_l=2^l t$ and $\rho_l=(h/4)2^{-l/(2p)}$. Divide (AC6) at $s_l,\rho_l$ by $2s_l$. This gives
$$
       \left|\frac{c_{s_{l+1}}(e)}{s_{l+1}}
                         -\frac{c_{s_l}(e)}{s_l}\right|
            \le C_\beta\left(
                \frac{(B/h)^p}{t}2^{-l/2}+m(e,2\rho_l)\right).
$$
At a single label we do not know the summability of the last term. On either interval $J=[d-h/2,d]$ or $J=[d,d+h/2]$ the measure $-dv$ of each tested interval is taken within $[d-h,d+h]$. By integration in $e$ first, each point of that band is counted over a set of length at most $4\rho_l$. Thus
$$
            |J|^{-1}\int_J m(e,2\rho_l)\,de
                        \le 8(\rho_l/h)m(d,h).
$$
Sum the differences and use (AC4), or apply Fatou to the finite telescopes, to get
$$
     |J|^{-1}\int_J |c_t(e)/t-v(e)|\,de
             \le C_\beta((B/h)^p/t+m(d,h)).
$$
The average of $c_t(e)$ on the left interval bounds $c_t(d)$ from above and that on the right bounds it from below, by monotonicity including the endpoint. Each average of $v$ differs from $v(d)$ by at most $m(d,h)$. This proves the first estimate in (AC2). The second follows by (AC5) with $\rho=h/4$, increasing the constant. The added-radius assertion follows by (MC1) with step $h/2$ and the triangle inequality.

Finally the weak second-moment estimate supplies (AC1) with $B$ enlarged by the numerical factor $\epsilon_*^{-1/2}$ and $\beta=1/2$. For radii above a sufficiently large numerical multiple of $B^2/h^2+t m(d,h)$, use (MC3) with step $h/2$ and length $\lfloor R/192\rfloor$, after paying the median shift. At smaller radii take probability one. This proves (AC3). $\square$
