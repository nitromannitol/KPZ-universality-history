# Lebesgue-almost every horizontal mean label

Use the Pareto law and notation of [Theorem 15](power.md), $\nu\in(5,6)$, and the two predictor norms in [Theorem 13](pareto.md). We measure labels $b$ by Lebesgue measure on the interval of possible horizontal means.

**Theorem 16. Proved, author claim pending review.** For Lebesgue-almost every horizontal mean label $b$, the supporting direction is a singleton outside all closed nontrivial flat edges and
$$
\begin{aligned}
\limsup_{n\to\infty}\frac{v_b(n)}{n^\beta}&=\infty
&&\left(\beta<\frac6{\nu+1}\right),\\
\limsup_{j\to\infty}2^{-aj}P_b^\pm(2^j)&=\infty
&&\left(0\le a<\frac{6-\nu}{2}\right)
\end{aligned}
\tag{LC80}
$$
in both orientations. In particular for $\nu=21/4$ the exponents in these two statements are $24/25$ and $3/8$. The measure here concerns the slope label, with no absolute continuity hypothesis on the change from direction to label.

We prove that a common variance bound of the indicated order, or a common dyadic predictor bound, is impossible even on a set of positive measure. This also implies the residual-set assertions by the closed-set arguments of Theorems 13 and 15.

## Step 1. Comparisons at an isolated label, proved

Let $E$ be a compact positive-measure set of labels in the interior of a fixed larger compact interval $J$. Suppose
$$
v_b(n)\le C_0 n^\beta\qquad(b\in E,\ n\ge1),\qquad 1/2<\beta\le1 .
\tag{LC81}
$$
The estimates (LC44) and (LC46) apply at every $b\in E$ for all sufficiently small $\delta$ with $b-\delta,b+\delta\in J$, whether or not these neighboring labels belong to $E$. Here is the verification of this extension of [Lemma 12](slopeslab.md).

The estimates for $J_{b'}$ and $K_{b'}$ above a fixed multiple of $T$ in Step 1 of Lemma 12 need no variance bound at $b'\in J$. The tail exponent $p_0-2-1/8>2$ with $p_0=(5+\nu)/2$ gives $\mathbb E J_{b'}^2\le C T^2$. Thus $\mathbb E F_{b'}(J_{b'})^2\le C T^2$ by independence, the uniform second moment of each unit increment and the triangle inequality at each fixed value of $J_{b'}$. This suffices for square integrability and $\mathbb E U_{b'}\le0$ at all neighboring labels. In the proof of (LC44) and (LC46), only these facts and (LC42) were used at the neighboring labels. The variance estimates for the disjoint path test and the score concern $b$ itself. Likewise (LC45) applies to any two labels in $E$ using their two values of $D$. Under (LC81) with $\beta<1$, if (LC64) is also known on $E$ for a pair $(h,p)$, then (LC65) applies at every $b\in E$, with the same freedom to use arbitrary neighboring labels in $J$. In (LC65) we only need the maximal norm and the variance bound at that $b$.

## Step 2. A positive-measure version of the maximal estimate, proved

For $1/2<\beta<1$ and any $h\in(\beta/2,1/2)$ there is a positive-measure compact subset $E_*\subset E$ and a $p>1$ with $p(1-h)>1$ such that (LC64) holds uniformly on $E_*$. We give the changes to [Theorem 14](maximal.md). The initial pair in Step 1 there works on $E$ by (LC81). At each of the finitely many exponent improvements in Step 6, let $E_0$ denote the current compact positive-measure subset with the current maximal bound. By the Lebesgue density theorem and inner regularity, pass to a compact positive-measure subset $E_1\subset E_0$ and choose $r_0>0$ such that
$$
|(b-r,b+r)\setminus E_0|\le 10^{-3} r
\qquad(b\in E_1,\ 0<r<r_0). \tag{LC82}
$$
Indeed the condition for $r<1/m$ is measurable by testing rational $r$ and using continuity of interval lengths in measure. The increasing union of these sets covers almost every point of $E_0$. We prove the next maximal estimate uniformly on $E_1$.

Use the same $(h,p),(\tau,p_1),d$ as in (LC71) for a single improvement, $N$ large, $n=\lfloor N^d\rfloor$, $N^\tau\le u\le n$. Choose $\eta>0$ with $\eta<\tau-dh$. At $b\in E_1$ put
$$
w(\theta)=\rho_{b-\theta}-\rho_{b+\theta}.
$$
There exists a common constant $C_1$ such that we can choose
$$
\frac{u}{n N^\eta}\le\theta\le\frac{u}{n N^{\eta/2}},\qquad
w(8\theta)\le C_1w(\theta). \tag{LC83}
$$
To see this start at the smaller radius and multiply successively by 8. The first width is at least the cube of the first radius by Step 1. All widths are uniformly bounded, and there are at least $\eta\log N/(3\log 8)$ steps before reaching the larger radius for large $N$. If the ratio exceeded $C_1$ at every step, taking $\log C_1> 12(1+\eta)\log(8)/\eta$ would force a divergent width, since the initial radius is at least $N^{-(1+\eta)}$.

Write $w=w(\theta)$ and $T=\lceil n/w\rceil$. By (LC82) with $r=8\theta$ we can choose in $E_0$ one label in each of the following five intervals, whose endpoints are written in units of $\theta$ relative to $b$:
$$
\begin{array}{c|ccccc}
\text{label}&L_-&L&L_0&R_0&R\\
\hline
(\text{label}-b)/\theta&
[-3,-2.9]&[-2.1,-2]&[-1.5,-1.4]&[1.4,1.5]&[2,2.1].
\end{array}
\tag{LC84}
$$
Every pair of these labels is separated by at least $\theta/2$. The bound in (LC65) applies at each of them with label spacing $\theta$ and upper width $C_1w$, by Step 1. It also applies at $b$. Since $\log(2T)=O(\log N)$, $\theta n\ge u N^{-\eta}\gg n^h\log N$ and $\theta n=o(u)$ uniformly, we get
$$
Y_{b'}\le C n,\qquad D_{b'}\le C n^h\log N=o(\theta n)
\tag{LC85}
$$
for each of the six labels at heights $T$ and $T-1$. In particular (LC45) gives the comparisons following (LC67) with error $n/12$.

For precision, in Step 4 of Theorem 14 take
$$
\mathcal I=[\,\rho_{b+\theta}T+wT/3,\ \rho_{b-\theta}T-wT/3\,]\cap\mathbb Z.
$$
The forward path of label $L$ has first entrance $z$ between $\rho_{L_0}T-n/12$ and $\rho_{L_-}T+n/12$ with probability tending to one, and $\rho_{L_0}\ge\rho_{b-\theta}$. At every fixed $y\in\mathcal I$ the backward path of label $R$ from $(y,T-1)$ first reaches row zero in a column at least $y-\rho_{R_0}(T-1)-n/12>0$ with probability tending to one, since $\rho_{R_0}\le\rho_{b+\theta}$. Here and below each statement at a fixed $y$ is uniform in its choice. On these events $0\le z-y\le C n$ and $|z-\rho_b T|\le Cn$ by (LC83). The costs of changing from label $L$ to label $b$ at $z$ and from the backward label $R$ to $b$ at displacement $z-y$ are bounded by $C\theta n=o(u)$ by (LC42). The centered backward term is bounded above by a translated maximum at label $R$ with radius $\lceil Cn\rceil$, with norm $O(n^h)=o(u)$. Also $D_L=o(u)$ by (LC85). The crossing calculation of Theorem 14, Step 4 therefore proves (LC68) for this interval, which has at least $cn$ elements within distance $2n$ of $\rho_b T$.

In Step 5 of Theorem 14 use the ordinary tilted maxima at $L$ and $R$ instead of $b\pm\delta$. Their expectations in absolute value are $o(u)$, and (LC42) gives line crossings within $C n$ of $k_0=\lfloor\rho_b T\rfloor$. Consequently the ordinary bound on the event that both maxima at $x_*$ are at most $u/8$ becomes
$$
R_{b,x_*}(k)\le u/8-\theta|k-k_0|+C\theta n.
$$
The profile requirements in Step 5 use $\theta$ instead of $\delta$. Thus the exceptional probability for the conditional comparison is at most $C(n^h/(\theta n))^p\le C (n^h N^\eta/u)^p$. The rest of the argument to (LC70) uses only (LC81) at $b$ and the ordinary rewards just obtained, giving
$$
\mathbb P(M_N^b\ge u)\le C\left(
\frac{N^{1+\beta}}{n u^2}+
\frac{n^{hp}N^{\eta p}}{u^p}
\right).
$$
In the integral against $p_1u^{p_1-1}\,du$ the second term still costs at most $C N^{\tau p_1}$ because $dh+\eta<\tau$. Every other part of Step 6 of Theorem 14 is unchanged. This proves the next maximal estimate uniformly on $E_1$. Taking one positive-measure subset at each of the finitely many improvements proves the assertion of Step 2.

## Step 3. A gap and nearby labels in a set of positive measure, proved

First take the variance case, supposing (LC81) with $\beta<6/(\nu+1)$, $\beta>1/2$. Choose $h>\beta/2$ and $q>1/(1-h)$ so close to their endpoints that
$$
q(\nu+\beta-4)-\nu+2<1. \tag{LC86}
$$
Take $E_*$ from Step 2. In the predictor case, suppose instead that (LC51) holds on $E$ in a fixed orientation with $0<a<(6-\nu)/2$. Then (LC81) holds on $E$ with $\beta=1$ by Lemma 11. Take $E_*=E$ and $q=2+\epsilon$ with $\epsilon>0$ sufficiently small to satisfy (LC53) for this $\nu$ and $a$.

In either case choose a Lebesgue density point $b\in E_*$ at which the monotone function $\rho_b$ has a finite derivative. This is possible by almost everywhere differentiability of monotone functions. At this point $w(\theta)\le C_b\theta$ for all small positive $\theta$. There exist arbitrarily small $\theta>0$ with
$$
w(8\theta)\le8^4 w(\theta),\qquad
\theta^3\le w(\theta)\le C_b\theta . \tag{LC87}
$$
The lower bound follows from Step 1. If the doubling inequality failed at all sufficiently small radii, iterate it on successive divisions by 8 to obtain $w(\theta)\le C\theta^4$ on a sequence tending to zero, which is impossible.

For each radius in (LC87), take labels in $E_*$ as in (LC84), and two further labels $A_-,A$ with
$$
(A_- -b)/\theta\in[-5,-4.9],\qquad
(A-b)/\theta\in[-4,-3.9].
$$
Existence follows from the density property at $b$. Put $w=w(\theta)$, $N=\lfloor\theta^{-q}\rfloor$, $M=\theta N$. For each $T\in[N/w,2N/w]\cap\mathbb Z$ we have $Y_{b'}\le C N$ and $D_{b'}=o(M)$ for all seven labels $b'$ chosen in this paragraph and (LC84). For the variance case use (LC65) with upper width $8^4 w$ and Step 2, and for the predictor case use (LC44). In both cases Step 1 permits the neighboring labels in those estimates to be arbitrary. We also have the one-sided maximal bound (LC77) at each such label with any fixed constant multiplying $N$ in the radius.

## Step 4. Contradictions and conclusion, proved

Use candidates $y=(u,T)$ with
$$
\rho_{b+\theta}T+wT/3\le u\le\rho_{b-\theta}T-wT/3.
$$
Again there are at least $c N^2/w$ choices. For clarity, the four entrance comparisons in [Theorem 13, Step 2](pareto.md) now use the label pairs $(A,L_0)$, $(A_-,A)$, $(L,L_0)$ and $(R_0,R)$, respectively. The base label is $A$, the auxiliary forward label is $L$ and the backward label is $R$. At the first and last starts $0,\lfloor N/100\rfloor e_1$ the errors $N/12$ still have probability tending to zero by (LC45), since the label spacings are all at least $\theta/2$. We have $\rho_{L_0}\ge\rho_{b-\theta}$ and $\rho_{R_0}\le\rho_{b+\theta}$ as in Step 2. The upper entrance bound is now within $C N$ of $u$ for a larger fixed constant $C$ by (LC87).

The two one-sided maximal estimates of [Theorem 15, Step 3](power.md) at the labels $A,R$ and radius $\lceil C N\rceil$ give (LC58) with $C'M$ in place of $203 M$, since $R-A\le7\theta$. Inserting a weight above $(C'+3)M$ therefore forces the gradients at label $A$ to dominate the reference gradients at label $L$ as in (LC60). The mean difference $L-A$ is at least $1.8\theta$.

In the variance case, for $l=\lfloor N/100\rfloor$ the reference sum at $L$ differs from its mean by at most $\theta l/2$ with probability tending to one by (LC81). Consequently the centered sum at $A$ is at least $\theta l$ after insertion. Inclusion-exclusion through pairs and Chebyshev at $A$ give (LC78), hence
$$
w\ge c\theta^{q(\nu+\beta-4)-\nu+2}.
$$
This contradicts (LC86) and the upper bound in (LC87).

In the predictor case use the $r,k$ of Theorem 13 with $\theta$ in place of $\delta$ and $B=\theta k$. The reference prefix and suffix bounds of $B/4$ at label $L$ hold with probability tending to one as there by (LC47). At label $A$ each block now gains at least $1.8\theta k-B/4\ge B$ and all lower partial bounds hold. Inclusion-exclusion and the upper bound of (LC87) give the probability lower bound $c\theta^{\nu-5+(\nu-2)\epsilon}$ instead of (LC61). Lemma 11 gives (LC62) in the assumed orientation with $\theta$ in place of $\delta$. This contradicts (LC53).

Thus every fixed-constant exceptional set for either bound has measure zero. Indeed if it had positive measure we could first restrict to a compact positive-measure subset of the interior by the Borel properties in Theorems 13 and 15 and inner regularity. Remove the countably many such sets for rational exponents in the stated ranges and positive integer constants, in both orientations for the predictors. The countably many labels with nontrivial contact intervals can also be removed. This proves (LC80), including smaller exponents by increasing to a rational exponent strictly below the threshold.

The predictor conclusion still allows the Brownian functional limit. The variance conclusion concerns infinite limit superiors for the ratios to strictly sublinear powers, with $\nu>5$ fixed.
