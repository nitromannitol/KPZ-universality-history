# Horizontal increments with two-sided weights

Let $Y$ be a nonconstant real weight with an exponential moment of $|Y|$. Write $F(t)=\mathbb P(Y\leq t)$ and $S=1-F$. Translate by a constant so that $\mathbb EY>0$, $F(0)S(0)>0$. Suppose for some $c,C>0$, $a\geq0$ that
$$
 S(u+v+a)\leq C S(u)S(v)\quad(u,v\geq0),
 \qquad F(t-l)\leq Ce^{-cl}F(t)\quad(t\leq0,\ l\geq0).
 \tag{HR1}
$$
Choose $b>0$ with $C S(b)\leq 1/2$. Iterating the first bound at $v=b$ gives $S(x+y)\leq C'e^{-c'y}S(x)$ for $x,y\geq0$. Thus $S(u+v+l)\leq C''e^{-c'l}S(u)S(v)$ for $l\geq a$, the only form needed at large shifts. One may replace the second bound of (HR1) by $S(y-b)\leq C e^{\lambda b} S(y)$ for $y,b\geq0$ and $\mathbb E e^{-rY}<\infty$ for some $r>\lambda>0$.

Take $p>\mathbb EY$. From $h_i^0=pi$ make successive independent row updates with i.i.d. copies $Y_i$ by
$$
 y_i=(\Psi_Y h)_i=\max_{r\leq i}\left(h_r+\sum_{k=r}^iY_k\right)
 =Y_i+\max(h_i,y_{i-1}).
$$

**Proposition, proved.** For $p$ in a compact subinterval of $(\mathbb EY,\infty)$ there are $c_0,C_0>0$ depending only on the compact interval and the law such that at every depth $m\geq0$, for all integers $k\geq1$ and $|\theta|\leq c_0$,
$$
 \mathbb E\exp\{\theta(h_k^m-h_0^m-pk)\}\leq e^{C_0 k\theta^2}.
 \tag{HR2}
$$
The conclusion is unchanged on undoing the translation of the weights and slope.

This is the zero-temperature argument for [signed averages of translations](../../../unified/kpz-unified-short.tex#L14074-L14308). For maxima the derivative of each output chooses one input. This makes the averaged sign a direct comparison of two regions. For bounded $Y$ one fixed large translation suffices by [the two-graph proof](03-translation.md). We give the version for both tails.

## The signed area

**Translation, proved.** Add $l\geq0$ to every weight and to $p$. At site $i$ on row $m$ the height then increases by $(i+m)l$. In shifted coordinates change profile entries to their next values one at a time, in increasing order of site. At edge $r$ all earlier entries are already translated. Let $Q$ be the remaining rows. At fixed $i<j$ integrate
$$
 \psi'(Q_j-Q_i-(j-i)l)\,dQ_j,\qquad \psi(x)=e^{\theta x},
$$
over this path and take expectation. We compare translating after a row and translating before it, followed by that row and $Q$. The averages over $l$ below use a signed measure with exponential decay. We justify summation at the end of this section.

Write $C=y_r$, $H=h_{r+1}$, $B=\max(C,H)$ in unshifted heights. In a shifted drawing at edge $r$ subtract $(r+m+1)l$ from all heights, where $h$ is row $m$. Take $w=Y_{r+1}$ and an independent copy $U$. The two entries at $r,r+1$ supplied to the remaining rows are denoted by $X,Z$. At sites left of $r$ pass the translated $y$ and to the right of $r+1$ continue the row recursion from $Z$. The resulting map from $X,Z$ is independent of $w,U$.

On the direct path $X$ runs from $C$ to $B+w+l$ at $Z=B+w+l$. On the image of the other path use the next weight at each site left of $r$, $U$ at $r$, and the original weights to its right, before adding $l$. This has the correct marginal row law on each edge. The image has $Z=\max(H,X)+w+l$ with $X$ running from $\max(C,h_r-l)+U+l$ to $B+U+l$. Prepend a segment on this graph starting at $C$. Append the next such correction to the direct path, moving $Z$ from $B+w+l$ to $\max(B+w+l,H)+U+l$ at $X=B+w+l$. The two corrections agree in expectation between consecutive edges by the indicated relabeling. At $r=j$ the final correction cannot change $Q_j$.

Exchange $w,U$ on the extended image. The paths now end together and the vertical segment between their starting points has zero mean integral by exchangeability. Put
$$
 t=X-B,\quad z=Z-B-l,\quad c_*=C-B,\quad h(t)=\max(H-B,t),
 \qquad u=t-l,\quad v=z-t.
$$
By Green's formula the expected difference of direct and image integrals at this edge is minus the integral of $K_l J_l$ in $dt\,dz$, after averaging over the other data. Here $J_l$ is $\psi''$ at the tested difference times the determinant of the derivatives of $(Q_i,Q_j)$ in $(X,Z)$. It is nonnegative by exchanging tails of paths, and the signed multiplicity is
$$
 K_l=\begin{cases}
 S(u)S(z-h(t))-S(\max(u,z)),&t\geq c_*,\\
 -F(u)S(z-h(t))+(F(u)-F(z))_+,&t<c_* .
 \end{cases}
 \tag{HR3}
$$
Indeed the horizontal orientation and the signed vertical interval between the graphs give the product
$$
 (\mathbf1_{\{u<w\}}-\mathbf1_{\{t<c_*\}})
 (\mathbf1_{\{z<U+h(t)\}}-\mathbf1_{\{z<w\}}).
$$
Take expectations. Segments with reversed orientation have already been counted with their signs. The use of Green's formula is justified on the finitely many affine regions, with internal edges canceling because the two restrictions agree. Equalities at random thresholds have zero area even for atoms.

**Order, proved.** After undoing the deterministic linear shift the two entries are $B+t,B+z$, the exterior to the left gains $l$ and the other input terms are unchanged. Each output is a maximum over terms from the two entries and the exterior. The determinant is one if $X,Z$ respectively win at $i,j$ and zero otherwise, outside finitely many lines on compact sets. At fixed $u,v$ both entries gain exactly the change of $l$, as much as every competitor can gain. Once both win their difference is unchanged. Hence $J_l$ is nondecreasing at fixed $u,v$. At fixed $t,z$ only the left competitors increase, so $J_l$ is nonincreasing.

**Integrability, proved.** At a fixed depth the excess over the initial plane at any site has absolute tail at most $C_m e^{-c_1 x}$ above $x\geq0$, with $c_1$ independent of depth. For a horizontal displacement $k$ there are at most $(1+k+m)^m$ paths, each with $k+m$ weights. Use $\mathbb E e^{s(Y-p)}<1$ uniformly for some small $s>0$ and sum the polynomial times the exponential in $k$. For the opposite tail use the vertical trial. This also gives attainment and finitely many relevant origins on each compact disturbance of a translated row.

For clarity, all edge lengths and side lengths of the regions just integrated are bounded by a fixed multiple of $1+l+|w|+|U|+|h_r-C|+|H-C|$. After undoing the plane, the two marked entries differ from the ordinary entries by at most this bound up to a constant factor. The part further right differs by no more by the maximum recursion. For the entries to the left bound by the maximum of the ordinary row and its translate plus $l$. Propagating these two ordinary rows to each tested output gives two variables with the same exponential estimate after recentering. Lower bounds follow by the vertical trials at the tested sites. Consequently the lengths, squared lengths and exponential tests have bounded second moments for small $|\theta|$ at fixed total depth and fixed $i,j$, with a bound $C(1+l)^C e^{C|\theta|l}$ where the exponential coefficient can be chosen independent of depth.

At distance $k=j-r$ a nonzero differential in $Q_j$ on one of the drawn edges, or a nonzero determinant on its interior, requires an optimal continuation from $r$ or $r+1$, possibly first through the rest of this row. Its initial level is at most $pr+C(1+l)$ plus an exponentially bounded variable in unshifted coordinates. A vertical trial at $j$ is at least $pj-C(1+l)$ minus such a variable. Beyond $k>C'(1+l)$, the positive gap $p-\mathbb EY$ and the same path count thus give probability at most $C_m e^{-c_2 k}$ with exponent uniform in total depth, allowing the prefactor to depend on that depth. The same bound applies to the first correction left after summing over $r$ from $-N$ to $j$. Cauchy–Schwarz gives absolute summability and removes this correction as $N\to\infty$. The estimates hold for each fixed total depth, also after integration against the measure below by decreasing the common bound on $|\theta|$. Thus we can telescope the expected integrals one row at a time.

## Averaging over shifts

**Sign, proved.** Let $\mu$ have the law $L+\operatorname{Exp}(\alpha)$ and put $\nu=\mu-\epsilon\delta_0$. We choose $\alpha>0$ small, $\epsilon>0$ small and $L$ large, in that order, depending only on the law. For each edge we claim
$$
 \int \!\!\int_{\mathbb R^2} K_l J_l\,du\,dv\,d\nu(l)\geq0 .
 \tag{HR4}
$$
Put $M=\max(0,-u,-v)$, $R=S(u)S(v)$. We use three bounds, with possibly smaller $c$ than in (HR1).

1. At $l\geq L$ and $4M\leq l$, $K_l\geq R/2$. In fact $t>0$, $h(t)=t$, $z\geq u$, so $K_l=R-S(u+v+l)$. For nonnegative arguments use (HR1). For one negative argument apply the upper residual bound from (HR1) over at least $3l/4$, using $S(0)>0$ for the other factor. If both are negative use $u+v+l\geq l/2$.
2. Outside $t<0,v\geq0$, for $l\geq L$ the negative part is bounded by $Ce^{-cM}R$ and vanishes if $4M\leq l$. For $t\geq0$ the loss is at most $F(u)S(v)$ if $u<0$, or $S(u)F(v)$ if $v<0$. Use the more negative argument if both are negative. When $t<0,v<0$, in either line of (HR3) the loss is at most $\min(F(u),F(z))$, with $u\leq t$ and $z\leq v$. This proves the bound. For $l=0$, $K_0^+\leq Ce^{-cM}R$ as well. Indeed in the first line of (HR3) a positive contribution requires $t>0,v\geq0$, where it is at most $R$. In the second it requires $v<0$ and is at most $F(t)F(v)$ since $h(t)\geq t$.
3. For $t<0,v\geq0$ keep $t,z$ fixed. Then $K_l=-F(t-l)S(z-h(t))$ since $z\geq t$ and if $t\geq c_*$ then $h(t)=0$. By (HR1) and the second monotonicity of $J_l$, the negative contribution is at most $Ce^{-cl}K_0^- J_0$.

For the second bound compare at fixed $u,v$ to all shifts $l'\geq\max(L,4M)$ using the first monotonicity. Their $\mu$-mass is $\exp(-\alpha(4M-L)_+)$. For $4\alpha<c$ the ratio of the total ordinary loss to this positive contribution tends to zero uniformly as $L$ grows, since $M>L/4$ on this loss. The cost of $K_0^+$ is at most $C\epsilon$ times the same positive contribution. In the third bound the negative atom supplies $\epsilon K_0^-J_0$, enough for all large $L$. Both coordinate changes have Jacobian one. These estimates prove (HR4).

**Alternative lower-tail assumption, proved.** Under the stated replacement the third region is covered by the second bound. There $v\geq0$, $u=t-l\leq-l$, $M=-u$ and $t-h(t)\geq t$. Hence
$$
 F(t-l)S(z-h(t))\leq C e^{r(t-l)-\lambda t}S(v)
 \leq C' e^{-(r-\lambda)M}R.
$$
The same positive part therefore controls every negative contribution. In this case one can take $\epsilon=0$.

## Returning to the affine row

**Conclusion, proved.** At the initial row the translation has increment $P=p+l>0$. For a fixed realization of all subsequent rows its integrated value is at most $P\psi'$ evaluated at the original gap. Moreover the deficit is nondecreasing in $P$. Indeed subtract $P$ from all inputs along the path and undo the deterministic plane shift. When the current site lacks $w\in[0,P]$ of its total increase, the changes from the original inputs on its left, at it and on its right are $0,-w,-P$. The resulting gap of the two outputs is no larger than the original gap by ordered maximizing origins. It decreases with $P$ at fixed $w$, and the indicator that the current site supplies $Q_j$ increases with $P$ there. Integrate this indicator times the decrease in $\psi'$ over $0\leq w\leq P$ and sum over sites, using that the total change of $Q_j$ is $P$. Thus averaging the deficit with $\nu$ still gives a nonnegative number.

Let $D_k$ have the unshifted horizontal difference law over $k=j-i$ sites on the final row. At the last translation only site $j$ contributes, and site $i$ has already advanced. Thus the integral has expectation $\mathbb E\psi(D_k)-\mathbb E\psi(D_{k-1}-l)$. The sign (HR4) and the affine inequality give
$$
 \mathbb E e^{\theta D_k}\leq
 \frac{\int e^{-\theta l}\,d\mu(l)-\epsilon}
 {(1-\epsilon)(1-\theta\bar P)}
 \mathbb E e^{\theta D_{k-1}},\qquad
 \bar P=p+\frac{\int l\,d\mu(l)}{1-\epsilon}.
$$
The logarithm of the fraction is $p\theta+O(\theta^2)$ on a common interval around zero. Iterate from $D_0=0$.
