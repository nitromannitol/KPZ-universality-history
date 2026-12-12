# A strict pressure comparison and the corner covariance

Use independent uniform $[0,1]$ weights, $m=1/2$, $\sigma^2=1/12$, and the ordinary passage shape $f(t)=g(t,1-t)$. Ordinary passage values omit the terminal vertex. Take the pair laws $\nu_p$ from [the product construction](product.md) with arbitrary fixed $d\in\mathbb R$ and $\sigma c-\sigma/c=d$, $\alpha=\sigma c$, $\beta=\sigma/c$. Statements below are author claims.

**Theorem 1.** Proved. For every fixed $d\in\mathbb R$ there exists $\delta(d)>0$ such that
$$
 \sup_{0\le t\le1}\{f(t)-dt\}\le m+\beta-\delta(d).
 \tag{SP1}
$$
Consequently
$$
 f(t)<m+2\sigma\sqrt{t(1-t)}\qquad(0<t<1).
 \tag{SP2}
$$
For an interior differentiability point with the usual recovering cocycle and $\mu=\nabla g(t,1-t)$, including the selected $t_*$ of [01](../../results/01-moments/proof.md), we have
$$
 (\mu_1-m)(\mu_2-m)<\sigma^2,\qquad
 \operatorname{Cov}(B(0,e_1),B(0,e_2))>0.
 \tag{SP3}
$$

The proof uses the single-pair discrepancy (PR5). Its nonpositive sign alone gives the weak version of (SP1). For strictness one must ensure a uniform contribution at random maximizing indices. We establish a bound independent of the length and the deterministic rewards.

## Step 1. A bridge estimate for independent inputs

Throughout the proof all constants may depend on $d$. Let $D$ have the difference law from (PR1), of density $g_0$ comparable on $\mathbb R$ to
$$
 e^{-\lambda_+ x^+-\lambda_-x^-}
$$
by (PR3)–(PR4). Let $X_1$ be nonnegative with density between fixed positive multiples of $e^{-\lambda_+ x}$ on $x>0$. Let $X_2,X_3,\ldots$ be independent copies of $D$ independent of $X_1$. Write $T_l=\sum_{j=1}^l X_j$.

For sufficiently large $l$, uniformly over the allowed first densities and almost all totals $s$,
$$
 \mathbb P\left(\left|T_l/l-s/(2l)\right|>
 C l^{-1/4}(1+|s|/(2l))\ \middle|\ T_{2l}=s\right)
 \le C e^{-c_1\sqrt l}.
 \tag{SP4}
$$
Also, if the variables $X_j$ for $j\ge2$ are differences of independent pairs of law $\nu_p$ for $0\le p\le1/2$, let $Y$ be $X_1$ or either coordinate of any one of these pairs among $j=2,\ldots,l$. For each fixed $M_0<\infty$ and $|s|/l\le M_0$,
$$
 \mathbb P(Y>u\mid T_l=s)\le C_{M_0}\sqrt l\,e^{-c_{M_0}u}\qquad(u\ge0).
 \tag{SP5}
$$
Here and below independent pairs means the pairs at distinct sites are independent, with the dependence within a pair prescribed by its law.

Proof. For a total of $k$ variables equal to $s$, tilt each density by multiplying by $e^{\theta x}$ and renormalizing. For a pair the tilt uses its difference. The conditional law at the fixed sum is unchanged since the product of the exponential factors is then constant. Choose $-\lambda_-<\theta<\lambda_+$ so that the tilted mean of $D$ equals $s/k$. This mean is continuous and strictly increasing because its derivative is the tilted variance. Put
$$
 L=\max\{(\lambda_+-\theta)^{-1},(\lambda_-+\theta)^{-1}\}.
$$
From the two-sided comparison for $g_0$, the tilted density of $D/L$ is between two fixed positive multiples of
$$
 e^{-L(\lambda_+-\theta)x^+-L(\lambda_-+\theta)x^-}.
$$
Indeed the unscaled normalizer is comparable to $L$. One coefficient in the display is one, and the other is at least one. As $\theta$ approaches either endpoint, the longer side has first absolute moment bounded below by a constant in these units, while that of the shorter side tends to zero. This proves that the unscaled mean ranges from $-\infty$ to $\infty$ and that $L\le C(1+|s|/k)$. All tilted normalized variables $X_j/L$, including the first, have a uniformly bounded exponential moment of the absolute value at argument $1/2$. For the first variable use its comparison after normalization to a one-sided exponential of rate $L(\lambda_+-\theta)\ge1$. For $j\ge2$ the normalized densities are uniformly bounded.

The density of $T_k/L$ at $s/L$ under the tilt is at least $c_2/\sqrt k$ for all sufficiently large $k$. Here are details to keep the bound uniform as the tilt approaches either endpoint. The normalized law of each variable except the first has a component of fixed mass $b>0$ given by $\varepsilon$ times a rate-one exponential, where $\varepsilon\in\{-1,1\}$ is the sign of the longer side. Choose these mixture components by independent indicators. Write $J$ for their number and $V$ for the sum of the remaining normalized variables, including the first. Replacing the exponential variables by their means gives $V+\varepsilon J$ of variance at most $Ck$ and mean within a fixed distance of $s/L$. This follows by independence across sites and the uniform moment bounds. By Chebyshev applied also to $J$, for some fixed $C_1$ the event
$$
 J\ge bk/2,\qquad |V+\varepsilon J-s/L|\le C_1\sqrt k
$$
has probability at least $1/2$ for large $k$. Given the indicators and the remaining variables, the omitted sum has law $\varepsilon$ times a gamma variable of shape $J$ and rate one. For integer $j$ large, its unsigned density on $|x-j|\le C_2\sqrt j$ is at least $c(C_2)/\sqrt j$. Indeed convolution gives density $x^{j-1}e^{-x}/(j-1)!$ on $x>0$. The mode $j-1$ has density at least $3/(16\sqrt j)$ since the variance is $j$ and the interval of radius $2\sqrt j$ about the mean has probability at least $3/4$. The density throughout the stated smaller or larger fixed multiple of $\sqrt j$ is bounded below by a fixed multiple of its value at the mode, by $\log(1+z)\ge z-2z^2$ for $|z|\le1/2$. This proves the desired density bound by averaging on the event.

For (SP4) take $k=2l$. The mean of $T_l/L$ is within a constant of $s/(2L)$. The uniform exponential moments give
$$
 \mathbb P_{\rm tilted}\{|T_l/L-s/(2L)|>C_3l^{3/4}\}
 \le C e^{-c_3\sqrt l}.
$$
Indeed the centered one-variable exponential moments at $|z|\le1/4$ are at most $e^{Cz^2}$ by Taylor expansion with the absolute exponential moment bound. Apply the exponential test at a small multiple of $l^{-1/4}$ with both signs. The density of the other half sum in normalized units is bounded by a constant by convolution. Dividing the restricted density at $s/L$ by the preceding lower bound costs at most $C\sqrt l$. Absorb this factor by reducing the positive exponential constant, and use $L\le C(1+|s|/(2l))$.

For (SP5) take $k=l$. The bounded range of $s/l$ keeps $\theta$ in a compact subinterval of the admissible interval. Under this tilt the first variable and both coordinates of a pair have uniform exponential tails by (PR4) and the assumed first density. The density of the sum omitting the tested site is bounded in normalized units, since it still includes at least one of $X_2/L,\ldots,X_l/L$. Dividing as before proves (SP5). These conditional computations use the ordinary density of a sum and the product density on its fibers. In particular the tilt can be chosen as the indicated function of the sum, by cancelling the factors in that density formula.

## Step 2. The marks at a winning site

Draw independent pairs $(A_i,B_i)_{i\in\mathbb Z}$ with common law $\nu_p$, $0\le p\le1/2$. Put
$$
 D_i=A_i-B_i,\qquad S_0=0,\quad S_{i+1}=S_i-D_i,\qquad h_i=S_i+B_i.
$$
Thus $h_i-h_{i+1}=A_i-B_{i+1}$. Take arbitrary deterministic real rewards $R_i$ on a nonempty finite subset of the integers, with $R_i=-\infty$ elsewhere. Let $I$ maximize $R_i+h_i$. Ties have probability zero by the pair densities. There exist constants independent of the rewards, their number and $p\le1/2$ with
$$
 \mathbb P\!\left(\max_{|j-I|\le2}\max(A_j,B_j)>u\right)
 \le C e^{-c_4 u}\qquad(u\ge0).
 \tag{SP6}
$$

Proof. For a possible winning site $i$ and length $l\ge1$ put
$$
 T_{i,l}=A_i+\sum_{j=i+1}^{i+l-1}D_j,\qquad M_{i,l}=T_{i,l}/l.
$$
Let $E_{i,l}$ be the event that the score at $i$ is at least every score outside $[i,i+l)$, for $i$ in the support of the rewards. This event is measurable given $B_i$, the pairs outside this interval, and $T_{i,l}$. Indeed use heights relative to $S_i$. The left scores then use the left exterior alone and $S_{i+l}-S_i=B_i-T_{i,l}$. The event contains $\{I=i\}$ and implies $I\in[i,i+l)$ up to ties. Thus
$$
 \sum_{i:R_i> -\infty}\mathbb P(E_{i,l})\le l.
 \tag{SP7}
$$
Given $B_i$ the density of $A_i$ has the first-variable bounds of Step 1 uniformly by (PR3)–(PR4). Conditional also on the exterior, the other differences in the block are independent of it and have the law of $D$. Apply (SP4) on $E_{i,2l}$ and sum over $i$ by (SP7). We obtain
$$
 \mathbb P\{|M_{I,l}-M_{I,2l}|>C l^{-1/4}(1+|M_{I,2l}|)\}
 \le 2l C e^{-c_1\sqrt l}.
$$
For a large dyadic integer $L_0$ sum over $l=L_0,2L_0,\ldots$. Except on an event of probability at most $Ce^{-c_5\sqrt{L_0}}$, the inequalities
$$
 1+|M_{I,l}|\le(1+C l^{-1/4})(1+|M_{I,2l}|)
$$
hold simultaneously there. The infinite product of the factors is bounded uniformly in $L_0$. By the strong law $M_{i,l}\to d$ at all integer $i$ simultaneously, also at $I$. Iteration from the large scales therefore bounds $|M_{I,L_0}|\le M_0$ by a fixed constant off the exceptional event.

On $E_{i,L_0}$ with $|M_{i,L_0}|\le M_0$, use (SP5) for $A_i$ and the variables at $i+1,i+2$, and sum by (SP7). The probability that any of these variables at the winner exceeds $u$ is at most
$$
 Ce^{-c_5\sqrt{L_0}}+C L_0^{3/2}e^{-c_6u}.
$$
Take $L_0$ dyadic between $u^2$ and $2u^2$ for large $u$, proving the required exponential bound on the right. For the other side reverse the indices and exchange the two coordinates of each pair. More explicitly $A'_i=B_{-i}$, $B'_i=A_{-i}$ and $S'_i=S_{1-i}$ give $h'_i=h_{-i}$, with an immaterial common shift if anchored at zero. The density hypotheses hold with the rates interchanged. This controls $B_I$ and the two sites to its left. Together these estimates prove (SP6).

## Step 3. Strict loss for one row

For a reward array as above let
$$
 \Psi_p(R)=\mathbb E_{\nu_p}\max_i(R_i+h_i)
$$
now allowing all $p\in[0,1]$. For an interior test site $k$ in the support, define
$$
 \begin{aligned}
 L_k&=\max_{j<k}\left(R_j+\sum_{l=j}^{k-1}D_l+B_j\right),\\
 T_k&=\max_{j>k}\left(R_j-\sum_{l=k+1}^{j-1}D_l+B_j\right),\\
 u_k&=L_k-R_k,\qquad v_k=T_k-R_k .
 \end{aligned}
$$
Here $T_k$ without a second subscript denotes the right alternative, not a block sum. Use $-\infty$ for an absent alternative. For all the other pairs fixed these quantities omit the pair at $k$. Relative to $h_k$, the maximum equals
$$
 \max(L_k-B_k, R_k,T_k-A_k).
$$
The height $h_k$ itself is affine in the variables of that pair, so its integral against $\nu_1-\nu_0$ vanishes.

The expectation depends on only finitely many pair variables and is polynomial in $p$. Differentiation replaces the law at each site in turn by the signed difference, giving by [(PR5)](product.md)
$$
 -\frac{d}{dp}\Psi_p(R)
 =\sum_{k}\mathbb E_{\nu_p}\mathbb E_{P,N} U(v_k-P,u_k-N)\ge0 .
 \tag{SP8}
$$
Keep only sites with both sides and the central reward present. At a missing central reward the test, after subtracting an affine function, depends on $A_k-B_k$ only and gives zero as in Proposition 3 there. The same holds when the site lies outside the tested range. In particular $\Psi_1(R)\le\Psi_0(R)$ for every reward vector.

We claim a uniform strict loss if the following deterministic property holds. For every finite $R_i$ there is a triple of consecutive finite rewards at $k-1,k,k+1$ containing $i$, each at least $R_i-2$. Then
$$
 \Psi_1(R)\le\Psi_0(R)-\delta(d)
 \tag{SP9}
$$
with $\delta(d)>0$ independent of the vector. Indeed, fix $p\le1/2$ and use (SP6) to choose a fixed $M$ for which the marks within two sites of the winner are all at most $M$ with probability at least $1/2$. On this event take the triple for the winner $I$ and its middle index $k$. We have
$$
 0\le R_I+h_I-R_k-h_k\le 2+M.
$$
The bound on the height difference follows from $|I-k|\le1$ and the one-edge formula for $h$. Hence $u_k,v_k\le2+2M$ by comparing the two alternatives with the winner. On the other hand $R_k\le R_I+M$ by optimality, and $L_k\ge R_{k-1}+A_{k-1}$, $T_k\ge R_{k+1}+B_{k+1}$. Thus $u_k,v_k\ge-2-M$. With $C_0=2+2M$ this proves
$$
 \sum_k\mathbb P_{\nu_p}(|u_k|,|v_k|\le C_0)\ge1/2.
$$
For each fixed $k$ raise $A_{k-1}$ and $B_{k+1}$ by $C_0+1$ leaving all other variables fixed. Every left and every right alternative then increases by $C_0+1$ on its own side. This injective translation has density ratio bounded below by a fixed positive constant by (PR4), including when the other coordinate of each changed pair is held fixed. It follows that the sum of the probabilities of $1\le u_k,v_k\le 2C_0+1$ is bounded below by a fixed positive constant. Use (PR6) in (SP8), uniformly for $p\le1/2$. Integrating there and using nonnegativity on the remaining half proves (SP9).

## Step 4. Pressure

Let $S$ be an anchored two-sided walk with i.i.d. signed differences $S_i-S_{i+1}$ of the law of $D$. For a fresh row of i.i.d. weights write
$$
 (\mathcal T S)_i=W_i+\max(S_i,S_{i+1}).
$$
Under $\nu_1$, $h_i=S_i+B_i$ has exactly the law of $(\mathcal T S)_i$ since $B_i=W_i+D_i^-$ and the $D_i$ are independent of the fresh $W_i$. Under $\nu_0$, the differences $h_i-h_{i+1}=A_i-B_{i+1}$ are i.i.d. of the law of $D$, since **all** pair coordinates at distinct or identical sites are independent there. Subtracting $h_0=B_0$ thus gives the original anchored law of $S$. No independence of $h_0$ from that resulting profile is needed for the expectation. Therefore (SP9) says
$$
 \mathbb E\max_i\{ R_i+(\mathcal T S)_i\}
 \le m+\beta-\delta(d)+\mathbb E\max_i\{R_i+S_i\}
 \tag{SP10}
$$
for every vector with the triple property. Without that property omit $\delta(d)$.

Take $R_i=L(0,(i,r-i))$ for $0\le i\le r$, using the weights strictly below level $r$, independently of $S$ and the new row. Use $-\infty$ elsewhere. If $r\ge2$, a path attaining $R_i$ has an ancestor two steps before its end. The three possible endpoints two steps ahead of that ancestor include $i$. Following the same prefix and then any two steps toward one of those endpoints loses at most two, since every weight lies in $[0,1]$. This is the triple property. Thus for
$$
 Z_r=\mathbb E\max_{0\le i\le r}\{L(0,(i,r-i))+S_i\}
$$
the left side of (SP10) averaged over the lower weights equals $Z_{r+1}$, by splitting at level $r$. Hence $Z_0=0$ and
$$
 Z_r\le r(m+\beta)-(r-2)^+\delta(d).
$$
Testing at $i=\lfloor rt\rfloor$ gives $Z_r\ge\mathbb E L(0,(i,r-i))-di$. Divide by $r$ and use the ordinary shape convergence of [01](../../results/01-moments/proof.md), obtaining (SP1) for every $t$. For (SP2) use $c=\sqrt{(1-t)/t}$, which minimizes $\beta+dt=\sigma((1-t)/c+ct)$. The strict loss is needed only at this fixed $c$.

For (SP3), take $d=f'(t)=\mu_1-\mu_2$ so that $f(t)-dt=\mu_2$. The bound $\mu_2<m+\beta$ gives $\mu_1<m+\alpha$ as well. Both are greater than $m$ by the supporting-line argument in 01. This proves the product assertion. At a recovering corner the outgoing pair has the form $W+X^+,W+X^-$ with $X=B(e_2,e_1)$ independent of the fresh weight. Its covariance is $\sigma^2-(\mu_1-m)(\mu_2-m)$ since the two excesses have product zero. This proves the last claim.

## What remains

The strict pressure comparison concerns one maximum. An adjacent covariance involves products of differences of three maxima. Formula (SP8) for a single maximum does not give a sign for those products. The same-direction estimate (DC1) and the Brownian limit remain open in this argument.
