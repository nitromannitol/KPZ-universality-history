# A density bound on the fluctuation scale

Use the notation of [Proposition 1](regularity.md). Throughout, the two layer cuts $s,t$ are deterministic and $T/R\le t-s\le T$, with $R\ge2$. Use nonempty finite lists of sites $i$ and $j$ within $|x|\le R$ at the two cuts and arbitrary real offsets $p_i,q_j$. The lists are fixed independently of the layers between the cuts, counting the last and omitting the first. Denote
$$
 V=\max_{i,j}(p_i+K_{s,t}(i,j)+q_j),\qquad
 m_*=\max_i p_i+\max_j q_j.
$$

**Theorem 2.** The following estimates hold uniformly in the offsets and lists.

* The finite part of the law of $V$ has density at most
$$
 C R^P/A .
 \tag{K9}
$$
* Given fixed $R,D\ge2$, for all sufficiently large records the density of $V$ is at least
$$
 c_{R,D}/A\qquad (|V-m_*|\le D A).
 \tag{K10}
$$
All statements about density bounds mean inequalities of measures. The constants in (K9) need no lower bound on $T$.
* With fixed $R,D$ and $T$ as above, if $G$ depends on either one of the two halves of the interval (cut at a nearest integer to the midpoint), then for any Borel set $E\subset[m_*-DA,m_*+DA]$,
$$
 \mathbb P(G,\ V\in E)\le C_{R,D} \mathbb P(G)^{1/2}|E|/A .
 \tag{K11}
$$
For each $\varepsilon,\xi>0$ the density in (K10) retains at least a fraction $1-\varepsilon$ of its actual value when requiring
$$
 |K_{s,t}(i,j)-(V-m_*)|\le \xi A
 \tag{K12}
$$
on all pairs in two windows in $|x|\le R$ containing the two lists, if each window has radius at most $\nu$ in $x$ for $\nu>0$ sufficiently small and $T$ sufficiently large. The test includes sites in the windows omitted from the lists.

The proof first obtains a lower bound for a *lower* tail on whole windows. Its dependence on the size and duration of the windows matters for the density upper bound.

## 1. A simultaneous negative event

For some fixed $P$ and $T\ge C R^P$ we have
$$
 \mathbb P\{ K_{s,t}(i,j)\le -R A
               \text{ for all } |x(i,s)|, |x(j,t)|\le R \}
           \ge \exp(-C R^P).
 \tag{K13}
$$

By (K1) there is a decreasing event of probability at least $1/2$ on which every piece with either end in $|x|\le R$ has score at most
$$
 C_1 R A-c A\operatorname{diam}_x\pi .
$$
Take the event of these score inequalities. Every full path with the endpoints in (K13) and any position outside $|x|\le C_2 R$ then already has score at most $-R A$ for fixed $C_2$ sufficiently large.

Consider instead paths confined there. All starting vertices have row coordinate $s-i$ within $R W$ of $(1-v)s-c_*$, and all terminal ones are similarly placed at time $t$. Thus there is a common strip of at least $c_3 T/R$ complete row increments strictly between them, by increasing the required power bound on $T$ so that $R W\ll T/R$. At any row $r$ in it the possible columns of first entrance have
$$
 |i-\rho r-(1+\rho)c_*|\le (1+\rho) C_2 R W .
$$

Choose a smaller record $H$ from (E13), with $L=(C_4 R)^M$, so $T/L\ge H\ge c T L^{-P_0}$. The parameters are uniform at these records. We may require $H$ sufficiently large by increasing the threshold for $T$ as a polynomial in $R$. At any such $H$, for $u=\lfloor\delta H\rfloor$ with fixed small $\delta>0$ and $l=H-u$, we have
$$
 \mathbb P\left\{\max_{i\in J} U_i^l\le -A_H\right\}\ge p>0
 \qquad(\#J\le c_4 w_H)
 \tag{K14}
$$
on every interval of starts in the row formulation of [19](../19-tilts/basic.md). In fact, by [26, (NY5)](../26-records/record-cost.md) the free maximum from one point on $H$ rows is at most $-2 A_H$ with probability at least $2p$. The last $l$ rows use starts in $J$ of length at most $w_u$. The maximizing start can be joined from a fixed point in the $u$ preceding rows at cost of expected negative part at most $3 A_u$, using the consecutive displacements defining $w_u$ and independence. The cost here is measured by the negative part of the **score**. Choose $\delta$ so small by (E5) at $H$ that $3 A_u\le p A_H$. Except with probability at most $p$ the connection then scores at least $-A_H$. On the joint event the maximum over $J$ is at most $-A_H$ by concatenation. Since $w_u\ge c_\delta w_H$, (K14) follows.

Pack $q=\lfloor c_3 T/(R l)\rfloor$ consecutive such row slabs in the common strip. For each, cover the interval of possible starts in the confinement strip by $O(1+R W/w_H)$ subintervals in (K14). The total number of tests is polynomial in $R$ by (E1) and the lower bound on $H$. All conditions and the first piece inequality are decreasing. Harris's product inequality, obtained by conditioning successively on independent coordinates, therefore gives the lower bound in (K13) on their intersection. Infinite path tests in (K14) can first be imposed with bounded displacement and then increased to the full family.

On this event the central part scores at most $-q A_H+1$. Indeed the row convention counts the initial vertex and omits the last one on each first-entrance segment, so the change of convention costs at most one over the whole concatenation. The outer two pieces each have a prescribed endpoint and score at most $C_1 R A$. By (E1),
$$
 q A_H/A\ge c R^{-1}(T/H)^\eta\ge c R^{-1}L^\eta .
$$
Choose $M$ and $C_4$ sufficiently large and then the threshold on $T$ as indicated. The total score is at most $-R A$, proving (K13). The proof in fact concerns the marginal law of the finite array used for (K13). It permits additional independent weights anywhere needed for the row tests.


## 2. Upper and lower densities

For any finite lists and positive duration, condition on all but one counted layer. The value is a maximum of single uniforms plus fixed constants over feasible sites of that layer. In particular its finite part is absolutely continuous with density at most the number of sites. This is at most $C(T+R W+1)$, even if some terms are $-\infty$. In the sequel we can thus require $T\ge C R^P$ for any fixed large power when proving (K9), since $A,W\le C T$.

Put $Y=(V-m_*)/A$ and $F(y)=\mathbb P(Y\le y)$. All endpoint pairs now communicate. The distribution function is log concave. Indeed $Y$ is a maximum of finitely many affine functions on a product of intervals. Multiply the indicator of the product by the indicator of $\{Y\le y\}$, a convex constraint jointly in the weights and $y$. Integrating out successive variables preserves log concavity. For example, for two sections $f_0,f_1$ of positive integrals $b_0,b_1$ in the variable being integrated, map the probability density $f_0/b_0$ increasingly to $f_1/b_1$ by $D$. Inside the positive intervals, $D'=b_1 f_0/(b_0 f_1(D))$. Integrate the intermediate section at fraction $\lambda$ using the change of variable $(1-\lambda)x+\lambda D(x)$. The lower bound $f_0^{1-\lambda}f_1(D)^\lambda$ times the Jacobian, at least $(D')^\lambda$, integrates to $b_0^{1-\lambda} b_1^\lambda$ or more. Zero integrals are immediate. This is valid for log concave sections by continuity on their positive interiors.

By (K13), for $u\ge R$ and $T\ge C u^{P_2}$,
$$
 F(-u)\ge\exp(-C u^{P_2}) .
$$
Write $y_-=\max(-y,0)$. Choose a small fixed $\delta>0$ so that $u=R+1+y_-$ is permitted for $y_-\le T^\delta$ under the required lower bound on $T$. The logarithmic secant through $y-1,y$ bounds the derivative of $\log F$ at $y$ from above almost everywhere. Hence
$$
 F'(y)\le C(R+1+y_-)^{P_2} F(y).
$$
The pair attaining both maximal offsets gives $F(y)\le C\exp(-c(y_-/R^{P_3})^\theta)$ by the fixed-pair estimate of Proposition 1. Thus $F'\le C R^P$ here.

On $y<-T^\delta$, use the same fixed pair and split the duration into two halves. Prescribe an intermediate site nearest $x=0$. At least one of the two fixed-endpoint scores must be less than $-A T^\delta/2$. Require $T\ge C R^P$ with $P$ sufficiently large that each of these events has probability at most $C\exp(-c T^{\theta'})$, by the fixed-pair estimate with parameter $4R$. Given that half, the density of $V$ in the other is at most $C T$ by the one-layer calculation. Thus on this range $F'\le C A T\exp(-c T^{\theta'})$ almost everywhere. This proves (K9) everywhere.

For fixed $R$, the laws of $Y$ are tight by the fixed-pair estimate and (K1) since all offsets are bounded above by the corresponding maxima. Every weak limit is nonconstant, for example by (K9). A finite maximum of affine scores divided by $A$ is convex with coordinate Lipschitz constants at most $1/A\to0$. Hence each such limit has unbounded upper support by [26, Lemma 1](../26-records/gaussian-quantile.md). It follows for every fixed $D$ that $F(D)\le 1-c_{R,D}$ for all sufficiently large records, since otherwise a subsequence would give a limit supported in $(-\infty,D]$. Choose $L>D$ with $F(L)\ge1-c_{R,D}/2$ by tightness. On $[-D,D]$, $F$ is bounded below uniformly by (K13) with enlarged parameter. The secant of $\log F$ from $y$ to $L$ bounds its derivative below almost everywhere on this interval by a positive constant. This proves (K10).

## 3. Half-interval tests

At the middle cut partition positions into bins $k\le x<k+1$, $k\in\mathbb Z$. If a maximizer passes through that bin, the value $V_k$ restricted to this condition equals $V$. Given either half, $V_k$ is computed in the other half using offsets supplied on this bin by the conditioned part, discarding infeasible sites. By (K9) with parameter $C(R+|k|+1)$ we obtain
$$
 \mathbb P(G,V_k\in E)
 \le C_R(1+|k|)^P \mathbb P(G)\,|E|/A .
 \tag{K15}
$$
This use includes extreme bins since (K9) allowed arbitrary window size. If $V_k\in E$ then two pieces, one from each endpoint window, have scores summing to at least $-D A$. For sufficiently large $|k|$, one of the bounds (K1) applied separately in each half must have prefactor at least $c_R|k|$. Here one may use (K1) at the length of that half, which is a record with changed constants, centering and rescaling to the original coordinate. The failure of the score bound with the stated threshold depends only on that half. Apply (K15) with each such event and combine by the geometric mean with (K15) for the given event $G$. Summing the resulting stretched exponential weights proves (K11).

With the density lower bound this permits requiring any fixed finite number of sufficiently likely half events at arbitrarily small fractional loss on every $E$ in the stated range. Use (K2) in both halves, through a middle point nearest $x=0$, to give a common lower bound $-C A$ on all full kernels between the windows. By (K1) from either end all maximizing midpoints then lie in a fixed larger interval except at another arbitrarily small fractional loss. Require the spatial moduli (K2) on that larger interval in both halves. Compare two full scores by using a maximizing midpoint for either as candidate for the other. The resulting oscillation over the two small windows is at most $C A(4\nu)^\theta$ with fixed constants, where the radii bound is $\nu$. Take $\nu$ sufficiently small. Since $V-m_*$ lies between the least and greatest scores there by testing the best offsets and using the upper bound on every offset, (K12) follows. All loss estimates apply uniformly to any Borel test $E$, proving the stated density version.


## 4. Restriction to a spatial tube

Fix $D_2>\theta_0>0$ and call $|x|\le D_2$ the tube. Use any two finite lists at $s,t$, with any real offsets fixed independently of the weights *in* the tube on layers $(s,t]$. Compute $V_{\rm tube}$ using paths confined to it. A finite attainment is interior when the attaining path lies in $|x|\le D_2-\theta_0$ throughout, including at the cuts.

**Corollary 3.** At fixed $R,D_2,\theta_0$, for every Borel $E\subset\mathbb R$,
$$
 \mathbb P\{V_{\rm tube}\in E,\ \text{some interior attainment}\}
 \le C |E|/A .
 \tag{K16}
$$
The probability can be taken conditionally on the given lists and exterior when these are fixed before sampling the independent tube weights.

**Proof.** Put $\tau=t-s$. Assume $T$ large since otherwise one counted layer supplies the bound. In disjoint successive intervals of lengths $h_i=\lfloor 2^{-i}\tau\rfloor$, $1\le i\le J=\lfloor(\log_2 T)/2\rfloor$, supply new independent exterior weights to the original tube, obtaining independent full arrays. The following event depends just on that interval's full array. Every full kernel between sites in $|x|\le D_2-\theta_0$ on its two cuts agrees with the corresponding restricted kernel. We call this success.

Failure at index $i$ has probability at most $C_q 2^{-q i}$ for every fixed $q$. Indeed by (E5), $w_{h_i}\le C 2^{-\kappa i} W$. Launch two stationary rays from the output cut nearest $x=\pm(D_2-\theta_0/2)$ in backward time, using the central label and extending the array independently for this estimate. By (PF16) through row $h_i$, except with probability $C\exp(-c 2^{\theta i})$ these stay strictly between the smaller and larger boundaries on their own sides. The confinement test of existence of such maximizing segments is on the interval alone. Any maximizing path between the smaller windows then stays confined. An excursion beyond a segment would force two intersections and would contradict almost sure uniqueness on the intervening pair of vertices. Impossible pairs agree automatically.

On the event in (K16), further restricting both cuts of interval $i$ to the smaller windows leaves the value unchanged. On success we can use the full kernels on that interval. Condition on all data except the corresponding full array, including the original exterior, which the experiment has replaced there. The portions before and after the interval provide fixed offsets at the cuts, with infeasible entries discarded. The conditional probability of this full-array value lying in $E$ is at most $C 2^{P i}|E|/A$ by (K9) with the original $T$ and parameter $C_{R,D_2}2^i$. Take the first success. For $i\ge2$ the preceding failure is measurable in the conditioning, giving a multiplier $C_q 2^{-q(i-1)}$. For no success we must retain a factor $|E|$ even for very short intervals $E$. The last interval fails with probability $C_q 2^{-qJ}$, and conditional on that interval one can bound the finite density by $C_{D_2} T$ using one counted layer elsewhere in the tube. Thus this case contributes at most $C_q 2^{-qJ} T|E|$. Taking $q>P+6$ and using $A\le C T$ proves (K16).

