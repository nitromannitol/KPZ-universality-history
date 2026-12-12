# A finite estimate for the decrease of relative widths

Use i.i.d. uniform weights, a fixed compact label interval, and $A_m,w_m,j_m,b_m$ as in [the width proof](width.md). Write $r_m=w_m/m$. The new proof uses convexity of a function of the local displacement. Its gain can be summed over an arbitrary collection of widely separated dyadic heights. In particular it avoids the extraction and weak limit of Steps 3–6 in the width proof.

**Theorem 19. Author proof pending check.** The following hold with constants uniform on the compact label interval.

1. For fixed constants in (DH5), the number of dyadic heights satisfying (DH5) with $r_m\in[r,2r]$ is bounded by a fixed constant, independent of $r>0$. Consequently [Theorem 14, (DH1)](width.md) holds.
2. With the [all-height estimates (MV25)–(MV30)](../moments/allscales.md), for every $\epsilon>0$ there are $C<\infty,\eta>0$ such that for all positive integers $m\leq n$,
$$
 A_n/A_m\geq (n/m)^\epsilon
 \quad\Longrightarrow\quad
 r_n\leq C (n/m)^{-\eta}r_m .
 \tag{DJ1}
$$
In particular if $c_0 n^\beta\leq\mathbb E|S_n|\leq C_0 n^\beta$ for all $n\geq1$ with fixed $0<\beta<1$, then for some $\eta'>0$ and all $n\geq m\geq1$,
$$
 w_n/w_m\leq C(n/m)^{1-\eta'},\qquad
 A_n/A_m\leq C(n/m)^{\beta(1-\eta')}.
 \tag{DJ2}
$$

The first assertion uses only [Steps 1–2 of the width proof](width.md), specifically (DH4)–(DH8), whose inputs are (AT3), (AT5)–(AT8), (AT28)–(AT29), (BX3) and (SE1) as detailed there. Part 2 uses the all-height version of the tube estimate. The implication (DJ2) also uses [Theorem 17, (DI2)](comparison.md).

## Proof

**Step 1. Estimates needed at each height, author proof.** We first specify hypotheses for a collection of dyadic heights $m$. For part 1 these will be the heights in (DH5). Assume (DH6) holds for every such $m$, and fix a single power of two $L$ and $\theta=1-1/L$. Discard all $m$ below a fixed threshold so $h=\theta m$ is a positive integer. We use two estimates with fixed constants. First, for every nonempty integer interval $J$ of at most $d_0 w_m$ starts,
$$
 \mathbb E\exp\big(\lambda\max_{x\in J} U_x^h/A_m\big)\leq e^{-c_0}.
 \tag{DJ3}
$$
Second, for $q$ slabs of height $h$ and paths from zero through those $qh$ rows, except on probability $C e^{-c q}$, every path whose score is at least $-q A_m$ has
$$
 \sum_{i=0}^{q-1}|u_i|\leq D q,\qquad
 u_i=\frac{x_{i+1}-x_i-\theta j_m}{w_m}.
 \tag{DJ4}
$$
Here $x_i$ is the column of its first entrance in row $ih$ with the final vertical step supplied after the last counted vertex. These estimates hold for (DH5) by (DH8) and the proof of (DH12) using the same height as both $H,m$ there. For the latter choose $L$ large so that $2 A_{m/L}\leq c_1 A_m/2$ by (DH5) and then use width doubling for the prepended rows. These choices and the constants in (DJ3)–(DJ4) are independent of $m$.

**Step 2. The local deviations from a straight line, author proof under the stated hypotheses.** There are a fixed dyadic $B\geq2$, $d>0$ and $\tau>0$ such that the following holds for every height under consideration. Take $q$ divisible by $B$. Except on probability $C e^{-c q}$, every path satisfying (DJ4) whose score is at least $-\gamma q A_m$ has at least a fraction $\tau$ of its groups of $B$ consecutive slabs with
$$
 \max_{0\leq i\leq B}
 \left|x_{l B+i}-x_{l B}
      -\frac iB(x_{(l+1)B}-x_{l B})\right|
      > d w_m .
 \tag{DJ5}
$$
Here the groups are indexed by $0\leq l<q/B$ and $0<\gamma\leq1$ is sufficiently small and fixed. It suffices that $w_m$ be larger than a fixed constant, which holds eventually at the records (DH5).

To prove this, fix $d>0$ with $10d<d_0$, and suppose instead fewer than $\tau q/B$ groups satisfy (DJ5). Round each $(x_i-i\theta j_m)/(d w_m)$ to the nearest integer. For the indices divisible by $B$, record the successive changes of these rounded values from the initial zero. Their sum of absolute values is at most $(D/d+1)q$. Record also which groups satisfy (DJ5), and in those groups record every successive rounded change beginning at that group's left endpoint. The extra changes have the same bound for the sum of absolute values. This information gives a prescribed interval for every starting column. In a group without (DJ5) linearly interpolate the rounded endpoint values, multiply by $d w_m$ and add back the deterministic centering. In a group with (DJ5) use the directly recorded fine values. The actual starts are within distance $2d w_m$ of these centers, using linearity of the centering. Thus each prescribed interval contains at most $4d w_m+1\leq d_0 w_m$ integers for all sufficiently large widths.

The number of specifications is at most $\exp(c_0 q/2)$ for all large $q$ if $B$ is large and $\tau$ small. Indeed for integer lists of length $j$ and absolute sum at most $R=\lceil(D/d+1)q\rceil$ use
$$
 2^j {R+j\choose j}\leq(2e(R+j)/j)^j
$$
with $j=q/B$ for the endpoint changes and $j=\lceil\tau q\rceil$ for the extra changes padded by zeros. The groups can be selected in at most $2^{q/B}$ ways. After taking logarithms and dividing by $q$, the bounds are $O(\log(2B)/B+\tau\log(2/\tau))$ with constants depending only on $D,d$. For a specified list of intervals, (DJ3) and independence bound the probability of any admitted path with the desired score by $\exp(\lambda\gamma q-c_0q)$. Choose $\gamma$ small enough to give exponential decay after summing over the lists. This proves the assertion.


**Step 3. Summing the gains, author proof under the stated hypotheses.** Fix a finite collection of heights as in Step 1 with $r_m\in[r,2r]$ and widths large enough for Step 2. Put $H$ equal to the largest such height and $v=j_H/H$. Choose a height $T$ consisting of an arbitrarily large integer multiple of $B\theta H$ rows. The lengths $q=T/(\theta m)$ are then integers divisible by $B$. By (DH4) the ordinary maximizing path of height $T$ has score at least $-\gamma q A_m$ for *all* these heights with probability tending to one as $T\to\infty$ through the chosen multiples, since for each fixed $m$ this threshold is linear in $T$. Thus by Steps 1–2 there exists such a path with (DJ4) at every height and the specified fraction of groups satisfying (DJ5) at every height. Fix one path.

For every mesh length $s$ dividing $T$ let $X_i(s)$ be the column of this path's first entrance on row $is$. Set
$$
 V_i(s)=\frac{X_{i+1}(s)-X_i(s)-v s}{r s},\qquad
 \mathcal E(s)=\frac{s}T \sum_{0\leq i<T/s}\phi(V_i(s)),\qquad
 \phi(x)=\sqrt{1+x^2}.
$$
The average of the fine slopes over a group equals its coarse slope. Thus $\mathcal E(s)\geq\mathcal E(b s)$ for integers $b\geq1$ with $bs$ dividing $T$. For $s=\theta m$, by (DH6),
$$
 V_i(s)=\frac{r_m}{\theta r}u_i+\frac{j_m/m-v}{r},
 \qquad |j_m/m-v|\leq C r_m .
 \tag{DJ6}
$$
Hence $\mathcal E(\theta m)\leq C_1$ uniformly by (DJ4).

Choose a fixed $R$ so large that at most a fraction $\tau/2$ of the groups at each height contain any $|u_i|>R$. This is possible by (DJ4), since the fraction is at most $BD/R$. In every remaining group satisfying (DJ5) the values of $V_i(s)$ are bounded by a fixed constant by (DJ6). Write $\bar V$ for their average. The partial sums of $V_i(s)-\bar V$ within this group have maximum absolute value at least $d w_m/(rs)\geq d$ by (DJ5). Consequently the sum of the squares of these differences is at least $d^2/B$ by Cauchy–Schwarz. Since $\phi''(x)=(1+x^2)^{-3/2}$ has a fixed positive minimum on the bounded range, Taylor's formula gives
$$
 \frac1B\sum_{i\ \mathrm{in\ group}}\phi(V_i(s))-\phi(\bar V)
       \geq c_2 d^2/B^2.
$$
All other groups have nonnegative gap by convexity. We conclude
$$
 \mathcal E(\theta m)-\mathcal E(B\theta m)\geq c_3>0
 \tag{DJ7}
$$
at every height in the collection.

Pass to the most numerous residue class of $\log_2 m$ modulo $\log_2 B$. Within this class the mesh ranges $[\theta m,B\theta m]$ have disjoint interiors, with consecutive end and start lengths related by divisibility. Therefore the sum in (DJ7) for this class is at most $C_1$ by telescoping and nonnegativity. We have bounded the number of heights in the original collection by $(C_1/c_3)\log_2 B$. This proves the first assertion about (DH5). The discarded small heights contribute only a bounded number by $w_m\geq c A_m\geq c' m^\alpha$ there.

For a single height $M$ with $A_M\geq M^\delta$, Step 1 of the width proof gives at least $c(\delta)\log M$ such records below it. Their relative widths lie between $c r_M$ and a fixed constant by (DH6), (DH4). Grouping these ratios into intervals $[r,2r]$ and using the bound just proved yields $r_M\leq C M^{-\eta}$ for some $\eta>0$. Adjusting the exponent for sufficiently large $M$ gives (DH1).

**Step 4. An interval of scales, author proof using the all-height estimates.** Now assume (MV25)–(MV30), including the full extension of (BX3). Then (DH6) holds at every height $m$. Indeed (DH8) used only the tube estimate, and the cost bound for a remainder of height less than $m$ follows from (MV25). We show that (DJ3)–(DJ4) still hold on enough heights in any interval where the cost grows by a fixed power.

Take $n\geq m$ with $A_n/A_m\geq(n/m)^\epsilon$ and let $F=n/m$. We may assume $F$ arbitrarily large, since (DH6) covers bounded ratios by enlarging constants. Set $0<\alpha<\min(1/2,\epsilon/2)$. Use dyadic heights from $m_0$ to $n_0$, the smallest power of two at least $m$ and the largest power of two at most $n$. We have
$$
 A_{m_0}\leq C A_m,\qquad A_n\leq C A_{n_0}
$$
by concatenating a single remainder and using (MV25). The running maximum of $\log_2 A_l-\alpha\log_2(l/m_0)$ over these dyadic heights has at least $c\log F$ strict increases for large $F$, since each increase is at most two and the final value exceeds the initial value by at least $(\epsilon-\alpha)\log_2 F-O(1)$. At least $c'\log F$ of these records satisfy $l\geq m_0 F^{c'}$ after decreasing $c'>0$. On those records
$$
 A_j\leq (j/l)^\alpha A_l\qquad
       (m_0\leq j\leq l,\ j\text{ dyadic}).
 \tag{DJ8}
$$

Take the fixed power of two $K$ in (AT8) at exponent $\alpha$. At the heights $p=l/K$ we have $D_p\geq c A_l$ by (DJ8) for large $F$. Thus $D_p\geq c A_p$ and $A_p\geq c A_l\geq c F^{c'\alpha}$. The proof of [17, (SE1)](../../results/17-variance-power/separation.md) applies at these heights using the all-height box estimates in place of the record version. Indeed the growth hypothesis of (SE1) is used there for the tube estimate and its uniform bounds on the optimizing displacement. These are now supplied by (MV25)–(MV30) and the extended (BX3). The other inputs for its subsequential comparison are the fixed positive ratio $D_p/A_p$, the negative tail (AT5), the median crossing and the fact $w_p\to\infty$, here true by (DH4) and the displayed growth. Hence $b_p\geq c A_p$ on late terms with uniform constants. For every fixed sufficiently large dyadic $L$, (DJ8) gives
$$
 A_{p/L}\leq (K L)^{-\alpha} A_l\leq C L^{-\alpha} A_p
$$
as soon as $F$ is sufficiently large. Thus we may choose one $L$ to obtain $2 A_{p/L}\leq b_p/2$. The proof of (DJ3) applies, since the upper tail uses the full tube estimate and the negative tail uses (MV25) at $\theta p$. Also (DJ4) follows from the full tube estimate as before.

Steps 2–3 therefore bound by a constant the number of these $c'\log F$ heights $p$ with any relative width in $[r,2r]$. Their relative widths all belong to $[c r_n,C r_m]$ by the all-height (DH6). Consequently $r_n/r_m\leq C F^{-\eta}$ for some $\eta>0$. This proves (DJ1).

**Step 5. The two-sided stationary bound, author proof under its hypothesis.** By (DI2) we have $A_m\leq C w_m^\beta$. The lower bound on $\mathbb E|S_n|$ and the two-terminal comparison at distance $w_m-1$ imply $A_m\geq c w_m^\beta$, using $A_m\geq1/4$ if $w_m=1$. Apply (DJ1) with $\epsilon=\beta/2$. If its hypothesis fails, then $w_n/w_m\leq C(n/m)^{1/2}$ by these comparisons. Otherwise $w_n/w_m\leq C(n/m)^{1-\eta}$. This gives (DJ2) by choosing $\eta'=\min(1/2,\eta)$ and comparing costs and widths once more.

## Scope

The upper power in (DJ2) is uniform over pairs of heights under the stationary first moment hypothesis. The proof yields no fixed positive lower power on comparable pairs of heights for the growth of $A_m$ or $w_m$, and (DJ1) alone does not give a Brownian limit.

