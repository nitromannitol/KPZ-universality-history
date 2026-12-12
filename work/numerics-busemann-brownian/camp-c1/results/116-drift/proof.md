# Changing the drift of the Brownian input

Use [93](../93-bounded/proof.md) through [114](../114-oblique/proof.md) for bounded i.i.d. weights with mass at the top endpoint strictly below $p_c$. Put
$$
 f(v)=g(v,1-v),\qquad b(d)=\max_{0\le v\le1}(f(v)-dv).
$$

**Theorem 1.** Locally on $\mathbb R\setminus\{0\}$ the function $b$ is $C^{2,\eta}$ for some $\eta>0$, with $b''>0$. Locally on $\{v\in(0,1):f'(v)\ne0\}$ the function $f$ is $C^{2,\eta}$, with $f''<0$. In particular, on compact sets of nonzero labels the scales of [96](../96-geometry/proof.md) satisfy
$$
                  c T^{1/3}\le A_T\le C T^{1/3},\qquad
                  c T^{2/3}\le W_T\le C T^{2/3}.
 \tag{F1}
$$

All assertions below have uniform constants on a compact interval of nonzero labels, allowing a fixed small enlargement. Write $v=v(d)$ for the unique contact, so $b'=-v$ by the supporting inequalities and continuity. As in 96 use arriving weights in station and time, and let $H_j$ denote the stationary input at time zero, $Z_j=H_j-H_0-jd$. We use $D=D(d)>0$ from 114 and $B$ for a two-sided standard Brownian motion pinned at zero independent of the evolution. Constants $c,C,\alpha,\theta,\eta$ may change, remaining strictly positive. The notation $P(u)$ in bounds below means $C(1+u)^C$, also allowed to increase a finite number of times.

The method has three steps. We obtain a power error for the expected maximum of the stationary profile plus arbitrary offsets on a finite interval. This permits replacement by Brownian motion in the variational formula for a range of drifts. Next we show that this formula after replacement has uniformly positive second derivative at zero in the natural units. Finally we compare second differences on nested intervals, using a larger interval for the Brownian approximation than for the differentiation.

## 1. Uniform replacement of a profile

For real $n\ge2$, $R\ge2$, and any nonempty finite subset $I$ of $[-Rn,Rn]\cap\mathbb Z$ with arbitrary real offsets $a_i$ we claim
$$
 \left|\mathbb E\max_{i\in I}\{a_i+Z_i/\sqrt n\}-
        \mathbb E\max_{i\in I}\{a_i+\sqrt D\,B(i/n)\}\right|
                    \le P(R)n^{-\alpha}.
 \tag{F2}
$$
The same estimate holds conditionally for random offsets and sets independent of the profile and the Brownian motion.

First record a version of [113, (C4)](../113-comparison/proof.md). For a bounded function $\varphi$ of finitely many heights invariant under adding a constant, suppose
$$
 |\varphi(h)-\varphi(h')|\le k^{-1/2}\sum_l t_l|h_l-h'_l|,
       \qquad t_l\ge0,\quad \sum_l t_l\le1,\qquad |\varphi|\le1.
$$
For $i<j$ at distance $k$ the conclusion is
$$
 \left|\mathcal D_{ij}(\varphi)-\delta(d)\mathbb E\varphi(H)\right|
                    \le C k^{-\alpha},\quad 0<\alpha<1/2 .
 \tag{F3}
$$
Indeed [113, §§1–4](../113-comparison/proof.md) compare the masses at the first report independently of the test. In §5 the ordinary filling with the lower support endpoint costs at most $CT_0 k^{-1/2}$ by the displayed Lipschitz estimate. For the extra change in the displaced profile the argument there bounds the integral of the change at each individual test station by $C\log k$ on the retained mass. Multiply by $t_l k^{-1/2}$ and sum. The test on the report is still bounded by one, and the omitted mass bounds and mass limit are unchanged. This verifies (F3) with the same uniformity. For a test with both displayed bounds multiplied by a constant, multiply the error by that constant.

### 1.1. Smooth functions of several averages

Take $L\ge2$ and $m\le L$. For $1\le a\le m$ let $\psi^a_j$ be supported on $|j|\le Ln$, bounded by one in absolute value, with $c^a_j=\psi^a_{j-1}-\psi^a_j$ satisfying
$$
 \sum_j|c^a_j|\le L,\qquad
 \sup_j |c^a_j|+\sum_j|c^a_{j+1}-c^a_j|\le L/n .
$$
Set $J_j=H_{j+1}-H_j$ and
$$
 Y_a=\frac1{\sqrt n}\sum_j\psi^a_j(J_j-d),\qquad
 \Sigma_{ab}=\frac{D}{n}\sum_j\psi^a_j\psi^b_j .
$$
For $F$ a bounded $C^2$ test of this vector with itself and every first and second partial derivative bounded by one, we have
$$
 \left|\mathbb E[Y_a F(Y)]-\sum_b\Sigma_{ab}\mathbb E\partial_b F(Y)\right|
                    \le P(L)n^{-\alpha}.
 \tag{F4}
$$

We give the details because the number of coordinates will grow. Apply [94, (AR4)](../94-rectangles/proof.md) with height test $F(Y)$, multiply by $\psi^a_j/\sqrt n$ and sum over $j$. On the ordered edge changing coordinate $j$, at fraction $s$ the change in $Y_b$ is
$$
 e^b_{j,s}=n^{-1/2}\left(\sum_{l<j}c^b_l J_l+s c^b_j J_j\right),
        \qquad \|e^b_{j,s}+d\psi^b_{j-1}/\sqrt n\|_4\le P(L)/n .
$$
Indeed the centered partial sum before scaling costs at most $C(L/n)\sqrt{Ln}$ in fourth norm by summation by parts using $\|Z_l\|_4\le C\sqrt{|l|}$ from 114, and the last term costs $CL/n$. Also $\sum_{l<j} c^b_l=-\psi^b_{j-1}$. Taylor expansion against $J_j$ thus gives on the left
$$
 \mathbb E[Y_a F(Y)]-
 \frac{d^2}{n}\sum_{b,j}\psi^a_j\psi^b_{j-1}\mathbb E\partial_b F(Y)
             +O(P(L)n^{-1/2}).
$$
The quadratic remainder per $j$ before the outside factor is bounded by $C\|J_j\|_2\sum_{b,b'}\|e^b\|_4\|e^{b'}\|_4\le P(L)/n$. The linear approximation costs the same order. We replaced $\sum_j\psi^a_j\psi^b_{j-1}J_j$ in the first derivative term by its mean at second norm cost at most $P(L)\sqrt n$, by the variation bound on this product and another summation by parts.

On the right we obtain
$$
 \frac1n\sum_{b,j<l}(\psi^a_j c^b_l-\psi^a_l c^b_j)
                \mathcal D_{jl}(\partial_b F(Y)).
$$
Use (F3) on every summand. The height Lipschitz coefficients before the $k^{-1/2}$ factor can be taken to be $\sqrt{k/n}\sum_{b'}|c^{b'}_i|$ at station $i$, and $k\le 2Ln+2$. Their sum is at most $P(L)$. The total error is at most
$$
 \frac{P(L)}{n^2}\sum_{k\le2Ln+2}n k^{-\alpha}\le P(L)n^{-\alpha}.
$$
The sum of the signed coefficients over $j<l$ for a fixed $b$ is $\sum_j\psi^a_j(\psi^b_j+\psi^b_{j-1})$. Replacing $\psi^b_{j-1}$ by $\psi^b_j$ in each main term costs $P(L)/n$ by the variation bound. Since $d^2+2\delta(d)=D$, this proves (F4).

Let $G$ be an independent Gaussian vector with covariance $\Sigma$ and zero mean. For any $C^3$ function $\Phi$ with derivatives of orders one through three bounded by $M\ge1$,
$$
          |\mathbb E\Phi(Y)-\mathbb E\Phi(G)|\le M P(L)n^{-\alpha}.
 \tag{F5}
$$
Differentiate $\mathbb E\Phi(\sqrt t\,Y+\sqrt{1-t}\,G)$ for $0<t<1$. Apply (F4) conditionally on $G$ to each first derivative as a function of $Y$, with loss factor $M$. The main term is $\tfrac12\sum_{a,b}\Sigma_{ab}$ times the respective expected second derivatives. It cancels the Gaussian term by integration by parts, valid also for singular covariance by writing $G$ as a linear image of independent normals. The remaining bound is $M P(L)n^{-\alpha}/\sqrt t$, which integrates. Endpoints follow by the gradient bound and finite first moments.

### 1.2. From averages to maxima

Partition the interval into integer blocks of length $h=\lceil n^{1-\tau}\rceil$ with $0<\tau<1/4$, allowing shorter end blocks. On each block meeting $I$ retain a station maximizing the deterministic offset. For each retained station $i$ replace $Z_i/\sqrt n$ by
$$
           \frac1{h\sqrt n}\sum_{l=0}^{h-1}(Z_{i+l}-Z_l).
$$
Apply the identical two changes on the Brownian side. The cost in expected maximum in either case is at most $C(Rn^\tau)^{1/4}\sqrt{h/n}$. Indeed fourth norms of maximal oscillations on each enlarged block of length $3h$, and on the block at zero, are at most $C\sqrt{h/n}$ after scaling. This follows from the fourth norm increment bounds by dyadic subdivision, since the cost at level $s$ is at most $C2^{s/4}2^{-s/2}\sqrt{h/n}$. Take a fourth moment sum over at most $C Rn^\tau$ blocks. The retained station has the largest offset there, so even arbitrary variation of the offsets incurs no further cost.

The new variables on the profile side have the form $Y_a$, with $\psi^a$ the average of signed indicators of the intervals from $l$ to $i+l$ on increment indices, excluding the larger endpoint. Thus $c^a$ is the difference of two uniform masses on $h$ consecutive indices, and $L=C R n^\tau$ suffices for all conditions of §1.1. The Brownian variables are exactly the corresponding $G_a$. Approximate the maximum by
$$
      \Phi(y)=\lambda^{-1}\log\sum_{a=1}^m\exp(\lambda(a_{i(a)}+y_a)),
        \qquad\lambda=n^\tau,
$$
where $i(a)$ is the retained index. The error is at most $\lambda^{-1}\log m$ and all indicated derivatives are bounded by $C(1+\lambda)^2$ by differentiating the normalized exponential weights. In (F5) the loss is at most $P(R)n^{C_0\tau}$ with $C_0$ fixed independently of $\tau$. Choose $\tau$ sufficiently small that $C_0\tau<\alpha/2$. The oscillation loss is at most $C R^{1/4} n^{-\tau/4}$. This proves (F2) after decreasing the exponent.

## 2. The drift experiment

At a large integer time $T$ take $A=A_T$, $W=W_T=A^2$, so $T=W/m(d,1/A)$ with $m(d,r)=v(d-r)-v(d+r)$ by [95](../95-doubling/proof.md). Choose an integer $j$ nearest $vT$. Let $K_i=K_{0,T}(i,j)$ be the arriving path optimum centered at $(d,b(d))$ of 96. Only $j-T\le i\le j$ are feasible. For $|z|\le z_0$ with fixed $z_0>0$ small, set
$$
 C_T(z)=\frac{T}{A}\left(b(d+z/A)-b(d)+\frac{j}{T}\frac zA\right).
$$
Update a stationary profile of slope $d+z/A$ with independent weights for $T$ layers. Its expected increment from $(0,0)$ to $(j,T)$ is $(d+z/A)j+b(d+z/A)T$. Thus, writing $Z'_i$ for the input centered at that slope,
$$
             C_T(z)=\mathbb E\max_i\{K_i/A+Z'_i/A+z i/W\}.
 \tag{F6}
$$
By [96, (G3)](../96-geometry/proof.md) and the exponential bound for full pieces ending near the center, for a stretched exponential $X\ge1$ we have
$$
                K_i/A\le X-c|i|/W.
 \tag{F7}
$$
Here and below the fixed rounding of $j$ is absorbed in constants. By (G4) there, $K_i/A$ has bounded absolute moments of every fixed order for $|i|\le2W$, uniformly for large $T$. For this last conclusion one may also use (G4) at increasing $L\ge3$ until $T=C L^P$, using the deterministic bound $C T$ on the complement at the last admissible $L$. By (G2) the three sites $0,\pm\lfloor W\rfloor$ and any fixed larger multiple of $W$ are feasible for all sufficiently large $T$.

Take $z_0<c/4$. Restrict (F6) to $|i|\le RW$, $R\ge2$. The expected loss is at most $C_N R^{-N}$ for each fixed $N$. Indeed on a shell $lW\le|i|\le2lW$, $l=R,2R,\ldots$, the gain over the value at zero is at most
$$
         \left(X+|K_0|/A+\max_{|i|\le 2lW}|Z'_i|/A-cl/2\right)^+ .
$$
The first three terms together have $p$-norm at most $C_p\sqrt l$ for each $p>2$, by 114 and dyadic subdivision. Their excess has mean at most $C_p l^{1-p/2}$. Sum over the shells. Now (F2) applies on the restricted set, independently of $K$. Replace $D(d+z/A)$ in the resulting expression by $D=D(d)$ using its Hölder continuity from 114, its positive lower bound on our compact and the Brownian maximum bound $C\sqrt R$. We obtain
$$
 \begin{split}
 G_{T,R}(z)&=\mathbb E\max_{\substack{|i|\le RW\\j-T\le i\le j}}
       \{K_i/A+\sqrt D\, B(i/W)+z i/W\},\\
 \sup_{|z|\le z_0}|C_T(z)-G_{T,R}(z)|
        &\le C_N R^{-N}+P(R)A^{-\alpha}.
 \end{split}\tag{F8}
$$

### 2.1. Smoothness and strict positivity

Uniformly in $T$ large and $R\ge2$,
$$
 G_{T,R}''(0)\ge c_0>0,\qquad
 \sup_{|z|\le z_0}(|G_{T,R}''(z)|+|G_{T,R}'''(z)|)\le P(R).
 \tag{F9}
$$
In fact project $\sqrt D\,B(x)$ on the random variable
$$
 Z_R=\frac{\sqrt D}{2R}(B(R)-B(-R)).
$$
On $[-R,R]$ it has the form $U_R(x)+x Z_R$ with $Z_R$ independent of $U_R$ and Gaussian of variance $D/(2R)$, by covariance and joint Gaussianity. Condition on $K,U_R$. As a function of the residual slope $Z_R+z$ the maximum is $R$-Lipschitz. Convolving its bounded derivative with the Gaussian density gives the asserted smoothness and upper bounds, since the first two density derivatives have first norms bounded by $C\sqrt R$ and $C R$. All expectations are finite by (F7), the value at zero and the Brownian maximum inequality.

For the **lower** bound use the projection on $[-2,2]$ even for larger $R$. Put $a(x)=\max(-2,\min(x,2))$ and $Z=Z_2$. For all real $x$ we have
$$
             \sqrt D\,B(x)=U(x)+a(x)Z,
$$
where the whole process $U$ is independent of $Z$. Write $X(z,t)$ for the largest maximizing location $x=i/W$ in the restricted maximum with Brownian term $U(x)+a(x)t$ and extra drift $zx$. Almost surely the maximum at fixed $z$ and random $t=Z$ is unique since the independent Brownian differences have continuous distributions for any two distinct sites. Differentiation gives $G_{T,R}'(z)=\mathbb E X(z,Z)$ by the Lipschitz bound. For $h>0$,
$$
              X(h,t)\ge X(0,t+h)\ge X(0,t).
$$
The differences of the respective objectives are $h(x-a(x))$ and $ha(x)$, both nondecreasing in $x$, so choosing the largest maximizer gives both comparisons including ties.

There is a fixed $M<\infty$ such that with probability at least $1/2$ over $K,U$, simultaneously
$$
                X(0,M)\ge1/2,\qquad X(0,-M)\le-1/2 .
 \tag{F10}
$$
Indeed the maximum of $K_i/A+U(i/W)$ has a uniformly tight upper tail by (F7) and the bounded-in-probability supremum over $\mathbb R$ of $U(x)-c|x|$. The latter follows from the Brownian maximal inequality over dyadic intervals and the bound $|a(x)Z|\le2|Z|$. The values at $\pm\lfloor W\rfloor/W$ have tight lower tails by (G4) and the Gaussian bounds. Choose a constant bounding these three one-sided quantities on an event of probability $1/2$. The slopes $a$ at the displayed sites are at least $3/4$ and at most $-3/4$ respectively for large $T$, whereas on $x<1/2$ the slope is at most $1/2$ and on $x>-1/2$ it is at least $-1/2$. Choosing $M$ sufficiently large proves (F10).

The density of $Z$ has a positive uniform lower bound on $[-M-1,M+1]$. For $0<h<1$, integrate the nonnegative difference $X(0,t+h)-X(0,t)$ there against this lower bound. The Lebesgue integral of the difference is at least $h(X(0,M)-X(0,-M))$, by the two end intervals and monotonicity. Taking expectation proves $G_{T,R}'(h)-G_{T,R}'(0)\ge c_0 h$, which gives (F9).

## 3. Second differences

Write
$$
            L(d,h)=\frac{b(d+h)+b(d-h)-2b(d)}{h^2}.
$$
Fix $\lambda>0$ so small that $2\lambda<\alpha/2$ for the error in (F8). Take $R=A^\beta$ with $\beta>0$ sufficiently small that the polynomial in (F8) costs at most $C A^{\alpha/4}$ and the one in (F9) at most $C A^{\lambda/2}$. Choose $N$ large enough that $\beta N\ge\alpha$. For any
$$
             \tfrac14 A^{-1-\lambda}\le h\le 4 A^{-1-\lambda}
$$
use (F8) at $0,\pm Ah$, divide the second difference by $(Ah)^2$, and apply Taylor's formula in (F9). The linear $j$ term cancels. For some $\theta>0$,
$$
          \frac{T}{A^3} L(d,h)=G_{T,R}''(0)+O(A^{-\theta}).
 \tag{F11}
$$
Indeed the errors are bounded by $C A^{2\lambda-3\alpha/4}$ and $C A^{-\lambda/2}$. The main term is bounded below uniformly.

Every sufficiently small $h>0$ is in such a range together with **all** $h'\in[h/2,h]$ at the same integer $T$. Set $A_*=h^{-1/(1+\lambda)}$, $T_*=A_*^2/m(d,1/A_*)$ and use $T=\lceil T_*\rceil$. Then $1\le A_T/A_*\le(T/T_*)^{1/2}$ by monotonicity of $m$, tending to one uniformly. Thus
$$
       \sup_{h/2\le h'\le h}\left|\frac{L(d,h')}{L(d,h)}-1\right|
                    \le C h^{\theta/(1+\lambda)} .
 \tag{F12}
$$
At any sufficiently small fixed $h_0>0$, $L(d,h_0)$ is continuous, finite and strictly positive on the compact, since the derivative $-v$ is strictly increasing there. Multiply (F12) along a dyadic sequence from $h_0$, taking $h_0$ small enough that each relative error is below $1/2$. The sum of errors is finite uniformly. This gives a limit $l(d)$ bounded above and away from zero uniformly, and (F12) between successive dyadic arguments yields
$$
                    |L(d,h)-l(d)|\le C h^\kappa,\qquad
                         \kappa=\theta/(1+\lambda)>0.
$$
As $b$ is Lipschitz, $L(\cdot,h)$ is $C h^{-2}$-Lipschitz. Using $h=|d-d'|^{1/(2+\kappa)}$ for nearby labels shows that $l$ is Hölder continuous. It equals $b''$ in distributions by testing the differences against compactly supported smooth functions and moving the differences to the test. Integrating the continuous $l$ twice gives a classical twice continuously differentiable function differing from $b$ by an affine function on each such interval. This proves the claim on $b$. Inverting $v(d)=-b'(d)$ yields $f''(v(d))=-1/l(d)$ with local Hölder continuity. Finally $m(d,r)\asymp r$ locally uniformly. In (G1) this gives (F1).

This argument uses the positive lower bound for $D$ and the power comparison on a neighborhood of the label. It does not extend a bound to zero by continuity alone.
