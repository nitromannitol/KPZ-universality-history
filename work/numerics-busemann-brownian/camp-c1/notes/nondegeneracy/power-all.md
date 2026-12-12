# A fixed power above two thirds at every length

Take independent uniform $[0,1]$ vertex weights on $\mathbb Z^2$. Let the last-passage time omit the final vertex, let $g$ be the shape and write $f(t)=g(t,1-t)$. Fix an interior $t$ with $f$ differentiable at $t$ and
$$
 f(t)+f'(t)(u-t)-f(u)\geq\kappa(u-t)^2\qquad(0\leq u\leq1)
\tag{PA1}
$$
for some $\kappa>0$. Let $B$ be the point-to-point Busemann limit in direction $(t,1-t)$, $\mu=\nabla g(t,1-t)$, $\rho=t/(1-t)$, $S_n=B(0,ne_1)-\mu_1 n$ for integers $n$, and $v(n)=\mathbb E S_n^2$.

**Theorem 1.** Proved at author level, pending checks. For every such direction there are $c,\eta>0$ depending on the direction and $\kappa$ with
$$
 v(n)\geq c n^{2/3+\eta}\qquad(n\geq1).
\tag{PA2}
$$
This includes the smallest maximizer $t_*$ of $f(u)+(u-1/2)^2$, with $\kappa=1$, by [01, Corollary 2](../../results/01-moments/proof.md), using [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1 of version 1](../../sources/2611.33433v1.pdf).

The proof combines [the height comparison, (AT3)–(AT27)](two-thirds.md) and [the bounded tests in disjoint slabs, (PW6)–(PW13)](../sign/power.md). For those tests we use [the negative mean at records, (SP2)](../sign/separation.md), [the exponential estimates (BX3), (BX11)](../sign/boxes.md), [the stopping argument (ST1)](../sign/stopping.md) and [the comparison of consecutive segments (GS3)](../sign/greedy.md). Those ordinary estimates and the proofs of (PW6)–(PW13) are written for $t_*$. They apply to (PA1) since the direction enters through [01, Theorem 1](../../results/01-moments/proof.md), [04, (P5)–(P6)](../../results/04-spread/proof.md), [09, (L1)](../../results/09-labels/proof.md), and the terminal displacement and reward estimates used in (AT4). The path identities require uniqueness, recovery and stationarity as in [05, Step 2](../../results/05-slab/proof.md). The derivative identity is [02, (V10)](../../results/02-variance/proof.md). All the new estimates have project author status.

The comparison at a single length $N$ gives useful upper bounds on the ordinary mean costs when the variance at that length is at most $N^{2/3+o(1)}$. To pass from these costs to the first-entrance displacement, average over cheap displacements at the top of a slab. Period differences at the bottom then control one random upper bound on the slope away from the anchor. The resulting first-moment estimates exclude concentration of the future law seen at a typical entrance on sets of product probability smaller than any given negative power. Independent tests in disjoint future slabs supply such a set.

## Proof

**Step 1. A single length and the ordinary scales, proved under the contrary assumption.** If (PA2) fails, there is a sequence of integers $N\to\infty$ with
$$
 v(N)\leq N^{2/3+o(1)}.
\tag{PA3}
$$
Indeed each positive length has variance at least $1/12$ by the initial weight as in 02. Along the sequence put
$$
 T=2^{\lfloor (5/3)\log_2 N\rfloor},\qquad V=\sqrt{v(N)}.
$$
We use the notation in [Step 1 of the height comparison](two-thirds.md). Write $R_i^m(y)$ for the centered reward in the slab of rows zero through $m-1$, counting both endpoint weights from column $i$ to $y\geq i$ and subtracting $\mu_1(y-i)+\mu_2m$. Put
$$
 U_i^m=\max_{y\geq i}R_i^m(y),\quad D_m=\mathbb E|U_0^m|,\quad
 a_m(j)=-\mathbb E R_0^m(j),\quad A_m=D_m+\min_{j\geq0}a_m(j),
 \quad w_m=|\{j\geq0:a_m(j)\leq2A_m\}|.
$$
We claim
$$
 A_T=N^{1/3+o(1)},\qquad w_T=N^{1+o(1)},\qquad
 \max_{1\leq m\leq 6T}A_m\leq N^{1/3+o(1)} .
\tag{PA4}
$$

Use the subsequential exponents $a(s),b(s),x(s)$ for $A_m,w_m/A_m,w_m$ at dyadic heights $m=N^{s+o(1)}$ in (AT10). The construction of these exponents uses only the ordinary estimates. We have $a(5/3)\geq1/3$. Suppose it is strictly greater. Then $d(s)=s-a(s)$ has $d(5/3)<4/3$. Choose $d_*$ strictly between these two numbers, and take the first $s_R$ with $d(s_R)=d_*$. It exists since $d(s)\geq s/2$. We obtain
$$
 s_R>5/3,\qquad a(s_R)>1/3,\qquad b(s)\leq d_*/2<2/3\quad(s\leq s_R).
\tag{PA5}
$$
These are exactly the strict inequalities needed for [Steps 4–10 of the height comparison](two-thirds.md) with $\beta=2/3$. To verify the use at this endpoint, begin the maximization in Step 4 there at the last $s_L$ with $a(s_L)=1/3$ before $s_R$. This gives (AT11) at an exponent $s$ with $a(s)>1/3$. If $x(s)+2a(s)\leq5/3$, the earlier of $s_R$ and the first later point with $x=1$ has $x+2a>5/3$ by (AT10) and (PA5). Hence the same second maximization or choice of $s',s''$ gives the alternatives in that step.

In the first alternative the upper exponents in (AT20) are $x-1+1/3+C\epsilon$ when $x\geq1$ and $(5/3-x)/2+C\epsilon$ when $x<1$, where $\epsilon$ is the small exponent for choosing the rank. Both are strictly below $a$ for sufficiently small $\epsilon$ by (PA5) or $x+2a>5/3$, respectively. In the second alternative the variance terms of (AT24) and the paragraph before (AT27) are controlled by $V/A_m\leq N^{1/3-a+o(1)}$. Thus every use of (PA3) has strict slack. Multiples of $N$ require only $\sqrt{v(kN)}\leq kV$. All other arguments there, including the contradiction by adding the losses (AT18) over successive slabs, are unchanged. This excludes $a(5/3)>1/3$.

Now $x(5/3)=1$ by (AT10), since $x+2a\geq s$ and $x\leq(s+a)/2$. All dyadic $m\leq6T$ have $A_m\leq N^{1/3+o(1)}$ by monotonicity of the limiting exponent and uniform convergence on compact intervals. Every other $m$ in this range is a sum of $O(\log N)$ dyadic heights. Concatenate their minimizing displacements to bound the mean cost, and the ordinary maximizing paths to bound the expected negative part of $U_0^m$ by the sum of the $D$'s, as in (AT6). Since $D_m\leq2\mathbb E(U_0^m)^-$, this proves (PA4) along the extracted subsequence, which suffices.

**Step 2. A random upper bound on a row, proved under (PA3).** Let $H(y)$ be the centered stationary heights on any deterministic row anchored at a deterministic column $z$, with increments distributed as those of $-S_y$. There exist nonnegative random variables $P_0,Z$ measurable in the rows at or above this one with
$$
 H(y)\leq P_0+Z|y-z|/N\quad(y\in\mathbb Z),\qquad
 \mathbb E P_0+\|Z\|_2\leq N^{1/3+o(1)} .
\tag{PA6}
$$
Take the preceding slab of height $T$. Write $F_i=\max_{y\geq i}(R_i^T(y)+H(y))$ for the centered stationary heights on its lower row as in (AT12), and put $q_i=\mathbb E_s F_i$, averaging over the slab with the upper rows fixed. Take $r=\min(w_T,N)$ consecutive displacements $j$ with $a_T(j)\leq2A_T$, possible by convexity. For every $y$ and each such displacement,
$$
 H(y)\leq q_{y-j}+2 A_T .
$$
Choose a deterministic interval $I$ of $N$ consecutive integers containing the $r$ columns $z-j$. Put
$$
 Z_i=\sup_{p\in\mathbb Z\setminus\{0\}}\frac{|q_{i+pN}-q_i|}{|p|},
 \qquad Z=\left(r^{-1}\sum_{i\in I} Z_i^2\right)^{1/2}.
$$
By conditional Jensen and the stationary maximal estimate in the proof of (AT21), $\|Z_i\|_2\leq C V$. Average the bound on $H(y)$ over the $r$ choices of $j$. The starts $y-j$ reduce modulo $N$ to distinct indices $i\in I$ with shifts of at most $1+|y-z|/N$ periods. By Cauchy–Schwarz their average slope is at most $Z$. This gives (PA6) with
$$
 P_0=2 A_T+\max_{i\in I}q_i+Z,
$$
nonnegative by taking $y=z$. In fact $\|Z\|_2\leq C\sqrt{N/r}\,V\leq N^{1/3+o(1)}$. Also $\mathbb E\max_{i\in I}q_i\leq\mathbb E\max_{i\in I}F_i\leq C(1+N/w_T)A_T$ by centering, stationarity and (AT13). This proves the expectation bound.

**Step 3. The displacement and the actual score, proved under (PA3).** Write $K_m$ for the first entrance column on row $m$ of the recovering path from zero and $C_m=R_0^m(K_m)$. We claim uniformly for $N\leq m\leq6T$ that
$$
 \mathbb E|K_m-\rho m|\leq \sqrt m\, N^{1/6+o(1)},\qquad
 \mathbb E|C_m|\leq N^{1/3+o(1)}.
\tag{PA7}
$$
Fix such an $m$ and use the profile $H$ on row $m$ anchored at $\lfloor\rho m\rfloor$. Put $B_s=-\mathbb E_s C_m$, again conditioning on the upper rows. Then $B_s\geq-\mathbb E U_0^m\geq0$ and $B_0=\mathbb E B_s=\mathbb E H(K_m)$ by (AT12).

For sufficiently small $\lambda>0$ the maxima
$$
 U_\pm=\max_{j\geq0}\{R_0^m(j)\pm\lambda(j-\rho m)\}
$$
satisfy $\mathbb E(U_+\vee U_-)^+\leq C(D_m+m\lambda^2)$ by [the proof of (TW6)](../sign/terminal.md). Specifically (P6) gives $\mathbb E U_\pm\leq C m\lambda^2$, while $U_++U_-\geq2U_0^m$. Harris's inequality applied to one increasing maximum and the sign of the other centered shows that each centered first absolute moment is at most twice $\mathbb E|U_++U_-|$. Testing $K_m$ in the two maxima gives
$$
 \lambda\mathbb E_s|K_m-\rho m|\leq C(D_m+m\lambda^2)+B_s.
$$
If $D_m+B_s\leq m$ take $\lambda$ a sufficiently small fixed multiple of $\sqrt{(D_m+B_s)/m}$, separately for each profile. Otherwise use a cap. For every fixed sufficiently large $C_1$,
$$
 \mathbb E_s(|K_m-\rho m|\wedge C_1 m)\leq C\sqrt{m(D_m+B_s)}.
\tag{PA8}
$$
By [09, (L1)](../../results/09-labels/proof.md) the probability $K_m>C_1m$ is smaller than every inverse power of $m$, since before entering row $m$ the horizontal fraction at level $\lfloor C_1m\rfloor$ is at least $1-m/\lfloor C_1m\rfloor$, bounded away from $t$. The fourth moment of $K_m$ is polynomially bounded by [05, (B6)](../../results/05-slab/proof.md). Thus the cap costs $o(1)$ after taking expectations even when multiplying the displacement by $Z/N$ from (PA6), by Cauchy–Schwarz.

Use (PA6) and (PA8) for $B_0=\mathbb E H(K_m)$ and apply Cauchy–Schwarz to the random slope and the conditional bound. We obtain
$$
 B_0\leq N^{1/3+o(1)}+N^{-2/3+o(1)}\sqrt{m(D_m+B_0)}.
$$
Absorbing half of $B_0$ and using $m\leq6 N^{5/3}$ and (PA4) gives $B_0\leq N^{1/3+o(1)}$. Then (PA8) gives the displacement bound in (PA7) by averaging. Since $C_m\leq U_0^m$, we have $\mathbb E|C_m|\leq2D_m+B_0$, as required.

**Step 4. Rare events at the chosen entrance, proved under (PA3).** Denote product probability by $P$ and the law of the future rows seen from the first entrance on a uniform row in $[T,2T)$ by $Q_T$. Thus
$$
 Q_T E=T^{-1}\sum_{m=T}^{2T-1}P\{\theta_{(K_m,m)}\omega\in E\}
$$
for any event $E$ using only rows at or above zero, where $\theta_z$ translates the origin to $z$. For every fixed $\gamma>0$ we claim
$$
 \sup_{P(E)\leq N^{-\gamma}} Q_T E\longrightarrow0 .
\tag{PA9}
$$
First take events using only rows strictly above zero. Choose $0<\delta<\min(1/6,\gamma/6)$, put $W=N^{1+\delta}$ and $d=N\lceil N^{2\delta}\rceil$. Let
$$
 \mathcal W=\{(i,m):T\leq m<2T,\ |i-\rho m|\leq W\},\qquad
 X=\sum_{z\in\mathcal W}(2\omega_z-1)\mathbf1_E(\theta_z\omega).
$$
The terms are centered and pairwise orthogonal since on each row the marks use only strictly higher rows. Hence
$$
 |\mathbb E[S_d X]|/T\leq C\sqrt{W v(d)P(E)/T}
        \leq N^{(5\delta-\gamma)/2+o(1)}=o(1),
\tag{PA10}
$$
using $\sqrt{v(d)}\leq(d/N)V$. By [02, (V10)](../../results/02-variance/proof.md), with each mark fixed while varying its own weight, the numerator before absolute values is the expected difference between the sums of $\phi(\omega_z)\mathbf1_E(\theta_z\omega)$ in $\mathcal W$ along the recovering paths from zero and $d e_1$, with $\phi(u)=u(1-u)$.

For the second path let $x_m$ be its first column on row $m$, $b_m=\rho m+W$ and $u_m=(b_m-x_m)^+$. The number of visits in the window on row $m$ is at most
$$
 \mathbf1_{\{x_m\leq b_m\}}+u_m-u_{m+1}+\rho\mathbf1_{\{x_{m+1}\leq b_{m+1}\}},
$$
by clipping the visited interval $[x_m,x_{m+1}]$ at $b_m$ as in [(CR7)](critical.md). Each indicator has expectation $o(1)$ uniformly by (PA7) and $x_m\overset{\rm law}=d+K_m$. Also $\mathbb E u_T=o(T)$. Summing shows that the second path contributes $o(T)$. By (PA7) the first path's entrances are outside the window with probability $o(1)$ uniformly in the rows. Keeping only these first visits on each row in (PA10) therefore gives $Q_T[\phi(\omega_0)\mathbf1_E]=o(1)$ uniformly over events using rows strictly above zero as stated.

For any fixed $\epsilon>0$, take $\eta_0>0$ small enough that $Q_T\{\phi(\omega_0)<\eta_0\}\leq\epsilon$ for all large $N$. Indeed (PA7) bounds the path length through first entrance on row $2T$ by $C_2 T$ outside probability $o(1)$ for a fixed $C_2$. The probability of any path of $\lceil C_2 T\rceil$ vertices from zero containing at least $\epsilon T/2$ such bad vertices is at most $4^{\lceil C_2 T\rceil}(4\eta_0)^{\epsilon T/2}$ by counting paths and subsets. Shorter paths can be extended. Dividing by $\eta_0$ at the other entrances proves (PA9) for the stated events.

For events using also the entrance row, view each entrance from the preceding one as in [Step 2 of (CR2)](critical.md). The mean horizontal jump averaged over the rows is bounded by telescoping and $\mathbb E K_{2T}\leq C T$. For every integer $M\geq1$,
$$
 Q_T E\leq C/M+1/T+\sum_{j=0}^M Q_T(\theta_{(j,1)}^{-1} E).
$$
All the translated events use only rows strictly above zero and have the same product probability. Send $N$ to infinity, then $M$ to infinity, proving (PA9).

**Step 5. Independent tests, proved under (PA3).** We use [Steps 2–5 of the power estimate on a subsequence](../sign/power.md). We spell out why the tests in that proof apply here without its global variance hypothesis. Equation (PA7) gives
$$
 \mathbb E|C_j|\leq\sqrt j\qquad(T\leq j\leq6T)
\tag{PA11}
$$
for all sufficiently large $N$. For both $T$ and $2T$ in [the consecutive-segment estimate (GS3)](../sign/greedy.md), the use of (GS1) is confined to the telescoping sum in its Step 3. The indices there range from the first tested row to at most three times that row parameter. Thus (PA11) gives exactly the needed bound with constant one. The only other use of (PW5) in the disjoint tests is the telescoping sum just after (PW12), also contained in $[T,6T]$. The remaining inputs (PW6)–(PW8) use only ordinary rewards.

More explicitly, choose the fixed parameters $K,L,M$ in Steps 2–4 there. For at least $c_3\log T$ dyadic heights $m\leq T^{1/4}$ satisfying (PW6), take $s=m/K$, $l=m/L$, $h=m-s$, discarding $m<L$. Use $Z_m$ equal to the maximum of $U_i^h$ in the slab $[l,l+h)$ over a deterministic interval of $w_s$ starts centered at the least minimizing displacement $j_l$, divided by $A_m$ and truncated to $[-M,M]$. Equation (PW13) gives
$$
 Q_T Z_m-\mathbb E_P Z_m\geq c_4>0
$$
for every such $m$. Indeed the preceding slab of height $s$ compares its product mean before truncation with $-b_m/A_m+2A_s/A_m$, where $b_m=-\mathbb E U_0^m$. Under $Q_T$ the actual path through the slab gives the lower comparison in (PW12) by (GS3), and its normalized mean has absolute value at most $C h/\sqrt T$ by (PA11). The constants in (PW13) are fixed independently of $T,N$. Choose a subset of $k\geq c_5\log T$ indices separated by factors at least $2L$ as in Step 5 there. The corresponding $Z_m$ use disjoint slabs, so are independent under $P$.

For their centered average $Y=k^{-1}\sum_m(Z_m-\mathbb E_P Z_m)$ we have $|Y|\leq2M$ and $Q_T Y\geq c_4$. Thus the event $E=\{Y\geq c_4/2\}$ has $Q_T E\geq c_4/(4M)$. On the other hand, the exponential moment bound in that Step 5 gives $P(E)\leq\exp(-c_6 k)$ for fixed $c_6>0$, by taking a sufficiently small fixed positive parameter. Since $T\asymp N^{5/3}$, this is at most $N^{-\gamma}$ for some fixed $\gamma>0$ and all large $N$. The event uses only future rows, contradicting (PA9). This excludes (PA3), proving (PA2).

## What remains

Open. This lower bound does not prove linear variance growth or the covariance estimate [05, (B4)](../../results/05-slab/proof.md). A functional limit with finite positive diffusivity still requires additional conclusions.
