# An independent reference pair for one uniform queue update

Let $U,V,W$ be independent uniform variables on $[0,1]$. Let $S_0=0$ and let the increments of the random walk $(S_j)_{j\geq0}$ be independent with law $U-V$. Write $T=\inf\{j\geq1:S_j>0\}$ and $H=S_T$ on $T<\infty$. For $a>0$, let $G_a$ have the geometric law
$$
 \mathbb P(G_a=j)=\frac{a^j}{(1+a)^{j+1}}\qquad (j=0,1,\ldots)\,.
$$
Let $A,B$ be independent sums of $G_a,G_{1/a}$ independent copies of $H$, respectively, with zero for the empty sum. All copies and counts in the two sums are independent of one another and of $U,V,W$. Put $X=U+A$, $Y=V+B$ and update the pair by
$$
 \widehat X=W+(X-Y)^+,\qquad \widehat Y=W+(Y-X)^+\,.
 \tag{LD1}
$$
This is the single-corner queue update of [08, (S4)](../../main/results/08-sign/proof.md), here applied to independent reference inputs. The parameter $a$ may be used to match one mean of the stationary Busemann field. The reference pair need not match the other mean or its full joint law.

**Theorem 1. Author proof, pending review.** The time $T$ is finite almost surely, $0<H<1$ almost surely, and $\mathbb E H=1/\sqrt{12}$. The laws at every $a>0$ satisfy
$$
 \widehat X\overset{d}=X,\qquad \widehat Y\overset{d}=Y,\qquad
 \mathbb E X=\tfrac12+a/\sqrt{12},\qquad
 \mathbb E Y=\tfrac12+a^{-1}/\sqrt{12},\qquad
 \operatorname{Cov}(\widehat X,\widehat Y)=0\,.
 \tag{LD2}
$$
Let $H_1,H_2$ be independent copies of $H$, independent of the uniforms. Define the compactly supported signed measure
$$
 \nu=\mathcal L(U+H_1,U)+\mathcal L(U,U+H_2)
       -\mathcal L(U+H_1,U+H_2)-\mathcal L(U,V)\,.
 \tag{LD3}
$$
The signed difference $\Delta=\mathcal L(\widehat X,\widehat Y)-\mathcal L(X,Y)$ is the convolution $\mathcal L(A,B)*\nu$. For $\sigma=\nu,\Delta$ define
$$
 \lambda_\sigma(x,y)=\sigma(({-\infty},x]\times({-\infty},y]),\qquad
 K_\sigma(x,y)=\int_0^\infty\lambda_\sigma(x-v,y-v)\,dv\,.
 \tag{LD4}
$$
Then $K_\nu$ is a nonnegative continuous function supported on $[0,2]^2$. Also $K=K_\Delta$ is nonnegative, continuous, zero when either argument is nonpositive and bounded by $C(a)\exp(-c(a)(|x|+|y|))$ with $c(a)>0$. In distributions,
$$
 \Delta=\partial_x\partial_y(\partial_x+\partial_y)K\,.
 \tag{LD5}
$$

The factorization used below is the strict ascending and descending ladder factorization of a symmetric walk. We prove it here. The independent inputs give the correct one-dimensional marginals after an update, so the local dependence that remains is measured by a mixed derivative. Conservation of the difference $X-Y$ gives the third derivative. Its primitive has one sign because the ladder overshoot has decreasing density for the uniform law.

## Proof of Theorem 1

**Step 1. The ladder factorization, proved.** Write $\psi(s)=\mathbb E e^{sU}$ and $F_q(s)=\mathbb E[q^T e^{sH}\mathbf1_{\{T<\infty\}}]$ for $0<q<1$. For purely imaginary $s$,
$$
 (1-F_q(s))(1-F_q(-s))=1-q\psi(s)\psi(-s)\,.
 \tag{LD6}
$$
Indeed the reciprocal of the right side is $\sum_{n\geq0}q^n\mathbb E e^{s S_n}$. Split each summand at the unique maximum among $S_0,\ldots,S_n$, unique by absolute continuity. If its index is $j$, the first $j$ steps end at a strict ascending record and the remaining steps have all nonempty partial sums negative. Reversing the remaining steps makes their last time a strict descending record. These are independent segments and reversal preserves the endpoint. Summing over both lengths splits the series into the product of two series for strict record times, each including zero. By the independence of increments after the first strict ascending record the first series is $\sum_{k\geq0}F_q(s)^k$. The second is $\sum_{k\geq0}F_q(-s)^k$ by symmetry. This proves (LD6).

At $s=0$ and $q\uparrow1$ we get $\mathbb P(T<\infty)=1$. The overshoot is strictly between zero and one because $S_{T-1}\leq0$ and the last increment is less than one. Hence $F(s)=\mathbb E e^{sH}$ exists for every complex $s$. Taking the limit in (LD6) gives
$$
 (1-F(s))(1-F(-s))=1-\psi(s)\psi(-s)
 \tag{LD7}
$$
on the imaginary axis. Comparing second-order Taylor coefficients at zero gives $(\mathbb E H)^2=\operatorname{Var}U=1/12$.

**Step 2. Marginals and the signed measure, proved.** On the imaginary axis let $P(s)=\mathbb E e^{sA}$ and $Q(s)=\mathbb E e^{sB}$. By summing geometric series,
$$
 P(s)=\frac1{1+a(1-F(s))},\qquad
 Q(s)=\frac1{1+a^{-1}(1-F(s))}\,.
$$
In particular $A,B$ have exponential tails, also directly from the geometric counts. By (LD7),
$$
 \mathbb E e^{s(X-Y)}
 =\psi(s)\psi(-s)P(s)Q(-s)=P(s)+Q(-s)-1\,.
$$
The measure $\mathcal L(A)+\mathcal L(-B)-\delta_0$ is a probability measure with no atom at zero since the two original masses there sum to one. Uniqueness of characteristic functions gives this law for $X-Y$. Consequently its positive part has law $A$ and its negative part has law $B$. This proves the marginal identities and the means in (LD2), and equality of the input and output differences then gives zero covariance by expanding the variance. The pair is nevertheless dependent since its minimum is at most one, while independent copies with its marginals can both exceed one.

For imaginary $s,t$ the joint transform of the output is
$$
 \psi(s+t)(P(s)+Q(t)-1)
 =P(s)Q(t)\psi(s+t)\big[1-(1-F(s))(1-F(t))\big] .
$$
Subtract $P(s)Q(t)\psi(s)\psi(t)$ for the independent pair. Expanding the bracket and applying uniqueness to the finite measures gives exactly (LD3) convolved with $\mathcal L(A,B)$. In particular both marginals of $\nu$ are zero and the image of $\nu$ under $(x,y)\mapsto x-y$ is zero by (LD7).

**Step 3. A nonnegative primitive, proved.** The measure $\nu$ has support in $[0,2]^2$ and both marginals are zero. Its distribution function $\lambda_\nu$ is continuous since each probability law in (LD3) has continuous marginals. It vanishes outside $[0,2]^2$. For each real $d$ one has
$$
 \int_{-\infty}^\infty \lambda_\nu(x,x+d)\,dx
 =-\int\max(u,v-d)\,\nu(du,dv)=0\,.
 \tag{LD8}
$$
For the first equality integrate through a fixed bound above $2+|d|$ and use the zero total mass. For the second use $\max(u,v-d)=u+(v-u-d)^+$ and the preceding marginal and difference identities.

Put $R(x)=\mathbb P(H>x)$ for $x\geq0$. This function is nonincreasing, convex and at most $(1-x)^+$. Indeed the density of $H$ on $(0,1)$ has a nonincreasing version
$$
 \sum_{j\geq1}\mathbb E\left[\mathbf1_{\{T\geq j\}}(1+S_{j-1}-x)^+\right]
$$
by the triangular density of the last increment and $S_{j-1}\leq0$ on the indicated event. Integrating this density gives convexity of $R$, and its endpoint values are one and zero.

By symmetry in the two coordinates take $d\geq0$. Expanding (LD3) by conditioning on $U$ gives, for $x\geq0$,
$$
 \lambda_\nu(x,x+d)=\min(x,1)(1-x-d)^+
 -\int_0^{\min(x,1)} R(x-u)R(x+d-u)\,du\,.
 \tag{LD9}
$$
This is zero for $d\geq1$. For $0\leq d<1$ it is nonpositive when $x\geq1-d$. On $[0,1-d]$ its derivative is
$$
 1-d-2x-R(x)R(x+d)\,.
$$
This derivative is concave since the product of two nonnegative nonincreasing convex functions is convex. For the latter fact apply convexity to both factors, multiply the upper bounds, and use that the differences of the two factors at the endpoints have the same sign. The derivative starts nonnegative by $R(d)\leq1-d$, so the function in (LD9) first increases and then decreases on this interval, allowing empty or constant pieces. It starts at zero. Thus along the whole line the only possible sign change is from nonnegative to nonpositive. Its total integral is zero by (LD8). Every cumulative integral from the left is therefore nonnegative. This proves $K_\nu\geq0$ by (LD4), and (LD8) gives support in $[0,2]^2$. Continuity follows from continuity and compact support of $\lambda_\nu$.

Finally $K=\mathcal L(A,B)*K_\nu$ by (LD4) and Fubini. This gives nonnegativity, continuity and the stated bounds by the exponential tails of $A,B$. The same exponential bound holds for $\lambda=\lambda_\Delta$ by convolution with $\lambda_\nu$. The directional derivative $(\partial_x+\partial_y)K$ equals $\lambda$ by (LD4), and $\partial_x\partial_y\lambda=\Delta$ by the definition of the distribution function. This proves (LD5).

## Scope

For the fixed Busemann field of [01, Corollary 2](../../main/results/01-moments/proof.md) choose $a=\sqrt{12}(\mu_1-1/2)>0$ to match the horizontal mean. The calculation above concerns independent boundaries used as a reference only. It supplies a local signed correction at one update. It does not establish any independence of the actual boundary process or solve [05, (B4)](../../main/results/05-slab/proof.md).
