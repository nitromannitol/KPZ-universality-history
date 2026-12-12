# A Busemann law to which the occupation comparison applies

Set
$$
 F=q\delta_0+p\,\mathrm{Exp}(1),\qquad p=1-q,\quad 0<q<1 .
$$
For a particular law take $q=1/3$. Write $L$ for directed vertex last-passage times omitting the final vertex and $g$ for the shape. Put $f(t)=g(t,1-t)$ and
$$
 t_*=\min\operatorname*{arg\,max}_{0\le t\le1}\{ f(t)+(t-1/2)^2\},\qquad \xi_*=(t_*,1-t_*).
$$
Use the same point-to-point convention for $B=B^{\xi_*}$ as in [01](../../results/01-moments/proof.md).

**Proposition 19. Author proof, using a preprint.** This law has finite moments of all orders and no top atom, and is outside the affine geometric and exponential families. The direction $\xi_*$ is interior and lies outside every nontrivial closed flat edge. The Busemann increments exist and have every finite moment. Their horizontal sequence, read in decreasing spatial order, is the customer Palm gap sequence of a stationary ergodic causal continuous-time queue fixed point satisfying the assumptions of [Theorems 16](batch.md), [17](gaps.md) and [18](occupation.md), with $a=1/\mathbb E B(0,e_1)$ and $0<ap<1$. In particular (NU2) holds for its adjacent covariance with superpolynomial decay of $d_n$.

The main input for existence is [Janjigian, Rassoul-Agha and Seppäläinen, version 1, Theorem 2.1](../../sources/2611.33433v1.pdf). The moment argument extends the finite-moment alternative of [01](../../results/01-moments/proof.md) to this law. The comparison (NU2) does not by itself establish a covariance bound.

## Step 1. Directions and ordinary passage times

All assertions on the weight law follow directly from its positive continuous part and its atom at the origin. In particular it satisfies (A1)–(A3) of the cited preprint and (2.1) of [Georgiou, Rassoul-Agha and Seppäläinen](../../sources/1510.00859v2.pdf), abbreviated as GRS. Write $\mu=p$ and $\sigma^2=\operatorname{Var}(\omega_0)>0$. By [Martin, Theorem 2.4](../../sources/Martin.pdf), whose integrals (2.6) and (2.7) are finite here,
$$
 f(t)=\mu+2\sigma\sqrt t+o(\sqrt t)\qquad(t\downarrow0),
\tag{NV1}
$$
and symmetrically at the other endpoint. The chosen maximizer exists by continuity, and (NV1) forces it to be interior. The shape is differentiable at every interior point by Theorem 2.1 of the preprint. At $t_*$ the tangent line dominates $f(t)$ by at least $(t-t_*)^2$, proving exposure and exclusion of any nontrivial closed flat edge through it. Every interior supporting plane has both slope coordinates strictly above $\mu$ by (NV1). By GRS Theorem 3.1 and Theorem 5.2, these facts give the stationary integrable Busemann cocycle in the selected direction with mean vector $\nabla g(\xi_*)$, recovering the weights and dominating ordinary last-passage times. They also give the coupled family of monotone cocycles for comparing with auxiliary directions below. The point-to-point limits are functions of the i.i.d. environment in the respective future quadrants and thus ergodic under horizontal translations.

We give details of the adjustment for unbounded weights. For $M\ge3$ let $L_M,g_M$ be the truncated passage times and shape for $\omega\wedge M$. The excess $(\omega-M)^+$ is rate-one exponential with probability $r=p e^{-M}$ and zero otherwise. For $z$ of level $n=|z|_1\ge1$, let $H$ be the maximum excess sum on paths to $z$. The positive visited sites form a chain of distinct sites ordered in both coordinates. The number of such chains of $k$ sites in $[0,n]^2$ is at most $\binom{n+k}{k}^2$, by permitting arbitrary weakly increasing coordinates. Include the empty chain. Therefore
$$
 \mathbb E e^{H/2}\le\sum_{k\ge0}\binom{n+k}{k}^2(2r)^k
 \le(1-\sqrt{2r})^{-2(n+1)}.
$$
The factor $2r$ is the expected exponential of half the excess times the indicator of positivity. Jensen now gives $\mathbb E H\le C(n+1)e^{-M/2}$. Since $0\le L-L_M\le H$, passage to multiples of $z$ and the shape limits give $0\le g(z)-g_M(z)\le C n e^{-M/2}$.

For any fixed $D>1$ take $M=(D+5)\log(2n)$, enlarged to 3 if necessary. By [R19, Lemma 4.1(1), (PV16)](../../inputs/work/numerics-busemann-brownian/neon-open-questions/power-variance/REPORT.md), $g_M(z)-\mathbb E L_M(0,z)$ is between zero and $104 M\sqrt{n\log_2(2n)}$. Changing one antidiagonal changes $L_M$ by at most $M$, and there are $n$ independent antidiagonals. Bounded differences, the probability at most $(n+1)^2e^{-M}$ of any truncation in the box, and the shape comparison consequently give
$$
 \begin{split}
 \mathbb P(|L(0,z)-g(z)|> C_D\sqrt n\log^{3/2}(2n))&\le C_D n^{-D},\\
 \mathbb E|L(0,z)-g(z)|&\le C\sqrt n\log^{3/2}(2n).
 \end{split}\tag{NV2}
$$
For the second assertion use the bound on $\mathbb E H$ and integrate bounded differences at a fixed $D$.

## Step 2. Recovering runs and moments

Here are the details so the loss of logarithms in (NV2) is explicit. Select $s\in(0,t_*)$ at which the monotone derivative of $f$ is differentiable with finite derivative. Then with $h=\nabla g(s,1-s)$ the upper tangent error near $s$ is at most $C_s|t-s|^2$. For the cocycle $B_s$ we have
$$
 \mathbb E|B_s(0,z)-h\cdot z|
 \le 2(h\cdot z-g(z))+C\sqrt n\log^{3/2}(2n)
$$
by $B_s(0,z)\ge L(0,z)$, its mean and (NV2). Take $n=\lceil\ell^{4/3}\rceil$, $z=(\lfloor sn\rfloor,n-\lfloor sn\rfloor)$ and $z'=z+\ell e_2$. Each tangent error is at most $C_s(\ell+1)^2/n$ for large $\ell$. Subtraction, stationarity and additivity give
$$
 \mathbb E|B_s(0,\ell e_2)-h_2\ell|\le C_s\ell^{2/3}\log^{3/2}(2\ell).
$$
With $\eta=(h_2-\mu)/4>0$ the vertical monotonicity of GRS Theorem 5.2 now gives
$$
 \mathbb P(B(0,\ell e_2)\le(\mu+2\eta)\ell)
 \le C_s\ell^{-1/3}\log^{3/2}(2\ell).
\tag{NV3}
$$

Let $K$ be a large integer and fix any large $A>1$. Put $J=\lceil(A-1)\log_2 K\rceil$, $n_j=2^j K$, $0\le j\le J$. Apply (NV2) simultaneously to $L(0,x),L(x,y),L(0,y)$ for all comparable sites $0\le x\le y$ on levels $n_j,2n_j$ with $j<J$. There are $O(n_j^2)$ pairs at each scale. The resulting exceptional probability is $O_D(K^{2-D})$ for arbitrary fixed $D>3$. For a geodesic through $x,y$ put $u=x_1/n_j$, $v=y_1/(2n_j)$. Additivity of $L$ along the geodesic gives
$$
 0\le 2f(v)-f(u)-f(2v-u)\le C_D n_j^{-1/2}\log^{3/2}(2n_j).
$$
For fixed $u$ the left expression increases weakly for $v\ge u$ by concavity. Choose $\epsilon>0$ with $(A-1)\log_2(1+\epsilon)<1/4$. There is $v_0>0$ small enough that the expression is at least $c_\epsilon\sqrt v$ whenever $0<v\le v_0$ and $0\le u\le v/(1+\epsilon)$. This follows from (NV1) by the positive minimum of $2-\sqrt w-\sqrt{2-w}$ over $0\le w\le1/(1+\epsilon)$.

For any geodesic initially vertical for $K$ steps, the fraction at level $K$ is zero. Up to the first crossing of $v_0$, cap the new fraction at $v_0$ if necessary. The preceding inequalities imply a recursion with new fraction bounded by $(1+\epsilon)$ times the previous fraction plus $C_{D,\epsilon}n_j^{-1}\log^3(2n_j)$. Iteration gives an upper bound
$$
 C_{D,\epsilon,A}(1+\epsilon)^J K^{-1}\log^3(2K)=o(1).
$$
This excludes the crossing and bounds the terminal fraction by $o(1)$ uniformly.

On the event that $B$ recovers the weights for $K$ initial vertical steps, extend that segment along recovering edges to level $T=n_J$ with endpoint $y$. This gives a geodesic and $B(0,y)=L(0,y)$. Outside the preceding exceptional event the endpoint has horizontal fraction $o(1)$ and $L(0,y)\le T(\mu+\eta)$ for all large $K$ by (NV2) in the last scale comparison. Choose a fixed small $\delta>0$ with $\mu+\eta<(1-\delta)(\mu+2\eta)$. With $\ell=\lfloor(1-\delta)T\rfloor$ the nonnegativity of the cocycle gives $B(0,\ell e_2)\le B(0,y)\le\ell(\mu+2\eta)$ for large $K$. By (NV3) and $K^A\le T\le 2K^A$ the probability of that initial run is at most
$$
 C_D K^{2-D}+C_{s,A} K^{-A/3}\log^{3/2}(2K).
$$
Both exponents can be made arbitrarily negative. The same proof with the axes interchanged bounds initial horizontal runs.

If the vertical run has length less than $K$, a recovering horizontal step after it and nonnegativity imply $B(0,e_1)\le\sum_{j=0}^{K-1}\omega_{j e_2}$. For a tail argument at level $u$, take $K=\lfloor u/4\rfloor$ for large $u$. The probability that this sum exceeds $u$ is exponentially small by the exponential moment at $1/2$ bounded by two. Together with the run bound and its horizontal version this proves all finite moments.

## Step 3. Customer and time stationarity

For $x_i=-i e_1$ put
$$
 H_i=B(x_i+e_2,x_i+e_1+e_2),\quad Y_i=B(x_i,x_i+e_1),\quad
 J_i=B(x_i,x_i+e_2),\quad W_i=\omega_{x_i}.
$$
The sequence $H$ is independent of $W$ by the future-quadrant construction. Recovery and additivity give
$$
 J_i=W_i+(J_{i-1}-H_i)^+,\qquad
 Y_i=W_i+(H_i-J_{i-1})^+ .
$$
By stationarity $Y$ has the same sequence law as $H$. Put $A_0=0$, $A_i-A_{i-1}=H_i$, and $B_i=A_i+J_i$, using $B_i$ only for a customer epoch. The recurrence is $B_i=\max(B_{i-1},A_i)+W_i$. The two epoch sequences tend to the respective infinities in both directions by ergodicity, with common linear growth $1/a=\mathbb E H_1>p$. Indeed $J_i/|i|\to0$ by integrability, stationarity and Borel–Cantelli. This also shows causality. On iterating the recurrence backward from any $i$ the term coming from the initial $B_{i-k}$ plus the intervening services tends to minus infinity by the ergodic theorem. Hence $J_i$ is a function of arrivals and services through index $i$. All queues are finite at deterministic times by the growth of both epoch sequences.

Define the law at a stationary time by the expectation of a bounded test $F_0$ of the unrooted marked process
$$
 a\,\mathbb E^\circ\int_{A_0}^{A_1} F_0(\theta_t\omega)\,dt .
\tag{NV4}
$$
Here $\mathbb E^\circ$ refers to the index-stationary construction, $\theta_t$ puts the origin at $t$, and $\omega$ in (NV4) denotes the entire queue history. The formula is normalized since $\mathbb E^\circ H_1=1/a$. It is invariant under translation by any real $s$ since the integrals over $[A_1,A_1+s]$ and $[A_0,A_0+s]$ have equal expectations by customer stationarity, with oriented intervals for $s<0$. The arrival law is ergodic under the time shifts, since a shift-invariant event pulls back to a customer-shift invariant event in the ergodic input. Equivalently for invariance up to null sets take the invariant version obtained by time averaging the event indicator. The services remain independent i.i.d. marks under (NV4) conditional on the arrival process since the interval and rooting shift depend only on arrivals. This means independence in chronological customer order, including any tie ordering already fixed.

For the Palm formula, take a bounded nonnegative test of a rooted customer and all relative epochs. In (NV4) sum this test over all $i$ with $A_i-t\in[0,1)$. Shifting the customer index from $i$ to zero sends the integration interval for $t-A_i$ to $[A_{-i},A_{1-i})$. These intervals partition the real line, ignoring zero lengths. Summing over $i$ leaves the length of $(-1,0]$, giving $a$ times the rooted expectation. This proves the arrival intensity and Palm identification, also for simultaneous customers. The event process with batches is simple and locally finite, of positive finite intensity since the customer intensity is positive finite. Replacing the interval $[A_0,A_1]$ in (NV4) by $[B_0,B_1]$ leaves the expectation unchanged because the two end corrections from $A_i$ to $B_i$ agree in expectation and $\mathbb E^\circ J_i<\infty$. Thus departures have the same time-stationary law as arrivals from the equality of the gap sequence laws, and their customer Palm law is as claimed. The memoryless Poisson clock and instant-mark construction of Theorem 16 is equivalent to sampling the services at activation. All its hypotheses and those of Theorems 17 and 18 now hold.

Reading the horizontal Busemann row in decreasing order does not change any contiguous sum variance, and adjacent covariance is $(V_{m+n}-V_m-V_n)/2$ in either order. Since the moment exponent $r$ in Theorem 18 is arbitrary, this completes the proof. $\square$

