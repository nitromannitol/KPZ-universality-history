# Two-sided control outside a range of rows

Use the uniform law and selected label of [the report](REPORT.md). All statements in this file are author claims pending review, using [19](../../results/19-tilts/STATUS.md) and the drafts [20, Theorem 1](../../results/20-profile/proof.md) and [20, Theorem 2](../../results/20-profile/exits.md). Let $A_T,w_T,j_T$ be the ordinary scales and displacement from 19, let $\Lambda(n)$ be (PF1), and use $\beta,\delta$ from (PF2), increasing $\beta$ to at least $1/2$ if necessary. Thus, uniformly in positive integers $n\le N$,
$$
 c\le \Lambda(N)/\Lambda(n)\le C(N/n)^\beta,\qquad \beta<1.
 \tag{AW1}
$$
On any row the centered height $H_i=-B((0,0),(i,0))+a i$ on that row, with the origin translated to it, satisfies
$$
 \mathbb P\{\max_{|i|\le n}H_i>u\Lambda(n)\}
 +\mathbb P\{|H_n|>u\Lambda(n)\}\le C e^{-c u^\delta}\quad(u\ge1).
 \tag{AW2}
$$
Only the displayed one-sided maximum estimate is needed. For $i\in\mathbb Z$, write $S(i,n)=H_i-H_{i+n}$ on row zero, $I_i=B((i,0),(i+1,0))$, and $K_T(i)$ for the first entrance column on row $T$ of the recovering ray from $(i,0)$. Write $p_T=\mathbb P\{K_T(0)\ne K_T(1)\}$ for **horizontal** coalescence. Put $h_T=\lceil1/p_T\rceil$. For each finite $T$, $p_T>0$ since $K_T(i)\ge i$ almost surely for every integer $i$, which excludes an almost surely constant map.

## Main estimates

For each site $z=(j,s)$, $s\ge0$, use two environments sharing the lexicographic past of $z$, meaning all rows $0,\ldots,s-1$ and columns strictly less than $j$ on row $s$. All remaining coordinates, including $z$, are independent between copies. Let $u,v$ be the two weights at $z$ and $K(u,v)=\min(u,v)-uv$. For $F=S(i,m)$ let
$$
 y_z(F)=\mathbf1_{\{\text{ray from }i\text{ uses }z\}}
        -\mathbf1_{\{\text{ray from }i+m\text{ uses }z\}} .
$$
For $G=S(k,n)$ define $y_z(G)$ in the same way. In both cases use rays from row zero. Put
$$
 d_z(F,G)=\mathbb E[K(u,v)y_z^1(F)y_z^2(G)],\qquad
 b_z(F,G)=\mathbb E[K(u,v)|y_z^1(F)y_z^2(G)|]
$$
with the superscripts indicating the two copies.

**Theorem 1.** For all $m,n\ge1$ and integers $1\le T\le R$,
$$
 \operatorname{Cov}(F,G)=\sum_{s\ge0,j\in\mathbb Z}d_{(j,s)}(F,G)
 \tag{AW3}
$$
and the series is absolutely convergent. More precisely,
$$
 \sum_{s<T,j} b_{(j,s)}(F,G)
 \le C A_T^2\sum_{x\in\{i,i+m\},\,y\in\{k,k+n\}}
               \exp(-c(|x-y|/w_T)^\eta).
 \tag{AW4}
$$
For every $0<\epsilon<1-\beta$,
$$
 \sum_{s\ge R,j} b_{(j,s)}(F,G)
 \le C_\epsilon\Lambda(m)\Lambda(n)
   [\min(1,m p_R)\min(1,n p_R)]^{(1-\beta-\epsilon)/2}.
 \tag{AW5}
$$
In particular the early and late inequalities control the total unsigned contacts at their stated rows, and are not just for the signed terms. The first uses a single-height comparison instead of the threshold argument. The second uses a sharper estimate on the difference of two slope fields in a common slab.

**Theorem 2.** Take the two copies equal on rows $0,\ldots,R-1$ with independent upper environments at and above $R$. Write $I'_i$ for the increments from the second copy. Then
$$
 \mathbb E|I_0-I'_0|\le C p_R\Lambda(h_R).
 \tag{AW6}
$$
The proof works without a two-sided maximal estimate at scale $\Lambda$. At every selected pair of upper sites in the variation argument, the site whose lower height would require such an estimate belongs to the entrance set of the **other** field. This set is independent of the tested upper profile.

## Proof of Theorem 2

In the common slab write $P(y)$ and $P'(y)$ for the two centered independent upper profiles anchored at column zero. Compute both maxima $F_i,F'_i$ of the slab reward $R_i^R(y)$ plus their respective profiles, and put $Z_i=F_i-F'_i$. Thus $Z_i-Z_{i+1}=I_i-I'_i$ and $P$ and $P'$ are independent of the common slab. For each fixed $R$ the terminal displacements $K_R(i)-i,K'_R(i)-i$ have moments at all orders by (PF16).

For $M\ge1$ fixed consider $i=0,\ldots,M$. Use the alternating extrema argument in [07, (O7)](../../results/07-variation/proof.md), which we detail here. Remove indices where $Z_i$ lies between its current neighbors, retaining both endpoints, until the remaining values strictly alternate between highs and lows. This preserves total variation. If all values agree, there is nothing to bound. At a high choose the terminal of the first field, at a low that of the second. The terminal columns in the resulting list are strictly increasing. Indeed, if a high at $i$ followed by a low at $k$ had chosen terminals $y\ge x$, exchanging portions of the two paths after their intersection gives
$$
 R_i^R(x)+R_k^R(y)\ge R_i^R(y)+R_k^R(x).
$$
Testing these two exchanged terminals in the opposite profiles gives $F'_i+F_k\ge F_i+F'_k$, contradicting $Z_i>Z_k$. The case of a low followed by a high uses the other assignment of fields. This proves strict increase. At each high we have $Z_i\le P(K_R(i))-P'(K_R(i))$ and at each low $Z_k\ge P(K'_R(k))-P'(K'_R(k))$ by testing the same terminal in the other field. Thus a gap of the selected columns, with high column $y$ and low column $x$ in either order, costs at most
$$
 [P(y)-P(x)]+[P'(x)-P'(y)].
 \tag{AW7}
$$
For $l\ge1$ write $M_l(P,x)=\max_{|z-x|\le l}(P(z)-P(x))$. It is nonnegative and has $q$th norm at most $C_q\Lambda(l)$ at each fixed $x$ by (AW2). For pairs at distance at most $l$ the first term of (AW7) is bounded above by $M_l(P,x)$, where $x$ is in the set
$$
 \mathcal K'=\{K'_R(i):0\le i\le M\}.
$$
This set is independent of $P$. Planarity and translation give $\mathbb E\#\mathcal K'=1+M p_R$, and each $x$ is used at most twice. The other term has the corresponding estimate with copies exchanged. In particular the sum over pairs at distance at most $h=h_R$ has expectation at most $C(1+M p_R)\Lambda(h)$.

For the remaining pairs put $l=2^j h$, $j\ge0$, and restrict to distances in $(l,2l]$. The expected number of such selected pairs is at most
$$
 (M+d_R)/l,\qquad d_R=\mathbb E[(K_R(M)-M)+(K'_R(M)-M)]<\infty,
$$
since the column gaps are disjoint and all selected terminals lie between $0$ and $\max(K_R(M),K'_R(M))$. Translation makes $d_R$ independent of $M$. By Hölder on the joint measure of the sample and the selected pairs the expected contribution from the first term in (AW7) is at most
$$
 \left(\frac{M+d_R}{l}\right)^{1-1/q}
 \left(2\mathbb E\sum_{x\in\mathcal K'} M_{2l}(P,x)^q\right)^{1/q}
 \le C_q\left(\frac{M+d_R}{l}\right)^{1-1/q}
       (1+M p_R)^{1/q}\Lambda(2l).
$$
The other term has the same bound. Take $q$ large enough that $1-1/q>\beta$. The sum of the displayed bounds over $j\ge0$ is finite by (AW1). Divide by $M$ and let $M\to\infty$ at fixed $R$. The small pairs contribute at most $C p_R\Lambda(h)$. The rest cost at most
$$
 C p_R^{1/q} h^{-1+1/q}\Lambda(h)\sum_{j\ge0}2^{-j(1-1/q-\beta)}
 \le C' p_R\Lambda(h).
$$
The expected total variation divided by $M$ is exactly $\mathbb E|I_0-I'_0|$. This proves (AW6).

## Proof of Theorem 1

**Step 1. Martingale representation.** Write $\mathcal H_s$ for the first $s$ complete rows and $\mathcal P_z$ for the past before $z$. For any difference between the finitely many starting sites used here, only sites in columns at least the smallest starting column $j_*$ can matter. This follows by the point-to-point representation of $B$ and also by maximization from those sites. Thus in the row-by-row variance and covariance decompositions we may begin at $j_*$. As $j\to+\infty$ the predictors after revealing $(j,s)$ converge in second norm to the predictors given $\mathcal H_{s+1}$. The site variances and covariances therefore sum to the corresponding row increments of variance and covariance. The same argument for the complete rows gives all of the covariance by measurability. The product of site martingale differences is absolutely summable in first norm by Cauchy–Schwarz.

To see the form of a covariance at one site fix the past. Let $f(w)$ be the conditional expectation of $F$ if the weight at that site equals $w$. An entire history apart from $w$ gives $F(w)$ equal to a difference of two maxima, each a maximum between a constant and $w$ plus a constant. Indeed one can terminate on row $s+1$ with a common upper profile and use rewards of all candidate paths with and without the prescribed site. The maximizations are attained for almost every history and weight, and the difference of these two functions has derivative $y_z(F)$ almost everywhere by uniqueness of the stationary optimizer. Each function of $w$ has derivative bounded by one, so conditional expectation and integration of the derivative may be interchanged. The same statement holds for $G$. For one uniform the covariance of two absolutely continuous functions $f,g$ of this form equals
$$
 \int_{0<u<v<1}(f(v)-f(u))(g(v)-g(u))\,du\,dv
 =\int_0^1\!\!\int_0^1 K(w,z')f'(w)g'(z')\,dw\,dz' .
$$
The independent continuations given the past therefore yield $d_z(F,G)$ after expectation. This proves (AW3).

**Step 2. Early rows.** For the individual height $X_T(x)$ of [20, Theorem 2](../../results/20-profile/exits.md) its derivative at a site below row $T$ is the indicator of use by the ray from $x$. Indeed its anchor lies on row $T$, and the slab maximization has a common upper profile with the normalization at the anchor. Define
$$
 P_T(x)=\mathbb E[X_T(x)\mid\mathcal H_T],\qquad
 \bar k_T(d)=\operatorname{Cov}(P_T(0),P_T(d)).
$$
By Step 1 the sum over the first $T$ rows of any product of the two single ray indicators with the kernel $K$ is exactly $\bar k_T(d)$ for their separation $d$. This quantity is nonnegative. For clarity the past can start at the leftmost ray source for these predictors, since all slab sites in columns to its left are irrelevant. In the integrand of $b_z(F,G)$, bound each absolute difference by the sum of the two indicators. Summing gives
$$
 \sum_{s<T,j} b_{(j,s)}(F,G)\le
 \sum_{x\in\{i,i+m\},\,y\in\{k,k+n\}} \bar k_T(y-x).
 \tag{AW8}
$$

The localization proof of (PF16) applies with independent upper replacements. Specifically for $d\ge3C_0 w_T$ take $L=d/3$ and clip the value of the maximum restricted to $|x-i-\rho r|\le L$ to $[-A_T L/w_T,A_T L/w_T]$. By (PF16) its second norm error relative to $X_T(i)$ is at most $C A_T\exp(-c(L/w_T)^\eta)$, reducing $c$ if necessary. Take the conditional expectation given $\mathcal H_T$. The same second norm error holds by contraction. The resulting two approximations to $P_T(0)$ and $P_T(d)$ depend on disjoint sets of independent slab weights. They have covariance zero. Cauchy–Schwarz and the second norm bound on $X_T$ give $\bar k_T(d)\le C A_T^2 e^{-c(d/w_T)^\eta}$. For smaller $d$ the second norm bound alone suffices. This yields (AW4).

**Step 3. Late rows.** The argument of [the antidiagonal estimate (AS1)](absolute.md) now applies with no retention parameter, because we have used the left-to-right order within each row. For completeness, for $0<u<v<1$ let $D_z(F;u,v)=\mathbb E[|F(v)-F(u)|\mid\mathcal P_z]$, using the same continuation apart from the two settings of the special weight. For each history, $F(w)$ is monotone in $w$, since it is the difference of two functions whose derivatives are step functions from zero to one or constants zero and one. Integrating the absolute derivatives over $[u,v]$ and then over $u<v$ as in Step 1 gives
$$
 b_z(F,G)=\int_{0<u<v<1}\mathbb E[D_z(F;u,v)D_z(G;u,v)]\,du\,dv.
$$
For $U_\theta=\mathbf1_{\{F\ge\theta\}}$, the orientation of the difference $U_\theta(v)-U_\theta(u)$ is determined by $\mathcal P_z$. If both starts reach $z$, their best path rewards through $z$ differ by the two ordinary scores up to but excluding $z$ and the deterministic centering in $F$. Call this difference $x_z$. The two ordinary scores are known, since all earlier sites of any such path are in the past. If $x_z>\theta$, once the threshold is met it remains met upon increasing $w$, because any growing competitor also has its through-$z$ counterpart. If $x_z<\theta$ the threshold can only change in the opposite direction. Equality can be treated by the first case. If only one site can reach $z$ the assertion is immediate. Thus
$$
 D_z(F;u,v)=\int_\mathbb R
 \left|\mathbb E[U_\theta(v)-U_\theta(u)\mid\mathcal P_z]\right|\,d\theta.
$$
The squared norm of the integrand for fixed $\theta$ in the space with measure $\sum_{s\ge R,j}\mathbb P\,du\,dv$ on $u<v$ equals $\mathbb E\operatorname{Var}(U_\theta\mid\mathcal H_R)$ by the uniform variance identity and orthogonality. By Minkowski and Cauchy–Schwarz,
$$
 \sum_{s\ge R,j} b_{(j,s)}(F,G)\le \mathcal L_R(F)\mathcal L_R(G),\qquad
 \mathcal L_R(F)=\int_\mathbb R
      \sqrt{\mathbb E\operatorname{Var}(U_\theta\mid\mathcal H_R)}\,d\theta.
 \tag{AW9}
$$
For $F'$ an independent conditional copy given $\mathcal H_R$, integrating the square of the threshold difference gives
$$
 \int_\mathbb R\mathbb E\operatorname{Var}(U_\theta\mid\mathcal H_R)\,d\theta
 =\tfrac12\mathbb E|F-F'|
 \le C \min(\Lambda(m),m p_R\Lambda(h_R)).
$$
Here (AW6) and the triangle inequality over the $m$ increments give the second choice. Set $b=\min(1,m p_R)$. By (AW1) the last bound is at most $C\Lambda(m)b^{1-\beta}$. On $|\theta|\le\Lambda(m)b^{-\epsilon}$ apply Cauchy–Schwarz to obtain the bound $C\Lambda(m)b^{(1-\beta-\epsilon)/2}$ on that portion of $\mathcal L_R(F)$. On the remaining range use the unconditional variance, bounded by $\mathbb P(|F|\ge|\theta|)$, and (AW2) to get the same estimate. Applying this to $G$ proves (AW5). In particular (AW9) and (AW2) prove absolute summability even for $R=0$.


## An equivalent inequality at the remaining rows

Let $N=m+n$, $M_N=\max_{1\le r\le N}v(r)/r$ and fix $0<\lambda<1/4$. Use the first hitting times
$$
 L_N=\min\{s\ge1:w_s\ge N^{1-\lambda}\},\qquad
 U_N=\min\{s\ge1:p_s\le N^{-1-\lambda}\}.
$$
Both are deterministic. The second is finite by coalescence and the first by (TU1). In the following middle sum use zero when $U_N\le L_N$. Put
$$
 J_N(m,n)=\sum_{L_N\le s<U_N,j\in\mathbb Z}
      d_{(j,s)}(S(0,m),S(m,n)).
$$

**Corollary 3.** At the selected label, (AD1) is equivalent to the following for some $c_*>0$ and $C<\infty$,
$$
 |J_N(m,n)|\le C M_N N^{1-c_*}
 \quad\text{if }m+n=N,\ \min(m,n)\ge N^{1-\lambda}.
 \tag{AW10}
$$
The bound needs the same constants at every $N$, with no separate hypothesis on $M_N$. Moreover for some $\eta_*>0$, taking $\lambda>0$ sufficiently small gives
$$
 c N^{3(1-\lambda)/2}M_N^{-1/2}\le L_N\le U_N
     \le 2N^{2-\eta_*}M_N
 \tag{AW11}
$$
for all sufficiently large $N$. The first and last length restrictions in (AW10) can be imposed independently of a proof of variance bounded by length.

**Proof.** For $N$ large, $L_N>1$. By (TU15) at consecutive heights $w_{L_N}\le C N^{1-\lambda}$. By (PF4), (PF14) with $\alpha=1/2$, and $2 w_{L_N}\le N$ eventually,
$$
 A_{L_N}^2\le C\Lambda(w_{L_N})^2\le C M_N N^{1-\lambda}.
$$
For every $m\le N$, (PF14) also gives $\Lambda(m)^2\le C M_N m$. For the lengths $N<r\le2N$ needed in (PF14), split $r$ into two lengths at most $N$ and use the triangle inequality. Hence (AW4) and (AW5) imply, uniformly over all pairs,
$$
 |C(m,n)-J_N(m,n)|\le C M_N N^{1-\lambda(1-\beta)/2},
 \tag{AW12}
$$
where $C(m,n)=\operatorname{Cov}(S(0,m),S(m,n))$. Use $\epsilon=(1-\beta)/2$ in (AW5). If the middle interval is empty the early and late rows still cover everything. Also $M_N\ge v(1)\ge1/12$ by the independent initial weight. Thus (AD1) gives (AW10).

Conversely the shorter pairs missing from (AW10) have $|C(m,n)|\le M_N\sqrt{mn}\le M_N N^{1-\lambda/2}$. Hence (AW10) and (AW12) give $|C(m,n)|\le C M_N N^{1-\sigma}$ at all pairs, with $\sigma=\min(c_*,\lambda(1-\beta)/2)>0$. For any integer $r\in(N/2,N]$ with $r\ge2$, split it into its two nearest halves. Then
$$
 v(r)/r\le M_{\lceil N/2\rceil}+C' M_N N^{-\sigma}.
$$
The maximum over $1\le r\le N$ satisfies the same bound. Taking dyadic $N$ and iterating once $C' N^{-\sigma}<1/2$ bounds $M_N$ uniformly by convergence of the product of $(1-C'N^{-\sigma})^{-1}$. This proves (AD1) at exponent $\sigma$.

For (AW11) first recall that the quadratic lower tangent deficit at the selected direction gives $w_s^2\le C s A_s$. Indeed each affordable displacement $d$ satisfies $s\psi_a(d/s)\le2A_s$ by (TU3), and $d/s$ is uniformly bounded by the linear deficit at infinity and (TU1). On this compact interval the gap from the unique contact is bounded below by a positive constant times $(d/s-\rho)^2$ by (M2) and homogeneity, using $t=x/(1+x)$ at ratio $x$. Counting integers and absorbing the constant term with $A_s\ge1/4$ gives the claimed bound. Therefore $L_N\ge c w_{L_N}^2/A_{L_N}\ge c N^{3(1-\lambda)/2} M_N^{-1/2}$.

By (PF16) applied at individual starts $0,r$ with $r=\lceil C' w_s\rceil$ and sufficiently large $C'$, the two entrance columns differ with probability at least $1/2$. Indeed, except on an event of probability $1/2$, each is within $C'w_s/3$ of its own start plus $\rho s$. The union bound over neighboring gaps then gives $p_s\ge c/w_s$. Thus $L_N\le U_N$ for large $N$.

To bound $U_N$, use [18, Theorem 1 (DW1)](../../results/18-delayed/proof.md) with $V=N M_N$. We have $N^{3/5}\le V\le N^{2-\delta_*}$ eventually for some $\delta_*>0$ by the lower bound on $M_N$ and (PF2) with $\beta\ge1/2$ strictly below one. In particular this uses no hypothesis on a linear upper variance. The antidiagonal separation probability at $\lfloor N^{1-\eta_*}V\rfloor$ steps is at most $N^{-1-\eta_*}$. The horizontal neighboring separation on row $s\ge2$ is bounded by the antidiagonal separation probability at $s-2$ steps. Indeed the western start must first step north, since a first east step would force identical continuation at the eastern start. The rays from $e_2,e_1$ cannot then have met by $s-2$ steps on the separation event. A translation gives the asserted antidiagonal comparison. Take $\lambda\le\eta_*$ and add two steps to obtain (AW11).

If the matching first moment hypotheses [in the direction report (DL1)](../direction/balanced.md) hold on an interval at exponent $1/2$, then at its two-sided quadratic label the conditional estimate [there, (DN10)](../direction/counts.md) gives $w_s\asymp s^{2/3}$, $p_s\asymp s^{-2/3}$. The proof of (AW12) at that label goes through without (DW1). In this case the middle rows in (AW10) run from order $N^{3(1-\lambda)/2}$ to order $N^{3(1+\lambda)/2}$ and $M_N$ is bounded. Neither of these two-sided hypotheses has been verified at the selected label. Even with both hypotheses, (AW10) on the middle rows is open.

