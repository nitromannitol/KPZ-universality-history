# A uniform bound on the number of near-maximizers

Use the iid uniform weights on $[0,1]$, the up-right passage $L$ omitting its terminal vertex, $f(p)=g(p,1-p)$ and the direction $t=t_*$ from [01, (M2)](../../results/01-moments/proof.md). The required inputs are

* the concentration and bias estimate [01, (M3)](../../results/01-moments/proof.md),
* a supporting tangent satisfying $f(p)\le f(t)+f'(t)(p-t)-(p-t)^2$ for $0\le p\le1$ as in [01](../../results/01-moments/proof.md),
* local Hölder continuity of $f'$ on $(0,1)$, as follows from the derivative conclusion of [20, Step 7](../../results/20-profile/proof.md) using $f(p)=(1-p)G(p/(1-p))$.

All claims below are conditional on these inputs. Only the last input here depends on [19](../../results/19-tilts/proof.md).

Let $y_j=(j,T-j)$ for $0\le j\le T$, $T\ge1$ an integer. Define $B=B_t$ by the point-to-point limit. Put
$$
 N_T(u)=\#\{j:B(0,y_j)-L(0,y_j)\le u\},\qquad u\ge0.
$$
The score deficit in braces is nonnegative. Write $\mathcal K_T$ for the set of terminal sites $y_j$ reachable from zero by steps on which $B<1$.

**Theorem 24. Author proof pending checks of the inputs and of the argument.** For some finite $C$ and all $u\ge0$ and integers $T,k\ge1$,
$$
 \|N_T(u)\|_k\le C(1+u+k)^C,\qquad
 \|\#\mathcal K_T\|_k\le C(1+k)^C.
 \tag{INU1}
$$
These are unconditional bounds. The [polylogarithmic bound](competitors.md) from a change of variables on a whole cone works with arbitrary terminal data. In the stationary setting, we narrow the change to a region that all likely paths use. The cost of a rare deviation is paid by the same estimate with a larger tolerance, in an environment with the weights removed from a slab.

![Midpoint, two arms, and the deleted slab](uniform.svg)

The constraints on the two arms are imposed at increasing distances from the tested cut. A bad event at scale $d$ is measurable inside a slab of width $O(d)$ around the cut. The change of variables is concentrated on the incoming arm at distances in $[r/2,r)$.

## A finite problem with a deleted slab

Take the terminal $z=(\lfloor (T+R)t\rfloor,T+R-\lfloor (T+R)t\rfloor)$ with integer $R\ge T^2$. For an integer $h\ge0$, replace every weight at level $i$ with $|i-T|\le h$ by zero, with the convention that $h=0$ replaces no weights. Write $L_h$ for passage in this field. Let
$$
 \begin{split}
 P_h(j)&=L_h(0,y_j)+L_h(y_j,z),\qquad M_h=L_h(0,z),\\
 E_j(h,u)&=\{P_h(j)\ge M_h-u\},\qquad
 N(h,u)=\sum_{j=0}^T{\bf1}_{E_j(h,u)} .
 \end{split}
$$
An inaccessible terminal has score $-\infty$. For each accessible $j$, choose a maximizing path for $P_h(j)$ by a fixed ordering. The weights in the deleted slab continue to exist as independent uniforms in the underlying space.

For integers $H\ge h$, any full path loses at most $2H+1$ on passing from $h$ to $H$. In particular
$$
 E_j(h,u)\subset E_j(H,u+2H+1),\quad
 N(h,u)\le N(H,u+2H+1).
 \tag{INU2}
$$

## Directions on the two arms

**Step 1. Comparison of derivatives.** Fix a compact interval $J$ around $t$ in the interior of a larger compact interval $J'\subset (0,1)$. Write $a\in(0,1]$ for a Hölder exponent of $f'$ on $J'$. For $v\in J$, $p\in[0,1]$ put $D_v(p)=f(v)+f'(v)(p-v)-f(p)$. On a fixed neighborhood of $t$ contained in the interior of $J$, there is a constant $\delta_0>0$ such that
$$
 D_v(p)\le\delta_0 \quad\Longrightarrow\quad
 p\in J,\quad |f'(v)-f'(p)|\le C D_v(p)^{a/(1+a)} .
 \tag{INU3}
$$
For the first assertion use the strict tangent inequality at $t$, compactness and continuity. For the second take a step from $p$ opposite to the sign of $D_v'(p)$, of length $b |D_v'(p)|^{1/a}$. With fixed small $b>0$ it stays in $J'$ and the Hölder bound guarantees a decrease at least $b|D_v'(p)|^{1+1/a}/2$. Since $D_v\ge0$, (INU3) follows. Concavity and the strict tangent give
$$
 |p-t|\le |f'(p)-f'(t)|\qquad (p\in J)
 \tag{INU4}
$$
by comparing to the secant from $t$ to $p$.

**Step 2. Local events.** Let $r\ge 4$ be dyadic, with $r\le T/2$ and $r\ge C(1+h+u)^2$. For each $j$ and each dyadic $d\ge r/2$, let $\mathcal B_{j,d}$ include failure of any of the inequalities
$$
 |L(x,y)-g(y-x)|\le d^{3/4}
 \tag{INU5}
$$
for pairs $x\le y$ in the box $|x_1-j|\le 8d$, $|x_1+x_2-T|\le8d$ and the same constraints on $y$. These use the original weights. At $d=r$ also include failure of
$$
 S=\frac1r\sum_{s=r/2}^{r-1}\phi(\omega_{\pi(-s)})\ge c_0,\qquad
 \phi(q)=q(1-q),
 \tag{INU6}
$$
on any backwards path of $r$ steps from $y_j$, where $\pi(-s)$ is its site at distance $s$. The bad event is the union of just these failures. For universal $c_0>0$ small and all sufficiently large $r$,
$$
 \mathbb P(\mathcal B_{j,d})\le C e^{-c\sqrt d}.
 \tag{INU7}
$$
Indeed (M3) absorbs both the bias and a union over $O(d^4)$ pairs. For (INU6) use that $\mathbb P\{\phi(\omega)\le\epsilon\}\le4\epsilon$ for small $\epsilon$ and a union bound over $2^r$ paths and all subsets of at least $r/4$ of the $r/2$ sites with $\phi\le\epsilon$. Taking $\epsilon$ small and $c_0=\epsilon/4$ proves the claim. This event uses only levels within $8d$ of $T$.

**Step 3. Localization at a good terminal.** For $r$ as above sufficiently large, suppose $E_j(h,u)$ holds and none of $\mathcal B_{j,d}$ occurs. Then every maximizing path through $y_j$ for $P_h(j)$ satisfies
$$
 \big|\pi(-s)_1-j+st\big|\le C r^{1-b},\qquad
 r/2\le s<r,\qquad b=\frac{a}{4(1+a)}.
 \tag{INU8}
$$

To prove it, a subpath between any two points on the path has weight in $L_h$ at least the optimum between them minus $u$. Otherwise replacement improves the full score by more than $u$. Suppose a segment of length $m$ is split into fractions $\lambda,1-\lambda$ with $1/3\le\lambda\le 2/3$, and all three comparison pairs in (INU5) are available at a scale $d$ comparable to $m$. Let $v$ be the overall horizontal fraction and $p,q$ those in the two pieces. Comparing the three values and accounting for at most $2h+1$ deleted levels gives
$$
 \lambda D_v(p)+(1-\lambda)D_v(q)
 = f(v)-\lambda f(p)-(1-\lambda)f(q)
 \le C m^{-1/4}
 \tag{INU9}
$$
when $m\ge r/2$ and $v\in J$. Thus, when $v$ is in the neighborhood used in (INU3), either child fraction has derivative within $C m^{-b}$ of $f'(v)$.

First compare the outgoing segments from $y_j$ of lengths $R$ down to $T$. The fraction at $R$ differs from $t$ by at most $(T+1)/R\le2/T$, so its derivative differs by at most $C T^{-a}$. To compare nested lengths use ratios in $[3/2,3]$. More explicitly, to pass from an integer $n$ down to $\ell$ with $n\ge 3\ell/2$, take the lengths $\ell,2\ell,\ldots,2^k\ell,n$ in reverse, with $k$ the largest integer satisfying $3\cdot 2^k\ell/2\le n$. Each comparison is available in (INU5) by taking the dyadic $d$ just below or equal to the longer length. Here $R\ge T^2$ ensures the ratio. Next compare the outgoing and incoming lengths $T$ through $y_j$. Inequality (INU9) has the hypothesis on $v$, whereas now we know only the outgoing fraction. To justify it, write $p$ for that fraction and $q$ for the incoming fraction. The Jensen deficit $f((p+q)/2)-(f(p)+f(q))/2$ is still at most $C T^{-1/4}$ by the same comparison. It is strictly positive at $p=t$ for $q\ne t$, since equality would give a linear segment from $t$. Hence as $T$ grows, $p\to t$ forces $q\to t$ uniformly by compactness. Thus $v=(p+q)/2$ is in the needed neighborhood, and (INU3) applied twice bounds $|f'(p)-f'(q)|$ by $C T^{-b}$.

Finally apply the nested-length comparison on the incoming arm down to any given $s\in[r/2,r)$. We will always take $r\le T/2$, so the ratio is sufficient. In each chain the sum of $m^{-b}$ for the longer lengths is at most a fixed constant times the last length to power $-b$. The arguments indeed stay in the small neighborhood needed for the induction, since the total derivative change is $O(r^{-b})$ and (INU4) bounds the displacement from $t$. This proves (INU8).

## The moment recursion

**Step 4. Perturbation.** Let $x=1+h+u+k$, choose a large exponent $P$ fixed with $P b>3$, and choose $r$ dyadic with $A x^P\le r<2A x^P$ for a sufficiently large constant $A$. For $r>T/2$ use the trivial bound $N(h,u)\le T+1\le 2r+1$. Otherwise call $j$ good when none of its bad events in Step 2 occurs. Define $N_g$ to count good indices satisfying $E_j(h,u)$.

We claim, writing $H(h,u)=\|N(h,u)\|_k$ at fixed $T,R,k$, that
$$
 \|N_g\|_k\le 32kr+C(1+u)(kr)^{1/2}H(h,2u+3)^{1/2}.
 \tag{INU10}
$$
For each tested index change only the sites below level $T$ at distances $r/2\le s<r$ whose first coordinate $i$ satisfies
$$
 |i-j+st|\le C r^{1-b},\qquad |i-j|\le r,
$$
where $C$ is the constant from (INU8). These sites avoid the deleted levels. On them use $f_\gamma(q)=q+\gamma\phi(q)$ with $\gamma=\lambda/r$. By (INU6), $S$ for the chosen path through a good tested index lies in $[c_0,1]$. Use a partition into at most $C(1+u)$ intervals with a fixed $\lambda$ on each such that $\lambda S\in[u+1,u+2]$. Equal intervals of length at most $c_0/(u+1)$, and $\lambda=(u+1)/S_{\rm low}$ at the lower endpoint of each, suffice. The maps are increasing bijections since $\gamma\le1/2$. The chosen path gains between $u+1$ and $u+2$ by (INU8). At the original field the inverse map lowers it by at most $u+3$, using $0\le q-f_\gamma^{-1}(q)\le \gamma\phi(q)+\gamma^2/4$ and $r\gamma^2/4\le1$. Moreover the sum of the squared coefficients over the whole changed set is at most
$$
 C(1+u)^2r^{-b}\le C.
$$

Apply this simultaneously at $k$ ordered tested indices at mutual distances at least $8r$. A path through the cut at distance at least $2r$ from every tested index avoids all changes. For any tuple and fixed choice of its $k$ interval labels, let $E$ denote the event that the tuple consists of good indices counted by $N(h,u)$ in those intervals, and let $F$ denote the simultaneous deterministic bijection. The same Cauchy–Schwarz and log determinant comparison as [in (INE5)](competitors.md) gives
$$
 \mathbb P(E)^2\le e^{Ck}\mathbb P(F(E))\mathbb P(F^{-1}(E)).
$$
Here all events depend only on the finite field of paths used for $P_h$ and the sets of changed sites, apart from the good conditions. For those conditions one can condition on all sites outside the changed sets and apply the integral argument on those sets. Equivalently, one can truncate Step 2 to $d\le 2R$ throughout.

For fixed interval labels, summing $\mathbb P(F(E))$ over the tuples costs at most $k!(4r+1)^k$. Indeed every tested index beats the old maximum in the changed field. Repeatedly select a largest score of that field and remove indices within $4r$. This determines the tuple up to a permutation and distances less than $2r$, since each selection removes the whole $2r$ neighborhood of one tested index while leaving all other tested indices. For the inverse images the sum is at most $\mathbb E N(h,2u+3)^k$, since the original paths through those indices each lose at most $u+3$ and the maximum cannot increase. Cauchy–Schwarz over the tuples and summation over the interval labels bound the $k$th moment in (INU10), using that $N_g\ge32kr$ provides at least $(N_g/2)^k$ separated ordered tuples. With the stated separation, each choice forbids at most $16r$ other choices including itself.

**Step 5. Cost of failures.** If a counted index is bad, use (INU2) with $H=8d$ at each possible scale of failure. Pointwise
$$
 N(h,u)^k\le N_g^k+
 k\sum_{d\ge r/2}\sum_j
    {\bf1}_{\mathcal B_{j,d}}{\bf1}_{E_j(8d,u+16d+1)}
                 N(8d,u+16d+1)^{k-1},
$$
where $d$ is dyadic. Indeed $N^{k-1}$ times the number of bad counted indices is at least $N^k-N_g^k$ divided by $k$. The bad event is independent of the other factors in its summand because the entire slab has been deleted. Summing over $j$ and using (INU7), we obtain
$$
 H(h,u)\le \|N_g\|_k+
 C\sum_{d\ge r/2} e^{-c\sqrt d/k} H(8d,u+16d+1).
 \tag{INU11}
$$
The factor $k^{1/k}$ is bounded. The crucial feature is that no factor $T$ appears.

**Step 6. Closing the recursion.** For $Q>P+4$ fixed, put
$$
 K=\sup_{h,u} \frac{H(h,u)}{(1+h+u+k)^Q}.
$$
This is finite for fixed $T,R,k$ by the trivial bound. For $d\ge r/2$ one has $1+8d+u+16d+1+k\le C d$ and $k\le (2d/A)^{1/P}$. Choose $A$ so large that
$$
 C\sum_{d\ge r/2} e^{-c\sqrt d/k}(Cd)^Q\le 1/2
$$
uniformly, by $P>2$. The trivial case $r>T/2$ costs at most $C_A x^P$. In the other case, use (INU10) and (INU11), the bound $1+h+(2u+3)+k\le4x$ and $kr\le 2Ax^{P+1}$. Dividing by $x^Q$ and taking the supremum gives
$$
 K\le C_{A,Q}(1+\sqrt K)+K/2.
$$
Thus $K$ is bounded independently of $T,R,k$, proving the asserted polynomial moment estimate for $N(0,u)$.

## The stationary counts

**Step 7. Passing to the limit.** For fixed $T$, along $R\to\infty$ all $T+1$ deficits $M_0-P_0(j)$ converge almost surely to $B(0,y_j)-L(0,y_j)$ by the defining point-to-point convergence. Use Fatou's lemma with enlarged slack $u+1$ to obtain (INU1) for $N_T(u)$. Conditional on the weights on and above level $T$, the admissible terminal count $\#\mathcal K_T$ is stochastically bounded by the count for deficits at most one, by the conditional construction of [Corollary 23](competitors.md). More precisely, that construction couples $\#\mathcal K_T$ with the count using independent lower weights and unchanged terminal rewards. By independence and recovery this latter count has exactly the conditional law of $N_T(1)$. This proves the second bound.

**First remaining gap.** A count does not control the gap between distant members. Even for a singleton terminal set the selected site can depend on a long interval of terminal rewards. The sign and scale of the adjacent covariance in [05, (B4)](../../results/05-slab/proof.md) remain unresolved.

