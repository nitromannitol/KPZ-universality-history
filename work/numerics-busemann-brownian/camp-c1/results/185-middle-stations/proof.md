# Stations used by all leftmost geodesics through a slab

Consider an ordinary array with arbitrary real weights in the arriving convention of [161](../161-conditional-motion/proof.md). A leftmost geodesic between two vertices is the pointwise lowest maximizing path in station coordinates. The pointwise minimum and maximum of two maximizing paths with the same endpoints are both maximizing, by exchanging their portions between meetings. Hence this choice exists, and its restriction to any subinterval is the leftmost geodesic between the resulting endpoints, by splicing. This includes selected paths with arbitrary earlier input and lower maximizing parents at ties.

## 1. A deterministic count

Take all or any collection of such paths on $[a,b]$, for integers $a<s<b$, with either or both endpoints allowed to vary. Write $N_s$ for their number of distinct stations at time $s$. Write $D_-,D_+$ for the largest numbers of members with pairwise disjoint restrictions on $[a,s],[s,b]$ respectively. Disjoint here includes the two cuts. Then
$$
                         N_s\le D_-D_+.                  \tag{MC1}
$$
One may argue on any finite subcollection. Choose one representative at each distinct middle station. Order two representatives strictly when the first is strictly left of the second at every cut from $a$ through $s$. This is transitive. A chain has length at most $D_-$. Assign to each representative the length of a longest chain ending there. For equal ranks no pair is comparable. Unit steps imply that each pair at this rank has a meeting in $[a,s)$. No such pair can meet on $[s,b]$ since the two leftmost restrictions between the meetings would coincide through $s$. Thus each rank has size at most $D_+$. This proves (MC1), including ties in path scores.

## 2. Confined paths

Use the moment and top-mass hypotheses of [117](../117-limits/proof.md) and **assume (UM1)** on an open set of labels, uniformly on compact subsets as in 161. Let $T=b-a$, $W=W_T$ and $x=(i-vt-c_*)/W$ at station $i$ and time $t$, for arbitrary $c_*$. Fix $0<\epsilon<1/2$. Consider all leftmost geodesics with $|x|\le L$ throughout, $L\ge1$. For $a+\epsilon T\le s\le b-\epsilon T$ and every $1\le q<\infty$,
$$
                         \|N_s\|_q\le C L^P              \tag{MC2}
$$
with constants depending also on $q,\epsilon$. The number of different restrictions to a fixed interval between two such middle cuts satisfies the same kind of bound.

Indeed, take $m>2q$ disjoint consecutive intervals of lengths at least $\epsilon T/(2m)$ on each side of $s$, with neighboring intervals allowed to share an end cut. Bounded $T$ is covered by counting the stations on the cut directly. On each interval the maximum number of disjoint ordinary geodesics with both ends in the prescribed window has first moment at most $C L^P$ by [161, Theorem 1 part 4](../161-conditional-motion/proof.md), since (G2) relates the two widths by fixed factors. The count uses only its own arriving layers, so these counts on a side are independent. Their minimum dominates $D_-$ or $D_+$ as appropriate. Its tail at $u$ is at most $\min(1,(C L^P/u)^m)$ by Markov and independence. Both factors of (MC1) therefore have the claimed bound at order $2q$. Apply Hölder. For a central interval the number of restrictions is at most the product of the two station counts at its cuts by uniqueness between endpoints. Use (MC2) at twice the given order.

One application is to separated buffers on either side of a third interval. Compute the lists of middle stations inside the buffers using only their own weights and a fixed window in each buffer. They have the moment bounds above and are independent of the intervening array. They contain the respective stations of every leftmost path confined on those buffers, even if the transition in the intervening array is altered. The count places no bound on the number of possible sources inside the intervening interval. Also the earlier list uses layers **after** its middle cut, which matters if starting fresh evolution at that cut. $\square$
