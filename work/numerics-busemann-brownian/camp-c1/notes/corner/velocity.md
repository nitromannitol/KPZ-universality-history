# Comparing through the terminal selected by each root

Use the i.i.d. uniform $[0,1]$ weights and the selected $t=t_*$ of [01](../../results/01-moments/proof.md). Let $\mu=\nabla g(t,1-t)$ and take the product parameter $d=\mu_1-\mu_2$ as in [(PC7)](../../results/16-corner/local.md). We use the pair construction [(PR1)–(PR5)](../../results/16-corner/product.md) and the hitting estimates used for (PC7). The horizontal matching (SW1) is not used in this note. All claims are author calculations.

The comparison below varies the conditional law of the smaller coordinate of a pair, keeping its signed difference fixed. In a finite slab this moves only one terminal value at a time. The formula for a covariance uses the actual optimal terminal at each of three roots in a single bulk. Its marked value has moments of any specified finite order uniformly over the slab width and the root rewards. The first ingredient is a bound on the number of close competitors that does not require any regularity of the deterministic rewards.

## Counting near maxima of a walk with arbitrary rewards

Let $D_i$ be i.i.d. of the signed difference law $D$ of (PR1), let $S_0=0$ and $S_i-S_{i+1}=D_i$ on the integer line. Use arbitrary deterministic finite rewards $R_i$ on a nonempty finite set $J$, with value $-\infty$ elsewhere. For $u\ge0$ put
$$
 N(u)=\#\{i\in J:R_i+S_i\ge\max_j(R_j+S_j)-u\}.
$$

**Proposition 1.** Proved. There is a finite constant depending only on $d$ such that
$$
 \mathbb E N(u)\le C(1+u)^2. \tag{VE1}
$$
The same inequality with twice the constant holds with $\max(S_i,S_{i+1})$ in place of $S_i$. More generally the first assertion holds if the density of $D$ is bounded above and below by positive multiples of $e^{-\lambda_+ x^+-\lambda_- x^-}$ with fixed positive rates. The constants may then depend on that comparison.

**Proof, Step 1.** Write $T_l$ for a sum of $l$ successive $D$ variables, $M_l=T_l/l$, and let $f_l$ be its sum density. We will use
$$
 \sup_x f_l(x)\le C l^{-1/2},\qquad
 \inf_{|x-ld|\le B\sqrt l} f_l(x)\ge c_B l^{-1/2} \tag{VE2}
$$
for every fixed $B$ and sufficiently large $l$ depending on $B$, where $d=\mathbb ED$. We also need, for $0<a\le a_0$, large $l$, and almost every $s$,
$$
 \mathbb P\big(|M_l-M_{2l}|>a(1+|M_{2l}|)\mid T_{2l}=s\big)
 \le C e^{-c l a^2}. \tag{VE3}
$$
The shorter block begins at the same end of the longer one. Here is a verification including uniformity over all totals. This sharpens the prefactor in the bridge proof in [16, Step 1 of the shape comparison](../../results/16-corner/shape.md) for identical summands.

Under exponential tilt by $e^{\theta D}$ with $-\lambda_-<\theta<\lambda_+$, use the scale $L=\max\{(\lambda_+-\theta)^{-1},(\lambda_-+\theta)^{-1}\}$. The normalized variable $D/L$ has a density bounded above and below by fixed positive multiples of
$$
 e^{-L(\lambda_+-\theta)x^+-L(\lambda_-+\theta)x^-}.
$$
Indeed the normalizing integral before the scaling is comparable to $L$. One displayed coefficient is one, the other is at least one. Thus the normalized density is uniformly bounded, the absolute exponential moment at $1/2$ is uniformly bounded, and the law has a component of fixed mass $b\in(0,1)$ given by a rate-one exponential times the sign $\varepsilon$ of the longer side. The unscaled tilted mean $d_\theta$ is continuous and strictly increasing by its derivative, the strictly positive tilted variance. It diverges at the respective ends to $\pm\infty$, since the normalized first absolute moment on the shorter side tends to zero and that on the longer side is bounded below. The same reasoning gives $L\le C(1+|d_\theta|)$.

For the sum of $l$ normalized tilted variables choose their exponential components with independent indicators. The number $Q$ of chosen exponential terms is binomial with parameters $l,b$. The remaining law in one variable has a uniformly bounded density and second moment. For $Q\ge bl/2$, the chosen component sum, up to its sign, has a gamma density of integer shape $Q$ and rate one with maximum at most $C/\sqrt l$. For $Q<bl/2$ use the bounded density of a remaining summand, and $\mathbb P(Q<bl/2)\le C/l$ by Chebyshev. Thus the sum density is bounded above by $C/\sqrt l$. For the lower bound, let $V$ be the remaining sum. Then $V+\varepsilon Q$ has mean $ld_\theta/L$ and variance at most $Cl$ by independence over sites. With probability at least $1/2$,
$$
 Q\ge bl/2,\qquad |V+\varepsilon Q-ld_\theta/L|\le C_1\sqrt l .
$$
At every total within $B\sqrt l$ of $ld_\theta/L$, the conditional gamma density of the missing part on this event is bounded below by $c_B/\sqrt l$. The gamma estimates follow from the density $x^{q-1}e^{-x}/(q-1)!$ of shape $q$. Its ratio to the maximum at $q-1$ is bounded below on each fixed multiple of $\sqrt q$ about $q$ for large $q$, by $\log(1+z)\ge z-2z^2$ for $|z|\le1/2$. Its integral and the probability at least $3/4$ within two standard deviations of the mean give the matching upper and lower bounds on the maximum. This proves both density bounds in normalized units uniformly in the tilt, and (VE2) follows at zero tilt.

For (VE3) choose $d_\theta=s/(2l)$. On a fixed total, the product tilt is constant and cancels in the conditional density. In normalized units the exponential moment bound and a centered Taylor expansion at arguments of size at most $1/4$ give
$$
 \mathbb P_\theta\{|T_l-ld_\theta|>la(1+|d_\theta|)\}\le C e^{-c l a^2}
$$
for sufficiently small fixed $a_0$ and $0<a\le a_0$. Here $1+|d_\theta|\ge L/C$. The restricted density at $s/L$ for the sum of both blocks is at most this probability times the upper density bound $C/\sqrt l$ for the other half. Divide by the lower density bound $c/\sqrt l$ at the mean of the total. This proves (VE3), with the choice of tilt justified directly by the density formula for the sum.

**Step 2.** For $i\in J$ write
$$
 T_{i,l}^- =\sum_{j=i-l}^{i-1}D_j,\qquad
 T_{i,l}^+ =\sum_{j=i}^{i+l-1}D_j,\qquad M_{i,l}^\pm=T_{i,l}^\pm/l .
$$
Let $E_{i,l}(u)$ be the event that the score at $i$, plus $u$, is at least every score on $\{j:|j-i|\ge l\}$. Set $b_l(u)=\sum_{i\in J}\mathbb P(E_{i,l}(u))$. These events increase with $l$. The no-slack comparison requires a global maximizer at distance less than $l$ from $i$, up to null ties. Therefore $b_l(0)\le2l$. With the heights anchored at $S_i$, the two exterior boundary values are $T_{i,l}^-$ and $-T_{i,l}^+$. In particular $E_{i,l}(u)$ is determined by the exterior increments and these two totals.

Fix a large constant $A$ to be chosen first. For any $l$ sufficiently large in terms of $A$, compare the averages at lengths $k=2^r l$ and $2k$, with tolerances $a_r=A2^{-r/4}/\sqrt l\le a_0$. By (VE3), conditional on the two totals at length $2k$ and the exterior, the probability that one of the changes exceeds $a_r(1+|M_{i,2k}^\pm|)$ with its corresponding sign is at most
$$
 \epsilon_r=2C\exp(-c A^2 2^{r/2}) .
$$
If no violation occurs then $|M_{i,l}^\pm-d|\le C_2 A/\sqrt l$ almost surely. In fact the averages tend to $d$ by the strong law, and the product of $1+a_r$ is bounded by $\exp(CA/\sqrt l)$. This bounds the averages from infinity down to $l$, after which one sums the differences. Thus the total contribution to $b_l(u)$ on which either length-$l$ total is farther than $C_2 A\sqrt l$ from $ld$ is at most
$$
 \sum_{r\ge0}\epsilon_r b_{2^{r+1}l}(u). \tag{VE4}
$$
Here it is important to retain $E_{i,2k}(u)$ at the matching larger scale before summing over $i$.

On the remaining range assume $u\le\sqrt l$. For fixed exterior variables translate the two totals by $(-u,+u)$, respectively. This decreases all exterior scores by $u$ relative to $i$. It maps the slack comparison to the no-slack one. The two totals before conditioning have independent densities $f_l$. By (VE2) the density ratio of the translated pair to the old pair is bounded below by a positive constant depending on $A$ for all sufficiently large $l$. Consequently
$$
 b_l(u)\le C_A b_l(0)+\sum_{r\ge0}\epsilon_r b_{2^{r+1}l}(u).
$$
Choose $A$ large enough that $\sum_{r\ge0}2^{r+1}\epsilon_r\le1/2$, and let $l_0(A)$ be sufficiently large for all preceding comparisons. The supremum of $b_l(u)/l$ for $l\ge\max(l_0(A),u^2)$ is finite since $J$ is finite. The display bounds it by $2C_A$ plus half of itself, hence by $4C_A$. Every near maximizer counted by $N(u)$ satisfies $E_{i,l}(u)$, so choosing the least eligible integer $l$ proves (VE1).

For the modified scores $R_i+\max(S_i,S_{i+1})$, replace the rewards by $\widetilde R_j=\max(R_{j-1},R_j)$ and apply the first assertion to $\widetilde R_j+S_j$ on its finite support. The maxima agree and each near-maximizing $j$ accounts for at most two indices $i$. This proves the second assertion.

## The derivative of a single pair

Fix $p\ge2$, $0\le s<1$, and put $\theta(s)=1-(1-s)^p$. Under $\nu_{\theta(s)}$ write
$$
 D=A-B,\quad T=\min(A,B),\qquad A=T+D^+,\quad B=T+D^-.
$$
The law of $D$ is independent of $s$. The density of $T$ given $D=x$ is
$$
 g_s(w\mid x)=(1-\theta(s))g_0(w\mid x)+\theta(s)\mathbf1_{\{0<w<1\}},\qquad
 g_0(w\mid x)=\frac{f_A(w+x^+) f_B(w+x^-)}{f_D(x)}\quad(w>0),
$$
where the one-coordinate densities are those of (PR3). Write $G_0(\cdot\mid x)$ for the distribution function of this first density and $F_W$ for the uniform distribution function. Define
$$
 V_s(x,w)=\theta'(s)\frac{G_0(w\mid x)-F_W(w)}{g_s(w\mid x)}\quad(w>0). \tag{VE5}
$$

**Proposition 2.** Proved. The variable $V=V_s(D,T)$ has
$$
 \mathbb E[V\mid A]=\mathbb E[V\mid B]=0,\qquad
 \mathbb E[|V|^p\mathbf1_{\{T\ge u\}}\mid D]\le C_p e^{-c u}\qquad(u\ge0) . \tag{VE6}
$$
Constants are uniform in $s$. For a nonempty finite set of deterministic rewards as in Proposition 1, take i.i.d. pairs indexed by the whole line, define $S$ from their differences, and write $J_*$ for the maximizing index of
$$
 R_i+S_i+B_i=R_i+\max(S_i,S_{i+1})+T_i .
$$
Then
$$
 \sup_{0\le s<1}\mathbb E|V_s(D_{J_*},T_{J_*})|^p\le C_p. \tag{VE7}
$$
The same constant works for arbitrary random rewards independent of the pairs.

Proof. By (PR3) and its difference density bound, $g_0(w\mid x)$ lies between fixed positive multiples of $e^{-(\lambda_++\lambda_-)w}$, uniformly for almost every $x$. On $0<w<1$ the denominator in (VE5) has a fixed positive lower bound. On $w>1$ the ratio $(1-G_0(w\mid x))/g_0(w\mid x)$ is bounded. Hence $|V|\le C p$ on the first interval and $|V|\le Cp/(1-s)$ on the second. The latter interval has density $(1-s)^p g_0$, giving the claimed conditional estimate. For any locally absolutely continuous $f(x,w)$ whose value and $w$ derivative grow at most polynomially, integration by parts at fixed $x$ gives
$$
 \mathbb E[V\partial_w f(D,T)]
 =\theta'(s)\left(\mathbb E f(D,W)-\mathbb E_{\nu_0}f(D,T)\right) . \tag{VE8}
$$
Here $W$ is independent of $D$. At infinity the boundary term vanishes by the uniform exponential tail and at zero it vanishes because both distribution functions are zero. Apply (VE8) to primitives of bounded measurable functions of $w+x^+$ or $w+x^-$. The respective marginal is fixed by (PR1), proving the two conditional zeros in (VE6).

For (VE7), condition on the entire walk $S$ and the rewards. Set $Q_i=R_i+\max(S_i,S_{i+1})$. Since every $T_i\ge0$, selection requires $T_i\ge\max_j Q_j-Q_i$. The marks given the differences have the conditional laws above, and ties are absent by their densities. Summing (VE6) over possible winners and grouping according to the integer part of the required excess gives
$$
 \mathbb E|V_s(D_{J_*},T_{J_*})|^p
 \le C_p\sum_{l\ge0} e^{-cl}\,\mathbb E\#\{i:Q_i\ge\max_jQ_j-(l+1)\}.
$$
The sum is finite uniformly by (VE1). Conditioning on independent rewards proves the last assertion.

## Comparing centered covariances level by level

Take the three integer root columns $x=0$, $y=a$, $z=a+b$ with $a,b\ge1$. At level $h\ge0$ take independent pairs $(A_j,B_j)$ of law $\nu_{\theta(s)}$, $0\le j\le h$, and $S_0=0$, $S_{j+1}=S_j-(A_j-B_j)$. Use an independent horizontal tail of i.i.d. $A'_j$ of law $A$ for $j\ge h+1$ and independent uniform bulk below level $h$. At the root $(i,0)$ use the height
$$
 H_i=
 \begin{cases}
 \max_{i\le j\le h}\{L((i,0),(j,h-j))+S_j+B_j\},&i\le h,\\
 S_{h+1}-\sum_{l=h+1}^{i-1}A'_l,&i>h.
 \end{cases} \tag{VE9}
$$
Let $J_i$ be the maximizing column in the first case and a common cemetery symbol $\partial$ in the second. Put $V_{J_i}=V_s(D_{J_i},T_{J_i})$ in the first case, $V_\partial=0$. Write $\delta_{ij}=H_i-H_j$ and $\bar\delta_{ij}=\delta_{ij}-\mathbb E\delta_{ij}$ at this $h,s$. In particular both means may change during the interpolation.

**Theorem 3.** Proved. For the covariance of [05, (B4)](../../results/05-slab/proof.md),
$$
 C(a,b)=\lim_{H\to\infty}\sum_{h=0}^{H-1}\int_0^1
 \mathbb E\left[(V_{J_x}-V_{J_y})\bar\delta_{yz}
            +\bar\delta_{xy}(V_{J_y}-V_{J_z})\right]ds . \tag{VE10}
$$
For $p>2$ the absolute value of the integrand is bounded by
$$
 C_p\left(\|\bar\delta_{yz}\|_2\mathbb P(J_x\ne J_y)^{1/2-1/p}
      +\|\bar\delta_{xy}\|_2\mathbb P(J_y\ne J_z)^{1/2-1/p}\right) . \tag{VE11}
$$
The constant is independent of the roots, level and interpolation parameter. This is a bound at one level, without a summability assertion.

Proof. At fixed $h$ the expected contrasts and their expected product are polynomials in $\theta$. Differentiate by replacing one of the factors of the product law at a time. Keep its $D_j$ fixed and apply (VE8) to $T_j$. With the other variables fixed, the height is a maximum of finitely many affine functions of $T_j$ and is independent of it in the tail case. The derivative is $\mathbf1_{\{J_i=j\}}$ almost surely. All terms are integrable by the finite level and exponential moments. Summing the terms and differentiating the centering gives
$$
 \frac{d}{ds}\operatorname{Cov}(\delta_{xy},\delta_{yz})
 =\mathbb E\big[(V_{J_x}-V_{J_y})\bar\delta_{yz}
            +\bar\delta_{xy}(V_{J_y}-V_{J_z})\big].
$$
The polynomial identity after composition with $\theta(s)$ is integrable through $s=1$. Equation (VE11) follows by Hölder, since each difference of selected velocities vanishes when its two indices agree, and (VE7) applies conditionally on the bulk.

At $s=0$ the heights $S_j+B_j$ on the line of level $h$ have successive drops $A_j-B_{j+1}$, $0\le j<h$, all independent with law $D$. The drop from the last such height to $S_{h+1}$ on the horizontal tail is $A_h$, independent of these drops, followed by the independent $A'_j$. A common shift cancels from all contrasts. At $s=1$ the new terminal at $j\le h$ is $W_j+\max(S_j,S_{j+1})$ with fresh independent uniform $W_j$. Thus this gives exactly the contrasts at $s=0$ of level $h+1$, by the ordinary passage recursion. At $h=0$, $s=0$ all horizontal drops are i.i.d. of law $A$, so the initial covariance is zero. At $H>z$ the horizontal tail is no longer used and the contrasts at $s=0$ are precisely the antidiagonal product boundary contrasts after $H$ levels in [(PC7)](../../results/16-corner/local.md). Their convergence in second moments there uses [01, (M3)](../../results/01-moments/proof.md), [09, (L1)](../../results/09-labels/proof.md), strict support at $t_*$ and the moment bounds of 01. Thus integrating and telescoping yields (VE10).

## First gap

The same-bulk formula (VE10) has no product of deterministic mean errors, and the marked variables have the two conditional cancellations in (VE6). There is still a contribution when exactly two of the three roots have the same terminal. In that case their height difference can multiply the difference of the selected marks for the other pair. The centering and (VE6) alone do not remove this term. Even a decay bound of order $h^{-1/2}$ for a two-root nonmeeting probability would not make (VE11) summable. A lower bound on the signed sum in (VE10) of order $-O((a+b)^\gamma)$ with $\gamma<1/4$ remains open here.
