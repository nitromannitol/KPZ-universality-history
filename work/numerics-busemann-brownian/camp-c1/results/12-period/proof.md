# An all-length variance estimate from maxima over translated intervals

Take independent uniform $[0,1]$ weights on $\mathbb Z^2$, and let $L(x,y)$ omit the final vertex in a last-passage path from $x$ to $y$. Write $g$ for the shape and $f(t)=g(t,1-t)$. Suppose $0<t<1$, $f$ is differentiable at $t$, and for some $\kappa>0$
$$
 f(t)+f'(t)(u-t)-f(u)\geq\kappa(u-t)^2\qquad(0\leq u\leq1)\,.
\tag{PM1}
$$
In direction $(t,1-t)$ let $B(x,y)$ be the limit of $L(x,z)-L(y,z)$, set $\mu=\nabla g(t,1-t)$ and write
$$
 S_n=B(0,ne_1)-\mu_1 n,\qquad v(n)=\mathbb E S_n^2\,.
$$

**Theorem 1.** Proved, author claim. For every $t,\kappa$ as in (PM1) there is a $c=c(t,\kappa)>0$ such that
$$
 v(N)\geq c\frac{N^{5/11}}{(\log(2N))^{1/11}}\qquad(N\geq1)\,.
\tag{PM2}
$$
This holds at the smallest maximizer $t_*$ of $f(u)+(u-1/2)^2$, with $\kappa=1$, using [Janjigian, Rassoul-Agha and Seppäläinen, version 1, Theorem 2.1](../../sources/2611.33433v1.pdf) for differentiability.

The direction, moments, tails and ordinary passage concentration are from [01, Theorem 1 and Corollary 2](../01-moments/proof.md). We use [02, (V8)–(V11)](../02-variance/proof.md), [03, especially (E5)–(E6)](../03-exits/proof.md), the comparison of optimizing paths used in [04, Step 2](../04-spread/proof.md), [05, (B6)–(B9)](../05-slab/proof.md), and the tilted estimate in the proof of [(EN8)](../10-endpoint/endpoint.md). The inputs from 01–05 have [author checks of 01–04](../../checks/whole-proofs-01-04.md) and [05](../../checks/whole-proof-05.md). We also use the fixed-relative deviation estimates [09, Theorem 1](../09-labels/proof.md). All constants below may depend on $t,\kappa$. They are uniform in the small constant $\delta$ chosen in Step 7. Lower thresholds on $N$ may depend on $\delta$.

The hypothesis that $v(N)$ is small says little directly about the variation of a profile within one period of length $N$. Instead we test the maximum on such an interval. Before seeing the slab, choose the start with largest conditional median in the interval. Its loss compared with choosing the best start after seeing the slab can be bounded using a partner translated by several periods. Indeed when the winning path is revealed, paths avoiding it have only a smaller chance of scoring highly. The other possibility, that the translated path intersects the winner, requires a large displacement.

The expected maximum on the top interval equals that on the bottom interval. The preceding comparison thus gives a small mean cost for an ordinary slab path starting at a column chosen independently of the slab. The shape bound then localizes its terminal column. Monotonicity in the start lets one interval on either side of zero control the path from zero.

## Proof

**Step 1. Scaling and a bound on errors over whole periods, proved.** For fixed $0<\delta<1$ and large $N$ write
$$
 \ell=\log(2N),\qquad V=\delta N^{5/11}\ell^{-1/11},\qquad T=\lfloor N V\rfloor,\qquad
 D=(NV)^{1/3}\,.
$$
We may assume $v(N)\leq V$. For a row and an origin on it let $S(a,b)$ mean the centered cocycle from column $a$ to column $b$ relative to that origin. Put
$$
 Z=\max_{0\leq a<N}\sup_{p\in\mathbb Z\setminus\{0\}}
       |S(a,a+pN)|/|p|\,.
$$
Uniformly for these deterministic rows and origins we have
$$
 \|Z\|_2\leq C D,\qquad
 \mathbb P(Z>u)\leq C D^3/u^3\qquad(0<u\leq N)\,.
\tag{PM3}
$$

For each $a$ the maximal probability for the supremum is at most $2V/u^2$ by the stationary maximal inequality of [02, proof of (V7)](../02-variance/proof.md), applied separately to the squares of the successive forward and backward blocks. The same argument for fourth powers gives a bound $C N^4/u^4$ by the fourth moment in 01 and the triangle inequality.

For $D\leq u\leq N^3$ take $r=\lfloor c_1\min(u,N)\rfloor$ with $c_1<\min(1/4,1/(8(\mu_1+1)))$. For each such threshold, except with probability $O(N^{-20})$ all uncentered horizontal sums of length $r$ starting at $a+pN$, $0\leq a<N$ and $p\in\mathbb Z$, are at most $(1+|p|)(\mu_1+1)r$. For $|p|\leq N^{20}$ this follows by [09, (L1)](../09-labels/proof.md) and a union bound, since $r\geq N^{1/3}$ for sufficiently large $N$. For larger $|p|$ sum the fourth-moment bounds $C(1+|p|)^{-4}$ over $a,p$.

On this event the supremum of the normalized absolute sums in the definition of $Z$ changes by at most $3(\mu_1+1)r$ between any two indices at distance at most $r$. Indeed subtract the increments at the two ends of a block, using nonnegativity and the full length-$r$ bound from the smaller index and its translate. Thus $Z>u$ gives at least $r$ indices at which this supremum exceeds $u/2$. Counting them and using the single-index bound proves (PM3) in the range $D\leq u\leq N$. For $u<D$ use one. For $N<u\leq N^3$ this gives
$$
 \mathbb P(Z>u)\leq C V/u^2+C N^{-20}\,.
$$
For $u>N^3$ the union of the fourth-power estimates costs $C N^5/u^4$. Integrate against $2u$ using the bound one at small $u$. The result is at most $C(D^2+V\ell+1)\leq C'D^2$, proving (PM3).

**Step 2. Stationary slab maxima, proved.** Fix an arbitrary integer $h\in[T,2T]$ and write $\rho=t/(1-t)$, $k_0=\lfloor\rho h\rfloor$. Use absolute columns. For $x\leq y$ let
$$
\begin{aligned}
 R_x(y)&=L((x,0),(y,h-1))+\omega_{(y,h-1)}
                   -\mu_1(y-x)-\mu_2h,\\
 U_x&=\max_{y\geq x}R_x(y),\qquad b=-\mathbb E U_0,\\
 H(y)&=-B((k_0,h),(y,h))+\mu_1(y-k_0),\\
 F_x&=\max_{y\geq x}\{R_x(y)+H(y)\}
 =B((x,0),(k_0,h))-\mu_1(k_0-x)-\mu_2 h\,.
\end{aligned}
$$
Let $K(x)$ be the absolute terminal column maximizing the last expression, the first entrance on row $h$ of the recovering path from $(x,0)$. The maximum representation, uniqueness and moments are from 03, 05. The cost bound (E5) of 03 gives $b\geq0$. Put
$$
 Y=\mathbb E|K(0)-\rho h|,\quad y_0=1+Y/N,\quad
 W=C_2\sqrt{h\ell},\qquad L_0=(D y_0)^{3/4} W^{1/4}\,.
$$
Use a sufficiently large constant $C_2$ as specified in Step 4. Here $W<N$ and $W\geq D$ for large $N$. Denote by $\mathbb P_s,\mathbb E_s$ the conditional law and expectation over rows $0,\ldots,h-1$ with the upper rows fixed. The profile $H$ uses only those upper rows. Write $q_x$ for a conditional median of $F_x$, using the lower median for measurability. The conditional distribution is continuous since the weight at $(x,0)$ enters additively and independently.

For each interval $I\subseteq[-N,N]$ of integer starts, set
$$
 M_I=\max_{x\in I} F_x,\qquad q=\max_{x\in I}q_x,\qquad
 x_* = \min\{x\in I:q_x=q\}\,.
$$
In particular $x_*$ is independent of the slab. We claim
$$
 \mathbb E(M_I-q)^++\mathbb E(q-F_{x_*})^+\leq C L_0\,.
\tag{PM4}
$$

**Step 3. Conditional comparison with a translated interval, proved.** Let $p\geq4$ be an integer and let $0<u\leq W$. Call the event
$$
 \mathcal D=\{\max_{x\in I}|F_x-F_{x+pN}|>u/2\}
$$
a discrepancy, and let $\mathcal C$ be the event that for at least one $x\in I$ the stationary slab paths from $x$ and $x+pN$ intersect. If they intersect, their terminal columns agree by uniqueness of the continuation. Since the terminal column is nondecreasing in the start by planarity, $\mathcal C$ implies $K(N)\geq K((p-1)N)$. The marginal law of $K(x)$ is that of $x+K(0)$, so
$$
 \mathbb P(\mathcal C)\leq 2Y/((p-2)N)\,.
$$
The difference $F_x-F_{x+pN}$ is precisely the centered bottom cocycle over $p$ periods. Cover $[-N,N]$ by three intervals of $N$ consecutive integers. By (PM3),
$$
 \mathbb P(\mathcal D)\leq C(pD/u)^3\,.
\tag{PM5}
$$

![A translated start and the chosen path in a slab](period.svg)

The left panel shows an avoiding path from a translated start. In the right panel coalescence forces both stationary paths to have the same terminal column, and all the starts between them have this terminal column too.

We give the conditional comparison in detail. On fixing the upper rows, consider the path maximizing $M_I$ and its start $x$. This path is unique almost surely because distinct candidate paths have different counted sets and the slab weights have continuous distributions. For any fixed candidate path $\pi$, condition on its vertex weights. The event that $\pi$ wins is decreasing in the remaining independent slab weights. A path from $x+pN$ avoiding the vertices of $\pi$ and scoring above a fixed threshold is an increasing existence event in those remaining weights. Harris's inequality bounds the probability of the two events together by the product of their probabilities. The second probability is at most the unrestricted probability for a path from $x+pN$ above threshold, since paths avoiding $\pi$ do not use its weights. Harris's inequality applies to these countable comparisons by finite approximation. A lower threshold on the winning score of $\pi$ depends only on the specified weights. Thus we can integrate over those weights and sum over the countably many candidate paths. The same comparison applies to a single fixed start.

Let $d=\mathbb P_s(\mathcal D)$, $e=\mathbb P_s(\mathcal C)$. For every $x\in I$,
$$
 \mathbb P_s(F_{x+pN}>q+u/2)\leq\tfrac12+d\,.
$$
If $M_I>q+u$ then outside $\mathcal D\cup\mathcal C$ the partner of its maximizing start has a disjoint path above $q+u/2$. By the comparison just proved, for $a=\mathbb P_s(M_I>q+u)$,
$$
 a\leq d+e+(1/2+d)a,\qquad a\leq4d+2e\,.
$$

For the start $x_*$ one also has $\mathbb P_s(F_{x_*+pN}>q-u/2)\geq1/2-d$. Denote this last probability by $a'$. Applying the same comparison to the upper events with thresholds $q-u$ at $x_*$ and $q-u/2$ at $x_*+pN$ gives
$$
 \mathbb P_s(F_{x_*}\geq q-u,\ F_{x_*+pN}>q-u/2)
 \leq \mathbb P_s(F_{x_*}\geq q-u)\,a'+e\,.
$$
But $F_{x_*}<q-u$ and $F_{x_*+pN}>q-u/2$ together imply $\mathcal D$. Subtraction gives $\mathbb P_s(F_{x_*}<q-u)\leq4d+2e$. Taking expectations and using (PM5), we conclude
$$
 \mathbb P(M_I>q+u)+\mathbb P(F_{x_*}<q-u)
 \leq C\{(pD/u)^3+y_0/p\}\,.
\tag{PM6}
$$
For $u\geq D$ take $p=\max(4,\lceil y_0^{1/4}(u/D)^{3/4}\rceil)$. The right side is at most $C(D y_0/u)^{3/4}$. Integrating over $0<u\leq W$ with the bound two below $D$ costs $C L_0$.

**Step 4. The upper cutoff, proved.** The part of the integral above $W$ is $o(1)$, uniformly in $h,I$. To see this, set $d_0=\lceil C_3 h\rceil$ with $C_3>2+2\rho$ and define functions $a_x$ of the upper profile by replacing $R_x(y)$ in $F_x$ with
$$
 g(y-x,h-1)-\mu_1(y-x)-\mu_2 h
$$
and restricting $0\leq y-x\leq d_0$. For sufficiently large fixed $C_2$,
$$
 \mathbb P\{\max_{|x|\leq N}|F_x-a_x|>W/4\}\leq C N^{-30}\,.
$$
Indeed the events $K(x)-x>d_0$ have probability smaller than every inverse power of $N$ by [09, (L1)](../09-labels/proof.md) and (PM1). On such an event the path at its entrance has horizontal fraction at least $C_3/(C_3+1)>t$. Sum the fixed-aperture probabilities over path lengths at least $h$ and over starts. For the remaining choices the lengths are at most $(C_3+2)h$ and $N\leq h\leq 2N^2$. Use (M3) in 01 for the ordinary passage times, choosing $C_2$ sufficiently large that both the bias and an error of $1$ fit inside $W/8$ and the probability of a further deviation above $W/8$ is at most $2N^{-36}$ per choice. This proves the displayed bound by a union bound.

Except for an upper-profile event of probability at most $2C N^{-30}$, the preceding conditional failure probability is less than $1/2$, so all the $q_x$ are within $W/4$ of $a_x$. Hence the two positive parts in (PM4) are at most $W/2$ outside an event of probability $O(N^{-30})$. Their second moments are at most $C N^5$ by (M1), additivity along deterministic coordinate paths and $|q_x|^2\leq2\mathbb E_s|F_x|^2$. Cauchy–Schwarz now proves the cutoff and completes (PM4).

**Step 5. The cost of the chosen start, proved.** We first record the bound
$$
 \mathbb E|U_0|\leq b+C L_0\,.
\tag{PM7}
$$
Averaging $F_0$ over the top with the slab fixed dominates $U_0$ by testing the ordinary maximizing column against the independent centered terminal profile. This test is integrable by conditioning on that column, which has a finite first moment. Write $\mathbb E_t$ for this average. Since $\mathbb E_t\mathbb E_s F_0=0$,
$$
 \mathbb E U_0^+\leq \mathbb E|\mathbb E_t(F_0-\mathbb E_s F_0)|
 \leq 2\mathbb E|F_0-q_0|\leq C L_0
$$
by (PM4) for the singleton. This proves (PM7).

Take in turn the two intervals $[0,N-1]$ and $[-N+1,0]$ of integer starts, and let $x_*$ denote the selected start in each case. For this interval put
$$
 A=K(x_*)-x_*-\rho h,\qquad
 B_s=-\mathbb E_s R_{x_*}(K(x_*)),\qquad B_0=\mathbb E B_s\,.
$$
Here $B_s\geq b$ since $x_*$ is fixed given the upper rows and the unrestricted ordinary maximum has mean $-b$.

For sufficiently small $\lambda>0$ put
$$
 A_\pm(x)=\sup_{y\geq x}\{R_x(y)\pm\lambda(y-x-\rho h)\}\,.
$$
The proof of (EN8), using only (E5) and the ordinary maxima, gives
$$
 \mathbb E_s\max(A_+(x_*),A_-(x_*))
 \leq C(h\lambda^2+b+L_0)\,.
$$
Indeed (E5) and completing the square give $\mathbb E A_\pm(0)\leq Ch\lambda^2$. Their sum is at least $2U_0$. Thus (PM7) bounds the first absolute moment of the sum and both absolute means by $C(h\lambda^2+b+L_0)$. Both maxima are increasing, so Harris's inequality applied to one and the sign of the centered other bounds the centered absolute first moment of each by that of their sum. Translation and independence of the selected start give the conditional estimate.

Consequently
$$
 \lambda\mathbb E_s|A|\leq C(h\lambda^2+B_s+L_0)\,.
$$
Choose $\lambda$ proportional to $\min(1,\sqrt{(B_s+L_0)/h})$ separately for each fixed profile. This yields
$$
 \mathbb E_s|A|\leq C\{\sqrt{h(B_s+L_0)}+B_s+L_0\}\,,
 \qquad
 \mathbb E_s(|A|\wedge 2d_0)\leq C\sqrt{d_0(B_s+L_0)}\,.
\tag{PM8}
$$
For the second bound, use $B_s+L_0\leq d_0$ directly and the cap otherwise.

Let $M^+=\max_{0\leq a<N} H(k_0+a)$, and let $Z^+$ be the variable (PM3) on the upper row with origin $k_0$. By stationarity, additivity and centering, $\mathbb E M_I=\mathbb E M^+$. In fact the increments of $F_x$ and $H(y)$ on their respective rows are negatives of centered horizontal increments. By Euclidean division of the terminal column relative to $k_0$,
$$
 H(K(x_*))\leq M^+ + C(1+|A|/N)Z^+\,.
$$
Subtracting $F_{x_*}$ and applying (PM4) gives
$$
 B_0\leq C L_0+C D+C N^{-1}\mathbb E[Z^+ |A|]\,.
$$
For the final expectation the cap $2d_0$ in (PM8) costs $o(1)$ since (L1) bounds $\mathbb P(|A|>2d_0)$ by any inverse power of $N$ by a union bound over the possible starts. The fourth moment of $A$ is polynomially bounded by (B6), and $Z^+$ has the second moment bound (PM3). As $Z^+$ is fixed given the upper rows, (PM8) and Cauchy–Schwarz give
$$
 B_0\leq C(L_0+D)+C D N^{-1}\sqrt{d_0(B_0+L_0)}\,.
$$
Absorbing the square root by Young's inequality, and averaging the first inequality of (PM8), proves
$$
 B_0\leq C E_0,\qquad
 \mathbb E|A|\leq C(\sqrt{h E_0}+E_0),\qquad
 E_0=L_0+D+D^2d_0/N^2\,.
\tag{PM9}
$$

**Step 6. Closing the displacement bound, proved.** Monotonicity gives $K(x_*^-)\leq K(0)\leq K(x_*^+)$ for the two chosen starts. Hence (PM9) implies
$$
 y_0\leq 2+C\{\sqrt{h E_0}+E_0\}/N\,.
$$
Uniformly in the tested heights,
$$
 L_0\leq C (NV)^{3/8}\ell^{1/8} y_0^{3/4},\qquad
 \frac{h}{N^2}(NV)^{3/8}\ell^{1/8}\leq C\delta^{11/8},\qquad
 \frac{h}{N^2}\{D+D^2d_0/N^2\}=o(1)\,.
$$
For the middle bound use $(NV)^{11/8}=\delta^{11/8} N^2\ell^{-1/8}$. For the last, $hD/N^2$ is at most $C N^{-2/33}$ and $hD^2d_0/N^4\leq C(hD/N^2)^2$. Thus $h E_0/N^2\leq C\delta^{11/8} y_0^{3/4}$ for sufficiently large $N$ depending on $\delta$. Since $h\geq N$ and $y_0\geq1$, the preceding bound for $y_0$ first gives $y_0\leq C$ independently of $\delta$, and then
$$
 \mathbb E|A|\leq C\delta^{11/16} N
$$
for both selected starts. All these estimates use only $h$ between two fixed positive multiples of $T$. Taking these multiples to be $(1-t)/2$ and $2$ we obtain
$$
 \sup_{(1-t)T/2\leq h\leq2T}
 \mathbb P(|K(0)-\rho h|>2N)\leq C_4\delta^{11/16}.
 \tag{PM10}
$$
Indeed if both selected displacements have magnitude at most $N$, then monotonicity gives the desired bound $2N$ for the middle start.

**Step 7. Testing the original length, proved.** For every level $r$ with $T\leq r\leq2T$ take $h=\lfloor(1-t)r\rfloor$. As in (V8) of 02, (PM10) gives $\mathbb P(|(P_r)_1-tr|>5N)\leq C_4\delta^{11/16}$ for the vertex $P_r$ at level $r$, uniformly per level. The test variable in the proof of (V11) has variance at most $CTN$. In (V11) replacing the difference of the two values of the test function by $-(1-t)$ costs at most $4 C_4 \delta^{11/16}$ per summand, since the function has absolute value at most six and $w(1-w)\leq1/4$. Choose the fixed $\delta$ so that $4 C_4\delta^{11/16}<(1-t)/4096$. The path count after (V11) gives a main term of magnitude at least $(1-t)(T-N+1)/2048$ while the contribution from levels at the ends is at most $3N=o(T)$. Hence Cauchy–Schwarz gives $v(N)\geq cT/N\geq c'V$. If $v(N)>V$ then this last inequality holds on reducing the constant. At the remaining bounded lengths the independent initial weight contributes variance $1/12$ as in 02. This proves (PM2).

## What remains

The selected direction still requires the covariance estimate [(B4)](../05-slab/proof.md) and a criterion giving the full functional limit. The period comparison is a lower bound for one variance at a time. It does not compare the three variances in an adjacent-block covariance defect.

