# Ordinary tilted maxima and a Pareto lower bound

Take i.i.d. Pareto vertex weights with $\mathbb P(\omega_z>u)=u^{-\nu}$ for $u\ge1$ and $\nu\in(5,6)$. In fact the proof below applies to any fixed $\nu>5$. Use [Theorem 1](moments.md), a fixed fraction $t\in(0,1)$ satisfying
$$
f(t)+f'(t)(u-t)-f(u)\ge\kappa(u-t)^2\qquad(0\le u\le1) \tag{LC107}
$$
for some $\kappa>0$, and $\mu=\nabla g(t,1-t)$. The smallest maximizer of $f(t)+(t-1/2)^2$ works, as in [Theorem 17](fixed.md). Write $\rho=t/(1-t)$ and $G(x,y)=L(x,y)+\omega_y$ so both endpoints count. For $m\ge1$ and integers $i\le y$ use
$$
R_i^m(y)=G((i,0),(y,m-1))-\mu_1(y-i)-\mu_2m,\qquad
U_i^m=\max_{y\ge i}R_i^m(y).
$$
Adopt the scales of [15, Step 1](../../results/15-all-lengths/proof.md), separate from $D_b,Y_b$ of Lemma 12,
$$
\begin{aligned}
a_m(j)&=-\mathbb E R_0^m(j),&
e_m&=\min_{j\ge0}a_m(j),&
j_m&=\min\operatorname*{argmin}_{j\ge0}a_m(j),\\
D_m&=\mathbb E|U_0^m|,&
A_m&=D_m+e_m,&
w_m&=\#\{j\ge0:a_m(j)\le2 A_m\}.
\end{aligned}
$$
These are deterministic ordinary passage quantities.

**Theorem 20. Proved, author claim pending review.** With constants allowed to depend on the law, $t,\kappa$, there are $C,c>0$ with
$$
c A_m\le w_m\le C\sqrt{m A_m},\qquad D_m^2w_m\ge c m,\qquad
 c m^{1/5}\le A_m\le C m^{19/20} .\tag{LC108}
$$
The ordinary estimates (AT3), (AT5) to (AT9) and (AT28) of [15](../../results/15-all-lengths/proof.md) hold for this law with changed constants. For each $\epsilon>0$ there is $c_\epsilon>0$ such that for every dyadic integer $m\ge1$,
$$
A_m^\nu\ge c_\epsilon m^{1-\epsilon}w_m. \tag{LC109}
$$

For example, combining the upper width bound and (LC109) gives
$A_m^{\nu+1}\ge c'_\epsilon m^{-\epsilon}w_m^3$ at dyadic $m$. The additional factor $w_m$ on the right side of (LC109) results from varying the displacement in each of two slabs. Using just a single low-cost displacement in one slab would give a weaker exponent.

## Proof

**Step 1. Initial bounds, proved.** In (LC2) of [Theorem 1](moments.md) take $p=(5+\nu)/2$, with tail exponent $\alpha=p-2-1/8>2$. As in [Lemma 12, Step 1](slopeslab.md), for $l\ge C_1 m$ we have
$$
\mathbb P\left(\max_{l\le j\le2l}R_0^m(j)>-c l\right)\le C l^{-\alpha}.
$$
This uses $\mu_1>\mathbb E\omega_0$, continuity of $g$ at $e_1$ and the union bound $C l^{1-\nu}$ for the added end weights. The maximum has an almost surely unique maximizing column $J$, with $\mathbb P(J\ge l)\le C l^{-\alpha}$ there, since $R_0^m(0)\ge-C m$. Distinct finite candidate paths differ on a site with independent continuous weight.

A centered top profile based at any deterministic column $z$,
$$
F(k)=B((z,m),(k,m))-\mu_1(k-z),
$$
uses only weights on rows at height at least $m$. It is independent of the ordinary slab. Domination through a final vertical step gives
$$
R_0^m(k)\le B(0,(z,m))-\mu_1 z-\mu_2m+F(k).
$$
At $J$ the last summand is integrable and centered, since $\mathbb E J<\infty$ and unit moments are finite. The lower bound at column zero now gives integrability of $U_0^m$ and $\mathbb E U_0^m\le0$.

For deterministic $j$, concatenating independent slabs with the same chosen displacement gives $-\mathbb E R_0^m(j)\ge\mu_1 j+\mu_2 m-g(j,m)$ by the shape theorem. The concatenated reward up to height $km$ is a lower bound on the ordinary passage there, with the full terminal weight omitted, so this comparison holds also with the current endpoint convention. Thus
$$
a_m(j)\ge c(j-\rho m)^2/(j+m).
$$
The path crossing inequality of 15, Step 1 makes $a_m$ convex on the nonnegative integers. Specifically the paths from $0$ to $j+1$ and from $1$ to $j$ cross, giving $2a_m(j)\le a_m(j-1)+a_m(j+1)$ upon exchanging tails and taking expectations. The minimum exists. Its low-cost interval is consecutive. The inequality $a_m(j+1)\le a_m(j)+\mu_1$ follows by extending by one positive-weight step.

The choice $j=\lfloor\rho (m-1)\rfloor$ gives $\mathbb E|R_0^m(j)|\le C m^{19/20}$ by (LC2) and the local Lipschitz property of the shape at the interior direction. It bounds $e_m$ and $D_m/2$ above, the latter by $\mathbb E U_0^m\le0$. The quadratic bound and the extension inequality yield both width comparisons of (LC108). Also $D_m$ is bounded below by $\inf_a\mathbb E|\omega_0-a|>0$ because the initial weight adds independently to all the candidates.

**Step 2. Lower tails and low-cost displacements, proved.** Each $X=U_0^m$ or $R_0^m(j)$ has a continuous distribution by the independent initial weight. Its distribution function $G_X$ is log-concave. Indeed write each weight as $(1-u)^{-1/\nu}$ with $u$ an independent uniform variable in $[0,1)$. This is a convex function of $u$. Any finite path maximum is convex in these variables, so the convex-sublevel-set argument of [15, Step 1, (AT5)](../../results/15-all-lengths/proof.md), using Brunn–Minkowski within the cube and the arithmetic-geometric mean inequality, applies directly. Pass to the countable maximum by taking increasing finite maxima and decreasing limits of distribution functions. Endpoints $u=1$ have measure zero.

Writing $D=\mathbb E|X|$, we have $G_X(-4D)\le1/4$ and $G_X(4D)\ge3/4$. Extending the secant of $\log G_X$ to the left gives $\mathbb P(X<-z D)\le C e^{-cz}$ for $z>0$, including the case $G_X(-4D)=0$. This proves (AT5). In particular
$$
\mathbb P(U_0^m\le-cD_m)\ge c,\qquad
\mathbb P(U_0^m\le0)\ge e^{-1}.
$$
The first statement uses $\mathbb E (U_0^m)^-\ge D_m/2$ and the exponential bound by truncation. The second follows from Jensen's inequality for $\log G_X$ since $G_X(X)$ is uniform and $\mathbb E U_0^m\le0$.

For $R=R_0^m(j)$ with $\mathbb P(R\ge-H)\ge q>0$ and $H\ge0$ we have $G_R(-H)\le1-q$ and $G_R(2D_m/q)\ge1-q/2$, as $R\le U_0^m$. The secant slope for $\log G_R$ is at least $q/(2H+4D_m/q)$ when the first value is positive. Integrating the resulting bound to the left yields (AT28),
$$
a_m(j)\le C(H/q+D_m/q^2). \tag{LC110}
$$

We need the following extension of (AT3). Suppose $B\ge A_m$, $z\ge1$, and $J_m(B)=\{j\ge0:a_m(j)\le B\}$. Then for every $L\ge2$,
$$
\mathbb P\{\text{some }j\notin J_m(L B),\ R_0^m(j)\ge-zB\}
\le C(z/L+L^{-1/2}). \tag{LC111}
$$
Consider the right side of the low-cost interval and let $y$ be the first column to its right. If the event on this side has probability $q>0$, consider also the path of displacement $j_m$ from $y-j_m$ to $y$. Its optimal reward has expected negative part at most $e_m+D_m\le B$, so a reward at least $-4 B$ has probability at least $1/2$. Both events are increasing in the ordinary weights. By Harris's inequality they hold together with probability at least $q/2$. Intersecting and exchanging tails at a crossing gives
$$
R_0^m(y)+U_{y-j_m}^m\ge-(z+4) B.
$$
The latter maximum exceeds $4 D_m/q$ with probability at most $q/4$. So (LC110) at probability $q/4$ and $a_m(y)>L B$ give $L\le C(z/q+1/q^2)$. This bounds $q$ as required. On the left side use the closest excluded column to the left of the interval, if any. The start $y-j_m$ can be negative and the endpoints now have reversed order on the other side. The same estimate holds. Infinite choices of columns in Harris's inequality follow by exhaustion.

Taking $B=A_m$ and using convexity to get $a_m(j)\ge L A_m$ at $|j-j_m|\ge L w_m$ gives (AT3), reducing the constant in the excluded interval threshold by a factor two and using the bound one for bounded $L$.

**Step 3. Lower bound by a score at the visited vertices, proved.** For a bounded interval $I$ and a finite set $W$ of terminal columns we have
$$
\mathbb P(U_0^m\in I,\ J\in W)\le C|I|\sqrt{|W|/m}+C e^{-cm}. \tag{LC112}
$$
Use
$$
\phi(u)=\frac{u-1}{u+1},\qquad s(u)=\frac{(\nu+1)\phi(u)}u-\phi'(u)\qquad (u\ge1).
$$
This score is bounded, has mean zero and satisfies $\mathbb E[s(\omega)f(\omega)]=\mathbb E[\phi(\omega)f'(\omega)]$ for bounded Lipschitz $f$, by integration by parts with the Pareto density. For each $z$ with $0\le z_2<m$, $0\le z_1+z_2<m$, let $J_z$ be the terminal column of the ordinary optimal path from $z$ to row $m-1$ with linear penalty $\mu_1$ on horizontal displacement. It depends only on levels strictly after that of $z$ because the weight at $z$ adds to each candidate. Thus
$$
Z=\sum_{0\le z_2<m,\ 0\le z_1+z_2<m}\mathbf1_{\{J_z\in W\}}s(\omega_z)
$$
has centered orthogonal terms. Its variance is at most $Cm|W|$ by summing probabilities over every column in each row and using horizontal translation.

With $\psi(x)=\int_{-\infty}^x\mathbf1_I(u)\,du$, the integration by parts calculation in [15, (AT29)](../../results/15-all-lengths/proof.md) gives
$$
\mathbb E[\psi(U_0^m) Z]
=\mathbb E\left[\mathbf1_{\{U_0^m\in I,\ J\in W\}}
         \sum_{z\in\pi,\ 0\le z_1+z_2<m}\phi(\omega_z)\right]
$$
for the maximizing path $\pi$. The derivative in a single site is its use indicator almost everywhere, since the maximum over paths using that site has slope one, and all avoiding paths have slope zero. The unrestricted maximum is finite almost surely, so this argument applies also with countably many paths. At every visited site the selected continuation ends in column $J$. The sum covers the first $m$ vertices of $\pi$. Except on probability $C e^{-cm}$ every path from zero has at least half these $m$ vertices with $\phi$ above a fixed $\delta>0$. Indeed there are at most $2^m$ paths and $2^m$ subsets, and the probability that a specified subset of size at least $m/2$ has $\phi<\delta$ is at most $\mathbb P(\phi(\omega_0)<\delta)^{m/2}$. Choose $\delta$ small. By Cauchy-Schwarz and $|\psi|\le |I|$ this proves (LC112).

Apply (LC112) with $I=[-4D_m,4D_m]$ and $W$ the columns within $C_1w_m$ of $j_m$. The probability is at least $1/2$ by Markov and (AT3) at $z=4$ for $C_1$ large. Hence $D_m^2 w_m\ge c m$ for large $m$, and also for the remaining heights by $D_m\ge c$. The upper width bound gives $A_m^{5/2}\ge c\sqrt m$, proving (LC108).

**Step 4. Height comparisons, proved.** The arguments in [15, Step 2, (AT6) to (AT9)](../../results/15-all-lengths/proof.md) use only Steps 1 to 3 just proved, independent slabs and rotation. We verify the estimates here.

For each integer $K\ge1$ concatenating deterministic displacements or ordinary optimizing paths gives $e_{Km}\le K e_m$, $D_{Km}\le2K D_m$ and $A_{Km}\le2K A_m$. To get the second bound use $\mathbb E U_0^{Km}\le0$ and the negative part of the concatenated sum. The sum of $K$ low-cost intervals is an interval of length $K(w_m-1)+1$ on which $a_{Km}\le2K A_m$. Convexity and the definition of $w_{Km}$ show that this interval is within $C K A_m w_{Km}/A_{Km}$ of $j_{Km}$. In particular
$$
\frac{w_{Km}}{A_{Km}}\ge c\frac{w_m}{A_m},\qquad
|j_{Km}-Kj_m|\le C K A_m \frac{w_{Km}}{A_{Km}}.
$$
For $w_m=1$ use $A_m\ge c$ and (LC108) for the width ratio.

If $a_{2m}(j)\le2A_{2m}$ then $R_0^{2m}(j)\ge-64A_m$ with probability at least $3/4$, by its expected negative part and $A_{2m}\le4A_m$. Split at first entrance to row $m$. Each segment is bounded above by an ordinary maximum of height $m$, viewed from its start in the first slab and its end after a half turn in the second. Both exceed $16 A_m$ individually with probability at most $1/16$. Thus with probability at least $5/8$ both segment rewards are at least $-80A_m$. By (AT3) their displacements can simultaneously be taken within $C_2w_m$ of $j_m$ for a sufficiently large constant $C_2$. They sum to $j$, so $w_{2m}\le C w_m$. Together these are (AT6).

For $M>m$ the optimizer to $j_M$ at height $M$ also splits into two segments bounded above by independent maxima of heights $m,M-m$, from opposite ends. The chance of a reward at most $-cD_m$ in the first and at most zero in the second is bounded below by Step 2. Hence
$$
A_M\ge\mathbb E (R_0^M(j_M))^-\ge cD_m\qquad(M\ge m),
$$
which includes (AT7).

For (AT8) fix $\lambda>0$ and a dyadic $K\ge2$. Write $n=K s$ and let $y$ be a median of the optimal displacement at height $n$. Each half of the interval around $y$, cut at $y$ and restricted to $|j-j_n|\le C_3w_n$, contains a displacement from zero of reward at least $-C_4 D_n$ with probability at least $1/4$. Here $C_3,C_4$ are sufficiently large absolute constants for this law, by Markov and (AT3). Turn the left event by a half turn so a displacement $l\le y$ gives a path from $y-l$ to $y$. Using both end weights, Harris's inequality and crossing with the right event give
$$
\mathbb P\left(R_0^n(y)+\max_{0\le i\le 2C_3w_n}U_i^n\ge-2C_4D_n\right)\ge1/16 .
$$
Partition the interval of starts into at most $C(K)$ pieces of length at most $w_s$ by $w_n\le C(K)w_s$. For one such piece prepend a slab of height $s$ independent of the original slab, starting at a deterministic column from which the displacement to each start of the piece has mean cost at most $2A_s$. Select the maximizing start in the original piece. Its displacement in the prepended slab has optimal reward at least $-8A_s$ with conditional probability at least $1/2$, since its negative part has mean at most $3 A_s$. Therefore the probability that the maximum in this piece exceeds $8A_s+u$ is at most $2D_{n+s}/u$. Choose $u=C'(K)D_{n+s}$ sufficiently large that the union probability is less than $1/32$. Equation (LC110) at probability $1/32$ now gives
$$
A_n\le C(D_n+A_s)+C''(K)D_{n+s}.
$$
The first constant is independent of $K$. Choose the dyadic $K$ large enough that $CK^{-\lambda}<1/2$. Then $A_s\le K^{-\lambda}A_n$ implies $D_s\ge c(\lambda) A_n$ by $D_n\le 2K D_s$ and $D_{n+s}\le2(K+1)D_s$. This proves (AT8). For $0<\lambda<1/5$ and dyadic $m$, take a dyadic $n\le m$ maximizing $A_n/n^\lambda$. This $n$ tends to infinity with $m$ by (LC108). For all large $m$ the previous implication applies at $n$ and then (AT7) at $n/K$. Thus
$$
A_M\ge c(\lambda) m^{-\lambda} A_m\qquad(M\ge m,\ m\ \text{dyadic}), \tag{LC113}
$$
where bounded heights are handled by reducing the constant. This contains (AT9).

**Step 5. Candidate sites at every split, proved.** Fix $\epsilon>0$ and $0<\lambda<\min(1/5,\epsilon/(2\nu))$. Let $m\ge2$ be dyadic. For every positive integer $h\le m$ we have
$$
A_h\le B=C_\lambda m^{2\lambda} A_m .\tag{LC114}
$$
In fact concatenate independent slabs at the distinct powers of two in the binary expansion of $h$. As in Step 4 this bounds $A_h$ by twice the sum of the corresponding $A_{2^i}$. Each is at most $C_\lambda m^\lambda A_m$ by (LC113), and the logarithm is absorbed. Increase $C_\lambda$ to make $B\ge1$.

Fix any $1\le h<m$ and put $l=m-h$. For every $j$ with $a_m(j)\le2 A_m$, the optimal reward $R_0^m(j)$ is at least $-16 B$ with probability at least $3/4$ by the expected negative part bound $3 A_m$. Split the optimizing path at its first entrance to row $h$. The two segment rewards are individually at most the corresponding ordinary maxima from opposite ends, so the probability either exceeds $16 B$ is at most $1/8$ by (LC114). Thus with probability at least $5/8$ each segment has reward at least $-32B$. Apply (LC111) to the first slab and to the second seen from its fixed end after a half turn. With $z=32$, choose $L$ so large that the combined failure probability is at most $1/2$. There is positive probability that the two displacements have mean costs at most $L B$ at their respective heights. Their sum is $j$. Consequently the deterministic intervals satisfy
$$
J_m(2A_m)\subset J_h(L B)+J_l(L B),\qquad
|J_h(L B)|+|J_l(L B)|\ge w_m+1. \tag{LC115}
$$
The sum here is the set of all pairwise sums. Counting ordered splits gives at least $(m-1)/2$ distinct heights $h\in[1,m-1]$ at which $|J_h(L B)|\ge w_m/2$.

For each such height and each of those columns $j\in J_h(L B)$ take the site $y=(j,h)$. There are at least $c m w_m$ sites. The passage to $y$ ending vertically has centered reward $R_0^h(j)$, with negative part of mean at most $(L+1)B$. It is independent of the remaining slab. From $y$ to the final row the ordinary maximum $U_y$ at height $m-h$ includes the fresh additive weight $\omega_y$ in every candidate. We have $\mathbb E|U_y|\le B$ and $U_y-\omega_y$ is independent of $\omega_y$. Thus for an absolute constant $C_5$ depending on the law and $L$,
$$
\mathbb P\big(R_0^h(j)+U_y-\omega_y\ge-C_5 B\big)\ge3/4.
$$
This event is independent of $\omega_y$. If also $\omega_y>(C_5+R)B$ for a fixed $R\ge1$, then concatenation yields $U_0^m>RB$.

Let $P_R=((C_5+R)B)^{-\nu}$, the probability of the designated single-site event. For each site its joint event with $U_0^m>RB$ has probability at least $3P_R/4$. Intersections for different sites cost at most $P_R^2$ by independence of the weights. Applying inclusion-exclusion through pairs to at most $\lfloor1/(2P_R)\rfloor$ sites gives
$$
c_6\min(1,m w_m P_R)\le\mathbb P(U_0^m>RB)\le D_m/(RB)\le 1/R
$$
with $c_6>0$ independent of $R$ for all sufficiently large $m$. Fix $R>2/c_6$. It follows that $m w_m P_R$ is bounded by a fixed constant. This proves $B^\nu\ge c m w_m$ and then (LC109) by (LC114) and $2\lambda\nu<\epsilon$. Adjusting the constant handles bounded heights. This completes Theorem 20.
