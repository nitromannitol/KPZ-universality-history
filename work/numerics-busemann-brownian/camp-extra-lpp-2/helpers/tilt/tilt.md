# Separating directions for the natural predictor

Take the uniform law and $t=t_*$ of [01, Corollary 2](../../main/results/01-moments/proof.md). For a deterministic label $u$ in a compact subinterval of $(0,1)$ containing $t$, let $B^u$ be the point-to-point Busemann limit in direction $(u,1-u)$. Set $I^u_j=B^u(je_1,(j+1)e_1)$, $\mu_1(u)=\mathbb E I^u_0$, $X^u_j=I^u_j-\mu_1(u)$ and $\mathcal H=\sigma(I^t_j:j\geq0)$. Write $f(u)=g(u,1-u)$ for the shape on the unit simplex. Use the coupled limits of [01, Theorem 1 and proof of Corollary 2](../../main/results/01-moments/proof.md), including differentiability as there, moment estimates uniform on the fixed compact interval, monotonicity and recovery. Every comparison below uses a finite or countable family of deterministic labels.

For $s<t$ put $d=f'(s)-f'(t)$, $h=\mu_1(s)-\mu_1(t)$ and $A_i=I^s_i-I^t_i\geq0$. The two tangent inequalities and the supporting parabola at $t$ give
$$
d\geq t-s,\qquad (1-t)d\leq h\leq(1-s)d\,.
\tag{TL1}
$$
Indeed $f(t)-f(s)-f'(t)(t-s)\geq(t-s)^2$ while $f(t)-f(s)\leq f'(s)(t-s)$. Use $\mu_1(u)=f(u)+(1-u)f'(u)$ for the second assertion.

## 1. A discrepancy version of the predictor

**Proposition 1.** Proved given the cone input [corner, Theorem 3 and the paragraph after (DC21)](../../main/notes/corner/REPORT.md). Fix $s<t$ with a strictly supporting tangent. For every $p<\infty$ with $p\geq1$ and every $M>0$ there is $C=C(s,t,p,M)<\infty$ such that for all integers $n\geq r\geq1$,
$$
\left\|\mathbb E\left[\sum_{i=-n}^{-r}(X_i^t+A_i-h)\mid\mathcal H\right]\right\|_p
\leq C r^{-M}\,.
\tag{TL2}
$$
Consequently replacing each $X_i^t$ by $h-A_i$ while retaining $\mathcal H$ preserves the dyadic predictor estimate with the same exponent $a\geq0$, and preserves Maxwell–Woodroofe summability. The change in the predictors for $[-n,-1]$ converges in every finite $L^p$, with an error smaller than every fixed inverse power of $n$. No regularity of the law of $\mathcal H$ is assumed.

**Proof, given the stated input.** The summand in (TL2) is $X_i^s$. For $k\geq2$ split the lattice by the line
$$
x_1=\tfrac12(s+t)(x_1+x_2)-(1-\tfrac12(s+t))k/2\,.
$$
The line lies in the right region by convention. Compute $I^s_{-k}$ using the original weights in the left region and fresh independent copies on the right. Compute the entire $t$ ray on indices $j\geq0$ using the original right region and another independent copy on the left. Denote the two resulting independent variables by $Y$ and $Z$, with $Z$ a sequence. Each has the original marginal law.

The probability that either variable differs from the original is $O_L(k^{-L})$ for every $L>0$. In fact a path of label $s$ from either of $-ke_1,(-k+1)e_1$ entering the right region must deviate from its characteristic horizontal displacement at some step $l$ by at least $(t-s)l/2+c k$ for $k\geq4$, with $c=(1-(s+t)/2)/4$. For a path of label $t$ from $j e_1$, $j\geq0$, entering the left region requires a deviation of magnitude at least $(t-s)l/2+c(k+j)$. Necessarily $l\geq c k$ in the first case and $l\geq c(k+j)$ in the second case. Sum the recorded fixed-cone estimate at aperture $(t-s)/2$ over steps and starts, taking the power there larger than $L+3$.

For clarity, first replace finite subsets of the respective regions. In either environment, if none of the recovering paths from a start hit the replaced finite set, then point-to-point geodesics to a fixed sequence of targets tending to infinity in the given direction eventually avoid it. Otherwise a diagonal subsequence gives a limiting path hitting the set, recovering by taking the point-to-point limits on each of its edges. Avoidance in both environments ensures equality of the two passage values by comparison in both directions. Thus the preceding union bound applies with factor two. Exhaust the replaced sets. Each increment converges in probability to the fully replaced one, by approximation with a fixed distant target in a finite box and equality of the marginal laws. For finite lists the mismatch probability bound passes to the limit by first requiring a difference greater than a positive threshold. Exhaust the countable list to prove the claim.

For $p>1$ test the conditional mean of $X_{-k}^s$ against $g((I_j^t)_{j\geq0})$ of $L^{p/(p-1)}$ norm one. Subtract $\mathbb E[(Y-\mu_1(s))g(Z)]=0$. Each product on the mismatch event is bounded in expectation by $\|X_{-k}^s\|_{2p}$ times the mismatch probability to the power $1/(2p)$ by Hölder's inequality. This gives $O(k^{-M-2})$ by choosing $L$ large enough. The $p=1$ case follows from $p=2$. Summation gives (TL2) and the claimed convergence. Since $\sum n^{-3/2}<\infty$, the bounded change preserves summability.

**An exact geometric restriction, proved.** Suppose $x=i e_1$, $y=j e_1$, $i<j$, and some recovering path of label $s$ from $x$ meets a recovering path of label $t$ from $y$ at $z$. Then $\sum_{l=i}^{j-1}A_l=0$. Indeed $B^s(x,z)=L(x,z)\leq B^t(x,z)$ and $B^t(y,z)=L(y,z)\leq B^s(y,z)$. Subtract and use additivity and nonnegativity of the discrepancies. No independence assertion follows here from path disjointness on a random set.

## 2. How often nearby labels disagree

Let $p_T$ be the probability that the two $t$-recovering paths from $(0,0)$ and $(1,-1)$ have no common vertex through their $T$th steps. For an edge $e=(x,x+e_j)$ write $B^u(e)=B^u(x,x+e_j)$.

**Proposition 2.** Proved given 01. For every such edge and every positive integer $T$,
$$
\mathbb P\{B^s(e)\ne B^t(e)\}\leq p_T+Td\,.
\tag{TL3}
$$
With the [R31 rate recorded in 07, Step 2](../../main/results/07-variation/proof.md), when $0<d\leq1/2$ this is at most
$$
C(t)d^{1/5}\log^{4/5}(2/d)\,.
\tag{TL4}
$$
In particular, at a fixed deterministic $s<t$ one has
$$
\|A_i\|_2\geq c(t)d^{9/10}\log^{-2/5}(2/d)
\qquad(0<d\leq1/2)\,.
\tag{TL5}
$$
The same upper disagreement estimates hold for $s>t$ with $d=|f'(s)-f'(t)|$. The coalescence rate is used only for (TL4), (TL5) and the analogous explicit power.

**Proof. Step 1, proved, gives a recursion.** On the layer of sites $z_i=(i,-l-i)$, $i\in\mathbb Z$, write $D_i^u=B^u(z_i,z_{i+1})$. Define $U_i=D_i^s-D_i^t\geq0$, $R_i=(D_i^s)^+-(D_i^t)^+$, $L_i=(-D_i^t)^+-(-D_i^s)^+$. Then $U_i=R_i+L_i$ and $\mathbb E U_i=d$. On the next layer, with $l$ increased by one, the differences obey
$$
U'_i=R_i+L_{i+1}\,.
$$
Indeed at site $z_i-e_2$ the outgoing increments are the weight there plus $(D_i^u)^+$ and $(-D_i^u)^+$ respectively, by additivity and recovery. This is the antidiagonal transport of [diffusivity, Proposition 2](../../main/notes/diffusivity/REPORT.md).

Conditional on weights strictly above the layer, $D_i^t$ equals a constant plus $\omega_{z_i}-\omega_{z_{i+1}}$, and $U_i$ is fixed. This follows by the same recovery formula one layer earlier. Therefore
$$
\mathbb P\{D_i^t<0<D_i^s\}\leq\mathbb E U_i=d
$$
because the difference of two independent uniforms has density bounded by one. Ties have probability zero.

**Step 2, proved, counts occupied sites.** The reference map from this layer to the next is $i\mapsto i-\mathbf1_{\{D_i^t<0\}}$. Every occupied site, meaning $U_i>0$, sends positive mass along the reference map. It can send additional positive mass to the other possible site only on $\{D_i^t<0<D_i^s\}$. After $T$ layers, each occupied site lies either in the range of the composed reference map $F$ on all initial integers, or at the image of one extra output under the remaining reference steps. To see this, trace an incoming positive mass backward and use its last nonreference step, if one occurred.

For a single layer the reference map is the right inverse $i\mapsto\max\{j:j+\mathbf1_{\{D_j^t<0\}}\leq i\}$ of the nondecreasing geodesic step map on indices from the next layer back to this one. Consequently $F(i)=\max\{j:P(j)\leq i\}$ for the returning $T$-step geodesic map $P$. The integer $j$ belongs to the range of $F$ precisely when $P(j)<P(j+1)$. By stationarity and uniqueness of onward steps the probability is $p_T$.

Count final occupied sites in $[1,M]$. An extra output leading to this interval has its parent in $[1,M+T]$ since each step moves by zero or minus one. The expected number of occupied sites is therefore at most $M p_T+(M+T)T d$. Divide by $M$ and let $M$ tend to infinity to obtain $\mathbb P(U_0>0)\leq p_T+Td$ by stationarity. Each outgoing edge discrepancy requires $U_i>0$, proving (TL3). If $s>t$, the roles of larger and smaller slope are reversed and the only extra outputs have $D_i^s<0<D_i^t$, of probability at most $d$ by the same argument.

**Step 3, proved under the stated rate.** Use $p_T\leq C(t)T^{-1/4}\log(2T)$ with $T=\lceil(d^{-1}\log(2/d))^{4/5}\rceil$. This gives (TL4). The inequality $h\leq\|A_i\|_2\mathbb P(A_i>0)^{1/2}$ and (TL1) give (TL5).

## 3. A limit on comparing before projecting

Write $S^u(x,n)=\sum_{i=x}^{x+n-1}X^u_i$ and $S^u_n=S^u(0,n)$. Fix $0<a_0\leq (1-t)/4$. For each dyadic $n=2^j$ let $s_n<t$ be deterministic in the fixed compact interval, $\delta_n=t-s_n$ and $c_n=(s_n+t)/2$. For $u=s_n,t$ denote the position after $l$ steps of the recovering path from the origin by $P^u_l$. Set
$$
\epsilon_n=\max_{u\in\{s_n,t\}}\mathbb P\left\{\text{some }l\geq1\text{ has }|(P^u_l)_1-u l|>a_0 n+\delta_n l/2\right\}\,.
\tag{TL6}
$$
These are the two midpoint-cone errors in [corner, (DC21)](../../main/notes/corner/REPORT.md), with the intercept adapted to a horizontal gap. Define the difference of centered sums in the common environment by $Z_n=S^{s_n}_n-S^t_n$.

**Theorem 3.** Proved at author level with the indicated inputs. For every such sequence of labels the following hold.

1. For every $p>2$ there exists $C_p<\infty$ depending only on $p$ and the compact label interval such that
$$
\left\|\mathbb E[S^t(-2n,n)\mid\mathcal H]\right\|_2\leq\|Z_n\|_2+C_p n\epsilon_n^{1/2-1/p}\,.
\tag{TL7}
$$
2. Suppose $n^{-1/2}S^t_{\lfloor n\cdot\rfloor}$ converges to $\sigma W$ in $D[0,1]$ with $0<\sigma<\infty$ and $W$ standard Brownian motion. If $\epsilon_n\to0$ on the dyadics, then there exists $b>0$ such that
$$
\limsup_{j\to\infty}\mathbb P\{|Z_{2^j}|>b\sqrt{2^j}\}>0\,.
\tag{TL8}
$$
3. Given [01](../../main/results/01-moments/proof.md), [(P2) of 04](../../main/results/04-spread/proof.md) and the implication of [projective, Proposition 1](../../main/notes/projective/REPORT.md), it is impossible for $\|Z_n\|_2+n\epsilon_n^{1/2-1/p}\leq C n^a$ on all dyadics with fixed $p>2$, $0\leq a<1/3$ and $C<\infty$.

Part 2 concerns the exact centered discrepancy, including cancellation of its mean. Part 3 concerns estimating this discrepancy in $L^2$ before conditioning. It leaves the natural conditional norm in (J1) open.

**Proof. Step 1, proved, couples two horizontal rays.** For an integer $q\geq n$, consider all $s_n$ horizontal edges whose two endpoints are at or to the left of $-q e_1$ and all $t$ horizontal edges whose endpoints are at or to the right of $0$, on row zero. Their joint law can be coupled to the product of its marginals with probability of mismatch at most $4\epsilon_n$.

Use the separating line
$$
x_1=c_n(x_1+x_2)-(1-c_n)q/2\,.
$$
The $s_n$ path from $-q e_1$ lies strictly on the left if its cone event in (TL6) does not occur, since $(1-c_n)q/2>a_0n$. The same holds for the right side and the $t$ path from zero. These two bounds cover the entire respective rays. In fact at the level of a later horizontal start, a path from a start farther left is weakly to its left. It cannot overtake afterwards since paths in the same direction coalesce when they meet. Before that level its first coordinate is at most the first coordinate of the later start minus the level gap. This places it strictly to the left of the line for the earlier portion on the left ray. On the right ray one uses the path from zero as the earlier one. Uniqueness of recovering steps holds by conditioning on the two successor weights at each site. Apply the finite-subset resampling argument of Proposition 1 with these bounds in both the original and changed environments. The same coupling holds after arbitrary deterministic translation.

In particular couple $S^{s_n}(-2n,n)$ and the $t$ ray to independent copies by taking $q=n$. For a function of the $t$ ray of $L^2$ norm one subtract the expectation of the product in the independent coupling, which is zero. Each of the two terms on the mismatch event is bounded by $\|S^{s_n}_n\|_p (4\epsilon_n)^{1/2-1/p}$ by Hölder's inequality. The moment bound (M1) of 01 gives $\|S^{s_n}_n\|_p\leq C'_p n$. Conditional contraction and translation invariance give (TL7).

**Step 2, proved under the assumptions of part 2, locates two exits.** We show that on an infinite subsequence of dyadics there is a fixed integer $M\geq1$, with
$$
m=Mn,\qquad T=\lceil16m/\delta_n\rceil,\qquad \rho=t/(1-t),
$$
such that the first entrance column $K^t$ to row $T$ from zero at label $t$ satisfies
$$
\mathbb P\{|K^t-\rho T|\leq m/8\}\longrightarrow1\,.
\tag{TL9}
$$
If $\delta_n\geq n^{-1/4}$ infinitely often, use that subsequence and $M=1$, so $T\leq17n^{5/4}$. We include the needed argument. For a label $u$ write $H^u(k)=B^u((0,T),(k,T))$. The independent slab of rows $0,\ldots,T-1$ gives rewards
$$
G_x(k)=L((x,0),(k,T-1))+\omega_{(k,T-1)}\qquad(k\geq x).
$$
For $x=0,m$, the uncentered height relative to $(0,T)$ equals
$$
B^u((x,0),(0,T))=\max_{k\geq x}\{G_x(k)-H^u(k)\}\,.
\tag{TL10}
$$
This follows from domination and the first entrance of a recovering path, finite by (M1) of 01. Top profiles use only weights in rows at least $T$ by the point-to-point limit. For $u=t$, $K^t\leq C_0T$ with probability tending to one for a fixed large $C_0$ by [05, (B8)](../../main/results/05-slab/proof.md), or by the fixed-cone bound for $t$. Uniformly for $0\leq k\leq C_0 T$,
$$
G_0(k)\leq L(0,(k,T))\leq g(k,T)+O_{\mathbb P}(\sqrt{T\log(2T)})
$$
by (M3) of 01 and a union bound. At $k_0=\lfloor\rho T\rfloor$, the reverse bound on $G_0(k_0)$ up to the same error follows by applying (M3) to displacement $(k_0,T-1)$ and using local Lipschitz continuity of $g$ near $(\rho,1)$. The centered top profile has maximum absolute value $O_{\mathbb P}(\sqrt T)$ on this range by the assumed functional limit and stationarity. The deficit $\mu_1(t) k+\mu_2(t) T-g(k,T)$, with $\mu_2(t)=\mathbb E B^t(0,e_2)$, is bounded at $k_0$ and at least $c(t,C_0)n^2/T$ for $|k-\rho T|>n/8$ by the supporting parabola of 01. Since $T\leq17 n^{5/4}$, $\sqrt{T\log(2T)}=o(n^2/T)$. The maximum in (TL10) implies (TL9).

In the remaining case $\delta_n<n^{-1/4}$ for all sufficiently large dyadics. Fix a dyadic integer $A>1$ with $\theta=A^{-1/8}<(1-t)^2/4096$. Infinitely many dyadics satisfy $\delta_{An}\leq\theta\delta_n$. Otherwise iterating the opposite strict inequality on $n,An,A^2n,\ldots$ contradicts the eventual upper bound. Use this subsequence and take an integer $M\geq100A/(1-t)^2$. At the entrance to row $T$, the $t$ cone of (TL6) at scale $An$ yields
$$
(1-t)|K^t-\rho T|\leq a_0 A n+\tfrac12\delta_{An}(K^t+T)
$$
except with probability $\epsilon_{An}\to0$. Substitute $K^t+T\leq |K^t-\rho T|+T/(1-t)$. Since $\delta_{An}\leq1-t$ for all large $n$, this gives
$$
|K^t-\rho T|\leq \frac{2a_0 An}{1-t}+\frac{\delta_{An}T}{(1-t)^2}
\leq m/8
$$
by $T\leq17m/\delta_n$ and the choices of $A,M$. This proves (TL9) also in the second case.

**Step 3, proved under the assumptions of part 2, separates the top profiles.** Restrict (TL10) at $u=t$ and $x=0,m$ to integer columns in
$$
W_x=[x+\rho T-m/8,\ x+\rho T+m/8]\,.
$$
These windows are feasible since $\rho T\geq 16m/(1-t)$. By (TL9) and translation the two restrictions preserve both maxima with probability tending to one. For $u=s_n$ restrict instead to $x\leq k\leq R$, where
$$
R=m+\left\lfloor\frac{c_n T+a_0 n}{1-c_n}\right\rfloor\,.
$$
For a path of label $s_n$ from $x$, the upper cone in (TL6) yields $k-x\leq c_n(k-x+T)+a_0 n$ at the first entrance except with probability at most $\epsilon_n$. These two restrictions also preserve both maxima with probability tending to one.

Put $p=\lfloor\rho T-m/4\rfloor$. The $s_n$ restricted sums use only top increments with both endpoints in $[0,R]$. Differences of the two $t$ maxima use only top increments with both endpoints in $[p,p+2m]$, since $H^t(p)$ cancels. These sets are separated by at least $n$ for all large $n$. Indeed
$$
\rho T-\frac{c_n T}{1-c_n}=\frac{\delta_n T}{2(1-t)(1-c_n)}\geq8m,
\qquad
\frac{a_0n}{1-c_n}\leq n/4\,.
$$
By Step 1, in computing the restricted sums one can replace the two top intervals by independent copies with the same marginal laws with error at most $4\epsilon_n$ in every event probability. The slab remains independent of both top intervals since every maximum after restriction is a function of the slab and the indicated profiles.

**Step 4, proved under the assumptions of part 2, uses Brownian fluctuations.** In the product construction of Step 3, condition on the slab and the $s_n$ top interval. The restricted $s_n$ difference of maxima after subtracting $m\mu_1(s_n)$ and dividing by $\sqrt m$ is fixed. Write $F(j/m)=[H^t(p+j)-H^t(p)-\mu_1(t)j]/\sqrt m$ for $0\leq j\leq2m$, with linear interpolation. This independent path converges in distribution in $C[0,2]$ to $\sigma W$ by stationarity and the assumed limit. Here the uniform distance to the step path tends to zero in probability by the union bound and the finite second moment of an increment.

For each sign, let $u_\pm$ be continuous, zero on $[0,1/2]$, equal to $\pm1$ on $[1,2]$, and affine between those intervals. The probability of $\|F-u_\pm\|_\infty<1/8$ is bounded below by a fixed $c>0$ for all large $n$ for each sign. Indeed Brownian motion with positive variance has positive probability of lying in either open ball. For example take a sufficiently fine finite partition containing the breakpoints. The joint Gaussian density of the values at the positive times gives positive probability of matching the specified values within $1/32$. The independent bridges between partition points stay within $1/32$ of their chords with positive probability by Brownian scaling and continuity. Apply weak convergence to the balls.

For large $n$, the positions $(k-p)/m$ lie in $[0,1/2]$ on $W_0$ and in $[1,2]$ on $W_m$. On the two respective events the restricted centered $t$ sum divided by $\sqrt m$ is within $1/4$ of $D+1$ or $D-1$, where $D$ is the same restricted centered quantity computed with a linear profile of slope $\mu_1(t)$. This follows from (TL10) since changing each score in a maximum by at most $1/8$ in scaled units changes the maximum by at most $1/8$. For every fixed value of the restricted $s_n$ sum in scaled units, at least one of the centers $D\pm1$ is at distance at least one from it. Thus
$$
\mathbb P\{|S_m^{s_n}-S_m^t|>\sqrt m/2\}\geq c-o(1)
$$
on the subsequence, returning to the original law and unrestricted maxima by Step 3. The difference on the left is a sum of $M$ translates of $Z_n$. By the union bound,
$$
M\mathbb P\{|Z_n|>\sqrt n/(2\sqrt M)\}\geq c-o(1)\,.
$$
This proves (TL8).

**Step 5, proved given the stated inputs.** A bound as in part 3 forces $\epsilon_n\to0$. By (TL7), partitioning $[-2^j,-1]$ into $[-1,-1]$ and $[-2^{k+1},-2^k-1]$ for $0\leq k<j$ bounds the reversed predictor by $C'(1+\sum_{k<j}2^{ak})$. With $a<a'<1/3$ this is at most $C'' 2^{ja'}$. The stated projective implication gives a positive Brownian limit, contradicting (TL8) because $\|Z_n\|_2=o(\sqrt n)$.

**Remaining question.** With $Z_n^{\rm left}=S^{s_n}(-2n,n)-S^t(-2n,n)$, only $\|\mathbb E[Z_n^{\rm left}\mid\mathcal H]\|_2$ is needed in (TL7) in place of $\|Z_n\|_2$. The argument for (TL8) uses independent top-profile fluctuations and supplies no lower bound on the projection to $\mathcal H$. An upper bound of order $n^a$ with $a<1/3$ after projection is open.
