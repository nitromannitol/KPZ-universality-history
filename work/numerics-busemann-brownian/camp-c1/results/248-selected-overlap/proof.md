# Overlap at a selected radius

Use **(UM1)** and **(ST4)**, alignment and common test constants of [247](../247-inclusive-entrance/proof.md), and the progression refinements and density notation of [201](../201-aligned-overlap/proof.md). Use comparable terminal lengths satisfying the hypotheses with the same slope and same local levels. Require integer translation to identify also the descendant cells and their fresh boxes. The time cells have length $T_i/8$ and centers given by their midpoints. A qualifying ordinary report has positive density of old ordinary witnesses of 247 with $g\ge\delta A$, $0<\delta\le1$. The radius $D$ is taken sufficiently large before $\delta$.

**Theorem.** For a fixed sufficiently large refinement lag, the conclusions of 201 hold here. Namely the full ordinary density $a(\mathfrak h)$ at a qualifying report is at least $c_\delta>0$. For two such reports write
$$
   X_j(y)=\min(L,b(\mathfrak h_j,y)/a(\mathfrak h_j,y)),\quad j=1,2,
$$
using zero at zero denominator. Here $b$ is the full displaced integral, $y$ a refinement and $M_{\mathfrak h_j}$ counts descendant cells and samples newly visible weights by product law. For all $L\ge1$ and $z_1,z_2\in\mathbb R$,
$$
 |z_1-z_2|\le C_\delta\sum_{j=1}^2\int |X_j(y)-z_j|
       \frac{a(\mathfrak h_j,y)}{a(\mathfrak h_j)}\,dM_{\mathfrak h_j}(y).
                                                               \tag{SO1}
$$
No bounds on the hidden weights or on the two integrating variables enter the density in this assertion.

The ordinary lower bound follows by (IE1). Use the common prefix, $E,E_{\rm full}$ and the reference sites of 247. In a descendant $c'$ the ordinary reference test is first backward meeting of their selected paths there. For a displaced source in $c'$ the reference test requires **every** maximizing ancestry at each reference to pass its own indicated mark. Use the notation of 247 for the two normalized reference values and the difference $m^\star$.

## 1. Auxiliary requirements

Use the ordinary auxiliary array across $I=[-h,h]$, $h=T/8$, as in 247 and extend independently through $[-T/2,T/2]$ and further as necessary. Its unconditional law is ordinary product. Choose the following additional tests with total product failure below $p_{\rm meet}/4$, taking a small fixed allowance for each.

For fixed $C_3,D_0$ large we have on $I$ the following two assertions, with constants independent of $\delta$.

* Every portion with either endpoint within $|X|\le2$ has $e\le C_3-c d_X$.
* From any station in this window at any time at least $T/32$ before $h$ to any station there at $h$ the full kernel divided by $A$ is at least $-C_3$. All its optimizers lie in $|X|\le D_0-1$.

Indeed apply (PP2) of [145](../145-power-passage/proof.md) at a bounded number of bins. Apply (US2) of [234](../234-uniform-sides/proof.md) to arbitrary starting times and **fixed last cut** $h$, drop its nonpositive penalty and restore the weight at $h$. The probability of a negative part above $A$ there is at most $C W A^{-r}=o(1)$ since there are $O(W)$ sites. The first assertion now forces confinement. Include $D_0+2$ in the earlier requirements on $D$ in 247.

For every fixed $B_1,\epsilon_1>0$,
$$
  \mathbb P\{\max_{|X|\le B_1,\, |s|\le T/2}\omega^+>\epsilon_1 A\}
        \le C_{B_1}T W\,\mathbb P\{\omega>\epsilon_1 A\}=o(1).       \tag{SO2}
$$
In fact $T\le t_*$, $W\le k$, $A\ge c\sqrt k M^{-g_0/2}$ by (G2) with $g_0$ the outer band exponent of (LC1), and $g_0<\chi/16<\zeta$. Use (ST4) of [232](../232-separate-tails/proof.md) at this length.

Choose $\lambda<1/16$ positive so that for **any fixed finite family** of dyadic times $w$ in $I$ with $h-w\ge T/32$ the full kernel from $w$ to $h$ divided by $A$ changes by less than $\delta/256$ under an initial displacement of at most $3\lambda$ in $X$, for positions in $|X|\le2$, on the preceding lower bounds and an additional test. The constants including $\lambda$ are independent of the family, though the required size can depend on it. To see this use the discrete (SL8) of [165](../165-short-links/proof.md), threshold $H_0>C_3$, window greater than two. Take its confinement parameter large so the common error $p_{L'}$ is small, then dyadic mesh size parameter $M_0$ large so $2/M_0<1/32$, $C_{L'} M_0^{-\delta'}$ is sufficiently small and $C M_0^{-\eta_2}<\delta/1024$. Use $3\lambda<M_0^{-P_2}$ there. The finite-family bound follows by the discrete tests of 165, simultaneous in station choices, with (SO2) absorbing the remaining positive maximum. Apply the comparison in both directions.

Finally take a sufficiently small dyadic fraction $\rho\in(0,1/128)$ so that on the auxiliary tests every piece in $I$, $|X|\le D+1$, of duration at most $3\rho T$ and $e\ge-4C_3-2$ has diameter below $\lambda/4$. Apply (SL2) at $d$ with subdivision parameter $1/(2\rho)$, using (G2) for its diameter coefficient and (SO2). The probability error can be made as small as required by choosing $\rho$ small for the fixed constants, then $T$ large. This completes the auxiliary tests.

Use a large fixed lag so that for each descendant center with coordinates $(u,X_0)$, $|u|\le h/2$, $|X_0|<1/16$, the entire closed descendant box including the two possible marks lies in $H^-$ and satisfies
$$
              |s-u|<\rho T/4,\qquad |X-X_0|<\lambda/4.
$$
This follows from (G2) and the grid errors. Use the preceding finite-family comparison at $w=u+\rho T$ for all such centers. These are a fixed finite set of dyadic fractions of $T$ relative to the extended slab and obey $h-w\ge T/32$. In particular the lag was chosen after $\rho,\lambda$.

## 2. A visible estimate for the height difference

Let $E_*$ be $E_{\rm full}$ including the extra auxiliary tests, of probability at least a positive constant by 247. On each prefix outside the descendant fresh sites require $E$ and positive conditional probability of $E_*$ with auxiliary data integrated out. Denote the event by $E_{c'}$. Almost surely $E_*$ implies all $E_{c'}$. On a visible prefix in $E_{c'}$ fix a passing completion.

Consider a reference path through the meeting or mark on any hidden filling giving the reference test. It stays in the common region through $s_1$. Take its last contact $p$ on or after the visit with $|s-u|\le\rho T$, $|X-X_0|\le\lambda$. Thus $p$ is at or before $w$. From $p$ through $h$ the actual portion uses only visible ordinary weights, since its start is uncharged and any displacement occurs by that start.

Suppose $p$ is before $w$. Its position is then within $1/W$ of a lateral boundary on the inside. Take an auxiliary optimizer from $p$ to the **actual station at $h$**. The latter belongs to the reward window within two by 247. This long optimizer has $e\ge-C_3$ and stays in $|X|\le D_0-1$. Its prefix to $w$ has $e\ge-2C_3$ by the first upper bound on the complementary piece ending at $h$. Its duration is at most $2\rho T$, so its diameter is below $\lambda/4$. Hence this prefix avoids the descendant box and is available in the actual array. After $w$ all of the rest of this optimizer is visible and inside the agreement box. It gives an actual trial of value at least $-C_3$ from $p$ to the specified station at $h$. Optimality now gives $e\ge-2C_3$ for the actual portion from $p$ to $w$, since its remaining piece also agrees with the auxiliary array. The actual portion through $w$ thus has diameter below $\lambda/4$ as well. If $p$ is at $w$ there is no comparison to make. In all cases the two reference paths at $w$ lie within $2\lambda$ of $X_0$. This uses no lower estimate at an arbitrary final station time.

Let $K_{\rm L}(x),K_{\rm R}(x)$ denote normalized centered continuations from $x$ at $w$ to the references, restricted to the shared box and to $|X|\le2$ at $h$. They are finite near $X_0$ by the long connections and feasibility through the remaining interval at interior velocity. The full auxiliary kernels from $w$ to $h$ agree with the restricted ones between the tested endpoints by confinement. Adding the offsets after $h$ and maximizing preserves the $\delta/256$ comparison. At the actual stations $x_{\rm L},x_{\rm R}$ at $w$ use the two maximizing inputs also for the opposite continuations. This gives
$$
 K_{\rm L}(x_{\rm R})-K_{\rm R}(x_{\rm R})
     \le m^\star\le K_{\rm L}(x_{\rm L})-K_{\rm R}(x_{\rm L}).
$$
Take the difference of the two continuations at the station nearest $X_0$ and project onto $[-2B,2B]$, calling the result $m_0(c')$. Use a bounded default if undefined. It is a common function of the visible weights. Each bound differs from the unprojected number by less than $2\delta/256$, whence
$$
             |m^\star-m_0(c')|<\delta/64                      \tag{SO3}
$$
on every hidden filling and option satisfying the reference test.

## 3. Exact density comparison

At each old report choose one qualifying ordinary witness. At a common visible prefix on $E_{c'}$ prescribe the suffix events separately for the two histories. In each use (IE6) of 247 with $m_0(c')+H'$ on the longer side from zero in its own bracket, at absolute value strictly between $\delta/8$ and $3\delta/8$. That side has length at least $\delta/2$. The resulting target interval for $H'$ has length $\delta/4$ in its allowed range. At large sizes the conditional suffix probability including $\mathcal S$ is at least $c_\delta>0$ for either history. It uses no hidden data.

On any hidden filling with the reference test, (SO3) places $m^\star+H'$ strictly in the bracket. The terminal winners must use the two prescribed sides by (IE5)–(IE6). They then have the meeting or displaced success in the descendant by the reference assertions in 247. Conversely (IE5) and the route restriction hold on **all** fillings. For an ordinary meeting in the descendant the two selected sides must be distinct, since a common side gives a common selected input strictly later. Ordinary order forces their assignment and the reference meeting. For displaced success the two terminals cannot share a winning side since the maximizing input sets there allow the same prefix. Reversed distinct sides would force an intersection strictly after the marked layer on going from the prescribed ordered marks to the two sides. This again permits a common prefix. The required assignment follows, and all possible ancestries for each side agree with those of the corresponding reference. These arguments apply to ties.

Let $\Pi_{c'}$ be product law on the shared visible prefix. Write $\mathfrak a_{c'}$ for the probability of the ordinary reference test on the fresh descendant and $\mathfrak b_{c'}$ for the sum and weighted area integral of the reference displaced tests over its sources. Take both zero off $E_{c'}$. They are common by alignment, the common ancestry comparisons and containment of both marks in the hidden set. Under the prescribed suffix events the preceding equivalence gives
$$
           a(\mathfrak h_j,y)=\mathfrak a_{c'},\qquad
           b(\mathfrak h_j,y)=\mathfrak b_{c'}
$$
on $E_{c'}$. These are exact integrals, with the unused ordinary values at the marks integrated out. In particular no truncation of the marks is involved. The refinement law at that cell factors into $\Pi_{c'}$ and the suffix product law. Write $\mathfrak x$ for the capped ratio of the two common integrals. Since $a(\mathfrak h_j)\le1$, the sum on the right of (SO1) before its constant is at least
$$
 c_\delta \sum_{c'}\int\mathfrak a_{c'}
          (|\mathfrak x-z_1|+|\mathfrak x-z_2|)\,d\Pi_{c'}
 \ \ge\ c_\delta |z_1-z_2|\sum_{c'}\int\mathfrak a_{c'}\,d\Pi_{c'} .
$$
In the last sum restore the hidden data and auxiliary randomness to the same full product draw. On $E_*$ all prefix requirements hold almost surely and the reference meeting is in exactly one descendant by (PM3) and the partition. The sum therefore exceeds a fixed positive lower bound. This proves (SO1). $\square$
