# A restriction on adjacent-pair representations at the diagonal

Write $\Delta_i W=W_i-W_{i+1}$ and $d^\pm=\max(\pm d,0)$ for a real number $d$. Let $(D_i)_{i\in\mathbb Z}$ be an integrable stationary real process whose law is invariant under $D_i\mapsto-D_{-i-1}$. Let $(W_i)_{i\in\mathbb Z}$ be i.i.d. integrable real random variables independent of $D$. Assume $\mathbb E e^{-\lambda W_0}<\infty$ for some $\lambda>0$ and $W_0$ nonconstant. Set $E_i=D_i^+-D_{i+1}^-$. Assume the identity of process laws

$$
(D_i)_i \ \stackrel{\mathrm d}= \ (E_i+\Delta_i W)_i. \tag{LC23}
$$

For a real number $t$ and bounded complex cylinder functions $F$ of $(D_j)_{j<0}$ and $G$ of $(D_j)_{j>0}$, write $K_t(F,G)=\mathbb E[F e^{itD_0}G]$.

**Theorem 8. Proved, author claim pending review.** Suppose for all such tests and all $t\in\mathbb R$ we have

$$
K_t(F,G)K_t(F',G')=K_t(F,G')K_t(F',G). \tag{LC24}
$$

Then $W_0$ has the law of $a+bX$ where $a\in\mathbb R$, $b>0$ and $X$ has either the rate-one exponential law or a geometric law $\mathbb P(X=k)=(1-r)r^k$, $k\in\mathbb Z_{\ge0}$, $0<r<1$.

For the Busemann process at direction $(1/2,1/2)$, take $x_i=(i,-i)$ and $D_i=B(x_i,x_{i+1})$. For every law of Theorem 1 with the stated exponential moment, the stationarity and reflection assumptions follow from deterministic directional limits. Put $y_i=x_i-e_2$ and $W_i=\omega_{y_i}$. The limits on the upper antidiagonal are measurable in the half-plane of weights above these $W_i$. Recovery and additivity give $B(y_i,x_{i+1})=W_i+D_i^+$ and $B(y_i,x_i)=W_i+D_i^-$. Subtracting $B(y_{i+1},x_{i+1})$ from the former and translating gives (LC23). This uses no assumption on the mass at the top.

Condition (LC24) holds whenever $D_i=A_i-C_{i+1}$ in law for i.i.d. pairs $(A_i,C_i)$, allowing arbitrary dependence within a pair. Indeed the transforms factor across the cut between pairs 0 and 1, with the two factors $e^{itA_0}$ and $e^{-itC_1}$. This includes an i.i.d. increment process with a telescoping correction from the same site marks. The theorem does not start from general one-dependence.

## Step 1. Dividing out the fresh weights, proved

For a real random variable $X$ with a negative exponential moment, its characteristic function $w(z)=\mathbb E e^{izX}$ extends analytically into $0<\operatorname{Im}z<\lambda$ and continuously to the real axis. This follows by dominated convergence at the boundary and differentiation inside the strip, using a slightly larger negative exponent for each compact interior set. The same holds for a finite complex measure with the moment assumption on total variation. If its transform vanishes on a real open interval, Schwarz reflection across that interval followed by the identity theorem gives a zero transform on the entire strip and real axis. In particular $w$ for $X=W_0$ has no open interval of real zeros.

For a finite-support real sequence $(t_j)$ the characteristic function of (LC23) is the one for $E$ multiplied by

$$
\prod_{j\in\mathbb Z} w(t_j-t_{j-1}).
$$

Holding $t_0=t$ fixed, the factors $j\le0$ involve only the past frequencies and $t$, while those with $j\ge1$ involve only the future frequencies and $t$. Thus in (LC24) for exponential cylinder functions the product of weight factors is identical on both sides. The set of tuples of all frequencies, including $t$, on which the product is nonzero is dense. Each nonconstant linear form in the product is an open map onto $\mathbb R$ and $w(0)=1$. Cancel the product on this dense set and use continuity. This gives (LC24) for $E$ on exponential cylinders. Extend one test at a time by uniqueness of the Fourier transform of finite complex measures, using multilinearity in the four tests. By stationarity the identity now holds at every site.

In particular, taking $t=0$ and $F'=G'=1$ shows that all past and all future cylinder functions of $E$ separated by one omitted site are independent. We will use this one-dependence throughout the proof.

## Step 2. Splitting under opposite exterior signs, proved

The signs $E_i<0$ and $E_{i+1}>0$ are incompatible, since the former implies $D_{i+1}<0$ and the latter $D_{i+1}>0$. The law of $E$ is invariant under the reflection $E_i\mapsto-E_{-i-2}$. Both strict signs have positive probability. Otherwise $E\equiv0$ in law and (LC23) gives $D\stackrel{\mathrm d}=\Delta W$. For two support points of $W_0$ at distance $d>0$, place $W_0$ within $d/8$ of the upper point and $W_1,W_2$ within $d/8$ of the lower point. This positive-probability event yields $E_0>0$, a contradiction.

Write $L_i=\{E_{i-1}<0\}$ and $H_i=\{E_{i+1}>0\}$. These are independent, with $E_i=0$ on their intersection. Applying (LC24) for $E$ with $F'=\mathbf1_{L_i}$ and $G'=\mathbf1_{H_i}$ gives

$$
\mathbb E[F e^{it E_i}G]
=\mathbb E[F e^{it E_i}\mid H_i]\,
 \mathbb E[e^{it E_i}G\mid L_i]. \tag{LC25}
$$

Define $(-V,U)$ to have the law of $(E_0,E_1)$ conditional on $L_0\cap H_1$. The pair $(U,V)$ is exchangeable by reflection, integrable, nonnegative and satisfies $UV=0$ by the forbidden pair of signs. Its marginals satisfy $-V\stackrel{\mathrm d}=E_0\mid L_0$ and $U\stackrel{\mathrm d}=E_1\mid H_1$ by one-dependence. Define $u(t)=\mathbb E e^{itU}$, $v(t)=\mathbb E e^{-itV}$ and $M(t,s)=\mathbb E e^{-itV+isU}$.

Apply (LC25) at site 1 to the joint transform on sites 1 through $n$. This gives $u(t_1)$ times the transform on sites 1 through $n$ conditional on $L_1$. For $i<n$, apply (LC25) at $i+1$ to the remaining transform conditional on $L_i$, using $F=\mathbf1_{L_i}e^{it_i E_i}$ and dividing the result by $\mathbb P(L_i)$. The first factor becomes $M(t_i,t_{i+1})$ since $L_i$ and $H_{i+1}$ are independent. The remaining transform is conditional on $L_{i+1}$. At the last site this is $v(t_n)$. We obtain

$$
\mathbb E\exp\left(i\sum_{j=1}^n t_j E_j\right)
=u(t_1)\prod_{i=1}^{n-1} M(t_i,t_{i+1})\,v(t_n).
$$

Hence $E$ has the process law of $(U_i-V_{i+1})_i$ for i.i.d. copies $(U_i,V_i)$. By (LC23), taking fresh independent weights gives a representation

$$
A_i=W_i+U_i,\qquad C_i=W_i+V_i,\qquad D_i=A_i-C_{i+1}. \tag{LC26}
$$

The i.i.d. pairs $(A_i,C_i)$ are exchangeable within each site. Set $R_i=A_i-C_i=U_i-V_i$. Then $W_i=\min(A_i,C_i)$ is independent of $R_i$. In the remaining argument we work with (LC26) and compute $E_i=D_i^+-D_{i+1}^-$ from it. The equality of $E$ with the earlier expression $U_i-V_{i+1}$ is in distribution only.

## Step 3. A difference of two independent copies, proved

By definition of $(U,V)$ the law of $R_i$ is that of $E_0+E_1$ conditional on $L_0\cap H_1$. Here $D_0<0$ and $D_2>0$, so $E_0+E_1=D_1=A_1-C_2$. Event $L_0$ involves only pairs indexed by $-1,0,1$. Event $H_1$ involves only pairs indexed by $2,3,4$. Reflection of the pairs by $i\mapsto3-i$ with $A,C$ exchanged sends $D_i$ to $-D_{2-i}$ and $E_i$ to $-E_{1-i}$. It interchanges these two events and interchanges $A_1,C_2$. Thus, with $T$ distributed as $A_1$ conditional on $L_0$, we have

$$
R_i\ \stackrel{\mathrm d}= \ T-T' \tag{LC27}
$$

for independent copies $T,T'$.

## Step 4. Two independent observations, proved

The sums $E_{-2}+E_{-1}$ and $E_1+E_2$ are independent by Step 1. In terms of (LC26) they equal $Z^- -Y^-$ and $Y^+-Z^+$, respectively, where

$$
\begin{aligned}
Z^-&=\max(A_{-2},C_{-1})+R_{-1},
& Y^-&=C_0+(C_1-A_0)^+,\\
Z^+&=\max(C_4,A_3)-R_3,
& Y^+&=A_2+(A_1-C_2)^+ .
\end{aligned}
$$

The variables $Z^-,Z^+$ and the pair $(Y^-,Y^+)$ are independent by their disjoint index sets. Divide the joint characteristic-function identity by the two $Z$ factors for frequencies in an open neighborhood of zero, where they are nonzero. The joint transform of $(Y^-,Y^+)$ there equals the product of its marginals. Since $Y^-\ge W_0$ and $Y^+\ge W_2$, both have a negative exponential moment. Applying the interval uniqueness argument of Step 1 first in one frequency and then in the other extends the identity to all real frequencies. Hence $Y^-$ and $Y^+$ are independent.

## Step 5. Injectivity of the observation channel, proved

Given $(C_1,A_1)$ the variables $Y^-,Y^+$ are independent and generated by the same kernel on the respective inputs $C_1,A_1$, by exchangeability. With $(A,C)$ an independent copy of the hidden pair, the kernel is

$$
K(c,\cdot)=\mathcal L(C+(c-A)^+).
$$

Write $a=\operatorname{ess\,inf}W_0$, possibly $-\infty$. We prove that if a finite real signed measure $\nu$ on $\mathbb R$ has no mass below $a$, has finite first absolute moment and total mass zero, and satisfies $\nu K=0$, then $\nu=0$. Here $f(y)=\nu((-\infty,y])$ is bounded, right continuous and in $L^1\cap L^2$ by the moment and total mass assumptions. Put $W=\min(A,C)$ and $R=A-C$. We have $C=W+R^-$ and $W$ is independent of $R$. The condition $C+(c-A)^+\le y$ is equivalent to $C\le y$ and $c\le y+R$. Therefore for $F_W(y)=\mathbb P(W\le y)$,

$$
0=\mathbb E\big[F_W(\min(y,y+R)) f(y+R)\big]. \tag{LC28}
$$

Multiply by $f(y)$ and integrate over $y$. With $f_w(y)=f(y)\mathbf1_{\{y\ge w\}}$, use (LC27) and translation of the integration variable to obtain

$$
\begin{aligned}
0
&=\int dF_W(w)\int_{\mathbb R}
       \mathbb E[f_w(y)f_w(y+T-T')]\,dy\\
&=\int dF_W(w)\int_{\mathbb R}\big(\mathbb E f_w(x+T)\big)^2\,dx .
\end{aligned}
$$

All interchanges are justified by Cauchy-Schwarz with bound $\|f\|_2^2$ for each pair of translates. Thus for almost every $w$ under $F_W$ the convolution of $f_w$ with the reflected law of $T$ vanishes almost everywhere. Its Fourier transform factors and the characteristic function of $T$ is nonzero near zero. The finite measure $f_w(y)\,dy$ is supported on a right half-line, so the interval uniqueness in Step 1 implies $f_w=0$ almost everywhere. Choose a countable sequence of good values $w$ tending to $a$. This gives $f=0$ almost everywhere, using the support assumption below $a$. Right continuity gives $f=0$ everywhere, hence $\nu=0$.

For bounded real $h$ define $\nu(B)=\mathbb E[\mathbf1_{\{C_1\in B\}}(h(Y^+)-\mathbb E h(Y^+))]$. This signed measure meets the support, moment and total mass conditions. Its output under $K$ vanishes by Step 4 and conditional independence of the two observations. Thus $C_1$ is independent of $Y^+$. Next take $\nu(B)=\mathbb E[\mathbf1_{\{A_1\in B\}}(h(C_1)-\mathbb E h(C_1))]$. Its output again vanishes by the independence just proved and the conditional channel law. Consequently $A_1$ and $C_1$ are independent.

## Step 6. Classification of the independent marks, proved

Let $A,C$ be independent copies of their common nonconstant law $\mu$. Let $H(x)=\mathbb P(A>x)$ and $\alpha(s)=\mathbb P(A-C>s\mid A>C)$ for $s\ge0$. On $A>C$, the minimum is $C$. Since the minimum is independent of $A-C$, conditioning on $C=x$ for this event gives

$$
H(x+s)=H(x)\alpha(s) \quad(s\ge0) \tag{LC29}
$$

for $\mu$-almost every $x$ with $H(x)>0$. More explicitly, the measures on $x$ of the minimum with $A-C>s$ and with $A>C$ are $H(x+s)\mu(dx)$ and $H(x)\mu(dx)$, in ratio $\alpha(s)$. Take rational $s$ first and then use right continuity.

The law $\mu$ cannot have a finite upper endpoint with positive mass. A minimum equal to that endpoint would force $A=C$, contrary to independence of the minimum and signed difference. A finite upper endpoint without mass is also impossible by taking $\alpha(s)>0$ for some $s>0$ and a point $x$ satisfying (LC29) within $s$ of the upper endpoint. The lower endpoint must be finite, since taking $x\to-\infty$ in (LC29) would force $\alpha(s)=1$ for every $s$. Hence $\alpha$ is strictly positive everywhere and tends to zero at infinity.

Let $S$ be the set of nonnegative $d$ for which $\alpha(s+d)=\alpha(s)\alpha(d)$ for every $s\ge0$. Comparing (LC29) at two good points $x$ and $x+d$ shows that $S$ contains all their nonnegative differences. The set $S$ is closed under sums and nonnegative differences, the latter by division by the positive value of $\alpha$ at the smaller argument. Thus $S\cup(-S)$ is a nontrivial additive subgroup of $\mathbb R$. If its positive infimum is zero, there are arbitrarily small positive elements and their multiples are dense. Otherwise the positive infimum is attained by the difference property, and the subgroup is generated by this element.

In the dense case, right continuity extends the multiplicative identity to all $d\ge0$. A monotone multiplicative survival function is then $\alpha(s)=e^{-\kappa s}$ with $\kappa>0$. By (LC29), $H$ is continuous above the lower endpoint $a$, with $H(x)/H(y)=e^{-\kappa(x-y)}$ for $x\ge y>a$. The only possible atom is at $a$. If present, a tie has positive probability and occurs only at $a$, contrary to its independence of the minimum, which has positive probability of being larger than $a$. Thus $A$ has law $a+\operatorname{Exp}(\kappa)$.

In the discrete case the good points lie in one translate of $d\mathbb Z$ for the positive generator $d$. Thus the lower endpoint $a$ is an atom and the law lives on $a+d\mathbb Z_{\ge0}$. Put $r=\alpha(d)$, with $0<r<1$ since $\alpha(nd)\to0$. Then $H(a+nd)=H(a)r^n$. Writing $p_n=\mu\{a+nd\}$, for $n\ge1$ we have $p_n/H(a+nd)=(1-r)/r$. Independence of the minimum and signed difference makes the ratio of the tie probability to the strict positive sign probability at each minimum constant. This ratio equals $p_n/H(a+nd)$, so also $p_0/(1-p_0)=(1-r)/r$ and $p_n=(1-r)r^n$ for all $n\ge0$.

The minimum of the two independent copies has exponential rate $2\kappa$ in the first case and geometric tail parameter $r^2$ in the second, on the stated shifted and scaled supports. This proves Theorem 8.
