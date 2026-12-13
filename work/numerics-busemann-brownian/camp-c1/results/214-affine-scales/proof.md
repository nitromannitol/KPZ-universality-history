# An affine moment uniform in the spatial exponent

Use [213](../213-enlarged-scales/proof.md), including the parameter ranges and hypotheses (ES1), (ES3), scales (ES4) and $P=\nu+1$. Let $U^d_i(T)$ be the ordinary height after $T$ layers of the arriving recursion started with the deterministic profile $U_i^d(0)=di$.

**Theorem.** For some fixed $F\ge4$ independent of all the data varying in 213,
$$
        \|Y_T^F\|_{5/2}\le C,\qquad
          \|U_i^d(T)-di-Tb(d)\|_{5/2}
                        \le C s^{-P} A_T\qquad(T\ge T_0).       \tag{AS1}
$$
The cost $s^{-P}$ is included in the definition of $Y_T^F$ as a divisor of the raw negative score, together with $A_T$.

## 1. Subdivision rules

We adapt the route argument of [146 §§1–3](../146-confined-lower/proof.md). For fixed large integer $n$ split into $n$ links of lengths $t_j$ equal to the two roundings of $T/n$. Restrict first to $T\ge 2n T_0$, and put
$$
       w=W_{\lfloor T/n\rfloor},\qquad D=W_T/w.
$$
Uniformly in the varying data, by (ES5),
$$
 w\le W_{t_j}\le C_0w,\quad c n^\xi\le D\le C n^{1-\xi},
 \qquad \frac{s^{-P}A_{t_j}}{s^{-P} A_T}\le\sqrt{C_0/D}.       \tag{AS2}
$$
Indeed the exponent of the width ratio for heights is at least $1/2$ and $C_0/D\le1$ for large $n$. All links retain the same parameters $B,s,d,\beta$. We can use $2D/n\le1/8$ and $w$ larger than a fixed numerical constant by the choice of $s_0$. For each fixed $n$ the omitted range has uniformly bounded $5/2$ moment by (ES12).

For transverse coordinates $y=i-v(d)t-c_*$ and prescribed endpoints $|y_0|,|y_n|\le W_T$, use at each intermediate cut $j$ the nearest station to the target
$$
  (1-j/n)y_0+(j/n)y_n+\lambda_i w h_j,\qquad
     h_j=\min(j,n-j,H),\qquad |\lambda_i|\le1/32
$$
on route $i$. Use the centers and coverings of (CL3) in 146. More explicitly, for each of at most $C D^2$ pairs of endpoint cells of length $w/16$ take representatives in the windows and use as center of each link the starting target with those representatives. For a fixed link and route one may instead use a grid of $O(D)$ centers at mesh $w/8$ covering the range of starting targets. The endpoint error at the start is then at most $w/8+1$, and changes of unrounded targets are at most $(2D/n+1/32)w$. Thus each link fits in a unit window of its own width at either assigned center. Center assignment using representatives has the further property that on link $j$ distinct routes have separation $|\lambda_i-\lambda_{i'}|w h_{j-1}$. In a test of width $b$ on a link, the strip has physical radius $b W_{t_j}$. Tests in disjoint strips on one link are independent and so are tests on distinct links, for deterministic choices. We always sum over the possible choices before using any such independence for a selected endpoint pair. On a route the costs of success concatenate with the height ratios in (AS2), since no vertex is charged twice.

## 2. The limit as the threshold grows

Write $p_F(z)=\sup\mathbb P(Y_T^F>z)$, over all data as in (ES6), and $\rho(F)=\lim_{z\to\infty}p_F(z)$. First $\rho(F)\le C F^{-a}$ for some $a>1$ by (ES6). Suppose this holds for a given $a>1$. For large $F$ use $n=\lceil F\rceil$, $H=n$, $M$ routes at $\lambda_i=i/(32M)$, $1\le i\le M$. Let $s_j=\min(j,n+1-j)$ and $m=\lceil F^\delta\rceil$ with $0<\delta<1$. On the outer links $s_j\le m$ take width $b=c_0 F D$, $c_0=1/(8C_0)$. On interior links take $b_j=s_j/(512 M C_0)$. For large $F$ these are all at least four, and the strips lie inside the original strip since the centers are within $W_T+(n/32+1)w$ and their radii are at most $F W_T/8$. For the fixed representative pair the interior strips are disjoint across routes on the same link by $h_{j-1}\ge s_j-1$.

At a failure of the full test at $z$, for the witnessing pair every route must fail on some link at $z/n$. Charge first all possible outer failures by the single-link coverings, then the event that every route has an interior failure for some one representative pair. This gives
$$
       C_M m D p_{c_0 FD}(z/n)
             + C D^2\left(\sum_{s_j>m}p_{b_j}(z/n)\right)^M.
$$
Take the supremum and pass to the limit, grouping $D$ in its finitely many dyadic ranges for this $F$ and using monotonicity at the lower endpoint of each range. The omitted durations contribute zero by (ES12). Using (AS2) for the first term and $D\le C n$ for the second gives
$$
       \rho(F)\le C_{a,M}\big(F^{-a+\delta-\xi(a-1)}
                                      +F^{2-M\delta(a-1)}\big).
$$
Taking $\delta=\min(1/2,\xi(a-1)/2)$ and then $M$ large improves the exponent by at least $\xi(a-1)/2$. Repetition gives $\rho(F)\le C_b F^{-b}$ for each $b>0$.

## 3. The moment at a fixed width

Take $n=\lceil F^Q\rceil$, with $\xi Q/4>1$, $H=\lceil128 C_0 F\rceil$, and $\lambda_i=\pm 1/32$ on two routes. Make $F$ sufficiently large. On outer links $s_j\le H+1$ and interior links alike use width $F$. Strips fit because their centers are within $W_T+(H/32+1)w$ and their radii at most $C_0 Fw$. On interior links their separation for a fixed representative pair is $Hw/16>2C_0 Fw$. Put
$$
            L=\tfrac12\sqrt{D/C_0},\qquad L'=2n,\qquad p_1=5/2.
$$
A failure at $z$ forces on each route either a link cost above $Lz$ in its own units or two above $z/L'$, by (AS2). Assign the single-link grid centers on outer links and the common representative centers on interior ones. Thus we may charge one of $O(FD)$ outer tests above $Lz$, or two independent tests above $z/L'$. In the second case use different links on one route if there are two moderate failures on that route. Otherwise the two large interior failures have either different times or disjoint strips. There are at most $C n^6$ pairs of possible tests, as each link uses at most $C D^2$ choices. These are unconditional upper bounds, without conditioning on exterior events.

Choose $F$ large enough that $L\ge1$ and $C F D L^{-p_1}\le1/4$ by (AS2) and the choice of $Q$. By §2 take $F$ sufficiently large also for $C n^6(L')^{p_1}\rho(F)<1/4$, then fix it and choose $z_0\ge1$ making $C n^6(L')^{p_1}p_F(z_0)\le1/4$. Induct on integer duration for $\mathbb E(Y_T^F)^{p_1}\le C_*$. Take $C_*$ large enough for $T<2n T_0$ by (ES12), and at least $2(L'z_0)^{p_1}$. For larger $T$, integrate the last union bound above $L'z_0$ against $p_1 z^{p_1-1}dz$. Use the inductive bound on the single tests, and on one of each independent pair while bounding the other probability by $p_F(z_0)$. This yields at most
$$
          (L'z_0)^{p_1}
          + C_*[C F D L^{-p_1}+C n^6 (L')^{p_1}p_F(z_0)]\le C_*
$$
including the smaller thresholds. The induction is valid because each smaller time is at least its own $T_0$ whenever the subdivision is used.

Finally the centered affine output at $i$ is the supremum of the centered scores of all full paths to $i$. Use the reference line through $i$ at time $T$. The positive part costs $C A_T$ in $5/2$-norm by (ES5) with exponent $8/3$. For the negative part choose one input nearest the line at time zero and apply the first assertion. This proves (AS1). $\square$
