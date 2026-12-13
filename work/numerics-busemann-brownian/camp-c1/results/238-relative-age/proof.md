# Both age tails and path localization at relative scales

Use the general law of [117](../117-limits/proof.md) and **(UM1)** as in [237](../237-shorter-localization/proof.md). For the two experiments with terminals $0,k$ use $\mathfrak m$ as in [235](../235-outside-cells/proof.md). The selected paths use the lower parent at ties. Write $\tau$ for the meeting or displaced source age, and $P_*$ as in 237 in either experiment, tracing both terminals back to that age. Use
$$
                   t_*=\frac{k}{m(d,1/\sqrt k)}
$$
so $W_{t_*}=k$ at large $k$.

**Theorem.** For every integer $k\ge1$ and $U\ge1$,
$$
       \mathfrak m\left\{\tau+1<t_*/U\ \text{or}\
                   \tau+1>U t_*\ \text{or}\ P_*>Uk\right\}
                                    \le C U^{-c} .              \tag{RA1}
$$
Constants are uniform on compact label intervals with room for enlargement. In particular there is no factor depending on $k$ multiplying the bound. The $+1$ permits a source of age zero at separation one.

## 1. A coarse restriction

In the displaced experiment first consider large $k$ and $2\le U\le k^\rho$ with $\rho>0$ small, to be specified. Apply [184, (NP2)](../184-natural-position/proof.md) with its parameter $n=k$ and a sufficiently small fixed $\chi_0>0$. Retain
$$
        t_* k^{-\chi_0/4}\le\tau\le t_* k^{\chi_0/4},
                                  \qquad |y_O|\le k^{1+\chi_0}
                                                                  \tag{RA2}
$$
with omitted mass at most $C k^{-c_0}$ for a fixed $c_0>0$. It suffices to prove (RA1) on this restriction in the indicated range of $U$. Use dyadic age slabs $[T,2T)$ meeting (RA2). Put $W=W_T$. Then
$$
        T\ge c k^{1-\chi_0/4},\qquad
                     c k^{1-\chi_0/4}\le W\le C k^{1+\chi_0/4}
$$
by $t_*\ge k$ and monotonicity of $W_t$ and $W_t/t$. In particular with $C_0=16$ in (XL1), we may take $\chi_0,\rho$ so small that for every such slab
$$
             100 k^{1+\chi_0+\rho}/W\le T^{\epsilon_0}.
$$
For every $2\le L\le 2 k^{1+\chi_0+\rho}/W$ with $k\le 16L W$ we have
$$
      \nu_k\{(\mathrm{RA2}),\ T\le\tau<2T,\ P_*>L W\}
                                        \le C L^{-c_2}.        \tag{RA3}
$$
Indeed apply (XL1) first on $|y_O|\le16 L W$. On the successive shells $16\cdot 2^{j-1} L W<|y_O|\le 16\cdot 2^j L W$ the displacement at terminal zero is at least $|y_O|$, hence exceeds $2^j L W$. Use (XL1) with $2^jL$ there. Only shells meeting (RA2) are needed, all within the preceding bound on the scale parameter. Sum the geometric series.

## 2. Young and old

For a young slab with $W\ll k$ take $L=k/(4W)$ in (RA3). The transverse positions at age $\tau$ differ by one at the marks, so $P_*\ge (k-1)/2$ there. Increasing the constant also when $W/k$ is bounded below, this gives
$$
    \nu_k\{(\mathrm{RA2}),\ T\le\tau<2T\}
                                     \le C(W/k)^{c_2}.          \tag{RA4}
$$
This will be summed for $T\le t_*/U$ using $W/k\le C(T/t_*)^\xi$ from (G2).

For the old slabs write $\mathcal R=W/k$ large. Fix $\lambda>0$ very small. Use (RA3) with $L=\mathcal R^\lambda$ and assume $P_*\le L W$. This parameter is allowed by the bounds on $W$ with $\lambda\le1$. In particular $|y_O|\le L W$. At $m=\lfloor T/2\rfloor$ the two path positions lie in
$$
                           |i+vm|\le 2 L W .
$$
By (OA1) of [181](../181-old-age/proof.md), outside an event $F$ in the $m$ later layers of product probability $C\mathcal R^{-c_3}$, the two continuations into the terminals have constant difference as a function of the starting station on this window. Indeed $W_m\asymp W$ and $\lambda$ may be taken smaller than the window exponent there. The property uses only the later layers, even though stationary comparison paths were used to estimate its probability. On this event of constant difference, exchange the continuations starting from the two path stations. The sum of the new scores equals the sum of the two original optimal values. Both new paths must be optimal, which contradicts the forced marks. Thus $F$ is necessary on the retained old event.

To bound its mass take the set of centers $T\le\tau<2T$, $|y_O|\le L W$, omitting (RA2) in the exterior estimate. Use $n=\lfloor\log_2 T-P\log_2 L\rfloor$ and $a=n-\lceil P'\log_2 L\rceil$ as in 237 §1, with the same fixed $P,P'$ and $b=n$. As there, (XC1) holds with $B=C L^{1+2P}$, $a\ge p_0$, and the first cost in (XC3) is $O(L^{-1})$. All tested boxes are strictly earlier than the $m$ later layers, by the cell time error, for $L$ sufficiently large. We can take $F_{p,c}=F$ in (XC3). This gives
$$
  \nu_k\{(\mathrm{RA2}),\ T\le\tau<2T\}
        \le C\left(L^{-c_2}+L^{-1}
                           + L^{1+2P+2P'}\mathcal R^{-c_3}\right)
        \le C\mathcal R^{-c_4}
                                                               \tag{RA5}
$$
on choosing $\lambda$ sufficiently small. A bounded ratio is covered by the total mass. All constants used in choosing $\lambda$ came from fixed estimates independent of it.

Summing (RA4) for the lower age event, and (RA5) above $T\ge U t_*/4$ for the upper one, gives a bound $C U^{-c}$ by (G2) and geometric summation. For $P_*>U k$, first use these age estimates at $U^{1/2}$ and retain the remaining $O(1+\log U)$ slabs. On them $W\le C U^{1/2} k$ by $W_t/t$ decreasing, so (RA3) with $L=U k/W$ gives $C U^{-c_2/2}$ at each for large $U$. Sum, absorb bounded $U$ and restore the discarded portion of (RA2) once. This proves (RA1) for $U\le k^\rho$.

## 3. Other ranges and ordinary paths

For $k^\rho<U\le (k+2)^3$ apply the bound at $k^\rho$ and monotonicity of the event in $U$, decreasing the exponent. Bounded $k$ with bounded $U$ need only the total mass bound. When $U>(k+2)^3$, $t_*\le C k^2$ excludes the young event apart from a bounded parameter range. This inequality holds also at bounded $k$ since the spread is continuous and positive on compact sets by 117 and [149](../149-strict/proof.md). Path speeds give $P_*\le\tau$. Thus the other two events require $\tau\ge\lfloor U k/2\rfloor$ for large $U$. By (OA2) of 181 the mass is at most
$$
          C\log(2+k)(k/W_{\lfloor U k/2\rfloor})^{c'}
                                                  \le C U^{-c}
$$
by (G2), since $U k/t_*\ge c U/k\ge c U^{2/3}$. At bounded $k$ the same comparison uses $W_T\ge c\sqrt T$ for large $T$ from 139. This proves the full displaced estimate.

For the ordinary experiment the age tails follow immediately by (CM3) of [161](../161-conditional-motion/proof.md) and (G2) with the same rounding conventions, using the large-$T$ power bounds also at bounded $k$. For the young event, if $t_*/U\le1$ it is empty, and otherwise taking the ceiling changes the time by at most a factor two. For $P_*$ retain $\tau\le t_* U^{1/2}$ at a decaying power cost. Apply (CM1) to the two stationary paths up to the ceiling of that duration from their respective fixed terminals, with $W_{\lceil t_* U^{1/2}\rceil}\le C k U^{1/2}$. Markov gives the required power bound. This completes the proof. $\square$
