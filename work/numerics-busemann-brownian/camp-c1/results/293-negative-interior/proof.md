# Avoidance of very negative interior weights in a long finite slab

Take the weights of [117](../117-limits/proof.md), with absolute moment of order $r>5$ and top mass below the directed threshold. In the arriving convention start at $H_i(0)=di$, with $d$ in a fixed compact interval. For a sufficiently large integer $U$ use
$$
  m=\lceil U^{11/10}\rceil,\quad
  B=\lceil U^{3/5}\rceil,\quad l=\lceil U^{4/5}\rceil,\quad
                  N=\lceil U^{1/20}\rceil .
$$
Write $W^{[C]}$ for the weights clipped to $[-C,C]$, $H^{[C]}$ for the heights with this change. Use $H$ without a superscript for the original heights. At a fixed output $(j,T)$ use the full backward cone of the $T$ steps, including all possible charged sites. Its size is at most $(T+1)^2$.

**Theorem.** For some $c,\theta>0$, except for an event of probability at most
$$
             C(T+1)^C\exp(-c U^\theta)
                         +(T+1)^2\mathbb P(W>B),                \tag{NI1}
$$
every maximizing path for $H_j^{[U]}(T)$ avoids every site of original weight less than $-U$ at times $1$ through $T-2m$. This holds simultaneously for all labels in the compact. The second term just excludes positive weights above $B$ in the cone. A consequence at the prescribed endpoint and fixed label is
$$
   \mathbb P(H_j^{[U]}(T)\ne H_j(T))
        \le C(T+1)^C\exp(-c U^\theta)
                +(T+1)^2\mathbb P(W>B)+2m\,\mathbb P(W<-U).
                                                               \tag{NI2}
$$
In particular the negative alterations have a cost independent of the slab length in the last term. The proof uses a change of path allowed by the freedom of the first endpoint on the affine line.

## 1. Good events for two cutoffs

We detail the simultaneous estimates. Work first in the two clipped environments without assuming the absence of large positive weights. Use the respective clipped shapes throughout. Use any fixed sufficiently small $\epsilon>0$, say $\epsilon<1/100$. In the $U$ environment, for any segment length $s\ge m$ and endpoints in the cone at that separation in time, every corresponding ordinary maximum differs from its shape by at most $C s^{1-\epsilon}$. In the $B$ environment require this for lengths $s\ge l$. All such requirements hold outside the first error of (NI1).

Here are details for that error. For $C_*=U$ or $B$, $s$ in the indicated range, use a square of side at most $C s$ containing the pair. The mean differs from the shape at cutoff $C_*$ by at most $C\sqrt{s\log(2s)}$ by [134 §2](../134-ordinary/proof.md), with uniform constants.

Take a second independent array for symmetrization. At each dyadic height $a$ between 1 and $2C_*$ the maximum number of weights on one directed path in the square with absolute value above $a$ is at most
$$
                     C s a^{-r/2}+N
$$
except at cost $C e^{-c N}$ by (T3) in 115, for either copy. Use the bound with a large fixed coefficient of $s a^{-r/2}$ so the geometric estimate applies also when $N$ is the larger term. Consequently the squared coefficient norm in the swap experiment of [134, (SQ5)](../134-ordinary/proof.md) is at most $C(s+N C_*^2)$, by summing the dyadic thresholds with $r>4$. The difference of the swapped passage times at the pair thus exceeds $s^{1-\epsilon}/2$ in absolute value with probability at most
$$
      C\log(2U)e^{-c N}
             + C\exp\left\{-c s^{2-2\epsilon}/(s+N C_*^2)\right\}.
$$
Indeed the two functions of the swaps are related by complementation and have the same conditional median. Unconditionally the two swapped arrays are independent. The second value is within $s^{1-\epsilon}/4$ of its mean with probability at least one half for large $U$ by (SQ6) of 134, so the single-pair error relative to the corresponding clipped shape has the required bound. Both exponents in this display are at least $cU^\theta$ for some $\theta>0$, since $2(11/10)(1-\epsilon)>2+1/20$ and $2(4/5)(1-\epsilon)>6/5+1/20$. A polynomial number of endpoint choices in $T+1$ suffices. The passage estimates in 134 with the opposite vertex convention apply to arriving charge by reversal. Only reachable pairs are tested.

We need two more estimates on short pieces. For every start of a segment of duration at most $5m$ in the cone, the square containing all possible continuations of this length, restricted if necessary to the counted cone, contains at most $N$ sites of original weight below $-B$. Call these sites defects. Indeed the expected number on a square is at most $C m^2 B^{-r}=o(1)$, and the union bound on $N$-tuples costs at most $(C m^2 B^{-r})^N$ for that square. Also along any path of length $l\le s\le 5m$ the sum of absolute weights in the $B$ environment is at most $C s$. This follows from the very same dyadic count with side $C s$, since $C(s+NB)\le C' s$ there. We can require it for paths from the affine line with arbitrary initial station in the cone as well. Both extra requirements cost at most the first error in (NI1), decreasing $\theta$ if necessary.

## 2. Balance of portions of maximizing paths

In the $U$ environment every segment of length $s\ge m$ on an optimal path from the line to the output has both step counts at least $\delta s$, for some fixed $\delta>0$. This follows from [154, (SLP2)](../154-slope-control/proof.md) starting at the later end of the segment and reading in reverse path order to the line. More precisely the proof uses only the comparisons of shape errors on the cone of this vertex out to the affine line at successive lengths $s,2s,\ldots$ with the last step shortened as needed. For the shorter leftover piece in one comparison the error at lengths below $m$ is also needed. In each of the preceding concentration tests with scale $s$ impose the same $C s^{1-\epsilon}$ error for **all** pairs of length at most $2s$ inside the tested square of side $C s$ within the cone. The proof above applies verbatim with the square side controlling all norms, the bias and the union counts. Impose the analogous strengthened test in the $B$ environment from scale $l$. The tests now give (SLP2) by (SLP3)–(SLP4) there with uniform spread from [153](../153-spread/proof.md). The clipped contacts stay uniformly interior over the compact by 115 and 149. Equivalently the fixed truncation of derivatives in 154 can be chosen with a unit margin around the tested slopes. The same argument in the $B$ environment applies at lengths at least $l$ for a path from the affine line.

For a point-to-point optimal path in the $B$ environment whose overall step fractions are both at least $\delta$, every contiguous segment of length at least $l$ has both fractions at least a possibly smaller $\delta'>0$. Here is a direct verification. Enlarge the chosen segment up to the whole path, doubling its length or taking the whole remaining length at the end. One may extend first toward one end until reaching it and then toward the other, with length ratios at most two and at most one extra nondoubling step, so each comparison has just one added piece. At each comparison the two lengths $s\le s'\le2s$ give (SLP4) by point-to-point optimality on the pieces and the strengthened tests. The derivatives at the whole-path fractions are bounded uniformly by compactness in the interior and bounded shape values. Use a fixed clipping of slopes with an extra unit of margin containing this range. Summing the errors in (SLP4) gives $O(l^{-\epsilon/(1+\nu)})$ with $\nu$ as in 154, uniformly on the starting segment. Uniform separation from the endpoints follows by the near-axis estimates in 115. These arguments make no independence assumption about the path chosen for comparison.

## 3. Bypassing the defects

Exclude now the upper alterations in (NI1), so $W^{[B]}\ge W^{[U]}$ in the cone. Suppose an optimal path in the $U$ environment visits a site with $W<-U$ at time $a\le T-2m$, $a\ge1$. Choose an end time $b$ in $[a+m,a+2m]$. When $a>2m$ choose a start time $c$ in $[a-2m,a-m]$ and retain the path station there as prescribed input. Otherwise use $c=0$ and free affine input. Choose the prescribed endpoints along the path so that their time coordinates are at distance greater than $3l$ from all defects in the local box. For a common such box use all continuations of length at most $5m$ from the station on the path at $a-2m$ when $a>2m$. When the start is free, use all ancestors of the path station at $a+2m$ down to the affine line, of duration at most $4m$. Include in §1 the identical defect count for these backward squares, of the same size and cost. Both boxes are restricted to the cone. They cover all candidates for all endpoint choices, and $O(Nl)=o(m)$ excluded times permit the prescribed choices. No clearance at the free start is required.

Between the chosen endpoints, or from the line to the chosen output, take a maximizing path in the $B$ environment. It satisfies the balance in §2 on every segment of length at least $l$. Indeed in the fixed-start case the endpoints come from a balanced $U$ path of length at least $m$. We construct a competitor avoiding **all** defects on this portion at a cost of $o(U)$ from the $B$ optimum.

For each defect time on this interval, regardless of the defect's station, cover it by the interval from $l$ steps before it to $l$ steps after, truncated at zero for a free start, and merge overlapping intervals. The prescribed endpoints are untouched. Each resulting component of length $s$ has $s\ge l$, and their total length is at most $2Nl$. In a component with both endpoints retained, the endpoint displacement $D$ satisfies $N\le D\le s-N$ by balance. Use $N+1$ possible paths between these endpoints. For $j'=0,\ldots,N$, move right $j'$ times in the first $N$ steps and $N-j'$ times in the last $N$ steps. In between use a common pattern of $D-N$ right steps and $s-N-D$ stays. At every time from the end of the first $N$ steps to the start of the last $N$ steps the paths have distinct stations. Only these times can contain a defect since $l>N$. Therefore one of the $N+1$ paths avoids all defects. In a component starting at the free initial line, allow the start station to shift by at most $N$. For instance with initial station $i$ use station $i+j'$ at time zero, then the same $D-N$ right steps, in a common pattern of length $s-N$, then $N-j'$ right steps among the last $N$. These paths have distinct stations up to the last $N$ steps and end at $i+D$ as required. The change in the affine term costs at most $|d| N$. All choices lie in the local box and the cone by their endpoints.

Each replacement costs at most $2C s$ in the clipped $B$ scores by the absolute path bound in §1. Thus the new value is at least the $B$ optimum minus $O(Nl+|d| N)=o(U)$. The path uses no defect, so it has exactly the same value in the $U$ environment. On the other hand, the original $U$ optimizer, evaluated in the $B$ environment on this comparison interval, gains at least $U-B$ just from the site at $a$. This contradicts optimality of the original path in the $U$ environment, including the comparison from the line in the free case. This proves (NI1).

For (NI2), any chosen $U$ optimizer uses a site below $-U$ in its last at most $2m$ layers with probability at most $2m\,\mathbb P(W<-U)$ by the indicator proof of (AC3) in [292](../292-separate-clip/proof.md), restricted to those layers. Without that event or the exceptions in (NI1), this path keeps its score in the original weights. The original maximum cannot be higher, since no upper alteration occurred. This proves (NI2). $\square$
