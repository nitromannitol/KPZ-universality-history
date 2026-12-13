# Affine height deviations on a specified interval of slopes

Use the real weight assumptions of [156](../156-young/proof.md) including all sufficiently large two-sided clips. Take $r>5$ with $\mathbb E|\omega|^r<\infty$. Let $H_i^e(t)$ be the affine arriving process with $H_i^e(0)=e i$, $A_t(e)=H_0^e(t)$, and $F_t(e)=\mathbb E A_t(e)$. Write
$$
         X_t(e)=A_t(e)-F_t(e),\qquad G_t(e)=t b(e)-F_t(e)
$$
with $b(e)=\max_v(f(v)-ev)$, $f(v)=g(v,1-v)$ and $v(e)$ the unique contact.

**Theorem 1.** Locally uniformly in the slope, the contact and second-difference bounds (SP1) of [153](../153-spread/proof.md) hold for every
$$
                  \nu>2r/(r-4).
\tag{AC1}
$$
Consequently $f'$ is locally Hölder of every positive order below $(r-4)/(2r)$ in the open unit interval. For every $\alpha>1/(r-1)$ there is $p>2$ such that
$$
        \|H_j^e(t)-H_0^e(t)-ej\|_p\le C\sqrt{|j|\,t^\alpha},
               \qquad t\ge1,\quad j\in\mathbb Z.
\tag{AC2}
$$
Take $p\le3$ and $1/(r-1)<\alpha<1$ with this property. Suppose
$$
     I=[e_0-h,e_0+h],\qquad 0<h\le1,\quad
     D\ge 1+t(v(e_0-h)-v(e_0+h)).
$$
On any compact range of the intervals $I$, for each $c>0$ there is a constant $C$ such that
$$
   \sup_{|e-e_0|\le h/2}
          \mathbb P\{|A_t(e)-t b(e)|>c D h\}
                           \le C\left(\frac{t^\alpha}{D h^2}\right)^{p/2}.
\tag{AC3}
$$
The bound is for each slope in the indicated half interval. It also applies to $H_i^e(t)-ei$ at any fixed station $i$.

## 1. Spread and spatial moments

Use (Y2) from 156 in (AF3) of [133](../133-affine/proof.md), with an exponent arbitrarily close to $1/(r-1)$ from above. The limiting exponent $2(1+a)/(1-3a)$ in (AF13) is $2r/(r-4)$, since $r>5$. The second differences and derivative conclusion follow as in 153 by integrating the contact velocities over the two outer half intervals and inverting the contact spread. This proves (AC1).

For (AC2) take $1/(r-1)<\alpha'<\alpha$. The bound holds at $p=2$ with exponent $\alpha'$ by (Y2). At $p=4$ the norm is bounded by $C\sqrt{t\log(2t)}$ by (FV9) of [152](../152-affine-variance/proof.md) at the two stations. Interpolating gives the assertion for $p$ sufficiently close to two and all $|j|\ge1$. The case $j=0$ is immediate.

## 2. Centers

Fix $c>0$. We can assume $t^\alpha/(D h^2)$ is smaller than any fixed positive constant needed below, by enlarging $C$ otherwise. For all $|e-e_0|\le 3h/4$,
$$
            G_t(e)+\mathbb E |X_t(e)|\le \epsilon_0 D h ,
                  \qquad G_t(e)\ge0 ,
\tag{AC4}
$$
where $\epsilon_0>0$ is a sufficiently small constant depending on $c$. Indeed use (AF2) of 133 with an exponent strictly between $1/(r-1)$ and $\alpha$, and slope radius $\delta h$ with $\delta\le1/4$. This gives upper bound
$$
                   C\big(t^\alpha/(\delta h)+\delta D h\big)
$$
with $C$ independent of $\delta$ by the uniform form of (AF2). First choose $\delta$, then the required smallness of the ratio. The sign is (AF5) of 133. Choose a median $a_e$ of $X_t(e)$. It satisfies $|a_e|\le2\epsilon_0 D h$. All constants below may depend on $c$. Take $\epsilon_0<\min(1,c)/100$.

## 3. An estimate at two stations

Let $B\ge 8$ be a constant to be fixed. For each $n\ge0$ put
$$
       I_n=\{e:|e-e_0|\le h(3/4-2^{-n-2})\},
                       \qquad \rho_n=h2^{-n-3}.
$$
For $e\in I_n$ the three labels $e,e\pm\rho_n$ belong to $I_{n+1}$. Write
$$
      P_e(y)=\mathbb P(X_t(e)>a_e+y),\qquad
      Q_e(y)=\mathbb P(X_t(e)\le a_e-y),\qquad y>0.
$$
At output zero let $K_t(e)$ consist of the displacements of all maximizing inputs. From (AF6) of 133,
$$
  \rho_n\max_{z\in K_t(e)} |z-t v(e)|
     \le \rho_n D+G_t(e)+2\max_{l=e,e\pm\rho_n}|X_t(l)|.
$$
Thus with
$$
              R=\left\lceil D+10 B(y+D h)/\rho_n\right\rceil
$$
the probability of a displacement outside this radius is bounded by
$$
         \sum_{l=e,e\pm\rho_n}
                   (P_l(B(y+D h))+Q_l(B(y+D h))).
\tag{AC5}
$$
Indeed (AC4) controls the means and medians when applying the display.

Apply (AF10) of 133 at separation $3R$, using the $p$th moment (AC2) instead of the variance. More explicitly the probability that $X_t(e)>u+w$ is at most the sum of
$$
       \mathbb P\{X_t(e)>u\}^2,\qquad
              C(t^\alpha R)^{p/2}w^{-p},\qquad
                    \text{twice the right side of (AC5)}.
\tag{AC6}
$$
In fact unless the centered height difference exceeds $w$ or one of the two winners leaves its indicated input window, the two strict tests at threshold $u$ are witnessed by disjoint paths. Use the same maximizing-parent rule throughout, so a meeting would imply a common starting station. The product bound on disjoint strict increasing path events applies as in 133. This argument holds even when $R>t$.

Fix $\theta=1-1/(20p)$, and use $w=(1-\theta)y$ with $u=a_e+\theta y$ and $u=a_e-y$ in succession. The first case bounds $P_e(y)$ by $P_e(\theta y)/2$ plus the errors of (AC6). The second gives
$$
           2Q_e(y)-Q_e(y)^2\le Q_e(\theta y)+\text{errors}
$$
so $Q_e(y)$ is at most $2Q_e(\theta y)/3$ plus the errors. Here both $P_e(y)$ and $Q_e(y)$ are at most one half for every $y>0$ even with atoms.

## 4. Iterating on the slope intervals

Use
$$
   w_*(y)=t^{\alpha p/2}(D+y/h)^{p/2} y^{-p},\qquad
   N_n=\sup_{e\in I_n,\ y>0}\frac{P_e(y)+Q_e(y)}{w_*(y)}.
$$
At each fixed choice of $t,h,D$ the $N_n$ have a common finite bound by the $p$th moments of the finite affine maxima, uniformly on the compact. We have $w_*(\theta y)\le\theta^{-p}w_*(y)$ and, for $y'=B(y+D h)$,
$$
                       w_*(y')\le B^{-p/2} w_*(y).
$$
For instance $w_*(y')/w_*(y)\le(y'/y)^{-p/2}$ for $y'\ge y$. Since $R\le C B2^n(D+y/h)$, the median comparisons prove
$$
       N_n\le \tfrac23\theta^{-p} N_n
                    + C B^{p/2}2^{np/2}+C B^{-p/2} N_{n+1}.
$$
The first coefficient is strictly less than one. Absorb it and take $B$ large enough that the new coefficient of $N_{n+1}$ is less than $2^{-p/2-1}$. Iteration gives $N_0\le C$ independently of $t,h,D$. By (AC4), the event in (AC3) is covered by the two median tails at $cDh/2$. At that argument $w_*$ equals a constant times $(t^\alpha/(D h^2))^{p/2}$. This proves (AC3). $\square$
