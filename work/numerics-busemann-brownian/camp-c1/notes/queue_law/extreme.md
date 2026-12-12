# No uniform mixing from the past of a bounded-service queue fixed point

Consider a stationary ergodic sequence $A=(A_i)_{i\in\mathbb Z}$ of nonnegative gaps. Let independent i.i.d. services $W_i$ have one of these two laws.

* Each service is uniform on $[0,1]$.
* Each service has bounded nonnegative integer support with positive masses at zero and one. In this case suppose the gaps are integers as well.

Let $M$ be the maximum of the service support, $\mu=\mathbb E W_0$ and $\mu<\mathbb E A_0<\infty$. Use the stationary queue
$$
 J_i=W_i+(J_{i-1}-A_i)^+,\qquad
 D_i=W_i+(A_i-J_{i-1})^+.
 \tag{QE1}
$$
Here $J_i$ is the sojourn, computed from the past as in [(QH1)](horizontal.md). Assume $D$ has the same law as $A$.

**Theorem 5. Author proof, unreviewed.** For every fixed integer $k\geq1$ and every finite $u>0$,
$$
 \operatorname*{ess\,sup}\;
 \mathbb P\left(\min_{1\leq i\leq k}A_i>u\,\middle|\, A_{\leq0}\right)=1.
 \tag{QE2}
$$
The same holds for the uniform Busemann row at the direction of [01, Corollary 2](../../results/01-moments/proof.md), in the order $A_i=B((-i,0),(1-i,0))$.

The statement concerns rare conditioning events. It excludes bounded prediction estimates uniform in the past and a finite-dimensional space for the one-step conditional laws. No averaged prediction estimate or failure of a Brownian limit follows.

## 1. Positive probability of a large gap followed by very little total output

For every $B>0$, $m\geq1$ and $\epsilon>0$,
$$
 \mathbb P\left(A_{-m}\geq B,\;\sum_{i=-m+1}^0 A_i\leq\epsilon\right)>0 .
 \tag{QE3}
$$
In the integer case this holds also for $\epsilon=0$.

First one can make the total on $1,\ldots,m$ as small as desired. Start with a stationary row and perform $R$ fresh queue updates. Each has the fixed gap law. Set $H_0(0)=0$, $H_0(i)=\sum_{l=1}^i A_l$, and obtain each new row of heights by adding at each site its sojourn from the update. By (QE1),
$$
 H_r(0)\geq H_{r-1}(0)+W_{r,0},\qquad
 H_r(i)=\max(H_r(i-1),H_{r-1}(i))+W_{r,i}\quad(1\leq i\leq m).
$$
Take $R$ so that $\mathbb P(H_0(m)\leq R/2)>0$. Independently force $W_{r,0}\geq1/2$ and all $W_{r,i}\leq\eta$ on $1\leq i\leq m$ for each update. For $\eta>0$ this has positive probability, also for $\eta=0$ on integer services. Then $H_R(0)\geq H_0(m)$ and the recursion gives $H_R(m)\leq H_R(0)+(R+m)\eta$ by following a maximizing path to the initial row or column.

Now at another fresh update, conditional on the whole input, there is positive probability of $J_{-1}\leq1/4$. Indeed in the supremum in [(QH1)](horizontal.md) the partial sums eventually stay nonpositive almost surely by the negative drift. Conditional on almost every input there is some finite $N$ for which this holds for all indices beyond $N$ with positive probability. Restrict the first $N$ services in that sum and $W_{-1}$ to be at most $1/(4(N+1))$. This preserves positive probability since the restrictions can be imposed by lowering those independent services, with each restricted marginal absolutely continuous with respect to the original law. The shorter sums and the initial service then give the claimed bound. Independently force $W_0\geq3/4$. Thus $D_0\geq A_0+1/2$. Also $D_i\leq A_i+W_i$ for $1\leq i\leq m$. Repeat finitely many times, each time forcing all those $m$ services sufficiently small to stay within the chosen total tolerance. In the integer case force them to be zero. Starting with at most half the tolerance from the first construction and translating gives (QE3).

## 2. Conditioning a total by moving a service

Let $r_1,\ldots,r_m$ be any deterministic nonnegative nondecreasing profile, integer valued in the integer case. Let $V_i$ be fresh independent services, and set
$$
 B_0=0,\qquad B_i=\max(B_{i-1},r_i)+V_i.
$$
Fix $J\geq0$ and $0\leq C_1\leq\cdots\leq C_m\leq\epsilon$ with $J+\epsilon\leq L$. In the integer case take integer $J$ and $\epsilon=0$. Let $G$ be the event that $B_i\leq J+C_i$ for all $i$. For the uniform law take $0<\eta\leq1$ and $\epsilon\leq\eta/2$. In the integer case take $\eta=1$. There is a finite constant $c$ depending only on the service law such that when $m>l+2L+1$ and $1\leq l<m$,
$$
 \mathbb P\left(G,\;
   \left\{J+C_m-B_m\geq\eta\right\}
   \quad\mathrm{or}\quad
   \left\{\max_{m-l<i\leq m}(B_i-B_{i-1})\geq\eta\right\}\right)
 \leq
 \frac{c L(l+1)}{\eta(m-l-2L)}\mathbb P(G).
 \tag{QE4}
$$

**Proof of (QE4).** Put $s=\eta/2$ for uniforms and $s=1$ for integers. Call an index eligible if $V_i\leq1-s$ for uniforms or $V_i=0$ for integers. Since $\sum_i V_i\leq B_m\leq L$ on $G$, at most $2L$ indices are ineligible. On the part of $G$ with $J+C_m-B_m\geq\eta$, we have $B_m\leq J-s$. At any eligible index increase $V_i$ by $s$. Every $B_j$ increases by at most $s$ by the recursion, so the image still belongs to $G$.

For a jump $B_k-B_{k-1}\geq\eta$ with $k>m-l$ we have $B_{k-1}\leq J-s$. If $V_k\geq s$ in the uniform case, transfer $s$ from $V_k$ to any earlier eligible $V_i$. In the integer case when $V_k\geq1$, exchange $V_k$ with an earlier zero $V_i$. In that exchange the increase before $k$ is at most $V_k$, and the stronger inequality $B_{k-1}\leq J-V_k$ holds since $C_m=0$. In either case the constraints before $k$ still hold. At $k$ the lost service compensates for the increase in the previous height, so the heights from then on do not increase. Finally if $V_k<s$, the idle part of that jump is at least $s$ in both cases. Increase an earlier eligible $V_i$ by $s$. The change is absorbed at $k$ and the image is again in $G$.

For each of these operations and fixed $k$ when used, there are at least $m-l-2L$ choices of $i$. For each specified $i$ the map is injective, with density ratio one for translations of uniforms and for exchanges of two integer services. For an integer insertion the image mass is the original mass multiplied by $\mathbb P(V=1)/\mathbb P(V=0)>0$. At an image there are at most $L/s$ possible indices $i$, since the new $V_i$ is at least $s$. Integrating the resulting multiplicity bound in each case and summing over $k$ proves (QE4).

## 3. A step up through the rows given the output past

Consider two successive queue updates $U\to A\to D$ with independent fresh services $V,W$ in the two rows. All three gap processes have the fixed point law. Use a block $1,\ldots,m$, with the index to be translated later. Set $J=J_0$ in the second update and let $C_i$ be the corresponding sums of the observed output gaps $D_1,\ldots,D_i$. Write $B_i=\sum_{j=1}^i A_j$. The bound (QE4) controls the last $l$ input gaps and the terminal sojourn $J_m=J+C_m-B_m$, even conditional on the observed output past through $m$, on the relevant parameter range.

Here is the precise conditional argument. First condition on all of $U$, and on $V,W$ up to time zero. This fixes $J$, the prior outputs and the first queue's initial sojourn $J_0^V$. The law of $B$ is produced by the recursion in Step 2 with
$$
 r_i=\left(\sum_{j=1}^i U_j-J_0^V\right)^+
$$
and fresh $V_1,\ldots,V_m$. Given these $V$ values, the likelihood for an output word $d$ with partial sums $C_i$ and $C_m\leq\epsilon\leq1$ in the uniform case is exactly $\mathbf1_G$ with respect to Lebesgue measure on $d_1,\ldots,d_m\geq0$. Indeed the idle part at site $i$ is $(B_i-J-C_{i-1})^+$ with $C_0=0$. The required independent uniform service $d_i-(B_i-J-C_{i-1})^+$ lies in $[0,1]$ exactly when $B_i\leq J+C_i$. Successive conditional densities multiply. For integer services and zero output total the likelihood is $\mathbb P(W=0)^m\mathbf1_G$.

Apply (QE4) with these fixed data and output values. When the likelihood vanishes the joint bound still holds. Integrating gives the conditional bound on the exceptional event in (QE4) given the output past through $m$, whenever the observed word and past guarantee $J+\epsilon\leq L$. Explicitly one can first multiply both sides by any nonnegative test of the prior outputs and of $d$ on that observed range, then integrate over $d$ and over the conditioning data. Thus no lower bound for the probability of the observed word is needed.

## 4. Many consecutive small terminal sojourns

Fix a positive integer $R$, a tolerance $0<\delta<\mu$ with $\delta\leq1$, and $0<\gamma<1$. In the integer case we will obtain terminal sojourns equal to zero. Use $R+1$ fresh updates of a stationary input, numbering rows backwards so row $s+1$ feeds row $s$. Write $A^{(s)}$ for gaps in row $s$ and $J^{(s)}$ for the sojourns in the update into that row. In every step from row $s$ to row $s+1$ for $0\leq s<R$, Step 3 is available since one additional input row was included.

Choose integers $m_0>\cdots>m_R=1$ and tolerances $\epsilon_s$ as follows. Set $L=(R+3)(M+1)$. For uniforms start with $\epsilon_R=\delta$, then take $\eta_s=\epsilon_{s+1}/m_{s+1}$ and $\epsilon_s=\eta_s/2$ moving from $s=R-1$ down to zero. For integers use $\epsilon_s=0$ and $\eta_s=1$ throughout. At each step choose $m_s$ so large that (QE4) with $(m,l,\eta)=(m_s,m_{s+1},\eta_s)$ has coefficient at most $\gamma/R$.

In the observed row zero use the event
$$
 E=\left\{A^{(0)}_{-m_0}\geq (R+1)M+1,\;
  \sum_{i=-m_0+1}^0 A^{(0)}_i\leq\epsilon_0\right\}.
$$
It has positive probability by Step 1. For every $s\leq R$ the gap at $-m_0$ in row $s$ is at least $(R+1-s)M+1$, since an output gap never exceeds the input gap plus $M$. Such an output requires positive idle and gives a sojourn at most $M$ at that site. By the identity input sum equals output sum plus initial sojourn minus final sojourn, the total after that site through zero in row $s$ is at most $s M+\epsilon_0$. Therefore the initial sojourn just before the final $m_s$ sites of row $s$ is at most $(s+1)M+\epsilon_0$ by (QE1). This bound follows from the observed row $s$ on its indicated range.

If the total over the final $m_s$ sites is also at most $\epsilon_s$, Step 3 applies. Except with conditional probability at most $\gamma/R$, the terminal $J^{(s)}_0$ is at most $\delta$ and the final $m_{s+1}$ gaps of the input row $s+1$ have total at most $\epsilon_{s+1}$. In the integer case the sojourn and this last total are zero. This conditional estimate remains valid with the past of row $s$ and all lower fresh services through customer zero revealed. Those lower services are independent of the upper construction, and all earlier tests in the induction are measurable from these revealed data. Consequently
$$
 \mathbb P\left(\max_{0\leq s<R} J_0^{(s)}>\delta\,\middle|\,A_{\leq0}^{(0)}\right)\leq\gamma
 \quad\text{almost surely on }E .
 \tag{QE5}
$$
For integer services this argument allows replacing $\delta$ in (QE5) by zero.

## 5. Future gaps with small initial sojourns

The fresh services $W_{s,i}$ at $0\leq s<R$, $i\geq1$ are independent of all the row pasts and terminal sojourns used in (QE5). Each output gap in (QE1) is nondecreasing in every input gap up to that index and nonincreasing in the initial sojourn. Indeed increasing the input gaps decreases the successive sojourns by the recursion. Thus when (QE5)'s small-sojourn event holds, the future gaps in row zero dominate, coordinate by coordinate, the output from $R$ updates of a zero input with initial sojourn $\delta$ in each update, using the same fresh services.

For completeness, for each fixed $k$ all of the first $k$ gaps of this lower process tend to infinity in probability as $R\to\infty$. Label its independent service rows in forward order by $r=1,2,\ldots$. Use heights $H_0(i)=0$, $H_r(0)=r\delta$ and
$$
 H_r(i)=\max(H_r(i-1),H_{r-1}(i))+W_{r,i},\qquad 1\leq i\leq k.
$$
Let $S_i(r)=\sum_{t=1}^r W_{t,i}$. The first column has $0\leq H_r(1)-S_1(r)\leq\sup_{t\geq1}(t\delta-S_1(t-1))^+$, finite almost surely by $\delta<\mu$. For $i\geq2$ and $r\geq1$ the recursion gives
$$
 H_r(i)=S_i(r)+\max_{1\leq t\leq r}\{H_t(i-1)-S_i(t-1)\}.
$$
The omitted initial alternative zero is dominated by the term $t=1$. Replacing $S_i(t-1)$ by $S_i(t)$ costs at most $M$, and allowing $t=0$ in this replaced maximum costs at most $M$. By the independent invariance principle and continuity of the running maximum under uniform convergence to continuous functions,
$$
 \left(\frac{H_{\lfloor Rt\rfloor}(i)-\mu\lfloor Rt\rfloor}{\sqrt R}\right)_{1\leq i\leq k}
 \ \Longrightarrow\ (L_i(t))_{1\leq i\leq k},
 \qquad
 L_1=Z_1,\quad L_i(t)=Z_i(t)+\max_{0\leq v\leq t}(L_{i-1}(v)-Z_i(v)).
$$
Here $Z_i$ are independent Brownian motions of variance coefficient $\operatorname{Var}(W)>0$.

For $i\geq2$ we have $L_i(1)>L_{i-1}(1)$ almost surely. Inductively $L_{i-1}(v)-Z_{i-1}(v)$ is constant near one from the left, trivially for $i=2$ and thereafter because the preceding strict inequality places the running maximum away from the right endpoint. The reversed increments of $Z_{i-1}-Z_i$ take positive values arbitrarily near one almost surely by the Brownian reflection principle. Thus $L_{i-1}(v)-Z_i(v)$ is strictly larger than its terminal value somewhere before one. This proves the strict inequality by induction. Hence the gaps $H_R(i)-H_R(i-1)$ for $i\geq2$ exceed any fixed $u$ with probability tending to one. The first gap divided by $R$ converges to $\mu-\delta>0$ by the first-column formula.

Given $u,k$ and any desired error, first take $R$ large enough for the lower process and then take $\gamma$ small in Step 4. On the positive-probability event $E$ the conditional probability in (QE2) exceeds one minus that error by the comparison and (QE5). This proves (QE2).

## 6. Consequences and scope

In the uniform Busemann case the orientation $A_i=B((-i,0),(1-i,0))$ gives (QE1) by [(I5) and (I7) of 06](../../results/06-idle/proof.md). The next row uses fresh independent services by the point-to-point limit representation, and the mean is strictly greater than $1/2$ there. The [author check of 06](../../checks/whole-proof-06.md) and [author check of 01–04](../../checks/whole-proofs-01-04.md) specify the scope of these inputs. Thus the theorem applies with $t_*$ of [01, (M2)](../../results/01-moments/proof.md).

In the queue orientation put $\mathcal F=\sigma(A_i:i\leq0)$ and $\mathcal G_n=\sigma(A_i:i\geq n)$. For every $n\geq1$ the coefficient
$$
 \phi(n)=\sup_{E\in\mathcal F,\,\mathbb P(E)>0,\,F\in\mathcal G_n}
 |\mathbb P(F\mid E)-\mathbb P(F)|
$$
equals one by taking $F=\{A_n>u\}$ and sending $u$ to infinity. The corresponding ratio $\mathbb P(F\mid E)/\mathbb P(F)$ is unbounded, also giving the same ratio obstruction with the two events interchanged. This proof does not assert the reverse orientation for $\phi(n)$.

For any fixed $n$ the predictor $\mathbb E[A_n\mid\mathcal F]$ is essentially unbounded. Also the conditional probability measures for the next gap cannot lie almost surely in any fixed finite-dimensional linear space of finite signed measures. A bounded set in such a space is relatively compact in total variation. A finite net of probability measures would make all their tails uniformly small, contrary to (QE2).

The low-output events used above may have very small probabilities. No $L^2$ predictor lower bound on a growing scale, no contradiction to an averaged mixing estimate, and no conclusion about a Brownian limit is claimed.
