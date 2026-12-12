# Initial axis runs and Busemann increments for weights with a finite moment

Use vertex LPP, counting the initial vertex and omitting the last. Let $(\omega_x)_{x\in\mathbb Z^2}$ be i.i.d., with $\mathbb E|\omega_0|^r<\infty$ for a real $r>5$, and mass at the essential supremum less than the threshold $p_c$ of directed site percolation. This mass is zero for unbounded upper support. Use both-sided truncations $\omega^{M}=(-M)\vee(\omega\wedge M)$ for $M\ge M_0$ with $M_0$ large enough to ensure positive variance bounded away from zero and subcritical top mass. Indeed the new mass in an upper tail tending to zero is eventually subcritical, and a bounded upper endpoint is eventually unaffected. We allow $M=\infty$ for ordinary passage times. Write $L_M,g_M,f_M(v)=g_M(v,1-v),m_M,\sigma_M$ for passage time, homogeneous shape, shape on the unit simplex, weight mean and weight standard deviation. Define
$$
 b_M(d)=\max_{0\le v\le1}\{f_M(v)-dv\},\qquad
 \mu_M(d)=(b_M(d)+d,b_M(d)).
$$
For finite $M$ take the stationary field $B_M^d$ from [93, Theorem 1](../93-bounded/proof.md) at any contact of this plane. Write $R_i$ for the greatest number of initial consecutive edges from zero along $e_i$ with $B_M^d(x,x+e_i)=\omega^M_x$, possibly infinity.

**Theorem 1.** For each compact set of $d\in\mathbb R$ and $\eta>0$, there is a constant $C$ independent of $M<\infty$ such that for $K,u\ge1$,
$$
 \mathbb P(R_1\vee R_2\ge K)\le C K^{2-r+\eta},\qquad
 \mathbb P\left(\max_i|B_M^d(0,e_i)|>u\right)\le C u^{1-r+\eta}.
 \tag{T1}
$$
In particular the edges have uniform moments of every order less than $r-1$. On each countable set of labels one can take subsequential joint stationary limits with the original weights, recovering them, ordered in $d$, with means $\mu_\infty(d)$ and the same bounds (T1). This assertion about the limits does not include ergodicity, uniqueness or identification with point-to-point limits.

The proof uses the finite horizon construction in [01](../01-moments/proof.md). Uniformity over the cutoff and the additional power of $u$ in the edge tail will both matter. We give the estimates for the ordinary passage times first.

## 1. Ordinary passage times

For small fixed $0<\epsilon<1/16$ and any square of side $n\ge2$ in the lattice, uniformly in $M\le\infty$,
$$
 \begin{split}
 &\sup_{x\le y}\mathbb E|L_M(x,y)-g_M(y-x)|\le C n^{1-\epsilon},\\
 &\mathbb P\left(\max_{x\le y}|L_M(x,y)-g_M(y-x)|>C n^{1-\epsilon}\right)
      \le C n^{2-r+2r\epsilon}.
 \end{split} \tag{T2}
$$
The supremum and maximum are over pairs in the square.

Here are details, including the deterministic bias. For nonnegative i.i.d. marks with tail probability $p$ at a threshold, the largest number $N$ of distinct sites above threshold on a coordinatewise chain in the square satisfies
$$
 \mathbb P(N\ge l)\le \left(Cn\sqrt p/l\right)^{2l},
 \qquad \mathbb E N\le C n\sqrt p.
 \tag{T3}
$$
Indeed each of the two weakly increasing coordinate lists gives at most $\binom{n+l}{l}$ choices for integer $n$ and $l\le2n+1$, with larger $l$ impossible. Use independence for distinct sites and sum the geometric tail from $2Cn\sqrt p$ upwards. When $Cn\sqrt p<1/2$, sum directly from $l=1$. In particular if the marks have $q$-norm $D$ for some $q>2$, the expected maximum chain sum is at most $C_q nD$, by integration of the count bound split at $D$. The expected maximum chain sum of $|\omega|{\bf1}_{|\omega|>a}$ is at most $C n a^{1-r/2}$ for $a\ge1$, using the count at $a$ and integration above it.

Clip at a fixed $a\ge1$ in absolute value, also retaining any smaller cutoff $M$. For this bounded model use $\phi_j(i)=\mathbb E L(0,(i,j-i))$. The sequence in $i$ is concave. Take starting vertices $0,(1,-1)$ and targets $(i,j-i),(i+1,j-i-1)$. The crossed maximizing paths intersect and can exchange tails. The sum for the aligned assignments is at least the crossed sum. Take expectations and use translation invariance to get $2\phi_j(i)\ge\phi_j(i-1)+\phi_j(i+1)$ for $1\le i<j$. Splitting at level $j$ and maximizing through the possible intermediate sites gives
$$
 0\le\phi_{2j}(2i)-2\phi_j(i)\le C a\sqrt{j\log(2j)} .
$$
The lower bound uses the central split. Every split has mean at most $2\phi_j(i)$ by concavity. Its fluctuation has tails bounded by $2\exp(-c t^2/(ja^2))$ by bounded differences on the $2j$ independent levels. Integrate the union bound over at most $j+1$ choices. Doubling repeatedly, dividing by the dilation factor and summing gives the same upper bound with a larger constant for the difference of shape and $\phi_j(i)$. Here the shape of the bounded model is as in [93, §1](../93-bounded/proof.md), or follows by superadditivity on rational rays and the entropy bound at the axes there.

Comparing two cutoffs above $a$ along paths by (T3), dividing by distance and passing to the limit on rational rays gives uniform difference at most $C a^{1-r/2}$ on the unit simplex, by continuity. This defines the continuous concave limiting shape at $M=\infty$. Now take $a=n^{1/4}$. The expected tail, the shape comparison, the bounded bias and the expected centered fluctuation give the first estimate of (T2), including the original law. For the second, bounded differences at threshold $n^{1-\epsilon}$ for the clipped variables have superpolynomially small failure probability even after summing over all pairs. Outside probability $C n^{2-r+2r\epsilon}$ all marks $|\omega|$ in the square are at most $n^{1-2\epsilon}$. At dyadic thresholds $b=2^j a$ from $a$ up to that bound, (T3) gives counts at most
$$
 C(n b^{-r/2}+n^{\epsilon/2})
$$
simultaneously except with superpolynomially small probability. Summing twice threshold times count costs at most $C(n a^{1-r/2}+n^{1-3\epsilon/2})$. This proves (T2). It also identifies the limiting shape with the almost sure ordinary shape, by applying (T2) on dyadic boxes.

## 2. Near an axis

Uniformly in $M\le\infty$ we have, for an absolute constant $\gamma>0$,
$$
 f_M(v)=m_M+\sigma_M(\gamma\sqrt v+o(\sqrt v))\quad(v\downarrow0).
 \tag{T4}
$$
Only a leading term is needed. We include an argument to obtain uniformity without a strong approximation rate.

For independent standard Brownian motions $B_i$ let
$$
 P(k,t)=\max_{0=s_0\le s_1\le\cdots\le s_k=t}
 \sum_{i=0}^{k-1}(B_i(s_{i+1})-B_i(s_i)).
$$
The expectations of $P(k,k)$ are superadditive by concatenation. They are at most $Ck$ by dividing each column into unit time intervals, bounding the oscillation in each by twice the supremum of the absolute increment from its left endpoint and applying (T3) with $q=4$. The visited column-interval pairs form a chain and the marks are independent. Also $\mathbb E P(2,2)>0$ by selecting the better of two independent increments of length two. Thus $\mathbb E P(k,k)/k\to\gamma\in(0,\infty)$ and $\mathbb E P(k,t)=\sqrt{t/k}\,\mathbb E P(k,k)$.

Write $X=(\omega^M-m_M)/\sigma_M$. Couple a block of $R$ independent copies and a standard Brownian motion on $[0,R]$ so that
$$
 \left\|\sup_{0\le t\le R}
  \left|\sum_{i=0}^{\lfloor t\rfloor-1}X_i-B(t)\right|\right\|_3=o(\sqrt R)
 \tag{T5}
$$
uniformly in $M$. To see this, scale time by $R$ and space by $\sqrt R$. At a fixed grid of $h$ equal subintervals in $[0,1]$ the partial sums converge in distribution to the Brownian vector uniformly along arbitrary sequences of $M$. This follows by independence on disjoint blocks and the expansion $1-z^2/(2R)+O_z(R^{-3/2})$ of the characteristic function of $X/\sqrt R$ at fixed $z$, using a uniform third moment. Couple the grid vectors to within any prescribed accuracy with failure probability tending to zero up to an arbitrarily small constant. Indeed partition a large box into finitely many small cubes with Gaussian-null boundaries, match the common masses in each cube and complete the coupling of the residual laws. Omit the deterministic value at time zero. Sample the paths given these grid cells with their conditional laws. The fourth moment of the maximum absolute partial increment on each subinterval after scaling is at most $C(h^{-1}+R^{-1})^2$ by the fourth moment of a sum and the martingale maximal inequality, and at most $C h^{-2}$ for Brownian motion. Their sum over the grid tends to zero as $R\to\infty$ followed by $h\to\infty$. This makes the supremum error small in probability by successive choices. The full maxima have uniformly bounded fourth moments, giving (T5) by uniform integrability, choosing couplings with errors approaching the infimum.

For fixed small $v$ take $R=\lceil 1/v\rceil$. Use independent copies of (T5) in the successive vertical blocks of each column and concatenate the Brownian pieces. Take $k=\lfloor Nv\rfloor$, $n=N-k$. A path from zero to $(k,n)$ is specified by integer split times $0=s_0\le\cdots\le s_{k+1}=n$. It uses in column $i$ the vertical sum over $[s_i,s_{i+1})$, and for $i<k$ one further weight at $s_{i+1}$ for the horizontal step. Compare its standardized score with $P(k+1,n)$. We can use the same split times in the continuous problem and round down in the other direction. Within a block the difference for a vertical interval is bounded by twice the supremum in (T5), since the Brownian endpoints compare directly with the rounded partial sums. The extra horizontal charge is bounded by the block maximum of $|X|$, of third norm at most $C R^{1/3}$. Use the blocks met by each closed time interval in its column, counting an endpoint at a multiple of $R$ also in the block starting there. These pairs form a chain even at repeated split times. Thus the absolute difference of the optimal scores is at most the largest chain sum in a rectangle of sides $k+1,\lfloor n/R\rfloor+1$ of independent marks of third norm $o(\sqrt R)$. Its expectation by (T3) is at most $C(k+1+n/R)o(\sqrt R)$. Divide by $N$ and pass to $N\to\infty$ at fixed $v$ using (T2). The Brownian term gives $\gamma\sqrt{v(1-v)}$ and the error is $o(\sqrt v)$ as $v\downarrow0$. This proves (T4).

For $d$ in the prescribed compact set, all maximizing fractions for $b_M(d)$ belong to $[\delta,1-\delta]$ for some $\delta>0$ independent of $M$, by (T4) and reflection. Indeed the value strictly exceeds the endpoint values by a uniform amount by testing near each end. The same separation follows for the two means above $m_M$. Conversely, every supporting slope on a compact subinterval of $(0,1)$ is uniformly bounded by concavity and (T2) or (T3). The two corresponding means exceed $m_M$ by a uniform positive amount. In particular all fields in Theorem 1 for finite $M$ are available from 93.

## 3. An unconditional test at a distant level

For finite $M$, put $B=B_M^d$. For some $a,c>0$ independent of $M,d$,
$$
 \mathbb P\{B(0,l e_2)\le (m_M+2a)l\}\le C l^{-c},\qquad l\ge1 .
 \tag{T6}
$$
We can take $c=\epsilon/2$. Use auxiliary fractions $s\in[\delta/4,\delta/2]$ and fields with label $f'_M(s)$. They are available by 93 and their vertical increments are smaller in the weak order, by crossing. Write $h(s)$ for their means and $B_s$ for the fields. By §2 choose $a$ so that $h_2(s)-m_M\ge4a$. By domination of ordinary passage and the first bound of (T2),
$$
 \mathbb E|B_s(0,z)-h(s)\cdot z|\le 2(h(s)\cdot z-g_M(z))+C|z|_1^{1-\epsilon}.
$$
For $n=\lceil l^{1+\epsilon/2}\rceil$, use $z=(\lfloor sn\rfloor,n-\lfloor sn\rfloor)$ and $z'=z+l e_2$. Both horizontal fractions belong to $[s-(l+1)/n,s]$. With $u=(l+1)/n$, for large $l$ the two tangent errors are bounded by $C(l+1)(f'_M(s-u)-f'_M(s))$, by concavity. Integrated over the interval of $s$, the derivative difference costs at most $Cu$ by translation and the uniform interior bound. Choose one $s$ with sum of tangent errors at most $C(l+1)^2/n$. Subtract the cocycles and use stationarity to bound $\mathbb E|B_s(0,l e_2)-lh_2(s)|$ by $C l^{1-\epsilon/2}$. Monotonicity and Markov's inequality prove (T6). There is no integration of a random family in this argument.

## 4. Propagating a straight start

Fix $A>1$ large enough that $Ac>r+1$. For integer $K\ge2$ put $J=\lceil(A-1)\log_2 K\rceil$, $n_j=2^j K$ and $T=n_J$. Take (T2) simultaneously on the squares $[0,2n_j]^2$, $0\le j<J$. Outside probability $C K^{2-r+2r\epsilon}$, the deviations are at most $C_* n_j^{1-\epsilon}$ for a fixed $C_*$. Denote by $E_K$ the event some deviation exceeds $(C_*+2)n_j^{1-\epsilon}$. We keep slack between the two constants.

On $E_K^c$ every optimizing path from zero to level $T$ starting with $K$ vertical steps has horizontal fraction $o(1)$ at level $T$, uniformly as $K\to\infty$. In fact for its fractions $p,q$ at adjacent levels $n_j,2n_j$, equality along this path and the three shape estimates give
$$
 2 f_M(q)-f_M(p)-f_M(2q-p)\le C n_j^{-\epsilon}.
 \tag{T7}
$$
For $q\ge p$ the left hand side is nondecreasing in $q$ by concavity. Fix $\kappa>0$ so small that $(A-1)\log_2(1+\kappa)<\epsilon$. If $p\le q/(1+\kappa)$ and $0<q\le q_0(\kappa)$, the left hand side is at least $c_\kappa\sqrt q$ by (T4), since $2-\sqrt x-\sqrt{2-x}$ is bounded below by a positive constant on $[0,(1+\kappa)^{-1}]$. When $p\le q_0/(1+\kappa)$ comparison first at $q_0$ rules out $q\ge q_0$ for large $K$. Thus the next fraction is at most $(1+\kappa)p+C_\kappa n_j^{-2\epsilon}$, also when it decreases. Starting at zero, iteration gives at most $C_\kappa(1+\kappa)^J K^{-2\epsilon}\le C_\kappa K^{-\epsilon}$ throughout, validating the cutoff on $p$.

If $R_2\ge K$, extend the recovering path to level $T$. It is optimizing. At its endpoint $y$, on $E_K^c$ we have $l e_2\le y$ with $l=\lfloor T/2\rfloor$ for large $K$. Consequently
$$
 B(0,l e_2)=L_M(0,y)-B(l e_2,y)\le L_M(0,y)-L_M(l e_2,y)
 \le m_M l+o(T).
$$
The last bound uses (T2) on the final square as imposed by $E_K^c$, and (T4) at the two fractions tending uniformly to zero. In particular, with $F_K$ denoting the low-height event in (T6) at this $l$,
$$
 \{R_2\ge K\}\subset E_K\cup F_K,\qquad
 \mathbb P(E_K)\le C K^{2-r+2r\epsilon},\quad
 \mathbb P(F_K)\le C K^{-Ac}. \tag{T8}
$$
These inclusions are for $K$ above a fixed constant. This proves the run bound after choosing $\epsilon$ small and reflecting.

## 5. Recovering the extra power for an edge

We bound the positive tail of $I=B(0,e_1)$. If $R_2=k<\infty$, recovery at the first nonvertical step and domination along the other column give
$$
 I\le \omega^M_{k e_2}+\sum_{j<k}(\omega^M_{j e_2}-\omega^M_{e_1+j e_2}).
 \tag{T9}
$$
The sum starts at $j=0$. Take $K=\lceil u^{3/2}\rceil$. By (T8) the case $R_2\ge K$ costs at most $C u^{1-r}$ for $\epsilon$ sufficiently small since $3(r-2)/2>r-1$ for $r>4$.

In the two columns clip again in absolute value at $w=u^{1-\epsilon}$. For these clipped variables the partial sums of differences in (T9) are centered sums of independent variables bounded by $2w$ with uniformly bounded variances. Bernstein's inequality and a union bound give probability at most
$$
 2K \exp\{-c' u^2/(K+wu)\}
$$
of a sum above $u/2$ for some $k<K$. The last single clipped weight is at most $u/2$ for large $u$. It remains to pay for an unclipped value $|\omega^M|>w$ **up to** height $R_2$ on these two columns.

For $j<\lceil u\rceil$ the union bound costs $C u^{1-r+r\epsilon}$. For other heights use dyadic ranges $H\le j<2H$ with $H=2^i\lceil u\rceil<K$. We require $R_2\ge H$, so pay for $F_H$ once by (T8). Values above $H^{1-\epsilon}$ in absolute value in these ranges cost in total at most $\sum_H C H^{1-r+r\epsilon}$. For a fixed site $z$ in the indicated columns and range, put $D_z=\{w<|\omega^M_z|\le H^{1-\epsilon}\}$. Then
$$
 \mathbb P(E_H\cap D_z)\le C H^{2-r+2r\epsilon}\mathbb P(D_z). \tag{T10}
$$
Indeed replace just this site by a fresh copy and require its absolute value to be at most $H^{1-\epsilon}$, of probability at least $1/2$ independently of the event on the left. Every ordinary passage time changes by at most $2H^{1-\epsilon}$ on this intersection. Thus the new configuration fails the ordinary tests with constant $C_*$ for start length $H$. It has the product law and is independent of $D_z$. This proves (T10) using the slack in §4. No conditional estimate for a stationary field is used.

Summing over at most $2H$ sites in each range costs at most
$$
 C u^{-r+r\epsilon}\sum_H H^{3-r+2r\epsilon},
$$
which is at most $C u^{1-r+r\epsilon}$ for the chosen small $\epsilon$. The sum of $\mathbb P(F_H)$ is smaller. Taking $2r\epsilon<\eta$ proves the desired positive tail. The negative tail follows from $I\ge\omega^M_0$, and the other edge follows by reflection.

## 6. Limits

Take any sequence of cutoffs tending to infinity. On a countable set of labels the ordered fields of 93 with the same weights are jointly tight on the countable product of edge and weight coordinates by (T1). Their subsequential limits inherit the local equalities for recovery, additivity and the weak order, and are translation invariant in distribution. The edge means converge to $\mu_\infty(d)$ by uniform integrability and uniform convergence of the shapes. The same is true of all absolute moments of order $q<r-1$ in the sense of convergence to the corresponding moments of the limit along the subsequence. The strict tail bound on edges passes by open sets. For runs we reapply §4 in the limit. Indeed the ordinary estimates hold at $M=\infty$ and (T6) passes with $a$ replaced by $a/2$, by taking a strictly larger open low-height event contained in the finite-cutoff events for large $M$. This avoids passing an upper probability bound on equality events under weak convergence. Finally, the differences on each row are independent of weights strictly below that row as in 93 §1, and the differences on an antidiagonal are independent of weights strictly southwest in level, since their point-to-point approximants for finite $M$ use only weights at that level and above. These finite-dimensional independence assertions pass to the limit.
