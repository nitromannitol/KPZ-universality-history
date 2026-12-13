# Localizing the displaced paths without an absolute-scale logarithm

Use **(UM1)** on an open interval and the general law of [117](../117-limits/proof.md), with the conventions of [235](../235-outside-cells/proof.md) on compact uniformity. In the displaced measure $\nu_k$ use the selected paths from the two marks to the terminals $0,k$. Their edges after the marks are ordinary, and all maximizing ancestries use the designated marks. Write
$$
          P_*=\max_{j=0,k}\ \max_{0\le t\le\tau}
                        |i_t(j)+vt-j|
$$
where $t$ is age and $i_t(j)$ the station of the selected path into $j$. Put $W=W_T$, $A=\sqrt W$.

**Theorem.** Fix $C_0\ge4$. There are $\epsilon_0,c>0$ such that for every large integer $T$, $2\le L\le T^{\epsilon_0}$ and $1\le k\le C_0 L W$,
$$
   \nu_k\{T\le\tau<2T,\ |y_O|\le C_0 L W,\ P_*>L W\}
                                                   \le C L^{-c}.
                                                               \tag{XL1}
$$
Here $y_O$ refers to the first mark. The local restriction on the possible center is useful because it permits integration in a finer cell. Young sources can have $k$ much larger than $W$, and the bound also applies to very old ones.

## 1. Finer levels

Take $\mathcal C$ the set of centers in (XL1) given by the age and position restrictions. Put
$$
       n=\lfloor\log_2 T-P\log_2 L\rfloor,\qquad
                    a=n-\lceil P'\log_2 L\rceil
$$
for fixed $P,P'$ chosen in that order. Let $L$ be sufficiently large, the bounded range following from $q_k\le C$. By (G2),
$$
       R_n\ge c L^{\xi P} W/T,\qquad
                              W_n\ge (T_n/T) W.
$$
Thus (XC1) holds with $B=C L^{1+2P}$ if $P$ is large enough. For the count use $C(T/T_p)(L W/W_p)$ at level $p\le n$. Choose $P'$ large enough that the first error in (XC3), with $b=n$, costs at most $C L^{-1}$. Take $\epsilon_0$ small enough that $a\ge p_0$ for large $T$ with these fixed choices. The other factor in (XC3) multiplying a product error is polynomial in $L$.

At any pass $p$ in $[a,n)$ and its cell of rounded time $t_c$ put $h=-t_c-2T_p$. Then $T/2\le h\le 3T$, and $h<\tau$. Throughout the portion with ages $[h,\tau]$ the selected paths have transverse coordinate within $C B_0 W_p$ of $y_O$ by (EU1), up to a fixed rounding constant. In particular between any two such points the distance is at most $L W/8$ for $L$ large. If $P_*>L W$, at a time of age $t\le h$ one of the two paths has
$$
                       |i_t(j)+vt-j|\ge 7 L W/8 .            \tag{XL2}
$$
This is why it suffices to control scores only on the slab of $h$ arriving layers **strictly later** than the top cut of the finer box.

## 2. Weight events independent of the choice of pass

Take a sufficiently small $\lambda>0$ with $2r(1-\lambda)>10$ and $r(1-\lambda)>4$, and $U=A^{1-\lambda}$. Exclude two distinct weights below $-U$ at lattice distance at most a fixed $J$ throughout a strip $|i+vt|\le C_3 L W$ on ages up to $3T$. Choose $J$ for (PL9) of [222](../222-paired-lower/proof.md) with $\epsilon<\lambda/8$, and $C_3$ large enough for the lower tests in §3. The mass at ages $\tau\in[T,2T)$ of a violation is at most
$$
           C T^2 L W\, U^{-2r}
                       \le C L A^{10-2r(1-\lambda)}.
$$
Indeed use the fixed-age pair estimate of [232 §1](../232-separate-tails/proof.md) and $T\le C A^4$. In addition, at each of the four auxiliary terminal stations
$$
                         d_*=j\pm\lfloor L W/2\rfloor,
                               \qquad j=0,k,
$$
exclude a terminal weight below $-U$. The cost by (WR1) of [236](../236-ordered-response/proof.md) is at most $C(L W U^{-r}+U^{2-r})$. All these errors are $O(L^{-c})$ after decreasing $\epsilon_0$, because $A\ge c T^{1/4}$. All strip and terminal exclusions refer to the ordinary background, including unused weights.

For each dyadic multiple $B=2^q L$, $q=0,1,\ldots$, on ages up to $3T$ in $|i+vt|\le C_4 B W$, require
$$
                           W_i(-t)\le \sqrt B\, A .            \tag{XL3}
$$
Take $C_4$ a sufficiently large fixed multiple of $1+C_0$. By (WR2), applied on at most four time intervals of length $T$ and with its $L$ parameter a fixed multiple of $B$, the failure mass is at most
$$
                C\sum_{q\ge0}
                  ( B^{1-(4+\alpha)/2}+B^{-(2+\alpha)/2})
                              \le C L^{-c}.
$$
These common exclusions were estimated directly, without any multiplication by a count of cells.

## 3. Exterior events at one finer cell

Fix a possible $p$ and cell, and hence its $h$. Use $R$ for the score of a path after subtraction of the plane, charging arrivals. For any sufficiently small fixed $\delta>0$ impose
$$
         R(\pi)/A\le \delta L-c_1\operatorname{diam}_W(\pi)
                                                               \tag{XL4}
$$
on **every piece** of the $h$-slab with its start or end within one width $W$ of any of the lines of $0,k$ and the four auxiliary terminals. The diameter is measured in transverse units $W$ and $c_1>0$ can be chosen independently of $\delta$. Failure of (XL4) together with (XL3) on the charged layers of this slab has ordinary product probability at most $C_\delta\exp(-c_\delta L^\theta)$.

In fact assign a piece to $B\le L+\operatorname{diam}_W(\pi)<2 B$ on the grid of §2. It lies in the strip of (XL3) for this $B$. Since $A_h\asymp A$ and $W_h\asymp W$, use [164, (GT4)](../164-grid-travel/proof.md) on the slab in at most $C B$ starting bins. Except for product probability $C_\delta B\exp(-c_\delta B)$ its first term after conversion to units $A$ is at most $\delta' B$, with a fixed positive diameter penalty on the left. Here $\delta'>0$ will be small enough for (XL4). Take a large fixed excess threshold $D$ in (GT4). The remaining positive term is at most a constant times the sum on the whole strip in the slab of
$$
          Y_z=(\omega_z/A_h-D)^+\mathbf1_{\{\omega_z\le\sqrt B A\}}
$$
on the required cutoff. The sum of the expectations is at most $C B D^{-3}$ by (PP1) of [145](../145-power-passage/proof.md). Each summand is bounded by $C\sqrt B$, and by independence
$$
         \log \mathbb E \exp\left(\sum_z Y_z/(C\sqrt B)\right)
                           \le C' B^{1/2}D^{-3}.
$$
Thus its contribution exceeds $\delta' B$ with probability at most $C_\delta\exp(-c_\delta\sqrt B)$ for sufficiently large fixed $D$. Take $2\delta'$ at most $\delta$ and at most half the available diameter penalty, and sum over $B$. This proves the product assertion, using just layers strictly after the cut at age $h$.

From the station nearest the line of each auxiliary terminal $d_*$ at age $h$, require a path to $d_*$ of centered score at least $-\delta L A$. Given the exclusions of §2 on these $h$ layers, failure implies an event on these same layers of product probability at most $C_\delta\exp(-c_\delta L^\theta)$, by (PL9). Indeed $U h^\epsilon\le A_h$ for large $T$ by the choices, the endpoints are in a unit window about the line, the fixed testing strip is included by $C_3$, and restoring the terminal weight costs at most $U$.

Take as $F_{p,c}$ in (XC3) the union of the failures of the tests in this section intersected with their local exclusions, on the slab only. The event that the common exclusions hold, there is a pass and these tests fail at **every** pass has mass at most a decaying power of $L$ by (XC3). More precisely one may include absence of a pass at the cost of its first term. Thus outside all these losses there exists a pass with all indicated tests. This uses only the product probability of the stated exterior events and does not assert high conditional probability given a chosen center.

## 4. Terminal test

For such a pass suppose (XL2) occurs below the line of $j$ and take $d_*=j-\lfloor L W/2\rfloor$. By (XL4) and its lower score, the trial from age $h$ into $d_*$ stays within $L W/10$ of its line for small enough $\delta$. Its portion from age $t$ forward has score at least $-2\delta L A$ by subtracting its prefix, also subject to (XL4). Write $o$ for its station at age $t$. It is strictly to the right of $i_t(j)$ and $|o+vt-j|\ge L W/3$ for large $L$. The trial and the selected path to $j$ therefore meet. Exchange their tails at such a meeting. The new path from $o$ to $j$ scores at most $(\delta L-c_1 L/3)A$ by (XL4). The new path to $d_*$ can be started with the same displaced height at $i_t(j)$ as the optimal one into $j$. All cut heights and endpoint values refer to the same displaced profile, and the two planes cancel in the sum. Thus
$$
             Q_{d_*}-Q_j-d(d_*-j)
                         \ge (c_1/3-3\delta)L A .
$$
The case above the line takes $d_*=j+\lfloor L W/2\rfloor$, with reversed ordering and the same inequality. Take $\delta<c_1/20$ for all tests. By (TS1) of [233](../233-terminal-sum/proof.md) with normalization length $\max(k,|d_*-j|)\le C L W$, this has mass at most $C L^{-c}$, since the normalized threshold is at least $c'\sqrt L$. Only four deterministic choices are used. This proves (XL1). $\square$
