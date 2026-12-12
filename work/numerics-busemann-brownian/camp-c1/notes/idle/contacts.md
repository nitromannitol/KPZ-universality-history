# The two contacts with a common ceiling

Take [the shared strip coupling](shared.md) with $1\leq K<n\leq m$, and use $x_j=(K,j)$ for $j\geq0$. We can put the larger length first since $C(m,n)=C(n,m)$ by stationarity. For $a=(-m,0)$ and $o=(0,0)$ let
$$
 A_j=L(a,(K-1,j))+\omega_{(K-1,j)},\qquad
 D_j=L(o,(K-1,j))+\omega_{(K-1,j)}.
$$
These are the common scores of first entry into column $K$ at $x_j$, omitting the weight of $x_j$. They are functions of the shared weights. Write $b=(n,0)$, $\mu_i=\mathbb E B(0,e_i)$ and $\rho=(1-t_*)/t_*$.

**Proposition 16.** Proved at author level. In each copy $l=1,2$,
$$
 h^l_{x_j}\leq-D_j,\qquad
 h^l_{x_j}=-D_j \text{ at exactly one }j,\qquad
 h^l_a=\max_{j\geq0}(A_j+h^l_{x_j}).
 \tag{ICT1}
$$
The indices of equality, counted with multiplicity and placed in increasing order, are denoted by $r\leq s$. In the finite-terminal approximation described below, if $r<s$ the two contact signs must be opposite. For the product of the signed gaps at $a,b$ the contribution from a separated set of boundary sites is the four-spin expression (ICT3) when $r<s$, and the two-spin expression (ICT4) when $r=s$. The omitted contribution to the stationary expectation is $O_P(m^{-P})$ for every $P>0$, uniformly for $K\leq c_0m$ with a sufficiently small constant $c_0>0$. Here the subscript $P$ indicates dependence of a deterministic error constant on the exponent.

## The separated set

Let $h_x^+,h_x^-$ denote the two heights sorted with the larger first. Choose constants $\theta,\eta,c_0$ as in Step 1 and set $d=\lfloor\eta m\rfloor$, $j_*=\lfloor\rho(m+K)\rfloor$. Use the event
$$
 G=\{s\leq d,\quad \max_{0\leq j\leq d}A_j<\theta m,\quad
                  A_{j_*}+h^-_{x_{j_*}}>\theta m\}.
 \tag{ICT2}
$$
It has complement probability at most $C_P m^{-P}$ in the stationary model. In both models $j_*>d$ for all sufficiently large $m$. On $G$, at any threshold
$$
 z_-<u<z_+,\qquad z_\pm=\max_j(A_j+h^\pm_{x_j}),
$$
the nonempty set $E=E(u)=\{x_j:A_j+h^+_{x_j}>u\}$ contains only sites $x_j$ with $j>d$. Here and below the finite model uses $0\leq j\leq v_2$.

![Sites at the strip and contacts, with an exterior vertex adjoining the sites of E](contacts.svg)

## The expression in the finite model

Take a terminal $v$ with $v_1>n$, $v_2\geq j_*$. Use $h_x^l=L^l(x,v)-L^l(o,v)$. Write $\mathcal R=\{(i,j):K\leq i\leq v_1,\ 0\leq j\leq v_2\}$. Condition on the common strip weights and the unordered pairs of heights in $\mathcal R$. At any nonzero gap $g_x=h_x^+-h_x^-$ denote by $s_x$ the sign satisfying $h^1_x-h^2_x=g_x s_x$. At an equal pair use a free independent sign.

Let $\nu^0$ be the uniform law on sign assignments satisfying only the two copies of the local constraints [Proposition 12, (IRP3)](replicas.md) in $\mathcal R$. On $G$ and for $E=E(u)$ let $V$ be the event of constant signs on $E$. Set $T(E)=0$ if $\nu^0(V)=0$. Otherwise define $\nu^*$ by conditioning $\nu^0$ on $V$ and adjoining the common sign $s_z$ at a new site $z$. Use $M^0_{xy}=\mathbb E_{\nu^0}s_xs_y$, $M^*_{xy}=\mathbb E_{\nu^*}s_xs_y$. With $l=x_s$ and $q=x_r$ define, when $r<s$,
$$
 T(E)=\frac{\nu^0(V)}{1-M^0_{lq}}
 \left[(1-M^*_{lq})M^*_{zb}-M^*_{zl}M^*_{qb}+M^*_{zq}M^*_{lb}\right].
 \tag{ICT3}
$$
When $r=s$, define
$$
 T(E)=\nu^0(V)M^*_{zb}.
 \tag{ICT4}
$$
In both cases $|T(E)|\leq1$.

For the increasing clipping function $f_R(w)=\max(-R,\min(R,w))$, put $g_{b,R}=f_R(h_b^+)-f_R(h_b^-)$. Then, with $v$ tending to infinity in direction $(t_*,1-t_*)$,
$$
 \mathbb E_K[d_a d_b]
 =\lim_{R\to\infty}\lim_v
 \mathbb E_K\left[\mathbf1_G g_{b,R}
    \int_{(z_-,z_+)\cap[-R,R]}T(E(u))\,du\right]+O_P(m^{-P}).
 \tag{ICT5}
$$
The expectation on the left uses the stationary fields of [Proposition 15](shared.md). The error can be bounded by $C_P m^{-P}$ for each $P>0$.

## Proof

**Step 1. Separation, proved.** The first-entrance formula [05, (B9)](../../results/05-slab/proof.md), with exchanged axes and the appropriate start and reference, gives (ICT1) by additivity. Uniqueness follows because a maximizing entrance must occur on a recovering path, and the path is unique by [09, Step 1](../../results/09-labels/proof.md). The same formulas in the finite case are immediate by first entrance, with ties excluded by continuity of the weights.

Take $1/2<\theta<\mu_1$. Choose $\eta>0$ and then $c_0>0$ small enough that
$$
 \eta<\rho,\qquad g(1+c_0,\eta)<\theta,\qquad
 c_0/(c_0+\eta)<t_*,\qquad \mu_1(1-c_0)>\theta.
$$
This is possible by continuity and $g(1,0)=1/2$. One may decrease $c_0$ so that (ICL1) also applies. The bound on the probability that $s>d$ follows from the path estimate in [09, (L1)](../../results/09-labels/proof.md). Indeed on such a copy the horizontal fraction at level $K+d$ is at most $(K-1)/(K+d)$, bounded below $t_*$ by a positive constant for large $m$.

By monotonicity of $g$ and [01, (M3)](../../results/01-moments/proof.md), all $A_j$ with $j\leq d$ are below $\theta m$ except on an event of exponentially small probability. Also for each fixed $\epsilon>0$, outside an event of probability $O_P(m^{-P})$ for every $P>0$,
$$
 \begin{aligned}
 A_{j_*}&\geq\mu_1(m+K)+\mu_2 j_*-\epsilon m,\\
 B^l(o,x_{j_*})&\leq\mu_1\lceil c_0m\rceil+\mu_2 j_*+2\epsilon m
 \qquad(l=1,2).
 \end{aligned}
$$
The first estimate uses (M3) and the shape identity on the characteristic ray, since replacing $m+K$ by $m+K-1$ and rounding $j_*$ give bounded shape errors by local Lipschitz continuity. For the second, bound the horizontal increment by the one to $(\lceil c_0m\rceil,0)$ by nonnegativity, then use the axis part of (L1) on that increment and on $B^l(x_0,x_{j_*})$. Choosing $\epsilon$ sufficiently small proves the bound on $G^c$. The same conditions imply the assertion about $E$ since $h^+_{x_j}\leq-D_j\leq0$.

**Step 2. The density at two contacts, proved.** For fixed shared weights and one replica, in coordinates $H_x=L(x,v)$, $x\in\mathcal R$, use $H_v=0$. As in [Proposition 12, Step 1](replicas.md), the density on the other coordinates is the product of the local indicators (IRP3). In the part of the domain where $j$ is the contact, subtract $D_j+H_{x_j}$ from every coordinate. This gives $h_{x_j}=-D_j$ and replaces the free coordinate $H_{x_j}$ by $h_v=-D_j-H_{x_j}$ with unit absolute Jacobian. All other free coordinates are translated. The local indicators are unchanged. The only extra restrictions are $h_{x_i}<-D_i$ for every $i\ne j$.

Take the product for two copies and sort each pair. The contact indices are readable from the unordered heights. When $r<s$, the two upper contact heights are fixed, and each sign with opposite contact signs assigns one contact to each copy. The change of variables just used on each assignment has unit absolute Jacobian with respect to all coordinates except the two fixed values. Thus the conditional sign law is exactly $\nu^0$ given $s_l=-s_q$, with $1-M^0_{lq}>0$. When $r=s$, both values at the one contact are fixed, its sign is unused, and the conditional law is $\nu^0$. All other pairs are distinct almost surely by the density on the free coordinates.

**Step 3. Four spins, proved.** At threshold $z_-<u<z_+$ the difference of the indicators that the two maxima at $a$ exceed $u$ is $\mathbf1_V s_z$, where the right side denotes the common sign on $V$ and zero otherwise. If $r=s$, multiplying by $s_b$ and averaging gives (ICT4). If $r<s$, conditioning on opposite contact signs gives
$$
 \frac{\nu^0(V)}{1-M^0_{lq}}
 \left[M^*_{zb}-\mathbb E_{\nu^*}s_zs_ls_qs_b\right].
$$
The law $\nu^*$ is a product of planar sign-reversal invariant local factors after normalization. Indeed join the new site $z$ to all of $E$ by equality edges in the exterior to the left of column $K$. These edges may be drawn as straight segments meeting only at $z$. On $G$ all the sites of $E$ lie strictly above the contacts. Hence $z,l,q,b$ are distinct in this order on the outer face. The boundary identity [Proposition 13, (IB3)](boundary.md) gives (ICT3). The conditional expectation interpretation proves the absolute bound on $T(E)$. Integrating over $u$ in the indicated clipped interval and multiplying by $g_{b,R}$ gives the corresponding conditional expectation of the product of the two clipped differences.

**Step 4. Limits, proved.** Keep $m,n,K$ fixed. Under the two coupled weight fields, all fixed pinned differences converge almost surely by the point-to-point limit. Each finite maximizing path from $o$ eventually agrees with the stationary recovering path until first entering column $K$. This follows successively at each of the finitely many sites before entry from strict choice of the next step and convergence of the difference of the child heights. Thus the contacts stabilize. The two comparisons to $\theta m$ in (ICT2) have zero tie probability since adding the independent $\omega_a$ translates each tested score by the same amount and leaves the column heights unchanged. Therefore $\mathbf1_G$ converges almost surely. Bounded convergence on the clipped product in Step 3 and then the stationary second moments give the iterated limit in (ICT5) as $\mathbb E_K[\mathbf1_G d_a d_b]$. Finally by [01, (M1)](../../results/01-moments/proof.md), the fourth norms of $d_a,d_b$ are at most $Cm,Cn$. Hölder's inequality and the estimate on $G^c$, increasing its power and using $n\leq m$, prove (ICT5).

## Scope

At separated boundary sites the only additional sign constraint from the shared weights is the contact pair in (ICT3), or an equal pair in (ICT4). The bracket in (ICT3) can have either sign without further information about the averaged heights. Neither the sign balance there nor the term in (ICT4) has the needed estimate.
