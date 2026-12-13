# The terminal cost of changing one layer

Assume the weight and top-mass hypotheses of [117](../117-limits/proof.md), **(UM1)** as in [160](../160-four-plus/proof.md), and **(VS1)** of [190](../190-both-tails/proof.md). Fix sufficiently small $\chi>0$, including the range of (BT3), and parameters
$$
                 0<\eta<\chi/10,\qquad 0<\gamma<\eta/8 .
$$
Use $W_{t_*}=k$, and write
$$
 \mathcal S=\{s\in\mathbb Z:t_* k^{-\gamma}\le s\le t_* k^\gamma\},
                      \qquad U=k^{1/2-\chi}.
$$
We use the ordinary stationary heights $H$ and allow the replacement of one layer at age $s$ by any of the altered transitions of [94, (AR2)](../94-rectangles/proof.md) with the two new weights in $[-U,U]$. The position of this transition is arbitrary. The ordinary choice of layer is allowed too. Write $H^{s,\star}$ for the resulting terminal profile. It uses the same pin as $H$ before age $s$. The actual displaced output is $Q$ as in [183](../183-terminal-tail/proof.md). The background weights are retained.

**Theorem 1.** For every deterministic station $|j|\le k^{1+\eta/2}$ there are $c,C>0$ uniform in that station such that
$$
 \begin{split}
 \mathbb P\{\sup_{s\in\mathcal S,\,\star}
       |H_j^{s,\star}-H_j|>k^{1/2-\chi/4}\}&\le C k^{-c},\\
 \nu_k\{\tau\notin\mathcal S\ \text{or}\
       \max(|u_1|,|u_2|)>U\ \text{or}\
       \sup_\star|H_j^{\tau,\star}-Q_j|>k^{1/2-\chi/4}\}
                                                    &\le C k^{-c}.
 \end{split}                                                 \tag{CH1}
$$
In the second line the actual marks are $u_1,u_2$, and the changed layer is at the **actual** age. In particular both bounds apply to the comparison with the ordinary profile at the given station. The first line, which permits variable ages, will allow any modified transition outside a hidden region, by using placeholder marks inside that region. There is no assertion for unbounded new marks in (CH1).

The proof does not require small stationary nearest-neighbor differences throughout the cone. We change the arrival station, keeping the very same parent, and reconnect to the original continuation after a short time. The reconnecting link is used only when the velocity averaged over the full continuation is in a compact interior interval. The first step is to check this restriction and the passage error bounds.

## 1. Weights in widening windows

By [184, (NP2)](../184-natural-position/proof.md) we may restrict $\tau$ to $\mathcal S$ at a polynomially small cost. We may take $\chi$ sufficiently small in terms of the power in (VS1) and the weight moment $r>5$. Then for all the layers used to continue from any tested age, including the arrival at that age, we have
$$
                |W_i(-u)|\le U(1+|i+vu|/k)^{1/2}.           \tag{CH2}
$$
This holds outside probability or mass at most $C k^{-c}$, and the marks of the actual displaced layer have absolute value at most $U$ there.

Indeed in the ordinary case take $0\le u\le t_* k^\gamma$ with a direct union bound. In the displaced case take $0\le u\le\tau$ and use (BT2) and (BT5) of 190, with a deterministic list of at most $C B k$ stations per layer on the shell $B\le 1+|i+vu|/k<2B$, $B=2^a$, $a\ge0$. In the two cases the cost is at most
$$
        C\log(2+k)\ t_* k^\gamma k\,U^{-r}\!
                   \sum_{a\ge0}(2^a)^{1-r/2}.
$$
The mark cost is at most $C t_* k^\gamma U^{2-r}$. Both are polynomially small by (VS1) at $A=\sqrt k$, since $\gamma+r\chi$ can be taken below half its power gain in $k$. No cost of order the number of sources is used here.

## 2. Excluding the boundary of the cone

We use a base graph for each comparison, the ordinary graph in the first line of (CH1) and the actual displaced graph in the second. For each $s$ being tested write $h_i=H_i(-s-1)$ for the common parent profile. A candidate consists of a station $l$ at age $s$, an allowed parent $p$ with $|p-l|\le1$, an arriving weight at $l$, and an ordinary continuation from $l$ to $j$ in the last $s$ layers. We claim that for any maximizer in either graph, including every option in (CH1),
$$
                  c_*\le (j-l)/s\le1-c_*                 \tag{CH3}
$$
for some fixed $c_*>0$, with a common exception of polynomially small probability and mass.

By [160, (FM2)](../160-four-plus/proof.md), for $p_0>4$ there, at each age the probability of
$$
        \max_{|i-j|\le 2s+2}|h_i-h_j-d(i-j)|>\epsilon s
$$
is $O_\epsilon(s^{-p_0/2})$. The probability of a deviation greater than $\epsilon s$ from $s f((j-l)/s)$ for some raw continuation score is $O(s^{2-r+2r\epsilon_1})$ by [115, (T2)](../115-tail/proof.md) for small $\epsilon_1>0$. Use time and space reversal for arrivals. Both events are independent of the ordinary array on the tested layer. Thus in $\nu_k$ for $\tau=s$ the bounds hold up to constant factors by [131, §1](../131-large-marks/proof.md). Indeed conditional on the parent data and subsequent layers, the total expected success area weighted by (AR1) on this layer is bounded by a constant by summing (LM8) with the density on shells, including the bounded central region. Sum over $s\in\mathcal S$, in the ordinary law as well. Both sums are polynomially small by $t_*\ge c k$.

For $|l-j|\le s$ the bound in (CH2) is $O(U(1+s/k)^{1/2})=o(s)$, uniformly, since $|j|\le k^{1+\eta/2}=o(\min\mathcal S)$. The latter follows from (G2) on choosing $\chi$ also sufficiently small relative to $\xi$. The same bound holds for every allowed mark. Subtract $h_j$ from the candidate with best continuation and divide by $s$. Its value is within $2\epsilon+o(1)$ of
$$
                         f(u)-du,\qquad u=(j-l)/s .
$$
Every graph admits at least the parent $p=l$ at every station, including the marks. A station nearest $j-vs$ therefore gives a competing value close to $b(d)$. The maximum of $f(u)-du$ lies uniformly away from the endpoints and is uniformly strictly higher than the values near the endpoints on our compact by the boundary estimate in 115. Take $\epsilon$ small to give (CH3).

## 3. A comparison at the start of the continuation

Fix such an $s$ and a feasible $l$ satisfying (CH3). Put
$$
       B=1+|l+vs|/k,\qquad
                   K=\lceil k^{1/2-\chi/2}\sqrt B\rceil .
$$
Here $B\le C(1+s/k)$ and $K=o(s)$. Write $C_s(l,j)$ for the best raw continuation, omitting the weight at $l$. We claim uniformly
$$
           |C_s(l,j)-C_s(l',j)|\le C K
                       \qquad (|l'-l|\le1).                 \tag{CH4}
$$
In this statement and its application we may decrease $c_*$ by any fixed factor for stations within one of the original range.

Take successive lengths $n=2^a K\le s$. In the cone growing forward from $l$ for the next $\min(2n,s)$ steps, all counted weights have absolute value at most
$$
                  C U(\sqrt B+\sqrt{n/k})\le n^{1-2\epsilon_2} .
$$
We allow a fixed enlargement by two stations and take $\epsilon_2>0$ sufficiently small. Indeed the ratio of the first term to $n$ is at most $C k^{-\chi/2}$, the second has ratio at most $C k^{-\chi}/\sqrt n$, and $s\le C k^3$. Require passage errors at most $C n^{1-\epsilon_2}$ for all pairs in this cone and enlargement, keeping only starts and ends between the two indicated time cuts. Every candidate pair needed below and its rectangle lie within transverse distance $6n+6$ of $l+vs$, where we apply the same weight bound. The failure of these particular estimates **together with (CH2)** has probability below any inverse power of $k$ under the background law with (CH2) imposed on the tested slab. In fact the proof of (T2) in 115 clips at $n^{1/4}$ and uses bounded differences for that clip and the count estimate (T3) at dyadic tail levels up to $n^{1-2\epsilon_2}$. Those errors are smaller than every power of $n$ before imposing the cutoff on the weights, and no larger tail level occurs on the cutoff event. This proof works for each rectangle in the indicated time range, which uses only counted sites inside that range. Union over the polynomially many tested positions, lengths and ages is harmless since $n\ge k^{1/2-\chi/2}$. In the displaced case the same probability bound for each fixed tested age and an additional polynomial cost for the number of sources suffice. Only the ordinary layers strictly after $\tau$ enter these tests there.

Now use the two-prefix comparison (SLP3)–(SLP4) of [154](../154-slope-control/proof.md) on an ordinary maximizing continuation. Take the clipping level for the shape derivative larger by at least one than its absolute value throughout $[c_*/2,1-c_*/2]$. The argument uses equality of optimal passage scores at nested endpoints and the three error bounds just verified, and applies to the arriving convention as well. The clipped derivative changes by at most $C n^{-\epsilon_2/(1+\nu)}$ from a prefix of length $n$ to one of length in $[n,2n]$, with $\nu$ the exponent of (SLP3). Sum on the dyadic lengths, appending $s$. By (CH3) the derivative at length $K$ stays strictly inside the clipping range, so the horizontal fraction there is bounded away from zero and one uniformly by the boundary behavior in 115. Thus from any neighboring station $l'$ one can still reach the path's station after those $K$ steps. Both best link scores have absolute value at most $C K$ by the same passage estimates and boundedness of the shape. Follow the common suffix for the comparison from $l'$. Applying the argument also to a maximizer from $l'$ with the slightly enlarged fraction range gives the other direction of (CH4), with comparable $K$.

Consequently a maximizing candidate in either graph with child $l$ can be compared to a candidate in the other graph using the same parent $p$ by taking child $p$ there. This costs at most
$$
                           C k^{1/2-\chi/2}\sqrt B           \tag{CH5}
$$
by (CH4), (CH2) and the mark bounds. This comparison does not require the unmodified arrival to have the same station or weight in both graphs.

## 4. The cost of a remote candidate

Write $V_j$ for the base height at $j$. We show for the base graph, every tested $s$, and every child $z$ with $|z+vs|\ge k^{1+\eta}/2$, that any candidate using it has raw height at most
$$
                        V_j-c |z+vs|/A_{2T},
                         \qquad T\le s<2T,                 \tag{CH6}
$$
where $T$ indexes the dyadic range containing $s$. The loss for these assertions is at most $C k^{-c'}$ for some $c'>0$. An infeasible child needs no estimate.

Fix such a dyadic $T$ intersecting $\mathcal S$. Put $W=W_{2T}\le C k^{1+\gamma}$, $A=A_{2T}$. Cover $|z+vs|\ge k^{1+\eta}/2$ by shells $R\le |z+vs|<2R$ with $R$ doubling from this lower end, using only $R\le 4T$ by feasibility. Take $L=R/(4W)$, so $L\ge c k^{\eta-\gamma}$ and $LW\ge k$. Let $\sigma=\operatorname{sign}(z+vs)$ and $a=j+\sigma\lfloor LW/2\rfloor$. Since $|j|=o(R)$, the station $z$ lies at least $LW$ beyond the line of $j$ on this side.

Use (NP3) of 184 at $j$ as upper bound on all pieces to $j$ starting from age $s$, and (NP4) with terminal $a$ as a lower trial from that age. In the displaced case these assertions have exactly the error estimates of 184 on $T\le\tau<2T$. The proofs there of (NP3) and (NP4) use arbitrary deterministic terminal stations, including for the later-layer estimates on the moving strips. In the ordinary case one can instead use (PP2) of [145](../145-power-passage/proof.md) at duration $2T$ for the upper estimate, and one path of this duration from the station nearest the line of $a$ for the lower trial. Indeed (CL8) of 146 gives the lower bound from that station, and (PP2) bounds the diameter and the cost of every removed prefix as in 184 §2, giving the desired suffixes for all $s$. These failures have probability $C L^{-c}$ with a possibly smaller diameter coefficient $\kappa>0$ in (NP3).

The trial to $a$ must meet the candidate from $z$ to $j$, since it starts within $LW/10$ of the line of $a$. The charged layers in the exchange are all strictly later than the tested layer. Exactly as in (NP5) of 184, for a candidate of value $V_j-u$ one obtains
$$
           V_a-V_j-d(a-j)\ge (\kappa/3-2\epsilon)L A-u .
$$
Use the same entering height at $z$ for the new candidate to $a$. Choose $\epsilon$ small. With the claimed type of error the left side is below $\kappa L A/12$. In the ordinary law use (FM2) at span $|a-j|$ and Markov. In the displaced measure subtract two centered differences based at zero in (TT1) of 183. Both spans including $k$ are bounded by $C L W$, so $L A/\sqrt{LW}=\sqrt L$ gives a power saving. This proves (CH6) since $L A=R/(4A)$. The errors summed over $O((\log k)^2)$ pairs of scales and both signs are polynomially small by the lower bound on $L$, taking the free exponent in (NP1) sufficiently large.

## 5. Completion

For a base maximizer, (CH6) excludes remote positions directly. For a maximizer in another graph with $|l+vs|\ge k^{1+\eta}$ compare its value with that of the candidate using child $p$ in the base graph as in (CH5). Since $|p-l|\le1$, (CH6) applies there, and its loss dominates (CH5). In fact $A_{2T}\le C k^{(1+\gamma)/2}$ and for these $l$
$$
            \frac{k^{1/2-\chi/2}\sqrt B}{|p+vs|/A_{2T}}
                       \le C k^{(\gamma-\chi)/2}B^{-1/2}=o(1).
$$
Thus a remote maximizer in a modified graph cannot increase the height above $V_j$. Any other maximizer, and every base maximizer, can be used in the opposite graph with cost (CH5) at $B\le1+k^\eta$. This cost is less than $k^{1/2-\chi/4}$ for large $k$. This proves both directions in (CH1), with the same exceptions for every allowed option. $\square$
