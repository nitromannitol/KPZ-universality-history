# A cubic observation scale under a finite predictor estimate

Use i.i.d. uniform $[0,1]$ weights, the smallest maximizer $t$ of $g(t,1-t)+(t-1/2)^2$, the Busemann limit $B$ in direction $(t,1-t)$ and $I_j=B(je_1,(j+1)e_1)$. Take [01](../../main/results/01-moments/proof.md) with the preprint input as recorded, [the fixed-cone estimate (DC12)](../../main/notes/corner/REPORT.md), and [07 (O9)](../../main/results/07-variation/proof.md) from R31 exactly at its recorded scope. We use the upper-row coding bound [the information estimate, (EN1)–(EN3)](../../results/information/proof.md), with the same dependencies. Use natural logarithms.

Choose one orientation throughout, $Z_i=I_{i-1}$ or $Z_i=I_{-i}$. Put
$$
 U_n=\sum_{i=1}^n(Z_i-\mu_1),\quad\mu_1=\mathbb E I_0,\quad
 v(n)=\mathbb E U_n^2,\quad
 \mathcal P_m=\sigma(Z_i:1-m\leq i\leq0),\quad \mathcal P=\sigma(Z_i:i\leq0),
$$
$$
 b_n(m)=\|\mathbb E[U_n\mid\mathcal P_m]\|_2,\qquad
 b_n=\|\mathbb E[U_n\mid\mathcal P]\|_2.
$$
Write $h$ for differential entropy and $\mathsf I$ for mutual information.

**Theorem 1.** Author proof under the stated inputs and the additional assumption $v(l)\leq C_0 l$ for all $l\geq1$. For all $n,m\geq1$,
$$
 \mathsf I((Z_1,\ldots,Z_n);\mathcal P\mid\mathcal P_m)
 \leq C n m^{-1/3}\log^3(2m). \tag{FH1}
$$

**Theorem 2.** Author proof conditional on a finite-history hypothesis. For positive integers $m(n)\geq n^3$ assume for some $0\leq a<1/2$ that
$$
 b_n(m(n))\leq K n^a\qquad(n=1,2,4,\ldots). \tag{FH2}
$$
Then $v(l)\leq C l$ for all $l$. For $2<p<4(1-a)$, put $\lambda=\log(\sqrt{p-1})/\log 3$, $\kappa=1/2-1/p$. At every dyadic $n$,
$$
 b_n\leq K n^a+C_p\sqrt n\log^\lambda(2n)
    \big(nm(n)^{-1/3}\log^3(2m(n))\big)^\kappa. \tag{FH3}
$$
Consequently the following implications hold.

1. For $m(n)=\lceil n^q\rceil$ with any fixed $q>3$, a power bound below $1/2$ in (FH2) is equivalent to a full power bound below $1/2$, allowing a change in exponent. For any $q>7$ the equivalence also holds for strict powers below $1/3$.
2. For $a\leq1/3$ one may take $m(n)=\lceil n^3\log^{42}(2n)\rceil\vee n^3$ in (FH2) to obtain full projective summability and the positive Brownian functional limit. The implications for positivity use [04 (P2)](../../main/results/04-spread/proof.md) for $a<1/3$ and [the endpoint result (CP1)](../../results/endpoint/proof.md) at equality.

The initial hypothesis (FH2) remains open. The estimate improves [the finite-history comparison](../../results/information/finite.md) by using its implied variance bound to take a deeper separating slab. A coupling error for an entire half-ray is priced in entropy one finite block at a time, starting at the greatest distance.

## 1. A separating slab

For positive integers $s,T$ let $\mathcal R_T$ denote all weights on rows at least $T$, and put $\mathcal H_0=\sigma(I_i:i\geq0)$. For any fixed integer $r\geq1$ take
$$
 T=\max(1,\lfloor r^{4/3}/\log(2r)\rfloor).
$$
In what follows $s\geq r$. Let $\rho=t/(1-t)$. For a recovering path from $(x,0)$ denote its vertices by $(x+u,y)$. We claim
$$
 \mathbb P(\exists (x+u,y)\text{ on the path},\ 0\leq y<T,\ |u-\rho y|\geq s/2)
 \leq C T^2s^{-3}\log^2(2s). \tag{FH4}
$$

**Step 1, proved.** For $s\geq T$, such a vertex has $u+y\geq c s$. If $u+y\leq2s/(1-t)$, the identity
$$
 |u/(u+y)-t|=(1-t)|u-\rho y|/(u+y)
$$
gives a deviation bounded below by a fixed positive constant. Otherwise $y<T\leq s$ gives the same conclusion. Summing (DC12) over lengths gives any inverse power of $s$. For $s<T$ apply this argument at $s=T$ to discard, with arbitrary powers of $T^{-1}$, paths with displacement before entrance exceeding $C T$ for a sufficiently large $C$. The entrance column is that of the preceding vertex. Almost sure finiteness of the first entrance follows from the finite-run estimate of 01 at every starting site. Work at $x=0$ by stationarity.

For $0\leq k\leq C T$ let $G(k)$ be the maximum from $(0,0)$ that enters row $T$ at $(k,T)$, including all weights before that entrance. Put $k_0=\lfloor\rho T\rfloor$, $\mu_2=\mathbb E B(0,e_2)$, and
$$
 F(k)=B((k_0,T),(k,T))-\mu_1(k-k_0).
$$
The recovering path maximizes the score $G(k)-\mu_1 k-\mu_2T-F(k)$ by domination and additivity. Its score at $k_0$ as a competitor is bounded below by $-C'\sqrt T\log(2T)$ except on an event of probability $O_A(T^{-A})$ for every fixed $A$. Indeed $G(k_0)$ is the ordinary last-passage value to $(k_0,T-1)$ plus its terminal weight, and the shape at $(k_0,T-1)$ differs by a bounded amount from $\mu_1k_0+\mu_2T$ by contact and local Lipschitz continuity. Apply (M3) of 01.

For all points $z=(u,y)$ and $w=(k,T)$ with $0\leq u\leq k\leq C T$, $0\leq y<T$, simultaneously,
$$
 L(0,z)+L(z,w)\leq g(z)+g(w-z)+C'\sqrt T\log(2T)
$$
outside an event of the same order by (M3) and a polynomial union bound. Here $L$ omits its terminal weight. The quadratic contact gives
$$
 \mu_1 u+\mu_2 y-g(u,y)\geq(1-t)^2(u-\rho y)^2/(u+y)
$$
for $u+y>0$, and the analogous deficit for $(k,T)$. The shape upper plane is valid also for $w-z$. Thus a path through a vertex violating the strip bound, with entrance at $k$, has score at most
$$
 -c\max(s,|k-k_0|)^2/T+C'\sqrt T\log(2T)-F(k).
$$
To see the bound for $|k-k_0|$, also use the unsplit path bound $L(0,w)\leq g(w)+C'\sqrt T\log(2T)$ from $z=0$. Constants absorb the rounding of $k_0$. For large $r$, $\sqrt T\log(2T)=o(r^2/T)$ by the choice of $T$. A violating recovering path therefore requires $|F(k)|\geq c'\max(s,|k-k_0|)^2/T$.

Under $v(l)\leq C_0 l$, the squared second norm of $\max_{|k-k_0|\leq l}|F(k)|$ is bounded by $C l\log^2(2l)$. For each of the two sides, round $l$ up to a power of two. Each partial sum is a sum of at most one aligned interval per dyadic length. At each length the squared second norm of the maximum is bounded by the sum of the variances, at most $2C_0 l$. Add the norms first and then square. Apply Chebyshev up to radius $s$ and then on dyadic annuli of radii $2^j s$. The sum is at most $C T^2 s^{-3}\log^2(2s)$, proving (FH4) after increasing constants at bounded $r$.

**Step 2, proved.** Split the slab at $u=\rho y-s/2$, in absolute column coordinates. Independently refresh the weights to the right of this line, including it, for a left copy. Independently refresh the weights strictly to its left for a right copy. Retain all upper rows. Conditional on $\mathcal R_T$ the left ray $(I_i:i<-s)$ from the left copy and the right ray $(I_i:i\geq0)$ from the right copy are independent and have the original conditional marginal laws. The probability that either differs anywhere from the original ray is at most the bound in (FH4) with a larger constant. Indeed apply (FH4) at the nearest starts $-s,0$ in their respective copies and in the original. Ordered recovering paths stay ordered on every row by planarity and uniqueness. Outside the exceptional event all paths for a ray use only the unchanged part of the slab. Their scores relative to a common upper reference agree by comparison of the original and new maximizers, since the terminal profile uses only upper rows. Uniqueness follows by conditioning on levels strictly after the two successor vertices and using their independent continuous weights.

## 2. The cost of the coupling in entropy

**Step 3, proved.** Let $A$ be a contiguous block of $k\geq1$ increments ending at index $-r-1$. We prove
$$
 \mathsf I(A;\mathcal H_0\mid\mathcal R_T)
 \leq C T^2 r^{-2}\log^3(2k+2r). \tag{FH5}
$$
Decompose $A$ into chunks $X$ of length $l\leq s$ ending at index $-s-1$, for $s=r,2r,4r,\ldots$, with only the farthest chunk possibly shortened. Reveal them from farthest to nearest. Denote the already revealed farther-left block by $V$. For the current term use the coupling of Step 2 at distance $s$. Write $H$ for the entire observed right ray and use primes for the independent conditional copies. Let $E$ be the event that $(X,V,H)\ne(X',V',H')$, with probability $p$. The coupling keeps $\mathcal R_T$ unchanged. We prove
$$
 \mathsf I(X;H\mid V,\mathcal R_T)\leq C l p\log(e k/p), \tag{FH6}
$$
with zero for $p=0$.

The entropy difference to bound is
$$
 h(X'\mid V',H',\mathcal R_T)-h(X\mid V,H,\mathcal R_T).
$$
Indeed the primed conditional laws of the two rays are independent and $(X',V',\mathcal R_T)$ has the original marginal. On further conditioning both terms on $E$ the contributions on $E^c$ coincide. The upper entropy can increase relative to its further conditioned value by at most the binary entropy $H_2(p)$, and the original lower entropy is at least its further conditioned value. On $E$ the primed conditional entropy is bounded above by $\frac l2\log(C/p)$ by the second moment bound and the Gaussian entropy inequality.

For the lower bound on $E$, further condition on $\mathcal D$, all original weights except the bottom weights at the sites of $X,V$. This fixes $H,\mathcal R_T$. Given $\mathcal D$ the output vector $(V,X)$ has density one on a feasible set, by the invertible triangular recursion of [(EN2), Step 1](../../results/information/proof.md). Explicitly, if $J_i=B((i,0),(i,1))$ and $A_i^1=B((i,1),(i+1,1))$, one reconstructs from the right endpoint $b$ using
$$
 J_i=J_b+\sum_{j=i}^{b-1}(I_j-A_j^1),\qquad \omega_{(i,0)}=\min(I_i,J_i).
$$
The map in reverse order is successive translation in each coordinate. Let $\delta$ be the minimum distance of all these original bottom weights to $\{0,1\}$. Keeping $V$ fixed, changing each entry of $X$ by at most $\delta/(2l)$ changes every $J_i$ and each reconstructed weight by at most $\delta/2$. The feasible fiber therefore contains a cube of volume $(\delta/l)^l$. The conditional density $f$ of $X$ given $V,\mathcal D$ is constant on this fiber and satisfies $\log f(X)\leq l\log(l/\delta)$ almost surely.

Put $q=\mathbb P(E\mid V,\mathcal D)$. On $E$ the further conditional density is at most $f/q$. Hence the conditional entropy on $E$ multiplied by $p$ is bounded below by
$$
 -l\,\mathbb E[\mathbf1_E\log(l/\delta)]+\mathbb E[q\log q]
 \geq -C l p\log(e k/p).
$$
Indeed $\mathbb P(\delta\leq u)\leq2ku$ gives $\mathbb E[\mathbf1_E\log(1/\delta)]\leq p\log(2k/p)+p$ by integrating $\min(p,2ke^{-v})$ over $v\geq0$. Use convexity of $q\log q$ and $l\leq k$. The same finite entropy bounds apply without conditioning on $E$, and to the primed law, ensuring the entropy differences are well-defined. Together with the binary entropy cost this proves (FH6).

By (FH4), $p\leq C T^2 s^{-3}\log^2(2s)$. If this bound is smaller than one it is at least $c s^{-3}$ by increasing the constant. Monotonicity of $p\log(e k/p)$ on $[0,1]$ therefore gives a bound $C T^2 s^{-3}\log^3(2k+2r)$ for that term since $s\leq k+r$. Multiply by $l\leq s$ and sum over dyadic $s$ to obtain (FH5).

## 3. Finite histories

**Step 4, proved.** Put $h_*=h(I_0\mid\mathcal H_1)$ where $\mathcal H_j=\sigma(I_i:i\geq j)$, and $e(l)=h(I_0,\ldots,I_{l-1})-l h_*$. The entropy rate in either orientation equals $h_*$ by the chain rule and stationarity. Indeed the first-coordinate entropies with finite adjacent conditioning decrease to those with infinite conditioning, and their averages equal the same normalized block entropies. Finite block entropies lie between zero and a linear upper bound by the triangular density estimate and second moments. Thus $e(l)$ is the information between a block and either adjacent infinite ray. We show
$$
 e(l)\leq C l^{2/3}\log^3(2l). \tag{FH7}
$$

Take $k$ dyadic and set $A=(I_{-2k},\ldots,I_{-k-1})$, $D=(I_{-k},\ldots,I_{-1})$. Write $H$ for the ray starting at zero. By the chain rule,
$$
 e(2k)\leq \mathsf I(A;H)+e(k)+\mathsf I(D;A\mid H).
$$
For the first term take $r=k$ in (FH5). Then
$$
 \mathsf I(A;H)\leq \mathsf I(A;\mathcal R_T)+\mathsf I(A;H\mid\mathcal R_T)
 \leq C k^{2/3}\log^3(2k).
$$
For the upper-row term use the unconditional finite-block bound directly. In [(EN2)–(EN3)](../../results/information/proof.md) take $n=k$, $\delta=T^{-1/4}$. The mean number of active runs is at most $1+C k T^{-1/4}\log(2T)$ by (O9), and the mean entrance displacement is at most $C(T+1)^2$ by (M1), as in the proof of (EN10). The first coding cost is $O(\log(2+k+T^2+k/\delta))$, and the remaining cost is at most $C(1+k T^{-1/4}\log(2T))\log(2+k+T^2+k/\delta)+4k\delta$. These bounds give the claimed order.

For the last term reveal $D$ starting at its right end in groups a distance $r=k/2,k/4,\ldots,1$ from $A$. Each group is $(I_{-k+r},\ldots,I_{-k+2r-1})$ and is observed with its entire adjacent right ray $H_r'$ already given. For this group $G$, take $T$ from Step 1 at its own $r$. By (EN1) and (FH5), after translation,
$$
 \begin{aligned}
 \mathsf I(G;A\mid H_r')
 &\leq \mathsf I(G;\mathcal R_T\mid H_r')
       +\mathsf I((G,H_r');A\mid\mathcal R_T)\\
 &\leq C r T^{-1/4}\log^2(2T)+C T^2 r^{-2}\log^3(2k+2r)\\
 &\leq C r^{2/3}\log^3(2k).
 \end{aligned}
$$
The single remaining site $I_{-k}$ costs at most $C\log(2k)$ by the same fiber argument in Step 3 with $l=1$ and $k+1$ weights, upper bounding the initial entropy by $h(I_0)$. Summing gives $e(2k)\leq e(k)+C k^{2/3}\log^3(2k)$. Iteration proves (FH7) for dyadic $l$, and monotonicity gives it for all $l$.

For either orientation the excess conditional entropies $u_j=h(Z_1\mid\mathcal P_j)-h_*$ are nonincreasing, nonnegative, and sum over $0\leq j<m$ to $e(m)$, taking $\mathcal P_0$ trivial. Thus $u_m\leq e(m)/m$. The left side of (FH1) is $\sum_{j=m}^{m+n-1}u_j$, proving Theorem 1.

**Step 5, proved under (FH2).** The adjacent-block comparison
$$
 \left|\sqrt{v(2n)/(2n)}-\sqrt{v(n)/n}\right|\leq b_n(m(n))/\sqrt n
$$
holds at dyadic $n$ since $m(n)\geq n$ and one may condition the second block on the first one. Indeed the difference of the normalized variances is bounded by $\sqrt{v(n)}b_n(m(n))/n$ by Cauchy–Schwarz, and division gives the claim when the sum of square roots is positive. Sum the geometric bound from (FH2), then use the triangle inequality on a binary decomposition for general lengths. This gives $v(l)\leq C l$.

The moment argument of [the finite-history estimate, Steps 1 and 2](../../results/information/finite.md) applies unchanged except for taking the first dyadic block length $r_0=2^{\lceil j/3\rceil}$ at $n=2^j$. In detail, any prediction of a centered dyadic block of length $r$ from at most $m(r)$ preceding observations has norm in $L^p$ at most $C_p r^{1-2(1-a)/p}=C_p r^{1/2-\eta}$ with $\eta>0$, by (FH2), clipping at a constant times $r$, and the superpolynomial tail of the uncentered block at that level in [the corner comparison, Lemma 2(a)](../../results/corner.md). Indeed its squared second norm is $O(r^{2a})$ and its excess after clipping has bounded $p$th moment by conditional Jensen and the $2p$th moment bound in 01. At lengths $r\geq r_0$ the available history covers the sample. Denote the predictions of successive blocks given the sample up to their starts by $B_{i,r}$, indexing from zero. The centered sums minus these predictions are martingale differences at length $r_0$. For consecutive pairs at each length $r_0\leq r<n$, the sums $B_{2i,r}+B_{2i+1,r}-B_{i,2r}$ are also martingale differences over the consecutive double blocks by the tower property. All these lists sum to $U_n$ by telescoping. For martingale differences $D_i$ use $\|\sum D_i\|_p^2\leq(p-1)\sum\|D_i\|_p^2$ as proved in (FW3) there. Thus $D(j)=\|U_{2^j}\|_p/\sqrt{2^j}$ obeys
$$
 D(j)\leq\sqrt{p-1}D(\lceil j/3\rceil)+C_p\sum_{r\geq r_0,\ r\text{ dyadic}}r^{-\eta}.
$$
Iteration yields $\|U_n\|_p\leq C_p\sqrt n\log^\lambda(2n)$ on dyadic lengths.

The expected squared total variation distance $\Delta$ between the conditional block laws given $\mathcal P$ and $\mathcal P_m$ is at most $L=C n m^{-1/3}\log^3(2m)$ by (FH1) and the Bernoulli relative entropy inequality. For $0<L<1$ clip the block sum at $L^{-1/p}\|U_n\|_p$. The $L^2$ difference of the two clipped means is bounded by twice this clipping level times $\sqrt L$. The two tails together cost at most $2\|U_n\|_p L^{1/2-1/p}$ by the $p$th moment and conditional contraction. The zero-norm and $L\geq1$ cases are immediate. This proves (FH3).

For $q>3$ the second term in (FH3) saves a power $\kappa(q/3-1)>0$ up to logarithms. If $a<1/3$, one can choose $p=8/3$, giving $\kappa=1/8$ and a saving strictly above $1/6$ when $q>7$. The converses use conditional contraction. For $a\leq1/3$ and the logarithmic window in part 2 use $p=21/8$, giving $\kappa=5/42$, $\lambda=\log(13/8)/\log9<1/4$. The second summand of (FH3) divided by $\sqrt n$ is at most $C\log^{\lambda-11\kappa}(2n)$, summable on dyadic indices since $11\kappa-\lambda>1$. Thus [the implication note](../../results/implication.md) gives full projective summability and the Brownian functional limit with a possibly zero variance. If that variance were zero, backward summation of the adjacent-block comparison gives $\sqrt{v(n)}=O(n^a)$ on dyadic lengths, hence also at arbitrary lengths by binary decomposition if $a>0$, and $O(\log(2n))$ if $a=0$. This contradicts (P2) for $a<1/3$ and (CP1) at equality. $\square$
