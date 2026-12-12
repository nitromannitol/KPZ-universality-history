# Lowering a profile value with an observed exterior

Adopt the single mean hypothesis [(MV120)](disjoint.md) for the uniform model. Use the centered sign convention and notation of [Theorem 41](densities.md). The profile has sign $H_i=B_a(i e_1,0)+a i$. Here $Y=(H_j:|j-i|\ge n)$ with $|i|\ge n$, and $X=H_i/n^\alpha$.

**Theorem 42. Conditional author proof pending check.** There are $c,C,b,\theta>0$ such that, for every $R\ge C$, $n\ge C R^b$, and $0\le\lambda\le c R^{1-\alpha}$,
$$
 \mathbb P((X-\lambda,Y)\in E)
 \le e^{C R^b}\mathbb P((X,Y)\in E)+C e^{-c R^\theta}
 \tag{MV142}
$$
for every measurable set $E$.

In every subsequential limit $P$ from Theorem 41, for $t\ne0$ and $0<h\le |t|$, write $X_\infty=P(t)/h^\alpha$, $Y_\infty=(P(s):|s-t|\ge h)$. Then for every fixed $\lambda\ge0$,
$$
 \mathcal L(X_\infty-\lambda,Y_\infty)
 \ll \mathcal L(X_\infty,Y_\infty).
 \tag{MV143}
$$
In particular for almost every exterior the conditional density of $X_\infty$ is positive almost everywhere on a half-line $(-\infty,b(Y_\infty))$, with zero mass above it, allowing $b=+\infty$. Also for every fixed finite list of distinct nonzero times the joint law of the limiting values at these times is **equivalent** to Lebesgue measure.

## Proof

**Step 1. Exterior conditioning.** Take $T=m(\lceil n/R\rceil,a)$, $W=w_T\asymp n/R$, $A=A_T\asymp W^\alpha$ as in [Theorem 41, Step 2](densities.md). Put $d=\lfloor\rho T\rfloor$ and $z=(i+d,T)$. Use the centered terminal function
$$
 V(y)=B_a((y,T),z)+a(y-i-d)
$$
and the centered unrestricted maximum
$$
 M=\sup_{P_0}\left\{\sum_{v\in P_0:\,v_2<T}\omega_v
                -a(y-i)-T\mathfrak b(a)+V(y)\right\}
   =B_a((i,0),z)-a d-T\mathfrak b(a).
$$
Here $P_0$ starts at $(i,0)$ and ends on first entrance to row $T$ at column $y$.

Let $\mathcal G$ include exactly the weights outside
$$
 D=\{(x,r):0\le r<T,\ |x-i-\rho r|\le n/4\}.
$$
This determines $V$. For each exterior start $j$ with $|j-i|\ge n$ take the analogous maximum to the same terminal profile, replacing $i$ in the ordinary displacement by $j$, first requiring avoidance of $D$. These avoiding suprema are $\mathcal G$-measurable and finite almost surely. There are paths avoiding $D$ by following the line from $j$ with bounded rounding error, for sufficiently large $n$. Finiteness above follows from the unrestricted suprema, which are finite by recovery. Let $G$ be the event that all these avoiding suprema agree with the unrestricted ones. Conditional on $\mathcal G$, this is a convex decreasing subset of the cube on $D$. Indeed it requires every possible path score to be at most the corresponding avoiding supremum, hence is the intersection of countably many closed affine half-spaces with nonnegative coefficients on $D$. On $G$ the full exterior $Y$ is determined by $\mathcal G$ since zero is an exterior start. Also $X=M/n^\alpha+D_0$ with $D_0$ determined by $\mathcal G$ on that event, by subtracting the centered value at zero with the same pin $z$.

By [(PF16)](../../results/20-profile/exits.md) for the exterior starts $i-n,i+n$ and ordering of all the recovering paths,
$$
 \mathbb P(G^c)\le C e^{-c R^\theta}.
 \tag{MV144}
$$
In fact, when these two extreme paths stay strictly to the two separate sides of $D$, all starts beyond them satisfy the same avoidance.

**Step 2. A low score with exterior values fixed.** For almost all $\mathcal G$ with positive conditional probability of $G$ define
$$
 F(u)=\mathbb P(M\le u\mid\mathcal G,G).
$$
This distribution function is log concave. Each sublevel adds a convex constraint on the conditional uniform law, so the volume comparison in [Lemma 39](disjoint.md) applies to the countable family of paths. The variable $M$ is finite almost surely, and it has no conditional singular part because every path from $i$ uses its initial weight with coefficient one. Indeed the conditional law is absolutely continuous on the cube, and after all other weights are fixed $M$ is the initial weight plus a constant.

For some small $d_0>0$ there is a $\mathcal G$-measurable exceptional set of probability at most $C e^{-c R^\theta}$ off which, whenever $F$ is defined,
$$
 F(-d_0 R A)\ge e^{-C R^b}.
 \tag{MV145}
$$
To prove this, call paths confined if all their counted vertices are in $D$ and the entrance at $T$ lies in the same tube extended to that row. For fixed small $\epsilon>0$, outside a $\mathcal G$-measurable exceptional event of the stated order, we have
$$
 V(y)/A\le \epsilon R+\epsilon |y-i-\rho T|/W
 \qquad(y\in\mathbb Z).
$$
Use [(PF17)](../../results/20-profile/exits.md) with the pin $d$, obtained by the same annulus bounds, or by transferring the pin via (TU1), (PF2) and (PF4). For confined terminals the upper bound is $C R$. Given $\mathcal G$, the probability under independent uniforms in $D$ that every confined score including $V$ is at most $-d_0 R A$ is at least $e^{-C R^b}$ by [(MV125)](disjoint.md), using radius and target enlarged by fixed factors. The required lower bound on $T$ follows from $T\ge c W\ge c n/R$ and a sufficiently large $b$ in $n\ge C R^b$.

Unconditionally, with failure probability $C e^{-c R^\theta}$, every nonconfined score including $V$ is at most $-d_0 R A$. Indeed the largest displacement in units $W$ along such a path is at least $c_1 R$, and the final displacement differs from that at the last counted vertex by at most $\rho$. Apply [(TU2)](../../results/19-tilts/basic.md) at threshold $\epsilon R$ and the preceding upper bound on $V$. Take $\epsilon$ sufficiently small compared with $c_1$ and the penalty in (TU2), then choose $d_0>0$ sufficiently small. Thus for all but a $\mathcal G$-measurable exceptional set of the same order, the conditional probability of the bound for all nonconfined scores under independent uniforms in $D$ is at least $1/2$ by Markov's inequality.

Both low events and $G$ are decreasing in the weights on $D$. Harris's inequality therefore preserves the product of the two lower bounds even after conditioning on $G$. This proves (MV145).

**Step 3. Decreasing one value.** On the good exterior from Step 2, put $u_0=-d_0 R A$. On $(u_0,\infty)$ a version of the density of $M$ given $\mathcal G,G$ is $f=F(\log F)'_+$ with nonincreasing nonnegative right derivative. Therefore for $u-s>u_0$ and $s\ge0$,
$$
 f(u-s)\ge e^{-C R^b}f(u).
$$
Here we used $F(u-s)\ge F(u_0)$ and $F(u)\le1$. Take $s=\lambda n^\alpha\le d_0 R A/2$ by the stated upper bound for $\lambda$ with small $c$, and retain the part of the source with $M>u_0/2$. Integration of this density inequality, using the fixed value of $Y$ and the fixed translation $D_0$ on $G$, bounds the shifted probability on this part by $e^{C R^b}$ times the original conditional probability. The discarded probability in the original field is at most $C e^{-c R^\theta}$ by (PF16) for $M$, (MV144), and the exterior error of Step 2. Averaging proves (MV142).

**Step 4. Passage to all scales.** For any fixed finite set of exterior times use the nearest columns and $n=\lfloor hN/2\rfloor$. After rescaling as in [Theorem 41, Step 5](densities.md), any fixed $\lambda$ is covered by (MV142) for all sufficiently large fixed $R$ and then $N$ sufficiently large, since $(hN/n)^\alpha$ stays bounded. The estimate extends to continuous tests in $[0,1]$ by integrating their level sets. Weak convergence and regularity give the estimate for Borel tests in the limit, with constants independent of the finite list. Approximation in the sum of the shifted and unshifted laws on a countable dense subset gives the estimate for the full exterior. On a null set of the unshifted law send $R\to\infty$ to obtain (MV143).

Write $f_y$ for the conditional density from Theorem 41 and let $b(y)$ be the essential supremum of the conditional variable. Average (MV143) over $\lambda\ge0$ against $e^{-\lambda}d\lambda$. The resulting density with respect to Lebesgue measure times exterior law is
$$
 \int_0^\infty e^{-u} f_y(x+u)\,du .
$$
For almost every $y$ this is positive at every $x<b(y)$. The averaged law is absolutely continuous with respect to the original joint law, proving the assertion on conditional densities.

**Step 5. Unconditional finite lists.** The law of the vector of any finite list of distinct nonzero times admits each individual downward translation as an absolutely continuous image. Indeed take $h$ small enough to include all other times in the exterior in (MV143). The same is then true of every coordinatewise nonpositive translation by composition. To remove the sign restriction include the original origin as a tested time and choose a new origin $u$ distinct from all the times. The process $P(u+t)-P(u)$ has the law of $P(t)$ by stationarity of the lattice increments and passage to the continuous limit. Thus the vector
$$
 (P(t_1)-P(u),\ldots,P(t_m)-P(u),P(0)-P(u))
$$
admits all coordinatewise nonpositive translations as absolutely continuous images. Subtract its last coordinate from the others. Every translation $v\in\mathbb R^m$ of the resulting vector is realized by the nonpositive translation with components $v_j-L$ and $-L$, for $L\ge\max(0,\max_j v_j)$. Every such translated law is therefore absolutely continuous with respect to the unshifted one. Averaging over a nondegenerate Gaussian translation gives a law with strictly positive density everywhere and absolutely continuous with respect to the original law. Together with Theorem 41 this proves equivalence to Lebesgue measure.

## Scope

The sign in (MV143) uses the maximizing sign of the centered starting height. The method gives no unbounded upper support given the full exterior. Step 5 applies to unconditioned finite lists and does not by itself shift an interval of the profile.
