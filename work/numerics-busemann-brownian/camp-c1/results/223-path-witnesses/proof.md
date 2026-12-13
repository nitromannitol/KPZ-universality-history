# Large weights carried by individual paths and the cost of their scale intervals

Use **(UM1)** and the other hypotheses and notation of [216](../216-side-comparisons/proof.md) on an open set of labels, with estimates uniform on a compact as there. Thus $T_j=2^j$, $A_j^2=W_j$, $R_j=W_j/T_j=m(d,1/A_j)$, $V_j=T_j W_j$. Write $y=i-vt$ with $v=v(d)$. Fix a sufficiently small $\epsilon>0$ and then $\lambda$ as in 216. Let $D_0=2^L$ with $L$ large. Fix a reference $(t_0,y_0)$ in time and transverse position and consider origins $O$ in
$$
            |t_O-t_0|\le T_m,\qquad |y_O-y_0|\le W_m
$$
for a large integer $m$. For $j\ge m$ and a site $z$ call it a witness at $j$ if for some dyadic $P\ge D_0$,
$$
 \max\left(\frac{|y_z-y_0|}{W_j},\frac{|t_z-t_0|}{T_j}\right)
                    \le C_* P,\qquad
                  \omega_z> c_* P^{1-\epsilon}A_j .             \tag{PW1}
$$
The constants $C_*\ge1$, $0<c_*\le1$ are fixed, independent of $L$. We take the first sufficiently large depending on 216 and allow any fixed enlargements. Say a witness is central when (PW1) holds at $P=D_0$. Allowing even the center itself in this definition is intentional.

## 1. Comparison using only witnesses on the path

**Proposition 1.** There is a constant $C_1$ independent of $L$ with the following property. For each $j\in[m,n)$ there is an exceptional event $E_j$ in ordinary product weights such that for every $\eta,K>0$, taking $L$ sufficiently large gives
$$
        \mathbb P\{\#\{j:E_j\}\ge\eta(n-m)\}\le C\,2^{-K(n-m)}
                                  \qquad (n>m).               \tag{PW2}
$$
Outside $E_j$, every leftmost geodesic from $O$ towards a later terminal in condition 2 of (VC4) in [217](../217-volume-count/proof.md), **with no witness at $j$ strictly after $O$ on this path**, satisfies
$$
             |y-y_0|\le C_1 D_0 W_j
          \quad\text{through time }t_O+2D_0T_j                 \tag{PW3}
$$
within its interval. The assertion also holds for an infinite leftmost geodesic of limiting velocity $v$. Here the finite condition is duration $u'\ge10T_j$ and $|y_{\rm end}-y_0|\le (c_1/2)R_j u'$, with $c_1$ the lower speed constant in (SX1) of 216. Use the same requirement of leftmost choices on subintervals as in 217. One can also use the reversed orientation of 216 with the corresponding times.

**Proof.** Use the reference vertex $O_e$ of 217 two $T_m$ units earlier in the travel direction and fix a sign and $l\ge L$ as there. Write $D=2^l$, $S=D T_j$ and $Y$ for the signed coordinate of 216 relative to this vertex. We test a comparison as in (SX2) restricted to $Y\ge u/2$, $u=a D^{1-\lambda}W_j$. Modify the environment on this half-strip during the $4S$ steps by capping each weight there at
$$
       A_j\Big(\max\{D,Y/(C_2 W_j)\}\Big)^{1-\epsilon}.
                                                               \tag{PW4}
$$
Take $C_2$ at least the constant in the upper bound on $Y$ in (SX5), also covering the trial tubes. The cap is at least $D^{1-\epsilon}A_j$. In any range $u/2\le Y\le C_2 P W_j$ with $P\ge D$ it is at most $P^{1-\epsilon}A_j$. A site changed by this cap is a witness. Indeed take $P$ the next dyadic number up from the maximum in (PW4), using $C_*$ sufficiently large and $c_*\le1/2$. This includes the possible reference shift. For the application with larger $c_*$ one can instead take the dyadic number rounded **down**, and $C_*$ at least $2C_2+10$. We use this latter convention henceforth.

In the capped environment the path test (SX2) fails only on events as in (SX4), without needing (SX3). Here are the details. At the tilted label of [216 §2](../216-side-comparisons/proof.md) use the same disjoint trial tubes. The lower test in each tube still succeeds with probability at least $1/3$ at large $L$. Indeed one can use the original trial and exclude changes within its tube at cost
$$
       C D^2 T_j W_j\,\mathbb P(\omega>D^{1-\epsilon}A_j)
                   \le C D^{2-(1-\epsilon)(4+\alpha)}=o(1)
$$
by (PP1) in [145](../145-power-passage/proof.md), decreasing $\alpha>0$ if necessary. Here the tilted width at $4S$ is at most $C D^{1-\xi}W_j$ by (G2) as in 216. There are at least $cD^{\xi-\lambda}$ disjoint tubes. The event that all fail uses just those tubes.

For the other error at each $P=2^qD$ use existence of a path as in (SX5) in that specified strip with the lower score of [216 §2](../216-side-comparisons/proof.md), in the capped array. In the argument of §3 there the bound (GT4) of [164](../164-grid-travel/proof.md) works with the original $U_b$ and the sum of excesses of the **capped** weights. Indeed the original bound was obtained using the number of successive strict crossings and overshoot on their final step. The maximal number using capped weights cannot exceed the number in the original array, by the same ordered strict crossing witnesses or by taking first crossings in the original array. Equivalently, for a fixed path in original weights, stopping at its first crossings bounds the score by $U_b$ plus the sum of positive excesses. Subtract the actual reductions and use
$$
                  (x-H)^+-(x-x')\le(x'-H)^+\qquad(x'\le x)
$$
for the weight divided by the short height scale. In the visited strip each capped weight is at most $P^{1-\epsilon}A_j$. In the connected-set estimate of 216 §1 one may replace the summand there by
$$
            \big(\min(\omega_z/F,M_*^{1-\delta})-H\big)^+
$$
at each tested dyadic size $M_*$, with $F,\delta$ as there. This only counts sites above $HF$, keeps the fourth-moment bound, and each summand is at most $M_*^{1-\delta}$. Thus the proof by traversal and the count restriction is identical. For the size chosen in 216 §3, $P^{1-\epsilon} A_j/F\le M_*^{1-\delta}$. The resulting upper score contradiction and the probability $C\exp(-cP^\theta)$ follow exactly from those estimates. The event is defined by the capped path test itself in the specified strip, regardless of which other variables enter its probability bound.

Take $E_j$ to be the union of these errors over both signs and $l,q$, including the tube errors with $q=0$. The spatial supports are in
$$
     c2^{(1-\lambda)l}W_j\le |y-y_0|\le C2^{l+q}W_j .
$$
For each $l,q$ they are disjoint in each residue class of $j$ modulo $\lceil C(l+q+1)\rceil$ by (G2). Thus (VC9) of 217 applies with these same bounds and proves (PW2).

Finally suppose no witness strictly after $O$ lies on the path in question, in forward time. Wherever it is compared with a capped path its weights after $O$ are unchanged. Between two meetings in that half-space enclosing a strict excursion above the comparison, the segment is still leftmost maximizing for the capped weights with the restriction. Indeed it is feasible, its score is unchanged relative to its competitors except for possible decreases in their scores, and the common endpoints can be omitted. The restricted comparison has the same leftmost property on the segment by splicing. Thus such a returning excursion is impossible. This argument uses each capped array separately. There is no comparison of scores across the different caps. The start is strictly below every comparison in the signed order. The strict ordering of consecutive tubes at $4S$ in 216 §4 propagates an excursion until contradicted by the endpoint condition as in 217. Both signs at $l=L$ give (PW3) since the shifted origin costs at most $4T_m$ time units. For the reverse direction use the absence of witnesses strictly before $O$ and the same endpoint observation. $\square$

## 2. Two interval costs

Put $s_j=\log_2(V_{j+1}/V_j)$, so $1\le s_j\le2$. For each site $z$ let $B_z$ be the sum of the $s_j$ on the integer hull of **all** its witness levels in $[m,n)$. Here the hull includes both extreme indices, and the cost is zero for no witnesses. Define $A_z'$ in the same way for central witnesses only. Both variables depend on just $\omega_z$ and the deterministic data. In these definitions a site may be tested even if it is off all selected paths.

**Proposition 2.** There is $\gamma>0$ such that for any $\delta>0$ with $\delta<1$, and $\kappa>0$, at sufficiently large $L$,
$$
 \log_2\mathbb E\,2^{\sum_z
            \max\{(1-\delta) A_z',\ (1+\gamma)B_z/2\}}
                      \le \kappa(n-m).                        \tag{PW5}
$$
This holds also if only specified subsets of the sites may be used in the two terms. In particular the choice of one of the two roles at a site can be made after observing the field. This does not permit adding both costs at that site.

Take $m\le a\le b<n$ and $U=W_b/W_a$, $V=V_b/V_a=U^2 R_a/R_b$. By (UM2) of [139](../139-one-moment/proof.md),
$$
                       V\ge c U^{2+\alpha/2}                 \tag{PW6}
$$
for some $\alpha>0$, which we can take small enough for (PP1) as well. The signs of the two powers are important since the spread decreases with the tilt radius. The number of possible sites satisfying (PW1) at $a$ for a specified $P$ before the weight test is at most $C P^2 V_a$. The probability of being a witness at both $a,b$ with this $P$ at $a$ is at most
$$
   C V_b^{-1}
       \left(\max\{ P^{1-\epsilon}/\sqrt U,D_0^{1-\epsilon}\}
           \right)^{-(4+\alpha)}                              \tag{PW7}
$$
by the height conditions, (PP1) at $b$, and large $L$. For central witnesses only at both indices the expected count is therefore at most $C D_0^{-c}/V$, by taking $P=D_0$. For all witnesses use all dyadic $P\ge D_0$. Sum up to $P_0=D_0 U^{1/(2(1-\epsilon))}$ using $D_0^{1-\epsilon}$, and above it using $P^{1-\epsilon}/\sqrt U$. Since $(1-\epsilon)(4+\alpha)>2$, the total expected count is at most
$$
           C D_0^{2-(1-\epsilon)(4+\alpha)}
                              U^{1/(1-\epsilon)}/V
                  \le C D_0^{-c}\,V^{-(1+2\gamma)/2}.         \tag{PW8}
$$
For the last bound take $\epsilon$ sufficiently small from the start that $1/(1-\epsilon)<1+\alpha/4$, and then $\gamma>0$ sufficiently small, using (PW6). The choices are consistent with 216. Neither the location of a maximum weight along a path nor the division into earlier and later sites is used here.

For extreme affected indices $a,b$ the hull has weight $\log_2(V_{b+1}/V_a)\le 2+\log_2 V$. For each of the two powers in (PW5), sum the expectation of two to that power minus one over sites, using the two expected counts at all pairs of possible extremes. The resulting sums are bounded by
$$
         C D_0^{-c}\sum_{m\le a\le b<n}
                       (V^{-\delta}+V^{-\gamma/2})
                    \le C_{\delta,\gamma}D_0^{-c}(n-m),
$$
since $V\ge 2^{b-a}$. The maximum contributes at most the sum of the two bounds. Independence across sites, $\log(1+x)\le x$ and monotone convergence over finite site sets prove (PW5).

In particular, at a meeting $O$ consider levels lost either to a central witness at or before $O$, or to witnesses on **each** of two disjoint outgoing paths strictly after $O$. The former indices have total $s_j$ at most $\sum_{t_z\le t_O}A_z'$, the latter at most $\frac12\sum_{t_z>t_O} B_z$. The two witnesses at a latter index are distinct. The estimate (PW5) can therefore be used with the earlier loss charged at rate $1-\delta$ and the latter loss at $1+\gamma$, simultaneously for all such origins in the reference cell and choices of paths. In particular one later site causing failures at several radii need only be charged once. To pay strictly more than the entire log volume of a band of losses of the earlier kind one still needs a further estimate. $\square$
