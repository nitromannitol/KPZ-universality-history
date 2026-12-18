# A smaller error when a local rule has zero second derivative at one input

Let $q>2$, $a\in[a_0,a_1]$, $p_*\in[p_0,1-p_0]$, with $0<a_0\leq a_1<\infty$ and $0<p_0\leq 1/2$. Define
$$
 U(x,y)=x+u(y-x),\qquad
 u(r)=\sup_{0\leq p\leq1}\{pr-a|p-p_*|^{q/(q-1)}\}.
$$
At each integer time and site use the two inputs from $i-1,i$ in the preceding row and add an independent identically distributed reward $\xi_{i,t}$ after the update. The parameters $a,p_*$ may be different for every site and time and independent of all the rewards. Assume for $0<\theta\leq1$ and $0<s\leq1$
$$
 \sup_z\mathbb P(|\xi-z|\leq s)\leq C s^\theta.
 \tag{SP1}
$$

**Proposition S, proved.** For every fixed list of two or three profiles independent of future rewards and parameters, the supremum error of evolving their maximum in the box of Section 1 of [the scale draft](../../manuscript/scale/scale.tex) is bounded in $L^k$ by
$$
 C_k N^{(q-2)/(2q-2+\theta/2)},\qquad k\geq1,\quad N\geq1.
 \tag{SP2}
$$
The constants depend only on $q,a_0,a_1,p_0,C,\theta,k$ and the speed of the box. Thus if the other hypotheses of [Theorem F](proposal.md) hold, including stationarity of the rules, the nonlinearity test and the maximum condition of Theorem 1.1 follow when $2<q\leq3+\theta/4$. For a bounded density this allows a cost power as small as $13/9$. No stationary row estimate is used in proving (SP2).

The unmodified entropy estimate of Section 14 gives exponent $(q-2)/(2q-2)$. Here the error is charged only to sites where the two input heights nearly agree. A path can collect only a small fraction of these charges.

**Proved step 1. A comparison rule.** Maximizing over $p$ gives
$$
 u(r)=p_*r+c|r|^q,\qquad
 c=\frac1q\left(\frac{q-1}{a q}\right)^{q-1}
$$
until the derivative reaches zero or one, with the corresponding tangent line beyond. In particular $c$ is bounded above and below by positive constants. Choose $s>0$ smaller than the common radius on which this expression holds for all allowed parameters. On $|r|\leq s$ replace $c|r|^q$ by $c s^{q-2}r^2$, leaving the rest unchanged. The resulting $\widetilde u$ is convex, since the derivative jumps upwards at the two joins. It dominates $u$ and the difference is at most $C' s^q{\bf1}_{\{|r|\leq s\}}$. Its slopes lie in $[0,1]$. Where the slope is strictly between zero and one the classical second derivative away from the joins is at least $c_0 s^{q-2}$ for fixed $c_0>0$.

Put $\tau=C_0 s^{-(q-2)}$ with $C_0\geq1/(4c_0)$. Then $z\mapsto\exp(\widetilde u(\tau\log z)/\tau)$ on $z>0$ is convex. Indeed its second derivative has the sign of
$$
 \tau\widetilde u''-\widetilde u'(1-\widetilde u'),
$$
and the first derivative has only upward jumps. Multiplying this function of $Y/X$ by $X>0$ gives a convex homogeneous function of the pair by weighted Jensen. Consequently for $L_\tau(x_1,\dots,x_m)=\tau\log\sum_j e^{x_j/\tau}$,
$$
 U\big(L_\tau(x_j),L_\tau(y_j)\big)
 \leq L_\tau\big(U(x_j,y_j)\big)
       +C' s^q\max_j{\bf1}_{\{|y_j-x_j|\leq s\}}.
 \tag{SP3}
$$
Here $L_\tau$ acts on the displayed lists. Use the modified rule on the left, then subadditivity of its positive homogeneous convex transform, then the bound on the modification on the right. A common additive reward preserves this comparison.

**Proved step 2. Counting charges.** Call a site charged if at least one actual individual trajectory in the list has parent difference of absolute value at most $s$ there. At all but the first layer its conditional probability is at most $3Cs^\theta$ given all parameters, the initial profiles and rewards up through two layers earlier. Indeed condition also on one of the two parent rewards and apply (SP1) to the other. At any prescribed $l$ sites in distinct layers after the first the joint probability is therefore at most $(3Cs^\theta)^l$ by successive conditioning.

Order and shifts propagate the error in (SP3) by a maximum over the two parents at each step. Starting with the maximum, which is below $L_\tau$, gives a terminal bound of $\tau\log 3$ plus $C's^q$ times the greatest number of charged sites along a single backward path. The first layer costs at most one site. For a prescribed terminal there are at most $\binom{N}{l}(1+N/l)^l$ possible lists of $l$ sites in decreasing time order along such paths. Indeed fix the times, put $g_j$ equal to each time gap from the terminal or preceding site, and use at most $1+g_j$ possible sites given the previous one. Multiply and use the arithmetic-geometric mean inequality. Here we have increased $N$ to the next integer. By a union bound over at most $C'(N+1)^3$ terminals the probability some path collects at least $l$ charges after the first layer is bounded by
$$
 C'(N+1)^3\left(C'' N^2s^\theta/l^2\right)^l,\qquad 1\leq l\leq N.
$$
Take $s=c_1 N^{-1/(2q-2+\theta/2)}$ with fixed sufficiently small $c_1>0$. Choose $l=\lceil C_2 N s^{\theta/2}\rceil$ with $C_2$ large. The base of the power is at most $1/2$ and $l$ grows by a positive power, so the exceptional probability beats every inverse power. On the exceptional event use the deterministic bound of $N$ sites. This gives (SP2) since $\tau$ and $N s^{q+\theta/2}$ have the same order.
