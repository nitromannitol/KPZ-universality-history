# From the binary contour to the horizontal sums

Use [the contour and its law $Q$](contour.md). The weights have the selected uniform law and direction, $Z_n=-K_n(\tau)-\rho n$, $M=\mu_1+\mu_2$, $\rho=\mu_1/M$. Write
$$
 \bar H_z=H_z-\mu\cdot z,\qquad S_n=\bar H_{ne_1},\qquad
 v(n)=\mathbb E_{\mathbb P} S_n^2,\qquad \alpha=\frac{M(1-t)}{f(t)}.
$$
All unmarked norms and expectations are under $\mathbb P$.

**Theorem 1. Conditional, with an author proof of the implications.** Suppose for a finite $C$,
$$
 \mathbb E_Q Z_n^4\le C n^2\qquad(n\ge1). \tag{C6}
$$
Put $r_n=\lfloor\alpha n\rfloor$. Then $\|S_n\|_3\le C'\sqrt n$ and
$$
 \big|v(n)-M^2\mathbb E_Q Z_{r_n}^2\big|
 \le C' n^{7/8}\log^2(2n)\qquad(n\ge1). \tag{C7}
$$
Consequently, if $\mathbb E_Q Z_n^2=\sigma^2 n+O(n^{1-\delta})$ with $\delta>0$, then
$$
 v(n)=M^2\alpha\sigma^2 n+O_{\delta'}(n^{1-\delta'})\quad
 \text{for every }0<\delta'<\min(\delta,1/8).
$$
This implies (AD1) of [REPORT](REPORT.md) with $\delta'$ by polarization. If the contour process also satisfies $n^{-1/2} Z_{\lfloor n\cdot\rfloor}\Rightarrow\sigma W$ under $Q$ in $D[0,1]$ for a standard Brownian motion $W$, then under $\mathbb P$,
$$
 n^{-1/2}S_{\lfloor n\cdot\rfloor}\ \Rightarrow\ M\sqrt\alpha\,\sigma W
 \quad\text{in }D[0,1]. \tag{C8}
$$
The limit variance is positive when $\sigma>0$. The moment assumption (C6), the variance asymptotics and this functional limit for the binary contour are all open.

We use [01, Theorem 1, Corollary 2 and (M3)](../../results/01-moments/proof.md), [09, (L1)](../../results/09-labels/proof.md) and the independent translated strips of [03, Steps 1 to 3](../../results/03-exits/proof.md). No quantitative coalescence estimate is needed. All applications of (L1) below concern fixed positive relative tolerances.

## Step 1. Fourth moments along the tangent line

Write
$$
 k_r=-\lfloor\rho r\rfloor,\qquad z_r=z_{r,k_r},\qquad D_r=\bar H_{z_r}.
$$
We claim
$$
 \mathbb E_Q D_n^4+\mathbb E D_n^4\le C n^2. \tag{C9}
$$
First, $-n\le K_n(\tau)\le0$, and $|K_n(\tau)-k_n|\le |Z_n|+1$. The level $\tau$ lies between the heights at indices $K_n(\tau)$ and $K_n(\tau)+1$. The mean $\mu\cdot z_n$ is bounded by $M$. For every pair $-n\le k<k'\le1$ at index $n$ and $k'-k\ge n^{1/4}$, the difference $H_{z_{n,k'}}-H_{z_{n,k}}$ is at most $2M(k'-k)$ outside an event of $\mathbb P$-probability $O_A(n^{-A})$ for any $A$. Indeed it is a sum of two axis sums of length $k'-k$. Apply (L1) to the two parts and sum over the pairs, increasing its exponent. For shorter intervals use positivity and enlarge the interval to length $\lceil n^{1/4}\rceil$ within the available range. Also require $H_{(1,1)}\le n^{1/4}$ by (M1). Thus $|D_n|\le C(|Z_n|+n^{1/4}+1)$ on the good event under $Q$. The exceptional set costs $O(1)$ even in fourth moment by Cauchy–Schwarz, (C1) and (M1), since the eighth or higher moments of $D_n$ are bounded by the corresponding power of $C_p n$ by additivity. This proves the first bound of (C9) by (C6).

To remove the weight $H_{(1,1)}$ in (C1), let $l=\lceil n^{1/4}\rceil$, $e=(1,1)$, $A_j=B(je,(j+1)e)$ and
$$
 D_n^j=B(je,je+z_n)-\mu\cdot z_n.
$$
By translation, $\mathbb E A_j |D_n^j|^4=M\mathbb E_Q D_n^4$. Off an event of probability $O_A(n^{-A})$,
$$
 \sum_{0\le j<l} A_j\ge Ml/2,\qquad
 \max_{0\le j<l}|D_n^j-D_n|\le C l.
$$
This follows by (L1) for the two axis pieces in each of the diagonal sums of length $l$ at $0,z_n$ and positivity for the shorter sums. On this event multiply $|D_n|^4\le8(|D_n^j|^4+C^4 l^4)$ by $A_j$, sum and divide by the total weight. Take expectations, bounding the exceptional part by the same high moment argument. This proves the second bound in (C9).

For any integer $i$ and $d\ge1$, $z_{i+d}-z_i$ differs from $z_d$ by at most a single diagonal step. Thus $\|D_{i+d}-D_i\|_4\le C\sqrt d$. The same applies to increments of the centered heights on every translate of this line. We will use the following elementary maximal estimate. If a process $X_i$ on the integers satisfies $\|X_{i+d}-X_i\|_4\le C\sqrt d\,\log^a(2d)$ uniformly for $d\ge1$ with $a\ge0$, then
$$
 \left\|\max_{|j-i|\le l}|X_j-X_i|\right\|_4\le C'\sqrt l\,\log^a(2l). \tag{C10}
$$
Indeed round $l$ up to a power of two. At each dyadic length $d$, the maximum over $l/d$ disjoint aligned changes in either half has norm at most $C(l/d)^{1/4}\sqrt d\,\log^a(2d)$ by summing fourth powers. Every prefix decomposes into at most one aligned interval per length. Sum the bounds by the triangle inequality and use the geometric series.

## Step 2. Fourth moments for every displacement

We show
$$
 \|\bar H_x\|_4\le C\sqrt{(1+|x|_1)\log(2+|x|_1)}
 \qquad(x\in\mathbb Z^2). \tag{C11}
$$
It suffices to prove this for $x\ge0$ in coordinate order, since the two signed axis sums then suffice by additivity. Put $N=|x|_1\ge1$ and consider the down-right path $x+z_r$ for all integers $r$. Its intersection with the nonnegative quadrant is finite, with $|r|\le C N$ and $|x+z_r|_1\le C N$, since $0<\rho<1$. Every up-right path from zero to infinity meets this line. In coordinates $(i,j)$, the integer $j-x_2+\lfloor \rho(i-j-x_1+x_2)\rfloor$ increases by zero or one at each up-right step, starts nonpositive and tends to infinity. A recovering path therefore gives
$$
 \bar H_x=\max_{r:x+z_r\ge0}
 \big\{L(0,x+z_r)-\mu\cdot(x+z_r)
          -[B(x,x+z_r)-\mu\cdot z_r]\big\}. \tag{C12}
$$
This uses domination for every candidate and additivity at the visited one. There is a candidate $y=x+z_r$ within bounded distance of $(\mu\cdot x)\xi/f(t)$. Indeed the latter lies on the real line $\mu\cdot (y-x)=0$, whose parameterization is $y=x+((1-\rho)u,-\rho u)$, and one rounds the parameter to the nearest integer. For large $N$ both coordinates are positive. At the candidate the deficit $\mu\cdot y-g(y)$ is $O(1)$ by homogeneity and local Lipschitz continuity of the shape in the interior. At all candidates it is nonnegative by the support property.

The maximum of $|L(0,y)-g(y)|$ over the candidates has fourth norm $O(\sqrt{N\log(2N)})$ by (M3), summation over the $O(N)$ sites and integration of the tail. The maximum of the centered cocycle terms has fourth norm $O(\sqrt N)$ by (C9) and (C10). Apply these estimates to the upper bound in (C12) and to the lower bound given by the single rounded candidate. Enlarging the constant for bounded $N$ proves (C11).

## Step 3. Characteristic second moment

We claim that for $\lambda=t/(1-t)$,
$$
 \|\bar H_{(\lfloor\lambda T\rfloor,T)}\|_2
 \le C T^{3/8}\log^2(2T)\qquad(T\ge1). \tag{C13}
$$
We recall the notation of [03, Steps 1 to 3](../../results/03-exits/proof.md), using $\lambda$ for the speed there. For $k\ge0$ integer let
$$
 \begin{aligned}
 R(k)&=L(0,(k,T-1))+\omega_{(k,T-1)}-\mu_1 k-\mu_2 T,\\
 F(k)&=B((\lfloor\lambda T\rfloor,T),(k,T))-\mu_1(k-\lfloor\lambda T\rfloor),\\
 U&=\max_k R(k),\qquad H=\max_k(R(k)-F(k)).
 \end{aligned}
$$
By (E6) of 03, $H=\bar H_{(\lfloor\lambda T\rfloor,T)}$. Let $J,K$ maximize the ordinary and stationary expressions respectively, with $K$ the first entrance of the recovering path. We estimate the cost of their boundary values.

Take $b=\lceil C_1 T^{3/4}\log^{1/4}(2T)\rceil$ with a sufficiently large constant. Except with probability $O(T^{-20})$, for every $k$ with $l_k=|k-\lambda T|\ge b$,
$$
 R(k)-R(\lfloor\lambda T\rfloor)\le
 -c\,\frac{l_k^2}{T+l_k}. \tag{C14}
$$
Indeed (E4) of 03 gives this deficit before passage-time errors. Use (M3) for all $k\le C_2 T$ with tolerance $C_3\sqrt{T\log(2T)}$, increasing $C_3$ before $C_1$, and use the exponential far bound of 03 Step 1 at $k>C_2 T$. The benchmark lower bound uses $L(0,(\lfloor\lambda T\rfloor,T-1))$ and local Lipschitz continuity of the shape as in 03 Step 3. The constants cover large $T$, which is enough.

For $L\ge1$ put $B_L=\max_{l_k\le 2L}|F(k)|$. By (C10) and (C11), $\|B_L\|_4\le C\sqrt{L\log(2L)}$. When (C14) holds, $l_J<b$, and $L\le l_K<2L$ for $L\ge b$ implies $B_L\ge c L^2/(T+L)$ by testing the stationary maximum at $\lfloor\lambda T\rfloor$. Thus at the dyadic lengths $L=2^j b$,
$$
 \mathbb E[|F(K)|^2\mathbf1_{\{L\le l_K<2L,\ (C14)\}}]
 \le C(T+L)^2 L^{-2}\log^2(2L). \tag{C15}
$$
This follows from $\mathbb E[B_L^2\mathbf1_{\{B_L\ge u\}}]\le u^{-2}\mathbb E B_L^4$. For $L\le C_2 T$ the sum is $O(T^2 b^{-2}\log^2(2T))$. To cover the remaining $L$ use the same argument with the *fixed relative deviation* estimate (L1) of 09. For $L>C_2 T$ the threshold is at least $c'L$ and
$$
 \mathbb P(B_L\ge c'L)\le C_A L^{-A}
$$
for every $A$. For lengths at least a small fixed fraction of $L$ apply (L1) individually and sum. Shorter lengths are bounded by enlarging to this fraction and using positivity of the uncentered increments, choosing the fraction small compared with $c'/\mu_1$. This works on either side of the anchor, permitting the row to continue to negative columns. Cauchy–Schwarz with the fourth moment of $B_L$ makes this far sum bounded.

The event where (C14) fails costs a bounded amount in these second moments. For instance $\|F(K)\|_4+\|F(J)\|_4\le C T^2$ follows even without (C11). Up to displacements $C T^2$ sum the fourth norms of the unit increments, and beyond that use dyadic annuli, the analogous eighth-norm bound by summation and the tails (E7) and 03 Step 1 for $K$ and $J$. By Cauchy–Schwarz the failure probability suffices. Combining these estimates with $\|B_b\|_4$ gives
$$
 \|F(K)\|_2+\|F(J)\|_2\le C T^{3/8}\log(2T),\qquad
 \|H-U\|_2\le \|F(K)\|_2+\|F(J)\|_2. \tag{C16}
$$

Restrict $U$ to paths remaining within horizontal distance $b$ of the ray $x_1=\lambda x_2$, giving $U^b$. The localization argument in 03 Step 3 gives $\|U-U^b\|_2\le C$ on increasing $C_1$. To check the second norm, the simultaneous passage estimates over the containing rectangle there hold except with probability $O(T^{-8})$, and every maximizing path remains in the strip on that event. A feasible staircase ensures $U^b\ge-CT$ and $\|U\|_4\le C T$ by the tail of $J$ and bounded weights. These bounds give the claimed second norm by Cauchy–Schwarz. For $d=2b+1$, the analogous restricted maximum translated horizontally by $d$ is independent and identically distributed. Use subscript $d$ for translates. By additivity and (C11),
$$
 \|H-H_d\|_2\le2\|S_d\|_2\le C\sqrt{d\log(2d)}.
$$
Hence $\sqrt{2\operatorname{Var}U^b}=\|U^b-U_d^b\|_2\le2\|U-U^b\|_2+2\|H-U\|_2+\|H-H_d\|_2$. This proves (C13) by (C16) and $\mathbb E H=0$.

## Step 4. Comparing the Palm and ordinary laws

For $m=\lceil\sqrt n\rceil$ use $A_j,D_n^j$ of Step 1. By (C9), (C11) and additivity,
$$
 \begin{aligned}
 \|D_n^j-D_n\|_4&\le C\sqrt{m\log(2m)}\quad(0\le j<m),\\
 \left\|m^{-1}\sum_{j<m,\ j\ge0}A_j-M\right\|_2
 &\le C\sqrt{\log(2m)/m}.
 \end{aligned}
$$
Averaging $\mathbb E[A_j (D_n^j)^2]=M\mathbb E_Q D_n^2$ and using Hölder's inequality with exponents $2,4,4$ on the difference of squares gives
$$
 |\mathbb E_Q D_n^2-\mathbb E D_n^2|
 \le C\sqrt{nm\log(2m)}+C n\sqrt{\log(2m)/m}
 \le C n^{3/4}\sqrt{\log(2n)}. \tag{C17}
$$

We next claim
$$
 \|D_n-M Z_n\|_{L^2(Q)}\le C n^{1/3}\log(2n). \tag{C18}
$$
Let $L=\lceil n^{2/3}\rceil$. If $|Z_n|\le L$ then $K_n(\tau),K_n(\tau)+1$ lie within $L+2$ diagonal steps of $k_n$. Their heights bracket $\tau$. For $k$ equal to either of these indices,
$$
 \mu\cdot z_{n,k}=M(\rho n+k)=-M Z_n+O(1).
$$
Thus $|D_n-M Z_n|$ is bounded by $\tau+M$ plus the maximum of the centered diagonal differences from index $k_n$ up to distance $L+2$. By (C10) and (C11) this maximum has fourth norm $O(\sqrt{L\log(2L)})$ under $\mathbb P$, hence the same bound on its second norm under $Q$ by (C1) and Cauchy–Schwarz. The variable $\tau$ has finite second moment by (M1). On $|Z_n|>L$ use fourth moments (C6), (C9) and $Q(|Z_n|>L)\le C n^2 L^{-4}$. The resulting second norm is $O(n/L)$. This proves (C18). In particular $|\mathbb E_Q D_n^2-M^2\mathbb E_Q Z_n^2|\le C n^{5/6}\log(2n)$.

## Step 5. Transfer of the variance and of the functional limit

By the definitions of $\alpha$ and $\rho$,
$$
 ne_1-z_{r_n}=\frac{\mu_1 n}{f(t)}\,\xi+O(1).
$$
Indeed $(1-\rho)(1-t)+\rho t=f(t)/M$. Additivity, stationarity and (C13) therefore give
$$
 \|S_n-D_{r_n}\|_2\le C n^{3/8}\log^2(2n). \tag{C19}
$$
Use (M1) for the bounded rounding displacements throughout. By (C9), $\|S_n\|_2\le C'\sqrt n$. The second moments of $S_n$ and $D_{r_n}$ hence differ by at most $C n^{7/8}\log^2(2n)$. Use (C17) and (C18) to conclude (C7). Interpolation between (C19) and the fourth norm bound $C\sqrt{n\log(2n)}$ from (C11) gives
$$
 \|S_n-D_{r_n}\|_3\le C n^{11/24}\log(2n).
$$
Together with (C9) this gives $\|S_n\|_3\le C'\sqrt n$.

For the functional statement first take finitely many $s_i\in[0,1]$ and put $l_i=r_{\lfloor n s_i\rfloor}$. For every bounded Lipschitz function $\Psi$ of this many variables the expectations of $\Psi((D_{l_i}/\sqrt n)_i)$ under $Q$ and $\mathbb P$ differ by $o(1)$. Indeed repeat the averaging in (C17) with this function in place of the square. The change of the arguments costs at most $C_\Psi\sqrt{m\log(2m)/n}$ by the first estimate in Step 4, uniformly also for smaller $l_i$. Replacing the average weight costs at most $C_\Psi\sqrt{\log(2m)/m}$ by the second. Use (C18) and (C19) at the finitely many indices and apply the contour limit at scale $\lfloor\alpha n\rfloor$. The floor changes in $Z$ cost $O(1)$ per index by bounded increments. This gives the finite-dimensional laws of (C8).

Finally let $X_n$ be the continuous linear interpolation of $S_j/\sqrt n$ at times $j/n$. The third norm bound and stationarity give $\|X_n(s)-X_n(u)\|_3\le C\sqrt{|s-u|}$, using linearity within a single mesh interval and the triangle inequality across intervals. This gives tightness in the continuous-function topology. Explicitly, at dyadic mesh $2^{-j}$ the probability that any mesh increment exceeds $2^{-\beta j}$ is at most $C2^{-(1/2-3\beta)j}$ for $0<\beta<1/6$. Summing over finer meshes and chaining gives the uniform modulus of continuity in probability. The maximum interpolation error for the step process is $o_{\mathbb P}(1)$ by a union bound using the fourth moment of one increment. This proves (C8).
