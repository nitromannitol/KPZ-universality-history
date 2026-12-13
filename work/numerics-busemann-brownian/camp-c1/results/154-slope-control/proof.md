# Controlling the slopes of optimal prefixes by ordinary passage times

Fix a compact label interval in the real moment class of [117](../117-limits/proof.md) with moment $r>5$ and top mass below $p_c$. Include all sufficiently high integer clips from [115](../115-tail/proof.md), with common constants. Take $D$ large so the interval is contained in $[-D+1,D-1]$. As usual write $f(p)=g(p,1-p)$, $b(e)=\max_p(f(p)-ep)$. Put
$$
          s(p)=f'(p),\quad s(0)=+\infty,\quad s(1)=-\infty,
      \qquad \bar s(p)=\max(-D,\min(D,s(p))).
$$
The two boundary conventions agree with the one-sided limits by the near-axis expansion in 115. Let $\nu>106$ be fixed and $\epsilon>0$ sufficiently small for (T2) of 115.

Use a starting point $z$ and the north-east path convention omitting the last vertex. For an integer $n\ge2$ let $\mathcal E_n$ be the event of an ordinary passage error larger than $C_* n^{1-\epsilon}$ in absolute value for some pair of comparable endpoints in $z+[0,2n]^2$, with $C_*$ sufficiently large in (T2). Thus
$$
               \mathbb P(\mathcal E_n)\le C n^{2-r+2r\epsilon}.
\tag{SLP1}
$$
For a finite horizon $t$ one can restrict the tests to endpoints at levels at most $t$ above $z$, and then the event uses only weights at levels strictly below $t$. The estimates below still hold on replacing $C_*$ everywhere in the events by $C_*+2$.

**Theorem.** Outside $\bigcup_{j\ge0}\mathcal E_{2^j K}$, if $p_K$ is the initial horizontal fraction over $K\ge2$ steps of any of the following paths, then
$$
                 |\bar s(p_K)-d|\le C K^{-\epsilon/(1+\nu)} .
\tag{SLP2}
$$
The paths are all recovering paths of the stationary field of label $d$ from $z$, or all optimal paths from $z$ to the affine terminal line of any duration $t\ge K$ with terminal contribution $-d$ times the horizontal displacement. For the latter one needs only tests with $2^j K\le t$ and the finite horizon convention. For the former the assertion holds almost surely. In particular, for all sufficiently large $K$ an initial straight run of length $K$ forces one of these ordinary errors. This last implication has no separate event concerning a distant stationary height.

## 1. Comparing slopes

Write $D_e(p)=b(e)+ep-f(p)\ge0$. If $q\in(0,1)$ and $e=s(q)$ then
$$
                D_e(p)\ge c\,|\bar s(p)-\bar s(q)|^{1+\nu}
                     \qquad(0\le p\le1).
\tag{SLP3}
$$
Indeed $a\mapsto D_a(p)$ is convex and decreases in the weak sense when moving from $e$ toward $s(p)$. At interior $p$ it is minimized at $s(p)$, and the endpoint cases follow from $b'(a)=-v(a)$ with $v(a)$ the contact velocity. If the clipped slopes differ, the segment from $\bar s(q)$ to $\bar s(p)$ lies on this directed interval. Start at $u=\bar s(q)$ and move toward $\bar s(p)$ by distance $2h=\min(2,|\bar s(p)-\bar s(q)|)$. The three values of $D$ at the starting point, midpoint and end are nonincreasing and nonnegative. Their second difference is at least $c h^{1+\nu}$ by (SP1) of [153](../153-spread/proof.md). Thus the first value is at least this much. Since the clipped distance is at most $2D$, the estimate follows. The identical bound holds with $q=v(d)$ and $e=d$.

Take any ordinary maximizing path and two of its prefixes of lengths $n,l$ with $n<l\le2n$. Write $p,q$ for the respective horizontal fractions, $p'$ for the fraction between the two endpoints and $\theta=n/l$. On $\mathcal E_n^c$ the equality of scores along this path gives
$$
              f(q)-\theta f(p)-(1-\theta)f(p')\le C n^{-\epsilon}.
$$
For $0<q<1$ the left side is $\theta D_{s(q)}(p)+(1-\theta) D_{s(q)}(p')$. At $q=0,1$ the two fractions are identical. Since $\theta\ge1/2$, in all cases
$$
                   |\bar s(p)-\bar s(q)|\le C n^{-\epsilon/(1+\nu)} .
\tag{SLP4}
$$
No uniform modulus down to either axis was used.

## 2. Initial runs

For an affine terminal line, take all lengths $2^jK\le t$, appending $t$ at the end if needed. The error test at the last dyadic length also includes paths of length $t$. A nearest lattice approximation to the contact $v(d)$ has deterministic loss at most $C$ in total score, by the uniform interior bounds of 115. Testing that site gives $D_d(p_t)\le C t^{-\epsilon}$. Apply (SLP3) and sum (SLP4) over the successive lengths, a convergent geometric sum bounded by the right side of (SLP2).

For the stationary field, any recovering path is optimal between its own vertices by additivity and domination. At lengths $n=2^jK$ tending to infinity all its endpoint fractions converge to $v(d)$ almost surely. In fact (OI4) of [135](../135-old-input/proof.md), now applicable by 153, gives sublinear deviations of the cocycle from its plane on these squares almost surely by Markov's inequality and summation. The ordinary passage deviations are also sublinear by (SLP1). Since the two scores agree on every recovering path, $D_d(p_n)\to0$ simultaneously on those paths and the unique contact in [149](../149-strict/proof.md) gives the claim. Thus $\bar s(p_n)\to d$, and summing (SLP4) up to infinity proves (SLP2). A straight start of either orientation gives $|\bar s(p_K)-d|\ge1$, proving the final assertion. Every finite recovering prefix extends by recovery. $\square$

Under reversal to the arriving convention an affine start $h_i=di$ contributes $-d$ times the horizontal displacement plus the deterministic height of the terminal station on the affine profile. The same straight-run implication therefore applies to the optimizers used in the two-column edge estimate (AE5) of [151](../151-affine-edges/proof.md).
