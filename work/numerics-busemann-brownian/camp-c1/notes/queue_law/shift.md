# Shifted observations and simple conditional poles

Use the stationary queue and the notation of [Theorem 3 in bernoulli.md](bernoulli.md). For $j\geq0$ put
$$
 Y_j h=\mathbb E[\mathbf1_{\{J_0=j\}}h(A_{\leq0})\mid D_{\leq0}],
 \qquad Y(r)=\sum_{j\geq0}r^jY_j\qquad(|r|\leq1).
$$
On sequences $v=(v_b)_{b\geq1}$ of uniformly bounded functions of pasts set
$$
 (Sv)_b=v_{b+1},\qquad
 (Lv)_b=\sum_{j\geq0}Y_j v_{b+j}.
$$

## 1. Shifted inversion

**Lemma 1. Author proof, unreviewed.** $L$ is injective and commutes with $S$. This assertion works for general integer services with $p_0>0$ in the stationary stable fixed point.

Commutation follows directly. Suppose $Lv=0$. On the block of customers $-n+1,\ldots,0$ use the sums $B_i,C_i$, the clipped profile $R_i=(B_i-J_{-n})^+$ and the triangular kernel $T(r,c)$ of [past.md](past.md). For each fixed integer $k\geq1$ and each output profile $c$ with $c_n\leq k-1$, test the coordinate $(Lv)_{k-c_n}$ at $C=c$. By $J_0=J_{-n}+C_n-B_n$,
$$
 0=\sum_{r\leq c}T(r,c)
 \mathbb E[\mathbf1_{\{R=r\}}v_{k+J_{-n}-B_n}(A_{\leq0})].
$$
On each restricted event the index is positive and the expectation is independent of $c$. Invert for all $r_n\leq k-1$ by the nonzero diagonal $p_0^n$. For $r_n>0$ the index is $k-r_n$. Varying $k$ gives every index at every such $r$. For any fixed number of final gaps and each fixed index, those gaps are read from $R$ with probability tending to one as $n$ increases, exactly as in [past.md](past.md). Testing all such cylinders gives $v_b=0$ for every $b$.

## 2. A transfer relation

Return to Bernoulli service. For a bounded past function $h$ write $v(h)_b=X_bh$. By conditioning on the arrival and service pasts,
$$
 (Lv(h))_b=H_b h.
$$
For any $0<|r|<1$ and $c\ne0$, if $Y(r)h=c^{-1}h$ then
$$
 [S-c(qS+pr)L]v(h)=0,
 \qquad X_1 h=cq H_1 h+(p/q)r X_0 h .
 \tag{QS1}
$$
Indeed $X_bY(r)$ computes the output event $D_1=b$ with weight $r^{J_1}$ on $h(A_{\leq1})$. For $b\geq2$ positive idle is necessary, giving $q H_b+p r H_{b-1}$. For $b=1$ positive idle gives $q H_1$. With zero idle, replacing service zero by one increases the terminal sojourn by one, so the other term is $(p/q)r X_0Y(r)$. This proves both identities.

## 3. A necessary algebraic relation for simple poles

**Theorem 4. Author proof, unreviewed.** Assume as in [bernoulli.md](bernoulli.md) that the conditional gap generating functions have a common deterministic denominator and uniformly bounded numerator degree. Suppose the minimal denominator has only simple roots. Let $a_1,\ldots,a_d$ be their reciprocals, $c_i=q+p/a_i$. Then for every $i$ there must be distinct $j,k$ different from $i$ such that
$$
 c_j c_k(q a_i+p a_j a_k)=c_i a_i.
 \tag{QS2}
$$
Thus simple positive real poles alone are impossible at any finite degree. Even allowing complex poles, at least four simple poles are needed.

**Step 1. The initial functions.** As in [bernoulli.md, Step 2](bernoulli.md) the conditional idle generating function is strictly proper, has the same minimal denominator, and none of the $c_i$ vanishes. Thus $d\geq1$, $0<|a_i|<1$ and there are bounded nonzero past functions $g_i$ with
$$
 \sum_i g_i=e,\quad
 H_b e=\sum_i(1-a_i)a_i^b g_i,\quad
 X_b e=\sum_i c_i(1-a_i)a_i^b g_i\quad(b\geq1),\qquad
 q^{-1} X_0 e=\sum_i(1-a_i)g_i .
$$
Applying $L$ to $v(e)$ and comparing the two expansions yields $Y(a_i)g_i=c_i^{-1}g_i$. The comparison uses linear independence of the distinct exponential sequences. In particular if
$$
 T_i=c_i(qS+p a_i),\qquad
 u_i(b)=c_i(1-a_i)a_i^b g_i,\qquad w_i=v(g_i)-u_i,
$$
then $(S-T_i L)w_i=0$ by (QS1) and $T_i$ acts on $u_i$ by the scalar $a_i c_i$. We have $\sum_i w_i=0$.

**Step 2. Pair coefficients.** The operators $S-T_j L$ commute by Lemma 1. Applying their product over $j\ne i$ to $\sum_l w_l=0$ yields
$$
 L^{d-1}\prod_{j\ne i}(T_i-T_j)w_i=0.
$$
Now $T_i-T_j=pq(1/a_i-1/a_j)(S-a_i a_j)$, so Lemma 1 yields
$$
 X_b g_i=c_i(1-a_i)a_i^b g_i+
 \sum_{j\ne i}(a_i a_j)^{b-1}W_{ij}\qquad (b\geq1)
 \tag{QS3}
$$
for bounded functions $W_{ij}$. Indeed the roots of this recurrence are distinct for fixed $i$, and its coefficients are determined by a finite Vandermonde system on bounded functions. The empty product for $d=1$ forces $w_i=0$. Inserting in $(S-T_i L)w_i=0$ gives
$$
 Y(a_i a_j)W_{ij}=(c_i c_j)^{-1}W_{ij}.
 \tag{QS4}
$$
One also has $W_{ji}=-W_{ij}$. In fact at each fixed product $a_i a_j$ the coefficients in $\sum_i w_i$ sum to zero. Among different unordered pairs giving this product, the numbers $c_i c_j$ are distinct since equality would also imply equality of the sums $a_i+a_j$. The eigenspaces in (QS4) for those unordered pairs are therefore linearly independent.

**Step 3. The relation after gap zero.** Substitute (QS3) and (QS4) into the second part of (QS1). This gives
$$
 q^{-1} X_0g_i=c_i(1-a_i)g_i+
 \sum_{j\ne i}\frac{W_{ij}}{a_i a_j c_j}.
$$
Summing in $i$ and using the formula for $X_0e$ yields
$$
 \sum_i \frac{p(1-a_i)^2}{a_i} g_i+
 \sum_{i<j} \frac{1/c_j-1/c_i}{a_i a_j} W_{ij}=0 .
 \tag{QS5}
$$

**Step 4. Comparing at one original parameter.** Apply the sequence map $v$ to (QS5), and then apply the product of operators
$$
 S-c_j c_k(q S+p a_j a_k)L,\qquad j<k.
$$
All terms involving $v(W_{jk})$ vanish by (QS1) and (QS4). By (QS3) each $v(g_i)$ becomes $u_i$ plus terms canceled by the same product, since (QS4) gives the eigenspaces of those exponential sequences. On $u_i$ the factor indexed by $j,k$ gives the multiplier
$$
 a_i-c_j c_k(q a_i+p a_j a_k)/c_i.
$$
The $u_i$ are nonzero and independent by their distinct exponential parameters. All coefficients of the first sum in (QS5) are nonzero. Hence some multiplier vanishes for each $i$. If $i=j$ or $i=k$ this would require $c_l P(a_l)=1$ for the other index $l$, contrary to $c_l P(a_l)-1=pq(1-a_l)^2/a_l$. This proves (QS2).

For positive real parameters choose a largest $a_i$. For any $j,k$ as in (QS2) the affine function of $x$
$$
 c_j c_k(q x+p a_j a_k)-(q x+p)
$$
has positive slope and is strictly positive at $x=a_j$ since $c_kP(a_k)>1$. It cannot vanish at $a_i$. For $d=3$ put $C=c_1 c_2 c_3$ and $T=a_1 a_2 a_3$. Equation (QS2) for each $i$ would give
$$
 (q a_i+p)^2=C(q a_i^2+pT).
$$
The polynomial difference is nonzero since its linear coefficient is $2pq$. It cannot have three distinct roots. Degrees one and two were already excluded by (QS2).

**Scope.** The calculation gives exact necessary conditions. It does not prove that finite sets of four or more complex reciprocals satisfying all the constraints are impossible. Repeated poles of higher degree and arbitrary prediction kernels remain open.
