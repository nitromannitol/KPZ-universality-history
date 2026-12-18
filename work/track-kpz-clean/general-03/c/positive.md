# Positive kernels and point masses

Let the evolution on the line be $\tau\log\int e^{f(x)/\tau}Q_{s,t}(x,y)\,dx$ with $\tau>0$ and continuous positive kernels, composing by integration. Assume the continuous profiles of at most linear growth in absolute value are admissible in each orientation. Assume almost surely, simultaneously in $s<t$, that all ordered two-by-two minors are nonnegative. Use $v,b(d),S,W_0$ of [Theorem 1.1](../../manuscript/scale/scale.tex), put $X=vTs+W_0x$ and $Y=vTt+W_0y$, and define
$$
 L_T(x,s;y,t)=\frac{\tau\log Q_{Ts,Tt}(X,Y)-d(Y-X)-b(d)T(t-s)}{S}.
 \tag{PK1}
$$

**Proposition 2, conditional on Theorem 1.1 and its stationary estimates in Section 2.** Suppose the theorem applies to $Q$ and its reflected transpose $Q_{-t,-s}(-y,-x)$ at slope $d$, with the same $b$ near $d$ and the same $D$. Then $L_T$ converges in law locally uniformly on $s<t$ to the directed landscape. All the continuous initial profiles of the theorem use this same landscape. In particular the conclusion holds for [the stochastic heat equation](white.md), since the reflected transpose there has the original law.

The proof uses ordered minors to compare spatial increments of $L_T$ to spatial increments of tilted stationary solutions. The time comparison uses composition. It does not require a pointwise bound on the weight of a single intermediate position by the total integral.

**Stationary solutions, conditional on Section 2.** Fix $a<b$. Write $\varepsilon=\tau/S$ and $\mu(dx)=W_0\,dx$. We suppress $T$ and the time arguments of $L=L_T$ where clear. For each integer $\ell$ there are forward and backward solutions $F_\ell,G_\ell$ on $[a,b]$ satisfying
$$
 \begin{aligned}
 e^{F_\ell(y,t)/\varepsilon}
 &=\int e^{(F_\ell(x,s)+L(x,s;y,t))/\varepsilon}\,\mu(dx),\\
 e^{G_\ell(x,s)/\varepsilon}
 &=\int e^{(G_\ell(y,t)+L(x,s;y,t))/\varepsilon}\,\mu(dy).
 \end{aligned}
 \tag{PK2}
$$
Use stationary rows at $a$ of raw slope $d+\ell S/W_0$ and in the reflected experiment at $-b$ of raw slope $d-\ell S/W_0$, pinned in the scaled coordinates. They can all be taken independent of the noise and of each other at their starting faces. Only finitely many are needed at a time, for sufficiently large $T$. For every $\rho>0$,
$$
 \begin{aligned}
 |F_\ell(x,t)-\ell x-\ell^2(t-a)/4|&\le C_\ell+\rho(|x|+|\ell|),\\
 |G_\ell(x,t)-\ell x-\ell^2(b-t)/4|&\le C_\ell+\rho(|x|+|\ell|),\\
 \sup_{\ell\in\mathbb Z}\limsup_{T\to\infty}\mathbb P(C_\ell>M)&\longrightarrow0
                    \qquad(M\to\infty).
 \end{aligned}
 \tag{PK3}
$$
Here the constants depend on $a,b,\rho$. In fact the mean coefficients converge for each $\ell$ to $\ell^2/4$ by (1.7)–(1.8) of the theorem. For the centered fields on $|x|\le R$ the norm of the supremum of order $k$ is bounded by
$$
 C_{k,a,b}(\sqrt{1+R}+(1+|\ell|)^{(p-1)/2}), \qquad 2<p<3 .
$$
This is the box bound of Section 2, subdividing the bounded time range. It applies at every radius here. Indeed the maximum error is bounded by $\tau\log3$, and the quadratic ratio limit (1.7) gives $G(zr)\le C z^p G(r)$ for $z\ge1$ and $zr$ sufficiently small by doubling and monotonicity. This is precisely the upper bound used for the box proof, up to a fixed factor absorbed in its choice of comparison slope. Also $G(r)/r^p\to\infty$. Summing Markov bounds on doubled intervals beginning at radius $M+|\ell|$, with $(p-1)/2<1$, proves (PK3). The same statements for the reflected experiment give the second line.

**Exit probabilities, proved from (PK2)–(PK3).** Normalize the two integrands in (PK2) to probabilities $P_{\ell,y}^-$ on starts and $P_{\ell,x}^+$ on ends. Each assertion below holds uniformly for times in $[a,b]$ and prescribed points in a fixed compact, with arbitrarily high probability for large $T$. The estimates concern integrals, so there is no cost for the number of points. For a set $I$,
$$
 P^-_{\ell,y}(I)\le
 \exp\left(\frac{\sup_{x\in I}(F_\ell-F_j)(x,s)-(F_\ell-F_j)(y,t)}{\varepsilon}\right).
 \tag{PK4}
$$
The same formula holds for $P^+$ with reversed time and $G$.

1. For duration at least $\eta>0$ and sufficiently large fixed $m$, the probabilities at slope $m$ put at least half their mass to the right of the compact, and those at $-m$ put at least half to its left. In (PK4) take $j=0$. For $|y|\le R$ and $I=(-\infty,R]$ the numerator at $m$ is at most $2mR-\eta m^2/4+2(C_m+C_0)+O_\rho(m+R)$ by (PK3). Use the reflected bounds for the other cases.
2. At slope zero the probabilities put at least half their mass in some fixed larger compact at all durations. Compare to $j=\pm1$ on the two exterior intervals using $\rho<1/4$.
3. For each $\delta,A>0$ and sufficiently short durations the slope zero probabilities give mass at most $2e^{-A/\varepsilon}$ to points at distance at least $\delta$ from the prescribed point. For $x\ge y+\delta$ take $j=m$ and $\ell=0$. The numerator is at most
$$
 -m\delta+m^2(t-s)/4+2(C_0+C_m)+2\rho(m+2R+\delta).
$$
Take $\rho<\delta/8$, then a tight bound for the two constants, then $m$ large and finally the duration small. Use $-m$ on the other side.

**Spatial comparison, proved.** Restrict the duration to at least $\eta$. For $y<y'$ in the compact and $x$ there, ordered minors give
$$
 F_{-m}(y',t)-F_{-m}(y,t)-\varepsilon\log2
 \le L(x,y')-L(x,y)
 \le F_m(y',t)-F_m(y,t)+\varepsilon\log2 .
 \tag{PK5}
$$
For the upper bound integrate the ordered minor inequality over $x'\ge x$ with weight $e^{F_m(x',s)/\varepsilon}\mu(dx')$ and use $P^-_{m,y}([x,\infty))\ge1/2$. For the lower bound integrate over $x'\le x$ with the opposite tilt and use $P^-_{-m,y'}$. The same comparisons with $G$ hold for variation of $x$. By Section 2 of the theorem these finitely many solutions are tight with continuous limits, so the estimates give spatial equicontinuity in probability.

Use assertion 2 on the enlarged start interval $I$ containing the original compact, then (PK5) on this enlargement. The integral over $I$ in the first line of (PK2) at zero slope is between one half and one times its total. Since $\varepsilon|\log\mu(I)|\to0$ and the oscillation over $I$ is tight, this bounds $|L|$ in probability uniformly on the compact.

For every $A>0$ also
$$
 L(x,s;z,t)\le C-A|z|\qquad(z\in\mathbb R)
 \tag{PK6}
$$
with $C$ tight, uniformly for compact $x$ and the indicated durations. For $z\ge0$ and $x'\in[x,x+1]$, ordered minors give $L(x,z)-L(x',z)\le L(x,0)-L(x',0)$. Integrate in $x'$ using the first line of (PK2) at a negative integer tilt below $-A-1$. Compact boundedness and (PK3) give the result. For $z\le0$ use $[x-1,x]$ and the opposite tilt. This also bounds the free start by the reflected argument.

**Time comparison, proved.** For $s<t'<t$ use
$$
 L(x,s;y,t)=F_0(y,t)+
 \varepsilon\log\int
 \exp\left(\frac{L(x,s;z,t')-F_0(z,t')}{\varepsilon}\right)
 P_{0,y;t',t}^-(dz).
$$
On the duration range $t'-s\ge\eta$, the numerator in the exponential is bounded above on the whole line and in absolute value on $|z-y|\le1$, with arbitrarily high probability, by some constant $C$ by (PK3) and (PK6). For $0<\delta<1$ use assertion 3 with $A>2C+1$. The outside integral is then negligible relative to the inside one. On $|z-y|\le\delta$ apply the spatial moduli and continuity in probability of $F_0$, then send $\delta\downarrow0$. The backward formula treats changes of starting time. This proves tightness on every compact away from the diagonal.

**Identification, conditional on Theorem 1.1.** Along a convergent subsequence, the scaled output from a continuous profile $f$ of at most linear growth at a fixed time $s$ is given in the limit by
$$
 \sup_x\{f(x)+L_*(x,s;y,t)\},
$$
where $L_*$ is the limiting kernel. Indeed (PK6) with a larger coefficient removes the tails on the logarithmic scale by integrating the remaining exponential of negative linear growth. The estimate passes to the limit by closedness on increasing compacts. On compact sets the largest integrand bounds the integral above after multiplication by the volume. Restricting to a neighborhood of a maximizer gives the lower bound, since fixed intervals have $\varepsilon\log\mu(I)\to0$. These bounds apply along every converging sequence of terminal points and times away from the starting face. Use a coupling with local uniform convergence and tight linear bounds, or first truncate at deterministic radii and then increase them.

Take the countable family $f(x)=-j|x-u|$ with rational $u,s$ and positive integers $j$. By Theorem 1.1 the joint law is the same as with one directed landscape. Let $j\to\infty$. The two suprema decrease to the two kernels at $u$ by continuity and the tail bound, using the parabolic bound of Section 7 for the landscape. This identifies every joint law on a countable dense set. Continuity completes the argument. The same integral comparison gives joint convergence with the other inputs of Theorem 1.1.

## Uniform bounds for white noise

Let $Q$ now be the kernel of [Proposition 1](white.md), put $h=t-s$ and use $X,Y$ from (PK1). Define
$$
 A_T(x,s;y,t)=\frac{\tau\log (Q_{Ts,Tt}(X,Y)/p_{\kappa Th}(Y-X))-b(0)Th}{S}
   =L_T(x,s;y,t)+\frac{(x-y)^2}{h}
     +\frac{\tau}{2S}\log(2\pi\kappa Th).
 \tag{PK7}
$$
Here $p_u$ is the Gaussian density of variance $u$. For $H>0$, $\delta>0$ and $0\le\gamma<1/4$ use the norm
$$
 \|A\|_{H,\gamma,\delta}=
 \sup_{\substack{-H\le s<t\le H\\ x,y\in\mathbb R}}
 \frac{|A(x,s;y,t)|}{(t-s)^\gamma(1+|x|+|y|)^\delta}.
$$

**Corollary 3, conditional on Theorem 1.1 and Section 2.** For every such $H,\gamma,\delta$, as $T\to\infty$, $A_T$ converges in law in this norm to $\mathcal L(x,s;y,t)+(x-y)^2/(t-s)$. Every positive moment of the norm converges. In particular the raw scores have convergent moments of the supremum in absolute value on every compact away from the diagonal. For each fixed $T>0$ the norm of $A_T$ with $\gamma=1/4$ is infinite almost surely.

**Compact moments, conditional on Section 2.** For the heat kernel, (PK3) holds with $\sup_{\ell,T\ge1}\|C_\ell\|_k<\infty$ at every finite order. Here $\ell$ ranges over all integers. Indeed at zero tilt use (2.5) and the summation for (2.8), with $p=2$ and the exact quadratic $G$ as in Section 14. At bounded $T$ use (SH5) on unit spatial intervals after repinning and Brownian growth. For every $\ell$ the shear identity of Proposition 1 gives
$$
 F_\ell(x,t)-\ell x-\ell^2(t-a)/4
 \ \overset{\rm law}=\ F_0(x+\ell(t-a)/2,t)
$$
as fields. Decreasing the coefficient of $|x|$ for the zero tilt proves the assertion also for the tilted solutions, and time reversal gives the backward version.

For each fixed compact away from the diagonal and $u\ge1$, apply (PK3) at $0,\pm1$ and $\pm m$ with $m=\lceil C_*u\rceil$ and $\rho=1/8$. Require each random constant to be at most $u$, at total cost $C_k u^{-k}$ in probability. In assertion 2 one may take $I=[-C'u,C'u]$ with $C'$ fixed sufficiently large. In assertion 1 take $C_*$ large in terms of $C'$, the duration lower bound and the compact. The estimates hold at every $T\ge1$ since $\varepsilon$ is bounded. On the enlarged compact the five solution pairs have absolute value $O(u^2)$ and $\varepsilon|\log\mu(I)|\le C(1+\log u)$. Thus (PK5) and the integral bound give $\sup |L_T|\le C u^2$ off the stated exception. This proves all compact moments uniformly.

**Short times and large positions, proved from compact moments.** By (PK7), $A_T$ is invariant in law under affine shears and translations of space and translation of time. Take $0<r\le1$ dyadic and $r\le h\le2r$. If $Tr\ge1$, then the exact identity
$$
 A_T(x,s;y,t)=r^{1/3} A_{Tr}(r^{-2/3}x,r^{-1}s\,;\,r^{-2/3}y,r^{-1}t)
$$
uses the same noise. Thus on a box translated and sheared to spatial size $O(r^{2/3})$ and time size $O(r)$ each supremum norm of order $k$ is at most $C_k r^{1/3}$. If $Tr<1$, scale physical time by $Tr$ and physical space by $\sqrt{\kappa Tr}$. On these same boxes the endpoints in the new space units stay bounded since $(Tr)^{2/3}\le(Tr)^{1/2}$. The noise coefficient in absolute value is $|\beta|\kappa^{-1/4}(Tr)^{1/4}$. The compact log estimate in the proof of (SH4), valid with changed constants for coefficients in any fixed bounded interval, bounds the norm by
$$
 C_k T^{-1/3}\big((Tr)^{1/4}+Tr\big)\le C_k r^{1/4}.
$$

In the unit spatial intervals about $i,j\in\mathbb Z$, use spatial mesh $r^{2/3}$ and temporal mesh $r^{5/3}/(10(1+|i|+|j|))$. As for (SH4), shearing along a representative segment puts each box in the stated ranges. There are at most $C_H(1+|i|+|j|)^2r^{-14/3}$ boxes. For larger durations there are finitely many scales with the same polynomial spatial cost. Hence the sum of the $k$th moments of the weighted suprema is finite uniformly in $T\ge1$ provided
$$
 k(1/4-\gamma)>14/3,\qquad k\delta>4 .
$$
The tails of this sum vanish uniformly when $h\downarrow0$ or $|x|+|y|\to\infty$. Local convergence from Proposition 2 and (PK7) therefore gives convergence in the asserted norm, by continuous cutoffs exhausting the open time region and the line. The same bounds pass to the limit on every box. Arbitrarily large $k$ give convergence of all moments.

**Endpoint obstruction, proved.** At a fixed $T>0$, divide $A_T(0,0;0,h)$ by $h^{1/4}$. As $h\downarrow0$ this converges in law to a nondegenerate centered Gaussian. Indeed (SH2) gives a Gaussian first term of variance proportional to $\sqrt h$ in the normalized kernel, with higher terms of second norm $O_T(\sqrt h)$. The logarithm has the same first order expansion in probability and the centering is $O_T(h)$. At each mesh $h$ the corresponding observations on disjoint intervals of this length in $[-H,H]$ are independent with this common law. Their maximum exceeds every fixed threshold with probability tending to one. This proves the obstruction for the fixed microscopic fields, leaving the limiting landscape's own modulus unrestricted.

## Initial measures

**Corollary 4, conditional on Corollary 3.** Fix a starting time $s$ and a finite duration bound $B>0$. Let $\nu_T$ be nonzero positive locally finite measures in the scaled starting coordinate. Suppose for some $C<\infty$ and $0\le c<1/B$,
$$
 \varepsilon\log\nu_T([j,j+1])\le C+cj^2\qquad(j\in\mathbb Z).
$$
Assume a nonidentically $-\infty$ upper semicontinuous $f:\mathbb R\to[-\infty,\infty)$ satisfies, for every compact $K$ and open $O$,
$$
 \limsup_{T\to\infty}\varepsilon\log\nu_T(K)\le\sup_K f,\qquad
 \liminf_{T\to\infty}\varepsilon\log\nu_T(O)\ge\sup_O f,
$$
with $\log0=-\infty$. Then, locally uniformly on $0<t-s\le B$,
$$
 \varepsilon\log\int e^{L_T(x,s;y,t)/\varepsilon}\,\nu_T(dx)
 \ \Longrightarrow\ \sup_x\{f(x)+\mathcal L(x,s;y,t)\}.
$$
The assertion is joint for every finite list of such deterministic inputs and the kernel. It includes point masses and the profile measures $e^{f_T/\varepsilon}\mu$ when $f_T\to f$ locally uniformly with a common linear upper bound.

**Proof, conditional.** Couple convergence in Corollary 3 with $\gamma=0$ and $\delta=1$. On compact terminal windows away from $s$ the contribution of $[j,j+1]$ is bounded after scaled logarithm by $-(1/B-c)j^2+O(1+|j|)$, with a finite random constant. Summing the Gaussian tail removes the exterior uniformly. The open set bound gives the corresponding quadratic upper bound for $f$ by using at most two adjoining intervals near each point. On compacts use a finite cover by closed intervals, the upper bound for their masses and uniform continuity of the limiting kernel. The open set bound in a small interval about a maximizing start gives the reverse inequality. Both arguments hold along every convergent sequence of terminal points, proving local uniform convergence.
