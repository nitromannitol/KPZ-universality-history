# A diffusive bound for a nonintegrable Busemann process

Use i.i.d. vertex weights of density $w(x)=x e^{-x}\mathbf1_{\{x>0\}}$ on $\mathbb Z^2$. Thus a weight is a sum of two independent mean-one exponentials. This law has no top atom, all finite moments, and is neither an affine geometric nor an affine exponential. A separate test for dependence of the two Busemann increments at a corner appears below.

For comparable vertices let $L(x,y)$ be the maximum weight of an up-right path omitting $y$. Write $g$ for the shape and $f(t)=g(t,1-t)$. Choose
$$
 t_*=\max\operatorname*{arg\,max}_{0\le t\le1}
                 \{f(t)+(t-1/2)^2\},
 \qquad \xi=(t_*,1-t_*),\qquad \mu=\nabla g(\xi).
 \tag{T1}
$$
More generally the results here hold for each deterministic interior exposed direction of differentiability. The Busemann process in this note is the point-to-point limit
$$
 B^\xi(x,y)=\lim_{k\to\infty} [L(x,z_k)-L(y,z_k)]
 \quad\text{when } |z_k|_1\to\infty,\quad z_k/|z_k|_1\to\xi.
$$

**Theorem 4.** For the specified law and direction, for every $m\ge1$ and $i=1,2$,
$$
 B^\xi(0,m e_i)\ \le_{\rm cx}\ {\rm Gamma}(m,\text{rate }1/\mu_i).
 \tag{T2}
$$
In particular
$$
 \operatorname{Var} B^\xi(0,m e_i)\le \mu_i^2 m,\qquad
 \mathbb P\{|B^\xi(0,m e_i)-m\mu_i|\ge x\mu_i\}
     \le 2\exp[-c\min(x^2/m,x)]\quad (x>0).
 \tag{T3}
$$
The centered sums on either axis divided by $\sqrt n$ are tight in $D[0,1]$ with continuous limits. Their squared scaled maxima are uniformly integrable. The proof gives convergence from finite rings in the law indexed by departures, including the service weights on any fixed finite set.

The proof of the bounds uses [Theorem 1](contact.md) and [Corollary 3](counts.md). No mixing of stationary queues is assumed. This theorem gives a linear upper bound, leaving the character and nondegeneracy of the weak limits open.

## 1. Law, direction and outside inputs

We use the [Janjigian, Rassoul-Agha and Seppäläinen version 1 preprint, Theorem 2.1 and (2.4)](https://arxiv.org/pdf/2611.33433v1) for differentiability and the shape theorem in the stated convention. Its assumptions (A1)–(A3) hold by nondegeneracy, nonnegativity and the exponential tail. The almost sure shape theorem used below is uniform over endpoints going to infinity in the nonnegative quadrant. The same point-to-point shape limit in mean follows from the exponential moments here. Indeed for a segment of $l$ steps, there are at most $2^l$ paths each with moment generating function $(1-\theta)^{-2l}$ at $0<\theta<1$, giving uniform integrability after division by $l$.

In (T1) the endpoints cannot maximize. In fact $g(n,1)\ge 2(n+1)+c\sqrt n$ for all sufficiently large integers $n$. Compare the two paths from $(0,0)$ to $(n,1)$ turning only once. Apart from the common initial weight and the omitted terminal weight, each uses $n$ independent weights, with disjoint interiors. Their expected maximum exceeds the common mean by half the expected absolute difference, at least $c\sqrt n$ by the ordinary central limit theorem. The expectation gives a lower bound on the shape by concatenation. Homogeneity and symmetry show the gain over the endpoint value $2$ in $f$ dominates a constant times the distance to the endpoint along a sequence approaching it. This proves interiority. Differentiation at the chosen maximizer gives
$$
 \mu\cdot (s,1-s)-f(s)\ge(s-t_*)^2\qquad(0\le s\le1).
 \tag{T4}
$$
In particular this direction is outside every closed flat edge. Both components of $\mu$ exceed $2$ by the same near-axis lower bound and the supporting plane. This latter fact holds at any interior direction of differentiability.

Use [Georgiou, Rassoul-Agha and Seppäläinen, Theorem 3.1(i), (3.1)–(3.4)](https://arxiv.org/pdf/1510.00859v2) at an exposed point of differentiability. Their assumption (2.1) holds since the weights are i.i.d., nondegenerate, bounded below and have a moment above two. Their theorem gives the integrable stationary point-to-point limit with means $\mu_i$, simultaneously for all sequences going to the chosen direction on a single event of probability one. In particular the sequences may be selected using extra randomness. Additivity and recovery also follow immediately by taking limits of finite differences. The only preprint differentiability claim needed in this application is at the chosen direction.

## 2. A finite ring indexed by customer and station

Take (C3) of [Theorem 1](contact.md) with $N\ge2$, $M\ge1$, and all rates one. Let $\rho_N=M/N$. The finite chain modulo constant translations is irreducible. Indeed to reach a prescribed feasible target after a sufficiently large translation, raise only coordinates below their target. If one is blocked by a tight upper constraint, its blocking coordinate is below its own target too. Following the tight edges reaches an allowed increase because there is no tight cycle. Iteration proves accessibility. Write $r_N$ for its common stationary rate. We extend the station index periodically with the convention $D_{j+N}=D_j-M$, $P_{j+N}=P_j-M$. We can use stations $0,\ldots,N-1$ as representatives.

Use a two-sided stationary version of the chain modulo translations, lift the departure counts $D_j$ with unit jumps, and label each departure by the value of $D_j$ just after it. Let $T(n,j)$ denote the physical time of departure with label $n$ at station $j$. Thus
$$
 T(n,j+N)=T(n+M,j),\qquad
 T(n,j)=\max(T(n-1,j),T(n,j-1))+W(n,j).
 \tag{T5}
$$
Indeed label $n$ starts the first phase as soon as the two specified departures have occurred, then takes the two phase durations. Each station has infinitely many jumps in both directions by the ergodic theorem and $r_N>0$. Let the origin be a typical departure from station zero, so $T(0,0)=0$. Concretely the expectation of a bounded function of the rooted array is $1/r_N$ times the expected sum of its evaluations rooted at departures from zero in $(0,1]$, with times and customer labels shifted to put the selected departure at $(0,0)$ at time zero. This is the usual event or Palm law. On the positive time half-line it has the initial and future distribution in [Corollary 3](counts.md), since the cut $D_0$ is a coordinate. This follows from the distinguished-clock integration in (N3).

The joint array of $W$ and differences of $T$ is stationary in both integer coordinates under this law. For clarity, rooting instead at the event with relative indices $(a,b)$ has the same law. Map every source departure at station zero to the departure at station $b$ with its label increased by $a$. This is a translation-covariant bijection of the two point lists and does not depend on the absolute choice of labeling. For a nonnegative bounded test of the array rooted at the target, sum over sources in $(0,1]$ and split by the unit interval $(k,k+1]$ containing the target. Translating time by $-k$ sends the target to $(0,1]$ and the source to $(-k,1-k]$. Summing over $k$ counts each target once. The target-rooted law at station $b$ is the same as at zero by cyclic symmetry of the unique stationary measure and of the dynamics. This proves stationarity.

The service times $W(n,j)$ for distinct indices modulo the period vector $(M,-N)$ are i.i.d. of density $w$ in this rooted law. To see this for any fixed finite list, choose representatives with $0\le j<N$ and translate all labels far enough upward that all their service starts are strictly after zero. This shift can be deterministic because the queue sizes total $M$ and $D_0(0)=0$ at the root, so all counts at the root are bounded by $M$ in absolute value for these representatives, and $P_j-D_j\le1$. The independent future phase timers can be sampled in advance by customer and station for every new service. This produces exactly the future clock law by exponential memorylessness, with independent residual timers for already enabled phases at the root. Hence the translated list has the stated joint law and stationarity gives the result.

By (N6), the shift symmetry, and (T5),
$$
 \mathbb E[T(1,0)-T(0,0)]=1/r_N,\qquad
 \mathbb E[T(0,1)-T(0,0)]=\rho_N/r_N .
 \tag{T6}
$$
For the second identity sum $N$ nonnegative vertical increments and use $T(0,N)=T(M,0)$. In particular both means are finite.

## 3. Identification of the speed

For any sequence $\rho_N\to\rho\in(0,\infty)$ we claim that
$$
 \lim_{N\to\infty}\frac1{r_N}
   =\alpha(\rho):=\max_{0\le s\le1}
              \frac{f(s)}{s+\rho(1-s)} .
 \tag{T7}
$$
To prove this, start a new finite process at $D_j(0)=P_j(0)=\lfloor-\rho_N j\rfloor$. For this paragraph set $T(n,j)=0$ for $n+\rho_N j\le0$, and compute (T5) for $n+\rho_N j>0$ with fresh i.i.d. service weights except for the specified periodic identifications. This is the process from the given start, by starting independent first-phase timers when the two predecessor requirements are met. The ergodic theorem for the finite irreducible chain and the clock strong law give $T(k,0)/k\to 1/r_N$ almost surely as $k\to\infty$. For example the difference of the accepted count and its integrated rate is a martingale whose quadratic variation has expectation at most the elapsed time, so the strong law follows by the maximal inequality on dyadic time intervals. The inverse count has the claimed limit.

The value $T(k,0)$ is a maximum over paths traced backwards from $(k,0)$ to the first crossing of the line $n+\rho_N j=0$, including every weight on the strictly positive side. Each path uses at most $1+k/\min(1,\rho_N)$ weights. They are independent along that path because the real level $n+\rho_N j$ strictly decreases and is constant on a period class. A union bound over all path words with the exponential moment estimate gives convergence in mean as well.

If we replace the periodic weights by independent ones at all vertices, the expected maximum can only increase. For a fixed class, condition on the weights of other classes. The maximum is of a constant and alternatives $b_l+W_l$, one for each vertex of the given class in the finite region. No path visits two such vertices. With a common weight the probability all alternatives are at most $u$ is the minimum of the marginal probabilities, which is at least their product for the independent choices. Apply this comparison to each class. In the independent case, reflect the paths to obtain ordinary passage values from zero, omitting the remote terminal site. Every displacement $(a,b)$ at the first crossing satisfies
$$
 k\le a+\rho_N b\le k+\max(1,\rho_N).
$$
The uniform shape theorem and the same exponential moment estimate bound the limsup of the independent expected maximum divided by $k$ by $\alpha(\rho_N)$ for fixed $N$. Hence $1/r_N\le\alpha(\rho_N)$.

For the reverse bound, fix nonnegative integers $(a,b)\ne(0,0)$ and take $N>b$. Concatenate $\lfloor k/(a+\rho_N b)\rfloor$ consecutive maximizing segments of displacement $(a,b)$ traced backwards from $(k,0)$. Each segment, with the last backwards site omitted, lies in the positive region. Each individual box has independent weights since its vertical extent is less than $N$. Continue arbitrarily to the first crossing if needed. Nonnegativity and expectation give
$$
 1/r_N\ge \mathbb E L(0,(a,b))/(a+\rho_N b).
$$
Independence among the boxes is unnecessary. First send $N\to\infty$, then use arbitrarily large multiples of $(a,b)$, the mean shape limit and density of rational directions. Continuity of $\alpha$ on the positive half-line completes (T7).

## 4. Local limit of the array

Take $M=M_N$ with $\rho_N\to\rho=\mu_2/\mu_1$. The tangent plane bound and equality at $\xi$ give $\alpha(\rho)=\mu_1$. Return to the stationary event law of Section 2. By (T6) and (T7), all fixed edge increments are tight. Extract a joint limit of the countably many increments and weights. In the limit the weights are i.i.d., because any fixed finite list of distinct sites has distinct periodic classes for all sufficiently large $N$. The differences remain stationary, nonnegative and additive, and satisfy (T5), by closedness of the local relations.

Pin the resulting times at zero and reflect,
$$
 C(x,y)=T(-x)-T(-y),\qquad \omega_x=W(-x).
$$
Then $C$ is an integrable stationary cocycle with means at most $\mu_i$ by nonnegativity and (T6). Its minimum outgoing increment is $\omega_x$ by (T5), so $C(x,y)\ge L(x,y)$ whenever $x\le y$. We check the shape of this cocycle without assuming ergodicity of the new joint law.

Let $\mathcal I$ be its joint translation-invariant sigma field and $\nu_i=\mathbb E[C(0,e_i)\mid\mathcal I]$. For each fixed $u\in\mathbb Z_+^2\setminus\{0\}$ the ergodic theorem gives convergence almost surely and in first norm of $C(0,nu)/n$. Its limit is invariant under every fixed translation $z$, because the change is $(C(nu,nu+z)-C(0,z))/n$, tending to zero in first norm. Thus the limit is $\nu\cdot u$ by conditional expectation and additivity. This holds simultaneously for all such $u$ and all translated starts. Nonnegativity of edge increments gives uniform convergence
$$
 \max_{|v|_1=n,\ v\ge0} |C(x,x+v)-\nu\cdot v|/n\longrightarrow0
 \quad\text{almost surely}.
 \tag{T8}
$$
For example, at mesh $1/K$ use multiples of $\lfloor n/K\rfloor$ of the finitely many vectors with each component between $0$ and $2K+1$ to bracket the endpoints coordinatewise from below and above. Send $n$ and then $K$ to infinity.

It follows from domination of $L$ that $\nu$ dominates the shape as a linear functional. Since $\mathbb E\nu_i\le\mu_i$ and $\xi$ has both components positive, $\nu\cdot\xi=g(\xi)$ almost surely. Differentiability therefore forces $\nu=\mu$. From any $x$ follow steps achieving the minimum outgoing increment. To each successive vertex $v_k$ we have $C(x,v_k)=L(x,v_k)$. The ordinary shape theorem, (T8) and exposure force the path to have direction $\xi$. In particular $v_k\ge y$ eventually for any fixed $y$. Hence
$$
 C(x,y)\le L(x,v_k)-L(y,v_k)\longrightarrow B^\xi(x,y).
$$
Use a recovering path from $y$ to get the other inequality. This identifies the limit almost surely as a function of the weights, including if the joint law was constructed with extra variables. Every subsequence has the same local limit, proving convergence.

## 5. The bounds and nonintegrability

For each fixed $m$, the event-time comparison (N5) applies to $T(m,0)$ of Section 2. The limit is $B^\xi(-me_1,0)$ in distribution, with the same law as $B^\xi(0,me_1)$. In (N5) pass to the limit for each positive part by (N6) and the converging rates. Interchanging the axes and applying the argument at the reflected direction proves (T2) for the other axis. The variance and tail bounds follow as in (N6).

For either axis the centered process $S_m$ has stationary increments and $\mathbb E|S_m|^4\le C m^2$ by integration of (T3). Linear interpolation and the moment criterion as in [Theorem 2](counts.md) prove tightness and continuity of all limits. The largest jump after division by $\sqrt n$ tends to zero in probability by a union bound. Also for $n=2^k$, each prefix is a sum of at most one aligned block at each dyadic length $2^j$, $0\le j\le k$. The fourth norm of the maximum over those blocks of a fixed length is at most $C(2^{k-j}2^{2j})^{1/4}$. Summing in $j$ bounds the fourth norm of the maximum absolute prefix by $C\sqrt n$. Rounding up to the next power of two gives the same bound for all $n$ and proves the uniform integrability assertion.

Finally the outgoing pair at zero can be written $I=\omega_0+A,\ J=\omega_0+B$ where $A,B\ge0$, $\min(A,B)=0$ and $(A,B)$ is independent of $\omega_0$ by the point-to-point construction. In detail the surpluses are the positive and negative parts of the limiting difference of the passage values from the two next vertices. Each has positive expectation by $\mu_i>2$, so each has a strictly positive probability of being zero. The two marginal densities $u,v$ are continuous and bounded as convolutions with $w$, vanish at zero and are strictly positive everywhere on $(0,\infty)$. If $I,J$ were independent, the density in variables $(I,J-I)$ on $I>0,J-I>0$ would be $u(t)v(t+d)$. But on that region $I=\omega_0$ and $J-I=B$ with $B>0$, so this density factors as $w(t)$ times a density in $d$. Consequently $u(t)v(t+d)/w(t)$ is independent of $t>0$ for almost every $d>0$ and hence for every such $d$ by continuity. Sending $t\downarrow0$ gives $\mathbb P(A=0)v(d)$ since $u(t)/w(t)\to\mathbb P(A=0)$ by dominated convergence. Sending $d\downarrow0$ at fixed positive $t$ would now give $u(t)v(t)/w(t)=0$, a contradiction. This proves corner dependence.

## Whole-proof check

I checked the service and lattice conventions with a customer moving from station $N-1$ to station $N$. The shift is $T(n,N)=T(n+M,0)$, so $\rho_N$ is the vertical mean divided by the horizontal mean. Sampling a typical departure rather than an ordinary time is needed to keep the labels stationary and the service array i.i.d. modulo periods. In the deterministic initialization used only for speed, the initial first phases have not started. The same-clock comparison of periodic with independent weights uses one weight per period class on each path. The lower bound on speed in time per customer needs independent weights in each individual box only. The shape theorem applies to the reflected convention with the more remote endpoint omitted. In (T8) integrability and nonnegative increments replace any higher moment or ergodicity assumption about a candidate local limit. The bound on the means closes to equality before using exposure for the recovering paths. The point-to-point theorem covers random endpoint sequences on the event used here. There is no appeal to a bounded-weight moment estimate for the gamma law. The order proof, comparison, and identification establish a diffusive upper bound and tightness, not a complete invariance principle.
