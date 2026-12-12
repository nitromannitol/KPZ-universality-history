# The variance exponent at every length

Let the vertex weights be independent and uniform on $[0,1]$ in $\mathbb Z^2$, and let $L(x,y)$ omit the last vertex of an up-right path. Write $g$ for the shape and $f(t)=g(t,1-t)$. Take $0<t<1$ with $f$ differentiable at $t$ and for some $\kappa>0$
$$
 f(t)+f'(t)(u-t)-f(u)\geq\kappa(u-t)^2\qquad(0\leq u\leq1).
\tag{AT1}
$$
In direction $(t,1-t)$ let $B(x,y)$ be the point-to-point limit of $L(x,z)-L(y,z)$ and put $\mu=\nabla g(t,1-t)$. Write $S_i=B(0,ie_1)-\mu_1 i$ for $i\in\mathbb Z$ and $v(n)=\mathbb E S_n^2$ for $n\geq1$.

**Theorem 1.** Proved at author level, pending checks. For every $t,\kappa$ as above and every $\epsilon>0$ there is $c(t,\kappa,\epsilon)>0$ such that
$$
 v(n)\geq c(t,\kappa,\epsilon)n^{2/3-\epsilon}\qquad(n\geq1).
\tag{AT2}
$$
This includes the smallest maximizer $t_*$ of $f(u)+(u-1/2)^2$, with $\kappa=1$, by [01, Corollary 2](../../results/01-moments/proof.md) using [Janjigian, Rassoul-Agha and Seppäläinen, version 1, Theorem 2.1](../../sources/2611.33433v1.pdf).

The cocycle and moment inputs are [01, Theorem 1](../../results/01-moments/proof.md), [03, (E5)–(E6)](../../results/03-exits/proof.md) and [05, (B6)–(B9)](../../results/05-slab/proof.md). We use [the estimates on ordinary mean costs, Steps 1, 5–7 and 9](../sign/intrinsic.md) and [the test of the terminal column, (TW1)](../sign/terminal.md). For the ordinary estimates, [04, (P5) and (P6)](../../results/04-spread/proof.md) give the far tail and mean cost for every direction in (AT1). The ordinary terminal test uses only uniqueness, attainment and translation invariance of the optimizer in addition to the uniform weight law. We also use [the comparison with a translated start, (PM6)](period.md), [its version for several paths, (HA11)](half.md), [variation at a fixed terminal, (GR3)](grid.md), and the proofs of [the estimates on ranks, (PH19) and (PH22)](beyond-half.md). All are project author results.

Suppose the variance is small at one length $N$. On the bottom row of a slab two scores at distance a multiple of $N$ then differ little. If the stationary paths from the starts are disjoint with high probability, their scores must be close to their respective conditional medians given the top row. We use this comparison at heights $m$ for which the ordinary reward to the best terminal column has substantial probability of a negative value on a scale $A_m$. When the comparison is accurate enough, the maximum on a whole interval has to decrease by order $A_m$ from top to bottom. Over several slabs this contradicts an ordinary path to the maximum on the final row.

There are two ways to make the comparison. When $w_m$ deterministic displacements have mean cost at most $2A_m$, a maximum can be tested by starting from many of its highest scores. If $w_m$ is too small, a larger height with smaller ratio $A/w$ can be used to estimate the stationary profile on shorter intervals. To choose the heights we use the lower bound $A_m^2 w_m\geq c m$ and the upper bound $w_m\leq C\sqrt{m A_m}$.

## Ordinary scales

**Step 1. Notation and concentration, proved.** A slab of height $m$ uses the rows from zero through $m-1$. For starting column $i$ and terminal column $y\geq i$ let
$$
 R_i^m(y)=L((i,0),(y,m-1))+\omega_{(y,m-1)}
                  -\mu_1(y-i)-\mu_2 m,\qquad U_i^m=\max_{y\geq i}R_i^m(y).
$$
Write $a_m(j)=-\mathbb E R_0^m(j)$, let $j_m$ be the least minimizer and put
$$
 e_m=a_m(j_m),\qquad D_m=\mathbb E|U_0^m|,\qquad A_m=D_m+e_m,\qquad
 w_m=|\{j\geq0:a_m(j)\leq2A_m\}|.
$$
By [the mean cost estimates, Steps 1, 6 and 7](../sign/intrinsic.md), the mean of $U_0^m$ is nonpositive, $a_m$ is convex on the nonnegative integers, and for $L,z\geq1$
$$
 \mathbb P\{\text{some } j\geq0:\ |j-j_m|\geq L w_m,\ R_0^m(j)\geq-z A_m\}
 \leq C(z/L+L^{-1/2}).
\tag{AT3}
$$
In particular $a_m$ has an interval of $w_m$ consecutive displacements of cost at most $2A_m$. We have
$$
 c A_m\leq w_m\leq C\sqrt{m A_m},\qquad
 D_m^2 w_m\geq c m,\qquad c m^{1/5}\leq A_m\leq C\sqrt{m\log(2m)}.
\tag{AT4}
$$
Indeed the fixed displacement $\lfloor\rho(m-1)\rfloor$, for $\rho=t/(1-t)$, has mean cost at most $C\sqrt{m\log(2m)}$ by [01, (M3)](../../results/01-moments/proof.md) and local Lipschitz continuity at the interior direction. The first absolute moment of its reward satisfies the same bound. This bounds $D_m$ since $\mathbb E|U_0^m|\leq2\mathbb E(U_0^m)^-$. Apply [the width bound (IN2)](../sign/intrinsic.md), absorbing $A_m$ into $C\sqrt{m A_m}$. The event $|U_0^m|\leq4D_m$ has probability at least $3/4$. By (AT3) with $z=4$ the maximizing column also lies within $C w_m$ of $j_m$ on a subevent of probability at least $1/2$. Taking that interval of columns and the reward interval $[-4D_m,4D_m]$ in [the terminal test (TW1)](../sign/terminal.md) gives $D_m^2 w_m\geq c m$ for large $m$. This implies the lower bound on $A_m$. For bounded heights use $D_m\geq1/4$ from the independent initial uniform.

Every $R_0^m(j)$ and $U_0^m$ has a continuous law with log-concave distribution function. This follows by [the sublevel set argument of (IN9)](../sign/intrinsic.md) and increasing finite maxima for $U_0^m$, with the additive independent initial weight giving continuity. If $X$ is one of these variables and $D=\mathbb E|X|$, Markov's inequality at $-4D,4D$ and the secant inequality for the logarithm of the distribution function give
$$
 \mathbb P(X<-u D)\leq C e^{-cu}\qquad(u>0).
\tag{AT5}
$$
In particular $\mathbb E(U_0^m)^-\geq D_m/2$ implies $\mathbb P(U_0^m\leq-cD_m)\geq c$ by truncating the tail at a sufficiently large multiple of $D_m$.

**Step 2. Relations between different heights, proved.** For every integer $K\geq1$,
$$
 \begin{aligned}
 A_{Km}&\leq 2K A_m,&
 \frac{w_{Km}}{A_{Km}}&\geq c\frac{w_m}{A_m},\\
 |j_{Km}-Kj_m|&\leq C K A_m\frac{w_{Km}}{A_{Km}},&
 w_{2m}&\leq C w_m .
 \end{aligned}
\tag{AT6}
$$
Concatenate deterministic displacements in independent slabs to get $e_{Km}\leq K e_m$. Concatenating the ordinary maximizing paths gives $D_{Km}\leq2\mathbb E(U_0^{Km})^-\leq2K D_m$, since each next slab has the same law relative to its random starting column. Thus $A_{Km}\leq2K A_m$, and [the doubling estimate (IN4)](../sign/intrinsic.md) gives the last assertion. The $K$-fold sum of the interval in Step 1 is an interval of length $K(w_m-1)+1$ with mean cost at most $2K A_m$ at height $Km$. Every point of this interval, including $K j_m$, is within $C K A_m w_{Km}/A_{Km}$ of $j_{Km}$ by convexity. Indeed at distance at least $w_{Km}$ the secant slope away from $j_{Km}$ is at least $A_{Km}/w_{Km}$. This proves the middle bounds for $w_m\geq2$, with the width ratio for $w_m=1$ following directly from (AT4) and $A_m\geq1/4$.

For $M\geq m$ we also have $A_M\geq cD_m$. If $M>m$, split the maximizing path for $R_0^M(j_M)$ at first entrance to row $m$. Its reward is bounded above by the sum of $U_0^m$ and an independent ordinary maximum of height $M-m$ from the opposite end after reversing the second slab. The latter is nonpositive with probability at least $e^{-1}$ by Jensen's inequality for the logarithm of the distribution function as in [(HA10)](half.md). The last observation of Step 1 therefore gives
$$
 cD_m\leq\mathbb E R_0^M(j_M)^-\leq e_M+D_M .
\tag{AT7}
$$

We recall the following consequence of [the crossing argument (IN12), Step 9](../sign/intrinsic.md). For every $\alpha>0$ there is a fixed dyadic $K=K(\alpha)$ such that
$$
 n\geq K\text{ dyadic},\qquad A_{n/K}\leq K^{-\alpha} A_n
 \quad\Longrightarrow\quad D_{n/K}\geq c(\alpha) A_n .
\tag{AT8}
$$
Indeed the argument there with $m=n$ and $s=n/K$ gives $A_n\leq C(D_n+A_{n/K})+C(K)D_{n+n/K}$, using $w_n\leq C(K)w_{n/K}$ and no other bound across heights. Its first constant is independent of $K$. Take $C K^{-\alpha}<1/2$ and use $D_n\leq2K D_{n/K}$ and $D_{n+n/K}\leq2(K+1)D_{n/K}$.

For every $0<\alpha<1/5$ and dyadic $M\geq m$ it follows that
$$
 A_M\geq c(\alpha)m^{-\alpha}A_m .
\tag{AT9}
$$
Choose dyadic $n\leq m$ maximizing $A_n/n^\alpha$. It tends to infinity with $m$ by (AT4). For large $m$ apply (AT8) and (AT7) to get $A_M\geq c(\alpha) A_n$. The remaining bounded $m$ follow by reducing the constant.

## Choosing the height

**Step 3. The possible growth rates, proved under the contrary assumption.** Suppose for some $1/2<\beta<2/3$ there is a sequence $N\to\infty$ with $v(N)\leq N^\beta$. Throughout the proof a statement holds with **high probability** if its failure probability is $O(N^{-c})$ for some fixed $c>0$. Write $u\ll v$ for positive deterministic scales when $u/v=O(N^{-c})$ for some fixed $c>0$. Constants may depend on $t,\kappa,\beta$ and the fixed parameters chosen below. We only use polynomially bounded lengths and heights.

Pass to a subsequence on which for every dyadic $m=N^{s+o(1)}$ the logarithms to base $N$ of $A_m,w_m/A_m,w_m$ converge respectively to nondecreasing Lipschitz functions $a(s),b(s),x(s)=a(s)+b(s)$ for $s\geq0$. Here convergence is uniform on compact intervals of the exponent, meaning that the values at all dyadic $m$ there differ by $o(1)$ from the limiting functions evaluated at $\log_N m$. To see this, first take dyadic heights just below $N^s$ for rational $s$ and use a diagonal subsequence. The first estimate of (AT6) controls increases of the first logarithm by the difference of the exponents plus $o(1)$. By (AT9) decreases are $o(1)$ uniformly on compact intervals since $\alpha$ is arbitrary. For the second logarithm the lower bound in (AT6) controls decreases by $O(1/\log N)$, and $w_{2m}\leq Cw_m$ together with (AT9) controls increases. A finite rational mesh of arbitrarily small spacing therefore gives the asserted limits. In particular
$$
 \begin{aligned}
 &s/5\leq a(s)\leq s/2,\qquad d(s)=s-a(s)\text{ is nondecreasing},\\
 &0\leq b(s)\leq d(s)/2,\qquad x(s)+2a(s)\geq s
 \end{aligned}
\tag{AT10}
$$
by (AT4) and (AT6).

Choose $d_*$ with $4(1+\beta)/5<d_*<2-\beta$. This is possible since $\beta<2/3$. We have $d_*>2\beta$. Let $s_R$ be the first point with $d(s_R)=d_*$. Then
$$
 a(s_R)\geq d_*/4>\beta/2,\qquad s_R\geq5d_*/4>1+\beta .
$$
For every $s\leq s_R$ one has $b(s)<1-\beta/2$.

**Step 4. A height with two possible alternatives, proved.** We will choose a dyadic height $m=N^{s+o(1)}$, write $a=a(s)$, $b=b(s)$, $x=x(s)$ and put $A=A_m$, $w=w_m$. We require $s<s_R$ and $a>\beta/2$. For some fixed $c>0$ and $0<\alpha_-<\alpha_+<1$ the height will satisfy, for all dyadic $1\leq k\leq N^c$,
$$
 \begin{aligned}
 \mathbb P(U_0^m\leq-c A)&\geq c,&
 A_{km}&\leq C k^{\alpha_+}A,& |j_{km}-k j_m|&\leq C k^C w,\\
 A_{m/k}&\leq C k^{-\alpha_-}A,&
 c k^{-C}w&\leq w_{m/k}\leq C k^{-\alpha_-}w .
 \end{aligned}
\tag{AT11}
$$
In addition one of the following holds.
1. The inequality $x+2a>1+\beta$ holds.
2. There exist $s<s'<s''$ with $b<b(s')<b(s'')$ and $x(s'')<1$.

First let $s_L$ be the last point in $[0,s_R]$ with $a(s_L)=\beta/2$. More generally the construction works for every $s_L<s_R$ with $\beta/2\leq a(s_L)<a(s_R)$. Choose $s_C\in(s_L,s_R)$ with $a(s_C)>a(s_L)$. Take $\alpha_-$ sufficiently small and $\alpha_+$ sufficiently close to one so that
$$
 a(s_C)-a(s_L)>\alpha_-(s_C-s_L),\qquad
 a(s_R)-a(s_C)<\alpha_+(s_R-s_C).
$$
The last choice uses $d(s_C)<d(s_R)$. Subtract from $\log_N A_n$ a continuous piecewise linear function of $\log_N n$ with slopes $\alpha_-,\alpha_+$ on the left and right of $s_C$. Maximize the result over dyadic $n$ with exponents in $[s_L,s_R]$. By uniform convergence every limiting maximizing exponent is interior. On a subsequence the maximizer $n$ has exponent tending to such a point $s$. It satisfies $a(s)>a(s_L)$, since a point with $a(s)=a(s_L)$ has strictly smaller limiting objective than the left endpoint. For dyadic $k$ up to a sufficiently small power of $N$,
$$
 A_{n/k}\leq k^{-\alpha_-}A_n,\qquad A_{kn}\leq k^{\alpha_+}A_n .
$$
Take $m=n/K$ with $K$ from (AT8) for $\alpha_-$. Then $D_m\geq c A_n$ and $A_m$ is comparable with $A_n$. This gives the probability in (AT11) by Step 1. Its other estimates follow from the last display, (AT6), (AT7) and doubling of $w$.

If $x+2a>1+\beta$ fails, then $x<1$. Let $s_1$ be the earlier of $s_R$ and the first point after $s$ with $x(s_1)=1$, using $s_R$ if no such point precedes it. At $s_1$ one has $x(s_1)+2a(s_1)>1+\beta$, either by $a(s_1)>\beta/2$ or by (AT10) and $s_R>1+\beta$. If $b(s_1)>b$, continuity gives the second alternative. Otherwise $b$ is constant on $[s,s_1]$. The function $x+2a=b+3a$ strictly gains between the ends of this interval. Choose a new $s_L\in(s,s_1)$ with $x(s_L)+2a(s_L)>1+\beta$ and $a(s_L)<a(s_1)$. Repeat the preceding maximization. The new exponent exceeds this $s_L$, giving the first alternative.

## Stationary maxima and conditional medians

**Step 5. Heights and ranks, proved.** For a slab of height $h$ choose a deterministic reference column $z$ and put
$$
 \begin{aligned}
 H(y)&=-B((z,h),(y,h))+\mu_1(y-z),\\
 F_i&=B((i,0),(z,h))-\mu_1(z-i)-\mu_2h
     =\max_{y\geq i}\{R_i^h(y)+H(y)\}.
 \end{aligned}
\tag{AT12}
$$
The last identity follows from [03, (E6)](../../results/03-exits/proof.md) and [05, Step 2](../../results/05-slab/proof.md). The upper profile $H$ uses only rows at height at least $h$, independently of the slab. The maximizing column $K_h(i)$ is the first entrance to row $h$ on the recovering path from $(i,0)$. It is nondecreasing in $i$. Two paths meeting in the slab continue together. All maxima have unique paths almost surely by continuity of the slab weights and the countable set of candidates. The law of $K_h(i)-i$ is the same for every deterministic $i$, and its moments grow at most polynomially in $h$ by [05, (B6)](../../results/05-slab/proof.md).

The successive differences of $H$ and of $F$ both have the law of the successive differences of $-S_i$. For integers $R\geq1$ let
$$
 M_R=\max_{|i|\leq R}(-S_i),\qquad h_R=\mathbb E\max_{0\leq i<R}(-S_i).
$$
For all $h,R\geq1$,
$$
 \mathbb E M_R=h_{2R+1}\leq C(1+R/w_h)A_h.
\tag{AT13}
$$
Indeed choose for $i=0$ in (AT12) the highest $H$ on the interval of $w_h$ displacements in Step 1. Its expectation is $h_{w_h}$ since $H$ is centered. The expected reward to that column is at least $-2 A_h$ by independence. Thus $h_{w_h}\leq2A_h$. Covering a larger interval by consecutive intervals overlapping at their endpoints bounds the expected maximum relative to its first column by the sum of the expected maxima on the pieces relative to their respective first columns. This proves (AT13) for $w_h\geq2$. For $w_h=1$ use the finite first moments of single increments and (AT4).

Take $\eta>0$ sufficiently small, put $k_0=2^{\lfloor\eta\log_2 N\rfloor}$, $m_0=m/k_0$ and $r=\lfloor w_{m_0}/4\rfloor$. Then $r\geq c w N^{-C\eta}$, $r\ll w$ and $A_{m_0}\ll A$ by (AT11). We may decrease $\eta$ as needed before fixing it. For $R\geq w$ let $G_R$ be the highest minus the $2r$th highest value among $R$ consecutive values of $-S_i$. For every fixed $C_0$ and $w\leq R\leq N^{C_0}$,
$$
 \mathbb E G_R\leq C A_{m_0}\log^2 N+C(r/R)h_R+o(1)\ll A.
\tag{AT14}
$$
Here the bound is uniform in $R$. To see it, take $h=m_0$ in (AT12) and the starts $0,\ldots,R-1$. Choose $2r$ consecutive displacements of mean cost at most $2 A_{m_0}$. Each corresponding reward has first absolute moment at most $4 A_{m_0}$ since its positive part is bounded by $(U_i^{m_0})^+$. By (AT5) and a polynomial union bound all these rewards exceed $-C A_{m_0}\log^2 N$ except with probability smaller than every fixed inverse power. The common terminal columns reachable by all $2r$ displacements from suitable starts form an interval of length $R-2r+1$. Its highest upper value gives a lower bound on the $2r$th bottom value up to this cost, as in [the proof of (PH19)](beyond-half.md). The exceptional contribution to the expectation is $o(1)$ by Cauchy–Schwarz, using the polynomial moments of the heights from [01, (M1)](../../results/01-moments/proof.md) and additivity. Thus the second term may first be taken as $h_R-h_{R-2r+1}$. The sequence $h_R$ is concave since by stationarity
$$
 h_{R+1}-h_R=\mathbb E\left(\min_{1\leq i\leq R} S_{-i}\right)^+ .
$$
This gives the stated second term, which is $O((r/w)A)$ by (AT13).

**Step 6. Comparing translated paths, proved.** In (AT12) let $\mathbb P_s$ denote probability over the slab with the upper rows fixed and let $q_i$ be a conditional median of $F_i$. For a deterministic interval $I$ of integer starts and a deterministic translation $l>|I|$ let $\mathcal C$ be the event
$$
 K_h(\max I)\geq K_h(\min I+l).
$$
An intersection of a maximizing path from $I$ with one from $I+l$ requires $\mathcal C$. Let $q$ be a real threshold measurable in the upper rows and let $1\leq r\leq |I|$. For every $u>0$,
$$
 \begin{aligned}
 &\mathbb P\{\#\{i\in I:q_i\leq q,\ F_i>q+u\}\geq r\}\\
 &\hspace{25mm}\leq C\left(\frac{|I|v(l)}{r u^2}+\mathbb P(\mathcal C)\right).
 \end{aligned}
\tag{AT15}
$$
If $X$ is uniform among a set of at least $r$ starts in $I$ chosen using only the upper rows, with the uniform choice using independent randomness, then
$$
 \mathbb P(|F_X-q_X|>u)\leq
 C\left(\frac{|I|v(l)}{r u^2}+\mathbb P(\mathcal C)\right).
\tag{AT16}
$$

We detail the use of [the ranked comparison (HA11)](half.md) and [the median comparison (PM6)](period.md). Let $d_i=\mathbb P_s(|F_i-F_{i+l}|>u/2)$, $e=\mathbb P_s(\mathcal C)$ and $D=r^{-1}\sum_{i\in I}d_i$. For (AT15), order the starts with $q_i\leq q$ by decreasing score. On the event in question take a uniform member of the first $r$ starts. The conditional probability of this event with a discrepancy larger than $u/2$ at the chosen start is at most $D$. Without discrepancy or intersection, the partner has a path avoiding the first $r$ paths with score above $q+u/2$. For each possible list of these starts and paths, fix the weights on the union of the paths. The event that the list wins is decreasing in the remaining weights, since all unlisted competitors must be below fixed thresholds. This includes competitors from listed starts. The event that an avoiding path has score above $q+u/2$ is increasing there. By Harris's inequality, its joint probability with the winning event is at most the latter probability times the unrestricted partner probability. The latter is at most $1/2+d_i$ for a partner of $i$, by the median condition. The comparison extends to countably many candidates by finite approximation. Integrate over the exposed weights and sum over lists, noting that the last listed score is already determined by the exposed weights. For the conditional probability $p$ of the event in (AT15) this gives $p\leq D+e+(1/2+D)p$.

For a fixed $i$ the same bound with $D=d_i$ holds for the upper tail relative to $q_i$. For the lower tail take $p'=\mathbb P_s(F_{i+l}>q_i-u/2)\geq1/2-d_i$. The same disjoint comparison gives
$$
 \begin{aligned}
 p'-d_i
 &\leq\mathbb P_s(F_i\geq q_i-u,\ F_{i+l}>q_i-u/2)\\
 &\leq\mathbb P_s(F_i\geq q_i-u)\,p'+e.
 \end{aligned}
$$
Thus $\mathbb P_s(F_i<q_i-u)\leq4d_i+2e$. Average these bounds over the allowed values of $X$. Finally $\mathbb E d_i\leq4v(l)/u^2$ since $F_i-F_{i+l}$ is a centered horizontal sum. This proves (AT15)–(AT16), including the singleton case.

**Step 7. Negative drift, proved under the height comparison.** We describe a common last step for the two alternatives of Step 4. For a fixed length $n\geq1$ and height $m$, let $I=[0,n-1]\cap\mathbb Z$, take $z=j_m$ in (AT12), and define
$$
 M=\max_{i\in I} F_i,\qquad M^+=\max_{i\in I} H(j_m+i).
$$
Suppose there is a random variable $q$ depending on the upper rows and a start $X\in I$ depending only on the upper rows and auxiliary independent randomness such that with high probability
$$
 M\leq q+u,\qquad q\leq F_X+u,\qquad H(K_m(X))\leq M^++u
\tag{AT17}
$$
for some deterministic $u\ll A$. Then for some constant $c_1>0$ with high probability
$$
 M\leq M^+-c_1 A .
\tag{AT18}
$$
Indeed (AT17) gives $q-M^+\leq U_X^m+2u$. The ordinary maximum $U_X^m$ has the law of $U_0^m$ independently of the upper rows and the auxiliary randomness. Its probability of being at most $-cA$ is bounded below by (AT11). Hence the event $q-M^+>-cA/2$ has polynomially small probability, giving (AT18).

Take a dyadic $k=N^{\delta+o(1)}$ for a sufficiently small fixed $\delta>0$. Apply (AT18) on $k$ successive slabs of height $m$, translating the starting interval by $j_m$ at each step. All comparisons can be made in common centered heights by adding a constant to each pair of rows, by additivity of $B$. More explicitly use
$$
 B((i,h),z_*)-\mu\cdot(z_*-(i,h))
$$
for a single reference site $z_*$ throughout. These heights at any row differ from the corresponding ones of (AT12) by the same constant for each pair used there. By stationarity and a union bound the initial maximum is at most the final maximum over $I+k j_m$ minus $c_1 k A$ with high probability. We choose $\delta$ smaller than the failure exponent in (AT18) and the range exponent of (AT11).

On the other hand the initial maximum is at least the final maximum over $I+j_{km}$ minus $o(kA)$ in probability. In fact aim for the highest terminal value in this latter interval, taking displacement $j_{km}$ from the corresponding start in $I$. The maximizing terminal index uses only the upper rows of the entire slab, since the common constant does not change the choice. Thus the ordinary reward has first absolute moment at most $2 A_{km}\leq C k^{\alpha_+} A=o(kA)$ by (AT11). It follows that (AT17) is impossible if on the final row
$$
 \max_{i\in I+k j_m} H_*(i)\leq
 \max_{i\in I+j_{km}} H_*(i)+o(kA)\quad\text{in probability}
\tag{AT19}
$$
for all sufficiently small $\delta>0$. Here $H_*$ denotes the centered heights on that row with an arbitrary common reference.

![Three slabs and two choices of the final interval](period-drift.svg)

The blue intervals advance by $j_m$ per slab. The orange path reaches the highest value on a different interval, with displacement $j_{3m}$ over the three slabs. Equation (AT19) compares the two final maxima.

## Application of the two alternatives

**Step 8. A period with enough starts, proved in the first alternative.** Suppose $x+2a>1+\beta$ and set $n=\lceil w/N\rceil N$. We have
$$
 \sqrt{n v(n)/r}\ll A .
\tag{AT20}
$$
Indeed the triangle inequality gives $\sqrt{v(n)}\leq (n/N)\sqrt{v(N)}$. For $x\geq1$ the left side of (AT20) has exponent at most $x-1+\beta/2+C\eta$ since $r\geq c w N^{-C\eta}$. This is less than $a=x-b$ for sufficiently small $\eta$, using $b<1-\beta/2$. For $x<1$ the exponent is at most $(1+\beta-x)/2+C\eta$, again strictly less than $a$.

On a fixed row start from a deterministic interval of $n$ consecutive columns and let $M_p$ be the maximum of the centered heights over its translate by $pn$, for integers $p$. For each fixed $C_0$ there is $\xi>0$ such that with high probability
$$
 M_p\leq M_0+A N^{-\xi}(1+|p|)\qquad (|p|\leq N^{C_0}).
\tag{AT21}
$$
To verify the estimate write $Z_i$ for the supremum over integers $p\ne0$ of the absolute height difference from $i$ to $i+pn$ divided by $|p|$, for $i$ in the original interval. By the stationary maximal inequality in [the proof of (HA3)](half.md), $\mathbb E Z_i^2\leq C v(n)$. Indeed the forward supremum is bounded by the supremum of initial averages of successive absolute centered sums of length $n$. If an average exceeds $u$, its terms exceeding $u/2$ still contribute more than $u/2$. Applying the stationary maximal inequality for nonnegative sums and integrating against $2u$ gives the second moment bound, and the backward supremum has the same estimate. Put $Z=(r^{-1}\sum_i Z_i^2)^{1/2}$. Among the highest $2r$ columns on period $p$, at least one translates to an $i$ with $Z_i\leq Z$. Therefore $M_p\leq M_0+G_{n,p}+|p|Z$, with $G_{n,p}$ the gap from that maximum to rank $2r$. By (AT20) the second norm of $Z$ is $\ll A$. For the gaps apply (AT14) and Markov's inequality with thresholds proportional to $A N^{-\xi}(1+|p|)$. The sum of their reciprocals costs only an extra $O(\log N)$ after factoring out the common scale. This proves (AT21).

For every fixed $\tau>0$,
$$
 \mathbb P(|K_m(0)-j_m|> n N^\tau)=O(N^{-c(\tau)}).
\tag{AT22}
$$
Take $z=j_m$ and $I=[0,n-1]\cap\mathbb Z$. By (AT13) and Markov's inequality $M^+\leq C A(n/w)N^{\tau/2}$ with high probability, and $R_0^m(j_m)\geq-A N^{\tau/2}$ with high probability by Step 1. By the moment bound in Step 5, distances beyond $N^{C_0}$ can be excluded with high probability by fixing $C_0$ large enough. Apply (AT21) on the top row with original interval $I+j_m$. For each dyadic annulus $p n<|y-j_m|\leq2p n$ with $p$ starting at $N^\tau$ and doubling, a maximizing column $y$ requires
$$
 R_0^m(y)\geq-C A\left((n/w)N^{\tau/2}+p N^{-\xi}\right).
$$
Use (AT3) with $L=pn/w$ and $z=C((n/w)N^{\tau/2}+p N^{-\xi})$. Its bound is $O(N^{-\tau/2}+N^{-\xi})$ per annulus. This proves (AT22).

Apply (AT15)–(AT16) at $h=m$ with translation $l=\lceil N^{2\tau}\rceil n$ for sufficiently small $\tau>0$. The event $\mathcal C$ has polynomially small probability by (AT22) at the two interval endpoints. We have $\sqrt{n v(l)/r}\ll A$ by (AT20) for this choice of $\tau$. Let $q$ be the $r$th highest conditional median on $I$ and take $X$ uniform among the highest $r$ medians, breaking ties deterministically. By (AT16), $q\leq F_X+u$ with high probability for some $u\ll A$. Also $M\leq q+2u$ with high probability, after increasing $u$ if necessary while keeping $u\ll A$. Indeed by (AT14) at least $2r$ starts attain scores within $u$ of the maximum with high probability. At most $r-1$ have median strictly above $q$. Apply (AT15) to the remaining starts.

By monotonicity and (AT22) at the two endpoints of $I$, all the terminal columns of starts in $I$ are within $2n N^\tau$ of $j_m$ with high probability. With $\tau<\xi/2$ the period comparison (AT21) now gives the last inequality of (AT17), allowing a further increase of $u\ll A$. To check (AT19) use the final interval $I+j_{km}$ as period zero on the final row. The other interval is covered by two of its translates with $|p|\leq C k^C$ by (AT11) and $w\leq n$. Hence (AT21) gives (AT19) for sufficiently small $\delta$. This contradicts Step 7.

**Step 9. Prediction on shorter intervals, proved in the second alternative.** Take $s',s''$ as in Step 4. Put $h'=2^{\lfloor s'\log_2 N\rfloor}$ and $h''=2^{\lfloor s''\log_2 N\rfloor}$, and add primes to the scales and exponents accordingly. In particular
$$
 w\ll w'\ll w''\ll N,\qquad A''/w''\ll A'/w'\ll A/w.
\tag{AT23}
$$
We first show $\mathbb P(|K_{h'}(0)-j_{h'}|>N/8)=O(N^{-c})$. Anchor the upper row at $j_{h'}$. For dyadic radii $R$ starting at $N/8$ and doubling up to a sufficiently large power of $N$, (AT13) at height $h''$ bounds the expected upper maximum within $2R$ of its anchor by $C R A''/w''$. By (AT23), with high probability this maximum is at most $R(A'/w')N^{-\xi}$ on all these annuli for some fixed $\xi>0$. The reward at $j_{h'}$ is at least $-A' N^\tau$ with high probability for arbitrarily small fixed $\tau>0$. Use (AT3) for height $h'$ with $L=R/w'$ and $z=N^\tau+L N^{-\xi}$. Since $N^\tau w'/N\ll1$ for sufficiently small $\tau$, the probability of a maximizing terminal on these annuli is polynomially small after summing. The remaining distances have polynomially small probability by Step 5. This proves the assertion.

Use (AT12) at height $h'$ and let $q_i$ be its conditional medians. The translation $l=N$ in (AT15)–(AT16) has $\mathbb P(\mathcal C)=O(N^{-c})$ for each interval of length at most $w'$, by the preceding bound and stationarity. Since $\sqrt{v(N)}\ll A$ we obtain for some $\xi>0$, uniformly for each deterministic $i$,
$$
 \mathbb P(|F_i-q_i|>A N^{-\xi})=O(N^{-c}).
\tag{AT24}
$$
For $w\leq R\leq w'/8$ we also have a deterministic column $y=y(R)$ with
$$
 \mathbb E\max_{|i|\leq R}|F_i-F_0-V_i|\leq C R A'/w',
 \qquad V_i=R_i^{h'}(y)-R_0^{h'}(y).
\tag{AT25}
$$
Indeed for a fixed terminal $y_0$ take the starting interval of length $w'$ on which $y_0-i$ lies in the interval of displacements of cost at most $2A'$. The nonnegative deficits $F_i-H(y_0)-R_i^{h'}(y_0)$ first decrease and then increase there, by [the exchange proof of (GR3)](grid.md). Their expected total variation is at most the sum of the expected deficits at the ends, hence at most $4 A'$. Average the variation on neighborhoods of radius $R$ over the middle half of the starting interval. Each edge is used at most $2R+1$ times. Choose a deterministic center attaining at most the average and translate it to zero. This proves (AT25). In particular all the $V_i$ for a fixed $R$ use only the slab.

Write $T_i=A\max(1,|i|/w)$. We claim that uniformly for each deterministic $|i|\leq\lfloor w'/8\rfloor$,
$$
 \mathbb P(|F_i-F_0|>T_i N^{-\xi_1})=O(N^{-c})
\tag{AT26}
$$
for some $\xi_1>0$. For this assertion use (AT25) with $R=\max(w,|i|)$. By (AT23)–(AT25) and Markov's inequality, $F_i-F_0$ is within $T_i N^{-\xi_2}$ of both $V_i$ and $q_i-q_0$ with high probability for some common $\xi_2>0$. The two approximations are independent. Their difference is therefore within $2T_i N^{-\xi_2}$ of zero with high probability under the product of the two laws. Fixing a value of the second variable by averaging gives a deterministic number $c_i$ with
$$
 \mathbb P(|F_i-F_0-c_i|>3T_i N^{-\xi_2})=O(N^{-c}).
$$
Take $c_0=0$. For $|2i|\leq\lfloor w'/8\rfloor$, stationarity of the increments and a union bound for the three differences give
$$
 |c_{2i}-2c_i|\leq C T_i N^{-\xi_2}.
$$
For $w'/20\leq|j|\leq\lfloor w'/8\rfloor$ we have $|c_j|\leq C(A'+T_j N^{-\xi_2})$. This follows from $\mathbb E|F_j-F_0|=2\mathbb E(F_j-F_0)^+\leq C A'$ by centering and (AT13). For smaller $|i|\geq1$ double $i$ repeatedly to reach this range. Divide the bound at $2^l i$ by $2^l$, using $T_{2^l i}\leq 2^l T_i$ in the accumulated errors. This gives
$$
 |c_i|\leq C |i| A'/w'+C(1+\log N) T_i N^{-\xi_2}.
$$
By (AT23) the right side is $\ll T_i$ uniformly. This proves (AT26).

To pass to the maximum, again fix $w\leq R\leq w'/8$, set $T=A R/w$ and take $y(R)$ in (AT25). For every deterministic $|i|\leq R$, (AT25)–(AT26) imply $\mathbb P(|V_i|>T N^{-\xi_3})=O(N^{-c})$ for some $\xi_3>0$. The same holds for the index $Y$ maximizing $q_i$ over $|i|\leq R$ since it uses only the upper rows, independently of the $V_i$. The uniform approximation (AT25) thus gives $F_Y-F_0\leq 2T N^{-\xi_3}$ with high probability after decreasing $\xi_3$ if necessary. The conditional probability of $F_Y\geq q_Y$ given the upper rows is at least $1/2$. Combined with (AT24) for zero, this gives
$$
 \mathbb P\left(\max_{|i|\leq R}q_i>q_0+4T N^{-\xi_3}\right)=O(N^{-c}).
$$
Indeed the event on the left depends only on the upper rows and, upon intersecting it with $F_Y\geq q_Y$, either $F_0>q_0+A N^{-\xi}$ or the bound on $F_Y-F_0$ fails. Here $\xi_3$ is chosen at most $\xi$.

Use (AT15) on $[-R,R]$ with $q$ its largest median, $l=N$ and $u=T N^{-\xi_4}$ for sufficiently small $\xi_4>0$. In fact
$$
 \frac{R v(N)}{r T^2}\leq C N^{C\eta}\frac{v(N)}{A^2}\frac wR\ll1
$$
on taking $\eta$ sufficiently small. By (AT14) the gap to rank $2r$ is at most $u$ with high probability for $\xi_4$ sufficiently small. Combining this with the estimate on the largest median and (AT24) proves $M_R\leq C T N^{-\xi_4}$ with high probability, uniformly per $R$. For $R\geq w'/8$ use (AT13) at height $h'$ and (AT23) to get the same bound by Markov's inequality, decreasing $\xi_4$ if needed. Summing over dyadic radii starting at $w$ proves, for every fixed $C_0$ and some $\xi_5>0$, that with high probability
$$
 -S_i\leq A N^{-\xi_5}\max(1,|i|/w)\qquad(|i|\leq N^{C_0}).
\tag{AT27}
$$

**Step 10. A single start, proved in the second alternative.** Use (AT12) at height $m$ with $z=j_m$. For every sufficiently small fixed $\tau>0$, with high probability
$$
 |K_m(0)-j_m|\leq w N^\tau.
$$
Indeed with high probability $R_0^m(j_m)\geq-A N^{\tau/2}$ and (AT27) holds for the top row anchored at $j_m$. On an annulus at distances between $L w$ and $2Lw$, apply (AT3) with $z=N^{\tau/2}+2L N^{-\xi_5}$. Sum over $L$ starting at $N^\tau$ and doubling up to polynomial distances, using Step 5 to exclude the rest. This proves the bound.

Take $n=1$, $X=0$ and $q$ the conditional median at zero. Since $w\ll N$ and $a>\beta/2$, the translation $l=N$ in (AT16) gives $|F_0-q|\leq u$ with high probability for some $u\ll A$. The upper height at $K_m(0)$ is at most $C A N^{\tau-\xi_5}$ with high probability by the last display and (AT27). Taking $\tau<\xi_5/2$ proves (AT17). Finally $|k j_m-j_{km}|\leq C k^C w$ by (AT11). Use (AT27) based at $j_{km}$ on the final row for (AT19) when $\delta$ is sufficiently small. This is again a contradiction by Step 7.

Thus $v(N)>N^\beta$ for all sufficiently large $N$ for every $1/2<\beta<2/3$. No finite positive length can have variance zero since then every multiple would have variance zero by the triangle inequality. Choosing $\beta>2/3-\epsilon$ and reducing the constant at bounded lengths proves (AT2).

## What remains

Open. The proof of (AT2) uses strict inequalities between powers. It does not prove $\liminf_{n\to\infty} v(n)/n^{2/3}>0$ or the positive lower limit of $v(n)/n$. The separate [critical theorem (CR2)](critical.md) gives $\limsup_{n\to\infty} v(n)/n^{2/3}=\infty$.
