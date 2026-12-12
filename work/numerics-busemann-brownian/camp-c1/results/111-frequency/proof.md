# Frequency of usable price brackets

## 1. Statement

Take the two experiments, bounded laws and compact slope intervals off zero in [107](../107-age/proof.md), the progression in [108](../108-slacks/proof.md) and exact-shear reports and tests of [110](../110-tests/proof.md). Thus $N=\lfloor\log_2 n\rfloor$, $n\le k\le n^2$, $W_{t_*}=k$, and the level durations decrease from within a fixed factor of $t_* n^{-\chi}$ to within a fixed factor of $n^\zeta$, with step $L$ in dyadic exponents. We allow an arbitrary fixed residue in the progression. Write $m$ for its length, $cN\le m\le C N$ with constants independent of sufficiently small $\chi,\zeta$. Use the raw gap $g_i$ and the depth $y_i$ of (S9), capped at $aN$, and call a level passing when it passes the combined tests in 110 (with its ordinary visibility requirement needed only for ordinary outcomes).

**Theorem 1.** Fix $0<\zeta<1/4$ and a sufficiently small $0<a\le c'\zeta$ as in 108 and 110. For every $\eta>0$ choose $\chi>0$ sufficiently small and the geometric tests suitably. Then there are constants $C,Y<\infty$ and $\alpha>0$ giving the following assertions for large $n$.
* In either experiment, up to probability or mass $C n^{-\alpha}$, at most $\eta N$ levels fail and at every passing level $y_i<aN$. In particular every passing level has $g_i>A_i e^{-aN}$.
* In the ordinary experiment, up to probability $C n^{-\alpha}$, at all but $\eta N$ levels the tests pass and
$$
                                 g_i\ge A_i e^{-Y}. \tag{F1}
$$

The errors include all omitted cells. The constants and power can depend on the fixed parameters and need not remain bounded away from their degenerate values as $\zeta$ or $\eta$ decrease. The conclusion about $g_i$ itself uses only the **time cells** and the two selected paths. This will allow the use of an aligned spatial grid in a smaller band, after proving (F1) with the exact shear.

The proof uses two different upper bounds. The single-jump argument for both measures uses (U3) of 110 on passing realizations. Multiplication of several jump bounds uses (U4) only in the ordinary law. The order of the parameters is important since the constant in (S10) of 108 can be arbitrarily large relative to the prescribed loss fraction.

## 2. The first passing index

We will use a small loss allowance $\delta N$ with $\delta<\eta/4$ chosen below. We may take $\eta$ small compared with $m/N$, reducing it as necessary. When there are at most $\delta N$ failures, write
$$
                    i_1<\cdots<i_J
$$
for the passing indices. We have $i_1\le1+\delta N$. There are at most $\exp[C_1(\chi+\delta)N+C_2]$ possible cells of any level $j+1$ with $j\le1+\delta N$ among the retained descendants. Indeed by (N2) the time range at the first level has length at most $C t_* n^{\chi/4}$ and the range in $j-vt$ (using $j$ here as station) has length at most $C k n^\chi$. The two cell lengths are comparable to $t_* n^{-\chi}$ and at least $c k n^{-\chi}$ respectively, by the chosen progression and (G2). Descendant counts cost at most $\exp(C_{\rm grid}(1+\delta N))$ by (U1). The constant $C_1$ is independent of the loss and all choices of later tests.

Fix a small $\beta>0$ below $a/4$, to be further bounded in §5. If $y_{i_1}\ge\beta N$, (U2) and (U3) at this passing index bound the mass or probability per cell of its next level by $C e^{-\beta N}$ upon summing the finite choices of label $d$ and the possible integer depths $b\ge\beta N-1$. This integration is against the exterior probability law for each such cell. Choose $\chi,\delta$ with $C_1(\chi+\delta)<\beta/4$. The sum over the possible first indices and cells still gives an inverse power. We may therefore work with
$$
                      y_{i_1}<\beta N. \tag{F2}
$$
Also restrict to the event of (S10) and at most $\delta N$ failures. These two exceptions cost any prescribed power within the retained range. By 107 the omitted range costs some power in both laws. In the sequel let $C_*$ be the constant in (S10), fixed **after** these choices. For $1\le h<J$ write $d_h=i_{h+1}-i_h$; then $\sum_h(d_h-1)\le\delta N$. To avoid confusion we use $d$ only as a list label inside an interval $I_i$ and use $d_h$ only for this length.

## 3. Reaching the cap

For any fixed $i<j$ consider a passing pair with labels
$$
                   b=\lfloor y_i\rfloor,\qquad b'=\lfloor y_j\rfloor\ge1,
                         \qquad y_i<aN .
$$
The mass or probability of this event is bounded by
$$
              C_\epsilon\exp\big((1+\epsilon)b-b'
                                     + C_{\rm grid}(j-i)\big). \tag{F3}
$$
In fact, by (U5) the report at $i$ must have ordinary density at least $c_\epsilon e^{-(1+\epsilon)(b+1)}$, using the entire real line. At $j+1$ condition only on the exterior and use (U2)–(U3) summed over the bounded number of labels for the interval center. Extending from $i$ to $j+1$ by (U1) costs at most $\exp(C_{\rm grid}(j+1-i))$. On integrating over the reports at $i$ without their density, insert the stated lower bound in the form that the indicator of these reports is at most their ordinary density times $c_\epsilon^{-1}e^{(1+\epsilon)(b+1)}$. The integral of the ordinary density is at most one. This proves (F3) for both experiments. In particular we need no bound on the density of the displaced experiment from below.


Suppose the cap is reached, and use the block of transitions from the last depth below $aN/2$ before the first hit, through that hit. Such an initial depth exists by (F2). The positive jumps of depth in this block have sum at least $aN/2$. Each such jump is a change in (S10), since at an unchanged gap the depth cannot increase. There are at most $R=1+\lceil 2C_*/a\rceil$ of these jumps by their end depths, and their total length $\sum d_h$ is at most $\delta N+R$. Require $C_{\rm grid}\delta<a/16$ in the initial choices, and choose $\epsilon>0$ now so that $\epsilon C_*<a/16$. Summing
$$
    \lfloor y_{i_{h+1}}\rfloor-(1+\epsilon)\lfloor y_{i_h}\rfloor
                           - C_{\rm grid}d_h
$$
over the positive jumps in the block gives at least $aN/4$ for large $n$. Thus at least one pair has excess at least $aN/(4R)$. By (F3) and a union over the at most polynomially many choices in $N$ of its two indices and two integer labels, this costs an inverse power of $n$. This proves the first assertion of Theorem 1. The smallness needed on $\delta$ here is independent of $R$, because the **total** cost of skipped levels was used before selecting the pair.

## 4. A collection of large jumps in the ordinary law

We work only with ordinary realizations satisfying the restrictions established so far, in particular (S10) and no hit of the cap at any passing level. Call a jump large if
$$
                        y_{i_{h+1}}-y_{i_h}>K
$$
for a constant $K\ge3$ to be fixed later. Let $l$ be the lag from (U4). Consider a list of such jumps with start and end indices $u_s=i_{h_s}, v_s=i_{h_s+1}$, in increasing order for $1\le s\le r$, satisfying
$$
                      u_{s+1}\ge v_s+l .
$$
Prescribe the list of pairs, the two integer depth labels $b_s,b'_s$ of the ends of each jump and the choice of interval label in (U2) at each $v_s$. Abbreviate the interval there by $I_s$, determined at $v_s+1$. We claim an upper bound on the probability of this prescription (including the validity of each chosen label in (U2)) of
$$
               \prod_{s=1}^r C_\epsilon
      \exp\big((1+\epsilon)b_s-(1-\epsilon)b'_s
                              +C_{\rm grid}(v_s-u_s)\big) .
 \tag{F4}
$$
Only the listed pairs need to be recorded.

For the proof put $4I_0=\mathbb R$. A necessary condition at $u_s$ is
$$
 B_s=\{a(h_{u_s};4I_{s-1})\ge c_\epsilon e^{-(1+\epsilon)(b_s+1)}\} .
$$
Indeed the old $Z$ lies in $I_{s-1}$ for $s>1$, and by absence of the cap and monotonicity
$$
           A_{u_s}e^{-y_{u_s}}=\min(A_{u_s},g_{u_s})
                              \le A_{v_{s-1}}e^{-b'_{s-1}} .
$$
So the whole interval of (U5) lies inside $4I_{s-1}$. For $s=1$ this is automatic. Each $B_s$ is visible at $u_s$.

Let $P_s$ be the probability off the flag of the events $B_q,\mathcal U_{v_q}$ for $1\le q\le s$, together with the **single** constraint $Z\in4I_s$. Set $P_0$ equal to the probability off the flag. The desired event is included in that of $P_r$. To estimate $P_s$, all earlier events $B_q,\mathcal U_{v_q}$, $q<s$, are visible at $u_s$. Extend from this report to $v_s+1$ using (U1), and bound the integral inside at $v_s+1$ by (U4) for the last interval and last upper test. The bound for the extension, per report at $u_s$, is at most
$$
           C_\epsilon \exp\big(-(1-\epsilon)b'_s
                              +C_{\rm grid}(v_s-u_s)\big)
$$
where one step of the grid cost is in $C_\epsilon$. In the remaining integral over the exteriors at $u_s$ and their cell count, bound
$$
               {\bf1}_{B_s}\le c_\epsilon^{-1}
                        e^{(1+\epsilon)(b_s+1)} a(h_{u_s};4I_{s-1}).
$$
With this ordinary density the integral over the earlier visible constraints is precisely $P_{s-1}$. This proves the induction for (F4). The procedure requires neither independence of the jumps nor knowledge of the actual $Z$ at an intermediate report.

Separate the large jumps into $l+1$ classes by their **order among the large jumps** modulo $l+1$. For two consecutive jumps in a class there are at least $l$ intervening transitions, giving the separation needed above. For any $\tau>0$ and sufficiently large fixed $K$, except on probability at most $C n^{-\alpha'}$ for some $\alpha'>0$, each class satisfies
$$
              \sum_s\big(y_{v_s}-y_{u_s}-C_{\rm grid}(v_s-u_s)\big)
                                 \le\tau N. \tag{F5}
$$
Indeed $r\le C_*N/K$ and $\sum_s (b_s+b'_s)\le C_*N$ by (S10). If (F5) fails, (F4) is bounded by
$$
               \exp\big(-\tau N+\epsilon C_*N+(1+\log C_\epsilon)r\big)
$$
with $C_\epsilon\ge1$. Take $\epsilon C_*<\tau/4$. The ordered lists of $2r$ indices number at most $\binom{m}{2r}$, the nonnegative integer depth labels at most $\binom{\lfloor C_*N\rfloor+2r}{2r}$, and the additional labels at most $C^r$ for a fixed $C$. For $r\le C_*N/K$ the logarithm of their product is bounded by $o_K(1)N$ uniformly in $n$, by $\binom{M}{j}\le(eM/j)^j$ for $j>0$. Taking $K$ large makes this logarithm and $(1+\log C_\epsilon)r$ together less than $\tau N/2$. Sum over $r$ and the fixed number of classes to prove (F5).

Summing (F5) gives
$$
       \sum_{\rm large}(y_{i_{h+1}}-y_{i_h})
         \le \big((l+1)\tau+C_{\rm grid}(\delta+C_*/K)\big)N . \tag{F6}
$$
The skipped levels in this estimate are paid only once in total, even if the lag is large.

## 5. Counting the levels with small raw gap

Take a fixed $Y_0>1$ and telescope $(y_{i_h}-Y_0)^+$ along the passing levels. At an unchanged gap with starting depth $\ge Y_0+c_0$ the potential decreases by at least $c_0$ by (S8), since the cap is absent. At changes with positive potential increment at most $K$ in depth, the final depth exceeds $Y_0$, so their total positive contribution is at most $KC_* N/Y_0$ by (S10). Use (F6) on the other positive increments. By (F2), the number of indices with unchanged gap to the next passing level and depth at least $Y_0+c_0$ is at most
$$
     c_0^{-1}\big(\beta+(l+1)\tau+C_{\rm grid}(\delta+C_*/K)
                                      +KC_*/Y_0\big) N .
$$
At changes whose starting depth exceeds $Y_0$ there are at most $C_* N/Y_0$ indices. Add the final passing level and the $\delta N$ failures.

Choose first $\beta>0$ small relative to $c_0\eta$ and $a$, then $\chi,\delta>0$ small enough for §§2–3 and so that the total terms involving $\beta,\delta$ in this last count are below $\eta N/4$. Take the tests for that loss and the constant of (S10). Choose $\tau$ small after $l$, the exponent losses as in §§3–4, $K$ sufficiently large, then $Y_0$ sufficiently large, making the count below $\eta N$ for large $n$. With $Y=Y_0+c_0$ and the minimum of the finitely many positive exponents, (F1) follows. This proves Theorem 1.
