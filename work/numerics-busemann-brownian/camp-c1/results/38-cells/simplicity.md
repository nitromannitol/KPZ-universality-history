# Separation of adjacent changes in the ancestral map

Use the stationary sweep and physical indices as in [Theorem 3](count.md). At age $s$ place a boundary at $j+1/2$ whenever the two terminal departures at $j$ and $j+1$ have different ancestors. The intervals between successive boundaries are the sets of terminal departures with a common ancestor, by physical order. Use $n=W(s)$, and for a fixed $D>0$ write $\Delta_s(D)$ for the least distance between distinct boundaries in $[-Dn,Dn]$, with value infinity if there are fewer than two.

**Theorem 5.** For every fixed $D>0$,
$$
 \lim_{\epsilon\downarrow0}\limsup_{s\to\infty}
 P\{\Delta_s(D)\le\epsilon n\}=0 .
 \tag{CE10}
$$
Consequently the expected number of boundaries in that window with another within distance $\epsilon n$ on either side has the same vanishing double limit.

**Proof.** Write $h=s/2$. Boundaries at age $s$ are a subset of those at age $h$, because paths staying together backwards cannot separate. Consider the larger window $[-(D+2)n,(D+2)n]$. The number of age-$h$ boundaries there is tight by (CE4) and (SG1). All terminal departures there have their age-$h$ ancestors in a deterministic window $[-vh-Bn,-vh+Bn]$ with high probability for large fixed $B$, by the two extreme paths and (OR5).

We first exclude the following configurations. Fix $\alpha>0$ small. Take two or more consecutive boundaries from the age-$h$ list in $[-(D+1)n,(D+1)n]$ with total span at most $\epsilon n$, isolated by gaps at least $\alpha n$ from the rest of the age-$h$ list on both sides. Include the two outside endpoints of the larger window as bounds if needed. Require at least two of these boundaries to persist to age $s$. We claim that the probability of any such configuration tends to zero in the double limit of (CE10), at each fixed $\alpha$.

In fact both outer cells of this group in the age-$h$ partition contain a deterministic grid site from a mesh of spacing at most $\alpha n/3$ in the larger window for large $n$. Use a grid with $O_{D,\alpha}(1)$ such sites. By [AV14](../37-avoidance/boundaries.md) and comparability of $W(h)$ and $n$, with probability as close to one as desired by choosing $\beta>0$ sufficiently small, all sites within $\beta n$ stations of each grid site's ancestor at age $h$ have a common ancestor after another time $h$. This estimate is simultaneous over the fixed grid. Since at least two boundaries persist, there is a departure between the persistent boundaries with age-$s$ ancestor different from those of both outer cells. At age $h$ its ancestor lies physically between the two outer ancestors and is separated in station distance from each by at least $\beta n$.

Thus at three terminal departures in a window of length at most $\epsilon n+2$ there are age-$h$ ancestors in three separated input regions. Take the departure just before the first boundary of the group, the indicated middle one and the departure just after the last boundary. Each of the outside departures has the same age-$h$ ancestor as the corresponding grid site. Partition the possible ancestor window into deterministic intervals of lengths at most $\beta n/4$ using a regular mesh with $O_B(1+1/\beta)$ parts. The three regions can be chosen from this finite list with gaps at least $\beta n/2$.

For each choice take $F_1,F_2,F_3$ of [Theorem 4](triple.md) for duration $h$. At the respective departure sites $j_a$, $F_a(j_a)$ is the unrestricted minimum $D_{j_a}(0)$, and the other two restricted values there are at least as large. All three centered profiles have tight moduli by (CE6), using $W(h)\asymp n$ and enlarging fixed windows. Therefore for every $\delta>0$, except for a probability going to zero in the stated double limit, all the differences at $j_2$ are at most $\delta\sqrt n$ in absolute value. Indeed compare each difference $F_a-F_2$ at $j_a$ and $j_2$. By (CE5) and the finite union over the regions, taking $\delta$ small excludes this event. This proves the claim, first making the window and neighborhood failures small at fixed $\alpha$, then the triple and modulus errors.

To deduce (CE10), choose a fixed bound $L$ for the number of boundaries in the larger age-$h$ list, with a prescribed small exceptional probability. Take $\alpha_0<1/(2L+2)$. Recursively choose fixed $\alpha_0>\alpha_1>\cdots>\alpha_{L+1}>0$ so that the preceding configuration with isolation $\alpha_j n$ and span at most $L\alpha_{j+1}n$ has arbitrarily small upper limiting probability, for each $0\le j\le L$. With at most $L$ boundaries, at least one of the $L+1$ ranges $(\alpha_{j+1}n,\alpha_j n]$ contains no successive gap of the list. If two age-$s$ boundaries in the original window are within $\alpha_{L+1}n$, take the maximal consecutive group containing them joined by gaps at most $\alpha_{j+1}n$ for such a vacant range. This group has span at most $L\alpha_{j+1}n$ and lies in the intermediate window. Its isolation is at least $\alpha_j n$. A union bound proves (CE10).

For the expectation statement, work in the window enlarged by one width to include nearby boundaries, then use (CE4) in second norm and Cauchy–Schwarz with (CE10). $\square$

