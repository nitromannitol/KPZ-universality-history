# Noise interpolation for the one-sided covariance

Let the weights on $\mathbb Z^2$ be independent uniforms on $[0,1]$. Let $t_*$ be the smallest maximizer of $g(t,1-t)+(t-1/2)^2$, where $g$ is the last-passage shape. Take the point-to-point Busemann cocycle $B$ in direction $(t_*,1-t_*)$ with the starting weight counted. Write $I_i=B((i,0),(i+1,0))$, $\mu=\mathbb E I_0$, $S(a,n)=\sum_{a\leq i<a+n}(I_i-\mu)$ and $A_T(a,n)=\mathbb E[S(a,n)\mid\mathcal F_T]$, where $\mathcal F_T$ consists of the weights at heights at least $T$. In particular $A_0=S$. For positive integers $m,n$ put $C(m,n)=\mathbb E[S(0,m)S(m,n)]$. All constants below may depend on the chosen law and direction.

Represent every weight at $z$ by independent signs $\epsilon_{z,b}$, $b=1,2,\ldots$, by putting
$$
 \omega_z=\sum_{b\geq1}2^{-b-1}(1+\epsilon_{z,b})\,.
$$
For every finite set $D$ of sign indices put $\chi_D=\prod_{i\in D}\epsilon_i$ and $\widehat F(D)=\mathbb E[F\chi_D]$. For $D\ne\varnothing$ let $r(D)$ be the least height of its sites and let $|D|$ count the signs. Fix $T\geq0$ and set $U=S(0,m)$, $V=S(m,n)$. For $0\leq q\leq1$ let
$$
 C_T(q;m,n)=\sum_{D\ne\varnothing,\ r(D)\geq T} q^{|D|}\widehat U(D)\widehat V(D)\,.
$$
This is the covariance of the conditional means in two copies, coupled by independently sharing each sign with probability $q$ and otherwise using fresh independent signs. At $q=1$ it is $C_T$ of [05](../../main/results/05-slab/proof.md).

**Proposition 1.** Proved at author level using the inputs below. For $R\geq1$ put
$$
 a_R=\min\{1,C_0 R^{-1/4}\log^7(2R)\},\qquad
 \eta(q)=\frac{1-q}{1+q}\,.
$$
For $D\ne\varnothing$ let $d_R(D)$ count its signs at heights in $[R,2R)$. There are constants $C_0,C$ such that for all integers $m,n,R\geq1$ and $0\leq q\leq1$,
$$
 \sum_{D:\ d_R(D)>0}\frac{d_R(D)}{|D|} q^{|D|}\big|\widehat U(D)\widehat V(D)\big|
 \leq C R\int_0^q a_R^{\eta(s)}\,ds
 \leq C R\min\{q a_R^{\eta(q)},1/\log(2R)\}\,.
 \tag{ON1}
$$
Without the factor $d_R(D)/|D|$ one has, for $0<q\leq1$,
$$
 \sum_{D:\ d_R(D)>0} q^{|D|}\big|\widehat U(D)\widehat V(D)\big|
 \leq C R q a_R^{\eta(q)}\,.
 \tag{ON1a}
$$
In particular the unweighted sum over $d_R(D)>0$ restricted to $|D|\leq L$ is at most $C R q^{1-L} a_R^{\eta(q)}$ for $L\geq1$.

**Corollary 2.** Conditional reduction. Fix $0<\gamma<1/4$ and choose any $\gamma<b<4\gamma/3$. There exists $c=c(\gamma,b)>0$ with the following property. For $N=m+n$, define
$$
 T=\lceil N^\gamma\rceil,\qquad
 H=\max\{T,\lceil N^b\rceil\},\qquad L=\lfloor c\log(2N)\rfloor\,.
$$
Let $P_N$ keep exactly the sign products $\chi_D$ satisfying
$$
 D\ne\varnothing,\qquad
 r(D)\geq T,\qquad
 \text{either } |D|>L\text{ or }r(D)\geq H\,.
 $$
Then
$$
 |C(m,n)-\mathbb E[(P_N U)(P_N V)]|\leq C(\gamma,b)N^\gamma\,.
 \tag{ON2}
$$
Thus the single one-sided estimate (B4) of 05 at $\gamma$ is equivalent to the same estimate for these projections. The degree is the number of distinct binary digits, including digits of the same weight.

The moment, run and direction inputs are [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md), with the differentiability input of Janjigian, Rassoul-Agha and Seppäläinen, [version 1 preprint, Theorem 2.1](https://arxiv.org/pdf/2611.33433v1). We use the slab maximum and the first moment of the exit from [05, (B9) and (B6)](../../main/results/05-slab/proof.md). Ordered exits and the probability estimate for distinct first entrances are [07, Theorem 1, Step 2 and (O9)](../../main/results/07-variation/proof.md). The latter uses the precise R31 (CE16) input as recorded there. No rate for a coupling of different upper profiles is used. The factor $d_R(D)/|D|$ in (ON1) is essential to the counting in this proof. The estimate with that factor at $q=1$ does not bound all supports intersecting the slab with weight one by $C R/\log(2R)$. The gain at fixed $q<1$ comes from a bound on the probability that a marked site lies on some recovering path from the bottom.

## Proof of Proposition 1

**Step 1. A bound on visitation, proved.** Write $P^x$ for the recovering path from $(x,0)$, and $K_h(x)$ for its first column on row $h$. Put $K_0(x)=x$. By 05 the exits are finite, unique almost surely and nondecreasing in $x$. For fixed $h$ they go to minus infinity as $x\to-\infty$, since $K_h(-j)+j$ has the law of $K_h(0)$ with finite mean and the tail probabilities at consecutive integers are summable. They go to plus infinity at the other end because $K_h(x)\geq x$.

For any integer $k$ the probability that $k$ is in the range of $K_h$ is
$$
 \sum_{x\in\mathbb Z}\mathbb P\{K_h(x)=k,\ K_h(x-1)<k\}
 =\mathbb P\{K_h(0)\ne K_h(-1)\}=:p_h\,.
 $$
The first equality with the range probability counts the first start sent to $k$, and the second equality follows by translating $x$ to zero. For $h\geq1$ the bound (O9) of 07 gives $p_h\leq C h^{-1/4}\log(2h)$. For $z=(j,h)$ let $M_z$ denote the event that some $P^x$ visits $z$. If this happens then there is a first entrance in $[j-u,j]$ or there are $u$ consecutive recovering horizontal steps starting from $(j-u,h)$. Consequently for every integer $u\geq1$,
$$
 \mathbb P(M_z)\leq (u+1)p_h+C\exp(-c u^{1/6})\,.
$$
Take $u=\lceil C_1\log^6(2h)\rceil$ with $C_1$ large. For $R\leq h<2R$ it follows that $\min\{1,2\mathbb P(M_z)\}\leq a_R$ with a sufficiently large $C_0$.

**Step 2. The bit effect, proved.** For a sign index $i=(z,b)$ put
$$
 \delta_i F=\tfrac12(F(\epsilon_i=1)-F(\epsilon_i=-1))\,.
$$
This is a function of all the other signs. Let $V_H(x)=B((x,0),(x,H))$. If $0\leq h<H$ and $z=(j,h)$, then
$$
 \delta_i V_H(x)=2^{-b-1} e_i(x),\qquad
 0\leq e_i(x)\leq \mathbf1_{\{z\in P^{x,+}\}}\,,
 \tag{ON3}
$$
where the superscript $+$ forces that one sign to $+1$. Indeed the maximum in (B9) of 05 for $V_H$ is increasing in $\omega_z$. Comparing the maximizing path at the higher value with itself at the lower value proves the upper bound. A forced configuration has density at most two relative to the original product law. The quantity $e_i(x)$ is independent of $H>h$ by additivity, since the increment between two such upper heights does not depend on that sign. Similarly
$$
 \delta_i S(a,l)=2^{-b-1}(e_i(a)-e_i(a+l))\,.
 $$
In the range $R\leq h<2R$ we have $\mathbb E e_i(x)\leq a_R$ by Step 1. At each fixed $b,x$,
$$
 \sum_{h=R}^{2R-1}\sum_{j\in\mathbb Z}\mathbb E e_{((j,h),b)}(x)
 \leq 2\big(2R+\mathbb E K_{2R}(0)\big)\leq C R
 \tag{ON4}
$$
by counting all vertices of $P^x$ below row $2R$ and using (B6) of 05.

**Step 3. Smoothing, proved.** On sign products define $Q_s\chi_D=s^{|D|}\chi_D$. Independence and density of functions of finite sets of signs give an orthonormal basis of these products. For $0\leq s\leq1$ the elementary sign inequality is
$$
 \|Q_{\sqrt s} f\|_2\leq\|f\|_{1+s}\,.
 \tag{ON5}
$$
Here is a proof. For a single fair sign $\epsilon$ and $1<p\leq2$ the function $t\mapsto(\mathbb E|a+tb\epsilon|^p)^{2/p}$ has second derivative at least $2(p-1)b^2$ away from the zeros of $a\pm tb$. Indeed the term with the square of the first derivative inside the power is nonnegative. Jensen's inequality gives $(\mathbb E |a+tb\epsilon|^p)^{2/p-1}\mathbb E|a+tb\epsilon|^{p-2}\geq1$. The first derivative is continuous at the exceptional points. The case $a=0$ follows directly and the case $b=0$ is constant. Integration gives $\|a+b\epsilon\|_p^2\geq a^2+(p-1)b^2$. For $f=a+b\epsilon$ with $a,b$ now functions of the other signs, induct on the number of signs. The squared norm on the left of (ON5) is at most $\|a\|_p^2+(p-1)\|b\|_p^2$ with $p=1+s$. This is at most $\|\sqrt{a^2+(p-1)b^2}\|_p^2$ by the triangle inequality in $\ell^{2/p}$ applied after taking the expectations of $|a|^p$ and $(p-1)^{p/2}|b|^p$. Apply the one-sign estimate pointwise. The case $s=0$ is Jensen's inequality. Passage to countably many signs follows by approximation in $L^2$.

For each fixed $x$, (ON3) to (ON5) imply
$$
 \sum_{i:\ R\leq h_i<2R} 2^{-2b_i-2}
          \|Q_{\sqrt s}e_i(x)\|_2^2
 \leq\sum_{i:\ R\leq h_i<2R}2^{-2b_i-2}
          (\mathbb E e_i(x))^{2/(1+s)}
 \leq C R a_R^{\eta(s)}\,.
 \tag{ON6}
$$
Here $h_i$ is the height of the site in $i$ and $b_i$ its digit index. The same final bound, with a larger constant, holds with the summand on the left replaced by $\|Q_{\sqrt s}\delta_i S(a,l)\|_2^2$ for every $a,l$, by the formula in Step 2 and the squared triangle inequality.

**Step 4. Counting degrees, proved.** The exact expansion is
$$
 \|Q_{\sqrt s}\delta_i U\|_2^2
   =\sum_{D\ni i}s^{|D|-1}\widehat U(D)^2\,.
$$
For $s=0$ the only nonzero terms are the singletons. Summing over indices in the height range and applying Cauchy–Schwarz with (ON6) for each block gives
$$
 \sum_{D:\ d_R(D)>0} d_R(D)s^{|D|-1}|\widehat U(D)\widehat V(D)|
 \leq C R a_R^{\eta(s)}\,.
 \tag{ON7}
$$
Integration from zero to $q$ proves (ON1), since $\eta(s)\geq(1-s)/2$, $\log(1/a_R)\geq c\log(2R)$ for large $R$ and $a_R^{\eta(s)}$ is nondecreasing. Enlarge the constant for the remaining bounded $R$. Using (ON7) at $s=q$ and $d_R(D)\geq1$ gives (ON1a) after multiplication by $q$. Restricting to degrees at most $L$ and dividing by $q^L$ gives the last assertion.

## Proof of Corollary 2

**Step 1. The conditional means, proved.** By [05, (B1) and (B3)](../../main/results/05-slab/proof.md) the change from $C$ to $C_T(1;m,n)$ is at most $C T$ in absolute value. At $T=1$ the averaged identity in [08, (S1) and (S3)](../../main/results/08-sign/proof.md) expresses this signed change as an averaged idle covariance and a bounded correction. No lower bound is used pointwise in the upper profile.

**Step 2. Removing the low degrees, proved.** Since $3b/4<\gamma$, choose a fixed $q\in(0,1)$ so small that
$$
 b(1-\eta(q)/4)<\gamma\,.
$$
Then choose $c>0$ so small that $b(1-\eta(q)/4)+c\log(1/q)<\gamma$. The only products removed from $A_T$ by $P_N$ have $T\leq r(D)<H$ and $|D|\leq L$. If $L=0$ there are none. Otherwise cover the height range by $[R,2R)$ for powers of two $R\leq H$. By (ON1a) the total absolute change of the covariance is at most
$$
 C q^{1-L}\sum_{R\leq H,\ R\text{ dyadic}} R^{1-\eta(q)/4}\log^7(2R)
 \leq C'(\gamma,b)N^{b(1-\eta(q)/4)+c\log(1/q)}\log^7(2N)\,.
$$
Here $H\leq2N^b$ and the sum is bounded by a geometric series times its largest logarithm. The strict exponent inequality absorbs the logarithm. Together with Step 1 this proves (ON2).

## What remains

Open. With $T,H,L$ as above, the missing estimate is that for some $0<\gamma<1/4$ and every $m,n\geq1$,
$$
 \mathbb E[(P_N U)(P_N V)]\geq -C'(m+n)^\gamma\,.
$$
In particular (ON1a) does not show this for the supports with least height above $H$ or for unrestricted degrees between $T$ and $H$. The right side of (ON7) grows with $R$ for every fixed $s$, so summing those bounds over all large dyadic heights fails.
