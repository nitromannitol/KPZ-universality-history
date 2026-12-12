# Two disjoint intervals of means

Use the selected mean $a$ and notation of [the rank estimate](ranks.md), replacing the three means by
$$
 a_0<a_1\le a_2<a_3,\qquad
 d_U=a_1-a_0,\quad d_V=a_3-a_2,\quad d=a_3-a_0 .
$$
All labels lie in a sufficiently small fixed compact neighborhood of $a$. For $i=0,1,2,3$ write $B^i=B_{a_i}$ and $b_i=b(a_i)$. The nonnegative increments $U$ are those of $B^1-B^0$ and $V$ of $B^3-B^2$ on horizontal intervals. Define
$$
 \lambda=\frac{b_0-b_1}{d_U}-\frac{b_2-b_3}{d_V},\qquad
 L=\log(2K+2/d_U+2/d_V).
$$

**Theorem 13. Author proof pending check.** Fix $0<\sigma<1$, $C_0<\infty$. For some $C,B<\infty$ and $\eta>0$ depending on these choices and the model, if $\max_i|a_i-a|\le C_0 K^{-\sigma}$ then for all $1\le m,n\le K$,
$$
 \mathbb E[V[-m,0)U[0,n)]\le
 C\min(m,n)d_Ud_V\lambda\,
 K^{1-\eta}\{\Lambda_a(K)+K\max_i|a_i-a|\}^2 L^B .
 \tag{CS63}
$$
The intervals of means can have a gap and can omit the selected mean. With $a_1\le a\le a_2$ one has $\lambda\le C d$. In general $\lambda\le C\max_i|a_i-a|$ in this neighborhood.

For example put $K=m=n$. In this notation $Q(p,q)=\operatorname{Cov}(B_p(-Ke_1,0),B_q(0,Ke_1))$. Then
$$
 \begin{split}
 0\le {}&\frac{Q(a_3,a_1)-Q(a_2,a_1)-Q(a_3,a_0)+Q(a_2,a_0)}
                {K^2 d_U d_V}+1\\
 \le {}& C K^{-\eta}\lambda
       \{\Lambda_a(K)+K\max_i|a_i-a|\}^2 L^B.
 \end{split}
 \tag{CS64}
$$
The bound gives a region of negative mixed differences of $Q$ in diverging label order. The signs of $Q(a,a)$ and its growth with $K$ do not follow from this local comparison.

## Proof

**Step 1. Transport of the intersection, author proof.** Set $u=B^0(\cdot,0)-B^1(\cdot,0)$ and $v=B^2(\cdot,0)-B^3(\cdot,0)$. Use the antidiagonal ranks $s,r$, indices $X_h,Y_h$ and interval $A_h=(Y_h,X_h]$ of [the proof of (CS40)](ranks.md), determined by $u\le s$ and $v>r$. Endpoint ties are null in the ranks. Define the two propagated heights
$$
 H_L(z)=\max(B^2(z,0),B^3(z,0)+r),\qquad
 H_R(z)=\max(B^1(z,0),B^0(z,0)-s).
$$
The label $2$ wins in $H_L$ on $\{i>Y_h\}$ and $1$ wins in $H_R$ on $\{i\le X_h\}$. At a site in $A_h$, the ray at $2$ stays strictly right of $Y$ at every earlier depth, and the ray at $1$ stays weakly left of $X$ there by the two recursions. The ray at $2$ lies weakly left of the ray at $1$ on common levels since horizontal means are ordered. Thus **both** rays stay inside the intersection at every earlier depth. In particular emptiness persists in descent and both rank indices still decrease by zero or one at each step.

The same flux calculation as (CS41), now with $U^R=I^1-I^0$, $U^L=J^0-J^1$, $V^R=I^3-I^2$, $V^L=J^2-J^3$, gives death intensity $F=d_Ud_V\lambda$. Indeed $U^R>0$ forces $I^1>\omega$, hence $J^1=J^2=J^3=\omega$, so the zero product in the constant-difference calculation is still zero. Existence of ranks follows by the same spatial ergodic theorem.

For any contact $\rho_p$ of a label $p$ in the neighborhood and any other label $q$ there,
$$
 b(q)-b(p)+(q-p)\rho_p\ge c |q-p|^\nu
$$
for a fixed finite $\nu\ge2$, by the test proving the lower bound in (CS42) and uniform (PF15). Take $p=(a_1+a_2)/2$. Convexity gives
$$
 b_0-b_1-d_U\rho_p\ge c d_U^\nu,\qquad
 b_3-b_2+d_V\rho_p\ge c d_V^\nu .
$$
For the first use the difference over $[p-d_U,p]$ and for the second over $[p,p+d_V]$. These are the two deterministic margins for the test of the gap at depth $T$ in (CS43). Test near $-T(\rho_p,1)/(1+\rho_p)$. The proof of (CS43) now gives the same conclusion with $d_0,d_2$ there replaced by $d_U,d_V$. In particular $F$ has a polynomial lower bound in $\min(d_U,d_V)$. The upper bound on $\lambda$ follows since all contact ratios satisfy $|\rho_q-\rho|\le C|q-a|$. For the latter inequality combine the selected lower tangent gap and evaluation of the two supports at $\rho,\rho_q$. The two secant ratios in $\lambda$ lie between the corresponding contact ratios.

**Step 2. Testing a thin interval, author proof.** Use $k=2K$ in (CS44) and the centered difference of $H_L$ for each test $X_{h,i}$ there. As before use the center $a-b(a)$. The gap is bounded in every required tail by (PF7), (PF16) with scale $C\{\Lambda_a(k)+k\max_i |a_i-a|\}$ apart from the usual logarithmic factor. For a scored weight in $A_h$ the two favorable sides $\{i>Y\}$ and $\{i\le X\}$ each expand at all later depths on increasing that weight. Indeed a path through the scored site has the winning label on the prescribed side for each of the two heights. At a visit, while the width stays at most $k$, each old reference $i-k$ remains at or to the left of $Y$. Its $H_L$ height is unchanged since its winning label is then $3$, and a winning path through the scored site would use label $2$. At the center the maximizing path of $H_L$ uses label $2$ and stays in $A$ throughout by Step 1. Thus all integration by parts and monotonicity assertions for (CS44) remain valid. This is why one uses only $H_L$ in the measured height difference.

**Step 3. Using the fixed mark, author proof.** Choose $0<\tau<\min(1/3,\sigma)$ and take $H=\lfloor k^\tau\rfloor$ for $k\ge\log^{B_2}(2T)$ with $B_2$ sufficiently large. Use the finite mark of [the proof of (CS35)](marked.md) for the selected mean $a$. Even the rays at mean $a_2$ satisfy the requirements of this same mark. To verify this, $|a_2-a|\le C H^{-1}$, and the vertical means differ by at most $C H^{-1}$ as well. Moreover $w_{6H}(a_2)\le C H^{1-\delta}$ for some fixed $\delta>0$. In fact each cheap displacement $j$ at $a_2$ is $O(H)$ by (TU1) and (TU3) with the linear deficit bound there. Its centered mean cost at $a$ is at most $2 A_{6H}(a_2)+C$. The lower tangent gap at the selected mean bounds $|j-6H\rho|$ by $C H^{3/4}\log^{1/4}(2H)$ by (TU1).

Consequently the ray at $a_2$ from any prescribed start reaches row $6H$ in $C H$ steps except on stretched exponential error by (PF16). Its prefix reward centered at $a_2$ for every relative row $j\in[H,6H]$ has absolute value at most $H^{2/3}/2$ with the same error bound, by the argument with (PF16)–(PF17) in [the marked proof](marked.md), uniform on the compact interval. Centering instead at $a$ costs only $O(1)$ on the length event, so the ray passes (ET1). Thus (ET2) can be used with the original selected parameters in all windows. The simultaneous mark count on intervals of width $k+C H$ uses the same finite dependence bound $C(H+1)\exp(-c k H^{-1-\gamma})$. This yields (CS32) with $\eta=\tau\gamma>0$ after taking $B_2$ sufficiently large and scoring all sites in the smaller range of $k$ as before.

The rest of (CS44) and the count from death (CS45) apply with these changes. Returning to horizontal increments as in Step 5 of [the rank proof](ranks.md) proves (CS63). Expanding the covariance and subtracting the product of the means proves (CS64).

**Scope.** The factor $L^B$ has not been removed. In particular (CS64) for shrinking intervals does not by itself give an upper bound for a mixed derivative at a prescribed label pair. The angular region where (CS64) forces a negative mixed difference may be much smaller than the region where independence of translated increments can be obtained by separating their rays.

