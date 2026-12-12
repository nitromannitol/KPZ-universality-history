# Preliminary simultaneous confinement at a selected merger

Use [50, histories](../50-conditional/history.md) with fixed $A,D\ge1$, $\epsilon$ sufficiently small, say $\epsilon\le1/64$, and $L_0$ sufficiently large. Take a fixed label in the two-rate model of [51](../51-moduli/stationary.md). Write $O=(u_*,j_*)$ for the time and station of the merger opportunity of the two actual sweep paths to $D_0,D_k$ at time zero, $n\le k\le n^2$. Let $\tau=-u_*$ and use the following three portions.

* The two paths going from the merger to the observations, over durations $0\le r\le\tau$.
* The one common path traced backwards from the merger, to duration $\tau$ further back.

These are raw vector-minimizing paths for their fixed endpoint sites on every subinterval, by (WO1). On a forward portion write $X(r)=j(u_*+r)-j_*-vr$ in terms of the path's station at that time. On the backwards portion use $X(r)=j(u_*-r)-j_*+vr$. At the split itself the two sides of an update may differ by one station. Allow either limiting position in suprema. Choose one consistent convention for path endpoints of adjacent time intervals.

For the rest of 52 use
$$
 a=m_0-L_0 K,\qquad b=m_0,\qquad h_m=2^m,\quad w(m)=W(h_m)
 \qquad(a\le m\le b).
$$
Here $m_0,K$ are the duration exponent at the coarsest level and the number of refinements in 50. The letters $a,b$ in 52 are **scale indices**, unrelated to the two phase rates.

**Lemma 1.** For some fixed $P<\infty$, apart from an event of probability $O(n^{-1})$, $\sqrt n\le\tau\le n^8$, the station of the merger has absolute value at most $n^{10}$, and simultaneously on all three portions
$$
 \sup_{0\le r\le 2h_m}|X(r)|\le (\log n)^P w(m)
                   \qquad(a\le m\le b).
 \tag{AN1}
$$
We give the proof since applying deterministic-time estimates directly at the chosen point could lose a factor of polynomial order in $n$.

## 1. At the outer endpoints

The age and station bounds follow from (OR5), $W(\sqrt n)\le C\sqrt n$, $W(n^8)\ge c n^4$, and the factorial bound in [50, Lemma 2](../50-conditional/history.md). On this range of ages, for either fixed terminal and all $1\le u\le 2 n^8$ the difference between its ancestral station at age $u$ and its characteristic has absolute value at most $(\log n)^{P_0} W(u)$ with probability at least $1-O(n^{-3})$, for a sufficiently large fixed $P_0$. Apply (MO2) from [51](../51-moduli/stationary.md) on successive dyadic durations ending at the given departure, and use (SG1) for comparability within a factor two. This proves $|X(\tau)|\le C(\log n)^{P_0} W(\tau)$ on the forward portions and also on the backward portion by subtraction of the two estimates at ages $\tau,2\tau$ on the first terminal's path.

## 2. Iteration towards the merger

Fix a compact interval of positive speeds containing $v$ in its interior as in [51, Theorem 3](../51-moduli/secants.md). The following deterministic box estimates may be applied simultaneously, except on an event of probability $O(n^{-3})$. Put $R=(\log n)^{P_1}$ for $P_1>P_0$ sufficiently large. For every possible starting point with time and station in $[-3n^{10},3n^{10}]$, every $h_a\le H\le n^8$, and either forward or backward traversal, any raw vector-minimizing segment of length $H$ with station displacement within $3R W(H)$ of its characteristic stays within $C R^{1-\delta} W(H)$ of its endpoint secant. Indeed cover the possible intervals using dyadic durations $s$ with $2H\le s<4H$ and boxes anchored at integer times and stations. One can start the box at the integer time just before the earlier endpoint and at its nearest characteristic station. Thus the initial centered station is bounded by a constant and the final one by $C R W(s)$. The slope differs from $v$ by at most $C R W(H)/H=o(1)$ by (SG7) and the lower duration bound. Apply (MO9) with fixed comparison constants and take a union over the polynomially many boxes. The stretched exponential failure bounds suffice on increasing $P_1$. This argument concerns any such word segment, irrespective of the rest of the path.

Choose a fixed integer $M$ so large that
$$
 W(H)/(M W(H/M))\le 1/8
$$
whenever $H/M\ge h_a$, using (SG7). Suppose $|X(H)|\le R W(H)$, initially true at $H=\tau$. The bound $|X(0)|\le1$ and the secant estimate give for $0\le r\le H$,
$$
 |X(r)|\le 1+(r/H)R W(H)+C R^{1-\delta} W(H).
$$
At $H/M\ge h_a$ the right side is at most $R W(H/M)$ for sufficiently large $n$, since $M$ is fixed and $R\to\infty$. Iterate while the next length is at least $h_a$. For each $m$ in the stated range some tested $H$ lies between $2h_m$ and $2M h_m$, since $\tau\ge\sqrt n$ for large $n$. Apply the bound at this duration and (SG1) to prove (AN1) with a larger $P$. $\square$

