# Two additions to the field identification

Let $P$ be the subsequential limit and $Q$ the classical landscape in [the identification section](../../manuscript/round-03/candidate.md#identifying-the-joint-field). Use the notation, independent intervals, composition and estimates established there. Write $\widehat f=f-f(0)$. Brownian motions are two-sided and pinned, with variance rate two unless specified.

**Reference pair, proved conditional on the Brownian approximation in [DOV, (112) and Theorem 11.1](https://arxiv.org/pdf/1812.00309v7#page=60).** Put $D_f g=f+\sup_{z\le\cdot}(g-f)(z)$. For independent Brownian motions $X,Z$ of drifts zero and one the pair
$$
 (X,\widehat{D_X Z})
 \tag{RP1}
$$
is preserved by applying a common independent $Q_t$ and repinning at zero, for every $t>0$.

Indeed for independent Brownian motions $f,g$ of drifts $a<b$, put $W=g-f$, $S=\sup_{z\le\cdot} W(z)$, $U=f+S$, $V=g-S$. Then $\widehat U,\widehat V$ are independent Brownian motions of drifts $b,a$. Since $f+g$ is independent of $W$, it suffices that $\widehat{2S-W}$ has the law of $W$. First use a two-sided walk with steps $\pm2/\sqrt n$ at mesh $1/n$ and up probability $p=1/2+(b-a)/(4\sqrt n)$. In step units the gap $S-W$ is the stationary reflecting chain on the nonnegative integers, reversible by the geometric probabilities of ratio $(1-p)/p$. Reading steps backwards, a positive forward increment of $2S-W$ occurs exactly at a downward or holding reversed step. Its conditional probability is $p$ at every state, proving the walk identity. Apply the functional central limit theorem on compacts. Truncating the past at $-M$ costs a probability tending to zero as $M\to\infty$, since the gap there has a uniform exponential tail and the increment to the compact tends to $+\infty$ in probability by its mean and variance.

For $z\le x$, constancy of $S$ or the first hit of $S(z)$ gives
$$
 \max_{[z,x]} W=S(z)+S(x)+\max_{[z,x]}(W-2S).
$$
Adding $f(x)-g(z)+w(z)$ and maximizing in $z$ gives $D_f D_g w=D_U D_V w$ for inputs of slope above $b$. Thus one independent line $f$ of negative drift sends $X,D_X Z$ to $U,D_U(D_V Z)$, using $g=X$. After pinning $U,D_V Z$ are independent Brownian motions of drifts zero and one. The pair law also survives a common spatial shift and repinning by stationary increments.

For the standard Brownian lines $B_j$ in (112) take $f_j(u)=n^{1/6}B_j(2n^{-1/3}u)-2n^{1/3}u$. Each has variance rate two. Summing successive increments shows that the normalized action on $w$ is
$$
 (D_{f_{-\lfloor nt\rfloor}}\cdots D_{f_0}w)(y+tn^{1/3}/2)-tn^{2/3}.
$$
Each line preserves (RP1) after pinning. The second-terminal test (C3) applies to both outputs since intersecting Brownian paths exchange their tails, including zero horizontal lengths by continuity. Thus the two outputs pass jointly to the limit by compact convergence, proving (RP1).

**Joint recovery, proved under Steps 1–10 and (RP1).** The following exchange adapts [Dauvergne and Zhang, §§3.2–3.3 and Lemmas 4.2–4.3](https://arxiv.org/pdf/2412.13032v3#page=19). Fix a positive integer $k$. Take independent Brownian motions $H$ of drift one and $V_i,B_i$ of drift zero, $1\le i\le k$, independent of the fields. Set
$$
 R_i=\widehat{H+\sup_{z\ge\cdot}(V_i-H)(z)},\qquad G_i=B_i-|\cdot|.
$$
Each $R_i,H$ has law (RP1) since $\sup_{z\ge x}(V-U)(z)=-S(x)$ by the next hit of $S(x)$.

Fix $T>0$. Replace $P$ by $Q$ from left to right in steps of $h=T/n$. At a step $[s,s+h]$, use independent outer slabs and put
$$
 A_i=Q_{0,s} R_i,\quad A_*=Q_{0,s}H,\quad U_i=P_{s+h,T}^\top G_i,\quad
 m_i=\sup(A_i+U_i),\quad M_i^K=\sup(K_h A_i+U_i)
$$
for a fresh middle kernel $K=P,Q$. Conditional on the outer slabs and original Brownian motions, each coordinate $M_i^K$ has the same law for either choice, as does the whole function $K_h A_*$, by Step 10 and approximation of linear-growth inputs by finite grids using the logarithmic bound.

Write $L=\log^2(1/h)$, $r=h^{2/3}L$, $\varepsilon=h^{1/3}L$. Except with probability $O(h^\infty)$, all maxima for $m_i,M_i^K$ lie in $[-L,L]$, all changes $K_h A_j-A_j$ there are bounded by $\varepsilon$ in absolute value and all maximizing starts lie within $r$ of their terminals, including $j=*$. Indeed use Step 6 on $O(1+Lh^{-2/3})$ intervals with the pinned Brownian marginals from (RP1). Outside, both pinned Brownian parts and both changes are bounded by $|x|/8$ each by reflection and Step 6 summed on unit intervals. Compare with zero where both changes are bounded by $L/8$.

Call the outside data bad if some $(A_i+U_i)(z)\ge m_i-2\varepsilon$ with $|z|\le L$ has $A_*-A_i$ nonconstant on $[z-r,z+r]$. For $|z-p|\le r$ use (RP1) for the pinned pair $A_i,A_*$ independently of $U_i$. Cover $[-L,L]$ with $O(1+L/r)$ such intervals at deterministic centers. The oscillations of $X,Z,U_i$ within $2r$ of $p$ are at most $\varepsilon$ except with probability $O(h^\infty)$ by reflection and (C7), since $\varepsilon^2/r=L$. The opposite sign of $U_i$ in (C7) makes no difference since Brownian motion is symmetric. Hence near maximality and a record of $Z-X$ there imply, with $\Delta F(u)=F(p+u)-F(p)$,
$$
 \Delta(X+U_i)(u)\le4\varepsilon\quad (|u|\le1),\qquad
 \Delta(Z-X)(u)\le2\varepsilon\quad(-1\le u\le0).
$$
For three driftless Brownian motions the right half costs $C\varepsilon$ by reflection. On the left, $\Delta Z,\Delta X+2\varepsilon,-\Delta U_i+6\varepsilon$ must remain ordered for one unit, costing $C\varepsilon^3$. Indeed interchanging tails at first collision cancels colliding paths in the signed sum over endpoint permutations. The surviving probability integrates the determinant of the Gaussian densities started at $0,2\varepsilon,6\varepsilon$ over ordered endpoints. Subtract the first row from both others, then three times the second from the third. Taylor expansion bounds the last two row norms in $L^1$ by $C\varepsilon,C\varepsilon^2$. By independence of the halves, (C7) and Hölder of order ten to restore the drift of $Z$, the bad probability is at most
$$
 h^{-o(1)}(1+L/r)\varepsilon^{4(9/10)^2}+O(h^\infty)=h^{31/75-o(1)}.
$$

On good outside data, up to the stated exceptional probability, $M_i^K$ equals $\sup_{[-L,L]}(A_i+U_i+K_h A_*-A_*)$. Both suprema may be restricted to $(A_i+U_i)(z)\ge m_i-2\varepsilon$ by testing a maximizer for $m_i$. There the changes agree by local constancy and confinement. This replacement vector has common conditional law. On bad data clip $M_i^K-m_i$ to $[-\varepsilon,\varepsilon]$ at exceptional cost, and Taylor expand a bounded test with two bounded derivatives at $m$. The linear terms cancel conditionally by the individual laws. Even after multiplying by a unit bounded measurable test of the original Brownian motions the step costs $O(\varepsilon^2 h^{31/75-o(1)})+O(h^\infty)=h^{27/25-o(1)}$. Summing gives joint equality of $\sup(K_T R_i+G_i)$ with the initial data.

To test arbitrary entries $x_i,y_i$ let $c$ project onto a compact interval containing these points in its interior. By the support in Step 10 prescribe, up to pinning,
$$
 H(x)=x+n c(x),\quad V_i(x)=-n|c(x)-x_i|,\quad G_i(y)=-|y|-n|c(y)-y_i|.
$$
For fixed $n$ in balls of radius $\delta<1/8$, $V_i-H$ has a common negative linear upper bound at the right end and $|R_i(x)|\le C_n+3\delta|x|$. Thus the defining suprema localize and conditioning on shrinking balls is valid by continuity. Since $V_i-H$ is decreasing at the targets, $R_i=\widehat V_i$. Restore constants and let $n\to\infty$. The two penalties decrease the objective to $-\infty$ off the prescribed pair in the common compact given by $n=1$, yielding the desired entries minus $|y_i|$. Composition over consecutive independent time intervals and continuity recover the joint field.
