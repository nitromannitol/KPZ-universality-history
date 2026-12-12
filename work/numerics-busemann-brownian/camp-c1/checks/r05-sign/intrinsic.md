# The mean cost of a terminal column

Take the weights, $t,\rho,\mu$, $R_x^m(j)$ and $U_x^m$ of [the finite slab comparison](clipping.md). In particular the first horizontal coordinate of the start is $x$, the last is $j$, and $R_x^m(j)$ subtracts the plane $\mu_1(j-x)+\mu_2 m$ from the reward including the last vertex in row $m-1$. Let
$$
 a_m(j)=-\mathbb E R_0^m(j),\qquad
 e_m=\min_{j\geq0}a_m(j),\qquad
 b_m=-\mathbb E U_0^m,\qquad D_m=\mathbb E |U_0^m|\,.
$$
For $A\geq D_m+e_m$ put
$$
 I_m(A)=\{j\geq0:a_m(j)\leq 2A\},\qquad w_m(A)=|I_m(A)|\,,
$$
using integer columns throughout. Let $j_m$ be the least minimizer of $a_m$. All constants without displayed arguments in the first two statements depend only on the law and the direction.

**Theorem 1.** Proved at author level, pending check. There exist $c,C>0$ such that $0\leq b_m\leq e_m$ for every $m\geq1$, and for all integers $m,K\geq1$,
$$
 D_m+e_m\geq c m^{1/5},\qquad
 D_m\leq C K^{-1/2}D_{Km}+C K^{1/2} b_m\,.
\tag{IN1}
$$
For $A\geq D_m+e_m$, the set $I_m(A)$ is a nonempty finite integer interval and
$$
 c A \leq w_m(A)\leq C(\sqrt{m A}+A)\,.
\tag{IN2}
$$
For all $L\geq1$ and $z\geq1$,
$$
 \mathbb P\{\text{some } j:\ |j-j_m|\geq L w_m(A),
                 \ R_0^m(j)\geq-z A\}
 \leq C\left(\frac zL+\frac1{\sqrt L}\right)\,.
\tag{IN3}
$$
For each $K_0<\infty$ there is $C(K_0)$ such that if $A'\geq D_{2m}+e_{2m}$ and $A'\leq K_0 A$, then
$$
 w_{2m}(A')\leq C(K_0)w_m(A)\,.
\tag{IN4}
$$

**Theorem 2.** Conditional on $v(n)\leq C_0 n^\beta$ for every integer $n\geq1$ with $2/3\leq\beta<1$, $C_0<\infty$. Let $a_\beta<a<1/2$ and $\omega=a/(2-a)$ be as in [Corollary 2 of the finite slab comparison](clipping.md). There are constants $c,C>0$, also depending on $a,\beta,C_0$, for which
$$
 D_m+e_m\leq C m^\omega,\qquad w_m(C m^\omega)\geq c m^{1/(1+\beta)}
 \qquad(m\geq1)\,.
\tag{IN5}
$$

**Theorem 3.** Proved at author level, pending check. One has
$$
 \limsup_{i\to\infty}\ \frac{b_{2^i}}{2^{i/5}}>0\,.
\tag{IN6}
$$

The mean cost estimate for a rule choosing an endpoint is [04, (P7)](../../results/04-spread/proof.md), using the uniform direction and moments of [01, Theorem 1 and Corollary 2](../../results/01-moments/proof.md). The power upper bound on $D_m$ and the estimates on a likely interval of endpoints for (IN5) use [the argument through (P18) of 04](../../results/04-spread/proof.md) with the change of exponents in [Step 5 of the finite slab comparison](clipping.md). The use of a reversed path in (IN3) is related to [the crossing in Step 5 of 04](../../results/04-spread/proof.md). Here a deterministic displacement on that path makes the other start deterministic too.

For Theorem 3 we use the Walsh estimate proved in [the covariance bounds, (SG4)](REPORT.md). A translation along an antidiagonal gives a small probability for a prescribed site because a path visits at most one site per antidiagonal. To compare successive heights, the excess of the longer maximum over the sum of two independent shorter maxima is nonnegative. The loss of second moment from this excess can be bounded using only its mean and the lower tail of the shorter maxima.

The first estimate in (IN1) uses independent uniform weight scores and a path to a fixed terminal column. For the second estimate, a concatenation of $K$ independent copies of the maximizing path gives a lower bound on a longer maximum. If the negative mean of a single copy is small compared to the fluctuations, this lower bound has positive part of order at least $\sqrt K$ times the fluctuations. To pass from a positive probability of an affordable endpoint to a mean cost bound we use log-concavity of the distribution function of the ordinary passage.

## Proof of Theorem 1

**Step 1. Deterministic mean costs, proved.** The tail in [04, (P5)](../../results/04-spread/proof.md) gives finiteness of the ordinary maximizing displacement and all its moments at fixed height. By [04, (P7)](../../results/04-spread/proof.md), $b_m\geq0$ and
$$
 a_m(j)\geq c (j-\rho m)^2/(j+m)\qquad(j\geq0)\,.
\tag{IN7}
$$
It follows that $j_m$ exists, $b_m\leq e_m$ and the upper bound in (IN2) holds. Monotonicity of the path differences in [Step 1 of the finite slab comparison](clipping.md) gives convexity of $a_m$ on the integers by taking expectations at starts zero and one. This proves that $I_m(A)$ is an interval. Extending a path by one horizontal step gives $a_m(j+1)\leq a_m(j)+\mu_1$. Starting at $j_m$ and using $a_m(j_m)\leq A$ proves the lower bound in (IN2).

**Step 2. A path to a fixed column, proved.** Fix $m$ and put $A=D_m+e_m$, $V=R_0^m(j_m)$. Since $V\leq U_0^m$ and $\mathbb E V=-e_m$, one has $\mathbb E|V|\leq 2A$. The additive independent contribution of $\omega_0$ to every maximum implies $D_m\geq1/4$. Thus for the first part of (IN1) it suffices to treat large $m$ with $A\leq m^{1/5}$. In particular $j_m\leq C m$ by (IN7).

Let $P$ be a maximizing path for $V$ and $X_l$ its first column in row $l$, $1\leq l<m$. We claim
$$
 \mathbb E |X_l-\rho l|\leq C\sqrt{m A}\qquad(1\leq l<m)\,.
\tag{IN8}
$$
For small $\lambda>0$ let $V_\pm$ be the maxima to the same fixed endpoint, adding $\pm\lambda(X_l-\rho l)$ for each candidate path using its own first column on row $l$. The reward of the prefix before first entering row $l$ is bounded by the corresponding tilted ordinary maximum at height $l$. Its mean is at most $C l\lambda^2$ by [04, (P7)](../../results/04-spread/proof.md). In fact for mean displacement at most $2(\rho+1)l$ complete the square against the cost there. For larger mean displacements the linear lower bound on the cost absorbs the tilt. The maximizing displacement is integrable by [04, (P5)](../../results/04-spread/proof.md) for all sufficiently small $\lambda$. The remaining reward, including the vertex of first entrance on row $l$, is at most a reversed ordinary maximum of height $m-l$ with mean $-b_{m-l}\leq0$. Thus $\mathbb E V_\pm\leq C m\lambda^2$.

The inequality $V_++V_-\geq2V$ gives $\mathbb E|V_++V_-|\leq C(m\lambda^2+A)$ and $|\mathbb E V_\pm|\leq C(m\lambda^2+A)$. For the two increasing functions $V_+,V_-$ of the weights, Harris's inequality gives
$$
 \mathbb E |V_+-\mathbb E V_+|
 \leq \mathbb E\big[(V_++V_- -\mathbb E(V_++V_-))\operatorname{sgn}(V_+-\mathbb E V_+)\big]
 \leq 2\mathbb E |V_++V_-|\,.
$$
Exchange the signs as well. Since $\lambda |X_l-\rho l|\leq\max(V_+,V_-)-V$, taking $\lambda=\sqrt{A/m}$ proves (IN8).

**Step 3. A lower bound on the cost scale, proved.** Write $\phi(u)=u(1-u)$. There is a fixed $\eta>0$ such that with probability tending to one every path from zero to the chosen terminal vertex visits fewer than $m/8$ sites with $\phi(\omega)<\eta$. Indeed there are at most $2^{C m}$ paths, at most $2^{C m}$ subsets per path and each bad site costs probability at most $4\eta$. Choose $\eta$ so that $4^{C m}(4\eta)^{m/8}$ decays exponentially. By (IN8) and Markov's inequality, for a fixed large $C_1$, the expected number of first entrances outside
$$
 \mathcal T=\{(i,l):1\leq l<m,\ |i-\rho l|\leq C_1\sqrt{m A}\}
$$
is at most $m/16$. Hence with probability at least $1/2$ for large $m$ there are at least $m/2$ first entrances inside $\mathcal T$ with $\phi\geq\eta$.

In this set of sites $\mathcal T$ change $\omega$ to $\omega+\epsilon\phi(\omega)$ with $\epsilon=|\mathcal T|^{-1/2}$, leaving all other sites unchanged. For large $m$ the derivative is at least $1/2$. The second moment of the image density for one uniform variable is at most $1+2\epsilon^2$ since it equals $\int_0^1(1+\epsilon\phi'(u))^{-1}du$ and $\int_0^1\phi'=0$. The second moment for the whole field is at most $e^2$. On the event above the old maximizing path gains at least $\eta \epsilon m/2$. Except on probability $1/8$ the old value is at least $-16 A$ by $\mathbb E|V|\leq2A$. Thus the new value exceeds or equals $-16A+\eta\epsilon m/2$ with probability at least $3/8$. By Cauchy–Schwarz the old value does so with probability at least $(3/8)^2e^{-2}$. Markov's inequality gives $A\geq c\epsilon m\geq c' m^{1/4}A^{-1/4}$, proving the asserted lower bound.

**Step 4. Concatenating ordinary paths, proved.** A path chosen in the first slab can be followed from its terminal column by the ordinary maximizing path in a second independent slab. The latter ordinary reward is independent of the first by horizontal translation. Iterating gives $U_0^{Km}\geq Q$ on a coupling with $Q=\sum_{i=1}^K X_i$ for independent copies $X_i$ of $U_0^m$. For an independent copy $Q'$ of $Q$,
$$
 2D_{Km}+K b_m\geq 2\mathbb E Q^+ +K b_m=\mathbb E|Q|
 \geq \tfrac12\mathbb E |Q-Q'|\,.
$$
The differences $X_i-X_i'$ are independent and symmetric. For independent fair signs $\epsilon_i$ and real $z_i$,
$$
 \mathbb E\big|\sum_i\epsilon_i z_i\big|\geq
 3^{-1/2}\big(\sum_i z_i^2\big)^{1/2}\,,
$$
by interpolation between first and fourth moments and expansion of the fourth moment. Randomize the signs of the differences, then use the Euclidean norm bound by the first norm divided by $\sqrt K$. The result is $\mathbb E|Q-Q'|\geq\sqrt{K/3}\,\mathbb E|X_1-X_1'|\geq \sqrt{K/3}(D_m-b_m)$ by conditional Jensen. This proves the second estimate in (IN1).

**Step 5. A probability at a fixed endpoint, proved.** For each $j\geq0$ the distribution function $F$ of $R=R_0^m(j)$ is log-concave. Indeed $R$ is a maximum of affine functions of finitely many uniforms. The Minkowski combination with coefficients $\theta,1-\theta$ of its sublevel sets at $u,v$ in the unit cube lies in the sublevel set at $\theta u+(1-\theta)v$. Applying the Brunn–Minkowski inequality for compact convex sets and the weighted arithmetic-geometric mean inequality to their volumes gives the claim. This law is continuous by the additive independent weight at zero.

If $H\geq0$ and $\mathbb P(R\geq-H)\geq p>0$, then
$$
 a_m(j)\leq C\left(\frac H p+\frac{D_m}{p^2}\right)\,.
\tag{IN9}
$$
Indeed $F(-H)\leq1-p$ while $F(2D_m/p)\geq1-p/2$ by $R\leq U_0^m$. By concavity of $\log F$ the distribution function to the left of $-H$ is bounded by
$$
 F(-H-x)\leq\exp\left\{-\frac{p x}{2(H+2D_m/p)}\right\}\qquad(x\geq0)\,,
$$
with the bound immediate when $F(-H)=0$. Integrating this and bounding the rest of $\mathbb E R^-$ by $H$ gives (IN9).

**Step 6. The width at one height, proved.** Let $A\geq D_m+e_m$, $w=w_m(A)$ and $j_*=j_m$. By convexity and the definition of $w$, each nonnegative $y$ with $|y-j_*|\geq L w$ has $a_m(y)\geq L A$. For a fixed sign and $y=j_*\pm\lceil L w\rceil\geq0$, let the event that some $j$ beyond or at $y$ on that side has $R_0^m(j)\geq-z A$ have probability $p>0$. Consider a path from $y-j_*$ to $y$ in the same slab. Its optimal reward has the law of $R_0^m(j_*)$, with first absolute moment at most $2A$. Thus the probability of a reward at least $-4A$ is at least $1/2$. Both existence events are increasing, so Harris's inequality gives simultaneous paths with probability at least $p/2$. The events can first be restricted to finite boxes and then exhausted.

For the right sign the second start lies to the right and the second end to the left of or at the first end. For the left sign both orders reverse. The crossing in [the finite slab comparison, Step 1](clipping.md) gives
$$
 R_0^m(y)+U_{y-j_*}^m\geq -(z+4)A\,.
$$
The ordinary maximum at this deterministic start exceeds $4D_m/p$ with probability at most $p/4$. Hence (IN9) gives $L A\leq C A(z/p+1/p^2)$. This implies the bound in (IN3) on each side, with the left event empty for negative $y$.

**Step 7. Doubling the height, proved.** Fix $j\in I_{2m}(A')$. The first absolute moment of $R_0^{2m}(j)$ is at most $2A'+2D_{2m}\leq4A'$. With probability at least $3/4$ it is at least $-16A'$. Split a maximizing path at first entrance to row $m$. Its two rewards are bounded above by the ordinary maximum from zero in the first slab and the reversed ordinary maximum from the terminal vertex in the other slab. The probability that one of these exceeds $16 A$ is at most $1/8$. Hence with probability at least $5/8$ both rewards are at least $-16(A+A')$. Apply (IN3) at height $m$ in the two orientations with $z=16(1+K_0)$ and $L=C(K_0)$ so large that the sum of the error probabilities is less than $1/2$. On the resulting event each displacement differs from $j_m$ by at most $L w_m(A)$. Their sum is the deterministic $j$, proving (IN4).

## Proof of Theorem 2

**Step 8. Upper mean costs and lower widths, proved under the variance bound.** Let $\zeta=1/(2-a)$, so that $\zeta a=\omega$. The argument of [Step 5 of the finite slab comparison](clipping.md) gives $D_m\leq C m^\omega$ using [04, (P13)](../../results/04-spread/proof.md). It gives $\|\max_{|j|\leq l}(-S_j)\|_{4/3}\leq C l^a$ for $S_j=B(0,je_1)-\mu_1 j$, and bounds by $C m^\zeta$ the expected absolute deviations of the ordinary and stationary exits from $\rho m$. It also bounds the first absolute moment of the ordinary reward at the stationary exit by $C m^\omega$ by (P8) there.

For each sufficiently large integer $T$ use [04, Steps 4 and 5](../../results/04-spread/proof.md) to choose $l\in[T,2T]$ and an interval of at least $c T^{1/(1+\beta)}$ consecutive integers $j$ for which
$$
 \mathbb P\{R_0^l(j)\geq-C T^\omega\}\geq c\,.
$$
The change in exponents here is exactly that of [Step 5 of the finite slab comparison](clipping.md). The proof of (P18) in 04 uses the displacement window of width a constant times $T^\zeta$, an ordinary reward cutoff a constant times $T^\omega$, and the maximum and single-site bounds at spatial scale $T^\zeta$, which cost at most $C T^{\zeta a}$ since $a\geq\beta/2$. Thus (IN9) bounds $a_l(j)$ by $C T^\omega$ throughout this interval.

For arbitrary large $m$, choose $T=\lfloor m/2\rfloor$ and such a height $l$, which satisfies $m/3\leq l\leq m$. Repeat with the remainder $m-l$ until a bounded remainder is reached. Use a deterministic endpoint of finite cost for the final remainder if positive. For independent successive slabs the deterministic endpoint costs satisfy
$$
 a_{s+t}(i+j)\leq a_s(i)+a_t(j)
$$
by concatenation at first entrance. The sum of the costs over this decomposition is at most $C' m^\omega$ by geometric decrease. Fix all displacements after the first segment and keep the full first interval of choices. This proves both estimates in (IN5).

## Proof of Theorem 3

**Step 9. Ordinary fluctuations on dyadic heights, proved without a variance bound.** Put $A_m=D_m+e_m$ and $w_m=w_m(A_m)$ for this proof. We first show
$$
 \limsup_{i\to\infty}\ \frac{D_{2^i}}{2^{i/5}}>0\,.
\tag{IN10}
$$
One has $A_{2m}\leq4A_m$. In fact $e_{2m}\leq2e_m$ by concatenation and
$$
 D_{2m}\leq2\mathbb E(U^{2m}_0)^-\leq4\mathbb E(U^m_0)^-\leq4D_m
$$
by Step 4 and $\mathbb E U_0^{2m}\leq0$. Hence $w_{2m}\leq C w_m$ by (IN4).

By (IN1) there are arbitrarily large dyadic heights $m$ at which $A_m/m^{1/10}$ is at least every earlier dyadic value of this ratio. Take $s=m/K$ with $K$ a fixed power of two to be chosen sufficiently large. On this sequence
$$
 A_s\leq K^{-1/10} A_m,\qquad w_m\leq C(K)w_s\,.
\tag{IN11}
$$

Let $J$ be the ordinary maximizing displacement at height $m$ and $y$ an integer median. Choose absolute constants $C_1,C_2$ depending only on the direction, large enough that each of the two intervals
$$
 [0,y]\cap[j_m-C_1 w_m,j_m+C_1w_m],\qquad
 [y,\infty)\cap[j_m-C_1 w_m,j_m+C_1w_m]
$$
contains a column $j$ with $R_0^m(j)\geq-C_2 D_m$ with probability at least $1/4$. Indeed make $\mathbb P(U_0^m<-C_2D_m)\leq1/8$ by Markov's inequality, then use (IN3) with $z=C_2$ to bound the remaining displacement error by $1/8$.

Apply the right existence event directly and the left after reversing the slab about a half turn with terminal column $y$. Both use increasing events in the same slab and each has probability at least $1/4$. On their intersection there are paths from zero to $k\geq y$ and from $x=y-l\geq0$ to $y$ with $k,l$ in the right and left intervals respectively. By crossing and Harris's inequality,
$$
 \mathbb P\left\{
 R_0^m(y)+\max_{0\leq x\leq 2C_1 w_m} U_x^m\geq -2 C_2 D_m
 \right\}\geq 1/16\,.
\tag{IN12}
$$
Here the maximum is over integers. The second start $x$ need not be fixed.

Partition the interval of starts in (IN12) into at most $C(K)$ consecutive subintervals of length at most $w_s$ by (IN11). For such a subinterval $I$ choose a deterministic initial column $a$ so that $x-a\in I_s(A_s)$ throughout $I$. Pick a maximizing $x$ for $U_x^m$ in $I$. Prepend an independent slab of height $s$, with a path from $a$ to first entrance at $x$. Given the upper slab its optimal reward has first absolute moment at most $2A_s+2D_s\leq4A_s$. With conditional probability at least $1/2$ it is at least $-8A_s$. For $z>0$ the ordinary maximum from $a$ in the combined slab therefore gives
$$
 \mathbb P\big\{\max_{x\in I}U_x^m>8A_s+z\big\}\leq 2D_{m+s}/z\,.
$$
Choose $z=C'(K)D_{m+s}$ so that the union over the subintervals has probability less than $1/32$. Applying (IN9) to (IN12) gives
$$
 A_m\leq C(D_m+A_s)+C''(K)D_{m+s}
$$
with the first constant independent of $K$. Choose $K$ large enough that $C K^{-1/10}<1/2$. Since $m+s=(K+1)s$, concatenation as above gives $D_{m+s}\leq2(K+1)D_s$ and $D_m\leq2K D_s$. Thus $D_s\geq c(K) A_m\geq c'(K)m^{1/5}$ on this unbounded sequence, proving (IN10).

**Step 10. A bound on the ordinary variance, proved.** Write $r_m=(\mathbb E (U_0^m)^2)^{1/2}$. We show that along any sequence with $b_m=O(m^{1/5})$,
$$
 r_m=o(\sqrt m)\,.
\tag{IN13}
$$
First $\|U_0^m+b_m\|_4\leq C\sqrt m$ for every $m$. Restrict the maximizing column to $0\leq j\leq C_1m$ with $C_1$ sufficiently large. By the exponential tail in [04, (P5)](../../results/04-spread/proof.md) and the deterministic lower bound $R_0^m(0)\geq-\mu_2 m$, a maximizing displacement beyond $C_1m$ has probability at most $C e^{-cm}$. The fourth norm of the difference from the restricted maximum is exponentially small by the same estimate and the bound $|R_0^m(j)|\leq C(m+j)$. The restricted maximum uses $O(m)$ independent antidiagonals of weights and changes by at most one when a single antidiagonal is varied, since each candidate path visits it at most once. The bounded differences inequality and integration of its Gaussian tail give the asserted fourth norm estimate.

For $s\geq0$ let $F_s$ be the translate of $U_0^m$ starting at $(s,-s)$, still using $m$ rows. Let $V$ be the ordinary maximum from $(0,-s)$ over $m+s$ rows, with the same centering convention. By nonnegativity of the weights,
$$
 V\geq F_0-\mu_2 s,\qquad V\geq F_s-(\mu_1+\mu_2)s\,.
$$
For the second inequality prepend $s$ horizontal steps and append $s$ vertical steps. Consequently $\mathbb E|F_0-F_s|\leq 2b_m-2b_{m+s}+C s\leq 2b_m+C s$. For $M=\lfloor m^{1/4}\rfloor$ let $\overline F=M^{-1}\sum_{s=0}^{M-1}F_s$. In the stated regime, interpolation with the fourth norm bound gives
$$
 \|F_0-\overline F\|_2^2\leq C(m^{1/4})^{2/3}(\sqrt m)^{4/3}= C m^{5/6}\,.
$$

Expand each uniform into independent binary digits. For a site $z$ and digit $l\geq1$, let $\nabla_{z,l}$ take half the difference on flipping that digit. Each $F_s$ changes by at most $2^{-l}$, and a change requires a visit to $z$ by the maximizing path in the field with the digit set to one. Its visit probability is at most twice the original probability, since the condition on one digit has probability $1/2$. Therefore
$$
 \|\nabla_{z,l}\overline F\|_\infty\leq 2^{-l},\qquad
 \|\nabla_{z,l}\overline F\|_1
 \leq \frac{2^{-l}}M \sum_{s=0}^{M-1}\mathbb P(z-(s,-s)\in P)\,,
$$
where $P$ is the maximizing path for $F_0$. Uniqueness for each path used here holds almost surely by continuity of the weights. The sum on the right is at most one by the common antidiagonal. Its sum over all $z$ is $M\mathbb E|P|\leq C M m$ by the far exponential tail. Summing over sites and digits gives
$$
 \sum_{z,l}\|\nabla_{z,l}\overline F\|_2^2\leq C m,\qquad
 \sum_{z,l}\|\nabla_{z,l}\overline F\|_1^2\leq C m/M\,.
$$
Apply [the Walsh inequality, (SG4)](REPORT.md) with degree $\lfloor c_1\log m\rfloor$ and $0<c_1<1/(8\log 3)$ for large $m$. It gives $\operatorname{Var}\overline F\leq C m/\log m$. The second norm comparison and the bound on $b_m$ prove (IN13).

**Step 11. Second moments under concatenation, proved.** For $X$ with the law of $U_0^m$ its distribution function is log-concave by Step 5 applied to the maxima over finite sets of columns, followed by pointwise passage to the limit in the distribution functions. By Markov's inequality at $\pm4D_m$ the distribution function is at most $1/4$ at the negative point and at least $3/4$ at the positive point. Concavity of its logarithm as in (IN9) gives
$$
 \mathbb P(X<-tD_m)\leq C e^{-ct}\qquad(t\geq0)\,.
$$
In the coupling of Step 4 write $U_0^{2m}=Q+G$, where $Q$ is the sum of two independent copies of $X$ and $G\geq0$. Then $\mathbb E G=2b_m-b_{2m}\leq2b_m$. For each $L\geq D_m$,
$$
 (Q+G)^2\geq Q^2-2LG-Q^2\mathbf1_{\{Q<-L\}}\,.
$$
The last term in expectation is at most $C D_m^2 e^{-c L/D_m}$ by the lower tail just proved, with a decrease of $c$ on integrating the tail. Hence
$$
 2r_m^2\leq r_{2m}^2+4L b_m+C D_m^2 e^{-c L/D_m}\,.
$$
For $b_m>0$ use $L=C_2 D_m(1+\log(D_m/b_m))$ with $C_2$ sufficiently large and $D_m\leq r_m$. Dividing the difference of squares by $2(r_m+r_{2m}/\sqrt2)$ gives
$$
 r_m\leq 2^{-1/2}r_{2m}+ C b_m(1+\log(r_m/b_m))\,.
\tag{IN14}
$$
For $b_m=0$ the last term is interpreted as zero, since $G=0$ almost surely.

**Step 12. The negative mean on a subsequence, proved.** Suppose that $b_m=o(m^{1/5})$ along dyadic heights. In particular $b_m\leq C_3 m^{1/5}$ there. At first use $r_m\leq C\sqrt m$ by Step 10. The last term in (IN14) is at most $C m^{1/5}(1+\log m)$, since $x\mapsto x\log(1/x)$ is bounded above for $x>0$ and one can take $x=b_m/m^{1/5}$. Iterate over dyadic multiples. The remainder $2^{-k/2}r_{2^k m}$ tends to zero by (IN13), and summation with the geometric ratio $2^{-3/10}$ gives $r_m\leq C m^{1/5}(1+\log m)$.

Now for arbitrary $\delta>0$, $C b_m(1+\log(r_m/b_m))\leq \delta r_m+C_\delta b_m$ by the scalar bound $\log x\leq c x+C(c)$ with small $c>0$. Absorb the first term in (IN14), choosing $\delta$ so that $\theta=2^{-3/10}/(1-\delta)<1$. Then
$$
 \frac{r_m}{m^{1/5}}\leq
 \theta\frac{r_{2m}}{(2m)^{1/5}}+C'_\delta\frac{b_m}{m^{1/5}}\,.
$$
The just proved logarithmic bound allows iteration to infinity since $\theta^k(1+\log(2^k m))\to0$. Consequently $r_m/m^{1/5}$ is at most a constant times $\sup_{j\geq0} b_{2^j m}/(2^j m)^{1/5}$, tending to zero. This contradicts (IN10) since $r_m\geq D_m$.

## What remains

Open. The argument gives no positive density of heights satisfying (IN6) at a fixed threshold. For the covariance sign the missing estimate is still [the bound (SG3)](REPORT.md). The expectation of a single ordinary maximum does not control the covariance of two adjacent differences of three such maxima.
