# Product marginals and a signed comparison at one corner

Use i.i.d. uniform $[0,1]$ vertex weights. Write $m=1/2$, $\sigma^2=1/12$ for their mean and variance. In this note $d\in\mathbb R$ is an arbitrary signed slope. The following statements are author claims.

## The marginals

Let $W,W'$ be independent weights, and take a walk starting at zero with independent increments of law $W-W'$. Write $H$ for its first strictly positive height. Choose $c>0$ by
$$
 \sigma(c-c^{-1})=d,\qquad
 \alpha=\sigma c,\quad \beta=\sigma/c .
$$
Let $P,N$ be independent sums of independent copies of $H$ with independent geometric numbers of terms on $\{0,1,\ldots\}$ of means $c,c^{-1}$, respectively. Use the empty sum convention. Let $A=W_1+P$ and $B=W_2+N$ with all four ingredients independent and $W_1,W_2$ uniform. For a fresh independent weight $W$ and $D$ of law $A-B$ independent of $W$, put
$$
 I=W+D^+,\qquad J=W+D^-,\qquad D^-=(-D)^+ .
$$

**Proposition 1.** Proved. The first positive height exists almost surely, lies in $(0,1]$ and has mean $\sigma$. The laws just defined satisfy
$$
 D^+\stackrel{\rm law}=P,\qquad D^-\stackrel{\rm law}=N,\qquad
 I\stackrel{\rm law}=A,\qquad J\stackrel{\rm law}=B,
 \qquad I-J\stackrel{\rm law}=A-B .
 \tag{PR1}
$$
In particular $\mathbb EI=m+\alpha$, $\mathbb EJ=m+\beta$, $\mathbb ED=d$ and $\operatorname{Cov}(I,J)=0$. Independence of $I,J$ fails, since the two marginals have unbounded support and their minimum is at most one.

Proof. Write $S_k$ for the walk and $T$ for its first strict ascending record time after zero. For $0<r<1$ use $F_r(u)=\mathbb E[r^T e^{\mathrm i u S_T}\mathbf1_{\{T<\infty\}}]$. A finite walk up to integer time $n$ has an almost surely unique maximum. Splitting at its maximizing time gives
$$
 \frac{1}{1-r|\phi(u)|^2}
 =\frac{1}{1-F_r(u)}\frac{1}{1-F_r(-u)},\qquad
 \phi(u)=\mathbb E e^{\mathrm i u W}.
$$
Indeed the left side sums $r^n\mathbb E e^{\mathrm i u S_n}$ over $n\ge0$. In the first piece the endpoint is a strict ascending record, allowing time zero. The transform summed over all such records is $\sum_{j\ge0} F_r(u)^j$ by restarting the independent increments at each record. This follows by summing over the successive finite record times, even before almost sure finiteness is known. The second piece stays strictly below its initial height after the split. Reversing the order of its increments makes its endpoint a strict descending record. Symmetry gives the other factor. Independence at each prescribed split time and absolute convergence justify multiplication.

At $u=0$ this gives $1-F_r(0)=\sqrt{1-r}$, proving finiteness of $T$ by letting $r\uparrow1$. For $\chi(u)=\mathbb E e^{\mathrm i u H}$, the same limit now gives
$$
 (1-\chi(u))(1-\chi(-u))=1-|\phi(u)|^2.
 \tag{PR2}
$$
The first crossing is at most one, so expansion at zero yields $(\mathbb EH)^2=\sigma^2$. Finally the transforms of $P,N$ are
$$
 p(u)=(1+c(1-\chi(u)))^{-1},\qquad
 q(u)=(1+c^{-1}(1-\chi(u)))^{-1}.
$$
Since $\mathbb P(P>0)+\mathbb P(N>0)=1$, there is a signed variable having positive and negative parts of those respective laws. Its transform is $p(u)+q(-u)-1=|\phi(u)|^2p(u)q(-u)$ by (PR2). This is the transform of $A-B$, proving (PR1). The means follow by the geometric counts. Comparing the two variances of the difference gives zero covariance, since the marginals have finite moments of all orders.

**Proposition 2.** Proved. For some $\lambda_+,\lambda_->0$ and finite $C>1$ depending only on $d$, the densities of $A,B$ on the positive half-line satisfy
$$
 C^{-1}e^{-\lambda_+ x}\le f_A(x)\le C e^{-\lambda_+ x},\qquad
 C^{-1}e^{-\lambda_- x}\le f_B(x)\le C e^{-\lambda_- x}
 \tag{PR3}
$$
almost everywhere. Write
$$
 \nu_0=\mathcal L(A,B),\qquad \nu_1=\mathcal L(I,J),\qquad
 \nu_p=(1-p)\nu_0+p\nu_1\quad(0\le p\le1)
$$
with the scalar $p$ here distinct from the transform above. For $0\le p\le1/2$ their pair densities have the uniform bounds
$$
 C^{-1}e^{-\lambda_+ a-\lambda_- b}\le f_{\nu_p}(a,b)
 \le C e^{-\lambda_+ a-\lambda_- b}\qquad(a,b>0)
 \tag{PR4}
$$
almost everywhere, increasing $C$ as needed. All these pair laws give the same density for the difference, comparable on $\mathbb R$ to $e^{-\lambda_+ x^+-\lambda_- x^-}$.

Proof. For $P$ write $\rho=c/(1+c)$, so its geometric number $G$ of summands has $\mathbb P(G\ge k)=\rho^k$. There is a unique $\lambda_+>0$ with $\rho\mathbb E e^{\lambda_+ H}=1$. Let $T_x$ be the first index at which an independent sequence of positive $H$ summands has sum strictly greater than $x\ge0$. Under the probability law on the summands with density $\rho e^{\lambda_+ H}$ with respect to their original law, the index is still finite almost surely. By summing over its possible values we obtain
$$
 e^{-\lambda_+(x+1)}\le\mathbb P(P>x)
 =\mathbb E\rho^{T_x}
 =\mathbb E_{\rm tilted} e^{-\lambda_+(H_1+\cdots+H_{T_x})}
 \le e^{-\lambda_+x}.
$$
For $x>1$, $f_A(x)=\mathbb P(x-1<P<x)$ almost everywhere by the independent uniform summand. It is at most $\mathbb P(P>x-1)$, and at least $(1-\rho)\mathbb E\rho^{T_{x-1}}$ by requiring $G=T_{x-1}$, with the null equality at $x$ omitted. Each $H$ has no atoms by the continuous walk increments and the countable choice of $T$. For $0<x<1$ use the positive atom $\mathbb P(P=0)$ and the upper bound one. The same proof for $N$ gives the second part of (PR3). Integrating the product density of $A,B$ along the line of fixed difference gives the asserted bounds on $f_D$. The change of variables from $(D,W)$ to $(I,J)$ has absolute determinant one on the two sign regions. Its density is $f_D(a-b)\mathbf1_{\{0<\min(a,b)<1\}}$. This is bounded above by a constant times $e^{-\lambda_+ a-\lambda_- b}$ because the minimum there is bounded. The product component of weight at least $1/2$ gives the lower bound in (PR4).

## A signed comparison with a fixed kernel

**Proposition 3.** Proved. There is a nonnegative continuous function $U$ supported in $[0,2]^2$, independent of $d$ and positive on some open subset of $(0,1)^2$, with the following property. For constants $L,C_0,R$ and
$$
 F(a,b)=\max(L-b,C_0,R-a),\qquad u=L-C_0,\quad v=R-C_0 ,
$$
we have
$$
 \int F\,d(\nu_1-\nu_0)=-\mathbb E U(v-P,u-N).
 \tag{PR5}
$$
If any one or two of the three alternatives are missing the integral is zero. For any fixed $M\ge1$ there is $\delta(d,M)>0$ such that
$$
 \inf_{1\le u,v\le M}\mathbb E U(v-P,u-N)\ge\delta(d,M).
 \tag{PR6}
$$

Proof. Define a signed measure $\Lambda$ by
$$
 \Lambda=\mathcal L(W+H_1,W)+\mathcal L(W,W+H_2)
     -\mathcal L(W+H_1,W+H_2)-\mathcal L(W_1,W_2),
 \tag{PR7}
$$
where the $H_i$ are independent copies of $H$, independent of the weights, and $W_1,W_2$ are independent. Its marginals vanish, as does its image under taking the difference, the latter by (PR2). The pair difference measure $\nu_1-\nu_0$ is the convolution of $\Lambda$ with the independent law of $(P,N)$. In fact its Fourier transform is
$$
 \phi(x+y)(p(x)+q(y)-1)-\phi(x)\phi(y)p(x)q(y)
 =p(x)q(y)\big[\phi(x+y)(1-(1-\chi(x))(1-\chi(y)))-\phi(x)\phi(y)\big],
$$
where the bracket is exactly the transform of (PR7).

Let $M_0(a,b)=\Lambda(({-\infty},a]\times({-\infty},b])$. This is continuous and supported in $[0,2]^2$ since its component measures have continuous coordinate marginals and its own marginals vanish. Put
$$
 U(a,b)=\int_0^\infty M_0(a-r,b-r)\,dr.
 \tag{PR8}
$$
The integral of $M_0$ on every complete line $a-b=h$ is zero. To check this for fixed $h$, use coordinates $x,y$ under the signed measure $\Lambda(dx,dy)$. Integrating $M_0(t+h,t)$ in $t$ up to a sufficiently large constant $T'$ gives the integral of $T'-\max(x-h,y)$. This has zero integral because $\max(x-h,y)=y+(x-y-h)^+$, the marginals vanish and so does the difference image. Here Fubini is justified by bounded support and the finite threshold interval. This proves the line assertion and hence compact support of $U$ in $[0,2]^2$.

For a direct sign calculation write $\overline F_H(y)=\mathbb P(H>y)$ for $y\ge0$. It is a mixture of the functions $(1-y/b)_+^2$ with $0<b\le1$. Indeed, on a step from height $-z$ with no previous positive height, a crossing can occur only for $0\le z<1$. The tail of $W-W'$ at $z$ is $(1-z)^2/2$. Given the pre-step data and a crossing, the excess above $z$ has the displayed tail with $b=1-z$. Summing the crossing probabilities over all possible first crossing steps gives the claimed mixture. Thus the tail is nonnegative, nonincreasing, convex and bounded by $(1-y)_+^2$.

For $h,y\ge0$ the signed distribution function is
$$
 M_0(y+h,y)=y(1-h-y)_+
 -\int_{(y-1)^+}^y\overline F_H(w+h)\overline F_H(w)\,dw.
 \tag{PR9}
$$
To see this, add and subtract $\mathcal L(W,W)$ in (PR7). The difference of its distribution function with that of independent uniforms is the first term. The other three terms together with the negative common pair give minus the probability that both thresholds are crossed by adding $H_1,H_2$ to the common $W$ below the smaller threshold. This gives the second term. If $h\ge1$ both terms vanish. Otherwise on $0<y<1-h$ the ratio $M_0(y+h,y)/y$ is
$$
 1-h-y-\int_0^1\overline F_H(h+sy)\overline F_H(sy)\,ds .
$$
It is concave, since a product of two nonnegative, nonincreasing convex functions is convex. For the latter fact apply both convexity inequalities and then use that the two changes between the endpoints have the same sign. The ratio at zero by continuity is $1-h-\overline F_H(h)\ge0$. Hence the ratio is nonnegative on an initial interval and nonpositive thereafter. For $y\ge1-h$ the expression (PR9) is nonpositive. The integral over the whole line is zero, so every cumulative integral from the lower end is nonnegative. Symmetry in the two coordinates proves $U\ge0$ everywhere. At $h=1/2$ the limiting ratio at zero is strictly positive. This gives the required open subset where $U>0$.

Finally use
$$
 F(a,b)=C_0+(u-b)^++(v-a)^+
       -\int_0^\infty\mathbf1_{\{a<v-r,\ b<u-r\}}\,dr .
$$
The first three terms integrate to zero under the signed difference of laws. The last gives (PR5) by the convolution identity and continuity of the marginals. If $L$ or $R$ is absent the test uses at most one coordinate. If $C_0$ is absent, a linear term and a function of the difference suffice. All cases then have integral zero. Each positive interval in $(0,\infty)$ has positive probability under both $P,N$, by the geometric counts and the density contribution of $H$ on $(0,1)$ from the first walk step. Thus the expectation in (PR6) is strictly positive throughout the compact set by the open subset already exhibited. Continuity gives a positive minimum.
