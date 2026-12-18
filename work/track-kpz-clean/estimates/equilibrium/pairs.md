# Disorder detected by a pair of incoming edges

Take the model of [B, Section 9](../polymer/energies.md), with independent identically distributed pairs $(R_z,S_z)$ at the sites and recursion
$$
 e^{h_j(t)}=R_{j,t} e^{h_{j-1}(t-1)}+S_{j,t} e^{h_j(t-1)}.
$$
Both entries are bounded above and bounded away from zero. Their dependence within a pair is arbitrary. A slope $d_*$ is exceptional if $R e^{-d_*}+S$ is deterministic. Unless the pair is deterministic there is at most one such slope. Write $b$ for the mean growth rate in the original coordinates and $f$ for its dual shape.

**Theorem, proved conditional on B's horizontal construction and elementary shape proof in Sections 1 and 9.** Suppose the pair is not deterministic. For every $0<\epsilon<1$ and compact slope interval,
$$
 G_d(r)\ge r^{7+\epsilon}
 \quad\text{for all sufficiently small }r>0\text{ uniformly on this interval}.
 \tag{AP1}
$$
On compact sets avoiding exceptional slopes one can replace $7$ by $3$. Thus $f\in C^{1,1/(6+\epsilon)}_{\rm loc}(0,1)$ and near velocities whose slopes are nonexceptional one may take exponent $1/(2+\epsilon)$. At every nonexceptional slope the stationary input from B's construction has
$$
   V(k+1)-V(k)\ge c>0\quad(k\ge1)
 \tag{AP2}
$$
by B's (PB1)–(PB6) with no further shape assumption. The remaining finite experiment in [the two-slope proof](slants.md) can therefore be used at any nonexceptional slope, at time $m^4$ and with no other experimental test than (AS3) or either alternative there. In particular this is a conditional implication to the joint limit. I do not deduce (AS3) here.

**Step 1, proved. A martingale difference test for disorder.** Run a stationary solution pinned at $(0,0)$ independently of future noise. Fix a terminal $Q=([vH],H)$ with $-v\in\partial b(d)$. Write $\pi$ for the Gibbs distribution of paths back to time zero, conditioned on the environment and initial row. The probability of visiting site $z=(j,t)$, $1\le t\le H$, is $\pi_z$. Its backward transition probability to $(j-1,t-1)$ is
$$
 u_z=\frac{R_z\theta_z}{T_z},\quad
 \theta_z=\frac{e^{h_{j-1}(t-1)}}{e^{h_{j-1}(t-1)}+e^{h_j(t-1)}},\quad
 T_z=R_z\theta_z+S_z(1-\theta_z).
$$
Use the adapted score
$$
 L_z=T_z-\mathbb E[T_z\mid\mathcal F_{t-1}],\qquad
 B(\theta)=\operatorname{Var}(R\theta+S(1-\theta)),
$$
where $\mathcal F_{t-1}$ contains the initial row and all layers up to $t-1$. The scores are pairwise orthogonal, by conditional independence within a layer and zero conditional mean. For every deterministic finite set $\mathcal T$ in the indicated layers,
$$
 \sum_{z\in\mathcal T}\mathbb E[\pi_z B(\theta_z)]
   \le C \sqrt{|\mathcal T|}\,
      \|h(Q)-\mathbb E h(Q)\|_2 .
 \tag{AP3}
$$
Indeed condition at $z$ on everything except the pair there. As a function of $T_z$ the terminal height is $\log(A+D T_z)$ for $A,D\ge0$, with $\pi_z=D T_z/(A+D T_z)$. This follows by partitioning according to a visit to $z$. The derivative $D/(A+D s)$ over the whole support is at least $c\pi_z$ uniformly in the actual value of $T_z$, by the two-sided multiplier bounds. If $D=0$ the assertion is immediate. The covariance identity with an independent copy of $T_z$ gives
$$
 \mathbb E[h(Q)L_z]\ge c\,\mathbb E[\pi_z B(\theta_z)].
$$
For precision one can first lower bound the derivative by $D/(A+D s_{\max})$ and then compare that fixed number with all possible visit probabilities. Sum over the set and use Cauchy–Schwarz and orthogonality. This proves (AP3).

**Step 2, proved. Confinement when $G$ is small.** Fix a compact interval, take an exponent $s$ equal to $3$ or $7$, and suppose on a sequence that $G_d(r)\le r^{s+\epsilon}$. Put
$$
 H=\lfloor r^{-s-1-\epsilon/2}\rfloor,\qquad
 b_0=\epsilon/16,\qquad
 L=\lceil r^{-2-b_0}\rceil .
$$
The proof of (AF2) in [the forcing note](forcing.md) applies with $b_J>s+2$ at the last stage. The coarse bound $\sqrt H=O(r^{-(s+1)/2-\epsilon/4})$ is then $o(r^{-1-3b_J/5})$, and $H G_d(r)=O(r^{-1+\epsilon/2})$ as before. All other exponent comparisons in that induction are unchanged. Its ingredients for this pair model are B's spatial and two-axis estimates, order, the exact positive linear recursion on masses and independence of different sites. In particular
$$
 \|h(Q)-\mathbb E h(Q)\|_2=O(r^{-1-3b_0/5})
$$
by (AF2) and the coarse fourth moment on failure.

Use the deterministic moving strip $\mathcal T=\{(j,t):1\le t\le H,\ |j-vt|\le L+C_0\}$, with a fixed margin covering the parents. With failure probability $O_N(r^N)$ at every order the Gibbs mass staying inside radius $L$ through the base is at least $1-O_N(r^N)$. In fact compare to the two stationary solutions of slopes $d\pm a$ with $a=r/(4(J+1))$ and pin shifts $-aL/2$. Estimate (AF2) gives a loss of at least $aL/4$ at the terminal and a gain of at least $aL/4$ on the corresponding side. For a path stopped on first exit the ratio of the central to the tilted probabilities telescopes to at most $e^{-aL/2}$. Sum over such paths and both sides. By (AP3),
$$
 H^{-1}\sum_{z\in\mathcal T}\mathbb E[\pi_z B(\theta_z)]
 \ \le C r^{(s-3)/2+\epsilon/4-11 b_0/10}
 \ =o\big(r^{(s-3)/2}\big).
 \tag{AP4}
$$

**Step 3, proved. Pairs without an exceptional slope.** Use $s=3$. If both components are nonconstant, $B(\theta)>0$ on $[0,1]$. Indeed an interior zero is precisely the condition defining an exceptional slope. The lower bound by compactness, together with confinement, contradicts (AP4). If only $R$ is random then $B(\theta)=(\operatorname{Var}R)\theta^2$ and $u_z\le C\theta_z$. The contact velocities lie in $[\delta,1-\delta]$ for some $\delta>0$ by B's entropy estimate on compact slopes. A confined path takes at least $\delta H/2$ steps of each type since $L=o(H)$. Summing $\pi_z u_z$ over $\mathcal T$ counts in conditional expectation the leftward steps made in the strip, hence its expectation is at least $cH$. Cauchy–Schwarz with the measures $\pi_z$ and $\sum_z\pi_z=H$ over all sites gives a lower bound $cH$ for the left sum of (AP3), again impossible. For only $S$ random use $1-u_z$ and $1-\theta_z$.

**Step 4, proved. An exceptional slope.** Subtract the deterministic plane of slope $d_*$ and growth $\log(R e^{-d_*}+S)$ and relabel $d-d_*$ as $d$. This preserves second differences of $b$ and all path probabilities when the initial row is transformed in the same way. In the new variables $R=P$, $S=1-P$ with $0<\delta_0\le P\le1-\delta_0$ and $\operatorname{Var}P>0$. Write $\mu=\mathbb EP$. Now $B(\theta)=(\operatorname{Var}P)(2\theta-1)^2$.

In these variables for $d$ in any given compact interval
$$
  c_1 d^2\le b(d)+\mu d\le C_1 d^2,\qquad b(0)=0 .
 \tag{AP5}
$$
For the lower bound consider the initial plane. The recursion $\log(Pe^x+(1-P)e^y)$ is convex in the pair of heights. Conditioning on the new pair and using Jensen over the earlier heights gives expected gain at the origin at least $\mathbb E\log(Pe^{-d}+1-P)$ per step. The upper bound by Jensen on the terminal mass is $\log(\mu e^{-d}+1-\mu)$ per step, using independence of the new pair and the past. The plane has limiting speed $b(d)$ by the finite cone comparison with stationarity. Both bounding functions have derivative $-\mu$ at zero and second derivatives bounded above and away from zero on any compact interval containing zero and the desired slopes. This proves (AP5). Convexity and the support inequality back to zero give
$$
 |v-\mu|\ge c_1 |d|.
 \tag{AP6}
$$

On the same environment let $\pi^0$ denote the backward Markov chain starting at $Q$ with transition probabilities $P_z,1-P_z$. Averaging this law gives independent Bernoulli steps of parameter $\mu$, since new layers are independent. For the event $E$ of ending within distance $L$ of the origin at time zero, put $\Delta=|v-\mu|$. Whenever $L+2\le H\Delta/2$, the elementary exponential bound for that binomial gives
$$
 \mathbb E\pi^0(E)\le 2 e^{-c H\Delta^2}.
$$
For example minimize the exponential Markov bound using $\mathbb E e^{\lambda(\zeta-\mu)}\le e^{\lambda^2/8}$ for a Bernoulli variable $\zeta$, which follows by the upper bound $1/4$ on the second log derivative. If $H\Delta^2\to\infty$, Markov's inequality and Step 2 show simultaneously with probability tending to one that $\pi^0(E)\le e^{-cH\Delta^2/2}$ and $\pi(E)\ge 1/2$.

Use relative entropy between these two quenched path laws. Summing over $E$ and its complement by Jensen gives
$$
 \mathcal H(\pi\mid\pi^0)\ge
      \pi(E)\log(1/\pi^0(E))-\log 2.
$$
On the other hand the chain rule using the backward probabilities, followed by $\log x\le x-1$, gives
$$
 \begin{aligned}
 \mathcal H(\pi\mid\pi^0)
 &=\sum_z\pi_z
    \left[u_z\log\frac{u_z}{P_z}+
      (1-u_z)\log\frac{1-u_z}{1-P_z}\right] \\
 &\le\sum_z\pi_z\frac{(u_z-P_z)^2}{P_z(1-P_z)}
 \le C\sum_z\pi_z B(\theta_z).
 \end{aligned}
$$
The last inequality uses $u_z-P_z=P_z(1-P_z)(2\theta_z-1)/T_z$. The sum is over all sites at times $1,\ldots,H$. By confinement the expected contribution from the exterior of $\mathcal T$ is $O_N(H r^N)$ for every $N$. Therefore
$$
 H^{-1}\sum_{z\in\mathcal T}\mathbb E[\pi_z B(\theta_z)]
       \ge c'\Delta^2-O_N(r^N).
 \tag{AP7}
$$
For compact slopes away from zero use $s=3$. Then $\Delta$ is bounded below and (AP7) contradicts (AP4).

For a general compact interval use $s=7$. Choose $\gamma>0$ so small that $C_1\gamma^2<c_1/2$. For $|d|\le\gamma r$ the bounds (AP5) give
$$
 G_d(r)\ge c_1(d^2+r^2)-C_1 d^2\ge c_1r^2/2.
$$
Outside this case $\Delta\ge c_1\gamma r$, $L+2\le H\Delta/2$ for large $H$, and $H\Delta^2\to\infty$. The bound (AP7) exceeds a positive multiple of $r^2$, contradicting (AP4). This proves (AP1).

**Step 5, proved. Shape and variance.** Apply the midpoint support inequality at the end of [the forcing note](forcing.md) with the indicated powers to obtain the two shape statements. At a nonexceptional slope (PB26) of B holds since the centered multipliers sum to $e^{-b(d)}(R e^{-d}+S)$, which is nonconstant. B lines 73–138 and 535–537 now give (AP2). For clarity a deterministic pair is excluded throughout, and (AP2) is not asserted at the exceptional slope where a stationary deterministic plane exists.

**Limits of the conclusion.** The entropy argument proves a lower disorder estimate on a confined family even for perfectly negatively correlated incoming pairs. It uses a stationary input and local adapted scores. No sign of the derivative with respect to a common ordered perturbation of the pair is needed. This does not verify the interval and reverse-path estimates left open in B line 553.


## The bulk disorder bound with free endpoints

**Corollary, proved conditional on confinement.** In B's bounded pair model at a fixed nonexceptional slope $d$, use either a plane initial row and a fixed terminal, or an initial point and a sum over terminals at time $H$ with prices $-dj$ at station $j$. Let $V$ be the terminal log sum and $\pi$ its quenched path law. Suppose a deterministic tube $\mathcal T$ of at most $C H W$ sites in the positive time layers contains the entire path with mean Gibbs probability at least $1-\delta$. For $\delta>0$ sufficiently small depending on the pair law and slope, and large $H$,
$$
  H\le C' W\operatorname{Var} V .
 \tag{AP8}
$$
In particular an upper variance estimate $C A^2$ gives the bulk inequality from B line 69. This statement does not establish confinement or reverse spatial estimates.

**Proof.** The one-coordinate calculation in (AP3) applies to either orientation. Use zero mass away from the initial point in the second experiment. Where both parental masses vanish the visit probability is zero and one can set $\theta_z=1/2$. The displacements divided by $H$ of the sampled paths concentrate near the compact contact set of $d$ in mean Gibbs probability. Indeed the limiting gap away from any neighborhood is strictly positive by compactness, the deterministic mean at every rational displacement is bounded above by the shape by superadditive repetition, and a rounded trial near a fixed interior contact has limiting mean equal to the corresponding shape by B's shape limit. Layer concentration and a union over the $H+1$ possible displacements give the claim in both orientations. The posterior mean count of each type of step is therefore bounded below by $c H$, and the argument of Step 3 applies to the restricted tube if $\delta$ is small.

When an exceptional slope exists, use the normalization of Step 4. All contact velocities of the chosen slope are separated from $\mu$ by a fixed positive amount by (AP6). Let $E$ be the event of a displacement with speed at least half that distance away from $\mu$. With probability tending to one the posterior gives it probability at least $1/2$. For each possible terminal the backward prior chain of Step 4 gives $E$ probability at most $e^{-cH}$ with probability tending to one simultaneously. Indeed its annealed law is binomial for each prescribed terminal, so exponential Markov and a union over at most $H+1$ terminals suffice. For the free-terminal case let the prior choose its terminal with the same conditional probabilities as the posterior, then take those backward transitions. The uniform bound still holds, and the entropy contribution of the terminal choice is zero. Thus Step 4 gives $\sum_z\mathbb E[\pi_z B(\theta_z)]\ge c'H$ on all sites. Removing the exterior of the tube costs at most $\|B\|_\infty\delta H$. Apply (AP3) to the remaining sum and square. This proves (AP8).

