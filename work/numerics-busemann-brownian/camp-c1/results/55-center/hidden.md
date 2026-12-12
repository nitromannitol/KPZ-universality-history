# The short time interval containing a hidden box

Use the notation of [Theorem 1](uniform.md), the exposure of [50](../50-conditional/history.md) and the ordinary product laws on the boxes. The middle interval here is
$$
 I=[u_c-h,u_c+h],\qquad h=\epsilon_t T.
$$
Take $l=\lceil L\log\log n\rceil$ with $L$ sufficiently large, and $0\le i\le K-l$. For any level-$i+l$ descendant $d$ of $c$ let
$$
 I_d=[u_d-2t_{i+l},u_d+2t_{i+l}].
$$
Then $I_d$ is inside $I$, with each of the two side intervals of length at least $h/3$ for large $n$. It contains the time span of the erased box exactly. There are at most $(\log n)^{C_L}$ descendants at this level, by the time ratio and (SG1).

Fix $B\ge2$, $0<\omega\le1$, and in $\mathcal K$ take $\rho<\epsilon_t/4$ and position coefficient $\omega'$ small enough that $3\omega'\le\min(\omega,c_*/2)$. Write $Q_d(C)$ for the test of $\mathcal K(C)$ on the two side intervals **separately**, at these parameters. It uses just clocks outside the hidden box. In particular these tests are allowed in the collars of (CT6).

**Lemma 3.** Take $L$ large enough and $n$ sufficiently large after fixing it. On all but $O(n^{-2})$ probability of the original experiment the following conditional upper bound holds at all observed histories at the indicated levels, simultaneously for every descendant. With the cell exterior fixed, but using product clocks in the whole fresh box, the probability of failure of the following two tests $S_d$ is at most $n^{-12}$.

1. Throughout $I_d$ every subpath has
$$
 e(\pi)\ge c_* d(\pi)-1-\omega'|x_0(\pi)|.
 \tag{CX9}
$$
2. The two departures nearest the central moving line $x=0$ at the ends of $I_d$ are connected across $I_d$ with charge at most one in the units of [54](../54-routes/lower.md).

Whenever $Q_d(C),S_d$ hold, on the whole interval $I$ every subpath satisfies
$$
 e(\pi)\ge (c_*/2)d(\pi)-(2C+1)-\omega |x_0(\pi)|
 \tag{CX10}
$$
and every pair of endpoints at the two outer cuts with $|x|\le B$ is connected by a path of charge at most $2C+1$ in these units.

**Proof.** First take deterministic cells. Use (RT2) on $I_d$ with $s=4t_{i+l}$, $\omega'$ and $A=(\log n)^P$, with $P$ large enough for a failure probability $O(n^{-Q})$ for any fixed prescribed $Q$. The duration is at least $n^{3/32}$ for large $n$ and
$$
 c\,2^{\eta L_0 l}\le D_s=w_i/W(s)\le C 2^{L_0 l}
$$
by (SG1), where $L_0$ is the spacing parameter of 50. Thus $L$ may be chosen so the constant loss in (RT2) is less than one, and the displacement coefficient exceeds $c_*$. Apply (MO5) with parameter $(\log n)^P$ on this same short word around $x=0$. The charged upper bound divided by $\sqrt w$ is at most $C D_s^{-1/2}(\log n)^{P H}\le 1$ on increasing $L$. All duration requirements hold. As in 50, an integer station rounding is allowed.

For fixed cells the mixed word of old exterior and fresh interior has product law on averaging over that exterior. Markov gives probability $O(n^{-Q+12})$ of violating the asserted conditional failure bound. There are only polynomially many deterministic choices of cells and descendants in the polynomial range of 52. In using that range here, for the age upper endpoint the failure is $O(n^{-2})$ by (OR5), and for the station upper endpoint it is also $O(n^{-2})$ by the finite propagation argument of 50. No lower age or other exceptional event of 52 is needed at this step. Choose $Q$ large enough and take a union bound over deterministic choices before using the observed cells. This proves the simultaneous conditional estimate. Finally (RT3) over at most three pieces gives (CX10), and the upper bound follows by connecting at the two designated central departures. $\square$

## How the estimate will be used

At a regular fixed history, choose $C$ by Theorem 1 so that except with an arbitrarily small fixed probability in the fresh box, the single event $\mathcal K(C)$ covers the middle interval. That event implies **all** $Q_d(C)$ at once. In comparisons of two histories use shared fresh clocks, and a union bound for the two completions. When computing a lower mass using particular desired events of a full middle word, this single error is paid once. For a collar with index $d$ one can instead retain just its own $Q_d(C)$, without any hidden data.

If integrating against a subprobability dominated by fresh collars at this $d$ and fresh hidden clocks given the collar, one can discard failure of $S_d$ at cost at most $n^{-12}$ for that experiment. The statement concerns this **integral**. It does not assert the same failure bound for each fixed collar. Even summing over $(\log n)^{C_L}$ possible $d$ and multiplying by $\sqrt w$ leaves a negligible power of $n$. This resolves the issue of needing a lower estimate that persists under changing the hidden box, without requiring any particular merger location to persist.

