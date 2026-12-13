# Location of a successful source and its two terminal paths

Assume the weight and atom hypotheses of [117](../117-limits/proof.md) and **(UM1)** on an open set of slopes, using compact subsets as in [181](../181-old-age/proof.md). Use $\nu_k$ for the successful-source measure at terminals $0,k$ at time zero, $k\ge1$. In this measure $\tau$ is the source age, and $Q$ denotes the displaced heights. A terminal path to $j=0,k$ is any maximizing path from the cut of age $\tau$ to this terminal, including the optimization in the displaced input. The forced starting station is the corresponding mark. At ages $0\le t\le\tau$ write its station as $i_t$. Use widths and heights as in [96, (G1)](../96-geometry/proof.md).

**Theorem 1.** For integers $T,k\ge1$ and real $L$ sufficiently large with $k\le L W_{2T}$,
$$
 \begin{split}
   \nu_k\{T\le\tau<2T,\ \exists j,\ \exists\text{ terminal path to }j:
                      \max_{0\le t\le\tau}|i_t+vt-j|> L W_{2T}\}\\
       \le C_D \log(2+k+T+L)L^{-c}+C_D T^2 L^{-D}
 \end{split}                                                  \tag{NP1}
$$
for some $c>0$ and any fixed $D>0$. In particular the exponent $D$ is free in the second term only. We use only ordinary layers strictly later than the source for the comparisons of continuation scores.

**Theorem 2.** All three bounds of (N2) in [107](../107-age/proof.md) hold with complement of probability and mass $O(n^{-c_\chi})$ for some $c_\chi>0$, including at zero slope. That is, at $n\le k\le n^2$, $W_{t_*}=k$, and fixed sufficiently small $\chi>0$, in both the ordinary meeting law and the successful-source measure, the center $O=(i_O,-\tau)$ satisfies
$$
      t_* n^{-\chi/4}\le\tau\le t_* n^{\chi/4},
                     \qquad |i_O+v\tau|\le k n^\chi .      \tag{NP2}
$$
With the same type of error the two arms through that age obey $|i_t+vt|\le k n^\chi$ throughout, with the selected paths used for ordinary meetings. This result does not establish the report estimates (N3).

## 1. Upper scores in later layers

Write $S=2T$, $A=A_S$, $W=W_S$ and $R$ for the score centered by $d\,\Delta i+b(d)\Delta t$ in forward time, charging arrivals. Fix a terminal $j$. For some $\kappa>0$ and each fixed $\epsilon>0$ we claim that, except for mass bounded by the right side of (NP1), on $T\le\tau<2T$ every piece $\pi$ to $j$ from age $t\le\tau$ satisfies
$$
           R(\pi)/A\le\epsilon L-\kappa D_\pi,\qquad
       D_\pi=\operatorname{diam}\{i_u+vu:0\le u\le t\}/W .
 \tag{NP3}
$$
Constants can depend on $\epsilon$. We may assume $L\le 2T/W$, since otherwise the event of (NP1) is empty by speed. In particular $T$ can be taken sufficiently large.

First note that an event of probability $p_0$ in the ordinary background has mass at most $C T^2 p_0$ on this age range. Indeed at each age $s\in[T,2T)$ the successful position has at most $s+1$ choices by the cone of station zero, and (AR1) of [94](../94-rectangles/proof.md) integrates to the weight variance. This bound is used only for errors smaller than every power of $L$ or with arbitrarily large prescribed power.

Apply [164, (GT4)](../164-grid-travel/proof.md) to the full slab $S$, centering bins on the line of $j$. For all subpieces beginning in bin $b$ the upper bound on $R/A+c_0D_\pi$ is
$$
             U_b+\sum_{z\in\pi}(\omega_z/A-H)^+
$$
with a fixed large $H$ and exponential upper tail on $U_b$. We use the subpiece construction of §1 there, in which the crossings can begin anywhere in the slab. The sum is only over counted sites. Consider the dyadic ranges
$$
     B\le L+D_\pi<2B,\qquad B=2^q L,\quad q\ge0.
$$
A piece ending at $j$ is contained in the strip $|i+vu-j|\le 2B W$ at ages $u\le S$. There are $O(B)$ possible bins. Outside a background probability $C B e^{-c_\epsilon B}$ we have $U_b\le\eta B$ in them, where $2\eta\le\min(\epsilon,c_0/2)$.

For all sites of this strip in the slab take the truncated variables
$$
         X_z=(\omega_z/A-H)^+\mathbf1_{\{\omega_z\le\sqrt B\, A\}} .
$$
By (PP1) of [145](../145-power-passage/proof.md), their total expectation is at most $C B H^{-3}$. Since $0\le X_z\le\sqrt B$, independence gives
$$
       \log\mathbb E\exp\Big(B^{-1/2}\sum_z X_z\Big)
            \le (e-1)B^{-1/2}\sum_z\mathbb E X_z .
$$
Choose $H$ large for $\eta$. The probability of a sum above $\eta B$ is then at most $C\exp(-c_\epsilon\sqrt B)$. For larger weights apply [182, (LP2)](../182-later-peaks/proof.md) with $N=S$ and the indicated strip of at most $C B W$ stations at each age. The mass of any such peak strictly after the source in that strip is at most
$$
           C\log(2+k+S)B^{1-(4+\alpha)/2}.
$$
This is summable in $q$ with the required power of $L$. On retaining the other events, every counted site of a tested piece has age strictly less than $\tau$. Thus the two contributions together cost at most $2\eta B\le\epsilon L+(c_0/2)D_\pi$. Sum the background errors over $q$ and use the elementary mass comparison. This proves (NP3) with $\kappa=c_0/2$.

## 2. Lower trials from a line through an auxiliary terminal

For any fixed terminal station $a$ and fixed small $\epsilon>0$, on $T\le\tau<2T$ we require at each integer $0\le t\le 2T$ some station $o_t$ and path from $(o_t,-t)$ to $(a,0)$ with
$$
             |o_t+vt-a|\le L W/10,\qquad
                              R\ge-\epsilon L A .            \tag{NP4}
$$
The estimate for these trials is as follows. We use the ordinary background, even in the part at or beyond age $\tau$, imposing (NP4) for all $t$ except for a mass bounded by the right side of (NP1). Only trials at $t\le\tau$ will be used in the displaced comparison. If $t=\tau$ the starting weight is uncounted.

Take $b=\lfloor T/2\rfloor$. From the station nearest the line through $a$ at age $b$, take a geodesic to $a$. By [146, (CL8)](../146-confined-lower/proof.md) the score is at least $-\epsilon L A/2$ except on probability $C_\epsilon L^{-c}$. By (PP2) of 145 for the whole duration $b$, taking the initial endpoint fixed, the probability of diameter larger than $L W/10$ for a path at this score is at most $C L^{-c}$, taking the score threshold smaller in absolute value if necessary. More explicitly impose a lower bound $-\epsilon' L A$ and the uniform upper $R/A+c_4\operatorname{diam}/W\le\epsilon' L$ for pieces from that starting station, with $2\epsilon'\le\min(\epsilon,c_4/10)$. The scales at $b$ and $S$ are comparable. By subtracting any prefix, the remaining portion from any age $t\le b$ has score at least $-2\epsilon' L A$ and supplies (NP4). These exceptions are in $\mathcal F_b$, so [178, (FDen2)](../178-future-density/proof.md) gives the required mass bound because $\tau\ge T\ge2b$.

For ages $t>b$ fix an integer $M$ as large as needed in terms of $D$. Take $M$ deterministic stations $p_j$ at age $b$ near the line of $a$, at offsets $j C_* W$ from it up to rounding, $1\le j\le M$. By (CL8) their scores to $a$ are all at least $-\epsilon L A/2$ outside probability $C_{M,\epsilon} L^{-c}$, since their window is fixed in units $W_b$. Again use (FDen2) to bound the lost mass. Take $T$ sufficiently large for these communications, and $L$ much larger than $M C_*$. The bounded parameter ranges are absorbed using $q_k\le C$ as in [179 §4](../179-young-age/proof.md).

Join to each $p_j$ from the station nearest its characteristic line at age $2T$. By (CL1) of 146 the trial can be confined to its own strip of width a fixed multiple of $W$ with failure probability at most $C_\epsilon L^{-r}$ at lower score threshold $-\epsilon L A/4$, where $r>5$ is the weight moment order. Inside the same strip require every piece from that beginning to score at most $\epsilon L A/4$. By (PP2) the additional failure probability is at most $C_\epsilon L^{-3}$. These two tests inspect only this strip in the older interval. Their width is independent of $M$ and $C_*$. Fix $C_*$ large for disjoint strips. The probability in the background array that no strip passes is at most $(C_\epsilon L^{-3})^M$ by independence. Use the elementary $C T^2$ bound of §1 with $3M\ge D$. In a passing strip take the trial path. Its suffix from any indicated age $t>b$ scores at least $-\epsilon L A/2$. The station there is within $L W/10$ of the line through $a$ since $L$ was taken large. Concatenate to the terminal at $p_j$ without double counting. This proves (NP4) simultaneously.

## 3. Crossing from a remote station

Assume a maximizing path to $j$ has $i_t+vt-j<-LW$ at some $t\le\tau$. Take $a=j-\lfloor LW/2\rfloor$. Then the station $o_t$ of (NP4) is strictly to the right of $i_t$, and $|o_t+vt-j|\ge LW/3$ for $LW$ large. The trial to $a$ crosses the maximizing piece from $i_t$ to $j$. Exchange tails at a meeting to give paths from $i_t$ to $a$ and from $o_t$ to $j$. Both are ordinary in the intervening layers. Use (NP3) on the second, and use the displaced height at $i_t$ as input for the first, exactly the value used on the maximizing path to $j$ by the principle of optimality. Additivity of the two scores, including the centering planes, gives
$$
      Q_a-Q_j-d(a-j)
           \ge -\epsilon L A-(\epsilon L-\kappa L/3)A
           \ge c_5 L A .
 \tag{NP5}
$$
Take $\epsilon<\kappa/12$. The case of an excursion above $LW$ uses $a=j+\lfloor LW/2\rfloor$ and $o_t<i_t$ with the very same exchange. All changes at age $\tau$ are already included in the common input for this comparison, even at $t=\tau$.

The span parameter in [183, (TT1)](../183-terminal-tail/proof.md) based at $j$ is at most $LW$. Thus (NP5) has mass at most $C\log(2+k+T+L)L^{-(p-2)/2}$ by taking $u$ a small constant times $\sqrt L$. Sum over the two terminals and two signs and add the exceptional masses. This proves (NP1).

## 4. The natural range

For the two time bounds in (NP2) use [179](../179-young-age/proof.md) and 181. The remaining ages are covered by $O(\log n)$ dyadic ranges $[T,2T)$, with $T\le t_* n^{\chi/4}$, $T\ge t_* n^{-\chi/4}/2$. By (G2),
$$
                W_{2T}\le C k n^{\chi/4}.
$$
Take $L=k n^\chi/(4 W_{2T})\ge c n^{3\chi/4}$, so $L W_{2T}\ge k$ for large $n$. By (N1) of 107 from (G2), $T\le C n^{4+\chi/4}$. Choose $D$ large enough in (NP1) depending on $\chi$. All terms sum to $O(n^{-c_\chi})$ for some $c_\chi>0$. This includes all terminal paths and the station of the first mark. For the ordinary law take the two stationary paths over the deterministic time $\lceil t_* n^{\chi/4}\rceil$ and use the diameter bound (CM1) of [161](../161-conditional-motion/proof.md) with (G2) and Markov. On the retained part the meeting and both arms are covered, since the second terminal offset $k$ is absorbed in $k n^\chi$. This proves (NP2). $\square$
