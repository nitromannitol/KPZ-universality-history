# Averaging the spatial translation at an old input

Use the general real i.i.d. weights, moment $r>5$ and top-mass assumption of [117](../117-limits/proof.md). Take the stationary field of that result at a difference label $d$, write $b(e)=\max_v(f(v)-ev)$ for the shape intercept, and $\mu=(b(d)+d,b(d))$. Write $H_j(n)=B^d((-j,j-n),0)$, $J_j(n)=H_{j+1}(n)-H_j(n)$ and $J_j=J_j(0)$. The arriving recursion is
$$
                    y_j=\max(h_{j-1},h_j)+W_j .
$$
Use the spatial translation and measure $\mathcal D_{ij}$ of [94](../94-rectangles/proof.md) and 117, and $q^{\ge T}_k$ for its mass at separation $k$ restricted to sources of age at least $T$. We assume at this label that for both signs and all $0<h\le h_0\le1$,
$$
            b(d\pm2h)-2b(d\pm h)+b(d)\ge c h^{1+\nu}
                        \qquad(\nu>0).
\tag{OI1}
$$
No condition at other labels is assumed.

**Theorem 1.** Under (OI1), for some $\kappa>0$, for all integers $k,T\ge1$,
$$
                          q^{\ge T}_k\le C k T^{-\kappa}.
\tag{OI2}
$$
The conclusions are uniform on compact label sets and over the truncations of 115 whenever the constants in (OI1) are uniform. In particular if $r>6$, (OI2) holds locally uniformly on **all** labels including zero, uniformly in the truncations for large cutoffs. For $r>5$ it holds for any fixed label $d=f'(v)$ at a point $v$ where $f'$ has a finite strictly negative derivative.

Here is a test version of the result. Use a stationary profile as input $T$ layers before time zero. Move it to its spatial translate $h_l\to h_{l+1}$ in increasing order of $l$. Let $Q$ denote the image by the $T$ independent layers and $M_{j,T}(F)$ the expected line integral $F(Q)\,dQ_j$ on this motion. Let $F$ depend on gradients indexed by $I\subset[j-T,j+T]$, with absolute bound $A$ and
$$
       |F(Q)-F(\widetilde Q)|\le \sum_{i\in I} c_i
            |\nabla_i Q-\nabla_i\widetilde Q|,
          \qquad c_i\ge0,\quad D=\sum_{i\in I}c_i ,
\qquad \nabla_i Q=Q_{i+1}-Q_i .
$$
Then
$$
                |M_{j,T}(F)-d\,\mathbb E F(H)|\le C(A+D) T^{-\kappa}.
\tag{OI3}
$$
A choice of representative for heights has no effect. The spatial translate is a signed motion. Large individual gradients on a growing input cone make direct estimates of its variation inefficient for weights of only finite moment. The proof bounds products with that variation by averaging many one-layer motions, separately in the two directions of the lattice.

## 1. Consequences of the slope hypothesis

The difference of secant slopes of $b$ in (OI1) is bounded above by the diameter $m(d,2h)$ of the contacts in that band. Thus $m(d,u)\ge c' u^\nu$ for small $u$. From [134, (SQ3)](../134-ordinary/proof.md), for sites at distance at most $n$, the centered cocycle $S^d(x,y)=B^d(x,y)-\mu\cdot(y-x)$ has first norm at most $C n^{1-\zeta_1}$ for some $\zeta_1>0$. It has norm of every order $p<r-1$ at most $C_p n$ by the one-edge bounds (T1) of [115](../115-tail/proof.md) and 117. Interpolate at a fixed $2<p<r-1$, starting with a higher order below $r-1$. For some $\zeta>0$ we have
$$
 \left\|\max_{x,y\text{ in a square of side }n}|S^d(x,y)|\right\|_p
                                \le C n^{1-\zeta} .
\tag{OI4}
$$
Indeed first obtain this bound for each pair by interpolation, reducing $\zeta$ so $1-\zeta>2/p$. Round the square up to a dyadic size. At subdivision level $j$ use the grid corners and connect each to a parent corner at the previous level, including connections to the initial corner on the first grid. The number of increments is at most $C4^j$ of lengths at most $C n2^{-j}$, so the largest has $p$-norm at most $C n^{1-\zeta}2^{-j(1-\zeta-2/p)}$. Sum over levels down to the unit lattice and use additivity.

For $r>6$ the claim (OI1) follows from [133, (AF13)](../133-affine/proof.md) throughout compact sets. For example the difference of secants on $[d,d+h]$ and $[d+h,d+2h]$ is bounded below by one half of the contact spread across $[d+h/2,d+3h/2]$, by the two outer halves. Indeed choose a subgradient of $b$ at $d+h$. On the lower half of the left interval the derivative is at most minus the largest contact fraction at $d+h/2$, and on the upper half of the right interval at least minus the smallest one at $d+3h/2$. On each interval the other half can be bounded by the central subgradient in the corresponding direction. This gives the lower bound by half the indicated spread. Reverse the interval for the other sign. At a single $v$ with $(f')'(v)<0$ finite, monotonicity makes $v$ the only contact at $d=f'(v)$. All contacts $v'$ at $d+u$ satisfy $v'=v+u/(f')'(v)+o(|u|)$ as $u\to0$, by continuity of contacts at the singleton and the difference quotient. This gives (OI1) with $\nu=1$ by the same outer halves.

## 2. The two comparisons for the displacement of the output

By translation take $j=0$. Let $h$ be a stationary input, $y$ its fresh update using $W$, and denote by $Q^\circ$ the output of $T$ more independent layers from $h$. Use these **same** last $T$ layers for the images of $y$ and its translate, including the path changing $y_l$ to $y_{l+1}$. Write $Q(\tau)$ for the image path from $Q(0)$ to $Q(1)$. Then
$$
        D^P=Q_0(1)-Q^\circ_0,\qquad
        D^N=Q_0(0)-Q^\circ_0,\qquad
        Q_0(1)-Q_0(0)=D^P-D^N .
\tag{OI5}
$$
The translated path on $y$ has exactly the law in $M_{0,T}(F)$, since the law of stationary differences is invariant under update. At $Q^\circ_0$ choose a maximizing input site $z$ using the initial profile and the last $T$ layers only. Put
$$
                    L=\max(0,-W_z,-W_{z+1}).
$$
The variables $W_z,W_{z+1}$ are fresh conditionally on the selection, so $\|L\|_p\le C_p$. Both $y_z$ and $y_{z+1}$ are at least $h_z-L$. On the whole input path the value at $z$ is at least this lower bound. Hence $D^P,D^N\ge-L$, and $Q_0(\tau)\ge Q^\circ_0-L$ everywhere. Each input along this path is at most the coordinatewise maximum of the two endpoints, so
$$
        \operatorname{Var}_{\rm path} Q_0
             \le 2\big((D^P)^++(D^N)^++L\big).
\tag{OI6}
$$
Here $\operatorname{Var}_{\rm path}$ means total variation. The maximum over the completed candidates at successive vertices of the path is nondecreasing, and the maximum over the rest is nonincreasing. The output can first decrease and then increase. On each individual move it is monotone, so twice the indicated range suffices.

Let $Q^{\rm lin}$ be the image of the affine profile $dl$ by the last $T$ layers, and put
$$
                 E=\sup_\tau |F(Q(\tau))-F(Q^{\rm lin})|.
$$
We will show, with constants possibly changing the exponent,
$$
 \begin{split}
    \|E\|_2+\mathbb E\big[E\big((D^P)^++(D^N)^++L\big)\big]
               &\le C(A+D)T^{-\kappa},\\
    \left|\mathbb E\big[F(Q^{\rm lin})(D^P-D^N-d)\big]\right|
               &\le C A T^{-\kappa}.
 \end{split}\tag{OI7}
$$

### Two stationary chains

For the terms with $P$, take a chain $h^0,\ldots,h^T$ starting in the stationary law and using $T$ fresh independent arrays. At step $r=0,\ldots,T-1$ set
$$
        y^r_l=\max(h^r_{l-1},h^r_l)+W^{r+1}_l,\qquad
                         h^{r+1}_l=y^r_{l+1}.
$$
Use no new pins during the updates. For the terms with $N$ use a separate chain with $h^{r+1}_l=y^r_l$. In each case use a single further independent block of $T$ layers with output map $\Phi$ for **all** the images in (OI5), at every $r$. The distribution of each individual step, including those output differences and its error $E_r$, is that of (OI5)–(OI7). Indeed $h^r$ has the correct stationary law of differences, the selected layer is independent of them, and so is the subsequent block. In either chain the profiles can be realized on the unrolled stationary field by translating each newly added layer by its running spatial shift. The relabeled weights on an incoming layer still have product law independent of the past. With a pin at $h^0_0=0$, (OI4) consequently gives
$$
        \left\|\max_{0\le r\le T,\ |l|\le 4T+4}
                  |h^r_l-dl-r\mu_*|\right\|_p\le C T^{1-\zeta},
         \qquad
       \mu_*=\begin{cases}\mu_1&\text{for }P,\\ \mu_2&\text{for }N.\end{cases}
\tag{OI8}
$$
In fact the unrolled station for $h_l^r$ is $l+r$ in the first case and $l$ in the second. All sites are in a lattice square of side $O(T)$ after the coordinate change in 94. At each $r$ the two possible endpoint profiles $y^r_l,y^r_{l+1}$ are simply one-step reindexings of $h^{r+1}$, so the same error up to $|d|$ holds for the whole motion over the needed cones around the line $dl+(r+1)\mu_*$.

For $*=P$ or $N$ in its own chain let $D_r^*$ denote the corresponding displacement. Then
$$
    \sum_{r=0}^{T-1}D_r^*=\Phi_0(h^T)-\Phi_0(h^0),\qquad
    \left\|T^{-1}\sum_{r=0}^{T-1}D_r^*-\mu_*\right\|_p\le C T^{-\zeta}.
\tag{OI9}
$$
The identity is pointwise. The estimate follows by comparing both images with $\Phi_0((dl)_l)$ plus the respective intercepts using (OI8) and nonexpansion. Also
$$
           \left\|T^{-1}\sum_{r=0}^{T-1}(D_r^*)^+\right\|_p\le C
\tag{OI10}
$$
by $D_r^*\ge-L_r$ and the uniform norm of the selected-weight bound from (OI5). This estimate of the average does not require the displacement terms to be independent. Since $Q^{\rm lin}$ is the same throughout this averaging, (OI9) already proves the second line of (OI7) by using $\mu_1-\mu_2=d$.

### One bracket for all the tests

We prove for each chain that
$$
                  \left\|\max_{0\le r<T} E_r\right\|_2
                              \le C(A+D) T^{-\kappa}.
\tag{OI11}
$$
Fix $0<\zeta'<\min(\zeta,1/2)$. By (OI8), except on an event of probability at most $C T^{-c_1}$ for some $c_1>0$, all inputs on all the paths differ by at most $C T^{1-\zeta'}$ from the affine profiles at label $d$ with the indicated intercepts. On the last block apply [134, (SQ1)](../134-ordinary/proof.md) on a square of side $O(T)$ containing all the cones. With the same type of probability estimate the affine outputs at $|i|\le T+1$ have values
$$
                 e i+T b(e)+O(T^{1-\zeta'})
$$
for all $e=d,d\pm h,d\pm2h$, $h=T^{-\eta}$, $0<\eta<\zeta'/(1+\nu)$. This uses the same uniform discretization of a contact as (AF5) of 133. It holds also for the paths at label $d$ after removing their constant intercepts, by nonexpansion.

For any winning input $u$ at output $i$ for one of these profiles at label $e$, testing the path at label $e'$ gives
$$
                (e'-e)(u-i)\le T(b(e')-b(e))+C T^{1-\zeta'} .
$$
Compare $d,d+2h$ to $d+h$. Every winning input at $d+2h$ lies to the right of every one from the paths at $d$, also for the affine input at $d$, for the same or adjacent outputs. Indeed the separation is at least
$$
                       c T h^\nu-C T^{1-\zeta'}/h-1>0
$$
for all large $T$, by (OI1). Use the negative sign for the reverse separation at $d-2h$. Thus the gradients of all images in (OI11) are bracketed by the two extreme affine outputs. For example exchange the path from the lower-label input to $i+1$ with the path from the upper-label input to $i$. Their ordered input positions force a meeting, yielding the claimed gradient order by testing the exchanged tails. This reasoning needs no uniqueness.

Even off the bracket event the extreme **affine** gradients are ordered. For two affine input labels $a<b$, the input increase $(b-a)l$ is nondecreasing in the station $l$. Use the same two paths. If the lower-label origin is weakly left of the upper-label one, exchange at a meeting. Otherwise test the two paths under the opposite inputs, using the order of the increases. In both cases the upper-label output gradient is at least as large. Each affine output gradient has mean equal to its label by spatial stationarity of its increments. Hence the expected gap at each $i$ is exactly $4h$.

On the simultaneous bracket event $\max_r E_r$ is bounded by the sum of the extreme gradient gaps with coefficients $c_i$. Elsewhere use $2A$. Taking expectations gives a bound $4hD+C A T^{-c_1}$ after reducing $c_1$ if needed. Since $\max_r E_r\le2A$, this proves (OI11) with a positive exponent. All bounded values of $T$ can be covered by increasing the constant using the same last bound.

### Completing the comparison

For each direction in its chain, (OI10) and (OI11) give
$$
 \mathbb E[E(D^*)^+]
     = \mathbb E\left[T^{-1}\sum_{r=0}^{T-1} E_r(D_r^*)^+\right]
     \le \|\max_r E_r\|_2
           \left\|T^{-1}\sum_r(D_r^*)^+\right\|_2
     \le C(A+D)T^{-\kappa}.
$$
Use (OI11) for a single step and Cauchy–Schwarz with $L$ for the other terms in the first line of (OI7). This proves (OI7). Now replace the test along the spatial motion by $F(Q^{\rm lin})$, using (OI6) and (OI7) for the cost. The remaining integral has expectation $\mathbb E F(Q^{\rm lin})(D^P-D^N)$ with the product inside the expectation. Replace the signed displacement in this product by $d$ by the second line of (OI7). At the starting endpoint $Q(0)$ has stationary differences, so replacing $\mathbb E F(Q^{\rm lin})$ by $\mathbb E F(H)$ costs at most $\mathbb E E$. This proves (OI3).

## 3. The mass beyond the cut

For $b_0\ge1$ choose a continuously differentiable function $\psi$ vanishing at zero with $0\le\psi'\le1$, equal to derivative one on $[-b_0,b_0]$ and zero derivative outside $[-2b_0,2b_0]$. Use $F(Q)=\psi(Q_1-Q_0)$ at $j=0$. By subtracting the finite-depth identity of 94 from (U2) of 117,
$$
     \mathcal D^{\ge T}_{01}(\psi'(Q_1-Q_0))
        =M_{0,T}(F)-d\,\mathbb EF(H)\le C b_0 T^{-\kappa}.
$$
The finite calculation applies at finite second moments as in [132](../132-finite-depth/proof.md). Also (U8) of 117 gives $\mathcal D_{01}((Q_1-Q_0)^2)\le C$ uniformly. For the original law use the same proof of (U8) with (U2) and (T1), or pass with bounded continuous truncations at fixed ages and then sum. It follows that
$$
             q^{\ge T}_1\le C b_0 T^{-\kappa}+C b_0^{-2}.
$$
Take $b_0=T^{\kappa/3}$ and reduce the exponent. The interval count in (U5) of 117 gives $q_k^{\ge T}\le k q_1^{\ge T}$ because $N_k(r,t)\le k\,{\bf1}_{rt>0}$. This proves (OI2).

This supplies a quantitative cut for the spatial area under (OI1). The factor $k$ in (OI2) is important. Combining it with the finite-depth bound $C T^{2/r}$ of 132 gives no uniform all-length upper bound.

## 4. An application to prediction

Under (OI1), let $\mathcal F_T$ contain the stationary input and the past at the cut $T$ layers before output zero, independent of the next $T$ layers. For every $1\le l<r-1$ there is a $\kappa_l>0$ with
$$
               \|\mathbb E[J_0-d\mid\mathcal F_T]\|_l
                         \le C_l T^{-\kappa_l}.
\tag{OI12}
$$
There is the same estimate for either centered axis increment at the output, defined by the difference of the current height from one of the two parent heights. In particular
$$
                    |\operatorname{Cov}(J_0,J_k)|\le C k^{-\kappa'}
                          \qquad(k\ge1)
\tag{OI13}
$$
for some $\kappa'>0$. The exponent here need not exceed one.

To see this, replace the input by an independent stationary copy and use common fresh layers. For one output gradient the two values are bracketed by the same affine gradients at $d\pm2h$ outside an error $O(T^{-c_1})$ by the proof of (OI11), using (OI4) on both copies at the cut. The difference in first norm on that event costs at most the expected gap $4h$. On the exception use the bounded second moments of the two stationary gradients. Interpolating with the uniform moment of any order strictly between $l$ and $r-1$ gives a power in $l$-norm, for $l=1$ directly. The new output has conditional mean $d$, proving (OI12). Each axis increment is a common fresh weight plus the positive part of one of the two signs of the previous gradient. Use the estimate with $T-1$ layers and enlarge constants for $T\le2$. For (OI13) use $T=\lfloor k/2\rfloor$ for $k\ge6$. With separate independent input copies at the two stations, both fresh cones are disjoint including the adjacent gradients. Thus the copied outputs are independent. Subtract and use the second-norm comparison and Cauchy–Schwarz.
