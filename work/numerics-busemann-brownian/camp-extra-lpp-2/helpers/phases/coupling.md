# A coupling of directions with identical edge fractions

Use independent uniform $[0,1]$ vertex weights, last-passage values omitting the final vertex and shape $g$. Write $f(t)=g(t,1-t)$ and $\xi(t)=(t,1-t)$. For a deterministic $t\in(0,1)$ call its tangent strict when $f(t)+f'(t)(s-t)> f(s)$ for all $s\ne t$. Take any countable set $\mathcal T$ of such labels including
$$
 t_*=\min\operatorname*{arg\,max}_{0\le t\le1}\left[f(t)+(t-1/2)^2\right] .
$$
For each label use the point-to-point Busemann law, recovery, additivity, moments and differentiability from [01, Theorem 1 and proof of Corollary 2](../../main/results/01-moments/proof.md), at its stated author scope including the version 1 preprint. We also use the fixed-cone statement [DC12 and its extension after DC21](../../main/notes/corner/REPORT.md) at each strict tangent separately. The means of horizontal and vertical increments are $\mu_1(t)=f(t)+(1-t)f'(t)$ and $\mu_2(t)=f(t)-t f'(t)$.

**Theorem 1.** Author proof. On a single field of independent uniform phases $U=(U_x)_{x\in\mathbb Z^2}$ there are translation-equivariant measurable cocycles $B^t$ with the prescribed joint law of increments within each label. Write $e_1=(1,0)$ and $e_2=(0,1)$, and $\{r\}=r-\lfloor r\rfloor$. For each directed edge $e=(x,y)$ put $c(e)=\{U_x-U_y\}$. Then
$$
 \{B^t(e)\}=c(e),\qquad
 B^s(x,x+e_1)\ge B^t(x,x+e_1),\qquad B^s(x,x+e_2)\le B^t(x,x+e_2)
 \quad (s<t)\,.
 \tag{FC1}
$$
In particular for $i=1,2$ and $s,t\in\mathcal T$,
$$
 \begin{aligned}
 \mathbb P(B^s(x,x+e_i)\ne B^t(x,x+e_i))
 &\le |\mu_i(s)-\mu_i(t)|\,,\\
 \mathbb P\big((B^s(e))_{e\in F}\ne(B^t(e))_{e\in F}\big)
 &\le |F|\,|f'(s)-f'(t)|
 \end{aligned}\tag{FC2}
$$
for each finite list $F$ of edges. Within each label the recovered vertex weights $W_x^t=\min_{i=1,2} B^t(x,x+e_i)$ are independent uniforms. These vertex fields may differ across labels. Thus (FC2) makes a new choice of coupling and gives no bound for discrepancies with one common vertex field.

Let $G^U(x,z)$ be the maximum over up-right paths from $x$ to $z$ of the sum of $c$ over their edges. For every fixed $t\in\mathcal T$ and every edge $e=(x,y)$, almost surely there are random $\epsilon>0$ and $n_0<\infty$ such that
$$
 G^U(x,z)-G^U(y,z)=B^t(x,y)
 \quad\text{whenever } n=z_1+z_2\ge n_0,\quad |z_1/n-t|<\epsilon .
 \tag{FC3}
$$
After increasing $n_0$ and decreasing $\epsilon$ the targets are all northeast of both starts. In particular each edge increment is measurable in the phases weakly northeast of its start.

### Proof

**Step 1. The phase field of one cocycle.** Take the usual vertex construction of $B^t$ for a single label and an independent uniform $\theta$. Define
$$
 U_x=\{B^t(x,0)+\theta\}.
$$
This field is iid uniform. To check a finite list of vertices take a common northeast vertex $z$ and enlarge the list to the integer rectangle from a common southwest vertex to $z$. The variable $\theta_z=\{B^t(z,0)+\theta\}$ is uniform independent of the whole original weight field by conditional translation. Put $H_x=B^t(x,z)$. On the top and right sides each boundary difference is determined by weights outside the strict lower left rectangle, meaning the rectangle with these two sides removed. To prove independence on the original finite list choose $z$ strictly above and to the right of every member of that list, so they are all in the latter rectangle. There the recursion
$$
 H_x=W_x^t+\max(H_{x+e_1},H_{x+e_2})
$$
and decreasing order of coordinate sum show that $\{H_x+\theta_z\}$ are independent uniforms given $\theta_z$ and the exterior of the smaller rectangle. This proves the assertion. The first identity of (FC1) follows by additivity.

For every edge $e$, $B^t(e)\ge c(e)$ by nonnegativity. Every step recovering $W_x^t$ has $B^t(e)=c(e)$, since $W_x^t<1$ almost surely. Hence $B^t$ dominates $G^U$ and agrees with it along every finite segment of the original recovering paths. We need no uniqueness for paths maximizing the phase sums.

**Step 2. Joining different labels.** Enlarge $\mathcal T$ countably so each of its original members has strict labels approaching it on both sides. Existence of the approximants follows from (DC14) and its reflection, or directly by maximizing $f(s)+\kappa s^2-\lambda s$ over a short interval of tangent slopes where $f'$ changes, with sufficiently small $\kappa>0$. Draw one iid phase field. Conditional on this field draw one copy of each cocycle with the conditional law in Step 1. These regular conditional laws exist on countable products of real lines. The means and fixed-cone statements at each label are unchanged. In particular the original recovering paths, identified by the minimum outgoing increment with a fixed tie rule, have limiting horizontal fraction $t$ from every fixed start, by (DC12), summability and a countable intersection.

For a horizontal edge $e=(x,y=x+e_1)$ let $z_k=(k,n-k)$ at a high common level and
$$
 d_n(k)=G^U(x,z_k)-G^U(y,z_k)
$$
where both passages are feasible. Then $d_n(k)$ is nonincreasing in $k$. For $k<l$, a path from $x$ to $z_l$ and one from $y$ to $z_k$ must meet. They begin in weak horizontal order on their first common level and end in reversed order. Swapping tails of maximizing paths gives $d_n(k)\ge d_n(l)$. If $K_a^t(n)$ is the horizontal location of the original $t$ recovering path from $a$ at that level, then for large $n$
$$
 d_n(K_y^t(n))\le B^t(e)\le d_n(K_x^t(n))\,.
 \tag{FC4}
$$
Indeed in each comparison one endpoint has equality with $G^U$ and the other dominates it. For $s<t$, eventually $K_y^s(n)<K_x^t(n)$, so (FC4) proves the horizontal ordering in (FC1). Reflection proves the vertical ordering. Since every discrepancy is an integer, the single-edge bound of (FC2) follows from its constant sign and mean. Now $\mu_1(t)-\mu_2(t)=f'(t)$, so the two absolute mean differences sum to $|f'(s)-f'(t)|$. Use a union bound to finish (FC2).

**Step 3. Recovery from the phase field alone.** Fix $t$ in the original set, and for a given horizontal edge choose $s_l\uparrow t$ and $u_l\downarrow t$ from the added strict labels. The discrepancies $B^{s_l}(e)-B^{u_l}(e)$ decrease, are nonnegative integers and have means tending to zero by continuity of $f'$ at $t$. Almost surely some $l$ therefore gives equality of both bounds with $B^t(e)$. For this $l$, (FC4) sandwiches $d_n(k)$ between these equal bounds whenever $K_y^{s_l}(n)\le k\le K_x^{u_l}(n)$ and $n$ is large. This includes a fixed open cone about $t$ by directedness. The vertical argument is the same after reflection. Thus (FC3) holds, and the original cocycles in this coupling are measurable in $U$ alone by using any deterministic targets tending to their respective directions. The target limits are translation equivariant by the cone form of (FC3). $\square$

**Finite targets.** As a further check, for each fixed target $z$ the entire collection $G^U(x,z)$, $x\le z$, has the law of ordinary uniform vertex LPP heights to that target. Every path to $z$ from $x$ has total phase $\{U_x-U_z\}$ modulo one. If $m$ is the maximum of the feasible successor heights, the edge leading to a successor of height $h$ yields the least real number at least $h$ having that phase. This operation is nondecreasing in $h$. Therefore $G^U(x,z)$ is the least such number at least $m$, and its difference from $m$ is an independent uniform after conditioning on $U_z$ and the higher levels. Decreasing coordinate sum on each finite rectangle gives the ordinary recursion with iid weights. No common vertex field for different targets is claimed.

## Diverging rays and the natural prediction

For $s<t$ in the coupling, $q\ge n\ge1$, put $a\in(0,(1-t)/4]$, $b=(s+t)/2$ and
$$
 \eta=\max_{v\in\{s,t\}}\mathbb P\left(
 \exists l\ge1:\ |(P_l^v)_1-vl|>a n+(t-s)l/2
 \right)\,,
$$
where $P_l^v$ is the position after $l$ ordinary recovering steps from zero at label $v$. Write $I_i^v=B^v(ie_1,(i+1)e_1)$ and $\mathcal H^t=\sigma(I_i^t:i\ge0)$.

**Corollary 2.** Author proof. There is a coupling with independent copies of the two rays $(I_i^s)_{i<-q}$ and $(I_i^t)_{i\ge0}$ whose mismatch probability is at most $4\eta$. Consequently, for $t=t_*$, $s<t$ and both labels in a fixed compact subinterval of $(0,1)$, put
$$
 D_i=I_i^s-I_i^t\in\mathbb Z_{\ge0},\quad h=\mu_1(s)-\mu_1(t),\quad
 X_i^t=I_i^t-\mu_1(t) .
$$
For $p>2$,
$$
 \left\|
 \mathbb E\left[\sum_{i=-2n}^{-n-1}(X_i^t+D_i-h)\,\middle|\,\mathcal H^t\right]
 \right\|_2
 \le C_p n\eta^{1/2-1/p},\qquad
 \mathbb P(D_i>0)\le h .
 \tag{FC5}
$$
For fixed $s<t$ and any $M>0$, the norm on the left is $O_{M,s,t}(n^{-M})$ by (DC12). This statement uses the same orientation of the rays as [TL2 and TL7](../tilt/tilt.md).

**Proof.** Split the lattice along
$$
 z_1=b(z_1+z_2)-(1-b)q/2 .
$$
For the $s$ path from $-qe_1$ the no-deviation event puts all vertices strictly to the left, since $(1-b)q/2>a n$. The $t$ path from zero lies strictly to the right on its own no-deviation event. For a given direction, paths from earlier horizontal starts cannot overtake paths from later ones on common levels since they agree after meeting. On levels before the later start a path has horizontal coordinate at most the later starting coordinate minus the level gap. Thus the two events cover all starts on the respective rays.

For a finite set of phase changes, the two versions of a fixed-label cocycle agree on all edges at levels above the changed sites by (FC3). If both versions' ordinary recovering paths from a start avoid the changed sites, they give the same height from the start to a common reference on a higher level. Indeed such a height is the maximum of the phase passage to each reachable vertex on the higher level plus its height to the reference. This follows by domination and the chosen recovering path. Each witnessing path has the same phase sum in both environments, so comparison works in both directions. Applying this argument to both endpoints of each edge gives agreement of the respective increments.

Keep the phases on the left for the $s$ ray and those on the right for the $t$ ray. Assign the dividing line to either side. Replace the complementary phases by independent copies for each of the two rays. First perform these changes on finite subsets. The union bound over the two path events in both the original and changed fields then costs at most $4\eta$. Exhaust the complementary sets. The finite lists of increments converge in probability to those in the final fields by approximation by finite phase cylinders, since all fields have the same marginal phase law. Thus the bound passes to the limit on each finite list and then on the countable rays. The two resulting fields are independent. At $q=n$, test the centered $s$ sum against any unit $L^2$ function of the $t$ ray. Subtract the expectation in the independent version, which is zero. Hölder's inequality on the discrepancy event and the $p$ moment bound of 01 give the first estimate in (FC5). The second is (FC2). For fixed labels, (DC12) at aperture $(t-s)/2$ and a union bound on $l\ge a n$ give every polynomial rate. $\square$

The missing step in (FC5) is control of the conditional mean of the centered number of discrepancies. A small mismatch probability for one edge by itself does not imply projective summability for the full natural ray.
