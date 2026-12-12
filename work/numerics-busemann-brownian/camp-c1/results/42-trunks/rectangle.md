# A word rectangle around two positions on one path

Use the two-clock stationary sweep and the vector of word costs of [39](../39-words/rank.md), with downstream station indices. Keep the rates and label fixed as in [41](../41-priority/minima.md). Consider a terminal departure $F$ at time zero and ages $s,s+h$ with $s,h\ge1$. Write $n=W(h)$ and suppose
$$
 C_0^{-1}n\le W(s)\le C_0 n .
$$
Let $b$ and $a$ be the stations of its actual sweep ancestors at ages $s$ and $s+h$ respectively. For the word in the intervening slab, an input-output rectangle is exceptional when some ordered pair on each axis has strict inequality in (WO2) with finite left side. Use both coordinates of all stations in the two intervals.

**Theorem 1.** For $0\le d\le n-1$,
$$
 P\{[a-d,a+d]\times[b-d,b+d]\text{ is exceptional}\}
 \le C\exp\{-c(\log(n/(1+d)))^{1/4}\}.
 \tag{TR1}
$$
Constants may depend on $C_0$. Both positions in this estimate depend on the word.

## 1. Arrangement of exceptional rectangles

Use $F=D_0$ by stationarity. Take $B\ge2$ and $l=1+\lfloor d\rfloor$. Tile both station axes by intervals of $l$ stations and keep tiles meeting the windows of radii $Bn$ about $-v(s+h)$ and $-vs$ respectively. Mark a tile pair if the rectangle is exceptional after extending each tile by $l$ on both sides. In particular, when the selected stations belong to the windows, exception in (TR1) implies a mark for their tile pair.

Partition the tile pairs according to the two tile indices modulo four. In each class let $K_0$ be the maximum number of marked pairs in a chain strictly increasing in **both** indices. Write $K$ for the sum of $K_0$ over the classes. Then for some $H<\infty$,
$$
 E K\le C (1+B)^H.
 \tag{TR2}
$$
Indeed the enlarged pairs in any such chain are strictly separated in both directions. By the exchange argument in [39, §3](../39-words/rank.md), taking one vector-minimizing path for the lower-left entry of a strict witness in each enlarged pair gives disjoint paths. The windows for these endpoints fit the windows in Lemma 2 there after simultaneous translation and increasing $B$ by a constant. The polynomial bound for the mean of that disjoint count is given in the proof of [RA9](../40-rates/coupling.md).

Group marked pairs within each class by the longest such chain ending at the pair. There are in total $K$ groups, all measurable from the intervening word, and within a group no two pairs are strictly increasing in both indices. Call the input tiles rows and the output tiles columns. In any group the column ranges of its nonempty rows, in order of increasing row index, run from right to left with at most shared endpoints in **tile indices**. In particular for $l/n\le \xi/8$ and $0<\xi<1$, there are at most $C(1+B)/\xi$ rows in the group for which two stations of the listed columns can be separated by at least $\xi n$. Indeed each such row uses a range spanning at least $\xi n/(2l)$ steps in column index. Call these the long rows, counting a row as long if it is long in any of the groups.

## 2. Two uses of position anti-concentration

Let $\mathcal H$ contain the sweep history through time $-s$. For every coordinate $y$ there, write $A(y)$ for the station of its actual ancestor from $h$ units further back. This is $\mathcal H$-measurable. The map is nondecreasing in the physical order. In each group consider just those marked tile pairs containing $(A(y),j(y))$ for some $y$ with both stations in the specified windows, where $j(y)$ is the station of $y$. The resulting set of possible stations $j(y)$ is measurable before the last word of duration $s$.

In a given group, if this set has diameter at least $\xi n$, take a realizing pair of extreme stations. Their two column indices are strictly increasing and their row indices weakly increasing. They must lie in the **same** row by the grouping. That row is long. Moreover, every departure at a strictly intermediate station has its ancestor in that row by monotonicity. Fix a deterministic grid of departures in the second window of mesh $\lfloor\xi n/3\rfloor$. At least one of these departures has its ancestor in a long row. This argument uses the original tiles, without enlargements.

Consequently on $K\le L$, $L\ge1$, the probability that some group has such diameter is at most
$$
 C (1+B)^2 L\,\xi^{-2}\exp\{-c_1\sqrt{\log(n/l)}\}.
 \tag{TR3}
$$
To see this, condition on the intervening word **alone**. The event $K\le L$ and a list of at most $C(1+B)L/\xi$ long rows are then known. At each of the at most $C(1+B)/\xi$ deterministic departures use [RA5](../40-rates/position.md) with duration $h$ and radius $l-1$, increasing constants for small $n/l$. Sum over the grid and list, using the expectation of the conditional supremum.

If every group has smaller diameter, on $K\le L$ all the possible stations are covered by at most $L$ history-measurable intervals of diameter $\xi n$. The actual $b$ must hit this union for an exception with both stations in the windows. This costs at most
$$
 C L \exp\{-c_2\sqrt{\log(1/\xi)}\}
 \tag{TR4}
$$
by (RA5) conditioning on $\mathcal H$ for the last duration $s$, with the constants adjusted for $C_0$. We use this only for sufficiently small $\xi$. The loss for leaving either of the two original windows is at most $C/B$ by (OR5) and $W(s+h)\le C n$ from (SG1).

Put $R=\log(n/l)$ large. First set $\xi=\exp(-c_1\sqrt R/8)$, for which $\xi n\ge8l$. Then take $L=\exp(c_3 R^{1/4})$ with $c_3>0$ small enough for (TR4), and $B=\exp(c_4 R^{1/4})$ with $0<c_4<c_3/(2H+2)$. The two bounds, $C/B$ and $P(K>L)$ from (TR2) are all at most $C\exp(-c R^{1/4})$. This proves (TR1). $\square$

