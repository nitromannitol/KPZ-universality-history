# Characteristic moments at the cubic and transverse scales

Use the sum of independent exponential weights of rates $a,b$, $0<a<b$, at each vertex, independent from site to site. The base direction is $\xi=(t_0,1-t_0)$ of [T1](../../checks/c2-0411/transfer.md) for this law, with $f(t)=g(t,1-t)$ and $s_0=f'(t_0)$. A slope $s$ will be called exposed here if $f(t)-st$ has a unique maximizing point, in $(0,1)$. Let
$$
 b_*(s)=\max_{0\le t\le1}(f(t)-st),\qquad
 \mu(s)=(b_*(s)+s,b_*(s)).
$$
For each deterministic exposed $s$ write $B_s$ for the Busemann limit at its contact, and $S_s(x,y)=B_s(x,y)-\mu(s)\cdot(y-x)$. Write $z_j=(\lfloor t_0 j\rfloor,j-\lfloor t_0j\rfloor)$, $d(x)=x_1-t_0(x_1+x_2)$, and
$$
 W_N(s)=N^{2/3}+N|s-s_0|,\qquad N\ge1 .
$$
All centered increments have the sign of starting passage value minus shifted passage value before centering. A recovering path takes steps of minimal outgoing Busemann increment.

**Theorem 1.** For every $p\in[1,\infty)$ there is $C_p<\infty$ such that for every deterministic exposed $s$ with $|s-s_0|\le1$, and every $N\ge1$,
$$
\begin{aligned}
 \left\|\max_{0\le j\le N}|S_s(0,z_j)|\right\|_p
     &\le C_p\sqrt{W_N(s)},\\
 \left\|\max_{x\text{ on a recovering path from }0,\ |x|_1\le N}
             |d(x)|\right\|_p
     &\le C_p W_N(s).
\end{aligned}\tag{KW1}
$$
The second maximum allows all choices of recovering paths. In particular at $s_0$ the bounds are $C_p N^{1/3}$ and $C_p N^{2/3}$. The second estimate of [ST1](../30-stations/transport.md) holds with exponent $1/3$.

The proof uses the disjoint strips of [30](../30-stations/transport.md) again. To estimate a strip exit, dominate the same path by the cocycle of a nearby supporting line. Uniform moment estimates for this comparison can be closed using a supremum over nearby slopes and shorter times. There is no assumption of a quadratic upper bound on the gap at $t_0$.

## 1. Inputs

The shape inputs and limit properties are checked in [29](../29-clock/check-input.md). The bound near either axis from the two extreme paths there ensures every finite slope has interior contacts. The contacts over a compact interval of slopes stay in a compact subinterval of $(0,1)$ by continuity and compactness. Nonunique contacts occur at most countably often, since the open interiors of their intervals are pairwise disjoint. Comparison slopes below may thus always be chosen exposed. Each comparison uses finitely many cocycles on one weight field. No uncountable intersection of almost sure events is needed.

The contacts supply the supporting coefficients $\mu(s)$ by differentiability and homogeneity. From (T4) at the chosen direction,
$$
 0\le L(s):=b_*(s)-b_*(s_0)+(s-s_0)t_0
                    \le (s-s_0)^2/4.
 \tag{KW2}
$$
Indeed testing $t_0$ gives the lower bound. For the upper bound maximize $-(t-t_0)^2-(s-s_0)(t-t_0)$ over all real $t$. In particular for $|s-s_0|\le1$ the means are bounded, and the gamma comparison in [T2–T3](../../checks/c2-0411/transfer.md), with both rates and both axes as checked for Theorem 11, gives
$$
 \|S_s(x,y)\|_p\le C_p\sqrt{|y-x|_1}
 \tag{KW3}
$$
also for incomparable sites by the triangle inequality. This is uniform in the deterministic exposed slopes indicated. We only use the upper moments.

## 2. A bound with a constant to be determined

Fix $p>6$ and an integer $M\ge1$. Set
$$
 K=1+\sup_{1\le N\le M,\ |s-s_0|\le1,\ s\ {\rm exposed}}
       \|S_s(0,z_N)\|_p/\sqrt{W_N(s)} .
$$
This is finite by (KW3). Unless specified otherwise constants below can depend on $p$ and the fixed model, but are independent of $M,K$. Take any such $s,N$. For every integer $R\ge W_N(s)$,
$$
 \left\|\max_{\substack{0\le j\le N\\ |h|\le R}}
       |S_s(0,z_j+(h,-h))|\right\|_p\le C K\sqrt R .
 \tag{KW4}
$$
To see this, moving the time index by $l$ with $h$ fixed has increment norm at most $C K\sqrt{l^{2/3}+l|s-s_0|}$ by stationarity, since the difference of the rounded positions is within two lattice steps of $z_l$ and (KW3) covers the correction. Moving $h$ by $k$ costs $C\sqrt{|k|}$. On the grid $[0,N]\times[-R,R]$ use dyadic subdivisions in both coordinates. More explicitly embed the index intervals starting from their left ends in intervals of lengths the next powers of two above or equal to $N$ and $2R$. Round a given index down to the mesh at level $j$, stopping each subdivision at unit length. The rounded indices stay in range. At level zero use the at most four corners that arise, each with bound $C K\sqrt R$ by the two preceding increment estimates from the origin. In going to level $j\ge1$ there are $O(2^{2j})$ possible links to the previous level. The changes in the two indices are at most $2N2^{-j}$ and $4R2^{-j}$ respectively, including after a subdivision stops. Thus each link costs at most $C K\sqrt R\,2^{-j/3}$ in $p$-norm. The maximum costs at most $C K\sqrt R\,2^{(2/p-1/3)j}$. Sum over $j$ to get (KW4).

## 3. The exit bound

Put $W=W_N(s)$ and denote the second maximum in (KW1) by $D_N(s)$. For any $R\ge8W$,
$$
 P\{D_N(s)\ge R\}\le C K^p (W/R)^{3p/2}.
 \tag{KW5}
$$
For $R>N$ this is immediate. Otherwise consider first an exit to $d(x)\ge R$ at level $j\le N$ and put $h=R/N$. Take an exposed slope $u$ with $h/2\le s_0-u\le3h/4$. The base displacement of $s$ satisfies $|s-s_0|\le h/8$. By (KW2),
$$
 (\mu(s)-\mu(u))\cdot x
 =(s-u)d(x)+j[L(s)-L(u)]
 \ \ge\ (3/8-9/64)R^2/N.
$$
For an exit on the left take $h/2\le u-s_0\le3h/4$ and use the same inequality at $d(x)\le-R$. At the first exit $|d(x)|\le R+1$ since the step change is at most one. Recovery on the selected segment and cocycle domination for $u$ give
$$
 B_s(0,x)=L_{\rm pp}(0,x)\le B_u(0,x)
$$
where $L_{\rm pp}$ is the endpoint-omitting passage value. Thus $S_u(0,x)-S_s(0,x)\ge c R^2/N$. Both $W_N(u)$ and $W_N(s)$ are at most $2R$. Apply (KW4) twice with integer radius $\lceil4R\rceil$ to cover all possible first exits, then Markov's inequality. This gives a bound $C K^p (N/R^{3/2})^p$, sufficient since $N\le W^{3/2}$. This proof does not sum a separate error over the $N$ levels.

## 4. Closing the moment bound

For an integer $R\ge 8W$ define $U_R$ as the maximum score
$$
 \text{sum of the first }N\text{ weights of a path}
                  -\mu(s)\cdot x
$$
over paths starting at zero, ending at level $N$ at $x$ and staying within $|d|\le R$. Such paths exist by rounding $t_0 j$. Write $S=S_s(0,z_N)$. On $D_N(s)<R$,
$$
 |S-U_R|\le
 \max_{|l|\le R+2}|S_s(z_N,z_N+(l,-l))|.
 \tag{KW6}
$$
All path scores are bounded above by the corresponding centered cocycle, and some path in the strip achieves it at its own endpoint. The $q$-norm of the right side is $C_q\sqrt R$ or less for every fixed finite $q$, by (KW3) and a one-dimensional dyadic sum with moment greater than two. This estimate uses no $K$.

Translate by $(3R,-3R)$ on the same field and write primes for the corresponding variables. Then $U_R,U'_R$ are independent copies, since the strips are disjoint. Moreover $\|S-S'\|_q\le C_q\sqrt R$ by additivity and (KW3) on the two transverse ends. Consequently for $z>0$,
$$
 \begin{aligned}
 P\{|S-U_R|>z\}&\le C K^p (W/R)^{3p/2}+ C_q R^{q/2} z^{-q},\\
 P\{|U_R-U'_R|>3z\}&\le C K^p (W/R)^{3p/2}+ C_q R^{q/2} z^{-q}.
 \end{aligned}
$$
Now let $\widetilde S$ be an independent copy of $S$ and $\widetilde U_R$ the strip maximum computed on its field. The pair $(U_R,\widetilde U_R)$ has the law of $(U_R,U'_R)$, even though $S,S'$ need not be independent. Apply the two bounds and the triangle inequality with $z=x\sqrt W$, $R=\lceil x W\rceil$, for $x\ge8$. We obtain
$$
 P\{|S-\widetilde S|>5x\sqrt W\}
    \le \min(1,C K^p x^{-3p/2}) + C_q x^{-q/2}.
 \tag{KW7}
$$
Take $q>2p$ and integrate against $p x^{p-1}dx$. Splitting the first integral at a constant times $K^{2/3}$ bounds it by $C K^{2p/3}$. Since $E S=0$, conditional Jensen gives $\|S\|_p\le\|S-\widetilde S\|_p$. Hence $K\le1+C K^{2/3}$, proving a uniform bound on $K$ for all $M$.

Finally apply (KW4) with $R=\lceil W\rceil$ and (KW5), taking $p$ as large as necessary for any prescribed norm. This proves (KW1). At $s_0$ the input (ST3) in the count inversion of [Theorem 1 of 30](../30-stations/transport.md) now holds with power $1/3$. The bounded rounding error and the integrated count tail there are unchanged. This gives the stated improvement to (ST1). $\square$

