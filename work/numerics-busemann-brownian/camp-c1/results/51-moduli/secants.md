# Deviation from the line through the two endpoints

Use [Proposition 1](stationary.md) with $s\ge1$, $n=W(s;p)$ and the raw vector-minimizing paths of [39](../39-words/rank.md). Fix $B<\infty$, $0<\epsilon<1$, and a compact interval of positive speeds $\mathcal V$ in the interior of the speeds attained by an enlarged compact interval of labels. We only need a neighborhood of $v=v(p)$. Enlarge the label interval as necessary in uniform comparisons below.

**Theorem 3.** There are fixed $0<\delta<1$, $C,c,\beta>0$ such that, for every $R\ge2$, except with probability at most $C\exp(-c R^\beta)$, the following holds simultaneously. Take a subinterval $[u,t]\subset[0,s]$ with $t-u\ge\epsilon s$. Take two sites at these times with stations $i,j$, satisfying
$$
 |i-vu|,\ |j-vt|\le B R n,\qquad V=(j-i)/(t-u)\in\mathcal V .
$$
On any existing raw vector-minimizing path between those sites, at every time $a$ in the subinterval its station lies within
$$
 C R^{1-\delta} n
 \tag{MO9}
$$
of $i+V(a-u)$. This assertion includes arbitrary translations of the entire deterministic window, with the same probability bound per translate. It also covers all left and right limits and every portion of a stationary sweep path with these endpoints.

## 1. The width at a different speed

Write $p'$ for the label with speed $V$ and $n'=W(s;p')$. Since the speed is $1/G(\rho(p'))$ with strictly decreasing $\rho$, the label is unique. There is a fixed $\delta_0>0$ such that
$$
 n'/n\le C(1+|V-v|s/n)^{1-\delta_0}.
 \tag{MO10}
$$
We give the comparisons including larger changes in label. On the compact label interval let $L_p(d)=\rho(p-d)-\rho(p+d)$ for small $d>0$. By (SG6) and the formula for $v$, for $d=|p'-p|$ small we have
$$
 L_p(d)\asymp |V-v|\asymp L_{p'}(d).
$$
If $d$ is bounded below, each such comparison still holds with $d$ replaced inside the two $L$'s by a sufficiently small fixed radius. Indeed all three lengths or differences are then bounded above and below by positive constants by compactness and strict monotonicity. Write $d_0$ for $d$ capped at this small radius. If $d_0\le n^{-1/2}$ for large $s$, $n'\le Cn$ by the radius comparison in §2 of [Theorem 2](kernels.md), which also holds at any center within the indicated radius.

Otherwise suppose $n'\ge n$. By (SG11) and the upper and lower growth powers for the inverse lengths in [33](../33-growth/shape.md), for fixed $b,h>0$ with $b<h$,
$$
 |V-v|s/n\le C(d_0\sqrt n)^h,\qquad
 n'/s\le C(d_0\sqrt{n'})^{-b}|V-v|.
$$
Combining gives (MO10) with $\delta_0=b/h$. The case $n'<n$ is immediate. For bounded durations increase the constant, since then both widths are bounded above and below uniformly. Thus in the theorem $n'\le C R^{1-\delta_0}n$, because $|V-v|s\le 2 B R n/\epsilon$.

## 2. Enclosing all prescribed paths

Extend each tested line over $[0,s]$. Its intercept relative to the moving origin and its total velocity correction $(V-v)s$ are bounded by $C_{B,\epsilon}Rn$. Partition these two deterministic ranges into bins of size at most $n$ with $O_{B,\epsilon}(R)$ bins per coordinate. For each pair of bins containing an eligible line choose one deterministic representative from the eligible lines. Here eligibility means only the geometric inequalities, independent of any path. The line differs from every other in its pair by at most $2n$ throughout $[0,s]$.

For each representative run a stationary comparison at its own label on the given word. From departures at time $s$ nearest the representative's final point translated by $\pm 4R^{1-\delta_0/2}n$, trace its two sweep paths back over the whole word. By (MO2) and (MO10) they stay within $R^{1-\delta_0/2}n$ of the corresponding translated lines except with probability $C\exp(-c R^{\beta'})$ for some $\beta'>0$. Integer rounding and bounded $R$ may be handled by increasing the fixed translation factor or adjusting constants. Sum the failures over the $O_{B,\epsilon}(R^2)$ representatives. The auxiliary stationary samples need not be independent of one another, only of the word at their initialization.

At the endpoints of each tested subinterval the vector-minimizing path lies strictly between the corresponding enclosing pair. It cannot leave the pair and return. Indeed a strict reversal requires a meeting by the nearest-neighbor rule. A return would give two meetings with distinct paths between them, contradicting uniqueness of vector-minimizing subpaths in [39, §3](../39-words/rank.md). Each stationary path has this subpath property by (WO1), and a tested path has it by minimization at its own two endpoints. Therefore (MO9) holds with $\delta=\delta_0/2$. The conclusion is measurable in the word alone, using finite station intervals and the piecewise constant paths of a finite schedule, with the continuous time-endpoint conditions checked on each such interval. This proves Theorem 3. $\square$

The estimate controls every raw vector minimizer in the specified class. It does not assert that all ordinary cost minimizers are unique or have the same trajectory.

