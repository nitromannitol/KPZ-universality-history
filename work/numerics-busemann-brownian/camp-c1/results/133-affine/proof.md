# Affine initial heights, the bias of a maximum and a spread estimate

Use i.i.d. real vertex weights of finite absolute moment of order $r>5$ and essential supremum mass strictly below $p_c$. All the estimates apply uniformly to the original weights and to the truncations in [115](../115-tail/proof.md), for sufficiently large cutoff. Write $f(v)=g(v,1-v)$, $b(d)=\max_v(f(v)-dv)$, $I_d$ for its set of maximizing fractions, and
$$
              m(d,h)=\operatorname{diam}\bigcup_{|u-d|\le h} I_u .
$$
Suppress any truncation subscript. Use the affine start $H^0_j=dj$ in the arriving recursion of [132](../132-finite-depth/proof.md). For $t\ge1$ and station zero at layer $t$ let $K_t(d)$ denote the set of displacements $z$ of all maximizing initial stations $-z$. Define
$$
         U(t,d,h)= t^\alpha/h+t h\,m(d,h)
                             \qquad(0<h\le1).
\tag{AF1}
$$

**Theorem 1.** Take $2/r<\alpha<1$. Uniformly on compact intervals of $d$, and for any contact $v\in I_d$,
$$
 \begin{split}
       \mathbb E|H_0^t-t b(d)| &\le C U(t,d,h),\\
       \mathbb E\max_{z\in K_t(d)} |z-tv|&\le C U(t,d,h)/h,\\
                               t h &\le C U(t,d,h)^3 .
 \end{split}\tag{AF2}
$$
More generally if the affine spatial variance bound
$$
              V_t(k)\le C k\,t^{a},\qquad t,k\ge1,
\tag{AF3}
$$
holds uniformly for $d$ in all compact intervals for an exponent $0\le a<1$, one may take any $a<\alpha<1$ in (AF2).

**Corollary 2.** When $r>6$, the shape has locally Hölder continuous derivative of every positive order
$$
                      \eta<\frac{r-6}{2(r+2)}
\tag{AF4}
$$
in the open unit interval, uniformly also over the truncations. In particular $\sup_v|f'(v)|$ need only be bounded on an enlarged compact subinterval in this assertion. Under (AF3) with $a<1/3$ one may take any positive $\eta<(1-3a)/(2(1+a))$.

We prove the more general assertion and use (FD2) of 132 with $a=2/r$. The affine profile at a later time does not have the same law as at the start. We estimate its bias by comparing a maximum at time $2t$ to two at time $t$, and its centered fluctuation by comparing two stations at the same time.

## 1. Preliminaries

Let $L_t(z)$ be the maximum continuation score from $-z$ to zero, counting the $t$ arriving weights in the slab after the input. In this section write
$$
 \begin{split}
      A_t(d)&=\max_{0\le z\le t}\{L_t(z)-dz\}=H_0^t,\qquad
      F_t(d)=\mathbb E A_t(d),\\
      G_t(d)&=t b(d)-F_t(d),\qquad X_t(d)=A_t(d)-F_t(d),\\
      Y_t(d)&=G_t(d)+\mathbb E|X_t(d)|.
 \end{split}
$$
Profiles at additional labels use the same weights. The shape and the bounds of (T2) in 115 apply by reversing the time coordinate and station signs, so that the terminal vertex becomes the counted starting one. In particular for some $\rho<1$,
$$
               0\le G_t(d),\qquad Y_t(d)\le C t^\rho .
\tag{AF5}
$$
For the upper bound, on the event of (T2) every path maximum for fixed endpoints differs from $t f(z/t)$ by at most $Ct^{1-\epsilon}$. The discretization of the maximum of $f(w)-dw$ costs $O(1)$ after multiplying by $t$, since 115 places the contacts uniformly in the interior and concavity gives a uniform Lipschitz bound there. The exceptional event in (T2) has probability at most $Ct^{2-r+2r\epsilon}$ for small $\epsilon>0$. The absolute maximum of path scores has second norm at most $Ct^{1+2/r}$ by the largest absolute weight in the cone. Thus the exceptional expectation has the required strictly sublinear bound by Cauchy–Schwarz. Finally $F_{2t}(d)\ge2 F_t(d)$ by optimizing the last slab with affine initial profile and using independence and spatial translation at the selected station for the first slab. Iterating and using $F_t(d)/t\to b(d)$ proves the nonnegativity.

For a fixed contact $v$ and $\mathcal E=\{d,d-h,d+h\}$, comparison at $d-h$ for $z\ge tv$ and $d+h$ for $z<tv$ gives
$$
       h\max_{z\in K_t(d)}|z-tv|
           \le t h m(d,h)+ G_t(d)+2\max_{e\in\mathcal E}|X_t(e)|.
\tag{AF6}
$$
Indeed at $d-h$ the candidate has gained $hz$, and the corresponding increase of $t b$ is at most $th(v+m(d,h))$. At $d+h$ use the other extreme contact. Drop the nonpositive terms $-G_t(d\pm h)$ in the resulting inequalities.

## 2. The bias

Write $m=m(d,h)$, $G=G_t(d)$ and $D=\max_{e\in\mathcal E}\mathbb E|X_t(e)|$. In the split at layer $t$ of the $2t$-step problem, let
$$
          Z_j=H^t_j-dj-F_t(d)
$$
come from the first slab. Let $R_z=L'_t(z)-dz$ and $A'_t(e),X'_t(e)$ come from the second slab. For all $z$,
$$
  R_z-A'_t(d)\le0,\qquad
  R_z-A'_t(d)\le -h|z-tv|+thm+G+2\max_{e\in\mathcal E}|X'_t(e)|.
$$
The second comparison uses the same path at the neighboring tilt, as in (AF6), and does not require that $z$ maximize at $d$. Multiply the second bound by $0<\lambda\le1$ and add $1-\lambda$ times the first. Let $j_0$ be a nearest integer to $-tv$. By the maximum over the cut and $\mathbb E Z_{j_0}=0$,
$$
 \begin{split}
  2G-G_{2t}(d)
     &=\mathbb E\max_{0\le z\le t}( Z_{-z}+R_z-A'_t(d))\\
     &\le\mathbb E\max_{|j-j_0|\le t}
         \{Z_j-Z_{j_0}-\lambda h|j-j_0|\}
            +\lambda(h+thm+G+6D).
 \end{split}\tag{AF7}
$$

For $1\le b\le 2t$ the second moment of $\max_{|j-j_0|\le b}|Z_j-Z_{j_0}|$ is at most $C t^a b\log^2(2b)$ by (AF3). Round the radius up to a power of two and decompose the increments by dyadic subdivision on each side. The largest absolute increment of any fixed subdivision level has second moment at most the sum of the level's second moments, bounded by $C t^a b$. Sum the second norms over levels. On the shell of distances in $[b/2,b]$ the expected positive excess above $\lambda h b/2$ is therefore at most $C t^a\log^2(2t)/(\lambda h)$. Sum over dyadic $b$ to bound the first term of (AF7) by $C_\lambda t^\alpha/h$, since $\alpha>a$. Thus for each $\varepsilon>0$,
$$
        G_t(d)\le\tfrac12 G_{2t}(d)+C_\varepsilon U(t,d,h)
                                             +\varepsilon(G+D).
\tag{AF8}
$$

## 3. The centered part

We claim, with the same notation and arbitrary $\varepsilon>0$,
$$
               \mathbb E|X_t(d)|\le C_\varepsilon U(t,d,h)
                                                +\varepsilon(G+D).
\tag{AF9}
$$
At stations $0,3R$ let $X(0),X(3R)$ denote the centered affine outputs at time $t$, with $R$ a positive integer. If both have maximizing starts within distance $R$ of the respective points $-tv,3R-tv$, their selected paths are vertex disjoint. Use a common rule for parents in the affine evolution, so that meeting implies identical ancestors from there back to the initial cut. Thus for $w>0$, $u\in\mathbb R$,
$$
 \mathbb P(X(0)>u+w)\le \mathbb P(X(0)>u)^2
       +C t^a R/w^2+2\,\mathbb P\big(\max_{z\in K_t(d)}|z-tv|>R\big).
\tag{AF10}
$$
Indeed the second error on the right covers both displacements. By (AF3) the first error covers the absolute difference of the centered outputs above $w$. Otherwise the two strict exceedances of $u$ are witnessed on disjoint sets of weights by the two paths. Use the disjoint occurrence bound for strict increasing path tests in [92, Lemma 4.2](../92-full/tex/paths.tex), which allows general product weights by the quantile approximation in that proof.

Let $a_0$ be a median of $X(0)$. For $y>0$ put $P(y)=\mathbb P(X(0)>a_0+y)$, $Q(y)=\mathbb P(X(0)\le a_0-y)$. Use (AF10) with $w=y/8$ and $u=a_0+7y/8$ or $u=a_0-y$. With $E(y)$ denoting the two errors at these parameters we get
$$
        P(y)\le\tfrac12 P(7y/8)+E(y),\qquad
        Q(y)\le\tfrac23 Q(7y/8)+E(y).
\tag{AF11}
$$
For the second inequality first obtain $2Q(y)-Q(y)^2\le Q(7y/8)+E(y)$ and use $Q(y)\le1/2$.

Choose $B\ge1$ and
$$
             R=\min\{t+1,\ \lceil 2 t m+2G/h+4By/h\rceil\}.
$$
Then the probability in (AF10) is at most $\sum_{e\in\mathcal E}\mathbb P(|X_t(e)|>B y)$ by (AF6), and vanishes if the cap determines $R$. For $y_0=L t^\alpha/h$, $L\ge1$, integrate the errors over $y\ge y_0$. The displacement terms cost at most $6D/B$. Up to $y=t$, when $y_0<t$, use $R\le1+2tm+2G/h+4By/h$, and above $t$ use $R\le t+1$. The integral of the first error is at most
$$
       C t^a\left(\frac{1+tm+G/h}{y_0}
                       +\frac{B\log(2t)}{h}+1\right)
                    \le C_B U(t,d,h)+C G/L .
$$
Since $(2/3)(8/7)<1$, integrating (AF11) and bounding the part below $y_0$ by $2y_0$ bounds $\mathbb E|X(0)-a_0|$ by a constant times $y_0$ plus both integrated errors. The centered first norm is at most twice this quantity. Choosing $B,L$ sufficiently large proves (AF9).

## 4. Iteration

By (AF8)–(AF9), allowing a smaller error coefficient in both, for every $\epsilon_1>0$
$$
       Y_t(d)\le \tfrac12 Y_{2t}(d)+C_{\epsilon_1}U(t,d,h)
                                  +\epsilon_1\max_{e\in\mathcal E}Y_t(e).
\tag{AF12}
$$
Take an initial radius $h/2$ at the central label $d$ and use (AF12) recursively. On the doubled-time branch multiply the current radius by $2^{-\delta}$ with $0<\delta<1-\alpha$. On the other branch move to the maximizing label with the time unchanged and halve the radius. Every label interval tested stays in the original $[d-h,d+h]$. Indeed the sum of displacements on the label branches with their geometric bounds, plus the current radius, is at most $h$. Hence in (AF1) we may always replace the contact diameter by the original $m(d,h)$, keeping the current time and radius in the other factors. For these enlarged costs the doubled branch increases the bound by at most $2^\sigma$ where $\sigma=\max(\alpha+\delta,1-\delta)<1$. The label branch increases it at most twice. Take $\epsilon_1$ sufficiently small that
$$
            2^{\sigma-1}+2\epsilon_1<1,\qquad
                  2^{\rho-1}+\epsilon_1<1 .
$$
The total weighted costs sum geometrically, bounded by $C U(t,d,h)$. By (AF5) the total residual at depth $n$ is at most $C t^\rho(2^{\rho-1}+\epsilon_1)^n$, tending to zero. This proves the first estimate of (AF2) and $Y_t(d)\le C U(t,d,h)$. The labels $d\pm h/2$ can be bounded using radius $h/2$ inside $[d-h,d+h]$. Thus (AF6) at step $h/2$ gives the second assertion of (AF2).

## 5. Testing the terminal set

For clarity we give the concentration test with a bounded function, since the height estimate just obtained is in first norm. Write $U=U(t,d,h)\ge1$. Choose fixed low and high thresholds $a_0<a_1$ with $\mathbb P(W>a_0)<p_c$, $p_1=\mathbb P(W\ge a_1)>0$, uniform over high cutoffs. Write $\Delta=a_1-a_0$. By the path bound in [93, §4](../93-bounded/proof.md), with probability at least $1-Ce^{-ct}$ every path back from the terminal visits at least $ct$ of the counted vertices with weight at most $a_0$. Only the indicators at those thresholds enter the argument.

For each vertex $z$ in the dependence cone on layers $1,\ldots,t$, let $\kappa_z$ be the initial station obtained by following the common rule for maximizing parents backwards. This uses only weights strictly before the layer of $z$, since the weight at $z$ is common to the two options. Let $J$ be the integer interval of radius $C_0 U/h$ about $-tv$, and define
$$
      Z=\sum_z {\bf1}_{\kappa_z\in J}
                          ({\bf1}_{W_z\ge a_1}-p_1).
$$
All summands have mean zero and are pairwise orthogonal by conditioning on earlier layers, and at a given layer using independence of the weights there. At any one layer the sum of marking probabilities over the whole line is $\#J$ by spatial translation of the affine evolution. Therefore $\mathbb E Z^2\le C t U/h$.

Choose $C_0$ large so that with probability at least $3/4$ both the terminal ancestor is in $J$ and $|A_t(d)-tb(d)|\le C_0 U$ by the first two estimates. Let $\phi$ clip the centered height about $tb(d)$ to $[-C_0 U-\Delta,C_0 U+\Delta]$. In the expectation of $\phi(A_t(d)-tb(d))Z$ resample just the tested weight in each term. The conditional covariance equals one half the expectation of the product of the two changes times the unchanged marking indicator. This product is nonnegative by monotonicity. On the specified event, select the maximizing path from the terminal. Every visited site with $W_z\le a_0$ is marked. If the independent new weight is at least $a_1$, the old path gives a gain of at least $\Delta$, preserved up to that amount in the clipped test. The threshold indicator increases by one. Summation and the path bound give for large $t$
$$
          c t \le \mathbb E\big[\phi(A_t(d)-tb(d))Z\big]
                           \le C U\sqrt{t U/h}.
$$
This proves the third inequality in (AF2). Bounded $t$ pose no issue since $U\ge1$ and $h\le1$.

## 6. The derivative

Suppose $a<\alpha<1/3$. By (AF2),
$$
             c(t h)^{1/3}\le t^\alpha/h+t h\,m(d,h).
$$
Choose the integer $t=\lceil L h^{-4/(1-3\alpha)}\rceil$ with $L$ a sufficiently large fixed constant. The first term can be absorbed, so
$$
          m(d,h)\ge c'(t h)^{-2/3}
                         \ge c'' h^{2(1+\alpha)/(1-3\alpha)} .
\tag{AF13}
$$
For two points $v_1<v_2$ on a compact interior interval with strictly decreasing supporting slopes $d_1>d_2$, take the midpoint label and $h=\min(1,(d_1-d_2)/4)$. By concavity every contact in the tested band belongs to $[v_1,v_2]$. All slopes there lie in a common compact set by 115 and interior concavity. Thus (AF13) gives the asserted Hölder bound, also for slope gaps above four by boundedness of the slopes. Differentiability is already available by [117, §1](../117-limits/proof.md) and 93 for the finite cutoffs. Under (AF13) it also follows by the same argument at a single point with two putative distinct supporting slopes. Letting $\alpha$ approach $a$ proves Corollary 2 for every strictly smaller exponent, and $a=2/r$ gives (AF4).

The factor $t^\alpha/h$ in (AF1) is where the moment range matters in this argument. With $\alpha\ge1/3$ it cannot be absorbed against $(th)^{1/3}$ uniformly as $h\downarrow0$. The finite-height bounds in (AF2) still hold for every $r>5$. They give neither strict concavity nor a Brownian limit on their own.
