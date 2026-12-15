# An inward translation of the starting columns

**Proved using (1) and (10) of [the contact note](contacts.md).** For the ordinary deposition heights from the line $d i$, $d$ in any fixed compact subset of $\mathcal D$, set
$$
 D_k=H_k(T)-H_0(T)-dk .
$$
Take $N\ge\max(3,T,k)$ and let $m=\lceil m_N\rceil$ be the cutoff of that note with any fixed $B>0$. Uniformly for integers $k,p\ge1$ we have
$$
 \|D_k\|_{2p}\le C p^{C}\left(\sqrt{mk}+m\right).
 \tag{1}
$$
The same holds for the centered difference of scores to a free end with an affine terminal price. In particular with the improved rate hypothesis of the contact note on the indicated velocities, (1) holds with $m$ constant. The estimate with $m_N=\max(h_0,\log N/(\log\log N)^B)$ is unconditional.

## A coupling at a fixed lag

Use the adjoint (broadcast) convention with starts at 0 and $k$, initial offers 0 and $-d k+c$, and terminal offer $d i$. By reversal on the slab the two totals before lag have the joint law of $H_0(T),H_k(T)-dk$. In the notation of the contact note the terminal slope is $-d$. This belongs to the allowed interval by symmetry. For $1\le s\le\min(k,m)$ move the first family by $s$ to the right, adding $-d s$ to its initial offer, and leave the second in place. This cancels the terminal price change on every transferred route, irrespective of its displacement.

Use a new diagram with the following coupling. At any time a source column of strict type 1 requests its old clock for the new column $i+s$ and one of strict type 2 requests it for the new column $i$. The types are read immediately before the clock. No request is made by an unreachable column. Where two requests conflict always give priority to the same family, the one with higher **old initial offer**, breaking equality either way. For unrequested targets use independent fresh clocks at those columns. A clock not selected can be discarded from the new diagram without discarding it in the old one.

This predictable assignment gives independent rate-one clocks at all targets. More precisely, in a deterministic space-time square conditioned on the old diagram outside, the new clocks at any deterministic set of interior columns on a common interval are independent rate one if their potential source columns (themselves and their translates by $-s$) throughout that interval are inside the square. At a time of a request the source can be identified from the exposed past. For a fixed finite set of targets, the selected processes have deterministic individual rates one and no simultaneous jumps. This follows also by superposing the finitely many possible source and fresh clocks in that interval, exposing all other clocks first. At each time of the superposition the mark label is uniform and independent of previous labels and all times. Given that past the rule selects distinct labels for the prescribed targets. Thus the assignment to each of those targets, or to their complement, has constant categorical probabilities even conditional on all the times. Poisson splitting gives the assertion including its conditional version. Fixed outside marks do not cause new jumps in the set of targets. A finite reachable word diagram guarantees that the rule is measurable on the whole slab. Ties between families at exceptional lags can be settled arbitrarily using the past.

Let $U$ be the old best total and $U'$ the new one. Use an optimal old route, strict at every state. If it never loses a used clock to the opposite priority, it transfers with no loss. A priority-family optimizer always transfers. Otherwise choose the **last** lost used clock on this route, at station $i$ and time $t$. Put $p_*=(\lfloor t\rfloor,i)$. Just before it there is a strict prefix of the priority family at a column $j$ at distance $s$, whose translated location is the translated $i$ of the winning family. Denote the old initial offers of the losing-at-this-clock and the priority family by $g,g'$ respectively, so $g'\ge g$. Write $A,A'$ for the values of the two strict prefixes just before this clock.

## Control at a scale $r\ge m$

Suppose $r$ is dyadic and $\mathcal G_{p_*}(r)$ holds with the notation of the contact note. There are fixed $C,L$ such that
$$
 A'\ge A-Cr,\qquad |c+D_k|\le C r,\qquad E_{p_*}(Cr,c)\ \text{holds}.
 \tag{2}
$$
Here we use $D_k$ on the broadcast diagram, denoting the actual difference of totals before the lag. The assertion about the two strict types uses the **old** field.

If $t\ge Lr$, replace the last $Lr$ of the prefix ending at $i$ by a connection to $j$. Indeed the chord to $i$ has velocity in a compact interior interval by orientation, and $|j-i|\le r$ allows the same with a smaller margin for $j$, when $L$ is large. The local lower test gives a connection and the word estimate bounds the lost score by $Cr$. Clipping the last clock to the state just before it is permitted. If $t<Lr$, then $A\le g+Cr$ by the word test and $A'\ge g'$ since the priority prefix exists and all rewards are nonnegative. This gives the first inequality in either case. To continue the priority prefix in the old field, skip the next $Lr$ of the winning path, including the lost mark, and reconnect to it by orientation and the connection test, or stay if less than $Lr$ remains. In the latter case the displacement, the old score skipped and the change of terminal offer are all at most $Cr$ in absolute value by the word and slope bounds. Thus the priority family is within $Cr$ of winning. The two strict prefixes give the last assertion. Notice the use of the initial offer only for the possibly unreachable early case.

We impose one additional test on the new diagram at each $p_*$. All pairs of duration $Lr$ and of velocity in a fixed sufficiently large compact interior interval in the relevant box about $p_*$ must be connected inside an enlarged box. The velocity range covers the old orientation estimates with fixed room, with $L$ large. Both boxes have radius a fixed constant times $r$. The conditional failure probability given the old diagram outside a still larger such box is $\le C e^{-c_1 r}$ by the conditional assignment property above, the interior speed margin and the word estimate. Use inward rounding on time intervals and test all columns in the box. This estimate is for a prescribed location and a fixed lag and does not involve optimizing a route.

On both good tests
$$
 U'\ge U-C r .
 \tag{3}
$$
Indeed the entire priority prefix transfers, since its strict type always has priority. The translated positions agree just before the lost clock. In the new diagram bridge from there to the translated winning position $Lr$ later. The old chord has an interior velocity by the old tests, so the new connection exists. After it the entire old winning suffix transfers by the choice of the last loss. If too little time remains, stay. Formula (2) and the price cancellation for each translation bound the loss. In particular this argument never assumes that a path can ignore a required hop and continue at the same cost.

## Integration and moments

At every actual last loss a good scale exists almost surely for almost every lag. The old tests and the new local connection tests eventually hold at every integer center by summability at large scales and countability. Take the least good dyadic $r\ge m$. For $r$ larger than the first eligible size, the integrated probability, over $c$, of using this scale is bounded by
$$
 C\exp(-c_2 r^\nu)
 \tag{4}
$$
for some $\nu>0$, by (2), a union bound on the centers and (10) of the contact note and its additional-event assertion at $r/2$. Here $r/2\ge m$ and the contact allowance is a fixed multiple of $r/2$. At the first size use just the band $|c+D_k|\le C r$ of length $O(m)$. These bounds are on the mass of a **single** last loss, using (3) once.

The expectation $E[U-U']$ equals the difference of the calls $E[(D_k+c)^+-(D_{k-s}+c)^+]$. Indeed the first total after subtracting the terminal drift has the same mean at all starts. The difference of calls is nonnegative by the spatial shift note. Integrate against $\Phi''(-c)$ with $\Phi(x)=x^{2p}$, as in (4) of the width note. This yields
$$
 E D_k^{2p}-E D_{k-s}^{2p}
 \le C p^2 \sum_{r} r^2
       (a_k+C r)^{2p-2} w_p(r),\qquad
 a_k=\|D_k\|_{2p},
 \tag{5}
$$
where $w_p(r)=1$ for the first size and $w_p(r)=\exp(-c_2 r^\nu/p)$ otherwise, with a change of constants. In fact on a given size use $U-U'\le Cr$ and $|c|\le |D_k|+Cr$. For $p>1$ apply Hölder with exponents $p/(p-1),p$ to the integrals in lag and field, using the whole band in the first factor and (4) in the second. The integration length of that band is deterministic even though its center is random. For $p=1$ use the band or (4) directly. This also justifies integration by first truncating lag and using the subtractions for calls in the shift note.

For fixed large $C_3,C_4$ and $b_p=C_3 p^{C_4}m$, the right side of (5) is at most
$$
 C p^2 b_p^2(a_k+b_p)^{2p-2}.
$$
For example apply the triangle inequality in the sum of powers $2p-2$ with weights $r^2w_p(r)$ and use $\sum r^{2p}e^{-c_2 r^\nu/p}\le (C p^{C})^{2p}$. The latter follows by maximizing $r^{2p} e^{-c_2 r^\nu/(2p)}$ and summing the remaining geometric-scale tail. The first size contributes $O(m)$ after taking the $2p$ root. Equivalently use $\sum r^2 w_p(r)\le C b_p^2$, $\sum r^{2p} w_p(r)\le C b_p^{2p}$ and Minkowski with the first sum as mass. Enlarging $b_p$ by a fixed factor absorbs fixed constants before exponentiation.

If $a_k\ge 2p b_p$, this proves $a_k^{2p}-a_{k-s}^{2p}\le C p^2 b_p^2 a_k^{2p-2}$. Since $a_k\ge a_{k-s}$, division by $a_k^{2p-2}$ bounds the difference of squares by $C p^2 b_p^2$. If $a_k<2p b_p$ the bound on the difference of squares already holds. Take $s=\min(m,k)$ at each step and use $a_0=0$ to get (1). The affine free terminal version follows by reversal and the $S$ identity in [the width note](width.md), or directly by using the other convention after comparing the three possible starting neighbors. In the $S$ identity a difference of two maxima is between the extreme differences of paired terms, so the $2p$ norm costs at most a factor three.

