# Stopping at a deficit of the affine passage score

Use the law of [266](../266-maximum-quantile/proof.md), on an open interval of labels. Require locally only the **one fixed quantile** of the upper spatial maximum in (MQ1) there, with the numerical probability threshold reduced if necessary for [257](../257-spread-quantiles/proof.md). Thus for some $B$ on each compact,
$$
       \mathbb P\!\left(\max_{|j|\le l}(H_j^d-H_0^d-dj)>B\sqrt l\right)
                                      \le\epsilon_0\qquad(l\ge1).
$$
Take a compact subinterval with a small enlargement, $0<h\le h_0$, $A=1/h$, $W=A^2$, and any integer $T\ge1$ with $T m(d,h)\le W$. Use arriving charge. At a fixed endpoint $(i,T)$ define
$$
       C_s=\max_{\pi:\,(\cdot,T-s)\to(i,T)}R_d(\pi),
                          \qquad 0\le s\le T,\qquad C_0=0 .
$$
Here $R_d$ subtracts $d\Delta i+b(d)\Delta t$ from the score. Write $x=(i'-v(d)t-c_*)/W$ with $c_*=i-v(d)T$.

**Theorem.** Locally with uniform constants,
$$
 \begin{split}
       \mathbb P\!\left(\max_{0\le s\le T}(-C_s)>zA\right)
                              &\le C z^{-r}\qquad(z\ge1),\\
       \left\|\max_{0\le s\le T}|C_s|\right\|_p
                              &\le C_p A \qquad(1\le p<3),\\
       \left\|\max_{0\le s\le T}
                 \max_{\pi\ \text{attaining }C_s}
                           \operatorname{diam}_x\pi\right\|_p
                              &\le C_p \qquad(1\le p<3).
 \end{split}                                                     \tag{AS5}
$$
In particular the affine output $U_i^d(T)$ obtained from initial heights $dj$ satisfies
$$
           \|U_i^d(T)-di-T b(d)\|_p\le C_p/h\qquad(1\le p<3).
                                                               \tag{AS6}
$$
No doubling of the velocity variation or positive lower probability for spatial tails is used. This does not estimate the score between two prescribed points.

## 1. A fixed probability for all suffix lengths

The two individual tails at length $l$ are each bounded as in (MQ1), by translating the negative difference to the displacement $-l$. Hence (SQ7) of 257 gives $m(d,h)\ge c h^2$ and in particular $T\le C A^4$. By the fixed end extension in [266 §3](../266-maximum-quantile/proof.md), with probability at least $7/8$ there is a full path to $(i,T)$ with $R_d\ge-C_0' A$ for a fixed $C_0'$. By (MQ3) of that proof, off probability $1/8$ any such path has diameter in $x$ at most $F$ for a large fixed $F$. Cover $|x|\le F$ by a fixed finite number of translated unit windows. Apply (MQ3) again to obtain outside another probability $1/8$ a uniform upper score bound $C_1 A$ on all subpieces with either endpoint in that strip. On the intersection remove any prefix of the full path. The suffix has score at least $-(C_0'+C_1)A$ since charges add exactly. Therefore, writing
$$
     p(z)=\mathbb P\!\left(\max_{0\le s\le T}(-C_s)>zA\right),
$$
we have $p(z_0)\le3/8$ with $z_0=C_0'+C_1$ independent of $d,h,T,i$.

## 2. The second deficit uses fresh layers

Explore backwards in $s$, revealing only the charged layers $T,T-1,\ldots,T-s+1$. A maximizing path of length $s-1$ chosen by the layers already explored can be extended one step backwards from its first station $j$. Take the step with no station change. Its arriving weight has the fresh law at $(j,T-s+1)$. In particular except on an event of probability at most
$$
         T\mathbb P(\omega-b(d)<-zA/4)\le C z^{-r}
                                               \qquad(z\ge z_1),
$$
all increments $C_s-C_{s-1}$ are at least $-zA/4$. We used $T\le C A^4$, $r>5$, $A\ge1$ and the boundedness of $b$ on the compact. This is one fresh station per step.

Stop at the first $\tau\le T$ with $-C_\tau>zA/4$, if there is one. Outside the preceding exceptional event $-C_\tau\le zA/2$. Choose a maximizing suffix of length $\tau$ by the stopped data alone. For each $0\le l\le T-\tau$, extend this suffix from its first station with an optimal length $l$ path to that station, with centered score $C_l'$. Then $C_{\tau+l}\ge C_\tau+C_l'$. If the original maximum deficit exceeds $zA$, a deficit of the new process must exceed $zA/2$. Conditional on the stopped data, the new endpoint is fixed and the unused layers are independent, so the probability of this last event is bounded by $p(z/2)$. Indeed one can extend the fresh layers to length $T$ and translate the endpoint. This conditional bound does not condition on success of the overshoot test. Consequently
$$
                   p(z)\le p(z/4)^2+C z^{-r}\qquad(z\ge z_1).
$$

Use $z_j=4^j z_*$, $z_*\ge\max(1,z_0,z_1)$. Repeated squaring from $3/8$ reaches below $4^{-r-2}$ in a fixed number of steps if $z_*$ is sufficiently large, since the finitely many additive errors tend uniformly to zero as $z_*$ increases. The bound $4^{-r-2}$ then persists. Replace the square by $4^{-r-2}p(z_{j-1})$ on subsequent steps and sum the geometric series with ratio $4^{-2}$ after multiplication by $z_j^r$. Monotonicity fills the intervening thresholds and gives the first estimate of (AS5).

By (MQ3) in 266 the positive part of the supremum of $R_d/A+\kappa\operatorname{diam}_x$ over all the paths considered has tail bounded by $C z^{-3}$ for $z\ge1$. Combining this with the deficit bound proves both remaining assertions of (AS5) by integration, including all ties. Finally $C_T=U_i^d(T)-di-T b(d)$, giving (AS6). $\square$
