# Approximating a growing window of terminal heights by one report

Assume the hypotheses of [202](../202-principal-reports/proof.md), including (UM1) and (VS1). Take $n=k$ in (PR1) and write $T=T_0$ for the first report duration. Use the notation of [194](../194-ordinary-barriers/proof.md) with $b=g/8$ and $\eta_0$ as small as needed there and below. The weights used by the ordinary law are retained also in the displaced measure. Write $H$ for the ordinary terminal heights computed from the earlier profile and ordinary array in either experiment. Use $Q$ for the displaced profiles, computed using the same pin. The comparison at level zero of [202](../202-principal-reports/proof.md) leaves $4T$ layers of the box unrevealed, with $T\asymp t_* k^{-g/4}$.

**Theorem.** For some $\epsilon_0,\alpha>0$, uniformly on the specified compact sets of labels, if
$$
 \phi(P)=F\left(a_0+\sum_j c_j P_j\right),\qquad
 \sum_j c_j=0,\quad \sum_j |c_j|\le k^{-1/2},\quad
 c_j=0\quad(|j|>k^{1+\epsilon_0}),
$$
with arbitrary constant $a_0$ and $F$ bounded by one with Lipschitz constant at most one, then
$$
    \left|\int\phi(Q)\,d\nu_k-\Delta(d)\mathbb E\phi(H)\right|
                                \le C k^{-\alpha}.           \tag{TW1}
$$
The mass limit $\Delta(d)$ is the one in (PR1), and the coefficient sum condition ensures invariance under the pin. This is the version of (C4) in [113](../113-comparison/proof.md) needed in the normal approximation. We prove the estimate for $\epsilon_0=\eta_0/2$.

## 1. Changing the one displaced layer at all these stations

First, except on mass $C k^{-c}$, we have in $\nu_k$
$$
      \max_{|j|\le k^{1+\epsilon_0}}|H_j-Q_j|
                                  \le k^{1/2-\chi/4}.        \tag{TW2}
$$
Here $\chi$ is the sufficiently small parameter from 194. To check uniformity in $j$ use $M=k^{1+\eta_0}$ and the two stations $a=\pm\lfloor5M\rfloor$. In the notation of 194 take $4\eta_0<\eta_1<\chi/10$, and use [193](../193-change-layer/proof.md) with its $\eta=\eta_1$ as in 194. Impose the indicated range there for the source age $\tau$, including (BA1), and (CH2) and the bound on the marks. For the ordinary optimizer at either $a$, (BA2) applies in the displaced measure, so every optimizing child $l$ at the source layer satisfies $|l+v\tau|\le 7M$. For the actual displaced optimizer at either $a$, use just (CH6) of 193 in the base graph at each of these two fixed terminals. They are within $k^{1+\eta_1/2}$, so except on polynomially small mass **every** such child satisfies $|l+v\tau|<k^{1+\eta_1}/2$. A remote child would give a strictly smaller score.

In each graph any optimizer to an intermediate terminal with a child strictly outside the bounds at the extremes must meet an optimizer to one of the extreme terminals in the ordinary continuation after this layer. This follows from order reversal and the unit steps. Exchange tails at a meeting. Both prefixes must give the same best value there, so we obtain another optimizer to the extreme with the offending child. This is impossible. Consequently in either graph, for all $j$ in (TW2), all these optimizing children satisfy
$$
                         |l+v\tau|\le k^{1+\eta_1}.
$$
The velocities $(j-l)/\tau$ are uniformly interior by (BA1) and $t_*\ge c k^{1/(1-\xi)}$ from (G2), taking $\chi$ small relative to $\xi$.

For this last use of [193 §3](../193-change-layer/proof.md), the passage tests on (CH2) hold simultaneously over all these deterministic $j,l,\tau$, in both comparisons. Indeed the bounds there on failure jointly with the cutoff on the counted ordinary layers are smaller than any inverse power of $k$. This pays for every listed station and age and the polynomial number of sources since $\tau$ is restricted. Only the ordinary layers strictly after the arrival are tested. Thus (CH4) holds for each such pair and its one-site neighbors uniformly. Compare in each direction by keeping the same parent and using it as the arrival station in the other graph. The cost (CH5) is at most $C k^{1/2-\chi/2+\eta_1/2}$ including the arrivals. This gives (TW2) without summing a fixed-station bound of merely small polynomial power over the terminal window.

## 2. The two cuts for ordinary paths

We now use ordinary arrays only, in both experiments. Consider any retained cell $c$ at the first report, in the coordinates $s=t-t_c$, $x=i-i_c-vs$ of the box $\mathcal B_c$ with $|x|\le D W_T$. The cell need not contain the center of the actual realization for the following ordinary-array assertions. We use the two cuts $s=-3T,3T$. By (SB2) of [197](../197-slack-band/proof.md) and the cell errors, the entire slab is inside (BA1) at large $k$. Set $b=g/8$ and take
$$
    N=\log_2 k,\quad \delta=\xi b/16,\quad
    m_*=\lfloor\log_2 t_*-\delta N\rfloor,\qquad
                   S=\lceil 2t_* k^{\rho\eta_0}\rceil
$$
as in [192](../192-near-age-arms/proof.md) and 194. Choose $\eta_0<\delta/4$ small enough that $\rho\eta_0<\delta$. Every vertex of the box has at least $4\cdot 2^{m_*}$ steps back and forth within the ages $[0,S]$ by (BA1).

For any sufficiently small fixed $\epsilon'>0$, except on probability and mass $C k^{-c}$, the following holds simultaneously over all these cells. Each selected ordinary path to $|j|\le k^{1+\epsilon_0}$ that uses a vertex of $\mathcal B_c$ lies in
$$
          |x|\le k^{4\epsilon'} W_T
                  \qquad\text{at both }s=-3T,3T.             \tag{TW3}
$$
Also every such path remains in $|i-vt|\le7M$ throughout the slab.

Indeed impose (BA2) for ordinary arrays in the two measures. By the lower parent rule selected terminal ancestries are ordered, giving the latter assertion even through the full $[0,S]$. Impose the full ordinary cutoff (BT3) of [190](../190-both-tails/proof.md), with the cost stated there. For each vertex $O$ in a retained box and both time orientations, use the tests in 192 §§1–2 with the first two extended testing intervals beginning at index
$$
                           m=\log_2 T+2
$$
in place of $m_0$. That is, extend the intervals at $m,m+1$ back to relative time zero, and use as usual $[2^{p-1},4\cdot2^p]$ at larger indices $p$ up to $m_*$. Here $m$ is strictly between $m_0,m_c$ in (NA2) with room to spare. In (NA3) and (NA5) allow $20 k^{1+\eta_0}$ in the path bound and mesh in place of $4 k^{1+\eta}$. This fixed factor does not affect the count of mesh lines, their containment in $|Y|\le k^{1+\chi/2}$, or the contradiction in (NA10). The full cutoff needed on these domains follows from (BT3) since their starting vertices satisfy $|i-vt|\le2M$ and all ages are at most $S$. Each segment along a selected path from $O$ is leftmost maximizing in physical station order by splicing. It satisfies the path bound by (BA2) and order.

Take $J$ sufficiently large for $\vartheta(3N+10)\le\epsilon' N$ in (NA8), then by (NA7) require $U_p\le\epsilon' N$ at all these indices and all such $O$, in both orientations. These additional exceptions cost less than every inverse power by a union over the polynomial region, also in $\nu_k$ on the restricted ages by the finite source area and cone count. The tests here are on the unmodified ordinary background. Therefore $z_m\le3\epsilon' N$ at large $k$, so $m-z_m\ge m_d$ for small enough $\epsilon'$. Apply the initial displacement assertion after (NA10). Specifically, a larger displacement by time $2\cdot 2^m$ would force a high secant ending at $4\cdot 2^m$ by comparison with a tilted path on the first interval. The second extended interval accepts this secant even if it starts near zero, and propagation to $m_*$ contradicts (NA10). Hence through $8T$ relative time we have $|Y|\le C W_{4T} k^{3\epsilon'}$. Since $|x(O)|\le D W_T$, (G2) now gives (TW3).

## 3. Passage bounds and comparison between fillings

Fix $P>5/\xi$, then take $\epsilon'$ sufficiently small for §2 and
$$
           P\epsilon'<\xi g/16 .
$$
In particular $4\epsilon'<\xi g/4$. There are $a>0$ and $c>0$ such that, except on probability and mass $C k^{-c}$, the following bounds hold in ordinary arrays for every retained cell. Use centered passage scores, omitting the starting site.

* Every ordinary path between the two cuts staying in $|i-vt|\le7M$ has score at most $k^{1/2-a}$.
* Between **any** pair on the two cuts satisfying the spatial bounds of (TW3), there is an ordinary path with score at least $-k^{1/2-a}$.

For the upper bound apply (GT4) of [164](../164-grid-travel/proof.md) on the slab of length $6T$, using parameter one and the full cutoff (BT3). Indeed
$$
    c k^{1/2-\chi/2}\le A_T\le C k^{1/2-\xi g/8},
                   \qquad A_{6T}\asymp A_T
$$
by (G2). Thus the positive excess vanishes on the stated paths. For each starting bin $U_b$ of (GT4) has an exponential tail. A threshold $(\log k)^2$ works simultaneously for the polynomially many bins and cells with error smaller than any power. This argument with the cutoff imposed applies also in the displaced experiment after the actual age restriction, by paying the cone count on the latter small errors only.

For the lower bound take $m'=\lceil k^{P\epsilon'}\rceil$ links with the two roundings of length $6T/m'$. Each link duration $h$ exceeds $t_* k^{-\chi}$ for large $k$. Interpolate $x$ linearly in time between the two endpoints and round to the nearest stations. The change in $x$ on one link divided by $W_h$ is at most
$$
      C k^{4\epsilon'} W_T/(m' W_h)+2/W_h
                          \le C k^{4\epsilon'}(m')^{-\xi}+2/W_h=o(1).
$$
Use (CL11) of [195](../195-cutoff-lower/proof.md) in the moving window centered on the first station of the link, with $U=k^{1/2-\chi}$. We have $U\le A_h h^{-\epsilon}$ for some small fixed $\epsilon>0$ since $A_h\ge c k^{1/2-\chi/2}$, $h\le C k^2$. All the indicated fixed-width strips lie in (BT3), since $k^{4\epsilon'}W_T=o(k)$ and $|i_c-vt_c|\le2M$. Thus with $z=(\log k)^{P'}$ for sufficiently large fixed $P'$, the event that the cutoff holds but any of the required links fails has probability smaller than any power by (CL11). Sum over all deterministic endpoints, links and cells and also over sources in the indicated cone for the displaced measure. Concatenating, the score is at least $-C m'(\log k)^{P'} A_T$, which suffices by the bound on $P\epsilon'$ and the upper bound on $A_T$.

For the cell specified in a retained report, call an ordinary filling admissible when the conclusions about selected paths in §2 and the two passage bounds of this section hold for this cell. This requirement uses only the ordinary earlier profile, ordinary weights, and the cell. In particular it does not require an ordinary meeting in the cell. For any two such fillings of the same report, denoting the resulting heights by $H^{(1)},H^{(2)}$ with the same pin, we have
$$
      \max_{|j|\le k^{1+\epsilon_0}}|H_j^{(1)}-H_j^{(2)}|
                                      \le 2 k^{1/2-a}.        \tag{TW4}
$$
Indeed if the selected path of the first filling does not use the box, the same path is available at the same value in the second filling. If it does, its endpoints at the two cuts obey (TW3). Replace the portion between the cuts by a path using the second lower bound. The old portion obeys the upper bound, and both paths subtract the same plane between the two given endpoints. All outside portions have unchanged weights and input profile, giving one inequality. Interchange the two fillings for the other one.

## 4. One report function for both experiments

At a retained report use the average of $\phi(H)$ over independent ordinary fresh fillings conditional on admissibility, setting the function equal to zero at a zero denominator. Set it to zero also on flags. This defines a common bounded measurable function $\Phi$ by finite product integration. At almost every admissible realization the denominator is positive, for either measure. For each deterministic candidate cell this follows by Fubini under the original product law of the fresh weights with the exterior, and remains true under restricting to the meeting event. For the displaced experiment it holds for each candidate source in that cell because the underlying background law with the unused ordinary weights is the same, and the success test uses a finite integrating measure for the new marks. There are only polynomially many cases at this first level.

The costs of flags or omitted centers, nonadmissibility and the exception in (TW2) are all polynomially small. On admissible realizations (TW4) and the coefficient bound give $|\Phi-\phi(H)|\le 2 k^{-a}$ almost surely, and in the displaced case the additional discrepancy of $\phi(Q)$ from $\phi(H)$ is at most $k^{-\chi/4}$ off the stated exception. Use boundedness on all exceptions and the mass bound in 202. The comparison (PR1) applied to this $\Phi$ gives (TW1), decreasing $\alpha$ as needed. $\square$
