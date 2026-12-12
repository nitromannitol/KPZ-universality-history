# Mixed covariances for the common label field

Use [the coupling on labels (IS2)](stabilization.md). At each strictly supported $t\in(0,1)$ denote the integer and real cocycles by $Z_t$ and $\widetilde B_t$. The real weights obtained by taking the minimum of the outgoing real increments can differ with $t$. For each fixed $t$ they are i.i.d. uniform and the real cocycle has the ordinary point-to-point law jointly with them, by Proposition 3. We use the estimates for the number of common visits of recovering paths in arbitrary coupled environments from [09, Theorem 2, Step 1, (L6) and (L7)](../../results/09-labels/proof.md), which use [09, Theorem 1](../../results/09-labels/proof.md).

**Proposition 8.** Proved at author level. Fix strictly supported $0<t<s<1$, and take $R_t$ equal to either $Z_t$ or $\widetilde B_t$, with the analogous choice of $R_s$ independent of the first choice. Let $F,G$ be real functions of Lipschitz constant at most one and put
$$
 d=\max\{|p-q|_1:p\in\{x,y\},\ q\in\{u,v\}\}.
$$
For every $\epsilon>0$ and all lattice sites $x,y,u,v$,
$$
 \left|\operatorname{Cov}\big(F(R_t(x,y)),G(R_s(u,v))\big)\right|
 \leq C(t,s,\epsilon)(1+d)^\epsilon\,.
 \tag{IM1}
$$
For all $b<c\leq i<j$ and every $A>0$,
$$
 \left|\operatorname{Cov}\big(F(R_t(be_1,ce_1)),G(R_s(ie_1,je_1))\big)\right|
 \leq C(t,s,A)(1+i-c)^{-A}\,.
 \tag{IM2}
$$

**Corollary 9.** Proved at author level. Fix strictly supported $p<t_*<q$ and let
$$
 U(i)=Z_{t_*}(ie_1,(i+1)e_1)-Z_q(ie_1,(i+1)e_1),\qquad
 V(i)=Z_p(ie_1,(i+1)e_1)-Z_{t_*}(ie_1,(i+1)e_1).
$$
These are nonnegative integers. Write $U[a,b)$ and $V[a,b)$ for their sums over the indicated indices. For the ordinary uniform model with $C(m,n)$ as in [06](../../results/06-idle/proof.md), for all positive $m,n$,
$$
 \left| C(m,n)+\operatorname{Cov}(V[-m,0),U[0,n))\right|\leq C(p,t_*,q).
 \tag{IM3}
$$
The conclusion with $U,V$ interchanged holds with bound $C(p,t_*,q,\epsilon)(m+n)^\epsilon$ for any fixed positive $\epsilon$. Consequently (I3) of 06 is equivalent at any fixed $0\leq\gamma<1/4$ to the upper bound $K(m+n)^\gamma$ on the centered covariance of the two nonnegative integer counts in (IM3). The bound on that covariance remains open.

## Proof of Proposition 8

**Step 1. Influence of one label, proved.** For each fixed $t$ select the real recovering path $\Gamma_t(a;U)$ from every start $a$, following the edge with smaller outgoing real increment, fixing the vertical edge at ties. These are ordinary recovering paths in the real environment constructed from $U$, almost surely. Every chosen path is calibrated for the integer recursion (IP2) of [labels.md](labels.md). Indeed if $\widetilde B_t(w,w+e_i)<1$, its integer increment $Z_t(w,w+e_i)$ equals $\mathbf1_{\{U_w<U_{w+e_i}\}}$ since the real increment lies in $[0,1)$ and has fractional part $\{U_w-U_{w+e_i}\}$.

Let $U'$ be the field with just the label at $z$ replaced by another uniform value, each field having the product law. We only need either independent replacement at $z$ or no replacement. Put $X(U)=F(R_t(x,y))$. Then
$$
 |X(U)-X(U')|
 \leq
 \sum_{a\in\{x,y\}}\left(
 \mathbf1_{\{z\in\Gamma_t(a;U)\}}+
 \mathbf1_{\{z\in\Gamma_t(a;U')\}}\right)
 \tag{IM4}
$$
when $x\ne y$. For $x=y$ use the zero bound. To see this take a deterministic level strictly later than $z,x,y$ in coordinate sum, with any reference $w$ on that level. For $a=x,y$ the integer height $Z_t(a,w)$ is the maximum of the ascending scores to that level plus the integer heights relative to $w$ there. The terminal heights are unchanged by altering $U_z$. In fact all differences on the terminal level use only labels on that level or later by (IS1), taking a common distant terminal for the two vertices. The same reasoning follows by paths from both vertices to a common northeast site and the quadrant measurability in Proposition 3.

Only paths visiting $z$ have an altered score. If $a\ne z$ the two affected edge indicators on such a path are $\mathbf1_{\{U_{z^-}<U_z\}}+\mathbf1_{\{U_z<U_{z^+}\}}$ with $z^-,z^+$ the predecessor and successor. As $U_z$ increases one term increases and the other decreases, so the sum can change by at most one. If $a=z$ only the second indicator occurs. For real heights add the initial $U_a$ and subtract the fixed $U_w$. In case $a=z$ the changing part $U_z+\mathbf1_{\{U_z<U_{z^+}\}}$ of each path also has range at most one. In either formulation each maximum therefore changes by at most one. If the maximum increases, every optimal prefix in the higher configuration visits $z$, since otherwise that score was unchanged. In particular the chosen real recovering prefix in that configuration visits $z$, even though the integer maximum can have ties. Subtract the two heights and apply the Lipschitz bound to get (IM4).

**Step 2. Interpolation by common labels, proved.** Put $Y(U)=G(R_s(u,v))$. For a finite set $D_0$ let $X_0,Y_0$ be the conditional expectations given its labels. At sites in $D_0$, a pair of labels is a shared uniform with probability $r$ and two independent uniforms with probability $1-r$, independently across sites. Elsewhere use independent pairs. Write $\mathbb P_r$ for the law of the pair of fields and $\mathbb E_r$ for its expectation. For each $z\in D_0$, use this law off $z$. At $z$ take two independent uniforms $a,b$ independent of all other labels, and write $U^a,U^b$ for the first field with these two choices at $z$, and $V^a,V^b$ for the second. Write $\mathbb E_{r,z}$ for this construction. Then
$$
 \operatorname{Cov}(X_0,Y_0)=
 \tfrac12\int_0^1\sum_{z\in D_0}\mathbb E_{r,z}
  \left[(X(U^a)-X(U^b))(Y(V^a)-Y(V^b))\right]dr\,.
 \tag{IM5}
$$
Indeed $\mathbb E_r[X(U)Y(V)]$ is a polynomial in $r$, since there are only finitely many shared-site decisions. Its derivative is the sum of changes when forcing each decision from independent to common, with the other decisions left at probability $r$. Conditional on all other coordinates, the change is the covariance over one uniform variable, which equals half the displayed two-copy product averaged over $a,b$. The endpoint values at zero and one are $\mathbb E X\mathbb E Y$ and $\mathbb E X_0 Y_0$. The integrals are finite by [01, (M1)](../../results/01-moments/proof.md), the bounded rounding error and the Lipschitz bounds.

**Step 3. A fixed pair of starts, proved.** By (IM4), the sum of the absolute values of the terms in (IM5) is bounded by the sum over at most sixteen choices of a pair of starts $h\in\{x,y\}, k\in\{u,v\}$ and a choice $c,e\in\{a,b\}$ of
$$
 J(r)=\sum_{z\in D_0}\mathbb P_{r,z}\{z\in\Gamma_t(h;U^c)\cap\Gamma_s(k;V^e)\}\,.
$$
Take $D=1+|h-k|_1$. From strict support and differentiability $f'(t)>f'(s)$. Thus we can use the displacement bounds of [09, Theorem 2, Step 1](../../results/09-labels/proof.md) with $t<\alpha<\beta<s$. Under $\mathbb P_r$ the two recovering paths come from a pair of real weight fields with product marginals. For $0<r<1$ and nonnegative functions of the two fields, forcing a common pair at $z$ costs at most $1/r$ relative to $\mathbb P_r$, and forcing an independent pair costs at most $1/(1-r)$. The event with $c=e$ has the first law, and that with $c\ne e$ the second. By (L6) of 09, for every $\delta>0$,
$$
 J(r)\leq C(t,s,\delta)D^\delta/\min(r,1-r)\,.
 \tag{IM6}
$$

There is also a bound $J(r)\leq C(t,s)D$ uniform in $r$. For the first $C_0D$ steps from $h$ the sum of the probabilities of visiting $z$ in the first path alone is at most $1+\lceil C_0D\rceil$ because the first marginal is unchanged at every $z$. For $l>C_0 D$ steps from $h$, a shared vertex would require $l'$ steps from $k$ with $|l'-l|\leq D$. Taking $C_0$ large enough that $\beta l'-\alpha l>D$, at least one path must violate its displacement bound at that vertex. Although the joint law varies with $z$, each marginal is the usual law, so the sum over possible $z$ of the probabilities of the first violation together with the first visit is at most $C_B l^{-B}$ for every $B>0$. This is because the path visits exactly one site after $l$ steps. Likewise for the second violation and the second visit with the deterministic $l'=l+|h|_{\rm lev}-|k|_{\rm lev}$, where $|h|_{\rm lev}=h_1+h_2$ denotes the signed level. Summing over $l$ gives the asserted uniform bound. Integrate this bound on $\min(r,1-r)<1/(4D)$ and (IM6) on the rest with $\delta=\epsilon/2$. The result is at most $C(t,s,\epsilon)D^\epsilon$ since $D^{\epsilon/2}\log(4D)\leq C_\epsilon D^\epsilon$. This proves (IM1) uniformly in the finite projection.

**Step 4. Ordered horizontal starts, proved.** Suppose $h=ae_1$, $k=be_1$ with $a\leq b$ and put $H=b-a$. A meeting $j$ steps from $k$ is $H+j$ steps from $h$. Choose $\lambda>0$ with $\alpha(1+\lambda)<1$. For $0\leq j\leq\lambda H$ and $H>0$, the first path moves horizontally at least $H>\alpha(H+j)$ steps. For $j>\lambda H$, simultaneous typical displacements are impossible since $H+\beta j>\alpha(H+j)$. In the latter case both step counts are at least a fixed fraction of $H+j$. Summing the exceptional marginal probabilities with the corresponding visits as in Step 3 gives $J(r)\leq C(t,s,A)(1+H)^{-A}$ uniformly in $r$, taking $B>A+1$ and allowing the initial meeting for $H=0$. Every start pair in (IM2) has $H\geq i-c$, so (IM5) gives the stated bound uniformly in the finite projection. Finally take $D_0$ increasing to the plane. Both projections converge in $L^2$ by measurability on the product label space. This proves both assertions.

## Proof of Corollary 9

**Proved.** Proposition 3 gives monotonicity and integrality. On every interval $U$ equals the difference of the real cocycles $\widetilde B_{t_*}-\widetilde B_q$, and likewise $V$ equals $\widetilde B_p-\widetilde B_{t_*}$, since the common fractional terms cancel. The real cocycle at $t_*$ has the original law. Expand the covariance as in the proof of [09, Corollary 3](../../results/09-labels/proof.md). On $L=[-m,0)$, $R=[0,n)$ the resulting expression for the quantity inside the absolute value in (IM3) is
$$
 \operatorname{Cov}(\widetilde B_p(L),\widetilde B_{t_*}(R))
 +\operatorname{Cov}(\widetilde B_{t_*}(L),\widetilde B_q(R))
 -\operatorname{Cov}(\widetilde B_p(L),\widetilde B_q(R))\,.
$$
Here $\widetilde B_r([a,b))=\widetilde B_r(ae_1,be_1)$. The three terms are bounded by (IM2). The reversed expression uses (IM1), which proves the final assertion.
