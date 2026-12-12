# Abel predictors and the information added by upper rows

Use independent uniform $[0,1]$ weights on $\mathbb Z^2$ and the stationary Busemann cocycle $B$ at $(t,1-t)$ for the smallest maximizer $t=t_*$ of $g(s,1-s)+(s-1/2)^2$. We use [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md) for point-to-point identification, additivity, recovery and moments. Put $I_i^j=B((i,j),(i+1,j))$, $\mu_l=\mathbb E B(0,e_l)$, $X_i=I_i^0-\mu_1$, $Y=(I_i^0)_{i\geq0}$, $\mathcal H_m=\sigma(I_i^0:i\geq m)$ and
$$
 b_n=\left\|\mathbb E\left[\sum_{i=1}^n X_{-i}\ \middle|\ \mathcal H_0\right]\right\|_2\,.
$$
Use the Hilbert space $\mathcal H$ of centered square integrable functions of $Y$. Let $S$ shift the argument by dropping the first site, $P=S^*$, $\Pi=1-SP$, $\mathcal K=\Pi\mathcal H$, $h=X_0$ and
$$
 H(z)=\sum_{j\geq0}\Pi P^j h\, z^j,\qquad |z|<1\,.
$$
We use complex Hilbert spaces with inner product linear in the first argument. The identification of $\mathcal H$ with square summable power series with coefficients in $\mathcal K$ is that of [the projective note, Proposition 3, Step 1](../../main/notes/projective/REPORT.md). In particular $H$ represents $h$, $S$ is multiplication by $z$ and $P$ is the backward shift.

For $0\leq r<1$ define
$$
 L_r=\sum_{j\geq1} r^{j-1}X_{-j},\qquad
 F_r=\mathbb E[L_r\mid\mathcal H_0],\qquad
 u_r=H(r)\in\mathcal K,\qquad
 D(r)=(1-r^2)\mathbb E L_r^2-\|u_r\|_2^2\,.
$$
The norm in $D(r)$ is the norm of a single natural innovation.

**Theorem 1.** Proved under 01. For every $0\leq r<1$ one has
$$
 F_r(z)=\frac{H(z)-H(r)}{z-r},\qquad
 D(r)=(1-r^2)\|F_r\|_2^2
     =\int_{-\pi}^\pi\frac{1-r^2}{|e^{i\theta}-r|^2}
            \|H(e^{i\theta})-H(r)\|_2^2\,\frac{d\theta}{2\pi}\,.
 \tag{WA1}
$$
Write $r_m=1-1/m$ for $m\geq1$. For every dyadic integer $N$ one has the bounds
$$
 \frac{b_N}{\sqrt N}\leq 3\sqrt{D(r_N)},\qquad
 \sqrt{D(r_N)}\leq C\sum_{m\ {\rm dyadic}}
    \sqrt{m/N}\, e^{-m/N}\frac{b_m}{\sqrt m}\,.
 \tag{WA2}
$$
Consequently the natural reversed Maxwell–Woodroofe series is finite exactly when $\sum_{N\ {\rm dyadic}}\sqrt{D(r_N)}<\infty$. For every $a>0$, $b_N=O(N^a)$ at dyadic lengths is equivalent to $D(r_N)=O(N^{2a-1})$ there.

We next identify the gain in estimating $L_r$ from the input ray at level $k$ and the underlying independent strip. Fix $k\geq1$. At each column $i$ write
$$
 C_i=(I_i^k,\omega_{i,0},\ldots,\omega_{i,k-1}),\qquad
 \mathcal G_m=\sigma(C_i:i\geq m),\qquad
 A=(I_i^k)_{i\geq0},\qquad
 J_k=B(0,ke_2)-k\mu_2\,.
$$
Let $\widehat{\mathcal H}=L^2_0(\mathcal G_0)$ have the corresponding Wold representation, with innovation space $\widehat{\mathcal K}$ and shift $\widehat S$. Write $E:\mathcal H\to\widehat{\mathcal H}$ for evaluating an observable on $A$, and $T:\mathcal H\to\widehat{\mathcal H}$ for evaluating it on the output ray $Y$. The dependence on $k$ in the operators and fields is implicit. Write $J_k(z)$ for the Wold series of the actual centered current in $\widehat{\mathcal H}$.

**Theorem 2.** Proved under 01. In Wold coordinates, $E$ is a constant isometric embedding on coefficient spaces, and $T$ acts by an analytic operator multiplier $T(z):\mathcal K\to\widehat{\mathcal K}$ of norm at most one. The difference
$$
 U_{k,r}:=\mathbb E[L_r\mid\mathcal G_0]-\mathbb E[L_r\mid\mathcal H_0]
$$
has the two exact descriptions
$$
 \begin{aligned}
 U_{k,r}(z)&=\frac{T(z)-T(r)}{z-r}u_r\\
 &=E F_r(z)-T(z) F_r(z)-J_k(z)
       +(1-r)\frac{J_k(z)-J_k(r)}{z-r}\,,\\
 (1-r^2)\|U_{k,r}\|_2^2&=\|u_r\|_2^2-\|T(r)u_r\|_2^2\,.
 \end{aligned}
 \tag{WA3}
$$
Let $Q_k(r)$ be the value at $r$ of the Wold series in $\mathcal H$ representing $\mathbb E[J_k\mid A]$. Then
$$
 (1+r)\|U_{k,r}\|_2^2
 =-2\operatorname{Re}\langle Q_k(r),u_r\rangle
  -(1-r)\|J_k(r)\|_2^2\,.
 \tag{WA4}
$$
In particular the inner product on the right has nonpositive real part. The last term in the second line of (WA3) tends to zero in second norm as $r\uparrow1$ at every fixed $k$.

**Theorem 3.** Proved under 01. With $U_{k,r}$ in Theorem 2 there is a constant $C(t)$ with
$$
 \sup_{0\leq r<1}
 \left\|U_{k,r}+J_k+T F_r-E F_r
 \right\|_2
 \leq \|J_k\|_2\leq C(t)k
 \tag{WA5}
$$
and the more precise estimate
$$
 \left\|U_{k,r}+J_k+T F_r-E F_r\right\|_2
 \leq C(t)\, k\left[(1-r)l+
 \left\|\mathbb E[B(0,e_2)-\mu_2\mid\mathcal C_l]\right\|_2\right]
 \qquad(l\geq1)\,,
 \tag{WA6}
$$
where $\mathcal C_l=\sigma(\omega_{i,j}:i\geq l)$ denotes all columns from $l$ onward. If, in addition, [the fixed-cone estimate, (DC12)](../../main/notes/corner/REPORT.md) holds, the first line of [the tilt estimate, (TP1)](../tilt/prediction.md) holds at $p=2$ and [07, (O1)](../../main/results/07-variation/proof.md) holds with the axes exchanged at the recorded R31 scope, then the bound is $C k(\log(2/(1-r)))^{-\gamma}$ with the exponent from (TP1).

The identities isolate the precise innovation $u_r$ whose transfer across the strip controls the additional prediction. The coefficient of the observable $h$ alone at lag zero would give a different quantity. We use a strip at a fixed height.

## Proof of Theorem 1

**Step 1, proved.** Stationarity and the tower property give
$$
 F_r=\sum_{j\geq1}r^{j-1}P^j h=(1-rP)^{-1}Ph\,.
$$
Subtraction of the power series values at $z$ and $r$ gives the first formula of (WA1). The series converge in second norm, and the value at $z=r$ is interpreted by continuity. In the orthogonal decomposition of $L_r$ on the horizontal two-sided space, the innovation at index $-i$, $i\geq1$, is $r^{i-1}$ times the translate there of $u_r$. Indeed only the terms with $j\geq i$ can contribute, and by translation their innovations there have coefficients $\Pi P^{j-i}h$. The remaining projection is $F_r$. Thus
$$
 \mathbb E L_r^2=\|F_r\|_2^2+\|u_r\|_2^2/(1-r^2)\,.
$$
Parseval gives the integral in (WA1) from the divided difference.

**Step 2, proved.** Write $f=Ph$. From $f=(1-rP)F_r$,
$$
 \sum_{j=0}^{N-1}P^j f=(1-P^N)F_r+(1-r)\sum_{j=1}^N P^j F_r\,.
$$
The norm is bounded by $(2+N(1-r))\|F_r\|_2$. Use $r=r_N$ for the first inequality in (WA2). Conversely, by Abel summation and the triangle inequality,
$$
 \|F_r\|_2\leq(1-r)\sum_{n\geq1}r^{n-1}b_n\,.
$$
By subadditivity, $b_n\leq\sum_{m\leq n,\,m\ {\rm dyadic}} b_m$ from the binary expansion. The sum of geometric weights for $n\geq m$ is $r^{m-1}$. With $r=r_N$ this is at most $e e^{-m/N}$, also for $N=1$. Multiplication by $\sqrt{1-r^2}$ proves (WA2). The dyadic kernel $\sqrt{m/N}e^{-m/N}$ is summable uniformly in $m$ over $N$. For the power assertion sum $(m/N)^a e^{-m/N}$ over $m$. The equivalence to the original series uses the subadditive dyadic comparison in [the implication proof, Step 1](../../results/implication.md). $\square$

## Proof of Theorem 2

**Step 1, proved.** By [the first-entrance identity, (Q3)](../queue/proof.md), each output ray and current from column $i$ depend only on $\mathcal G_i$. The input ray has the same law as the output and is independent of the slab weights. The tail of the joint fields $\mathcal G_i$ is trivial by northeast measurability, since they are contained in the independent column tails. Thus the Wold representation applies to both spaces. Both $T$ and $E$ are isometries and intertwine $S$ with $\widehat S$. By independence, $E$ takes input innovations to joint innovations and is a constant multiplier.

For $u\in\mathcal K$ define $T(z)u$ to be the Wold series of $Tu$. Commutation with the shifts gives the multiplier rule for polynomials and then for all square summable series by density, since evaluation inside the disk is bounded by $(1-|z|^2)^{-1/2}$ times the norm. Applying this bound to $T$ on the series $(1-|z|^2)u/(1-\bar z w)$ in variable $w$ gives $\|T(z)u\|\leq\|u\|$. Additivity around the strip and the first-entrance identity imply
$$
 T(z)H(z)=E H(z)+(1-z)J_k(z)\,.
 \tag{WA7}
$$

**Step 2, proved.** The same projection calculation as in Theorem 1, now using $\mathcal G_0$ and the coordinate $Th$, gives for the enlarged predictor the series
$$
 \frac{T(z)H(z)-T(r)H(r)}{z-r}\,.
$$
Subtract $T(z)F_r(z)$ and use (WA1) for the first representation of $U_{k,r}$. The second follows by subtracting the values of (WA7) at $z,r$ and dividing by $z-r$. The residual variance given $\mathcal G_0$ is $\|T(r)H(r)\|_2^2/(1-r^2)$ by the same orthogonal innovation calculation. The difference of the two residual variances is $\|U_{k,r}\|_2^2$ by inclusion of the fields. This proves (WA3). Taking norms in (WA7) at $r$ and using $E^*J_k(r)=Q_k(r)$ proves (WA4). Indeed projection onto the input commutes with both shifts and their adjoints by the constant embedding.

Finally the error in the second line of (WA3) is represented by
$$
 (1-r)\sum_{j\geq1}r^{j-1}(\widehat S^*)^j J_k\,.
$$
Since the norms of the summands before weighting tend to zero by the trivial joint tail, the geometric averages tend to zero in second norm. $\square$

## Proof of Theorem 3

**Step 1, proved.** The displayed geometric average is bounded in norm by $\|J_k\|_2\leq k\|B(0,e_2)-\mu_2\|_2$. Split the sum at $l$. The portion with $j<l$ costs at most $C k(1-r)l$. For each $j\geq l$, the norm of $(\widehat S^*)^j J_k$ is the norm of the expectation of $J_k$ conditional on $\mathcal G_j$. Enlarge the conditioning to $\mathcal C_l$ and split $J_k$ into its $k$ increments. Translation in height preserves $\mathcal C_l$. Thus this part costs at most $k\|\mathbb E[B(0,e_2)-\mu_2\mid\mathcal C_l]\|_2$, proving (WA6).

**Step 2, proved with the additional inputs.** By [the corner comparison, Lemma 2(b)](../../results/corner.md), which uses (DC12), and the first line of (TP1) at $p=2$,
$$
 \|J_k\|_2\leq C k(\log(2k))^{-\gamma}\,.
$$
Indeed the maximal horizontal sum up to $Ck$ has the same bound by the dyadic maximal argument in [the filter estimate, Theorem 2, Step 1](filters.md). The remaining deterministic cost $C\sqrt{k}\log(2k)$ and exceptional sets are absorbed. Let $m=\lceil l^{1/8}\rceil$. Average the first centered vertical increment over the first $m$ vertical translates. Their average has second norm at most $C(\log(2m))^{-\gamma}$. By (O1) with the axes exchanged the conditional mean of the difference from a translate at distance $i<m$ has second norm at most $C \sqrt m\, l^{-1/8}\log^{9/2}(2l)$, absorbed by the same logarithmic bound. This proves that the norm in (WA6) is at most $C(\log(2l))^{-\gamma}$. Take $l=\lceil(1-r)^{-1/2}\rceil$. $\square$

## What remains

The missing estimate for summability is $\sum_{N\ {\rm dyadic}}\sqrt{D(r_N)}<\infty$. In (WA3) the value $u_r$ depends on $r$ and need not be a bounded innovation. The information estimates for a fixed bounded innovation do not supply a uniform upper bound on the prediction itself.
