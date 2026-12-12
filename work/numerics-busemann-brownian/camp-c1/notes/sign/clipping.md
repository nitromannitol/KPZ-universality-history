# Approximating horizontal sums by a maximum in a finite slab

Take independent uniform $[0,1]$ weights and the smallest maximizer $t$ of $g(t,1-t)+(t-1/2)^2$ as in [01, Corollary 2](../../results/01-moments/proof.md). Let $B$ be the point-to-point Busemann limit in direction $(t,1-t)$, $\mu_i=\mathbb E B(0,e_i)$ and $\rho=t/(1-t)$. Write $S(x,n)=B(xe_1,(x+n)e_1)-\mu_1n$ and $v(n)=\mathbb E S(0,n)^2$. Let $L$ omit the last weight. At height $m\geq1$ set
$$
 R^m_x(j)=L((x,0),(j,m-1))+\omega_{(j,m-1)}-\mu_1(j-x)-\mu_2 m,\qquad U^m_x=\max_{j\geq x} R^m_x(j)\,.
$$
Set $R^m_x(j)=-\infty$ for $j<x$. Let $K_m^x$ be the first column on row $m$ of the recovering path $P^x$ starting at $(x,0)$. For integers $T\geq1$ put
$$
 Y_T=1+\max_{T\leq m\leq 2T}\mathbb E |K_m^0-\rho m|,\qquad
 Z_T=1+\max_{T\leq m\leq 2T}\mathbb E [U^m_0-R^m_0(K_m^0)]\,.
$$

**Theorem 1.** Proved at author level, pending check. There is a constant $C$ depending only on the law and direction such that, for all positive integers $n,T,d$ and real $0<h<d$, $0<u\leq M/2$, $0<\eta<1/4$,
$$
\begin{aligned}
 &\frac1T\sum_{m=T}^{2T-1}
 \mathbb P\big(\big|S(0,n)-U^m_0+U^m_n\big|>u\big)\\
 &\qquad\leq C\left[
 \frac{Z_T}{M}+\frac{Y_T}{h}+\sqrt{\eta}
 +\frac1\eta\left(\frac{Y_T}{T}+\frac{Y_T}{d-h}
       +\sqrt{\frac{Mn\,v(d)}{u T}}\right)\right]\,.
\end{aligned}
\tag{CL1}
$$

For $2/3\leq\beta<1$ define
$$
 a_\beta=\min\left\{\frac1{3-\beta},\frac{\beta^2+2\beta-1}{1+2\beta}\right\}\,.
$$
For every $a_\beta<a<1/2$ put
$$
 \lambda=\frac{2-\beta-2a}{2-a},\qquad \omega=\frac{a}{2-a},
 \qquad c=\frac1{7+3\beta}\,.
$$
In this range $\lambda>0$.

**Corollary 2.** Conditional on $v(r)\leq C_0 r^\beta$ for every integer $r\geq1$, with $2/3\leq\beta<1$ and $C_0<\infty$. For each $a_\beta<a<1/2$, every pair of positive integers $n,T$ and every $0<u\leq T^\omega$, the left side of (CL1) is at most
$$
 C\left(\frac{n T^{-\lambda}}u\right)^c\,.
\tag{CL2}
$$
The constant may also depend on $C_0,\beta,a$. Write $\mathcal F_{2T}$ for the sigma field of weights on rows at least $2T$. If $n^{\beta/2}\leq T^\omega$, then
$$
 \big\|\mathbb E[S(0,n)\mid\mathcal F_{2T}]\big\|_1
 \leq C n^{\beta/2}
 \left(n^{1-\beta/2} T^{-\lambda}\right)^{c/(2+c)}\,.
\tag{CL3}
$$

The existence, recovery and moment inputs are [01, Theorem 1 and Corollary 2](../../results/01-moments/proof.md), using differentiability from [Janjigian, Rassoul-Agha and Seppäläinen, Theorem 2.1, version 1](../../sources/2611.33433v1.pdf). The single-site derivative comes from [02, (V9) and (V10)](../../results/02-variance/proof.md). The power estimates on $Y_T,Z_T$ used for Corollary 2 follow by varying the exponents of [04, Steps 1 to 7](../../results/04-spread/proof.md). We give the details of the variation below. In Theorem 1 the test using coefficients measurable in previous rows and the count of visits to one side of a sloping line use the ideas of [the endpoint argument, (CR6) and (CR7)](../nondegeneracy/critical.md). The proof below does not use a variance upper bound for these two steps.

For a terminal column threshold $q$, subtract from the ordinary maximum the maximum subject to the terminal column being at least $q$. This loss decreases with the starting column. After truncation at $M$ the expected drop over $n$ starting columns sums to exactly $nM$ over all $q$. A large error in the approximation by ordinary maxima forces a large drop at a random threshold, the first entrance of a stationary path. Using the indicator of the drop in a sum of centered uniform weights prices this random choice. The indicator only uses rows strictly below the weight it multiplies, so different terms are orthogonal.

## Proof of Theorem 1

**Step 1. A monotone loss and its total drop, proved.** Fix $m$, and omit the superscript $m$. For $x,q\in\mathbb Z$ let
$$
 V_x^+(q)=\max_{j\geq q}R_x(j),\qquad
 V_x^-(q)=\max_{j\leq q}R_x(j),\qquad
 D_x^\pm(q)=\min\{M,U_x-V_x^\pm(q)\}\,.
$$
A maximum with no feasible column is $-\infty$. The far tail in [04, (P5)](../../results/04-spread/proof.md) ensures the other maxima are finite and attained, simultaneously for all these indices.

For $j\geq n$, let $b(j)=R_0(j)-R_n(j)$. The function $b$ is nonincreasing by planarity. If $j_1<j_2$ with $j_1\geq n$, then the paths from $0$ to $j_2$ and $n$ to $j_1$ meet and exchanging tails gives $R_0(j_1)+R_n(j_2)\geq R_0(j_2)+R_n(j_1)$.

![Ordered starting points and reversed terminal points](cutoff.svg)

The paths start at columns $0,n$ and end at $j_2,j_1$, respectively. Their common vertex allows the two remaining portions to be exchanged.

Consequently $D_0^+(q)\geq D_n^+(q)$. Indeed the inequality is immediate for $q\leq n$, or when $V_n^+(q)=U_n$. Otherwise a maximizer for $U_n$ is strictly to the left of $q$. Comparing $b$ there and at a maximizing column of $V_0^+(q)$ gives $U_0+V_n^+(q)\geq V_0^+(q)+U_n$. In the same way $D_n^-(q)\geq D_0^-(q)$. For $q<n$ the left side equals $M$. For $q\geq n$ and $V_0^-(q)<U_0$, compare $b$ at a maximizer of $V_n^-(q)$ and one of $U_0$.

The law of $D_n^\pm(q)$ is that of $D_0^\pm(q-n)$. As $q$ increases from $-\infty$ to $\infty$, $D_0^+(q)$ increases from zero to $M$, and $D_0^-(q)$ decreases from $M$ to zero. This uses the same far tail of 04. Thus telescoping finite sums and passing to the limit gives
$$
 \sum_{q\in\mathbb Z}\mathbb E[D_0^+(q)-D_n^+(q)]
 =\sum_{q\in\mathbb Z}\mathbb E[D_n^-(q)-D_0^-(q)]
 =nM\,.
\tag{CL4}
$$

**Step 2. Choosing the threshold, proved.** Let
$$
 H_x=\max_j\{R_x(j)+\mu_1 j-B((0,m),(j,m))\}\,.
$$
By recovery the maximum is attained at $K_m^x$ and $H_0-H_n=S(0,n)$. At $q=K_m^n$ we have
$$
 S(0,n)\geq b(q)\geq V_0^+(q)-V_n^+(q)\,.
$$
The last inequality follows by taking a maximizing column for $V_0^+(q)$ and using the monotonicity of $b$. If $U_n-R_n(q)\leq M/2$ and $U_0-U_n-S(0,n)>u$, then $D_0^+(q)-D_n^+(q)\geq u$. In fact this holds before truncation and the smaller loss is at most $M/2$.

For $q=K_m^0\geq n$, use $S(0,n)\leq b(q)\leq V_0^-(q)-V_n^-(q)$. Thus if $U_0-R_0(q)\leq M/2$ and $S(0,n)-U_0+U_n>u$, then $D_n^-(q)-D_0^-(q)\geq u$. This conclusion still holds at $q=K_m^0<n$ since $D_n^-(q)=M$.

In the two cases take $a=n,0$ respectively. Let $J_{m,q}$ be the indicator that the respective difference of truncated losses is at least $u$. By (CL4),
$$
 \sum_q\mathbb E J_{m,q}\leq n M/u\,.
\tag{CL5}
$$
For the respective sign of the error, its probability above $u$ is at most $2Z_T/M+\mathbb E J_{m,K_m^a}$ by Markov's inequality.

**Step 3. Centered weights with coefficients from lower rows, proved.** For either choice of $a,J$ put $r_m=a+\rho m+h$. Define
$$
 X=\sum_{m=T}^{2T-1}\sum_{a\leq q\leq r_m}J_{m,q}(2\omega_{(q,m)}-1)\,.
$$
Each $J_{m,q}$ is measurable in the slab below row $m$. The terms on row $m$ are conditionally centered and orthogonal given the lower rows, so $\mathbb E X^2\leq T n M/(3u)$ by (CL5). Write $\phi(w)=w(1-w)$. By the integration by parts in [02, (V10)](../../results/02-variance/proof.md), applied with each coefficient held fixed,
$$
 \mathbb E[S(a,d)X]=
 \sum_{m=T}^{2T-1}\sum_{a\leq q\leq r_m}
 \mathbb E\left[J_{m,q}\phi(\omega_{(q,m)})
 \left(\mathbf1_{\{(q,m)\in P^a\}}-\mathbf1_{\{(q,m)\in P^{a+d}\}}\right)\right]\,.
\tag{CL6}
$$
Cauchy–Schwarz bounds the absolute value by $\sqrt{v(d)T nM/(3u)}$.

We bound the number of visits of $P^{a+d}$ counted here. Write $x_m=K_m^{a+d}$ and $w_m=(r_m-x_m)^+$. The number on row $m$ is at most
$$
 \mathbf1_{\{x_m\leq r_m\}}+ w_m-w_{m+1}
 +\rho\mathbf1_{\{x_{m+1}\leq r_{m+1}\}}\,.
$$
Indeed the path visits the integer interval $[x_m,x_{m+1}]$ and the length of its part left of $r_m$ equals $w_m-(r_m-x_{m+1})^+$. The two indicators have expectations at most $Y_T/(d-h)$ and $\mathbb E w_T\leq Y_T$ by stationarity. Summing the counts, using $J,\phi\leq1$, and keeping only the first entrance among the visits of $P^a$ gives
$$
 \frac1T\sum_{m=T}^{2T-1}
 \mathbb E\left[J_{m,K_m^a}\phi(\omega_{(K_m^a,m)})\mathbf1_{\{K_m^a\leq r_m\}}\right]
 \leq C\left(\frac{Y_T}{T}+\frac{Y_T}{d-h}+\sqrt{\frac{Mn\,v(d)}{u T}}\right)\,.
\tag{CL7}
$$

**Step 4. Small values of the weight factor, proved.** Except on an event of probability at most $Y_T/T$, the path up to its first entrance on row $2T$ lies in the rectangle $[a,a+(2\rho+1)T]\times[0,2T]$. A vertex is bad if $\phi(\omega)<\eta$, an event of probability at most $4\eta$ since $\phi(w)\geq\min(w,1-w)/2$. The probability that some up-right path in this rectangle visits at least $l$ bad vertices is at most
$$
 \left(\frac{C T\sqrt{\eta}}l\right)^{2l}
 \qquad(1\leq l\leq (2\rho+4)T)\,.
$$
Indeed the two coordinate lists of the $l$ distinct vertices are nondecreasing. Each list has at most $\binom{\lceil(2\rho+3)T\rceil+l}{l}\leq (C T/l)^l$ possibilities, and each admissible sequence gives independent bad events. Above the stated range the probability is zero by the path length. Summing the lesser of this estimate and one costs $C T\sqrt\eta$. To see this, set $b=C T\sqrt\eta$. For $b<1/2$ sum $b^{2l}$, and otherwise use one to $2b$ and $4^{-l}$ thereafter. Therefore the average probability that the first entrance has $\phi<\eta$ is at most $C\sqrt\eta+Y_T/T$.

An entrance to the right of $r_m$ has probability at most $Y_T/h$. On all remaining entrances divide (CL7) by $\eta$. Applying Step 2 to each sign now gives (CL1).

## Proof of Corollary 2

**Step 5. Exponents for the slab bounds, proved under the variance upper bound.** We need
$$
 Y_T\leq C T^{1/(2-a)},\qquad Z_T\leq C T^\omega\,.
\tag{CL8}
$$
Here are the details of adapting [04, Steps 1 to 7](../../results/04-spread/proof.md). Retain $p=4/3$ and write $M_l^*=\max_{|j|\leq l}\{-B(0,je_1)+\mu_1 j\}$. Let $h_*$ be the infimum of $h\in[\beta/2,1/2)$ for which $\|M_l^*\|_p\leq C_h l^h$ for all positive integers $l$. The dyadic bound in [03, (E13)](../../results/03-exits/proof.md) applies with every $b\in(1/(3-\beta),1/2)$ in place of the exponent there and gives
$$
 \big\|\max_{|j|\leq l}|B(0,je_1)-\mu_1j|\big\|_2\leq C_b l^b\,.
$$
Thus $h_*\leq 1/(3-\beta)$. For each admissible $h$ the bounds [04, (P13)](../../results/04-spread/proof.md) give, for every $\epsilon>0$,
$$
 Y_T\leq C_\epsilon T^{1/(2-h)+\epsilon},\qquad
 Z_T\leq C_\epsilon T^{h/(2-h)+\epsilon}\,.
$$
Indeed [04, (P9)](../../results/04-spread/proof.md) uses $\beta<1$ to sum the quantile series. The proof of (P13) there uses the displayed second norm estimate with $b<1/2$ in place of $7/16$, and $h\geq\beta/2$, $h<1/2$ to sum the annuli. For $Z_T$ use (P8) there, which bounds the expected loss by the first moment of the centered profile at the selected exit. These arguments cover each height in the indicated interval, increasing constants for bounded $T$.

It remains to check $h_*\leq (\beta^2+2\beta-1)/(1+2\beta)$. Suppose otherwise. The right side is at least $\beta/2$ since $\beta\geq2/3$. Choose $r<1$ close enough to one, $h>h_*$ admissible close enough to $h_*$ and $\tau<h_*$ such that
$$
 \max\left\{r h,\frac\beta2,\frac{(1+\beta)^2-2r}{1+2\beta}\right\}<\tau\,.
$$
For large $L$ and $L^\tau\leq w\leq L^{11/10}$ use the height $\lfloor L^{2r}/w\rfloor$. The proof of [04, Steps 4 to 7, through (P23)](../../results/04-spread/proof.md) then gives
$$
 \mathbb P(M_L^*\geq w)\leq C\left\{
 \frac{L^{1+\beta-2r/(1+\beta)}}{w^{2-1/(1+\beta)}}
 +\frac{L^{rhp}\log L}{w^p}+w^{2b-2}\right\}\,.
$$
In that argument $r$ replaces the power denoted $d$ in 04. The ramp test uses $v(N)\leq C_0 N^\beta$ at $N$ a small multiple of the height to power $1/(1+\beta)$. The crossing estimate uses $h\geq\beta/2$, and the exceptional profile bound uses $b<1/2$. The comparisons of the slab width and reward scales to $L^r,w$ follow from $rh<\tau$ with sufficiently small slack in (P13). In particular the requirement $r>(2+3\beta)/4$ in the choice preceding (P22) is used there to put the last fraction in the maximum above below $\beta/2$. Here it is enough that it is below $\tau$.

Integrating the first term against $p w^{p-1}$ costs at most $C L^{p\tau}$ since $2-1/(1+\beta)>p$ and $1+\beta-2r/(1+\beta)<\tau(2-1/(1+\beta))$. The second costs $C L^{rhp}\log^2 L$ and the third at most $C L^{(11/10)(p+2b-2)}\leq C L^{p\tau}$ since $b<1/2$ and $\tau>1/3$. Below the range use one, and above it use $\mathbb E (M_L^*)^{20}\leq C L^{20}$ as in 04. This would give $\|M_L^*\|_p\leq C L^\tau$ in contradiction to the infimum. Hence $h_*\leq a_\beta$. Choosing an admissible $h<a$ and then sufficiently small $\epsilon$ gives (CL8).

**Step 6. Applying Theorem 1, proved under the same hypothesis.** Write $N=T^{1/(2-a)}$ and $R=n T^{-\lambda}/u$. For $R\geq1$ the bound (CL2) holds with constant one. Otherwise set $s=R^c$ and choose
$$
 M=2T^\omega/s,\qquad h=N/s^3,\qquad d=\lceil 2h\rceil,\qquad \eta=s^2/8\,.
$$
By the upper bound and (CL8), the last term of (CL1), including the factor $1/\eta$, is at most $C s^{-2}\sqrt{s^{-1-3\beta}R}=C s$. Also $N/T\leq s^3$ since $R\geq T^{-\lambda-\omega}$ and
$$
 3(2-\beta-a)\leq (7+3\beta)(1-a)\,.
$$
Indeed $2-\beta-a\leq 1$ and $(7+3\beta)(1-a)>9/2$. Thus the remaining terms are at most $Cs$ as well.

To prove (CL3) couple two copies $S,S'$ of $S(0,n)$ by using the same rows below $2T$ and independent copies from $2T$ up. For each $m$ in (CL1) both have the same ordinary difference $U_0^m-U_n^m$. Averaging the union bound gives $\mathbb P(|S-S'|>2u)\leq 2C(n T^{-\lambda}/u)^c$. Conditional Jensen and Cauchy–Schwarz give
$$
 \big\|\mathbb E[S\mid\mathcal F_{2T}]\big\|_1
 \leq\mathbb E |S-S'|
 \leq 2u+C n^{\beta/2}(n T^{-\lambda}/u)^{c/2}\,.
$$
Use $u=n^{\beta/2}(n^{1-\beta/2} T^{-\lambda})^{c/(2+c)}$ when the factor multiplying $n^{\beta/2}$ is below one. Otherwise use the assumed second moment bound.

## What remains

Open. The probability comparison controls the ordinary approximation on scales below the displacement scale when $\beta$ is close to $2/3$. It does not supply a lower bound on the adjacent covariance of ordinary maxima. The estimate still missing for [Theorem 1, (SG3)](REPORT.md) is
$$
 C_T(m,n)\geq-A(m+n)^\gamma,\qquad
 T=\lceil(m+n)^\gamma\log(2(m+n))\rceil
$$
for some $0<\gamma<1/4$, finite $A$ and all positive integers $m,n$.
