# No shared optimal portion in two independent copies

Use [Proposition 1](compact.md). We give the disjoint path and independence arguments, without any identification of the limiting metric.

**Lemma 6.** Almost surely on every dyadic interval $[a,b]$ of positive length and for each fixed $B$, there is a finite bound on the cardinality of any family of mutually disjoint continuous paths in $[-B,B]$ of costs at most $B$ on that interval. Disjoint means unequal at every time of the closed interval.

## 1. Transferring a count to the limit

Fix a dyadic subinterval $[s,t]$, $h=t-s$, and a deterministic closed interval $J$ of length at most $a(h)/2$. For any $k\ge1$, the probability of $k$ disjoint paths in $[-B,B]$ on $[s,t]$, ending in $J$ and each with cost at most $\sqrt{a(h)}/2$, is bounded by
$$
 (1-b_2)^k,
 \tag{DL14}
$$
where $b_2>0$ is from [CE1 with $F=2$](../38-cells/flat.md). In the discrete word with duration $Th$, the probability of $k$ disjoint **extended** paths with terminal stations in an interval of $W(Th)+1$ stations and charged costs at most $\sqrt{W(Th)}$ is at most $(1-b_2)^k$ when the paths have disjoint witnesses. Indeed the proof of Lemma 2 of 38 applies with voluntary walks. Each path bounds the flat output at its terminal by the path inequality, and disjoint witnesses give the disjoint occurrence of the decreasing low-output event. One may use [KE10](../43-kernel/paired.md) for a single pair of events and iterate, since the joint disjoint occurrence of $k-1$ increasing events is increasing. Here we use the absence indicators, as in Corollary 7 of 43.

To prove (DL14), restrict first to paths at distance at least $\delta>0$ from one another. Further restrict to the case where their moduli at time distance $d=2^{-j}$ are at most $\delta/1000$. Subdivide $[s,t]$ into mesh steps of size $d$, for $j$ large. At each step use a fixed cover of $[-B-1,B+1]$ by centers of spacing at most $\delta/1000$ and radius $\delta/1000$, taking $\delta<1$. For every center use the rectangle of radii $\delta/100$ in scaled position about it at the two ends of the step. With failure probability in the discrete words bounded in upper limit by
$$
 C_{B,\delta,q}\ d^{-1}(a(d)/\delta)^q,
 \tag{DL15}
$$
all these rectangle costs can be attained by paths inside the corresponding moving tubes of radius $\delta/10$ in scaled position. This is [43, Lemma 3](../43-kernel/extended.md) and a union bound, since $a(d)$ tends to zero. At each fixed small $d$ the limit assertion for (DL15) uses $T\to\infty$ first.

In a coupling giving locally uniform convergence for this fixed subdivision, approximate the witnessing path positions at its cuts by nearest departure sites in (DL1). Their sum costs converge to the corresponding partition sums, which are at most $\sqrt{a(h)}/2$. The terminal interval can be rounded outward within $W(Th)+1$ stations for large $T$. In each step choose centers near the starting positions of the witnessing paths. Both endpoints then lie in the specified rectangles, and the chosen tubes for different paths are disjoint with a positive margin. Outside the failure of localization, concatenate the attaining paths there. This gives the required disjoint discrete witnesses of charged cost at most $\sqrt{W(Th)}$ for all sufficiently large $T$ on the limiting event with these separation and modulus bounds.

More explicitly, the implication from limiting paths to lists of discrete positions of sufficiently low **unrestricted** sum cost and with the indicated separated rectangle choices involves only the coupled kernel functions. The probability of existence of those discrete lists is bounded by the probability of disjoint witnesses plus the localization loss in the original discrete experiment. Thus no convergence of couplings of the realizing clocks themselves is needed. Voluntary jumps at cuts lie in the prescribed tubes, and different paths have distinct sites there. Existence events in the limit are measurable by the observation after Lemma 2.

Let $j\to\infty$ for fixed $\delta$ and take $q$ large enough for (DL15) to vanish by (DL2). Every finite list of continuous paths with the prescribed separation has the indicated modulus for all sufficiently fine subdivisions. Then let $\delta\downarrow0$. Disjointness on a compact time interval implies positive minimum separation for each finite collection. This proves (DL14).

## 2. Counting paths on the longer interval

To prove Lemma 6 let $k$ be large, $R=k^{1/32}$ and $L$ a power of two between $k^{1/4}$ and $2k^{1/4}$. Subdivide $[a,b]$ into $L$ equal intervals of length $h$. By (DL2), $a(h)\ge c_{a,b}/L$. Apart from an event tending to probability zero, on the whole compact region the potential has absolute value at most $R$, by (DL4). Thus the cost of any portion of a path there has lower bound $-2R$. Say a portion on one of these intervals is good if its cost in (DL7) is at most $\sqrt{a(h)}/2$. If a path has cost at most $B$, the number $g$ of good portions satisfies
$$
 (L-g)\sqrt{a(h)}/2 - 2 Rg\le B,
 \qquad g\ge c_{a,b,B}\sqrt L/R
$$
for large $k$, by additivity. If there are $k$ disjoint such paths some interval has at least $c k/(R\sqrt L)$ disjoint good portions. Cover the output range by at most $C_B(1+1/a(h))\le C_{a,b,B} L$ intervals of length $a(h)/2$. One contains the ends of at least $c k/(R L^{3/2})\ge k^{1/2}$ good portions for large $k$. Use (DL14) with the union bound over $O_{a,b,B}(L^2)$ choices. The probability tends to zero, proving the finite bound. $\square$

## 3. A prescribed path and a random one

**Theorem 7.** For two independent copies of the limiting field there is almost surely no continuous path on any positive-length interval with dyadic endpoints which minimizes in both.

First let $f$ be any prescribed continuous path on a fixed such interval $[a,b]$. Its cost in one sample is almost surely infinite. Indeed on the partition with $L=2^l$ equal steps of length $h=(b-a)/L$ the clipped random variables
$$
 X_i=\min\{A,\ K_{a+ih,a+(i+1)h}(f(a+ih),f(a+(i+1)h))/\sqrt{a(h)}\}
$$
are independent, have means at least $c$ and uniformly bounded second moments. This follows from [KE9](../43-kernel/excess.md), using nearest lattice sites and uniform integrability of negative parts by (KE3). The second moments are bounded by the same lower tail bound and clipping. These conclusions hold for every fixed $L$, with constants independent of $L$. By Chebyshev with probability tending to one the original sum is at least $c L\sqrt{a(h)}/2$, tending to infinity by (DL2). The increasing sequence of partition sums proves the claim. The same holds simultaneously for restrictions to all positive-length dyadic subintervals of any one prescribed path.

Fix a first sample satisfying Lemma 6 and [Theorem 5](meetings.md). For an integer $B$ consider all its minimizing paths on $[a,b]$ in $[-B,B]$. There exists a finite list among them such that every one shares an interval of positive length with a member of the list. Otherwise choose successively an infinite sequence, each new member sharing no interval with any preceding one. Any two then meet at most six times. Choose seven strictly separated closed subintervals of positive length with dyadic endpoints inside $[a,b]$. For each pair in the sequence choose the first of these seven intervals on which they are disjoint. Some infinite subsequence has a common choice for every pair. Indeed pick one member and restrict the remaining infinite sequence to the same choice with this member, then repeat, and finally keep the selected members having the same choice infinitely often. On this fixed subinterval the costs of the restrictions of these paths are bounded by the supremum of its kernel on $[-B,B]^2$, since they minimize there. This contradicts Lemma 6.

Conditional on this first sample, a path also minimizing in the independent second sample would have to agree with one of the fixed finite list on some positive-length dyadic subinterval. It would give that prescribed piece finite cost in the second sample, which has probability zero. This argument concerns the probability of each section of the common-path event. No measurable choice of a list as a function of the first sample is required. The event itself is measurable by compact projection as in Lemma 2. Integrate and take the countable union over $B,a,b$. $\square$

In fact the comparison also excludes sharing a path which minimizes in the first sample and has merely finite cost in the second. Both costs being finite is a separate issue.

