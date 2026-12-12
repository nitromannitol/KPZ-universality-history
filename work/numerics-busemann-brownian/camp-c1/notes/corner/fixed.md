# A gain for the adverse term at the selected uniform direction

Take the uniform model and $t_*$ of [01, (M2)](../../results/01-moments/proof.md). Use $a,b,\rho,\Lambda$ and the record set $\mathcal R_N$ of [the ordinary comparison](records.md), with a fixed $0<\alpha<1/3$. For $T\ge1$, let $p_T$ be the probability that two adjacent rays on one antidiagonal have distinct vertices after $T$ steps [as in 11](../../results/11-basins/proof.md). Equivalently this is the probability of a nonempty preimage at zero from level $-T$. The latter equality follows by counting the rightmost preimage index and translating it to zero. Let $Q_T$ be as in [the thin interval estimate](inner.md). Thus the weights on strictly negative levels are common, strictly positive levels are independently sampled in the two histories, and level zero is coupled as in [the stopped formula](../diffusivity/stop.md). We do not assume (DT1) or an upper bound on the quadratic contact.

**Theorem 7. Author proof pending check.** At this law and direction, for some $\zeta>0$,
$$
 Q_T\le C T^{-\zeta} p_T .
 \tag{CS19}
$$
In fact the same bound holds with *any* coupling of the two i.i.d. base levels independent of the other levels. Consequently, for horizontal adjacent lengths $m,n\ge1$ and the inner term $b_s^{\rm in}$ in [the stopped formula (ST6)](../diffusivity/stop.md), for integers $T>K\ge1$,
$$
 \begin{aligned}
 \sum_{s=T}^{2T-1}\max_{1\le m,n\le K} b_s^{\rm in}(m,n)
 &\le C K^3(K+\log(2T))\log^{12}(2T)\ T^{-\zeta} p_{\lfloor T/2\rfloor},\\
 \sum_{s\ge T}\max_{1\le m,n\le K} b_s^{\rm in}(m,n)
 &\le C K^4 T^{-1/3-\zeta/2}.
 \end{aligned}
 \tag{CS20}
$$
The power $\zeta$ has no effective numerical lower bound here. The conclusion is a tail estimate, with no control of the adverse terms at small $s$ against the favorable terms of (ST7).

The proof uses [Theorem 5, (CS2)](sectors.md) for the reversed lower field and [Theorem 6, (CS11)](records.md) for the independent upper field. The estimate (CS19) is the selected-direction counterpart of [(CT9)](double.md), where the interval hypothesis was used to compare widths and stationary moments at several labels. We use the estimates of [19](../../results/19-tilts/STATUS.md) and [20](../../results/20-profile/STATUS.md) for the compensating comparisons.

## Nearby means on the reversed field

**Step 1. Transposition and increments, author proof.** Write $\mu_p=(p,\mathfrak b(p))$ for means near $a$. In particular $\mu_a=(a,b)$, and
$$
 |\mathfrak b(p)-b|\le C|p-a|
$$
by comparison of the supports at the two contact ratios, which lie in a common compact interval. On that interval take an exponent $0<\beta<1$ in (PF2), and enlarge $\beta$ if necessary to apply the bounds also at the transposed means near $b$. Uniformly in $p$ on a sufficiently small fixed closed interval the centered $B_p$ between any two sites at distance $O(T)$ has tails
$$
 \mathbb P\{|B_p(x,y)-\mu_p\cdot(y-x)|>u T^\beta\}\le C e^{-c u^{\delta_1}}\qquad (u\ge1).
 \tag{CS21}
$$
This follows by splitting at the horizontal and vertical corner and applying (PF2) on each axis with coordinate exchange for the second. No independence is used.

For the central label itself we have
$$
 \mathbb E|B_a(0,n e_2)-b n|\le C\Lambda(n).
 \tag{CS22}
$$
Indeed take $j=\lfloor\rho n\rfloor$. Subtract the centered horizontal sum of length $j$ on row $n$ from the centered cocycle to $(j,n)$. Use (PF16) for the latter and (PF2) for the former. The scales are bounded by $C\Lambda(n)$ since $A_n\asymp\Lambda(w_n)$ by (PF4) and $j,w_n\le C n$. Coordinate exchange is justified by symmetry of the model and the point-to-point definition. In this transposed model write $\Lambda_b$ for the ordinary scale with horizontal mean $b$.

For a record $i$ and $0\le j\le i$, (PF14) in the transposed model gives
$$
 \Lambda_b(2^j)\le C 2^{-\alpha(i-j)} V_i.
 \tag{CS23}
$$
Indeed (CS10), (PF2) and (CS22) give $\mathbb E|B_a(0,l e_2)-b l|\le C (l/2^i)^\alpha V_i$ for every $1\le l\le2^{i+1}$ by rounding up. Use this bound up to $2^{j+1}$ on the right of (PF14).

Let $d=T^{-\kappa}$ for a small fixed $\kappa>0$ chosen below. Set $p_+=a-d$, $p_-=a+d$, and take any contact ratio $\rho_\pm$ at $p_\pm$. For $N=\lfloor(\kappa/2)\log_2 T\rfloor$, all records $i\in\mathcal R_N$ and $0\le j\le i$, the following hold in the original and transposed models, respectively,
$$
 \Lambda_{p_\pm}(2^j)+\Lambda_{\mathfrak b(p_\pm)}(2^j)
 \le C 2^{-\alpha(i-j)} V_i .
 \tag{CS24}
$$
For the first use (PF7) and (CS10), for the second (PF7) and (CS23). The extra term $C d 2^j$ fits since $d 2^i\le1$, $V_i\ge1/4$ and $\alpha<1$.

**Step 2. Separating the possible endpoints, author proof.** Let $f(t)=g(t,1-t)$. The function $f'$ is locally Hölder on $(0,1)$ with some exponent $0<\eta<1$ by [20, Step 7](../../results/20-profile/proof.md), since $f(t)=(1-t)G(t/(1-t))$. Choose $\kappa>0$ so small that
$$
 \kappa<1/4,\qquad
 1-2\kappa/\eta>\max(\beta,1/2).
$$
Put $r=\epsilon d^{1/\eta}$ with $\epsilon>0$ sufficiently small fixed. For any fixed deterministic horizontal mean $p$ define the normalized deficit
$$
 D_p(t)=p t+\mathfrak b(p)(1-t)-f(t).
$$
It is nonnegative and convex. We have
$$
 \begin{array}{ll}
 D_a(t)\ge r^2/16 & (|t-t_*|\ge r/4),\\
 D_{p_+}(t)\ge d r/2 & (t\le t_*+r),\\
 D_{p_-}(t)\ge d r/2 & (t\ge t_*-r).
 \end{array}
 \tag{CS25}
$$
The first is the supporting parabola of [01](../../results/01-moments/proof.md). For the second, $p_+-\mathfrak b(p_+)\le f'(t_*)-d$ since the vertical mean decreases with $p$. On $[t_*-2r,t_*+2r]$ the variation of $f'$ from $f'(t_*)$ is at most $d/2$ by the choice of $\epsilon$. Thus the derivative of this deficit is at most $-d/2$ there, and one integrates from $t_*+r$ to $t_*+2r$ and uses convexity. The third estimate is the reversed argument with derivative at least $d/2$. Take $T$ large enough that these points are in the interior.

For a ray at mean $p$ from a deterministic site, the probability that its horizontal fraction at step $T$ lies in the corresponding bad region in (CS25) is $O_E(T^{-E})$ for every $E>0$. Indeed at every such endpoint the difference of the mean plane and the shape is at least $c T r^2$, since $d\ge c r$ for large $T$. The cocycle equals the ordinary passage at a reached endpoint. By (CS21) and (M3) in 01, with $\mathbb E L\le g$, this costs at most a stretched exponential in $T$, since $T r^2$ exceeds both $T^\beta$ and $\sqrt T$ by a fixed power. Sum over the $T+1$ endpoints.

Use the reversed field of [the double-occupancy proof](double.md), with $\tilde\omega_z=\omega_{-z}$ on positive levels and an independent fresh extension on nonpositive levels. For $i\in\mathcal R_N$, $t=R_i$, choose
$$
 d_i^+=\left\lfloor\frac{\rho_+ t}{1+\rho_+}\right\rfloor,\qquad
 d_i^-=\left\lfloor\frac{t}{1+\rho_-}\right\rfloor,\qquad
 z_i^\pm=(\pm d_i^\pm,\mp d_i^\pm),\qquad \hat z_i^\pm=-z_i^\pm .
$$
The ratios $\rho_\pm$ stay in a fixed compact positive interval. Thus $d_i^\pm\asymp t$ for large $T$, uniformly over the stated indices, since $i\ge\lambda N$. Suppose an original ray from $-e$ on level $-T$ in the second copy reaches zero. Except on probability $O_E(T^{-E})$ simultaneously over all possible such starts, $e=(j,T-j)$ has $|j/T-t_*|<r/4$ by (CS25). In the reversed field the ray at $p_+$ from $\hat z_i^+$ has column greater than $j$ on level $T$ and that at $p_-$ from $\hat z_i^-$ has column less than $j$ there, up to the same type of error. Indeed their horizontal step fractions satisfy the other two bounds by (CS25) outside the corresponding exceptional events, and the starting offsets are $O(T^{\kappa/2})=o(Tr)$. All the unions use at most polynomially many deterministic starting sites.

## The copied comparison

**Step 3. Bounding the second upper profile, author proof.** On the event in Step 2 of a second ray reaching zero, outside the indicated errors, recovery in the original and a path intersection in the reversed slab give
$$
 B_a^2(z_i^\pm,0)\le \widetilde B_{p_\pm}(0,\hat z_i^\pm)+1 .
 \tag{CS26}
$$
In full, the left side is at most $L(-e,0)-L(-e,z_i^\pm)$ in the common weights below zero, since $z_i^\pm$ are reachable for the permitted $j$. Put $\hat z=\hat z_i^\pm$. Reversal converts this difference to $\widetilde L(0,e)-\widetilde L(\hat z,e)+\tilde\omega_{\hat z}-\tilde\omega_0$ since the last weights are omitted. The reversed ray at $p_\pm$ from $\hat z$ crosses the optimizing path from zero to $e$ by the endpoint orders from Step 2. Compare the prefixes to their meeting by recovery for the ray and domination for the other path. Appending the remaining portion to $e$ proves (CS26).

Use $v_i^+=t e_2$ and $v_i^-=t e_1$. The displacement from $\hat z_i^\pm$ to $v_i^\pm$ has vertical extent $m\asymp t$ and differs horizontally from $\rho_\pm m$ by at most a fixed constant. We have
$$
 \left|\widetilde B_{p_\pm}(\hat z_i^\pm,v_i^\pm)
      -\mu_{p_\pm}\cdot(v_i^\pm-\hat z_i^\pm)\right|\le V_i
 \tag{CS27}
$$
for both signs and all the stated indices except on probability $O_E(T^{-E})$ for every $E$. Indeed apply (PF16) at $p_\pm$ for the characteristic displacement and (M1) for the boundedly many extra horizontal edges. For the scale, $w_m(a)\le C m\le C 2^N$ so $d w_m(a)=o(1)$ uniformly. Since $A_m(a)\ge1/4$, (PF5) gives $A_m(p_\pm)\le C A_m(a)$. And by (CS12), (PF4), (CS10) and (PF2),
$$
 A_m(a)\le C \Lambda(w_m(a))\le C t^{-\delta\alpha} V_i .
$$
This ratio supplies the needed small probability, since $t\ge2^{\lambda N}$ is at least a fixed power of $T$. Also $V_i\ge c t^{1/3}$ by (CS12) for the bounded edge correction.

Apply (CS2) in the reversed field to $p_-$ and to $\mathfrak b(p_+)$ in the transposed model, using (CS24). With $\epsilon=\lambda/4$ and $D$ sufficiently large, outside probability $C T^{-2}$ there is a subset $\mathcal I\subseteq\mathcal R_N$ of cardinality at least $\lambda N/2$ such that
$$
 \widetilde B_{p_\pm}(0,v_i^\pm)
 \le\mu_{p_\pm}\cdot v_i^\pm+C V_i
 \qquad(i\in\mathcal I,\ \text{both signs}).
$$
Only the upper inequality is needed. This set can be chosen using just the reversed field. By additivity, (CS26), (CS27) and $|\mu_{p_\pm}-\mu_a|\, t\le C d t\le C$, we obtain the necessary bounds
$$
 B_a^2(z_i^\pm,0)+\mu_a\cdot z_i^\pm\le C' V_i
 \qquad(i\in\mathcal I,\ \text{both signs}).
 \tag{CS28}
$$

**Step 4. Independence, author proof.** Keep the second field on strictly positive levels and independently complete it by fresh i.i.d. uniforms on all nonpositive levels, independently also of the extension in Step 2. Its cocycle $B'_a$ between points at level zero differs from $B_a^2$ by at most two, since only the two starting weights change in differences of ordinary scores to a common future point. The new field is independent of the first and reversed fields jointly. Given those two fields and a set $\mathcal I$ of the required size, the probability of (CS28) for $B'_a$ with constant $C'+8$ is at most $C e^{-cN}\le C T^{-\zeta}$ for some $\zeta>0$ by (CS11). The constant covers the bounded base corrections since $V_i\ge1/4$. We use this implication after discarding the requirements on the second-field ray itself, so no conditioning on those requirements occurs. The first field has a ray reaching zero with probability $p_T$. Adding back all exceptional probabilities gives
$$
 Q_T\le C T^{-\zeta}p_T+C T^{-2}.
$$
Since $p_T\ge1/(T+1)$, reducing $\zeta$ if necessary proves (CS19). This argument used no property of the coupling on level zero beyond the marginal laws and independence from the other levels.

**Step 5. The horizontal cost, author proof.** In [the common terminal proof, (TC5)](../diffusivity/contact.md), the probability that the intersection is live at level $D$ is bounded by $Q_D$. Keep this bound instead of bounding it by $p_D$ in the last step there. The additive $O(D^{-6})$ may be absorbed in $C D^{-\zeta} p_D$ since $\zeta$ can be taken less than one. Specifically the widths from $1$ to $2K-1$ cost at most
$$
 C K^2(K+\log(2D))\log^{12}(2D) Q_D+O(D^{-6})
$$
in summed probabilities on a dyadic interval $[D,2D)$ by (TC5), for $2K-1\le4D$. This condition holds for $K<T$ on the two intervals beginning at the largest dyadic at most $T$ and its double. Counting the at most $K$ contributing translates per width event and using (CS19) and monotonicity of $p_D$ proves the first estimate in (CS20) for antidiagonal starts. For horizontal starts the event is a subset of the corresponding antidiagonal event by the order in [the proof of (TH3)](../diffusivity/horizontal.md) since $s>K$. Finally use $p_D\le C D^{-1/3}$ from [11](../../results/11-basins/proof.md), absorb the logarithms with half the power gain and sum over dyadic intervals for the second estimate. This step uses the scoring estimate of the diffusivity notes. Steps 1–4 are independent of that estimate.

