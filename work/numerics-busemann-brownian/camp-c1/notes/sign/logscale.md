# Consequences of a variance upper bound with a logarithm

Take independent uniform $[0,1]$ vertex weights, the shape $g$ and the smallest maximizer $t$ of $g(t,1-t)+(t-1/2)^2$ from [01, Corollary 2](../../results/01-moments/proof.md). Let $B$ be the point-to-point Busemann limit in this direction, $\mu=\nabla g(t,1-t)$ and $\rho=t/(1-t)$. For $i\in\mathbb Z$ write $S_i=B(0,ie_1)-\mu_1 i$ and $v(i)=\mathbb E S_i^2$. Let $L$ omit the last weight. Use integers $m\geq1$, $k\geq0$, and put
$$
 R_m(k)=L(0,(k,m-1))+\omega_{(k,m-1)}-\mu_1 k-\mu_2 m,\qquad
 U_m=\max_{k\geq0}R_m(k),\qquad b_m=-\mathbb E U_m\,.
$$
Write $J_m$ for the maximizing column, $K_m$ for the first column of the recovering path from zero on row $m$, and $P_l$ for its vertex at step $l$. For a fixed exponent $\epsilon>0$ let $\ell_n=(\log(2+n))^\epsilon$ for $n\geq1$.

**Lemma 1.** Conditional on
$$
 v(n)\leq C_0 n^{2/3}\ell_n\qquad(n\geq1)
\tag{LS1}
$$
with $C_0<\infty$. There are positive constants $c,C,\eta$ depending only on the law, direction, $C_0,\epsilon$ such that for every integer $m\geq1$,
$$
\begin{aligned}
 \mathbb E|K_m-\rho m|+\mathbb E|(P_m)_1-tm|&\leq C m^{3/5}\ell_m^{24/35},\\
 \mathbb E |R_m(K_m)|+\|U_m\|_{9/2}&\leq C m^{1/5}\ell_m^{48/35}\,.
\end{aligned}
\tag{LS2}
$$
There is an integer interval $I_m\subseteq[0,\infty)$ with
$$
 |I_m|\geq c m^{3/5}\ell_m^{-3/5},\qquad
 \max_{j\in I_m}\|R_m(j)^-\|_4\leq C m^{1/5}\ell_m^{48/35}\,.
\tag{LS3}
$$
For every sufficiently large integer $T$, at least $\eta T$ integers $m\in[T,2T)$ satisfy
$$
 b_m\geq c m^{1/5}\ell_m^{-37/35}\,.
\tag{LS4}
$$

The estimates on a single slab use [10, the proof of (EN3)](../../results/10-endpoint/endpoint.md), tracking the factors of $\ell$ in the argument. For the spread of exits we use [the fixed-height test, (TW3)](terminal.md). The higher moments and the dense set of heights use [the mean comparison, (HM1)](higher.md) and [the deficit estimate, Theorem 1](slack.md). The uniform law, direction and all single-edge moments are as in [01, Theorem 1 and Corollary 2](../../results/01-moments/proof.md). This is an author proof pending check.

## Proof of Lemma 1

**Step 1. Input from the centered profile, proved under (LS1).** Use $p=4/3$, $a_0=7/16$, $\nu=1/8$ and $M_l=\max_{|i|\leq l}(-S_i)$ over integer $i$. At height $m$ write $k_0=\lfloor\rho m\rfloor$ and
$$
\begin{aligned}
 F(k)&=B((k_0,m),(k,m))-\mu_1(k-k_0),\\
 H&=\max_{k\geq0}\{R_m(k)-F(k)\}=R_m(K_m)-F(K_m),\\
 Z&=\mathbb E|F(K_m)|,\qquad D=1+Z+\mathbb E|U_m|,\\
 Y&=1+\mathbb E|K_m-\rho m|+\mathbb E|J_m-\rho m|,\qquad W=\sqrt{mD}\,.
\end{aligned}
$$
These are the slab variables of [10, Step 1](../../results/10-endpoint/endpoint.md). The mean of $H$ is zero. The cost inequality (EN4) there and the estimates (EN5) there use only the law and direction. In particular $\mathbb E|R_m(K_m)|\leq D$, $|\mathbb E U_m|\leq Z$ and $\mathbb E|U_m-H|\leq2Z$.

We record the changes to Steps 1 and 2 of that proof. The estimate
$$
 \left\|\max_{|i|\leq l}|S_i|\right\|_2\leq C l^{a_0}\qquad(l\geq1)
\tag{LS5}
$$
is unchanged. Indeed (LS1) implies the variance upper bound with exponent $7/10$ and $a_0>1/(3-7/10)$, so the dyadic argument in [03, (E13)](../../results/03-exits/proof.md) applies. The two-threshold comparison at a median $q$ of $U_m$ in [10, proof of (EN6)](../../results/10-endpoint/endpoint.md) now gives, for $d\geq1$ integer and $x>0$,
$$
 \mathbb P(|U_m-q|>x)\leq C\{\mathbb P(|U_m-H|\geq x/3)
                              +d^{2/3}\ell_d x^{-2}+Y/d\}\,.
$$
For $x=u Y^{1/3}\ell_Y^{1/2}$ with $u\geq1$ use $d=\lceil Yu^{6/5}\rceil$. The last two terms are at most $C u^{-6/5}(1+\log u)^\epsilon$, integrable in $u$. Integration, using one below this range, gives
$$
 D\leq C(1+Z+Y^{1/3}\ell_Y^{1/2})\,.
\tag{LS6}
$$
By (LS5) and the far displacement bounds as in Step 2 of 10, $Z\leq C m^{2a_0}$ and $Y\leq C m^2$. Hence $D=o(m)$. The tilted estimate in the proof of (EN8) there now gives $Y\leq C W$ for all large $m$.

**Step 2. A bound depending on a record maximum, proved under (LS1).** For constants $A\geq1$ and $L\geq1$, suppose
$$
 \|M_l\|_p\leq A l^{1/3}\ell_l^{8/7}\max(1,(l/L)^\nu)
 \qquad(l\geq1)\,.
\tag{LS7}
$$
Then, uniformly in $A,L$,
$$
 D\leq C A W^{1/3}\ell_W^{8/7}\max(1,(W/L)^\nu)
\tag{LS8}
$$
for all sufficiently large $m$. In fact in [10, Step 3, proof of (EN10)](../../results/10-endpoint/endpoint.md) the conditional tail $q_l$ of the stationary exit beyond distance $l$ satisfies $\|q_l\|_4\leq C (W/l)^{1/2}$ for $l\leq C_1m$. This bound uses (EN4), (EN5) and $Y\leq C W$ alone. At $l=2^jW$ up to that cutoff the resulting cost in $Z$ is at most
$$
 C A W^{1/3}\ell_W^{8/7}\max(1,(W/L)^\nu)
              2^{-j(1/2-1/3-\nu)}(1+j)^{8\epsilon/7}
$$
by (LS7). Sum this convergent series and add the same bound without the factors in $j$ on distances at most $W$. Above the cutoff the cost $C m^{a_0-1/2}\sqrt D$ from (LS5) and the unconditional far tail in that step is absorbed into $D/2$ in (LS6). The $Y$ term of (LS6) is bounded by the right side of (LS8).

We claim that (LS7) holds with a fixed $A$ even after dropping the last maximum. Suppose otherwise. As in [10, Step 4](../../results/10-endpoint/endpoint.md), take records of
$$
 a_l=\frac{\|M_l\|_p}{l^{1/3}\ell_l^{8/7}}
$$
over integers $l$ and for each record index choose $L$ maximizing $a_l/l^\nu$ on the integers from the record onward. The maximum exists by (LS5) since $a_0<1/3+\nu$ for the exponent $a_0=7/16$ of (LS5). Then (LS7) holds with $A=a_L\to\infty$, first for integer and then for real radii by rounding down.

Choose a small fixed $0<r<1/8$, set $R=rL$, and for large fixed $K$ let
$$
 u_0=K A R^{1/3}\ell_R^{8/7},\qquad u_0\leq u\leq R/2,\qquad
 m=\lfloor R^2/u\rfloor\,.
\tag{LS9}
$$
The bound $A\leq C L^{a_0-1/3}\ell_L^{-8/7}$ gives $u_0=o(R)$ at fixed $r,K$. For large $L$ one has $R^2/2\leq m u\leq R^2$. By (LS8),
$$
 (W/R)^{5/3}\leq C K^{-1}(\ell_W/\ell_R)^{8/7}\max(1,(W/R)^\nu)\,.
$$
For $W\geq R$ the logarithm ratio to this power is bounded by $C(W/R)^{1/4}$, with $C$ independent of $r$. Thus $W<R$ for large $K$, and then $W/R\leq C K^{-3/5}$. Since $D/u\leq 2(W/R)^2$, we get
$$
 (Y+W)/R+D/u\leq C K^{-3/5}\,.
\tag{LS10}
$$

**Step 3. A fixed-height interval and integration of the record bound, proved under (LS1).** At every sufficiently large height $m$ the terminal test [Theorem 2, (TW3)](terminal.md) implies that there are columns $j_-<j_+$ with
$$
 j_+-j_-\geq c m^{3/5}\ell_m^{-3/5},\qquad
 \mathbb P(K_m\leq j_-)\geq c,\qquad
 \mathbb P(K_m\geq j_+)\geq c\,.
\tag{LS11}
$$
Indeed a window of $n=\lfloor c_2 m^{3/5}\ell_m^{-3/5}\rfloor$ consecutive columns cannot contain probability at least $1-\eta$ for the constant $\eta$ of (TW3). Otherwise (TW3) would force $v(n)\geq c m/n$, contradicting (LS1) for $c_2$ small. Use a window centered at a median, then the median and the threshold of the larger tail. Both endpoints are within $C W$ of $\rho m$ by Markov's inequality and $Y\leq C W$.

For the heights in (LS9) we have
$$
 \mathbb P(R_m(j)\geq-u/4)\geq c_3
 \qquad(j_-\leq j\leq j_+)\,.
\tag{LS12}
$$
To check the logarithms, the crossing of [10, Step 5](../../results/10-endpoint/endpoint.md) gives a path from zero to the prescribed $j$ by intersecting two paths with displacements within $C W$ of $\rho m$ and rewards at least $-C D$. Their existence together costs only a fixed probability by (LS11), Markov's inequality and Harris's inequality. The extra crossed reward is bounded above by $H+F(k)-S_x$ for a terminal displacement $k$ chosen using only the slab and $0\leq x\leq C W$. The integral of the positive part of this bound over the joint event costs at most
$$
 C\big(D+W^{1/3}\ell_W^{1/2}+A W^{1/3}\ell_W^{8/7}\big)
$$
by independence, (LS1), (LS7) and $C W\leq L$ from (LS10) with $K$ large. This is as small a fraction of $u$ as needed by choosing $K$ large independently of $r$, proving (LS12).

The conditional reference comparison [10, Step 6, (EN15)](../../results/10-endpoint/endpoint.md) uses only the mean cost inequality, (LS10), $m u\leq R^2$, $u\leq R/2$ and the fixed $c_3$. Thus one may use its same exceptional profiles with thresholds $\delta 2^j u$ at radii $2^{j+1}R$ for fixed $\delta>0$ independent of $r$, choosing $K$ large enough. The count in [10, Step 7, (EN16)](../../results/10-endpoint/endpoint.md) now yields
$$
 \mathbb P(M_L\geq u)
 \leq C L^{5/3}\ell_L^{8/5}R^{-6/5}u^{-7/5}
 +\sum_{j\geq0}\mathbb P(M_{2^{j+1}R}>\delta 2^j u)\,.
\tag{LS13}
$$
Indeed the sum of variances over starts within $2L$ of the reference costs $C L^{5/3}\ell_L$. A high profile gives a difference of at least $u/4$ with probability bounded below for at least $c m^{3/5}\ell_m^{-3/5}$ starts by (LS11)–(LS12). Use $m\geq R^2/(2u)$ and $\ell_m\leq C\ell_L$.

Integrate (LS13) against $p u^{p-1}$ over (LS9). For the first term $p=4/3<7/5$, so the integral is at most
$$
 C L^{5/3}\ell_L^{8/5} R^{-6/5}
        (R^{1/3}\ell_R^{8/7})^{p-7/5}
 \leq C(r) L^{p/3}\ell_L^{8p/7}\,.
$$
Here $\ell_R/\ell_L$ stays bounded below for fixed $r$ and large $L$, and $8/5+(8/7)(p-7/5)=8p/7$. The second term in (LS13) costs at most
$$
 C A^p R^{p/3}\ell_L^{8p/7}
 \sum_{j\geq0}2^{-jp(1-1/3-\nu)}(1+j)^{8p\epsilon/7}\,,
$$
with $C$ independent of $r$, by (LS7). Below $u_0$ use one and above $R/2$ use (LS5), at cost $C(r)L^{2a_0+p-2}$. Since $2a_0+p-2<p/3$, division by $L^{p/3}\ell_L^{8p/7}$ gives
$$
 A^p\leq C(r)+C' r^{p/3} A^p\,.
$$
Take $r$ sufficiently small after fixing $K$. This contradicts $A\to\infty$ and proves
$$
 \|M_l\|_p\leq C l^{1/3}\ell_l^{8/7}\qquad(l\geq1)\,.
\tag{LS14}
$$

**Step 4. Consequences at all heights, proved under (LS1).** In (LS8) take fixed $A$ from (LS14) and let $L$ tend to infinity. Since $D=o(m)$, $W\leq m$ for large $m$, giving $D\leq C (mD)^{1/6}\ell_m^{8/7}$. Hence $D\leq C m^{1/5}\ell_m^{48/35}$ and $W\leq C m^{3/5}\ell_m^{24/35}$. This gives the ordinary first absolute moment, the stationary reward and the first-entrance bounds in (LS2). For the path at step $m$ use $j=\lfloor(1-t)m\rfloor$ and compare with first entrance on row $j$. The two points on the path are at most $|K_j+j-m|\leq |K_j-\rho j|+C$ steps apart. For the higher moment use [the mean comparison, (HM1)](higher.md) at $\alpha=21/100$, $p=9/2$ with $b_m\leq\mathbb E|U_m|\leq D$. The factor $2^{-i/100}$ on the dyadic multiple $2^i m$ absorbs the logarithm ratio bounded by $(1+i)^{48\epsilon/35}$.

Use (LS11) at each height $m$ and repeat the crossing for (LS12) with (LS14). The cost becomes at most $C(D+W^{1/3}\ell_W^{8/7})\leq C m^{1/5}\ell_m^{48/35}$. Thus there is a fixed positive lower bound on the probability of reward at least $-C m^{1/5}\ell_m^{48/35}$ throughout that interval. By the log-concavity argument in [the mean cost proof, Step 5, (IN9)](intrinsic.md), the negative part then has exponential tail at this scale and fourth norm at most a constant times the scale. This proves (LS3) for all large $m$, and bounded heights can use $I_m=\{0\}$ with adjusted constants.

**Step 5. A dense set of negative means, proved under (LS1).** In [the separation test, (SL2)](slack.md) choose
$$
 d=\lceil C_4 T^{3/5}\ell_T^{24/35}\rceil,\qquad
 n=\lfloor c_4 T^{3/5}\ell_T^{-51/35}\rfloor\,.
$$
By (LS1) and (LS2), first taking $C_4$ large then $c_4$ small gives (SL2). At the resulting heights take $s=\lfloor c_5 n^{5/3}\ell_n^{-8/7}\rfloor$ for small fixed $c_5>0$. By (LS2) the mean deviation bound in [the separation test, (SL1)](slack.md) holds, since $(8/7)(3/5)=24/35$ and $s/n\to\infty$. That test gives
$$
 b_m\geq c\sqrt{s/n}\geq c' n^{1/3}\ell_n^{-4/7}
 \geq c'' m^{1/5}\ell_m^{-37/35}\,,
$$
which is (LS4).
