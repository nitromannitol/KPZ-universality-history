# Curvature on the full open set and the exceptional labels under one spatial hypothesis

Use the law and notation of [204](../204-conditional-brownian/proof.md) with $\mathbb E|\omega|^r<\infty$, $r>5$, and the top mass hypothesis. Let $U\subset\mathbb R$ be open. Assume **only (UM1)** of [139](../139-one-moment/proof.md) locally on $U$, that is, for some locally uniform $p>2$,
$$
                    \|H_k-H_0-d k\|_p\le C\sqrt k \quad(k\ge1).
$$
This is an additional hypothesis on the stationary field. Use $v(d)=-b'(d)$, the unique contact, and $m(d,h)=v(d-h)-v(d+h)$. Write $v(U)$ for the corresponding set of horizontal fractions.

**Theorem.** The function $b$ is locally $C^{2,\eta}$ on $U$ for some locally positive $\eta$, with $b''\ge0$. Define
$$
             E=\{d\in U:b''(d)=0\},\qquad U_+=U\setminus E .
$$
Then $U_+$ is open and dense in $U$. For every interior direction with $v\in v(U_+)$ all the conclusions (CB2)–(CB4) of 204 hold, and $f$ is locally $C^{2,\eta}$ with strictly negative second derivative there. In particular the joint Brownian conclusion with positive finite rates holds for Lebesgue almost every $v\in v(U)$, and more precisely
$$
              \dim_{\rm H} v(E)\le 1/(r-4).
                                                                  \tag{RL1}
$$
If $r>6$ then $E$ is empty. For any $r>5$, locally uniformly at all $d\in E$ we have for each $0<\delta<r-5$,
$$
             c h^2\le m(d,h)< h^{r-4-\delta}
                           \quad\text{at all sufficiently small }h.  \tag{RL2}
$$
Here and below the smallness threshold may depend on $\delta$. At every label in $U$ we also have a universal, locally uniform linear upper bound $m(d,h)\le C h$.

## 1. Passing a test at a single radius

Use the compact-subset conventions of [206](../206-single-radius/proof.md). Fix $0<\delta<r-5$, put $\nu=r-4-\delta>1$ and take $\kappa>0$ as in (SR2). Write
$$
      F_d(u)=b(d+u)+b(d-u)-2b(d)=u^2 L(d,u)
                   =\int_0^u m(d,s)\,ds\qquad(u\ge0).
$$
This is a differentiable convex function with derivative $m(d,u)$ since $b$ is convex and differentiable. Consider any sufficiently small $h>0$ such that $m(d,h)\ge h^\nu$. At every $x\in[h/2,2h]$, take $a=h^{1+\kappa/2}\le h/4$ in
$$
      \frac{F_d(x)-F_d(x-a)}{a}
                  \le m(d,x)\le
      \frac{F_d(x+a)-F_d(x)}{a}.
$$
On the right and left use (SR2), incurring an error at most $C L(d,h) h^{2+\kappa}/a$. The quadratic term gives $(2x\pm a)L(d,h)$. Thus
$$
             \left|\frac{m(d,x)}{2x L(d,h)}-1\right|
                               \le C h^{\kappa/2}.             \tag{RL3}
$$
In particular for sufficiently small fixed $h_0$ and all $h\le h_0$ passing this one test,
$$
       m(d,h/2)\ge\tfrac12(1-C' h^{\kappa/2})m(d,h)
                                 >(h/2)^\nu .                \tag{RL4}
$$
We choose $h_0$ uniformly small on the compact so the coefficient exceeds $2^{-\nu}$. The inequality can now be iterated at every subsequent dyadic radius. By (SR2) the successive ratios of $L$ differ from one by a summable sequence, with each error less than $1/2$. Take logs and use (SR2) also between adjacent radii. The limit $l(d)=\lim_{u\downarrow0}L(d,u)$ is positive and finite at this label, and
$$
       |l(d)/L(d,h)-1|\le C h^\kappa,\qquad
                c\,m(d,h)/h\le l(d)\le C\,m(d,h)/h           \tag{RL5}
$$
whenever $h\le h_0$ passes. The last assertion uses (RL3). The estimates do not require a uniform lower bound on the initial $L$ at a passing radius.

## 2. Including all labels

If no radius $h\le h_0$ passes, $0\le L(d,h)\le m(d,h)/h<h^{\nu-1}$ gives the same limit with $l(d)=0$. More generally, at any failed radius $h\le h_0$ the set of passing radii in $(0,h]$, if nonempty, has a largest element $s<h$. Indeed it is relatively closed away from zero by continuity. It satisfies $m(d,s)=s^\nu$ by maximality and continuity. Then (RL5) implies $l(d)\le C s^{\nu-1}$. In every case, at a failed radius
$$
                    l(d)+L(d,h)\le C h^{\nu-1}.               \tag{RL6}
$$
At the fixed $h_0$, $L(d,h_0)\le1/h_0$ and $m(d,h_0)\le1$ since $0\le v\le1$, so (RL5)–(RL6) yield a uniform upper bound on $l$. In (RL5) decrease $h_0$ if needed to make the first error at most $1/2$. Consequently
$$
                |L(d,h)-l(d)|\le C h^{\min(\kappa,\nu-1)}
                                  \quad(0<h\le h_0) .         \tag{RL7}
$$
As in 205 §4, the Lipschitz constant of $L(\cdot,h)$ is at most $4h^{-2}$. Balancing this bound against (RL7) gives a positive local Hölder exponent for $l$. Testing the second differences of $b$ against smooth compactly supported functions identifies $l=b''$ in distributions, hence classically by integration of the continuous $l$ on each subinterval. This proves the asserted regularity and the upper bound on $m$ by integrating $b''$.

The limit is independent of $\delta$. In particular (RL5) excludes every passing radius below the uniform threshold for any label with $b''=0$. The lower bound in (RL2) is (UM2) in 139. If $r>6$, choose $\nu>2$ and obtain a contradiction at every such label for small $h$. The set $U_+$ is open by continuity, and dense in $U$ since $b'=-v$ is strictly increasing by [149](../149-strict/proof.md).

## 3. Directions and the theorem of 204

On a compact subset of $U_+$ with a slight enlargement, $b''$ has a uniform positive lower bound. Thus $m(d,h)\ge c h$ there for all sufficiently small $h$. This verifies the second bound in (CB1) on $U_+$, since $\nu>1$. Its first bound is the assumed spatial estimate. Now 204 gives all claimed process assertions. The inverse derivative of $v=-b'$ gives the local shape regularity and strict inequality for $f''$.

For (RL1), cover a fixed compact subset of labels in $U$ by at most $C/h$ intervals of length $h$. In each interval containing an exceptional label of the compact, take such a label $d$. The image under $v$ of all points in that interval lies in the image of $[d-h,d+h]$, of diameter $m(d,h)<h^\nu$ at small $h$ by (RL2). For any $s>1/\nu$ the sum of the $s$ powers of these diameters tends to zero. Use a countable exhaustion of $U$ by compact sets and let $\delta\downarrow0$ to get (RL1). Since the bound is strictly below one, the image has zero Lebesgue measure. This does not assert that $E$ itself has zero Lebesgue measure in slope coordinates. $\square$
