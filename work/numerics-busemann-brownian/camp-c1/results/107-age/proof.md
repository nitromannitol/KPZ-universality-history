# The natural age and the range of geometric tests

Use the ordinary meeting and displaced source of [104](../104-reports/proof.md), with the same bounded nonconstant laws below critical top mass, compact set of difference labels avoiding zero, $n\le k\le n^2$, $N=\lfloor\log_2 n\rfloor$, and terminals $F=(0,0),G=(k,0)$. The measures are $\mathbb P,\nu$. Put $t_*$ equal to the real time with $W_{t_*}=k$ in (G1) of [96](../96-geometry/proof.md), for large $n$. This is well-defined and
$$
                 c k^{1/(1-\xi)}\le t_*\le C k^2
 \tag{N1}
$$
by (G2). For the center $O=(j_O,t_O)$ write $\tau=-t_O$.

**Theorem 1.** For every sufficiently small fixed $\chi>0$ the event
$$
       t_* n^{-\chi/4}\le \tau\le t_* n^{\chi/4},\qquad
                    |j_O-vt_O|\le k n^\chi \tag{N2}
$$
has complement of probability and mass at most $C n^{-\alpha}$ for some $\alpha>0$. Also, for any $0<\zeta<1/4$, the tests of 104 are available throughout a deterministic set of at least $c_*N$ distinct levels
$$
                    n^\zeta\le T=2^r\le t_* n^{-\chi}.
 \tag{N3}
$$
Use cells with the position and time bounds there. Use any fixed positive loss fraction. On (N2) the exception to the frequency estimate can be taken $O(n^{-D_0})$ in either measure for any prescribed $D_0$. The estimates (E2)–(E3) for passing parts at fixed exterior still hold on these levels. For this last assertion use any cells meeting the range (N2) or finer descendants of larger cells meeting that range with largest duration parameter at most $t_* n^{-\chi}$. Use **all** centers in the designated cells for the individual estimates, without subsequently imposing (N2) inside those cells. Keep the initial cut early enough as in 104. The same result holds for a fixed finite collection of such sets or additional tests on strips at fixed positive multiples of $T$ from a center with arbitrarily small product failure probability as in 104.

## 1. A version of the arm estimate up to a power below a given time

Let $m_*$ be deterministic, with $c N\le m_*\le C N$. For any fixed $\theta_0>0$, use levels $r\le m_*-\theta_0 N$. Consider leftmost geodesic segments from any vertex $O'$ in a polynomial box in either direction, of duration at least $4\cdot 2^{m_*}$. In the notation $Y$ of [104, §2](../104-reports/proof.md) require
$$
         \max_{s\le4\cdot 2^{m_*}}|Y(s)|
                          \le C(\log n)^{P} W_{2^{m_*}} . \tag{N4}
$$
Then except with probability $O(n^{-D'})$ for any prescribed $D'$, simultaneously for all these segments the location bound $|Y|\le C' W_{2^r}$ through $8\cdot 2^r$ holds at all but $\epsilon_1N$ of the indicated nonnegative integer levels, for any fixed $\epsilon_1>0$ and an appropriate $C'$. As in 104 the exceptional indices may be taken common to all segments at the same vertex.

To check this repeat the comparison tests and (E4) in 104, using this deterministic $m_*$ and $m_c=\lfloor m_*-\theta_0 N/2\rfloor$. It suffices to consider nonempty ranges of levels. In that proof the propagated high slope on the last annulus has size at least $cR_j$ for $j\le m_c$, where $R_j=W_{2^j}/2^j$. By (G2),
$$
        R_j/R_{m_*}\ge c 2^{\xi(m_*-j)}
                   \ge c 2^{\xi\theta_0N/2}.
$$
By (N4) every tested final secant has slope bounded by $C(\log n)^P R_{m_*}$. This is a contradiction for all large $n$. Thus the oscillation estimate and (E5) of 104 hold for $p\le m_c$. For $p>m_c$ use $b_p\le p+C\le C' N$, so $b_p\le C''|p-r|$ since $r\le m_*-\theta_0N$. Choose the coefficient $\vartheta=1/J$ small enough that $\vartheta C''\le\eta$ in that proof. This gives the identical absorption of $B^*$ there. The union and exponential-moment arguments on the annuli use $O(N)$ variables, with constants now depending also on $\theta_0$ and the fixed polynomial box and logarithmic power. This proves the assertion.

### Verification for selected paths

Outside an event of any prescribed inverse power in the background law, every selected ordinary subpath of either experiment in the relevant polynomial box, not including the altered transition, has score within $C\log n$ of the corresponding ordinary centered stationary height difference. For this statement in a displaced experiment compare the two profiles at both ends of the segment, using the neighboring bound and contraction as in 104. It holds for every allowed choice of the integration variables. Using (G3) and (G8) of 96 as in §2 of 104 for every deterministic pair of ending site and duration, the maximal distance from the line from that end is at most $C(\log n)^P W_h$ over a selected segment of duration $h$. The estimates summing over the earlier spatial increments also require only polynomially many sites. This proves (N4) for the first $4\cdot2^{m_*}$ steps of any indicated segment from either end. The factors coming from the sum over sources can be paid for throughout with any prescribed higher inverse power in the underlying law.

## 2. The age bounds

First discard ages above $n^{K_0}$ at cost $O(n^{-10})$ in both measures for a fixed $K_0$ large enough by (G5) and [94, (AR3) and its age estimate](../94-rectangles/proof.md). All remaining cones are in a fixed polynomial box. The full duration $\tau$ of the two terminal arms is at least $k-1$, and their two starting stations differ by at most one. The preceding deviation bounds give
$$
       k-1\le C(\log n)^P W_\tau,\qquad
             |j_O-vt_O|\le C(\log n)^P W_\tau+1 .
$$
These estimates hold outside any prescribed inverse power error on the indicated age range. By (G2) the first excludes $\tau<t_* n^{-\chi/4}$ and the second gives the position in (N2) when $\tau\le t_* n^{\chi/4}$. For the ordinary meeting the remaining tail is already $O(n^{-c\chi})$ by (G5).

For the displaced measure consider $\tau>t_* n^{\chi/4}$. Use §1 on both arms starting at the terminals and read backwards, taking
$$
      m_*=\lfloor\log_2(t_* n^{3\chi/16})\rfloor,\qquad
          t_* n^{\chi/16}\le T=2^r\le t_* n^{\chi/8}.
$$
These times meet the required power separation and the segments are ordinary over the first $4\cdot 2^{m_*}$ steps. There are at least $c_\chi N$ such levels. Apply the location estimates with a sufficiently small loss and large $D'$. Since $k\le W_T$, on all but a small fraction the two arms on $[-2T,-T]$ are in the same fixed window about the line through $F$. They are disjoint since otherwise they would have the same parent choices backwards and could not use different marks. Apply [100, Theorem 1](../100-separation/proof.md) on these deterministic strips. The failure probability can be made arbitrarily small on each strip, and distinct such dyadic strips use disjoint counted layers. A union over subsets of failing indices gives error smaller than any prescribed power for a fixed positive loss fraction, after taking the one-strip bound sufficiently small. In particular, on the retained event there is a strip with a deterministic choice from a bounded list of cut times $-t$ in $[-2T,-T]$ and ordered station windows $L,R$ at that cut such that
* they contain the respective arm stations,
* they are in a fixed window about the moving line and are separated by at least $c W_T$ stations.

We now bound the mass for a **fixed** one of these choices. Given the layers after $-t$, let $L_Y(i)$ denote the raw continuation value to terminal $Y=F,G$ from station $i$ on that cut, omitting the cut. Both are finite over the listed window for large $n$ by the interior velocity. Except on a set of arbitrarily small inverse power error in the background array,
$$
         \operatorname{osc}_{L\cup R}(L_G-L_F)
            \le C A_T(\log n)^P(k/W_T)^{\theta_2},
 \tag{N5}
$$
by (G4) applied to the two terminal positions at each common starting site. The plane adds only a constant to their difference. All applications are at fixed window sizes and comparable durations with stretched exponential tails, and their failure can be paid for before conditioning. The ratio $k/W_T$ is at most $C n^{-\xi\chi/16}$.

Use the first continuation as offsets on $L$ and the second on $R$. A successful earlier displacement with the prescribed arm membership contributes to the success of the two lists at this cut. Indeed every winner on either restricted list extends to an optimizer at the original terminal, and the corresponding mark is required for every optimizer. The difference of the two listed maxima lies between the extreme values of $L_G-L_F$ on $L\cup R$, by testing the other list's continuation at the selected stations in the original unrestricted maximizations. All displaced experiments up to this cut in the sum of [101](../101-cut/proof.md) are independent of the later weights, with the same area factor, starting profiles and intervening ordinary layers. Thus (C3) there bounds the conditional mass under (N5) by
$$
 C\big((\log n)^P n^{-\theta_2\xi\chi/16}
                      +W_T^{-1/6}\log^2(2+W_T)\big).
$$
Dropping the original limits on the earlier ages and positions is permitted in this upper bound by nonnegativity. Sum over $O_\chi(N)$ deterministic choices, restoring the earlier exceptional masses. This proves the displaced tail at a power and hence (N2).

## 3. The enlarged range

For (N3) take $m_*=\lfloor\log_2(t_* n^{-\chi/2})\rfloor$. Every considered cell and descendant has center ages between $\tfrac12 t_* n^{-\chi/4}$ and $2t_* n^{\chi/4}$ on taking $n$ large, since the largest cell times and their shifts are $O(t_* n^{-\chi})$. All testing windows are before the terminals. For the ordinary common backward arm before the center, take $4\cdot2^{m_*}$ steps from the meeting or the common parent, within the initial horizon. The outgoing arms from the meeting or the marked children have length at least this much. Apply §1 to these three starts, at the power separation between (N3) and $2^{m_*}$. This proves the required location bounds replacing §2 of 104.

The rest of 104 uses polynomial horizons and $O(N)$ dyadic groups in the regularity proof, a positive lower bound on the number of tested levels divided by $N$, and durations tending uniformly to infinity. All hold here. The conditional exterior completion (E7) at each deterministic cell still concerns independent product layers, and the intervals for the later-potential tests still run earlier to later in each fixed residue class. Thus §§3–5 of 104 give the indicated claims on the larger range. Additional deterministic strip tests with uniformly arbitrarily small failure probability use disjoint counted layers in a bounded number of classes for each fixed center, so the same union over subsets applies. No conditioning on (N2) enters the fixed-exterior upper bound.
