# Three shifts of a two-point law

Consider independent weights $-1,0$ with probability $\theta$ of zero, $0<\theta<p_c$. Let $f$ be the shape on the simplex and write $d$ for the slope, $b(d)$ for the intercept as in [129](../129-two-point/proof.md). Put
$$
        \lambda=1-\theta,\qquad a_*=-b(0)=-\max_{[0,1]} f .
$$
We have $a_*>0$ by the subcritical path test in [93](../93-bounded/proof.md).

**Theorem 1.** If
$$
                         a_*>1-2\theta, \tag{T21}
$$
then the shape is strictly concave, locally $C^{2,\eta}$ with $f''<0$ in the interior, and (BT2) of 129 holds at every interior direction with a finite positive locally Hölder diffusivity. The directional limit and covariance conclusions of that theorem also hold. The quantitative lower bound here in normalized units is
$$
 D(d)\ge d^2,\qquad D(0)\ge 2a_*\big(a_*-(1-2\theta)^+\big)>0 .
 \tag{T22}
$$
This applies in particular to $\theta=1/2$, and throughout
$$
      \frac12-\frac{\log(16/15)}{4\log48}<\theta<p_c . \tag{T23}
$$
The conclusions transfer to arbitrary two-point values by the affine normalization of 129. Equivalently (T21) requires that for the law on $0,1$ its maximum unit shape be strictly below $2\theta$.

At equal probabilities the cancellation of two triangular areas in [126](../126-time/proof.md) held for affine tests. A sign for nonlinear tests will follow by using shifts $0,1/2,1$ together. The proof uses neither a limiting density nor a comparison between laws of different probabilities.

## 1. Exact cell areas

Use (T11)–(T13) of 126 with each weight increased by $s\in[0,1]$. Each ordinary profile changes only by a common constant at its time. Remove that constant at the input of the transition. In the notation there, $p=h_x$, $q=h_{x+1}$, $A=\max(p,q)$ and now $c=\max(h_{x-1},p)+W_x$ denotes the **unshifted** quantity, so the lower cutoff in (T12) is $c+s$. All $h_l$ and the unshifted one-step heights $y_l$ are integers in a common pin. The latter are computed using $W_l\in\{-1,0\}$. The further updates after this step may be taken unshifted since the extra height per layer is common.

Use the two variables
$$
                 u=t-A,\qquad v=Y-A-s,\qquad w=v-u .
$$
The determinant for $(u,v)$ is one. Subtract $s$ from the entire marked input into the further updates. Its four parts are then
$$
 \begin{cases}
       \max(y_l,y_{l+1})+U_l+s & l<x,\\
       A+u+U_x & l=x,\\
       A+v & l=x+1,\\
       y_l & l>x+1 ,
 \end{cases}\tag{T24}
$$
where the $U_l$ are unshifted weights. In particular the relative value of the two marks, right minus left, is $w-U_x$.

With $S(z)=\mathbb P(W>z)$ for the unshifted law, the density in (T13), including the negative sign, equals
$$
 {\bf1}_{A+u>c+s}\Big[
 S(\max(u-s,v))-
 (S(u-s)-{\bf1}_{A+u\le p}) S(A+v-\max(A+u,q))
                     -{\bf1}_{A+u\le p} S(v)\Big].
 \tag{T25}
$$
Off boundary lines its support requires
$$
              -1<u-s<0,\qquad c\le A-1 .
$$
Indeed above this strip $u>0$ and $S(u-s)=0$. Below it $u<0$ and $S(u-s)=1$, with either $A+u\le p$ or $q=A$ and $\max(A+u,q)=A$. On the strip the cutoff is equivalent to the second inequality by integrality.

With that cutoff satisfied, the following table gives all cells, their constant densities and **twice** their areas in the $(u,v)$ plane. The strip condition applies to every row. Next to the two rows with a condition on $p,q$, the indicated cell is absent unless that condition holds.

|Cell|Additional conditions|Density|Twice area|
|---|---|---|---|
|$M$|$-1<v<0$, $-1<w<0$|$\lambda\theta$|$1+2s-2s^2$|
|$N$|$p\le q$, $-1<v<0$, $0<w<1$|$\lambda\theta$|$(1-s)^2$|
|$L$|$p>q$, $-2<v<-1$, $-1<w<0$|$-\lambda^2$|$(1-s)^2$|
|$H$|$0<v<1$, $-1<w<0$|$-\theta^2$|$s^2$|

To check the table, take $s-1<u<0$. If $p\le q$ then $A=q$ and $\max(A+u,q)=A$. This gives density $\lambda\theta$ on $-1<v<0$, zero otherwise. The two pieces have $w<0$ and $w>0$. If $p>q$, we have $q\le A-1<A+u<p$. The density becomes
$$
          S(\max(u-s,v))+\lambda S(w)-S(v).
$$
For $-1<w<0$ this gives $-\lambda^2$ at $v<-1$ and $\lambda\theta$ at $v>-1$. For $w<-1$ one has $v<-1$, and for $w>0$ one has $v>u-s$, giving zero in both cases. For $0<u<s$, in either ordering of $p,q$, we have density
$$
              S(\max(u-s,v))-\theta S(w).
$$
This vanishes for $w<-1$ since $v<u-s$, and for $w>0$ since $v>0$. For $-1<w<0$ the two densities are $\lambda\theta$ at $v<0$ and $-\theta^2$ at $v>0$. Thus the common $M$ cell has slice length $1+u$ below zero in $u$ and $1-u$ above zero. The other three rows are triangles of the stated areas. The formulas include $s=0,1$ by omitting empty pieces.

## 2. Comparing signs

Take two distinct ordered output indices $i<l$. For fixed exterior, continuation layers and $U_x$, the event that $i$ is forced through the left mark and $l$ through the right one is constant on **each of the four cells across all shifts**. Furthermore success on $L$ implies success on $M$.

To see this, at $i$ compare the left mark to every strictly earlier origin and to the right mark. At $l$ compare the right mark to the left mark and to every strictly later origin. Require accessibility of the indicated mark and strict wins in all these comparisons with accessible rivals. These comparisons suffice. For example, if an origin beyond both marks competes at $i$, exchange with the path from the right mark to $l$. Its score at $l$ would exceed the right mark since the right mark at $i$ was strictly below the left mark. This is impossible. The exchange supplies accessibility of the right mark at $i$ if previously in doubt. The comparison with origins to the left at $l$ follows in the same way by crossing with the path to $i$. This proof only compares the scores from individual origins and allows ties within each origin.

All comparisons against earlier origins use $u-s$ plus an integer. Those against later origins use $v$ plus an integer. All cross-mark comparisons use $w$ plus an integer. These quantities stay in their respective unit intervals on each cell. From $L$ to $M$ the second one increases and the first and last stay in their old unit intervals. This proves the claims. The distinction between the two exterior sides is important since $u$ itself may cross zero inside $M$.

Take a test $F$ of finitely many heights, invariant under common translation and with continuous bounded partial derivatives. At a station $j$ require
$$
             \partial_l F\ge0\quad(l>j),\qquad
             \partial_l F\le0\quad(l<j).
$$
We will use families for which the absolute value of each such partial is either identically zero or changes by factors in $[e^{-\rho},e^\rho]$ when all the tested heights change by at most four, where $\rho$ can be taken arbitrarily small at large scale. The positive-order integrand $\mathcal A_j$ in (T13) is a sum of these absolute partials, with each one restricted to the success just checked for the pair $j,l$ in increasing order. Indeed the marked classes are ordered and the derivative at $j$ cannot occur in the opposite class. Over all the compared cells the inputs in (T24) change by at most three at every site, so the same is true of the outputs by nonexpansion.

Choose $\delta,\gamma$ fixed with
$$
 0<\delta<1/2,\qquad \gamma>0,\qquad
                2\theta-1+2\delta-\lambda\gamma>0 .
 \tag{T26}
$$
For the three shifts $s=0,1/2,1$ respectively use coefficients
$$
         \alpha_0=1-3\delta+\gamma,\qquad
         \alpha_{1/2}=4\delta,\qquad
         \alpha_1=-\delta-\gamma .
$$
They sum to one, and their first and second moments are $\delta-\gamma$ and $-\gamma$. We linearly combine **the identities**, before taking signs. The signed twice-areas including densities from the table after this combination are
$$
   \lambda\theta(1+2\delta),\quad
   \lambda\theta(1-2\delta+\gamma),\quad
   -\lambda^2(1-2\delta+\gamma),\quad
   \theta^2\gamma                                      \tag{T27}
$$
in order $M,N,L,H$, with the same presence restrictions. The first coefficient exceeds the absolute value of the third since the difference is $\lambda(2\theta-1+2\delta-\lambda\gamma)$. The other two positive coefficients are strictly positive. For each derivative and fixed data, when some cell succeeds the sum restricted to successful cells is therefore bounded below by a fixed positive number. If none succeeds the contribution is zero. To use the actual derivative, factor out its absolute value at any one successful point. The error after factoring is at most $C(e^\rho-1)\sum_s|\alpha_s|$ by the bounded total unsigned areas at the three shifts. Thus for $\rho$ sufficiently small the sign is still nonnegative. The same sign applies with the derivative constant.

Consequently the linear combination of positive-order integrals at the final cut minus their initial images is nonnegative in expectation for every finite number of steps. For negative order it is nonpositive, by reflection and negation of the test. The same combinations at stationarity hold with the initial terms replaced using (T14) at each shift. For a shift $s$, its endpoint mean is $\mu_i+s$ in the respective ordering, with $\mu_1=b(d)+d$, $\mu_2=b(d)$. The initial term after subtracting the two orderings and summing the coefficients is exactly $d\,\mathbb E F(H)$. All these results follow by summing (T13) on the coupled ordinary profiles after the harmless changes of common pin, and passing to the depth limit only in the two boundary terms.

## 3. Applying the three tests

We spell out how the new signs supply the hypotheses of [129, §1](../129-two-point/proof.md). Define
$$
 C_{\delta,\gamma}(d)
   =\mu_1^2+\mu_2^2+2(\delta-\gamma)(\mu_1+\mu_2)-2\gamma
   =\sum_s\alpha_s\big((\mu_1+s)^2+(\mu_2+s)^2\big). \tag{T28}
$$
Under (T21) choose
$$
              (1-2\theta)^+<2\delta<a_* .
$$
This is possible with $\delta<1/2$ since $a_*\le1$. Take $\gamma>0$ small enough for (T26) and for
$$
 C_{\delta,\gamma}(0)=2a_*(a_*-2\delta)+2\gamma(2a_*-1)>0 .
$$
The coefficient is therefore bounded below on a closed neighborhood of zero by continuity. Work on a smaller open neighborhood within this one. No zero exclusion is needed for the stationary moments, the age bound and the characteristic height bounds of 93 and 94.

**Increment tails.** For $i=0,l=k$, each $0<j<k$, use $F(h)=\varphi((h_k-h_0-dk)/\sqrt k)$ with $\varphi$ as in 126 §2, or affine increasing. The absolute partials have the ratio bound with $\rho\le8\operatorname{Lip}(\log\varphi')/\sqrt k$ in the nonaffine case. At shift $s$ replace both velocities $P_j,R_j$ of (T19) by $P_j+s,R_j+s$. Their difference is unchanged. Apply the expansion of (T19) to the combined inequality. All Taylor errors are uniform over the three fixed shifts, and the mean ergodic replacements simply add $s$ to each mean. Thus (T20) holds with $C_{\delta,\gamma}(d)$ in place of $\mu_1^2+\mu_2^2$. The same subsequence argument there with a compactly supported derivative plus the small strictly positive derivative gives (D3), and the affine test gives the lower bound by $C_{\delta,\gamma}(d)$ on the variance divided by length in the lower limit. As in 129 the tails yield (D1)–(D2) and all the geometry of 96.

**Peak test.** Use the functions $F_j$ of [127, §4](../127-accumulation/proof.md) for each fixed soft parameter $\tau$. Products in (P25) have the required signs and ratio bound with $\rho=16\tau/\sqrt w$. At shift $s$ both velocities in (P26) increase by $s$, so the telescoping first term is unchanged. On the second line use the same two mean replacements at each fixed shift, now with the shifted means. Hence the coefficient of the pair sum in (P27) is $C_{\delta,\gamma}(d)$, bounded below as required. Errors still vanish at fixed cardinality and fixed soft parameter. The integration in a group offset, reduction to representatives, and coloring in 127 use only (P27) and the centered upper bounds. This proves (P17).

**Averaged single seeds.** In [128, §1](../128-double/proof.md) the derivatives on either list at a gap edge are signed products of a soft probability and $\psi$. Their ratio bound now has $\rho=8/a+8\tau$, tending to zero for the indicated choices there. The finite-cutoff seeds still have integer differences on each ordinary profile in its own pin. At each shift one may take the low value to $-\infty$ in the boundary terms as in 128, since only three shifts are involved. In the initial image calculation of 128 §2 both endpoints $dr+C_{r-1,j}, dr+C_{r,j}$ acquire the **same** extra height $s$ besides the common height from the further layers. The two moves still involve only the old seed and its one neighbor, with the return move changing the old seed by at most one in absolute value. The bound on $\phi(Y)$ between the two pure seeds uses arbitrary common constants on each of the two profiles. Thus the initial term in the difference is the same $d\langle\phi(Y)\rangle+O_B(a/A)$ at each shift. This proves the combination of the left sides of (A14) has the same lower bound up to the fixed absolute sum of coefficients.

On the final edges $P_i^\pm$ and $\overline P^\pm$ acquire $s$. Each $\Delta_D$ acquires exactly $s$ because the same shift is added at every site of that changed list. The argument $Y$ at the old endpoint is unchanged. Hence (A17) is unchanged and (A15)–(A16), (A18) apply with velocities and their means increased by $s$. Taylor expansion in 128 §4 gives, after the signed sum,
$$
          C_{\delta,\gamma}(d)\langle\psi(Y)\rangle
                 \le C_B(a/A+W^{-1/2000}).
$$
This uses the expansion of each expression before taking the inequality, so it is valid for negative coefficients as well. This supplies the third hypothesis. The proof of the auxiliary moment and average bounds in 128 uses 93–96, now available at the new labels, and the bounded fresh weight. It uses no previous two-point sign.

Thus 129 §1 applies around zero. Away from zero apply 114 and 116. The conclusions agree on the overlap because the directional limits are the same and the variance determines the diffusivity. Every supporting label has a unique contact, so $f$ is strictly concave. To get (T22) at zero take $\gamma\downarrow0$ first with fixed $\delta$ as above, then let $2\delta\downarrow(1-2\theta)^+$. Only the affine bound at that one label is used in this limit.

## 4. An explicit interval

For $\theta\le1/2$ it suffices by monotonicity to upper bound the shape at upper probability $1/2$. From one site count the next two arriving layers. The two extreme endpoints at distance two steps each have probability $1/4$ of score zero. The middle one has probability $(1/2)(1-1/4)=3/8$ by its own weight and the better of the two parents. Thus for $\beta=\log48$, writing $L_2(i)$ for the maximum arriving score at endpoint $i$,
$$
               \mathbb E\sum_i e^{\beta L_2(i)}
                     \le 7/8+3e^{-\beta}=15/16.
$$
At successive pairs of layers bound the exponential of the maximum over intermediate sites by the sum over those sites. By independence of future layers and translation this gives $\mathbb E\sum_i e^{\beta L_{2n}(i)}\le(15/16)^n$. Markov's inequality with an arbitrarily small fixed slack and summation over $n$ imply
$$
                  \max f\le -\log(16/15)/(2\log48).
$$
Indeed the bound is simultaneous over all endpoints at those times, and the change of endpoint convention costs at most one. This proves (T21) on the part of (T23) at or below one half. Above it, (T21) follows from subcriticality. This completes the proof.

The argument gives no conclusion through zero when $a_*\le1-2\theta$. In particular the three-shift sufficient condition is not automatic for all two-point laws.

For instance, with values $0,1$ use ten steps to the diagonal point $(5,5)$, counting arrivals. A path can take in any one of the 35 sites other than the start in the square. Its expected optimal score is at least $1-(1-\theta)^{35}\ge35\theta-595\theta^2$. Concatenating such blocks gives $f_{0,1}(1/2)\ge(35\theta-595\theta^2)/10>2\theta$ for $0<\theta\le1/50$, which violates (T21). This tests the sufficient condition only.
