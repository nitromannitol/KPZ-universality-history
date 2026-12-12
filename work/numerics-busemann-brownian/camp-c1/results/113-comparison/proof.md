# Power comparison for bounded weights at nonzero difference labels

Let the i.i.d. law be bounded, nonconstant, with essential supremum mass below $p_c$. All constants in the result can be chosen uniformly on each compact subset of $d\in\mathbb R\setminus\{0\}$. Use the Busemann law of [93](../93-bounded/proof.md) at the label $p$ with $p-q(p)=d$, and the profile $H$ and measure $\mathcal D_{ij}$ on displaced profiles $Q$ from [94](../94-rectangles/proof.md). By [95](../95-doubling/proof.md) the contact is a singleton with velocity $v$.

**Theorem 1.** There exists a finite $\delta(d)\ge0$ and there are $C<\infty$, $0<\alpha<1/2$ such that for all $i<j$, $k=j-i$, real $a_0$, finite coefficient lists with $\sum c_l=0$, $\sum |c_l|\le k^{-1/2}$, and real functions $F$ bounded by one with Lipschitz constant at most one,
$$
 \left|\mathcal D_{ij}\left(F\left(a_0+\sum_l c_lQ_l\right)\right)
       -\delta(d)\mathbb E F\left(a_0+\sum_l c_lH_l\right)\right|
                      \le C k^{-\alpha}. \tag{C4}
$$

This is the comparison of [92, §13](../92-full/tex/criterion.tex) for these laws and labels. We use the martingale argument of [92, §30](../92-full/tex/martingale.tex) with an exponent sufficiently close to one, since here the power in the displaced loss estimate may be arbitrarily small compared with the exponent in its density bound.

## 1. Selecting the observations

First take $n\le k\le n^2$ and sites $0,k$. Fix $N=\lfloor\log_2 n\rfloor$, use the growth exponent $\xi$ of [96](../96-geometry/proof.md) and take $0<\gamma<\min(1/4,\xi/4)$. Use the step $L$ in dyadic exponent from [108](../108-slacks/proof.md), the same for both bands below, and one fixed residue class. In decreasing order take every exponent in that class in
$$
 [\gamma N/4,9\gamma N/20]\quad\text{and}\quad
 [\zeta N,9\zeta N/5],\qquad 0<\zeta<\gamma/16. \tag{C5}
$$
Call these the principal and fine bands, respectively. Use indices $r=0,\ldots,J$ on the principal band, then consecutive indices for the fine band. For exponent $m_r$ put $T_r=2^{m_r}$, $W_r=W_{T_r}$, $A_r=A_{T_r}$ in (G1). The two band lengths are bounded above and below by fixed positive multiples of $N$, for the first independently of $\zeta$. In particular $J\ge c_J\log n$ using the natural logarithm.

Choose $v_n$ nearest $v$ among the multiples of $16/T_J$, with a fixed convention on ties. Use the cells of [92, §22](../92-full/tex/reports.tex) with the present scales,
$$
          (t,j-v_n t),\qquad T_r/8,\quad
                    2^{\lfloor\log_2 W_r\rfloor}/64
$$
for coordinates and cell lengths, with grid origin zero on both and half-open cells. The shear error $|v_n-v|T_r/W_r$ is at most $C2^{-\gamma N/40}$ for every level, since $W_r\ge c\sqrt{T_r}$. On the principal band the centers are at integer stations and times by divisibility. Round only the station of a fine center for defining its box. The boxes $\mathcal B_c$ in [109](../109-brackets/proof.md) have fixed radii in each band, large enough as specified there and in [112](../112-overlap/proof.md). In particular choose the principal radius independently of $\zeta$. They are nested by the cell bounds and the factor eight in the scale ratios, also at the jump between bands since that ratio tends to infinity. Translation by the difference of any two principal centers of the same level identifies the boxes and all the principal descendants with their boxes, since both grid coordinates of the difference are multiples of all respective finer cell lengths. This is the alignment required in (O1).

Use all level-zero cells meeting
$$
 n/4\le -t\le n^{K_0},\qquad |j|\le n^{K_0+1}
$$
for a sufficiently large fixed $K_0>6$, and all their descendants. Retain all centers within each such cell, with no trimming at its edges. Use the ordinary law $\mathbb P$ and the displaced measure $\nu$ restricted to these cells, giving a flag with full data in ordinary outcomes outside them. Thus $\mathbb P$ is a probability measure, and
$$
 \mathbb P\{\text{flag}\}+
        \big(q_k-\nu(1)\big)\le C n^{-10},\qquad
              q_k=\mathcal D_{0k}(1)\le C \tag{C6}
$$
by (AR3) and its age estimate, (G5), the minimum age $k-1$ and the terminal cones. The stationary profile pinned at time $-\lceil n^{K_0+4}\rceil$ and subsequent weights through time zero suffice, including to detect an absent meeting during that interval. Use the unbinned reports $h_r$ in [110](../110-tests/proof.md), with these aligned cells. They include the pinned input and exterior and give an increasing filtration $\mathcal H_r$. As in (U1), at each level write $a(h_r),b(h_r)$ for the full densities with respect to cell count and the common exterior law. We have
$$
                    0\le a(h_r)\le1,\qquad
                    0\le b(h_r)\le C T_r^2 \tag{C7}
$$
off the flag by the number of sources in a cell, the bounded area integral (AR1), and $W_r\le C T_r$. The refinement laws at a coarser report with positive $a$ are as in (O1) for the ordinary experiments.

## 2. Frequency on the two bands

Fix the principal choices first. Use [111, Theorem 1](../111-frequency/proof.md) on the full progression there with lower exponent $\gamma/8$ in place of its $\zeta$ and the same residue class. For sufficiently small upper exclusion parameter $\chi$ the progression includes all principal exponents by (N1). Its time cells at those levels agree with ours, even though its spatial shear is exact. The selected paths, center time and top cut, hence the actual gap $g_r$, are unchanged. By (F1) for a sufficiently small loss in units of $N$, there is a fixed $\delta_0>0$ such that except with probability at most $C n^{-\eta_0}$ for some $\eta_0>0$ the ordinary gaps on the principal band satisfy
$$
                          g_r\ge \delta_0 A_r
$$
with at most $J/16$ failures. This uses the unconditional conclusion off the power exception including the omitted cells of 111. The initial profile and levels used to make this inference may be realized from the same stationary field. The center and the paths involved are unchanged at any later initial cut preceding the center because the input heights then agree up to an additive constant.

Also impose the passing tests of 109 on the aligned principal cells with loss at most $J/16$ and any fixed large power for the exceptions inside the age range. This is permitted by [104](../104-reports/proof.md) as (C5) lies within (E1), using the location, regularity and strip tests there. The whole cells at the endpoints of the allowed ages change their range by $O(T_0)=o(n)$. On actual experiments the lower age is at least $k-1$, the upper bound can be enlarged to $2n^{K_0}$, and (C6) handles the excluded cells. The same tests apply with the principal constants in 112, including the stated lower requirement on $D$. A principal report is good when it qualifies as in 112 with $\delta=\delta_0$, off the flag. This is measurable at the report by the positive conditional density definition in 109. A passing realization with the required gap gives a good report almost surely. Fix a lag $l$ as in (O1).

In two independent ordinary experiments at lengths $k_1,k_2\in[n,n^2]$ and the same $d$, let $\mathcal R_r$ be the event that both principal reports at $r$ are good. Use the joint filtration $\mathcal F_r$ of the reports. Adding the losses and the bounded number of end levels gives, decreasing $\eta_0$ if necessary,
$$
            \mathbb P\left\{\sum_{r=0}^{J-l}{\bf1}_{\mathcal R_r}<J/2\right\}
                           \le C n^{-\eta_0}. \tag{C8}
$$
The lag, exponent and comparison constant are independent of $\zeta$.

For each fixed sufficiently small $\zeta$ apply 111 again with lower exponent $\zeta/2$, so (N3) contains the fine levels, taking its loss allowance less than one quarter of their number when expressed in levels. Take its cap coefficient $a_*>0$ sufficiently small that $2a_*/\log 2<\zeta/2$ and
$$
                   e^{-a_*N}\ge T_r^{-\lambda_0}
$$
throughout this band, with $\lambda_0$ from (R1). The first conclusion of 111, now for the displaced measure, gives $g_r>A_r e^{-a_*N}$ on at least three quarters of the fine levels, except for mass at most $C n^{-\eta_f}$ for some $\eta_f>0$. Use 109 also on this aligned band with loss less than a quarter as above. At any level in the intersection of these two sets of passing levels, by (R1) with $\epsilon=1/2$ we get
$$
                 a(h_r)\ge c_f e^{-2a_*N}\ge n^{-\zeta}
$$
for large $n$. We do not compare the spatial cells used in 111 with the aligned ones. Here too only the actual gap on the common time grid is transferred. All fine constants and $\eta_f$ may depend on $\zeta$, and $\eta_f$ may be decreased to include both exceptions.

## 3. A martingale from a restriction of the displaced measure

Use the first fine report satisfying $a(h_r)\ge n^{-\zeta}$ as a stopping rule, never stopping on flags. Retain the part $\nu'$ of $\nu$ where this rule stops. We have
$$
       0\le\nu'\le\nu,\qquad(\nu-\nu')(1)\le C n^{-\eta_f}.
$$
At a stopping report, by (C7),
$$
             b(h_r)/a(h_r)\le C T_r^2 n^\zeta
                         \le C n^{(18/5+1)\zeta}
                         \le L_n:=n^{6\zeta}. \tag{C9}
$$
The event of stopping at a given report level is a condition on that report since earlier reports are determined. For any event at a principal level, intersect with each such stopping event, integrate (C9) at the corresponding finer level, and sum the disjoint stopping events in the ordinary law. This proves that $\nu'$ restricted to every $\mathcal H_r$ on the principal band is bounded above by $L_n\mathbb P$ on that sigma field.

Let $b'(h_r)$ be the density including the retention indicator, integrated in the fresh draw as for $b$. For $0\le r\le J$ put
$$
          M_r=b'(h_r)/a(h_r),\qquad
          X_r=\min\{L_n,b(h_r)/a(h_r)\}
$$
on the ordinary space, both zero on flags and at zero denominators. Then $0\le M_r\le X_r\le L_n$ almost surely. The variables $M_r$ form a martingale of mean $\nu'(1)$ by the measure comparison just proved and the definition on each successive sigma field. In addition
$$
         \mathbb E(X_r-M_r)\le(\nu-\nu')(1)\le C n^{-\eta_f},
 \tag{C10}
$$
by integration of $b-b'$ on the set where $a>0$. The full displaced measure may give positive mass outside that set.

## 4. Growth with an exponent close to one

In the two independent ordinary experiments put $D_r=M_r^1-M_r^2$ and
$$
   R_r=\sum_{j=1}^2\mathbb E[X_{r+l}^j-M_{r+l}^j\mid\mathcal F_r]
                                \qquad (r\le J-l).
$$
On $\mathcal R_r$, by (O1) with $z_j=M_r^j$, splitting through $M_{r+l}^j$ gives
$$
        |D_r|\le C_1\big(\mathbb E[|D_{r+l}-D_r|\mid\mathcal F_r]+R_r\big).
 \tag{C11}
$$
Indeed conditionally on $\mathcal F_r$ the two martingale increments are independent and have mean zero, so the conditional mean absolute difference dominates the conditional mean absolute value of each, by Jensen. Enlarge $C_1\ge1$ to cover the sum.

For $1<p\le2$, a real number $x$ and an integrable mean-zero random variable $Y$ with finite $p$-th moment, put $u=\mathbb E|Y|$. Then
$$
    \mathbb E|x+Y|^p
       \ge |x|^p+\frac{p-1}{2}\frac{u^2}{(|x|+u)^{2-p}},
 \tag{C12}
$$
with the last term zero at $x=u=0$. In fact $|x|^p$ has locally absolutely continuous first derivative. In the Taylor integral along the segment from $x$ to $x+Y$ its second derivative is at least $p(p-1)(|x|+|Y|)^{p-2}$ almost everywhere on nonconstant segments. The linear term has expectation zero. Cauchy–Schwarz applied to $|Y|$ with the two opposite half powers of $|x|+|Y|$, then concavity at exponent $2-p$, give (C12). The case $p=2$ follows directly too.

Apply this estimate conditionally to $x=D_r$, $Y=D_{r+l}-D_r$. If $R_r\le |D_r|/(2C_1)$ on $\mathcal R_r$, the conditional $u$ is at least $|D_r|/(2C_1)$, so (C12) gives gain at least $c_1(p-1)|D_r|^p$ for fixed $c_1>0$ independent of $p,\zeta$ (use monotonicity of $u^2/(|x|+u)^{2-p}$). If $R_r>|D_r|/(2C_1)$ use Jensen and $|D_r|^p\le (2C_1)^2 R_r^p$. Thus for $0<c_1\le1$ small enough, on $\mathcal R_r$,
$$
 \mathbb E[|D_{r+l}|^p\mid\mathcal F_r]\ge
         \Lambda |D_r|^p-C_2 R_r^p,\qquad
                 \Lambda=1+c_1(p-1).
 \tag{C13}
$$
Here $\mathbb E R_r^p\le C L_n^{p-1} n^{-\eta_f}$ by (C10) and $R_r\le2L_n$.

Start at index zero, with count zero. At a visited $r\le J-l$ with $\mathcal R_r$ true, increase the count by one and move $l$ steps. Otherwise move one step until $J$, holding there afterwards. At the current index $r$ and count $b$, compare the conditional mean of the next value of $|D|^p/\Lambda^{\rm count}$ with $|D_r|^p/\Lambda^b$. It is at least this last value minus $C_2 R_r^p$ on a counted move, by (C13). On other moves it is at least this value by the submartingale inequality. This calculation follows by partitioning at each iteration according to the reached index and count, since these events are in the corresponding sigma field. Use $J$ iterations and charge each possible error at most once. If the event in (C8) fails, the final count is at least $J/(2l)$, because each counted move covers at most $l$ qualifying indices and a single uncounted move covers none. Consequently
$$
 \begin{split}
   \mathbb E |D_0|^p
      &\le C L_n^p n^{-\eta_0}
         +\Lambda^{-J/(2l)}\mathbb E|D_J|^p
         + C J L_n^{p-1} n^{-\eta_f} \\
      &\le C\left(n^{6\zeta p-\eta_0}
            + n^{(6\zeta-c_2)(p-1)}
            + J n^{6\zeta(p-1)-\eta_f}\right)
 \end{split} \tag{C14}
$$
for $c_2=c_J c_1/(4l)>0$. We used $\mathbb E|D_J|^p\le L_n^{p-1}\mathbb E(M_J^1+M_J^2)\le C L_n^{p-1}$ by (C6), and $\log\Lambda\ge c_1(p-1)/2$.

Choose $\zeta>0$ with $\zeta<\gamma/16$, $12\zeta<\eta_0/2$ and $6\zeta<c_2/2$. Now take the fine tests giving $\eta_f>0$ and choose $p\in(1,2]$ so $6\zeta(p-1)<\eta_f/2$. This order gives $\mathbb E|D_0|\le C n^{-\alpha_0}$ for some $\alpha_0>0$. In particular
$$
 \begin{split}
 |\nu'_1(1)-\nu'_2(1)|&\le C n^{-\alpha_0},\\
 \mathbb E|M_0-\nu'(1)|&\le C n^{-\alpha_0}
 \end{split} \tag{C15}
$$
by Jensen, for the second line using an independent copy at the same length. The order of these choices is the reason for using (O1) with the first absolute moment.

## 5. Mass and arbitrary bounded Lipschitz tests

By (C6), the omitted mass in §3 and (C15),
$$
           \sup_{n\le k_1,k_2\le n^2}|q_{k_1}-q_{k_2}|
                       \le C n^{-\alpha_1}
$$
for some $\alpha_1>0$. For any larger integer compare successively at $n,n^2,n^4,\ldots$ until reaching the interval containing it. The sum is at most $C' n^{-\alpha_1}$ for $n\ge2$. Hence $q_k$ has a limit $\delta(d)\ge0$ at that rate, uniform on the stated compact. The limit is finite by (AR3).

Take $n=k$ for (C4) and write the test there as $\varphi$. From $h_0$ compute an ordinary profile $\bar H$ by replacing all its unobserved weights by the lower endpoint of the support and using ordinary transitions. On flags use the actual profile. This gives a bounded test $\bar\varphi=\varphi(\bar H)$ of the first report common to both experiments. The arbitrary pin has no effect. Under the ordinary law
$$
              |\varphi(H)-\bar\varphi|\le C T_0 k^{-1/2}
$$
since a layer costs at most the diameter of the support in supremum norm, there are $4T_0$ counted layers in the box, and subsequent updates are contractions. The bound holds also in each displaced experiment when first comparing to the ordinary realization with the same background weights, using the source cell for the replacement.

For the extra change at a displaced step, at any fixed test station $l$ the absolute terminal change is at most the support diameter plus the maximum of the absolute neighboring differences in the ordinary profile at the preceding cut in the dependence cone enlarged by two sites. Indeed the altered unweighted incoming maximum changes from $A_j$ to at most a one-site shift $A_{j+1}$, and the two marked weights are in the support interval. Apply contraction on the remaining cone. For that station take $U_l$ to include the support diameter and the maximum over all candidate preceding cuts. These use polynomially many ordinary differences, with a uniform exponential tail by (BL3) of 93 and its reflected version on unit edges. Thus for any fixed $D'>0$,
$$
        \mathbb E[U_l{\bf1}_{U_l>C_{D'}\log k}]\le C_{D'} k^{-D'}
$$
in the background law, uniformly in $l$. In the retained measure sum this tail bound over the polynomially many sources with their bounded area integrals, choosing $D'$ large. Below the threshold use $\nu'(1)\le C$. Summing with $|c_l|$ now gives
$$
            \int|\varphi(Q)-\bar\varphi|\,d\nu'
                       \le C k^{-1/2}(T_0+\log k).
$$
No joint bound over the support of the coefficient list was used.

Finally
$$
 \left|\int\bar\varphi\,d\nu'-\nu'(1)\mathbb E\bar\varphi\right|
                    \le\mathbb E|M_0-\nu'(1)|\le C k^{-\alpha_0}.
$$
Use $T_0\le k^{9\gamma/20}$, add both test errors and the omitted masses, and replace $\nu'(1)$ by $\delta(d)$ by the mass estimate. This proves (C4) with some $0<\alpha<1/2$ at $0,k$ for large $k$. Translation gives all $i<j$, and (AR3) covers the remaining bounded lengths by increasing $C$.
