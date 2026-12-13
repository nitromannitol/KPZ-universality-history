# Two-list estimates with a finite moment of the weights

Assume (UM1) on an open set in addition to the hypotheses of [117](../117-limits/proof.md), and work on compact subsets as in [161](../161-conditional-motion/proof.md). We prove the interval tests on fixed moving windows without exponential tails.

Use $W=A^2=W_T$, $A=A_T$, $d$, $b$, $\mu_1=b+d,\mu_2=b$ and $p>4$ of 161. Fix $B\ge2$. Take two nonempty finite sets of stations $L,R$ with $\max L<\min R$ on one cut. The intervening integer interval $G$ strictly between them has size $m\ge W/B$ and the span is at most $2BW$. Give the lists arbitrary deterministic offsets $a_i$. For a profile $H$ let
$$
 M_E(H)=\max_{i\in E}(H_i+a_i),\qquad X(H)=M_R(H)-M_L(H).
$$
Consider either of these laws.

* Use the stationary profile and its displaced measure as in [101](../101-cut/proof.md), with the identity (U2) of 117.
* Use one seed $r_0$ at height $d r_0$ in the arriving slab of [102](../102-seeds/proof.md), of duration $t\in[T/B,BT]$, with displaced sources in the slab. Average over a deterministic interval $\mathcal P$ of at least $W/B$ seeds at its first cut. The lists at the final cut and all seeds at the first are in $|x|\le B$ in units of $W$ along the same characteristic. 

Write $\mathcal V$ for the displaced measure restricted to two-list success, meaning all maximizers in $L$ are forced through the left mark and all maximizers in $R$ through the right mark, along every optimizing path. Let $Q$ be the displaced profile and $\langle\cdot\rangle$ denote ordinary expectation. For seeds take both the measure and the expectation averaged as specified.

**Theorem.** For all sufficiently large $T$, $0<\epsilon\le1$ and every $z\in\mathbb R$,
$$
\begin{split}
 \mathcal V(1)&\le C_B,\\
 \mathcal V\{|X(Q)-z|\le\epsilon A\}
           +\langle\mathbf1_{\{|X(H)-z|\le\epsilon A\}}\rangle
                      &\le C_B(\epsilon+W^{-\kappa}) .      \tag{TL1}
\end{split}
$$
Here $\kappa>0$ can be chosen independently of $B$. The offsets and center may be fixed by independent later layers. This is the window version of (OM5) in [141](../141-one-moment-theorem/proof.md), including coefficient one at zero slope. The stationary version here requires the stated span, which suffices for [107 §2](../107-age/proof.md).

## 1. Increments used in the proof

We keep lists, intervals and tested sites inside a fixed enlarged window of length $C_B W$, with translation room of $2W+4$ at both ends. The widths $W_t,W$ are comparable by (G2). The estimates below use $W$ and constants depending on $B$. At seeds the profile is $H_i=d i+bt+K_{0,t}(r_0,i)$. In either setting, for any integer $1\le n\le W$ put
$$
              E_n=\max_{|i-j|\le n}|H_i-H_j-d(i-j)|
$$
on the enlarged window. Then
$$
             \|E_n\|_2\le C_B\sqrt n (W/n)^{1/p}.           \tag{TL2}
$$
Use (CM14) in 161 (and the absolute kernel estimate if $n>W_t$). At stationarity cover by $O_B(W/n)$ intervals of length $2n$ and apply (FM2) of [160](../160-four-plus/proof.md). This estimate is uniform before the seed averaging.

Introduce one fresh independent weight layer and let
$$
 y_i=\max(H_{i-1},H_i)+\omega'_i,\qquad
 P_i=y_{i+1}-H_i,\qquad N_i=y_i-H_i .
$$
At stationarity $P,N$ have respective means $\mu_1,\mu_2$. Write $V$ for either velocity and $\mu$ for the corresponding mean. For a single seed we use one common event $\mathcal G$ on which all gradients in the window are bracketed by stationary gradients at the two fixed-distance auxiliary slopes, as follows. In (CM13) use $D=c_0 A_t$ with $c_0$ fixed sufficiently small. Thus
$$
                       \mathbb P(\mathcal G^c)\le C_B T^{-p/2}.
                                                           \tag{TL3}
$$
This event works for every seed in the enlarged window. At stationarity take the sure event. By
$$
          P_i=\omega'_{i+1}+(H_{i+1}-H_i)^+,\qquad
          N_i=\omega'_i+(H_{i-1}-H_i)^+
$$
the velocities are bracketed as well, with reversed order for $N$. The fresh layer can be common. Thus for any fixed site
$$
                     \|\mathbf1_{\mathcal G} V_i\|_p\le C_B ,
$$
by 117. On $\mathcal G^c$ the unrestricted maximum of the absolute velocities still has third norm at most $C_B A$, by the absolute kernel estimate and $O_B(W)$ fresh weights. In particular
$$
      A\,\mathbb E[\mathbf1_{\mathcal G^c}(1+\max_i |V_i|)]
                            \le C_B W T^{-p/3}=O_B(W^{-c})   \tag{TL4}
$$
for some $c>0$, since $p>4$. For $1\le n\le W$,
$$
  \left\|\mathbf1_{\mathcal G}\max_{|I|=n}
              \left|n^{-1}\sum_{i\in I}(V_i-\mu)\right|\right\|_p
                     \le C_B (W/n)^{1/p}.                  \tag{TL5}
$$
The maximum is over consecutive intervals in the window. Cover them by intervals of length $2n$ as above, bounding each average by a sum of absolute values divided by $n$ and using the triangle inequality. We use the same bounded norm for any $n\asymp_B W$ larger than $W$, by the triangle inequality on the whole window divided by $n$.

We also need a saving on long averages. There are $\lambda,c>0$, with $\lambda$ arbitrarily small below a fixed threshold, such that whenever $W^{1-\lambda}/4\le n\le W$,
$$
  \left\|\mathbf1_{\mathcal G}\max_{|I|=n}
              \left|n^{-1}\sum_{i\in I}(V_i-\mu)\right|\right\|_2
                              \le C_B W^{-c}.               \tag{TL6}
$$
At stationarity for one interval the same average has second norm at most $C n^{-c_1}$. Indeed use the prediction estimate of [153](../153-spread/proof.md) at depth $\lfloor\sqrt n\rfloor$. The approximation errors are bounded by a power in second norm. Each approximate centered variable has bounded second norm and dependence range at most $\lfloor\sqrt n\rfloor+2$ by the finite cones, so the norm of the centered average is $O(n^{-1/4})$. Centering the errors costs at most twice their norm. These arguments apply uniformly at all labels in the enlargement.

For simultaneity take a grid of left endpoints of spacing $l=\lfloor n W^{-\sigma}\rfloor$ with a small fixed $\sigma>0$. There are $O_B(W^{\lambda+\sigma})$ tests, and the maximum over them costs at most $C_B W^{(\lambda+\sigma)/2} n^{-c_1}$ in second norm. The two endpoint errors in approaching the grid have norm at most $C_B (l/n)(W/l)^{1/p}$ by the absolute value version of (TL5). Choose $\sigma$ small and then $\lambda$ small to give negative powers for both bounds. For seeds use a second bracket at $D=W^{1/4}$ in (CM13). Its failure probability is at most $C_B W^{-p/4}$. On its success use the stationary average estimates, since the mean shifts are $O_B(W^{-1/4})$ by Lipschitz continuity in the slope. On failure within $\mathcal G$ use (TL5) and Hölder, giving $C_B W^{\lambda/p} W^{-(p/4)(1/2-1/p)}$. This proves (TL6) on decreasing $\lambda$ further if necessary. The argument also gives the saving for each fixed $n\asymp_B W$, including $n>W$ by dividing a longer interval into boundedly many nearly equal parts.

## 2. Averaging translated tests

Use $\lambda$ from (TL6) and choose $\delta>0$ so small that
$$
            2\delta<\lambda(1/2-2/p),\qquad 0<\lambda<1/2.
$$
Take
$$
         a=\max(\epsilon A,W^{1/2-\delta}),\qquad
                         \tau=W^{-1/2+2\delta}.             \tag{TL7}
$$
Use a smooth nondecreasing test $\phi$ with $|\phi|\le2a$, $\psi=\phi'$ between zero and one and $\operatorname{Lip}(\psi)\le 1/a$. We give two bounds with a power saving $W^{-c}$, allowing $c$ to decrease. First, for $D_L=M_L((H_{i+1})_i)-M_L(H)$ we have
$$
            \left|\left\langle (D_L-d)\psi(X)\right\rangle\right|
                            \le C_B W^{-c}.                 \tag{TL8}
$$
Second, at the soft maxima $\widehat M_E=\tau^{-1}\log\sum_{i\in E} e^{\tau(H_i+a_i)}$ write $\pi_i^E$ for their probabilities and $Y=\widehat M_R-\widehat M_L$. Let $\overline V$ denote the mean over $G$, and $s$ a fixed shift. For either velocity, either list and with $\mathcal G$ as above,
$$
 \left|\left\langle\mathbf1_{\mathcal G}(\overline V+s)\psi(Y)
                   \sum_{i\in E}\pi_i^E(V_i-\mu)\right\rangle\right|
                            \le C_B W^{-c}.                 \tag{TL9}
$$
Here the bracket event is the one at all sites and seeds of the common enlarged window. When defining it on a translated experiment one may instead use the original event on the common realization as detailed below.

Partition the seed interval into consecutive blocks of lengths $k$ between $\tfrac12 W^{1-\lambda}$ and $2W^{1-\lambda}$, using the two roundings of equal lengths. In each block take its largest seed. The test at the seed $u$ stations lower, $0\le u<k$, has the same distribution as the test at this largest seed with every argument advanced by $u$ sites, including the fresh layer, keeping the numerical list offsets. This follows by spatial translation, since the added constant $d u$ cancels. Include the common event on the original experiment by translating its defining slopes and windows as well. Equivalently one can take the common event in the new coordinates. To see that the latter change costs a negative power for (TL9), on either good event the product at any one translate has second norm, after multiplication by that event, at most $C_B W^{1/p}$ by (TL5) at unit length and $m\asymp_B W$, with $p>4$. Use Cauchy–Schwarz against the other event's failure probability in (TL3). Enlarge the window once more as needed. At stationarity take one such block of translates with the same expectation at every translate. Thus in both estimates we may bound the average over these $k$ translates for a fixed profile law.

Denote translated quantities by subscript $u$ and put $l_u=M_L((H_{i+u})_i)-du$. For (TL8) we sum $(l_{u+1}-l_u)\psi(X_u)$. For (TL9) we sum
$$
                 \sum_{i\in E} F_{i,u}(V_{i+u}-\mu),\qquad
                 F_{i,u}=(\overline V_u+s)\psi(Y_u)\pi_{i,u}^E
$$
on $\mathcal G$. For an interval of translate indices start with the multiplier frozen at its left endpoint. Split it into its two nearly equal halves and repeat until length one. Each difference is the change of multiplier from the left endpoint to the start of the right half, times the sum on that right half. This identity is pathwise. At each depth the total lengths of the intervals equal $k$, and the lengths $n$ are comparable to $k$ divided by the corresponding power of two.

For (TL8) the top frozen term divided by $k$ has expected absolute value at most $C_B k^{-1/2}(W/k)^{1/p}$ by telescoping and (TL2). A split at length $n\ge2$ costs, divided by $n$, at most
$$
       C\,\mathbb E E_n^2/(n a)\le C_B(W/n)^{2/p}/a
$$
because $|X_u-X_{u'}|\le2E_n$ for translates at distance at most $n$. Summing the depth bounds gives $C_B W^{2/p}/a$ beside the top term. Both bounds decrease as powers by (TL7). This proves (TL8).

For (TL9) the top frozen term divided by $k$ has expected absolute value at most $C_B W^{-c}$ by (TL6) and the bounded second norm of $\overline V_0\mathbf1_{\mathcal G}$. At a split of length $n$,
$$
 \sum_i |F_{i,u'}-F_{i,u}|
   \le |\overline V_{u'}-\overline V_u|
        +C (|\overline V_u|+|s|)(1/a+\tau) E_n .
$$
Indeed the soft gap changes by at most $2E_n$, and the probabilities in sum of absolute values change by at most $2\tau E_n$, by differentiating along the segment after removing a common additive shift. The gap-average difference on $\mathcal G$ costs $C_B n/W$ in $p$th norm since at most $2n$ sites change. Multiply by the maximum absolute average of the centered velocity on the right half, over the translated list, bounded in $p$th norm on $\mathcal G$ by $C_B(W/n)^{1/p}$ using (TL5). For the product term use exponents $p,2,p$ for gap mean, $E_n$ and the velocity average, possible since $p>4$. The expected cost divided by $n$ is at most
$$
 C_B\left((n/W)^{1-1/p}
       +(1/a+\tau)\sqrt n(W/n)^{2/p}\right)
      \le C_B\left((n/W)^{1-1/p}
               +W^{2\delta}(n/W)^{1/2-2/p}\right).
$$
Both exponents of $n/W$ are strictly positive. The sum over depths is therefore bounded by a constant times the expression at $n=k$, a negative power by our choice of $\delta$. This proves (TL9). Keeping the gap mean inside the translated multiplier is useful here, since the bound on its convergence alone could be much slower than the growth of the largest velocity.

## 3. Spatial comparison for the displaced measure

The spatial ordered test (C4) of 101 at stationarity gives
$$
 \int\phi'(X(Q))\,d\mathcal V
       \le m^{-1}\mathbb E\left[\sum_{j\in G}(J_j-d)\phi(X-D_L)\right]
                 +d\,\mathbb E[\phi(X-D_L)-\phi(X)]         \tag{TL10}
$$
where $J_j=H_{j+1}-H_j$. The proof uses (U2) in 117, soft approximations to maxima at a smoothing parameter sent to infinity, and Fatou on positive terms. All the required first and second moments exist by (FM2). At each gap station the derivatives on the left list have nonpositive sign and are taken with a minus sign in the displaced contribution. On the right they are nonnegative. On success the gap station belongs to one of the two consecutive marked classes and the derivative on the opposite list gives the full $\phi'$ at the gap of the maxima. This verifies the inequality also in the presence of ties.

For seeds the corresponding estimate after averaging is
$$
 \int\phi'(X(Q))\,d\mathcal V
          \le C_B a/A+d\,\langle\phi(X-D_L)-\phi(X)\rangle . \tag{TL11}
$$
We check (A3)–(A4) of 102 for the unbounded law. A low finite cutoff for inactive initial sites tends to $-\infty$. For fixed $T$ all relevant cones are finite, and each required station can be reached from the seed even with the altered step, by imposing a stay since $W=o(T)$. The output stabilizes pointwise for each choice of the finite weights and marks. In the initial translation the seed's left neighbor first rises and the seed then falls, with an active seed at the original height always available. Other inactive sites do not move. The heights along the two movements on the tested outputs and their variation, relative to the original seed height, are bounded for sufficiently low cutoffs by $C_T(1+\max|\omega|)$ on the ordinary cones, with deterministic cutoff below the seed height. Indeed the movements are monotone separately and both their upper and lower feasible heights obey that bound. Use dominated convergence for these ordinary terms and Fatou on the displaced terms. This gives (A3) with the same derivative signs.

In its initial image use the common slab for all seeds and a variable $U\ge1$ with bounded second norm such that $|K|\le U A$ on the enlarged window, by part 2 of 161. The test along the image is between its two pure seed values by order of the differences of these profiles. Those values are monotone in the seed and have total oscillation at most $4a$. Thus replacing the test by its initial value in the integral at any gap station, summing over seeds and dividing by $\#\mathcal P$, costs at most $C(1+U A)a/\#\mathcal P$. Here the total height variation in each image is bounded by $C(1+U A)$ since the intermediate highest height is the maximum of the two pure heights with the common pin. The residual after taking $d$ times the initial test is a seed difference of $K$ times that test. Summation by parts, including endpoints, costs at most $C U A a/\#\mathcal P$. The centered sum over $G$ is a difference of two centered kernel heights, with bound $2 U A$. This proves (TL11). In (TL10) the first term is likewise $O_B(a/A)$ by (FM2).

For the mass bound use the linear test with the deterministic difference $M_R((di)_i)-M_L((di)_i)$ subtracted and $a=A$. At stationarity $\mathbb E D_L=d$ by translation invariance of differences, and the centered test on the translated left list has second norm $O_B(A)$ by (FM2). For seeds the linear test magnitudes and total oscillation over seeds are bounded by $C_B U A$ as in (A4), so the same estimates hold in expectation by the second moment. By translation $\langle D_L\rangle=d+O_B(A/\#\mathcal P)$ on telescoping the left maximum over seeds. These give $\mathcal V(1)\le C_B$.

For the interval bound use $\phi(y)=a\arctan((y-z)/a)$ and $\psi=\phi'$. Then $\psi\ge 1/2$ on $[z-a,z+a]$. Expand the difference in (TL11) and (TL10) around $X$. The error is at most $\langle D_L^2\rangle/(2a)\le C_B W^{2/p}/a$ by (TL2), since $D_L$ differs from $d$ by at most $E_1$. Use (TL8). We have proved
$$
     \mathcal V\{|X(Q)-z|\le\epsilon A\}
           +d^2\langle\mathbf1_{\{|X-z|\le\epsilon A\}}\rangle
                           \le C_B(\epsilon+W^{-c}).         \tag{TL12}
$$
This gives (TL1) outside any fixed neighborhood of zero.

## 4. Ordinary probability near zero

Take $s=-b(0)$. By [138 §1](../138-bounded-theorem/proof.md) the difference
$$
       \mathbb E[((\omega+s)^+)^2]-(\mu_1+s)^2-(\mu_2+s)^2
$$
is uniformly positive on a fixed neighborhood of zero. Use the arctangent above convolved with a symmetric logistic variable at parameter $\tau$ in (TL7), giving $\Phi$ with derivative $\Psi$. The derivative is between zero and one and both $\Psi$ and $\log\Psi$ have Lipschitz constant at most $1/a$, by the corresponding estimates for $\psi$ and the ratio bound under convolution. Use (TL9) with this test. The soft maximum errors give $|Y-X|\le C_B\tau^{-1}\log(2W)=o(a)$, and the logistic variable lies within $a/2$ of zero with probability tending to one. Thus $\Psi(Y)\ge1/6$ on $|X-z|\le\epsilon A$ for all sufficiently large $T$.

Let $\Delta_E^V$ be the change of the soft maximum under adding $V_i$ at its sites. The insertion inequality of [137](../137-insertion/proof.md), at each $j\in G$ and then averaged, gives
$$
 \begin{split}
  \Big\langle &(\overline P+s)\Phi(Y+\Delta_R^P+s)
              -(\overline N+s)\Phi(Y-\Delta_L^N-s)-d\Phi(Y)\Big\rangle\\
       &\ge c_s(1/a)\langle\Psi(Y)\rangle-C_B a/A .         \tag{TL13}
 \end{split}
$$
In fact $P$ moves the right list before the gap station, $N$ the left, with no change of the lists during that station's move. At stationarity use (I6), (I9) with the soft-test version from 137 §4. For seeds use (I1) before averaging. In the initial image integrals in (I8) the pure seed tests are ordered in the seed and the test stays between the pure values, also after averaging independent changes of offsets as in 137 §4. The sum of the oscillations from the original pure tests is at most $8a$. The maximum of the absolute extra initial weights over the seeds and their neighbors has first norm $O_B(W^{1/r})=O_B(A)$. The variation at any gap station is bounded by a constant times the sum of this maximum, $U A$ from §3, and $1+|s|+|d|$, since only the original seed change and its neighbor entering can affect it, with each move monotone. Thus replacing the tests costs $O_B(a A/\#\mathcal P)$ after averaging. The remaining difference of the endpoint heights is $C_{r_0-1,j}-C_{r_0,j}$ of (I8). Removing $bt+d(j-r_0)$ from $C_{r_0,j}$ leaves a maximum error with first norm $O_B(A)$ by these same estimates. Summation by parts against the monotone test gives $d\langle\Phi(Y)\rangle$ up to the same error. This proves (TL13) since $\#\mathcal P\ge W/B$.

By (TL4) the part of the left side on $\mathcal G^c$ costs $O_B(W^{-c})$ in absolute value. In the rest expand at $Y$. The zeroth term with $(\overline P-\overline N-d)\Phi(Y)$ is bounded in absolute expectation by $C_B a/A$. Indeed $P_i-N_i=y_{i+1}-y_i$, and the centered difference over $G$ has first norm $O_B(A)$ by (FM2) in stationarity. From seeds this follows by the absolute kernel estimate, returning the two endpoints to $H$ with at most the corresponding single changes $N_i$ whose first norms are bounded by (TL3)–(TL4) and the pointwise bound on $\mathcal G$.

For a list $E$ let $M=1+|s|+\max_{i\in E}|V_i|$. Then
$$
          |\Delta_E^V+s|\le M,\qquad
   \left|\Delta_E^V-\sum_i\pi_i^E V_i\right|\le C\tau M^2 .
$$
This follows by differentiating the soft maximum twice, since the second derivative is the parameter times a variance. Together with the Taylor error for $\Phi$, the cost of replacing the changes by their linear terms is at most
$$
       C \langle\mathbf1_{\mathcal G}(|\overline V|+|s|) M^2\rangle
                                      (\tau+1/a)
                     \le C_B W^{2/p}(\tau+1/a)
                     \le C_B W^{-c}
$$
for each velocity, by (TL5) at $m$ and unit length and $p>4$. Thus for $(V,E)=(P,R),(N,L)$ the two contributions are
$$
       \left\langle\mathbf1_{\mathcal G}(\overline V+s)
                    \Psi(Y)\sum_{i\in E}\pi_i^E(V_i+s)\right\rangle .
$$
In this order use (TL9) on the list sum, then (TL6) on the gap mean. Each term becomes $(\mu+s)^2\langle\Psi(Y)\rangle$ up to $O_B(W^{-c})$, using (TL3) again for the bounded test. Therefore
$$
  \big(c_s(1/a)-(\mu_1+s)^2-(\mu_2+s)^2\big)\langle\Psi(Y)\rangle
                               \le C_B(a/A+ W^{-c}).
$$
The coefficient stays positive and bounded away from zero since $c_s(1/a)\to\mathbb E[((\omega+s)^+)^2]$ in (I9). This proves the ordinary estimate near zero and completes (TL1). All savings are from fixed moments and powers on an enlargement, independently of $B$. $\square$
