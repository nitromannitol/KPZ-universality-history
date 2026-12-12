# Signed transport between the two exits

Use i.i.d. uniform $[0,1]$ weights, the smallest maximizer $t$ of $g(t,1-t)+(t-1/2)^2$, and the Busemann limit $B$ in direction $(t,1-t)$. Write $C(m,n)=\operatorname{Cov}(B(-me_1,0),B(0,ne_1))$ and $\mu=\mathbb E B(0,e_1)$. With $x_j=(1-j,j)$ define
$$
 z_j=B(x_{j+1},x_j)-\omega_{x_{j+1}}+\omega_{x_j},\qquad
 r(s)=1/2+s^++(1-|s|)_+^3/6.
$$
Give $z^*$ the law of $z$ multiplied by $r(z_0)/\mu$. Take any coupling of the two profiles. Independently sample one common set of fresh weights on levels $x_1+x_2\leq1$, writing $U_j$ for the fresh weights at $x_j$. Let $L$ omit its terminal weight. Put $Z_j=\sum_{i=0}^{j-1}z_i$, $Z_j^*=\sum_{i=0}^{j-1}z_i^*$ for $j\geq0$ and
$$
 M_b(z)=\max_{0\leq j\leq b+1}\{L(-be_1,x_j)+U_j+Z_j\}
 \qquad (b\geq0).
$$
Write $k_b,k_b^*$ for the largest maximizing indices in $M_b(z),M_b(z^*)$, respectively. For $m,n\geq1$, let $N=m+n$ and put
$$
 w_{m,n}(s)=\max(0,\min(s,m,n,N-s))\quad(s\geq0),\qquad
 w_{m,n}(\infty)=0\,.
$$

**Theorem 3. Proved at author level.** On adjoining one more independent uniform variable, one can choose integers $J_b$, $b\geq0$, nondecreasing in $b$, with
$$
 k_b\wedge k_b^*\leq J_b\leq k_b\vee k_b^*,\qquad
 \mathbb E[Z_{J_b}^*-Z_{J_b}\mid z,z^*,\text{fresh weights}]
 = M_b(z^*)-M_b(z).
\tag{DY5}
$$
Set $\tau_i=\inf\{b\geq0:J_b>i\}$, with $\inf\varnothing=\infty$. Then for all $m,n\geq1$,
$$
 C(m,n)=\mu\,\mathbb E\sum_{i=0}^{N-1}(z_i^*-z_i)w_{m,n}(\tau_i)
 +\sum_{d=0}^{n-1}(e_{m+d}-e_d).
\tag{DY6}
$$
Here the $e_b$ are the same nonnegative numbers of [Theorem 1, (DY1)](proof.md), bounded by $C\exp(-cb^{1/6})$. For $0<\varepsilon<1$ and $i\geq1$,
$$
 i\leq \tau_i,\qquad
 \mathbb P(\tau_i>b)\leq C_\varepsilon\exp(-c_\varepsilon b^{\varepsilon/6})
 \qquad\text{if } i<\lfloor b^{1-\varepsilon}\rfloor.
\tag{DY7}
$$
Consequently every $\tau_i$ is finite almost surely. The signed transport in (DY6) is the same in expectation for all couplings.

The deterministic construction uses the ordered path comparison in [07, Step 1](../../main/results/07-variation/proof.md), in the form proved in [Theorem 1, Step 3](proof.md). The endpoints of (DY5) are ordinary exits for the two marginal profiles. Interpolating the profiles would require controlling exits at intermediate parameters, for which the marginal estimates are unavailable.

## Proof

**Step 1. The interval and its orientation.** Fix the two profiles and fresh weights. Write $q_j=Z_j^*-Z_j$ and $G_b=M_b(z^*)-M_b(z)$. Testing each maximizing index in the other profile gives $q_{k_b}\leq G_b\leq q_{k_b^*}$. Both exit sequences are nondecreasing, since a strict reversal forces an intersection and exchanging tails would give a larger maximizing index for the farther start. Put $a_b=k_b\wedge k_b^*$ and $c_b=k_b\vee k_b^*$. In particular $a_b,c_b$ are nondecreasing. If $a_{b+1}\geq c_b$, any choices of $J_b,J_{b+1}$ in the prescribed intervals are ordered. Otherwise either
$$
 k_b\leq k_{b+1}<k_b^*\leq k_{b+1}^*
 \quad\text{or}\quad
 k_b^*\leq k_{b+1}^*<k_b\leq k_{b+1}.
$$
In the first case $G_{b+1}\geq G_b$. Indeed the path from $-(b+1)e_1$ to $x_{k_{b+1}}$ crosses the one from $-be_1$ to $x_{k_b^*}$. Exchange tails, including the terminal rewards, to get the bound. In the second case interchange the profiles to obtain $G_{b+1}\leq G_b$.

**Step 2. A simultaneous randomization.** For each $b$, set $\sigma_b=1$ for $k_b\leq k_b^*$ and $\sigma_b=-1$ otherwise. Let $j_b$ be the first $j\in[a_b,c_b]$ at which $\sigma_b q_j\geq \sigma_b G_b$. This exists by Step 1. If $j_b=a_b$, take $J_b=j_b$ since $q_{a_b}=G_b$ in that case. Otherwise
$$
 \sigma_b q_{j_b-1}<\sigma_b G_b\leq\sigma_b q_{j_b}.
$$
Take $J_b=j_b$ with probability $(G_b-q_{j_b-1})/(q_{j_b}-q_{j_b-1})$ and $J_b=j_b-1$ otherwise, by testing the same independent uniform against each such probability. This proves the conditional expectation in (DY5).

For $a_{b+1}<c_b$, Step 1 gives $\sigma_{b+1}=\sigma_b$ and $\sigma_b G_{b+1}\geq\sigma_b G_b$. Since $a_{b+1}\geq a_b$, the first crossing index cannot decrease. If it increases, the supports give $J_{b+1}\geq J_b$. If it stays at $j$, this holds automatically when $a_{b+1}=j$. Otherwise both probabilities refer to $q_{j-1},q_j$ and the second probability is at least the first, so the common uniform gives the same ordering. This proves (DY5).

**Step 3. The transport sum.** By [Theorem 1, (DY1)](proof.md), the first sum there is
$$
 \mu\sum_{d=0}^{n-1}\mathbb E[G_{m+d}-G_d]
 =\mu\,\mathbb E\sum_{d=0}^{n-1}\sum_{i=0}^{N-1}
 (z_i^*-z_i)\mathbf1_{\{d<\tau_i\leq m+d\}}.
$$
We used (DY5), monotonicity and $J_b\leq b+1$. The number of integers $d$ with $0\leq d<n$ and $d<s\leq m+d$ is $w_{m,n}(s)$ for all nonnegative integers $s$ and for $s=\infty$. This proves (DY6). All sums here are finite and all variables in them integrable by the moment input of [01, Theorem 1](../../main/results/01-moments/proof.md) and the square-integrable density $r(z_0)/\mu$.

**Step 4. Bounds for the crossing times.** First, $J_b\leq b+1$ implies $\tau_i\geq i$. The event $\tau_i>b$ implies $k_b\leq i$ or $k_b^*\leq i$. The probability of the first event for $i<\lfloor b^{1-\varepsilon}\rfloor$ is at most $C_\varepsilon\exp(-c_\varepsilon b^{\varepsilon/6})$ by [Theorem 1, Step 4](proof.md). For the second event apply Cauchy–Schwarz to the first under the change of density $r(z_0)/\mu$. This proves (DY7). Finiteness at $i=0$ follows by $\tau_0\leq\tau_1$.

## What remains

An upper bound of $O(N^\gamma)$ on
$$
 \mathbb E\sum_{i<N}(z_i-z_i^*)w_{m,n}(\tau_i)
$$
with one $0\leq\gamma<1/4$ would suffice for the stipulated lower bound. The construction gives neither the sign nor such a rate. Independence of the two coupled profiles without their marginal tilt would give an identically vanishing expectation, which is a different question.
