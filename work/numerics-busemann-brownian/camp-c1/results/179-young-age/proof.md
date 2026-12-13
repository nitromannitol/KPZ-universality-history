# Successful sources younger than the characteristic time

Use the real weight assumptions of [117](../117-limits/proof.md), and **assume (UM1)** of [139](../139-one-moment/proof.md) on an open set of slopes as in [178](../178-future-density/proof.md). Write $W_T=A_T^2$ for (G1) in [96](../96-geometry/proof.md), $q_k^{<T}=\nu_k\{\tau<T\}$ for the measure of the recent successful sources. Constants are locally uniform in the given open set.

**Theorem.** For $T,k\ge1$ integers and some $\eta>0$,
$$
               q_k^{<T}\le C\log(2+k)(W_T/k)^\eta .        \tag{YA1}
$$
Consequently the early exception in (N2) of [107](../107-age/proof.md) is bounded by a negative power of $n$ in both measures. The estimate includes zero slope.

The comparison uses two *independent* continuations with the same stationary input. We first give the localization of the ordinary motion needed for this and for the opposite age tail.

## 1. Confinement on the ordered translation

For an output $j$ at time zero take the stationary profile $H$ on the time $-m$ cut and the ordered translation $\gamma$ of its entries to $H_{i+1}$, as in (FDen3) of 178. In station and time coordinates let the strip be
$$
                    |i-vt-j|\le L W_m,\qquad -m\le t\le0 .
$$
For $m\ge1$ and $L\ge1$, except with probability $C L^{-c}$ every optimizing path into $j$ from every input on $\gamma$ stays in this strip. The same holds with $\gamma$ starting at any fixed translate $(H_{i+r})_i$ and ending at the next one. The assertion for translates is separate for each $r$.

To prove it take $r=0$ by stationarity modulo a constant, put $A=A_m$, $W=W_m$, and let $o$ be an input station nearest $j-vm$. Use the ordinary centered kernel with the plane $d\,\Delta i+b(d)\Delta t$ subtracted. For every input $h$ on the motion,
$$
 h_o-H_o\ge-|H_{o+1}-H_o|,\qquad
 h_i-H_o-d(i-o)\le \max_{u=i,i+1}|H_u-H_o-d(u-o)|+|d|.
$$
Let $D$ denote the transverse diameter of a candidate path in units $W$. By [145, (PP2)](../145-power-passage/proof.md) its centered score divided by $A$ is at most $U-\kappa D$ with $U$ of bounded third norm, simultaneously over such paths. The centered score from $o$ divided by $A$ is at least $-V$ for some $V$ with bounded third norm by [146, (CL8)](../146-confined-lower/proof.md), with bounded durations covered by a rounded path. At the input,
$$
         \sup_u\left(\frac{|H_u-H_o-d(u-o)|}{A}
                        -\frac{\kappa|u-o|}{2W}\right)
$$
has bounded second norm by [160, (FM2)](../160-four-plus/proof.md). Indeed at threshold $u_0\ge1$, use radius $u_0 W$ and then the successive doubled radii for a tail $C u_0^{-p/2}$ with $p>4$. Since $|i-o|\le WD+1$ at the path start, comparison with the path from $o$ gives a common upper bound on $D$ of bounded second norm, using also the one-edge moment in 117. This proves the claim. The motion may always be taken on a larger finite set by filling in the unused coordinates. There are finitely many candidates and moves in a dependence cone. For each fixed path and move, existence of a moving value giving optimality is measurable by minimizing the continuous gap on the closed unit interval of interpolation fractions.

## 2. Independent continuations on a common profile

For fixed $m$ use $\Phi_j$ for the ordinary continuation, and define the conditional mean profile
$$
           U_j(H)=\mathbb E_{\rm later}\Phi_j(H),\qquad
              V_m^*(l)=\operatorname{Var}(U_l(H)-U_0(H)).
$$
In this notation $V(l)=\operatorname{Var}(H_l-H_0)$ as in 117. Given the fixed slopes, $U_j$ is covariant in the station, so $U_j((H_{i+1})_i)=U_{j+1}(H)$ with the same pin, and its differences are stationary with means $ld$ at distance $l$. For each $l\ge1$,
$$
           0\le V(l)-V_m^*(l)\le C W_m,\qquad V_m^*(0)=0 .
 \tag{YA2}
$$
In fact ordinary output differences have the stationary law. The difference on the left is the expected conditional variance of $\Phi_l-\Phi_0$ given $H$. For each output $j$, subtract $H_o+d(j-o)+m b(d)$ with the nearest $o$ in §1. This leaves a variable of second norm at most $C A_m$ by (CM1) of [161](../161-conditional-motion/proof.md) or the same score estimates as in §1. This also works at any order $q$ sufficiently close to two from above, uniformly for $m\ge1$.

For $T\le m<2T$ and separation $l$ with $l\ge C_0 W_T$, let $F,G$ correspond to terminals $0,l$ in the **same** continuation and let $F',G'$ use independent continuations, still with a common input. Couple them by retaining the original weights in the two disjoint strips of radius $l/8$ about the respective characteristic lines, in each independent copy only for its own terminal. Refill the two complements independently. Each pair of corresponding maps agrees on the entire ordered motion except with probability at most $C(W_T/l)^c$ by §1 applied to both, since $W_m\asymp W_T$. Likewise for any separate translate. The bound (FDen5) of 178 holds also for the independent continuations. The variation and shift estimates use only the separate laws. For $\|G'_0-F'_0-ld\|_q$ use the same subtraction as for (YA2) at two outputs, and (FM2) on the two input stations a distance $l$ apart, decreasing $q$ if necessary. We have $A_m\le C\sqrt l$. Thus (FDen7) gives
$$
 \frac1T\sum_{T\le m<2T}
       \left|q_l^{\ge m}-\mathbb E\mathcal B(F',G')\right|
                      \le C\log(2+l)(W_T/l)^{c'} .         \tag{YA3}
$$
All expectations here use the indicated duration. A subscript on a list or map denotes the amount of input translation as in 178.

## 3. The integral for the two independent copies

On the confinement event for $F',G'$ on $\gamma$, the two active input intervals are disjoint and ordered. More precisely, at each instant all winners use their respective intervals. Thus the two maxima on this motion are unchanged on restricting the two input lists to these intervals. Whenever $G'$ moves, $F'$ has already reached its final value. Hence
$$
       \int_\gamma F'\,dG'=F'_1(G'_1-G'_0)
$$
on that event. The absolute error everywhere is at most $V_{F'}V_{G'}$ in the variation notation of 178. By (FDen5) and Hölder the average of its expectation over the indicated $m$ is at most $C(W_T/l)^{c''}$ for some $c''>0$.

We compute the resulting expectation for fixed $m$. Take $H$ pinned at $0$ for this calculation and use the same pin even on translated inputs. The integral of $G'\,dG'$ equals $((G'_1)^2-(G'_0)^2)/2$. In expectation this is $\mathbb E[U_{l+1}^2-U_l^2]/2$, since the expected conditional variances at the two sites agree by stationarity of the input differences and common-constant equivariance. Independence of the two continuations given $H$ gives
$$
        \mathbb E[F'_1(G'_1-G'_0)]
                        =\mathbb E[U_1(U_{l+1}-U_l)].
$$
Consequently, with error bounded in average absolute value as above, $\mathbb E\mathcal B(F',G')$ equals
$$
 \begin{split}
    &\tfrac12\mathbb E[(U_{l+1}-U_1)^2-(U_l-U_1)^2]-d^2 l\\
    &\hspace{16mm}=\tfrac12\big(V_m^*(l)-V_m^*(l-1)-d^2\big).
 \end{split}                                                \tag{YA4}
$$
Finite second moments at each fixed size suffice for this computation. We have used conditional means **after** replacing the integral by its endpoint expression. There is no assumption of independence for the increments of the ordinary profile.

## 4. Summation in the separation

Put $D_m(l)=V(l)-V_m^*(l)$. By (U2) of 117, (YA3) and (YA4), with $\epsilon_l=C\log(2+l)(W_T/l)^\eta$ for some $\eta>0$,
$$
      \frac1T\sum_{T\le m<2T}
       |q_l^{<m}-\tfrac12(D_m(l)-D_m(l-1))|
                                  \le\epsilon_l .           \tag{YA5}
$$
Here the younger mass is exactly $q_l-q_l^{\ge m}$. For $k\ge2 C_0 W_T$ sum (YA5) over $\lceil k/2\rceil\le l\le k$. The differences telescope to at most $C W_T$ by (YA2) and (G2). On the other hand
$$
                      q_l^{<m}\ge (l/k)q_k^{<T}
$$
for every summand, by age monotonicity and (U5) of 117 since $N_k(r,t)/k$ is nonincreasing in $k$ for fixed interval lengths $r,t$. We obtain (YA1), decreasing $\eta$ below one if necessary. When $k<2C_0 W_T$, simply use $q_k\le C$ by (U2), monotonicity of $q_k/k$ and (UM1), which gives $V(k)\le C k$.

Finally for $n\le k\le n^2$, $W_{t_*}=k$, and fixed sufficiently small $\chi>0$, take $T=\lceil t_* n^{-\chi/4}\rceil$. Then $W_T/k\le C n^{-\xi\chi/4}$ by (G2), and (YA1) gives a negative power for the displaced measure. For the ordinary meeting use (CM3) of 161. $\square$
