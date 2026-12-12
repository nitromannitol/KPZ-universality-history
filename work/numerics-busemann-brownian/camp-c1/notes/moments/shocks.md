# Two changes of slope in a common slab

We use [Theorem 4](meeting.md), with the same three labels $t_0>t_1>t_2$ on uniform weights and the same $U,V$. Put $L=[-m,0)$ and $R=[0,n)$ on row zero, $m,n\geq1$. On any such interval $I=[x,y)$ write
$$
 H^a(I)=B^a((x,0),(y,0)),\qquad D^{ab}(I)=H^b(I)-H^a(I)\quad (a<b).
$$
Thus $U(I)=D^{01}(I)$ and $V(I)=D^{12}(I)$. The single-rank comparison in [marks, (D1)–(D3)](../diffusivity/marks.md) uses a marked cut propagated by one field. Here a pair of labels gives a profile with a change at a rank. Its evolution is exact at finite discrepancy. The three labels give two changes. The determinant of their derivatives counts only the case with both changes still present.

For $T\geq0$ use two environments $W,W'$ agreeing on rows at least $T$ with independent weights below these rows. Let $\mathcal F_T$ denote the shared upper data. Write
$$
 h^a_W(x)=B^a_W((x,0),(0,T)),\qquad
 z^{ab}_W(x)=h^a_W(x)-h^b_W(x).
$$
Use primes or the subscript $W'$ for the second sample. Define
$$
 \begin{aligned}
 h_W(x;r,s)&=\max\{h^2_W(x)+r,h^1_W(x),h^0_W(x)-s\},\\
 F_W(r,s)&=h_W(-m;r,s)-h_W(0;r,s),\\
 G_W(r,s)&=h_W(0;r,s)-h_W(n;r,s).
 \end{aligned}
$$
Use $\nabla=(\partial_r,\partial_s)$ on the complement of the finite union of lines containing ties for the maximum. Values on this null set may be set to zero. Set
$$
 N_T=\mathbb E\int_{\mathbb R^2}
     \det(\nabla F_W,\nabla G_{W'})\,dr\,ds.
 \tag{MS1}
$$
By conditional independence at each fixed $r,s$ off null sets, one may equivalently integrate the determinant of the two conditional mean gradients and average over $\mathcal F_T$. Although the separate products of gradients can have infinite integrals, the determinant is absolutely integrable.

Write
$$
 \begin{aligned}
 \psi_{ab,T}(k)&=\tfrac12\mathbb E[(z^{ab}_W(0)-z^{ab}_{W'}(k))_+^2],\\
 b_T(k)&=\mathbb E\operatorname{Cov}(z^{12}_W(0),z^{01}_W(k)\mid\mathcal F_T),\\
 \Phi_T(k)&=\psi_{01,T}(k)+\psi_{12,T}(k)-\psi_{02,T}(k)+b_T(k),\qquad k\in\mathbb Z.
 \end{aligned}
$$
These quantities use relative heights with the same top reference in each copy. Changing that reference to any common point on row $T$ leaves them unchanged, since the shifts for each label agree across the two samples and are measurable in $\mathcal F_T$. Thus any pair of arguments at distance $k$ in the same order gives the same quantities.

**Theorem 13.** Author proof pending the lead's check. For every fixed triple of strict supporting labels and $m,n\geq1$ one has
$$
 \begin{aligned}
 N_0&=\mathbb E[V(L)U(R)],\\
 N_T-N_0&=-\Phi_T(m)-\Phi_T(n)+\Phi_T(m+n),\\
 \Phi_T(0)&=0,\qquad
 \Phi_T(k)+\Phi_T(-k)=-\mathbb E[V([0,k))U([0,k))]\quad(k\geq1).
 \end{aligned} \tag{MS2}
$$
For each fixed $m,n$,
$$
 N_T\longrightarrow 0\qquad (T\to\infty).
 \tag{MS3}
$$
If every label satisfies a strict quadratic lower bound on its tangent deficit as in [13, (HA1)](../../results/13-ranks/proof.md) and a linear upper bound $\operatorname{Var} H^a([0,l))\leq C l$ for all $l\geq1$, then for every $\epsilon>0$ and $T\geq2$,
$$
 |N_T|\leq C_\epsilon m n T^\epsilon
 \left(T^{-1/21}+(m+n)^{2/3}T^{-1/9}\right).
 \tag{MS4}
$$
The limit (MS3) supplies a signed telescope for $\mathbb E[V(L)U(R)]$ by differences of (MS1). It does not separate the contribution $d_Ud_Vmn$ with the error required for [05, (B4)](../../results/05-slab/proof.md).

## Proof of (MS1) and (MS2)

**Step 1. Propagation and integrability, author proof.** For fixed $r,s$, putting the same maximum of the three shifted profiles on the top row and applying the ordinary last-passage update gives $h_W(x;r,s)$ on the bottom row. Indeed the maximum over terminal columns commutes with a maximum over three profiles. Each of the three unshifted formulas is [05, (B9)](../../results/05-slab/proof.md) with the reference moved to $(0,T)$. This fact applies also in every subslab with the reference retained. For a single pair $a<b$ the analogous profile is $\max(h_W^a,h_W^b+q)$. The derivative in $q$ of its difference of values at $x<y$ is
$$
 \mathbf1_{z_W^{ab}(x)<q<z_W^{ab}(y)}
 \tag{MS5}
$$
off the two endpoints, since $z_W^{ab}(y)-z_W^{ab}(x)=D_W^{ab}([x,y))\geq0$.

For the three profiles, at the left and right endpoints of any interval $I$ the winning labels are weakly decreasing in the index $a$ by the same monotonicity of each $z_W^{ab}$. If they are equal, the gradient of the difference is zero. If they are respectively $b,a$ with $a<b$, the gradient is $e_{ab}$ where
$$
 e_{01}=(0,1),\qquad e_{12}=(1,0),\qquad e_{02}=(1,1).
$$
The corresponding variable $q_{ab}$ is $s,r,r+s$, respectively. In the case $b,a$, it belongs to the interval in (MS5). Thus for any two samples the determinant in (MS1) vanishes unless two distinct pairs $ab,cd$ give the two gradients. For each such choice $(r,s)\mapsto(q_{ab},q_{cd})$ has absolute determinant one, and
$$
 \int |\det(\nabla F_W,\nabla G_{W'})|\leq
 \sum_{ab\ne cd} D^{ab}_W(L) D^{cd}_{W'}(R)\leq 4 D^{02}_W(L)D^{02}_{W'}(R).
 \tag{MS6}
$$
Here and below the pair labels always satisfy $a<b,c<d$. The right side has $L^p$ norm at most $C_pmn$ for each finite $p\geq1$ by the moments in [01](../../results/01-moments/proof.md). This proves the integrability and conditional averaging assertion.

**Step 2. The three boundary integrals, author proof.** For each pair of samples, take a square $[-M,M]^2$ with $M$ larger than twice all the absolute thresholds $|z^{ab}_W(x)|,|z^{ab}_{W'}(x)|$ at the three endpoints and larger than one. The support in Step 1 lies inside this square. The integral of the determinant is the line integral of $F_W\,dG_{W'}$ counterclockwise around the square. This follows by integration on the finitely many polygons of affinity, whose internal boundary terms cancel by continuity. Along the bottom and right sides the label $1$ cannot win, and the pair $02$ is traversed in increasing order of $q=r+s$. Along the top side label $0$ cannot win and the pair $12$ is traversed in decreasing $r$. Along the left side label $2$ cannot win and the pair $01$ is traversed in decreasing $s$.

For an increasing traversal of a pair $ab$, put $P=z^{ab}_W(-m)$, $Q=z^{ab}_W(0)$, $Q'=z^{ab}_{W'}(0)$ and $R'=z^{ab}_{W'}(n)$. By (MS5) the corresponding line integral equals
$$
 H_W^b(L)D_{W'}^{ab}(R)
 -
 \int_{Q'}^{R'}\int_P^Q \mathbf1_{u>v}\,du\,dv.
$$
In fact, at $q=v$ the left difference is its terminal value $H_W^b(L)$ minus the portion of $(P,Q)$ strictly to the right of $v$. The double integral is
$$
 \tfrac12\{(Q-Q')_+^2-(P-Q')_+^2-(Q-R')_+^2+(P-R')_+^2\}.
$$
Let $\mathcal D f=f(0)-f(m)-f(n)+f(m+n)$. The expectation of the last display is $\mathcal D\psi_{ab,T}$. Combining the three traversals gives
$$
 N_T=\mathbb E[V_W(L)U_{W'}(R)]
       +\mathcal D(\psi_{01,T}+\psi_{12,T}-\psi_{02,T}).
 \tag{MS7}
$$
At $T=0$ the double integrals vanish by $Q=Q'$. In general the expectation of the conditional covariance of $V_W(L)$ and $U_W(R)$ given $\mathcal F_T$ is $-\mathcal D b_T$ by expanding the two differences of heights. This proves $N_T-N_0=\mathcal D\Phi_T$.

**Step 3. Both spatial orders, author proof.** Put $X=z_W^{01}(0)-z_{W'}^{01}(k)$ and $Y=z_W^{12}(0)-z_{W'}^{12}(k)$. Exchanging samples and translating by $k$ changes the law of the pair at displacement $-k$ to that of $(-X,-Y)$. At $k\geq0$ this gives
$$
 \Phi_T(k)+\Phi_T(-k)=-\mathbb E[XY]+b_T(k)+b_T(-k).
$$
Changing to the same sample in the two cross products of $XY$ would lower its expectation by $b_T(k)+b_T(-k)$. With that change its expectation is $\mathbb E[V([0,k))U([0,k))]$. This proves the last line of (MS2), including $\Phi_T(0)=0$ by the empty interval case. Combining this with Step 2 proves (MS2).

The proof of (MS3) and (MS4) is [in the continuation](order.md).
