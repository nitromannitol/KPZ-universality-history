# Comparison paths on one side of a possible meeting

Assume (UM1) of [139](../139-one-moment/proof.md) on an open label interval for the full class of laws in [117](../117-limits/proof.md). Work on a compact subset, allowing a compact enlargement in that interval. We use (UM2) and (G2), with exponents $\alpha,\beta$ and $0<\xi<1/2$ respectively. For large integers $j$ and a label $d$ on the compact write
$$
 T_j=2^j,\quad W_j=W_{T_j}(d),\quad A_j=\sqrt{W_j},
 \quad R_j=W_j/T_j=m(d,1/A_j),\qquad V_j=T_j W_j .
$$
Here $V_j$ is volume. The subscript $j$ on these four spatial or volume quantities in this proof means a dyadic index. Write $v=v(d)$. At a vertex $O=(i_O,t_O)$ use the signed coordinate
$$
    y(t)=\sigma e(i(t_O+et)-i_O-vet),\qquad
                              e,\sigma\in\{1,-1\},\quad t\ge0 .
$$
Use arriving weights in the physical forward orientation even for $e=-1$. For this result the whole array is ordinary independent product. Its use on ordinary portions of other experiments only requires the tests described here on their corresponding parts of the array.

Choose an arbitrarily small fixed $\epsilon>0$ below $1/8$. Choose $0<\lambda<\epsilon$ sufficiently small, as specified below. Let $l\ge L$ be an integer, $D=2^l,\ S=D T_j$, and put
$$
 d_l=d-\sigma(1+D^{-\lambda/\beta})/A_j,\qquad
            q_l=\sigma(v(d_l)-v).
$$
There are positive constants $c_1,C_1,c_2$ such that
$$
          c_1 R_j\le q_l\le C_1 R_j,\qquad
              q_l-q_{l+1}\ge c_2 R_j D^{-\lambda}.        \tag{SX1}
$$
Indeed use (UM2) at a common enlarged radius $4/A_j$ with centers at the midpoints of the respective label intervals, comparing their lengths to that radius. The last bound uses the length $(1-2^{-\lambda/\beta})D^{-\lambda/\beta}/A_j$. Constants may depend on all fixed small parameters. Fix $0<a<\min(c_1,c_2)/100$ and set $u=a D^{1-\lambda}W_j$.

**Proposition 1.** At all large $j,L$, consider the requirement of a path on $[0,4S]$ with
$$
                |y(t)-q_l t-u|\le u/8                       \tag{SX2}
$$
throughout, leftmost maximizing between its endpoints among paths staying in $y\ge u/2$. Leftmost always uses physical station order. A failure implies at least one of the following alternatives.

* For some $P=2^qD$, $q\ge0$ an integer, there is a site on this time interval with
$$
       u/2\le y\le C P W_j,\qquad \omega>P^{1-\epsilon}A_j.
                                                              \tag{SX3}
$$
* For such a $P$ an event $E_{j,l,q}(O,e,\sigma)$ occurs, determined by the weights in the same region $u/2\le y\le C P W_j$ on the interval, with
$$
                    \mathbb P(E_{j,l,q})\le C\exp(-c P^\theta)
                                                              \tag{SX4}
$$
for some $c,\theta>0$.

In particular a very large weight close to $O$ in the transverse coordinate cannot supply (SX3). No hypothesis (VS1) or cutoff on the whole array is made.

## 1. A truncated estimate for connected sets

We first record a modification of [164 §§1–2](../164-grid-travel/proof.md). In coordinates at any allowed label at a single time scale $h$, write $w=W_h,F=\sqrt w$, with the label argument suppressed. Use the cells of 164, of duration $h$ and bin width $w$, on consecutive intervals, together with zero cells elsewhere. For any $0<\eta,\delta<1$, a sufficiently large fixed $H$ gives the following estimate for integer $m\ge1$. In each cell $b$ put
$$
         L_b=\sum_{z\in b}(\omega_z/F-H)^+
                              \mathbf1_{\{\omega_z/F\le m^{1-\delta}\}} .
$$
For a fixed root cell, the probability that some edge-connected set containing it of size at most $m$ has $\sum_b L_b>\eta m$ is at most $C\exp(-c m^\gamma)$ for some $\gamma>0$. All constants are uniform in the scale and the root.

In fact (PP1) of [145](../145-power-passage/proof.md) bounds the expected number of weights exceeding $HF$ in each cell by a constant. The probability of at least $k$ is at most $(C/k)^k$ by counting subsets. Outside probability $C\exp(-c m^{\delta/4})$ none of the $O(m^2)$ cells within distance $m$ of the root has more than $m^{\delta/4}$ such weights. Hence each $L_b$ under consideration is at most $m^{1-3\delta/4}$. Before this restriction, the $L_b$ are independent and their fourth moments are at most $e_H\to0$ by (GT5) or its proof. For $k\le m$ the probability of a set as above with at least $k$ cells with $L_b>z$ is at most
$$
                        (C(m/k)^2 e_H z^{-4})^k .
$$
This counts their first visits in a traversal of a tree of the set in at most $2m$ steps, using the bound on the sum of the absolute increments in the two coordinates, just as in (GT6).

Take $z_i=(\eta/4)2^i$, $i\ge0$, and $k_i=\lceil c_\delta m\,2^{-(1+\delta/4)i}\rceil$. Make $c_\delta>0$ small enough that $\sum_i 2 z_i c_\delta 2^{-(1+\delta/4)i}\le\eta/2$. A violation of the sum bound forces $k_i$ exceedances for some $i$. At every possible such $i$ under the count restriction,
$z_i<m^{1-3\delta/4}$ and $k_i\ge c_{\eta,\delta}m^{\delta/2}$. The preceding probability bound has base at most $1/2$ by choosing $H$ sufficiently large. Summing over the $O_{\eta}(1+\log m)$ possibilities proves the estimate. We used the independent bound on this deterministic range of $i$ without conditioning on the count restriction.

## 2. Tilted trials

At $d_l$ the time corresponding to height $A_j$ is comparable to $T_j$ by (UM2) as for [192, (NA4)](../192-near-age-arms/proof.md). Write $w_*=W_{4S}(d_l), F_*=\sqrt{w_*}$. Then $w_*\le C D^{1-\xi}W_j$ by (G2), so $u/w_*\ge c D^{\xi-\lambda}$. Choose $\lambda<\xi/4$. Along the line of (SX2), take parallel translates at offsets between $-u/64$ and $u/64$ in $y$, spaced by $(2B_*+4)w_*$, with $B_*$ as in [146, (CL1)](../146-confined-lower/proof.md). Choose the nearest station at either end of each translate. Test for a path between the pair in the tube of radius $B_*w_*$ around it with score centered at $d_l$ at least $-C_*F_*$. In forward time these are characteristic lines of velocity $v(d_l)$, for both signs of $e$. By (CL1) and a sufficiently large fixed $C_*$, each test has probability at least $1/2$. They are independent, using disjoint tubes lying in $u/2\le y\le C D W_j$. Assign failure of all trials to $E_{j,l,0}$ with probability at most $C\exp(-c D^{\xi-\lambda})$.

Take a successful pair and a leftmost maximizer with the half-space restriction between the same sites. If (SX2) fails for this path, let $B$ be the diameter of $y(t)-q_l t$ along it. Then $B\ge u/16$ for large $L$. Choose $P=D$ if $B<2D W_j$ and otherwise $P=2^qD$ with $P W_j\le B<2 P W_j$. In both cases
$$
        B\ge (a/16) P D^{-\lambda}W_j,\qquad
                 u/2\le y(t)\le C P W_j.                   \tag{SX5}
$$
The location bound uses (SX1) and the endpoints. Define the remaining event for $E_{j,l,q}$ by the existence of a path on the full interval satisfying (SX5), of centered score at least $-C_*F_*$ and with every charged weight at most $P^{1-\epsilon}A_j$. This is a test of the stated region only. If a path of (SX5) and this score has a larger charged weight then (SX3) holds.

## 3. Excluding an excursion without a large weight

Fix $z=\epsilon/8$ and require $\lambda<z\xi/4$. Use at $d_l$ the short scale $h=2^{j+\lfloor zl\rfloor}$, $w=W_h(d_l), F=\sqrt w$, so $n=4S/h$ is integral. We have
$$
 n\le C D^{1-z},\quad
 c D^{z\xi} W_j\le w\le C D^{z(1-\xi)}W_j,\quad
                     M=P D^{-\lambda}W_j/w .
$$
Consequently $M/n\ge c D^{z\xi-\lambda}$, $M\ge cP^{1-z-\lambda}$ and $M F/F_*\to\infty$ uniformly as $L\to\infty$. The last claim follows already from $F\ge c A_j$ and $F_*\le C D^{(1-\xi)/2}A_j$. For $\delta=\epsilon/4$ we also have
$$
               P^{1-\epsilon}A_j/F\le M^{1-\delta}
$$
for large $L$.

Split any path under test into the $n$ pieces in physical forward order. Write $d_i$ for their diameters in units $w$ at the tilted velocity and $B'=\sum_i d_i\ge B/w\ge(a/16)M$. Use the root at its initial bin on the first interval in these same coordinates. The cells visited in each interval, filling in the bins between the extremes and including both endpoints, form a connected set over the $n$ intervals containing the root and of size at most $2n+B'$. There are at most $C(1+P)$ possible roots by (SX5) and the bound on the tilt. Take the first dyadic integer $m\ge\max(M,2n+B')$. Then $m\le C_a B'$ for large $L$. Apply §1 at all these roots and dyadic sizes $m\ge M$, with $\eta$ so small that $\eta C_a<c_0/4$, where $c_0$ is the fixed diameter coefficient in (GT4) of 164, independent of the cutoff parameter. For all the paths being tested, the sum of the positive excesses over $H$ in $F$ units along the paths is at most $c_0 B'/4$, apart from an error bounded by $C\exp(-c P^{\theta_1})$. Indeed the size cutoff in §1 retains all their counted excesses.

By (GT4) at parameter $H$, on each interval and each possible starting bin the centered score divided by $F$ plus $c_0 d_i$ is at most the variable $U_b$ there plus the sum of those excesses for the piece. There are at most $C n(1+P)$ interval and bin choices, by the location and tilt bounds. Require all these $U_b$ to be at most $c_0 a M/(64 n)$. Since $M/n\ge c(P/D)D^{z\xi-\lambda}\ge cP^{z\xi-\lambda}$, this fails with probability at most $C\exp(-cP^{\theta_2})$. Thus the score in $F$ units on any tested path is at most
$$
                     -c_0 B'+c_0 B'/4+c_0 a M/64
                            \le -c_0 a M/32 ,
$$
contradicting the required lower bound at large $L$. These estimates under the product law may use sites outside (SX5) in their proofs. The event being estimated was defined entirely inside that region. This proves (SX4) and Proposition 1.

## 4. Propagation from one time origin

Suppose a path from $O$ on $[0,4\cdot2^{j+l_*}]$ is leftmost maximizing on all its subintervals, with $l_*\ge L$. Suppose the tests (SX2) pass for $L\le l\le l_*$ with this $j,e,\sigma$. If
$$
            y(4\cdot 2^{j+l_*})\le c_1 R_j(4\cdot 2^{j+l_*}),
$$
then
$$
               y(t)\le C 2^L W_j\quad(0\le t\le2\cdot2^{j+L}).
                                                              \tag{SX6}
$$
Indeed for each $l$ the original path starts strictly below the comparison in $y$. If it ever lies strictly above it, it must stay strictly above until $4S$. Otherwise there are meetings on the two sides of an excursion strictly above, by the absence of crossings without meetings. Between these meetings the original path satisfies the half-space restriction, so is leftmost maximizing with this restriction. The tested path has the same property by splicing. This contradicts the excursion, regardless of the order in the signed coordinate.

The upper boundary of (SX2) for $l+1$ at $4S$ lies strictly below its lower boundary for $l$, since $4S(q_l-q_{l+1})\ge4 c_2D^{1-\lambda}W_j$ and the next intercept is at most $2u$. Hence going strictly above any comparison forces this also at the end of the last interval, impossible by the endpoint condition. At $l=L$ the upper boundary gives (SX6) by (SX1). This proof uses no mesh over the unknown intercept of the original path. $\square$
