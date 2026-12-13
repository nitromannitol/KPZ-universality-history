# A power improvement of the lower spread under one spatial moment

Assume (UM1) on an open set of slopes for the real i.i.d. law of [117](../117-limits/proof.md) with $\mathbb E|\omega|^r<\infty$, $r>5$, and subcritical top mass. Use the notation and compact uniformity of [161](../161-conditional-motion/proof.md), so $A_T=A_T(d)$, $W_T=A_T^2$ satisfy
$$
 T m(d,1/A_T)=W_T,\qquad
          c(T/h)^\xi\le W_T/W_h\le C(T/h)^{1-\xi}
                        \quad (T\ge h)
                                                               \tag{OS1}
$$
for large scales by [139](../139-one-moment/proof.md). Recall that (UM1) assumes a locally uniform bound $\|H_k^d-H_0^d-kd\|_{p_0}\le C\sqrt k$ at some order $p_0>2$. Constants in this proof are local on the open set, allowing a compact enlargement on which the preceding estimates hold.

**Theorem.** With $R_T=A_T^4/T$, for some $\eta>0$ and all large $T\ge h$,
$$
             R_h/R_T\le C(h/T)^\eta.                          \tag{OS2}
$$
In particular, for some $\delta>0$, uniformly at small $u>0$,
$$
             m(d,u)\ge c u^{2-\delta}.                        \tag{OS3}
$$
Thus given (UM1), a finite **sixth** absolute moment suffices for all the conclusions of [204](../204-conditional-brownian/proof.md) and [205](../205-local-drift/proof.md) locally on the open set, including all its labels. The same implication on a given compact holds when $r>6-\delta$ with $\delta$ from (OS3) on a compact neighborhood. We do not have a uniform size of $\delta$ over the class.

The argument sums orthogonal tests in the ordinary independent weights. Each test uses a sequence of positive-score events in a narrow strip over the central half of a time block. We subtract the projection onto each separate short interval. The sum of these projections has a smaller covariance bound than the original gain when $R_h$ is comparable to $R_T$. The remaining tests at sufficiently separated scales are orthogonal.

## 1. Geometry of a typical maximizing path in many time blocks

Take dyadic integers $T\ge t$ and write $M=T/t$. Work in the moving spatial coordinate $y=i-vs$ at time $s$, with $v=v(d)$. Use ordinary passage from station zero to the nearest station to $vT$ in $T$ steps, counting arrivals. Denote the best centered score by $G$, subtracting the plane $d\Delta i+b(d)T$. Then
$$
                         \|G\|_2\le C A_T                     \tag{OS4}
$$
by the kernel bound in part 2 of 161. Choose a maximizing path by any fixed rule. Partition time into $M$ consecutive blocks of duration $t$, and use integer bin indices $b_j=\lfloor y(jt)/W_t\rfloor$ at their ends, $b_0=0$.

We verify the following property uniformly for $M\ge M_0$, $t\ge t_0$, with constants independent of the number of shorter intervals to be chosen later. There are fixed $B,D,E<\infty$ such that with probability at least $1/2$ the path has the following properties.

* All bin indices satisfy $|b_j|\le B W_T/W_t+2$.
* At least $M/2$ blocks have all three properties below. Write $b=b_{j-1}$ for the block in question.
  1. Both endpoints within the block are at transverse distance at most $D W_t$ from $b W_t$.
  2. The block piece of the path has centered score at most $D A_t$.
  3. On each of the first and last quarters of the block, every pair of stations on the extreme cuts of the quarter within transverse distance $(D+2)W_t$ of $b W_t$ has an ordinary connection scoring at least $-E A_t$ after plane subtraction.

For the first property use (PP2) of [145](../145-power-passage/proof.md) and (OS4) to bound the diameter of the path in units $W_T$ with high probability. Fix $B$ large. For the second property start from (GT2) of [164](../164-grid-travel/proof.md) at the $M$ blocks. Its hypotheses hold with probability tending uniformly to one as $M_0$ grows by (OS4), since the required lower bound on $G$ is $-M^{\xi/8} A_T$. Thus, outside probability as small as desired,
$$
         \sum_{j=1}^M\big(|b_j-b_{j-1}|+R_d(\pi_j)^+/A_t\big)
                          \le C_1 M .                         \tag{OS5}
$$
Here $R_d(\pi_j)$ is the centered score of piece $j$. The bin convention in 164 can be taken as this one (an additive constant per step can also be absorbed). Choose $D$ large compared with $C_1$ to ensure 1 and 2 together in at least $3M/4$ blocks.

For 3 the failure probability at a fixed block and fixed bin can be made at most $\epsilon_0$ by taking $E$ large and then $t_0$ large. Indeed by (OS1) the width is fixed in units of $W_{t/4}$, so use the absolute kernel estimate of 161 at duration $t/4$. For a deterministic bin list the tests in different blocks are independent, as they use disjoint arriving layers. The number of possible lists with $b_0=0$ satisfying the variation bound of (OS5) is at most $C_2^M$. For instance sum $\exp(C_1 M-\sum_j|b_j-b_{j-1}|)$ over all lists. Thus the probability of some such list with more than $M/4$ failed tests is at most $C_2^M 2^M\epsilon_0^{M/4}$. Fix $\epsilon_0$ sufficiently small and $M_0$ sufficiently large. This proves the asserted property, also for the selected path.

## 2. The gain from a thin strip

Choose a large dyadic integer $N$. Subdivide the middle half of each $t$ block into $N$ consecutive intervals of duration
$$
                         h=t/(2N) .
$$
Only use $h\ge h_0$ for a fixed sufficiently large integer $h_0$. For every block $j$ and every integer $b$ with $|b|\le B W_T/W_t+2$, consider the center $b W_t$ in the moving frame. For each short interval $r'=1,\ldots,N$ test for a path between the nearest stations to this center at its two cuts with centered score at least $A_h$, confined within $C_* W_h$ of this center. Denote this increasing event by $E_{j,b,r'}$ and its probability by $p_{j,b,r'}$. By [163](../163-positive-scores/proof.md) at fixed parameters $L=F=1$, $C_*$ and $h_0$ can be chosen to ensure $p_{j,b,r'}\ge p_*>0$ independently of $N$. Use the same rounding at each shared cut. By (OS1), for $N$ sufficiently large the strips at different $b$ in the same block are disjoint, since $W_t/W_h\ge c(2N)^\xi$. The tests for different triples are thus independent.

Write $U_{j,b,r'}=\mathbf1_{E_{j,b,r'}}/p_{j,b,r'}$ and
$$
            D_{j,b}=\prod_{r'=1}^N U_{j,b,r'},\qquad
                         L_t=\sum_{j,b}(D_{j,b}-1).
$$
We claim, with a numerical $c_0>0$ independent of large $N$,
$$
                        \mathbb E[G L_t]\ge c_0 M N A_h .    \tag{OS6}
$$

For each $(j,b)$ condition on the exterior of its strip in the central half-block. On $D_{j,b}>0$ the score $G$ is bounded below by a value $g_*$ fixed by the exterior, obtained by taking the best prefix to the prescribed nearest station at the first cut of the central half, then the bonus $N A_h$, then the best suffix from the corresponding station at the end of that half. All scores are centered. Prefix and suffix include only their arriving layers. Ignore the test if one of the two segments is infeasible, using $g_*=-\infty$. Conditional on the exterior, $D_{j,b}$ has mean one, and
$$
               \mathbb E[(D_{j,b}-1)G\mid\text{exterior}]
                            \ge\mathbb E[(g_*-G)^+\mid\text{exterior}].
                                                               \tag{OS7}
$$
Indeed if finite, write $G=g_*+(G-g_*)^+-(g_*-G)^+$. The second term is increasing and has nonnegative covariance with $D_{j,b}$ by the product correlation inequality. This inequality follows by conditioning one variable at a time from the elementary independent-copy inequality for two increasing functions of one real variable. The third term vanishes when multiplied by $D_{j,b}$. In the infeasible case just use the nonnegative covariance of $G$ and $D_{j,b}$. This avoids any assumption about the originally selected path conditional on a rare event.

On the event of §1 and in each of its at least $M/2$ good blocks choose $b=b_{j-1}$. For that choice, the original maximizing path up to and after the entire block, together with the two quarter connections, gives
$$
                     g_*-G\ge N A_h-(2E+D) A_t .
$$
By (OS1), $N A_h/A_t\ge c N^{(1+\xi)/2}$. Increase $N$ to put the right side at least $N A_h/2$. Sum (OS7) over all tests and use the probability $1/2$ from §1. This proves (OS6), for example with $c_0=1/8$.

## 3. Removing single-interval contributions

Put
$$
       J_t=\sum_{j,b,r'}(U_{j,b,r'}-1),\qquad
                         Q_t=L_t-J_t .
$$
The number of pairs $(j,b)$ is at most $C M W_T/W_t$. By independence and the lower probabilities,
$$
      \|J_t\|_2\le C\sqrt{N M W_T/W_t},\qquad
      \|Q_t\|_2\le C_N\sqrt{M W_T/W_t}.                        \tag{OS8}
$$
The constant for $J_t$ is independent of $N$. The bound for $Q_t$ follows for example by $\mathbb E D_{j,b}^2\le p_*^{-N}$ and the triangle inequality with the first bound. Thus
$$
   \frac{|\mathbb E[GJ_t]|}{M N A_h}
       \le C \frac{A_T}{A_h}\sqrt{\frac{W_T}{M N W_t}}
       = C\sqrt{2R_T/R_h}\sqrt{W_h/W_t}.                      \tag{OS9}
$$
Here $M N=T/(2h)$ and $W=A^2$ at every scale. Increase $N$ again, still dyadic, so the right side is at most $c_0/2$ whenever $R_h\ge R_T/2$. This fixes $N$ independently of $h,t,T$ and the label.

For dyadic scales with $t'<t$ and $t'\le t/(2N)$, $Q_{t'}$ and $Q_t$ are orthogonal. In fact fix one summand
$$
           D_{j,b}-1-\sum_{r'=1}^N (U_{j,b,r'}-1)
$$
of $Q_t$. Its conditional expectation given **all** the weights on any one of the $N$ short time intervals is zero, since the other factors have mean one and are independent. It also has zero mean and is independent of weights on disjoint layers. A summand of $Q_{t'}$ depends on layers within a single $t'$ block. Each such block lies inside one $h$ block of the dyadic grid, and the $N$ short intervals used by the coarse summand are whole $h$ blocks. This gives the orthogonality term by term.

## 4. Counting scales and obtaining a power

First, (OS6), (OS4) and (OS8) with $N$ fixed imply
$$
              R_h\le C_3 R_T                                     \tag{OS10}
$$
for all the scales tested. Indeed $M N A_h/(A_T\sqrt{M W_T/W_t})=
\sqrt{N/2}\sqrt{R_h/R_T}\sqrt{W_t/W_h}$. Increase the dyadic lower threshold for $h$ if needed, so $t\ge t_0$. For the remaining large dyadic $h\le T$ with $M<M_0$ or $t>T$, the ratio $T/h$ is bounded by a fixed constant, so (OS10) holds by (OS1) with a larger $C_3$.

When $h$ is tested and $R_h\ge R_T/2$, (OS6) and (OS9) give $\mathbb E[G Q_t]\ge (c_0/2) M N A_h$. Consequently
$$
            \frac{\mathbb E[G Q_t]^2}{\mathbb E Q_t^2}
                                       \ge c_N A_T^2             \tag{OS11}
$$
with $c_N>0$ by (OS8) and the preceding calculation. The denominator is then positive. Partition the dyadic exponents of $h$ by residues modulo $\log_2(2N)$. Within each class the tests in (OS11) are orthogonal by §3. Bessel's inequality and (OS4) bound the number of such scales by a constant independent of $T$ and $d$. Including the boundedly many scales omitted at the upper end, there is a fixed integer $J$ such that among all dyadic $h\le T$ above our lower threshold, at most $J$ satisfy $R_h\ge R_T/2$.

It follows that (OS2) holds on these dyadic scales. Start at $T$ and, as long as there are at least $J+1$ dyadic steps down to the requested $h$, choose a smaller scale among the next $J+1$ where $R$ is less than half the current value, using the count with the current scale as upper endpoint. Each such step costs at most $J+1$ dyadic exponents. Terminate within $J$ exponents of $h$ and use (OS10). This gives (OS2) with $\eta=1/(J+1)$ or any smaller positive number. Rounding to dyadic scales costs only fixed factors by (OS1), including for the real times corresponding to a prescribed $A_T$.

Fix the lower endpoint of (OS2). The compact uniform bounds at that scale give $R_T\ge c T^\eta$. At $A_T=1/u$, $T=A_T^2/m(d,u)$ and $R_T=A_T^2 m(d,u)$. Hence
$$
            m(d,u)\ge c u^{2(1-\eta)/(1+\eta)} .
$$
Decreasing $\eta$ to be less than $1/3$ yields (OS3) with $0<\delta=4\eta/(1+\eta)<1$. If $r>6-\delta$ then $r-4>2-\delta$, so (OS3) verifies the spread hypothesis in (CB1) of 204. This proves the theorem, including the application of 205. $\square$
