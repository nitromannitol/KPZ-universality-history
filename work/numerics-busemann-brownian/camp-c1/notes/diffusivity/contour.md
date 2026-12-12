# A stationary contour with uniform holding times

Use the selected model of [01, Corollary 2](../../results/01-moments/proof.md), i.i.d. uniform weights on $[0,1]$, $t=t_*$, $\xi=(t,1-t)$ and $B$ the point-to-point limit. Write $H_z=B(0,z)$ and $\mu_i=\mathbb E B(0,e_i)$. The definition and future measurability of the limits use the sources in that corollary, in particular [GRS, Theorem 3.1](../../sources/1510.00859v2.pdf) and [JRS, Theorem 2.1, version 1](../../sources/2611.33433v1.pdf). All proofs here are at author level.

Put
$$
 M=\mu_1+\mu_2,\qquad \rho=\frac{\mu_1}{M},\qquad z_{r,k}=(r+k,k),\qquad
 K_r(c)=\max\{k\in\mathbb Z:H_{z_{r,k}}\le c\}.
$$
In this note $\rho$ denotes a density, different from the speed in [03](../../results/03-exits/proof.md). For fixed $r$, the heights increase strictly to infinity and decrease to minus infinity at the two ends almost surely. This follows by additivity, positive increments and the ergodic theorem for the diagonal shift on the product field, or by the axis estimates (L1) in [09](../../results/09-labels/proof.md). Thus $K_r(c)$ is defined simultaneously for all $r,c$. A stationary time origin is given by the probability law
$$
 Q(d\omega\,d\tau)=M^{-1}\mathbb P(d\omega)\,
       \mathbf1_{\{0\le\tau<H_{(1,1)}\}}\,d\tau. \tag{C1}
$$
Define
$$
 \eta_r(b)=K_r(\tau-b)-K_{r+1}(\tau-b),\qquad
 Z_n=\sum_{r=0}^{n-1}(\eta_r(0)-\rho)=-K_n(\tau)-\rho n.
$$
Here $K_0(\tau)=0$ under (C1). The transfer to horizontal sums is in [transfer.md](transfer.md).

**Proposition 1. Proved.** Under $Q$ the process $\eta$ is stationary under integer translations of the index and real translations of time. It has values in $\{0,1\}$, with mean $\rho$. An active pair $01$ at indices $r-1,r$ changes to $10$ after a fresh uniform waiting time starting when it becomes active. Fresh waiting times are independent of the past at activation. Given the completed events of the past at a fixed deterministic time, residual times of all active pairs are independent uniforms on $[0,1-a]$, where $a$ denotes the age of the individual pair. We take the state just before a jump at its exact time. Equivalently, reflection of the index gives exclusion jumps to the right with new uniform delays.

**Proof.** Since $z_{r,k}\le z_{r+1,k}\le z_{r,k+1}$ in coordinate order, $0\le K_r(c)-K_{r+1}(c)\le1$. For an index shift $u$ and a time shift $b$ set $R=K_u(\tau-b)$, $z=z_{u,R}$, and map
$$
 (\omega,\tau)\longmapsto(\theta_z\omega,\tau')\quad\text{with}\quad
 \tau'=\tau-b-H_z,
$$
where $\theta_z$ brings $z$ to zero. The new variables have law $Q$. To check this, partition an integral according to the integer $R$, translate the field for each fixed value, and use $H'_y=H_{z+y}-H_z$. The choice $R=K_u(\tau-b)$ becomes $0\le\tau'<H'_{(1,1)}$, and the old condition in (C1) becomes $K'_{-u}(\tau'+b)=-R$. The sum over $R$ removes this last indicator. The new process satisfies $K'_j(\tau'-v)=K_{u+j}(\tau-b-v)-R$, giving stationarity. Testing $K_n(\tau)$ at the two integers nearest $(-\rho\pm\epsilon)n$ and applying (L1) of 09 to the two axis pieces of $H$ gives $K_n(\tau)/n\to-\rho$ almost surely by summability, first under the weight law and then under (C1). Bounded convergence gives the mean.

For each vertex $x$ the jump time and the activation time are
$$
 T_x=\tau-H_x,\qquad
 A_x=\max(T_{x+e_1},T_{x+e_2}),\qquad T_x=A_x+\omega_x. \tag{C2}
$$
The recursion is recovery. Distinct vertices have distinct heights almost surely. This is immediate for comparable vertices, and for incomparable vertices their difference contains the two independent initial weights with opposite signs after conditioning on the other weights, by the point-to-point limit. Jump times are almost surely nonzero by (C1). At time zero the active event $A_x<0<T_x$ at $x=z_{r,k}$ is equivalent to $k=K_r(\tau)$ and $(\eta_{r-1}(0),\eta_r(0))=(0,1)$. Indeed the two successors have indices $(r+1,k),(r-1,k+1)$, and the stated inequalities put $K_{r+1}=k-1$, $K_{r-1}=k$. As $T_x$ is passed $K_r$ drops by one, producing the swap. The same description holds at all times by (C2).

We give the conditional law since the change of measure in (C1) depends on the weights. Use $b=\tau-H_{(1,1)}<0$ as the integration variable in (C1), so that $T_x=b+B(x,(1,1))$. The only remaining restriction is $T_0\ge0$. Call $x$ completed if $T_x<0$. Condition on $b$, on the set of completed vertices and their times, and on all weights off a finite deterministic set $D$ of uncompleted vertices. More precisely, prove the following assertion on the event that every vertex of a fixed finite $D$ is uncompleted. Each $x\in D$ with both successors completed has fresh weight uniform on $[-A_x,1]$. Each other $x\in D$ has weight uniform on $[0,1]$, independently over $D$.

To verify the assertion, fix an admissible realization and vary the weights of $D$. Outside its coordinatewise downward closure the times are unchanged for almost every replacement, by the future-quadrant formula for the differences $B(y,(1,1))$. Indeed $D$ cannot meet the future quadrant of $(1,1)$ since that vertex is completed. The downward closure consists entirely of uncompleted vertices in the original realization. For $x\in D$ with both successors outside that closure and completed, precisely the constraint $\omega_x\ge-A_x$ is needed. For any remaining $x\in D$, one of the successors is uncompleted and remains so provided all strictly larger members of $D$ stay uncompleted. Induct in decreasing coordinate order through $D$, using monotonicity also at the intermediate vertices of the downward closure. This proves that the set of replacements preserving the observed data is exactly the product of the stated intervals, up to null sets. In particular $T_0\ge0$ is preserved. Lebesgue measure in $b$ times the product law therefore gives the asserted conditional law by Fubini. The almost sure statements for different weights at fixed other coordinates follow by the same Fubini argument. Conditioning on the outside weights can now be removed for these conditional laws.

The statement for any finite selection based on the completed data follows by partitioning according to its indices. In particular all as yet unactivated service times can be drawn independently of the completed data and active residuals. Starting at a deterministic time, reveal the next fresh service times only as needed upon activation. For finite time and a finite set of spatial locations the construction does not require a decision from infinity. For each fixed site and integer $l$, the probability under $\mathbb P$ of a directed segment of $l$ service times from that site summing to at most $b_0>0$ is at most $2^l b_0^l/l!$. Sum over $l$ and apply absolute continuity of the weight marginal in (C1) to exclude an infinite chain of such dependencies in bounded time, simultaneously for all sites and integer upper bounds $b_0$. There are only finitely many crossings at a given index in bounded time by the divergence of the heights. The conditional law and the recursion prove the assertion about new delays.

## Active times and pair correlations

Call $r$ active when $(\eta_{r-1}(0),\eta_r(0))=(0,1)$. On this event let $R_r$ be the residual waiting time.

**Proposition 2. Proved.** For $0\le v\le1$,
$$
 Q(r\text{ active}, R_r>v)=\frac{(1-v)^2}{2M},\qquad
 \operatorname{Cov}_Q(\eta_0(0),\eta_1(0))=\rho(1-\rho)-\frac1{2M}<0. \tag{C3}
$$
There are $c,C,\epsilon_0>0$ such that for $0<\epsilon\le\epsilon_0$,
$$
 c\epsilon^3\le Q(-1,1\text{ both active},\
           R_{-1},R_1>1-\epsilon)\le C\epsilon^3. \tag{C4}
$$
Thus even at distinct, disjoint active bonds the residual times do not have a product law given that both are active.

**Proof of the identities and (C4).** At bond zero the only possible active site is the origin, with $T_0=\tau$ and $A_0=\tau-\omega_0$. Also $H_{(1,1)}\ge\omega_0$. Integrating $\mathbf1_{\{v<\tau<\omega_0\}}$ in (C1) gives the first identity of (C3). The expression for the covariance follows by counting the pair $01$ and using the common mean.

The upper bound in (C4) follows by conditioning on completed events. Each active residual has conditional probability at most $\epsilon$ of exceeding $1-\epsilon$ by the uniform law on $[0,1-a]$. Conditional independence allows this factor on one of the two events and then (C3) applies to the other.

For the lower bound put
$$
 E=\{H_{(-1,1)}>0,\ H_{(1,-1)}>0\}.
$$
This event has positive $\mathbb P$-probability. Indeed $D_i=B((i,-i),(i+1,-1-i))$ has both signs with positive probability, since recovery gives $\mathbb E D_i^+=\mu_1-1/2>0$ and $\mathbb E D_i^-=\mu_2-1/2>0$. Strictness of the mean inequalities follows from the supporting line inequalities at the two axes in [01, Step 1](../../results/01-moments/proof.md). A stationary ergodic sign sequence with both signs and no ties has positive probability of a negative sign followed by a positive sign, precisely $E$ at indices $-1,0$.

Look at time $\epsilon/4$ instead of zero. On $E$, if $0\le\tau<\epsilon/4$ then the jump at the origin activates both $-e_1,-e_2$ at time $\tau$, by (C2). Their two independent weights are independent of $E$ and of $H_{(1,1)}$ by future measurability. If both exceed $1-\epsilon/2$ the two required events at time $\epsilon/4$ hold. Integrate over $0\le\tau<\epsilon/4$ on $E\cap\{H_{(1,1)}\ge\epsilon/4\}$ in (C1). The probability of this intersection under $\mathbb P$ stays bounded below by a positive constant for small $\epsilon$. This proves (C4) by time stationarity. Conditional on both bonds being active, each individual upper tail is $O(\epsilon^2)$ by (C3), so the joint lower bound rules out independence.

## Strict comparison with exponential weights

**Lemma. Proved.** At every fixed $0<t<1$, the uniform shape satisfies
$$
 f(t)<\frac12+\sqrt{t(1-t)}. \tag{C5}
$$
This implies the strict sign in (C3).

**Proof.** Let $U$ be uniform on $[0,1]$ and $Y$ exponential of mean $1/2$. The difference of expected positive parts above a threshold $d$ is
$$
 \Delta(d)=\mathbb E(Y-d)^+-\mathbb E(U-d)^+
 =\tfrac12\{e^{-2d}-(1-d)_+^2\}>0\qquad(d>0).
$$
It equals zero for $d\le0$. Use the mixture law $(1-\theta)\mathcal L(U)+\theta\mathcal L(Y)$ independently at each vertex of the rectangle to $z=(j,n-j)$, $j=\lfloor nt\rfloor$. Let $L_\theta$ be the last-passage value to $z$ omitting $z$. For each nonterminal site $x$, hold all other weights fixed and write the maximum as $\max\{a_x+\omega_x,b_x\}$ according as the path visits $x$ or avoids it. If no avoiding path exists put $b_x=-\infty$, and take $\Delta(-\infty)=0$. The expectation is a polynomial in $\theta$ and
$$
 \frac{d}{d\theta}\mathbb E L_\theta
 =\sum_x\mathbb E_\theta\Delta(b_x-a_x).
$$

Uniformly for $0\le\theta\le1$, the maximizing path has at least $\alpha n$ turns with probability tending to one for some $\alpha=\alpha(t)>0$. To see this, concatenate $\min(j,n-j)$ two-step paths across successive unit squares along the diagonal, always taking the larger of the two available intermediate weights, then take straight steps to $z$. Its mean reward exceeds $n/2$ by at least $c_t n$ for large $n$, since half of the mean absolute difference of two independent mixture weights is continuous and strictly positive on the compact parameter interval. Its variance is $O(n)$ by independence of the site sets. By Chebyshev its reward exceeds $(1/2+c_t/2)n$ with probability tending uniformly to one. Every prescribed path has exponentially small probability of exceeding this last threshold by the exponential moment bound uniform over $\theta$ near zero argument. There are at most $2\sum_{l\le\alpha n}\binom{n-1}l$ paths with at most $\alpha n$ turns, of exponential rate tending to zero with $\alpha$. The union bound proves the assertion.

At each turn of a fixed path consider the weight on that path and the alternative weight obtained by interchanging its two steps there. Their sites are distinct, and all such pairs at different turns are independent since they occur on distinct levels. For $\delta>0$ small and $C$ large, the probability that the alternative weight is below $\delta$ or the original one exceeds $C$ is at most an arbitrarily small $p>0$ uniformly in $\theta$. The probability that any path has at least $\alpha n/2$ such bad turns is at most $2^n 2^n p^{\alpha n/2}$, exponentially small on choosing $p$ sufficiently small. Consequently, with probability tending uniformly to one at least $\alpha n/2$ turns of the maximizing path have $b_x-a_x\in[\delta,C]$. Indeed the alternative path gives $b_x\ge a_x+\omega_{\rm alt}$, while optimality gives $b_x\le a_x+\omega_x$. The minimum of $\Delta$ on this compact interval is positive. Thus the expectation derivative is at least $c'_t n$ for large $n$. Integrate from 0 to 1, divide by $n$ and pass to the shape limits, using the exponential formula [GRS, (3.8)](../../sources/1510.00859v2.pdf) and the shape convergence in mean as in [01, Step 2](../../results/01-moments/proof.md). This proves (C5).

Finally put $x=\mu_1-1/2$ and $y=\mu_2-1/2$. At the selected direction, $x,y>0$ and $2\sqrt{t(1-t)xy}\le t x+(1-t)y=f(t)-1/2<\sqrt{t(1-t)}$. Hence $xy<1/4$, equivalently $2\mu_1\mu_2<M$. Substituting in (C3) gives the strict sign.
