# Strict concavity by inserting two short connections

Let the real i.i.d. vertex weights have a finite absolute moment of order $r>5$, with mass at the essential supremum strictly below the critical probability for directed site percolation. The mass is zero for an unbounded upper tail. Let $g$ denote the homogeneous last-passage shape in two dimensions. As in [115](../115-tail/proof.md) and [117](../117-limits/proof.md), write
$$
 f(v)=g(v,1-v),\qquad b(d)=\max_{0\le v\le1}(f(v)-dv),\qquad
 I_d=\arg\max_{0\le v\le1}(f(v)-dv),\qquad
 m(d,h)=\operatorname{diam}\bigcup_{|e-d|\le h} I_e .
$$

**Theorem.** Uniformly on each compact set of slopes,
$$
             m(d,h)\le \frac{C}{\log(1/h)}\qquad(0<h<1/2).
\tag{SC1}
$$
In particular $f$ is strictly concave on $[0,1]$. Its derivative on the interior and the unique contact at each slope are continuous strictly decreasing inverses of one another. The bounds hold with common constants also for all sufficiently large integer two-sided truncations of any one such law.

We use four previous estimates. The ordinary all-pairs error (SQ1) of [134](../134-ordinary/proof.md) controls an exceptional event, and the individual variance (SL1) of [148](../148-variance-log/proof.md) controls a grid of candidate paths. The stationary factor of [117](../117-limits/proof.md) is independent, in differences at its input, of the next ordinary layers. Its centered spatial increments satisfy the **lower** first moment bound (B11) of [138, Theorem 2](../138-bounded-theorem/proof.md) without a diffusive upper bound. We will only need $M=0$ there. The proof below does not use doubling of $m$, a variance upper bound on Busemann sums or a Brownian limit.

## 1. Deficit from a supporting plane

Work in the arriving convention in station and time. Each step increases time by one and changes station by zero or one. Its weight is at the arrival site. Let $F_n(j)$ be the expected optimal score for duration $n$, displacement $0\le j\le n$. This is unchanged by reversal to the convention omitting the final weight. Write
$$
   D(u)=b(d)+du-f(u),\qquad
   e_n(j)=n b(d)+dj-F_n(j).
$$
The sequence $F_n$ is concave by exchanging tails at the intersections of crossed paths, as in 134 §2. Since concatenation along a fixed direction is superadditive in expectation, $F_n(j)\le n f(j/n)$. By (SQ1),
$$
       nD(j/n)\le e_n(j)\le nD(j/n)+C\sqrt{n\log(2n)} .
\tag{SC2}
$$
All uses of (SQ1) below allow reversal of a whole finite slab, interchanging the two conventions. A slab restricted to the cone between fixed endpoints fits after this change in a square of side at most its duration.

For $0\le j'<j\le n$ put $k=j-j'$. In the stationary profile $H$ at slope $d$ compare input stations $0,k$ for the same output $j$ after $n$ steps. Given the input differences, the mean optimum is at least the larger of the two conditional means. Subtract $H_0(0)+n b(d)+dj$ and take expectation, using recovery and the mean of the stationary difference. This gives
$$
  0\ge\mathbb E\max\{-e_n(j),Z_k-e_n(j')\},
                 \qquad Z_k=H_k(0)-H_0(0)-dk .
$$
Since the two deficits are nonnegative, (B11) implies
$$
                    e_n(j)+e_n(j')\ \ge\ c\sqrt k
                                      \qquad(k\ge k_0).
\tag{SC3}
$$

Fix a small $h>0$. Put $\ell=\log(1/h)$, $H_*=h^{1/8}$ and
$$
  [a,b]=\operatorname{conv}\bigcup_{|e-d|\le h} I_e,\quad w=b-a,
       \qquad
  [a_*,b_*]=\operatorname{conv}\bigcup_{|e-d|\le H_*} I_e,\quad W=b_*-a_* .
$$
Here $b$ without an argument is the right endpoint of the first interval. These intervals lie in a common compact subinterval of $(0,1)$ by 115 §2. The extremes of each interval are contacts for the extreme labels in reverse order. The supporting inequalities at those contacts give
$$
   D(u)\le h w\quad(a\le u\le b),\qquad
   D(u)\ge H_*\,\operatorname{dist}(u,[a_*,b_*])\quad(0\le u\le1).
\tag{SC4}
$$
Indeed at $a,b$ compare to a contact at $d$ using the slopes $d+h,d-h$, respectively, then use convexity of $D$. Outside the larger interval use the supporting line at its near endpoint and nonnegativity of $D$ there.

It will suffice to work when $w\ge 1/\ell$. For $u\in(a,b)$ define
$$
   \rho(u)=\min(u-a,b-u),\qquad r(u)=\rho(u)/w,\qquad
   B_n=\max_{j/n\in(a,b)} r(j/n)\,\frac{e_n(j)}{\sqrt n},
$$
with zero for the empty maximum. In the range
$$
                 h^{-1/2}\le n\le h^{-3/2}                     \tag{SC5}
$$
we have $B_n\le C\sqrt\ell$ by (SC2)–(SC4).

## 2. An inequality using a grid at the middle layer

Take $\delta=1/1000$, $s=\lfloor\delta n\rfloor$ and $t=n-s$. We prove, for $n$ in (SC5) and $h$ sufficiently small,
$$
     B_n\le \tfrac34 B_{2t}+2\sqrt\delta\,B_s
                              +C\sqrt{\frac{W}{w\ell}} .
\tag{SC6}
$$
The two coefficients add to less than one. A velocity $u=j/n$ with $r(u)<n^{-1/4}$ already contributes at most $C n^{-1/4}\sqrt\ell$ by (SC2)–(SC4). Otherwise write $\rho=\rho(u)\ge n^{-1/4}/\ell$, and take $k$ to be a nearest integer to $su$. Then $p=(j-k)/t$ is in $(a,b)$ with $|p-u|\le 1/t$.

Start with two independent slabs of duration $t$ forming a passage from $0$ to $2(j-k)$, and let $i$ be the middle station of a chosen optimizer. Except for an event of probability at most $C n^{-1}\log^6(2n)$,
$$
                              |i/t-p|\le 2W .
\tag{SC7}
$$
Indeed if this fails, $i/t$ has distance at least $W$ from $[a_*,b_*]$. The sum of the two half shapes has deficit at least $t H_* W$ from the plane, while the full shape has deficit at most $2t h w$. By equality along the optimizer at least one of the three absolute passage errors from shape is at least $c n H_* W$. By (SQ1) the fourth norm of their supremum is at most $C\sqrt{n\log(2n)}$, including for the random middle station. Use $H_*\ge n^{-1/4}$ from (SC5) and $W\ge1/\ell$.

Insert two independent slabs of duration $s$ between the old slabs. Translate the last old slab by $2k$ stations and $2s$ units of time. Use as middle station $g$ of the new path the nearest multiple of $\lfloor s\rho/4\rfloor$ to $i+k$, with a fixed tie rule. Set $z=g-i-k$, so $|z|\le s\rho/8$. Connect $i$ to $g$ and then $g$ to $i+2k$ by optimizers in the inserted slabs, with displacements $k+z,k-z$. Both fractions are within $\rho/2$ of $u$ for small $h$, hence are feasible and have distance at least $\rho/2$ to the ends of $(a,b)$. The old paths and these two connections form a path from $0$ to $2j$ of duration $2n$. Call its score $Y$. All slabs use independent arriving layers, so the score is additive even across the three joins. Conditioning on the old slabs gives
$$
   \mathbb E Y\ge F_{2t}(2(j-k))+2s b(d)+2kd
                       - 2\max_{|z|\le s\rho/8} e_s(k+z),
\tag{SC8}
$$
where the maximum is over integers. The chosen grid station used no information from the two inserted slabs.

Retain only deterministic grid stations with $|g-j|\le 4nW$ and both $g/n,(2j-g)/n$ in $[\alpha,1-\alpha]$ for a sufficiently small fixed $\alpha>0$. Add $j$ to the list. The list has size at most $C W/\rho$. On (SC7) it contains the station used in $Y$. In fact $g-j=i-tp+z$, and both length-$n$ displacements include a connector with both fractions in a common interior compact and duration at least $\delta n/2$.

Let $G$ be the maximum over this list of the two optimal scores summed through the listed station. For each fixed $g$ the sum has expectation at most $2F_n(j)$ by concavity and variance at most $Cn/\log(2n)$ by (SL1). The first norm of the maximum absolute centered fluctuation is at most the square root of the sum of the variances. Consequently
$$
                     \mathbb E G\le 2F_n(j)
                             +C\sqrt{\frac{nW}{\rho\ell}} .
\tag{SC9}
$$
On (SC7) we have $Y\le G$. Everywhere $(Y-G)^+$ is bounded by the unrestricted optimal score in the new slabs minus the optimal score through $j$. The shape terms in this latter difference cancel by homogeneity. Its second norm is at most $C\sqrt{n\log(2n)}$ by (SQ1), since the full new slab still has the i.i.d. law. Cauchy–Schwarz and (SC7) give $\mathbb E(Y-G)^+\le C\log^{7/2}(2n)$, absorbed in the error of (SC9).

Combining (SC8) and (SC9) and cancelling the plane gives
$$
           2 e_n(j)\le e_{2t}(2(j-k))
                   +2\max_{|z|\le s\rho/8} e_s(k+z)
                   +C\sqrt{\frac{nW}{\rho\ell}} .
$$
Multiply by $r(u)/(2\sqrt n)$. The coefficient of $B_{2t}$ is at most $\sqrt{t/(2n)}\,\rho/(\rho-1/t)\le 3/4$ for small $h$, uniformly by the lower bound on $\rho$. The coefficient of $B_s$ is at most $2\sqrt{s/n}$. The error costs at most $C\sqrt{W/(w\ell)}$ because $\rho\le w$. Taking the maximum proves (SC6).

## 3. Iteration and the contradiction on wide intervals

Put $n_0=\lfloor1/h\rfloor$, $\lambda=3/4+2\sqrt\delta<1$. Apply (SC6) through $J=\lceil C_0\log\ell\rceil$ generations, with $C_0$ so large that $\lambda^J\le\ell^{-1}$. All lengths through this depth are in (SC5) for sufficiently small $h$, since each replacement multiplies the length by a factor between $\delta/2$ and $2$. The last generation contributes at most $C\lambda^J\sqrt\ell$. The errors sum geometrically. Thus
$$
                      B_{n_0}\le C\sqrt{\frac{W}{w\ell}} .
\tag{SC10}
$$
Choose $j',j$ nearest to $n_0(a+w/3),n_0(a+2w/3)$, respectively. Since $w\ge1/\ell$, both relative distances $r$ are at least $1/4$, and $j-j'\ge n_0 w/4\to\infty$. Applying (SC3) and then (SC10),
$$
                  c\sqrt w\le B_{n_0}
                          \le C\sqrt{\frac{W}{w\ell}} .
$$
We obtain $w^2\le C W/\ell$ whenever $w\ge1/\ell$ and $\ell$ is large enough, uniformly over the stated labels and truncations.

For $\Phi(\ell)=\ell\,m(d,e^{-\ell})$ this says
$$
          \Phi(\ell)\le\max\{1,C_1\sqrt{\Phi(\ell/8)}\} .
$$
Start on a bounded interval of positive $\ell$ where $\Phi(\ell)\le\ell$, then use induction on intervals increasing by a factor of eight, with a bound at least $1+C_1^2$. This proves (SC1), including the case $w<1/\ell$.

A nontrivial affine interval has an interior point and a supporting slope there, whose contact set would have positive diameter. This contradicts (SC1) as $h$ decreases to zero at that slope. Hence $f$ is strictly concave. Its differentiability from the theorem used in [117 §1](../117-limits/proof.md), the interior location of every contact from 115 and strict concavity give the remaining inverse assertions. In particular every interior direction is outside all flat edges. The upper fluctuation estimates needed for a joint Brownian limit remain separate.
