# Age and length of the pair seen at two stations

Take the line system of [Theorem 1](ancestry.md) and use the upstream indexing of [30, pairs](../30-stations/pairs.md). At age $u$ of a pair let $\mathcal A,\mathcal B$ be the sets of upstream indices with a discrepancy in the first, respectively second, of the two successive changes. They are disjoint intervals and their union is an interval. Thus when both are nonempty they are consecutive. Put $x=\#\mathcal A,y=\#\mathcal B$. As in 30 write $\mathcal M$ for the measure integrated over all source pairs and ages with the two rates as weight, normalized by $r$. Its restriction to
$$
 E_n=\{0\in\mathcal A,\ n\in\mathcal B\}\ \cup\
     \{0\in\mathcal B,\ n\in\mathcal A\}\qquad(n\ge1)
$$
has total mass one by (ST11). Write $P_n^*$ for this probability. The first alternative uses a backward source and the second a forward source. Put $q(n)=\mathcal M\{0\in\mathcal A,\ n\in\mathcal B\}$ as in (ST22).

**Theorem 2.** Uniformly for $n\ge1$, every $t\ge0$ and fixed $u_0\ge1$,
$$
 P_n^*(u\le t)\le C_{u_0}(W(t)/n)^{u_0},\qquad
 P_n^*(u>t)\le C n/W(t).
 \tag{AG7}
$$
For integers $1\le d\le n\le D$ and $0<\beta<1$,
$$
 P_n^*(\min(x,y)\le d)\le C_\beta(d/n)^\beta,\qquad
 P_n^*(\max(x,y)\ge D)\le C_\beta(n/D)^\beta .
 \tag{AG8}
$$
At a label of (SG8) the widths $W(t)$ are comparable to $(1+t)^{2/3}$, so (AG7) localizes the relevant age at scale $n^{3/2}$. The statements apply to (T1) as well using its own $W$.

**Proof.** Write $e_t(n)$ for (P3) on the line at the two departure sites at separation $n$, without normalization. This is the expected sum of rates of initial single changes affecting both sites at time $t$. As in [29, mixed](../29-clock/mixed.md), finite-time convergence and the exact mass limit give
$$
 P_n^*(u\le t)=e_t(n)/r,\qquad
 1-e_t(n)/r=\frac1r\sum_{l=P_0,D_0} a_l E\min(\# I_l(t),n).
 \tag{AG9}
$$
For the second identity translate over all source positions and use that an interval of length $z$ has $(z-n)^+$ ordered pairs of its sites at separation $n$ in a fixed direction. Subtract this count from the mass equality in (AG1). This gives the second bound of (AG7). For a common influencing coordinate the predicted ancestor stations differ by $n$. At least one error is at least $n/2$, so (AG2) gives the first bound, using the rate bound $b$.

To use the same formula at two separations fix a common source station at zero, keeping all possible types of initial pairs whose first site is at that station. Define $\mathcal H$ as the measure on age, lengths and initial type obtained with these sources and the same integrated rate normalization as $\mathcal M$, keeping only $x,y>0$. Translation gives, for every nonnegative test $g$ of those variables,
$$
 E_n^* g=\int g K_n(x,y)\,d\mathcal H,\qquad
 K_n(x,y)=\min(n,x,y,(x+y-n)^+).
 \tag{AG10}
$$
Indeed the number of translations putting one of two successive intervals at zero and the other at $n$ is the displayed integer, in either order. In particular $\mathcal H$ has mass one since $K_1=1$ on its support. The restriction to backward types gives $q(n)$ when integrated against $K_n$.

If $\min(x,y)\le d\le n$, then $K_n\le K_d$. Therefore for any $t$ the first probability of (AG8) is at most
$$
 P_n^*(u\le t)+P_d^*(u>t)
 \le C_{u_0}(W(t)/n)^{u_0}+C d/W(t).
$$
If $\max(x,y)\ge D\ge n$, then $K_n\le K_D$ and the second probability is at most
$$
 P_D^*(u\le t)+P_n^*(u>t)
 \le C_{u_0}(W(t)/D)^{u_0}+C n/W(t).
$$
Every scale $w\ge1$ can be achieved up to fixed factors by $W(t)$ by taking the first dyadic height reaching it in (SG1). In the first bound choose $w=n(d/n)^{1/(u_0+1)}$ and in the second $w=D(n/D)^{1/(u_0+1)}$. Taking $u_0$ arbitrarily large proves (AG8). $\square$

## Spatial continuity

**Corollary 3.** For $n\ge1$,
$$
 |q(n+1)-q(n)|\le 1/n.
 \tag{AG11}
$$
In particular (ST15) is equivalent to $q(n)\to\delta$. Furthermore let $E^+_{i,j}=\{i\in\mathcal A,\ j\in\mathcal B\}$ for $j>i$, and use any fixed bounded function $g$ of the entire integrated sample, the same for both tests. If $n=j-i$, $d=\max(|i-i'|,|j-j'|)\le n/4$ and $0<\beta<1$, then
$$
 \big|\mathcal M[\mathbf1_{E^+_{i,j}}g]-
             \mathcal M[\mathbf1_{E^+_{i',j'}}g]\big|
 \le C_\beta\|g\|_\infty(d/n)^\beta .
 \tag{AG12}
$$
This includes all the weights of (ST16), with fixed center and common test while moving the two checked sites.

**Proof.** The first difference of $K_n$ is $+1$ if $\min(x,y)\ge n+1$, $-1$ if $\max(x,y)\le n<x+y$, and zero otherwise. The two regions have equal $\mathcal H$ measure since $\int K_n=1$ for all $n$. The mass of the first region is at most $1/n$ since $K_n=n$ there. Restricting to any one source type or union of types proves (AG11). If the averages in (ST15) converge, so do the averages over $n\le k\le(1+\eta)n$ for each fixed $\eta>0$, with the same limit. By (AG11) these differ from $q(n)$ by at most $\eta$. Send $\eta\downarrow0$. The converse follows by averaging.

For (AG12) it suffices to bound the measure of the symmetric difference of the two events. For each pair at the fixed source the allowed translations for each event form an integer interval of length $K_n$ or $K_{j'-i'}$ for backward types, empty for forward types. The two endpoints are a maximum of lower endpoints and a minimum of upper endpoints, changing by at most $d$ each. Thus the number of translations lost from the first interval is at most $\min(2d,K_n)$, and similarly for the gains with $j'-i'$. This remains true if the new interval is empty by the same lower and upper inequalities.

For $1\le l<n$,
$$
 P_n^*(K_n\le l)\le P_n^*(\min(x,y)\le l)+
                     l\,\mathcal H\{\max(x,y)\le n<x+y\}.
$$
Indeed when $K_n<n$ is not given by either length and is positive, the decreasing side of the trapezoid is in force. The second term is at most $l/n$ by the preceding equal-mass calculation. By (AG8) the whole expression is at most $C_\beta(l/n)^\beta$. Thus
$$
 \int\min(2d,K_n)\,d\mathcal H
 =E_n^*\min(1,2d/K_n)\le C_\beta(d/n)^\beta
$$
by summing over dyadic ranges of $K_n$ starting at $2d$ and using $\beta<1$. The case $d=0$ is immediate. The corresponding term for $j'-i'\ge n/2$ has the same bound, increasing the constant when $2d\ge j'-i'$. Integrating the loss and gain proves (AG12). $\square$

