# The adverse product of two nearby slope differences

Work at the selected direction with horizontal mean $a$ and vertical mean $b=b(a)$, using the common uniform weights, [the scales of 20](../../results/20-profile/proof.md) and [the marked score](marked.md). Let $a_0=a-d_0$, $a_1=a$, $a_2=a+d_2$ where $0<d_0,d_2\le c_0$ and $c_0$ is sufficiently small that the labels lie in a fixed compact interval in $(1/2,\infty)$. For $j=0,1,2$ put $B^j=B_{a_j}$ and $b_j=b(a_j)$. For $x<y$ integers write
$$
 V[x,y)=B^2(xe_1,ye_1)-B^1(xe_1,ye_1),\qquad
 U[x,y)=B^1(xe_1,ye_1)-B^0(xe_1,ye_1).
$$
Set
$$
 d=\max(d_0,d_2),\qquad
 F=d_2(b_0-b)-d_0(b-b_2),\qquad
 L=\log(2K+2/d_0+2/d_2).
$$

**Theorem 10. Author proof pending check.** There are $\eta>0$, $B,C<\infty$ such that
$$
 \mathbb E[V[-m,0)U[0,n)]
 \le C\min(m,n) F K^{1-\eta}
            \{\Lambda_a(K)+dK\}^2 L^B,
 \qquad 1\le m,n\le K .
 \tag{CS40}
$$
Here $F>0$ and $F\le C d_0 d_2 d$. In particular if $d_0=d_2=d$ and $d\le\Lambda_a(K)/K$, this bounds (DT6) in expectation by $C K^{2-\eta}\Lambda_a(K)^2 d^3 L^B$ on any event where the comparisons (DT5) hold. No interval moment hypothesis or upper contact bound is used.

We integrate the number of narrow intervals of the middle label over pairs of ranks. A rank pair has a last live level, as in [the meeting formula (MC7)](../moments/meeting.md). By scoring the visits after a specified initial visit we bound the number of subsequent visits averaged over such initial visits. Counting backwards from the last live level converts this to a bound in terms of the meeting intensity $F$. The estimate concerns the order $V$ on the left and $U$ on the right.

## Ranks on antidiagonal levels

**Step 1. The gaps, author proof.** Use
$$
 u(z)=B^0(z,0)-B^1(z,0),\qquad v(z)=B^1(z,0)-B^2(z,0),\qquad z_i^h=(i,-h-i)
$$
and $\Delta u_i^h=u(z_{i+1}^h)-u(z_i^h)$, with the same notation for $v$. Both functions are nondecreasing to the right and down by monotonicity of the cocycles. Integrate over $\mathcal M=\mathbb P(d\omega)\,ds\,dr$ with $s,r$ real ranks. At each depth $h$ define
$$
 u(z_{X_h}^h)\le s<u(z_{X_h+1}^h),\qquad
 v(z_{Y_h}^h)\le r<v(z_{Y_h+1}^h),\qquad
 N_h=(X_h-Y_h)^+ .
$$
These partitions exist almost surely by ergodicity along $(1,-1)$ with strictly positive means $d_0+b_0-b$ and $d_2+b-b_2$. Translating the environment translates the rank coordinates by random additive constants, preserving $\mathcal M$.

Except on an $\mathcal M$-null set, the function
$$
 H(z)=\max\{ B^2(z,0)+r,\ B^1(z,0),\ B^0(z,0)-s\}
$$
has one maximizing label at every vertex. The middle label wins on level $-h$ exactly in $A_h=(Y_h,X_h]\cap\mathbb Z$, an interval of $N_h$ sites. Each of the three heights and their maximum propagate by the recovery recursion. A winning path at a middle site follows its unique middle-label ray and stays in the middle set up to every higher level. Thus emptiness persists in descent. Also both rank indices decrease by zero or one with each depth step, since $u(z_{i-1}^{h+1})\le u(z_i^h)\le u(z_i^{h+1})$ and likewise for $v$. In particular $N_h$ increases by at most one.

For a death with $Y_h=i$, namely $N_h>0=N_{h+1}$, the required index values are $X_h=i+1$, $Y_h=X_{h+1}=Y_{h+1}=i$. At $z=z_i^{h+1}-e_2$ these give the rank rectangle
$$
 [u(z+e_1+e_2),u(z+e_1))\times
 [v(z+e_2),v(z+e_1+e_2)).
$$
Indeed the four half-open tests above reduce to these two intervals by monotonicity. The area and its expectation are exactly those in [(MC6)](../moments/meeting.md). In this antidiagonal version one needs no assumption of strict support at the outer labels. The proof of [(AD7)](../diffusivity/REPORT.md) uses stationarity, mixing, the common recovery weights and the ordering of the labels. It gives
$$
 \mathcal M\{Y_h=i,\ N_h>0=N_{h+1}\}=F .
 \tag{CS41}
$$
For clarity, let $I_z^j=B^j(z,z+e_1)$, $J_z^j=B^j(z,z+e_2)$. The rectangle area is $(J^0_{z+e_1}-J^1_{z+e_1})(I^2_{z+e_2}-I^1_{z+e_2})$. On one level the differences $\Delta u_i^h,\Delta v_i^h$ split respectively as $U_i^R+U_i^L,V_i^R+V_i^L$, where $R$ denotes the horizontal differences $I^1-I^0,I^2-I^1$ and $L$ the vertical differences $J^0-J^1,J^1-J^2$ at $z_i^{h+1}$. The new variables one level down are $U_i^R+U_{i+1}^L,V_i^R+V_{i+1}^L$. Hence
$$
 \mathbb E[U_0^L V_{j-1}^R - U_0^R V_j^L]
$$
is constant in $j$ by stationarity. Taking $j\to\infty$ gives $F$ by product-field mixing. At $j=0$ the second product vanishes by recovery. The first is the stated area up to translation.

Write $\rho$ for the selected contact ratio. By (PF15) and the lower quadratic contact in (CS12), for small $t$ of either sign one has
$$
 c|t|^\nu\le b(a+t)-b+t\rho\le C t^2
 \tag{CS42}
$$
with some finite $\nu\ge2$. Indeed $G(x)=g(x,1)$ has Hölder derivative of some exponent $\theta>0$ on a compact neighborhood of $\rho$. In the supremum defining $b(a+t)$ test $x=\rho-c_1\operatorname{sgn}(t)|t|^{1/\theta}$ with $c_1$ small, using $G'(\rho)=a$. This gives the lower bound with $\nu=1+1/\theta$, increasing $\nu$ if needed. For the upper bound all possible maximizing points lie on a common compact interval, where $a x+b-G(x)\ge c_2(x-\rho)^2$. Substituting into the supremum gives the upper bound. Since
$$
 F=d_2(b_0-b-d_0\rho)+d_0(b_2-b+d_2\rho),
$$
this proves $0<F\le C d_0 d_2 d$ as well as a polynomial lower bound in $\min(d_0,d_2)$.

## The mass of visits

**Step 2. The initial condition and duration, author proof.** For $k\ge1$ call $1\le N_h\le k$ a visit at depth $h$. Set
$$
 \mathcal A=\{Y_0=0,\ 1\le N_0\le k\},\qquad
 \mathcal V=\mathcal M(\mathcal A)
   =\mathbb E\bigg[\Delta v_0^0\sum_{i=1}^k\Delta u_i^0\bigg].
$$
The initial condition is measurable in the ranks and the levels of coordinate sum at least zero. At fixed environment its rank area has second norm at most $C k$ by the compact-label moment bounds of 20. On $\mathcal A$ we have $0\le r\le v(z_1^0)$, $0\le s\le u(z_{k+1}^0)$. Let
$$
 T=\left\lceil C_0(2k+2/d_0+2/d_2)^{D_0}\right\rceil .
$$
For fixed $C_0,D_0$ sufficiently large one has
$$
 \mathcal M(\mathcal A,\ N_T>0)\le C T^{-12},\qquad T^{-10}\le C F .
 \tag{CS43}
$$
For the first bound choose the vertex $z_i^T$ within bounded distance of $-T(\rho,1)/(1+\rho)$. The expectations of $u(z_i^T),v(z_i^T)$ are, up to bounded errors, $T(b_0-b-d_0\rho)/(1+\rho)$ and $-T(b_2-b+d_2\rho)/(1+\rho)$. By (CS42) their magnitudes both exceed $T^{(1+\beta)/2}$ by taking $D_0,C_0$ large for the uniform exponent $\beta<1$ of (PF2). By (PF2), (PF3) and their transposed versions the respective centered values have every fixed norm bounded by $C_p T^\beta$. The transposed labels are in a fixed compact interval of $(1/2,\infty)$. Also $u(z_{k+1}^0)$ has every fixed norm bounded by $C_p k$ by adding single gradients. Thus except on probability $C T^{-40}$ one has $u(z_i^T)>s$ and $v(z_i^T)<r$ simultaneously for all initial rank pairs in $\mathcal A$. These inequalities leave no possible middle site at depth $T$. The second norm bound on the rank area and Cauchy–Schwarz give the first estimate. The second follows directly from the polynomial lower bound for $F$.

**Step 3. Visits after the initial one, author proof.** With a fixed finite $B$ and $\eta>0$,
$$
 \int_{\mathcal A}\sum_{h=1}^T\mathbf1_{\{1\le N_h\le k\}}\,d\mathcal M
 \le C k^{1-\eta}(\Lambda_a(k)+d k)^2\log^B(2T)\,\mathcal V
      + C T^{-10}.
 \tag{CS44}
$$
We explain the changes to (CS31)–(CS35). Use the test $F_h$ there with $A_h$ and $N_h$ as here, $c_0$ in its definition replaced by $a-b$, and $h_i(s)$ in its definition replaced by $H(z_i^h)$. In the definition of $X_{h,i}$ the difference of the two heights is now the difference of two maxima of three terms. Each individual difference is a centered antidiagonal difference up to an error at most $Cdk$ since $|b_j-b|\le Cd$ by compactness of the contact ratios. By (PF7) the horizontal scale at the shifted means is at most $C(\Lambda_a(k)+dk)$. The vertical scale needed for the tail has the same bound by the proof of (CS22), valid at each of the three deterministic labels with constants uniform on their common compact interval. Use
$$
 R=C_1\{\Lambda_a(k)+d k\}\log^{B_1}(2T)
$$
in the score. On $\mathcal A$ all possible centers at depths $1,\ldots,T$ lie in $[-T,k]$. Thus the gap event in Step 2 of [the marked proof](marked.md) holds simultaneously for all possible centers except on probability $C T^{-60}$, by enlarging constants. Apply the two mark events there in this enlarged region, using the original middle-label rays. All mark failures together cost at most $C T^{-60}$ as well. The number of deterministic windows is still polynomial in $T$. Both good-event tests involving the score-maximizing paths and all gap tests are covered by these events for every initial rank pair simultaneously.

For the integration by parts one tests only depths $1,\ldots,T$. The restriction to $\mathcal A$ uses none of the tested weights. For each fixed upper profile and pair of ranks, at a tested site in $A_h$ an increase of its fresh weight can only enlarge the later middle preimages because a best path through this site uses the middle label there. All previously winning middle paths through it gain the increase. A reference to the left at distance $k$ stays unchanged as long as the center stays in an interval of size at most $k$, by the same order argument as for (CS31). Thus (CS31) applies on $\mathcal A$. Ties at equal labels on slices can be discarded by Lebesgue measure in the ranks and Fubini, and ties between two unclipped center tests are excluded by the fresh continuous center weights conditional on the references. Every successful later center has its full path in the middle-label intervals in all earlier windows. The derivative lower bound there is exactly that in Step 3 of the marked proof. Predictability is unchanged since all heights propagate from the initial level.

Use the binary interval tree of (CS33) on $[1,T]\cap\mathbb Z$. The score cap in each window and the bound (CS32) are unchanged. The score exponential estimate applies conditional on the initial profiles and ranks, since the coefficients are predictable in the independent fresh levels. Its conditional error can be made $C T^{-60}$, contributing $C T^{-60}\mathcal V$ in measure. For the deterministic region events above, integrate over the ranks in $\mathcal A$ and use Cauchy–Schwarz with their area to obtain error $C k T^{-30}$. Repeating (CS34) with measure $\mathbf1_{\mathcal A}\mathcal M$ instead of probability therefore gives the same inequality with error $C T^{-18}$, since $R\le C T^2$ and the score bound is at most $C T^3$. Summing over the at most $C T^2$ pairs of a node and a visit rank, with $m_0$ as in Step 4 of the marked proof, gives (CS44) since the initial live mass is at most $\mathcal V$.

**Step 4. Counting from death, author proof.** Put $q=\lceil 2C k^{1-\eta}(\Lambda_a(k)+d k)^2\log^B(2T)\rceil$, using the leading constant in (CS44). The mass in $\mathcal A$ with at least $q$ further visits before or at $T$ is at most $\mathcal V/2+C T^{-10}$ by (CS44). By (CS43) the mass of pairs still alive at $T$ is at most $C T^{-12}$. Every remaining pair dies in the next $T$ steps and has fewer than $q$ further visits.

This last mass is bounded by $q F$. To see this, partition it by the last live depth $h\in[0,T-1]$ and by $Y_h=i$. Translate $z_i^h$ to the origin and shift both ranks by the corresponding potential values. Summing over $i$ removes the original restriction $Y_0=0$ because each translated pair has exactly one left rank index at depth $-h$. Each translated pair with $Y_0=0$ and $N_0>0=N_1$ occurs at most $q$ times in the remaining sum over $h$, since depth $-h$ must be a visit followed by fewer than $q$ visits through depth zero. This proves the assertion by (CS41). Combining all three bounds and absorbing $T^{-10}$ gives
$$
 \mathcal V\le C F k^{1-\eta}(\Lambda_a(k)+d k)^2\log^B(2T).
 \tag{CS45}
$$

**Step 5. Returning to horizontal increments, author proof.** The left block $V[-m,0)$ is at most $v(0)-v(z_{-m}^0)$ since $v$ is nonincreasing upwards. Similarly $U[0,n)\le u(z_n^0)-u(0)$. These two differences are sums of the respective nonnegative antidiagonal increments. Their product has at most $\min(m,n)$ pairs at every distance from $1$ to $m+n-1$. Translation invariance and (CS45) at $k=2K$ now give (CS40), using (PF2) and $\log(2T)\le C L$.

**First gap for (B4).** Small shifts make (CS40) inexpensive but slow the crossing needed in (DT5) and the independence in the other terms of (MC9). No comparison of the entire unshifted covariance at the required power has been obtained here.

