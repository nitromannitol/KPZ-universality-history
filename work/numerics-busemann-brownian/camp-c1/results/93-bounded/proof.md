# Stationary height estimates for bounded weights

Use vertex LPP on $\mathbb Z^2$ with either positive coordinate step and with the terminal vertex uncounted. Let the weights $\omega_z$ be i.i.d. with nonconstant bounded law and top atom mass below the critical probability $p_c$ of directed site percolation. Write $a,b$ for the essential infimum and supremum, $m_0=\mathbb E\omega_0$, $s=b-2a$, and $g$ for the shape. Put
$$
 G(x)=g(x,1),\quad f(v)=g(v,1-v),\quad
 q(p)=\max_{x\ge0}\{G(x)-p x\}\qquad(p>m_0).
$$
Write $C_p$ for the interval of maximizing ratios, called contacts. Use the corresponding horizontal and vertical means $\mu=(p,q(p))$ and the centered cocycle $S^p(x,y)=B^p(x,y)-\mu\cdot(y-x)$. Here $B^p$ is the point-to-point limit in (1.1) of [92](../92-full/complete.pdf) at horizontal fraction $\rho/(1+\rho)$ for $\rho\in C_p$.

For $[p-h,p+h]\subset(m_0,\infty)$ and $m\ge1$ define
$$
 \Delta(p,h)=\operatorname{diam}\bigcup_{|c-p|\le h} C_c,\qquad
 T(p,h,m)=h^{-1}+\sqrt{1+m\Delta(p,h)}.
$$
A recovering path takes an edge with Busemann increment equal to the weight at its starting vertex. Let $K^p_m$ be the column where the path from zero first enters row $m$, taking the horizontal edge in ties.

**Theorem 1.** Both $G$ and $f$ are continuously differentiable in the interior of their domains with locally $1/2$-Hölder derivatives. At every fixed $p>m_0$, almost surely the directional limits defining $B^p$ exist simultaneously for all contacts of $p$, all indicated sequences and all vertex pairs, and are independent of the choice of contact. The means are $\mu$. For $j=1,2$, $k\ge1$, let $V_j(k)=\operatorname{Var}S^p(0,k e_j)$ and $V_j(0)=0$. Then
$$
 B^p(0,k e_j)+ks\ \le_{\rm cx}\ \Gamma(k,\mu_j+s),\qquad
 V_j(k)-V_j(k-1)\le(\mu_j+s)^2. \tag{BL1}
$$
Here $\Gamma(k,r)$ is the sum of $k$ independent exponentials of mean $r$ and the order tests every real convex function.

For each compact interval $I\subset(m_0,\infty)$ there are $c,C>0$ depending only on the law and $I$ such that for $[p-h,p+h]\subset I$, $0<h\le1$, $m\ge1$, $\rho\in C_p$, $j_m=\lfloor m\rho\rfloor$, and $l\ge1$,
$$
 \begin{aligned}
 \|S^p(0,(j_m,m))\|_l &\le C l^4 T(p,h,m),\\
 \|K^p_m-j_m\|_l &\le C l^4 T(p,h,m)^2,\\
 \Delta(p,h)&\ge c h^2 .
 \end{aligned} \tag{BL2}
$$
The second estimate holds also with the maximum absolute deviation over all recovering paths from zero at row entrance.

The comparison (BL1) uses the translation in [92, §2](../92-full/tex/rows.tex) after adding a constant to the weights. The displacement and height estimates below use two nearby slopes and the disjoint occurrence bound in [92, Lemma 4.2](../92-full/tex/paths.tex). The lower bound on the spread of contacts uses a version of the terminal test in [92, §3](../92-full/tex/slabs.tex) for atomic laws. No log concavity, uniqueness of optimizing paths, or shape regularity estimate is assumed. The identification of the limit then follows from [92, §5](../92-full/tex/match.tex).

## 1. Shifted row comparison

First we construct stationary recovering fields with horizontal bounds. Add $s$ to every weight. The new weights belong to $[b-a,2(b-a)]$. This leaves all optimizing paths and centered scores unchanged, adds $s$ to both means and adds $s(x_1+x_2)$ to the shape at $x$. The shape theorem and the compactness of all contacts on $I$ follow as in [92, §§1.2–1.3](../92-full/tex/intro.tex). In detail, the shifted weights are nonnegative and bounded, so the superadditive argument, binomial entropy bound at the axes with the actual exponential moment, layer bounded differences estimate with bound $b-a$ and rational bracketing all apply. The two extreme paths give an expected excess at least $c\sqrt n$ at $(n,1)$ by their independent interior sums and positive variance. This excludes either axis for any supporting plane at an interior point and gives $q(p)>m_0$. Since $G(x)/x\to m_0$ at infinity, and small ratios give a positive excess above $m_0$ even after subtracting $p x$, all contacts lie in a compact interior interval uniformly on $I$.

Run [92, §2](../92-full/tex/rows.tex) with the shifted weights and mean $p+s$. In the row integral (2.5), keep the two copies $w,U$ independent with this shifted law. Write $B(t)=\mathbb P(w\ge t)$. On the part $c\le x\le\max(c,H)$ in the notation of that calculation, the two heights agree in law and the signed multiplicity vanishes. On writing $x=\max(c,H)+u$ with $u>0$ and $z=x+v$, the multiplicity vanishes for $v<0$ and otherwise equals
$$
 B(u)B(v)-B(u+v).
$$
If either argument is at most $b-a$, monotonicity makes this quantity nonnegative. If both exceed $b-a$ then $B(u+v)=0$. This proves the sign.

Here are the other details of applying that comparison. The fixed-depth localization uses only the strict gap $p-m_0$, a polynomial path count for fixed row count, and bounded weights. In the correction $C_r$ of that proof the displacement is bounded by $2(b-a)$, so the same exponential summability argument applies with this constant. Exchange of $U,w$ and cancellation on the inserted vertical use equality in law. For fixed other data the maximum maps in the two integration variables are piecewise affine and locally finite, with the same cancellation on interfaces. All differentiability arguments apply for plane Lebesgue measure. Every maximizer at such a point has the same gradient in those two variables. Reversed derivative classes are impossible by crossing, including when two maximizing paths have identical affine values on an open set. Hence the signed comparison (2.2) holds. The affine starting profile, convex test smoothed by an exponential of mean $p+s$ and linear variance test give Proposition 2.1 there with this mean.

Take the time-averaged limit in [92, Proposition 2.2](../92-full/tex/rows.tex). The horizontal tails follow by the gamma estimate for both signs of the exponential parameter. The vertical upper tail uses the sum of the shifted weights and a fixed slope between $m_0+s$ and $p+s$, and the vertical increment is nonnegative. These tails are exponential for individual edges, uniformly over $I$. They suffice for tightness, uniform integrability and passage to the limit of the local recursion. The invariant slope is $(p+s,q(p)+s)$ by the rational-ray bracketing and equality along a recovering path of [92, (2.7)](../92-full/tex/rows.tex), which uses only nonnegative increments and compactness of the contacts. Thus every recovering path has all accumulation ratios in $C_p$ and reaches every row above it. The differences on any fixed row of the original lattice are independent of all weights strictly below it. Indeed before time averaging the differences in reversed coordinates are functions only of the weights through that row, with the earlier initial profile deterministic. At each translate the unused weights in the other rows have their common product law. This independence passes first to the average and then to the joint weak limit on each finite set of coordinates.

Subtract the deterministic shift from the cocycle. For now use $B^p$ for any field so constructed. It recovers the original weights, has the asserted means, and satisfies (BL1) horizontally. The dyadic bound in [92, (5.5)](../92-full/tex/match.tex), applied to the centered horizontal increments, gives on each row
$$
 \left\|\max_{|u|\le r}|S^p(z,z+u e_1)|\right\|_l
     \le C l\sqrt r\qquad(r\ge1,\ l\ge1). \tag{BL3}
$$
Indeed at dyadic subdivision level $a$ the maximum costs at most $C l\sqrt r\,2^{-a(1/2-1/l)}$ for $l\ge4$ by summing the moments of all intervals there, and smaller orders use the fourth norm. These estimates are uniform over $p\in I$. We couple countably many fields by conditioning each on the same weights. All comparisons below hold for any such coupling.

## 2. Two slopes and two disjoint paths

Fix $p,h,m,\rho,j=j_m$ as in the statement. Write $\Delta=\Delta(p,h)$ and $D=1+m\Delta$. For each $c\in[p-h,p+h]$, a start $(i,0)$ and integer $y\ge0$ let $R_i(y;c)$ be the maximum weight for paths to $(i+y,m-1)$ with both vertices counted, minus $c y+q(c)m$. Set
$$
 X_i^c=S^c((i,0),(i+j,m)),\qquad
 H_i^c(y)=S^c((i+y,m),(i+j,m)).
$$
These variables have mean zero. Domination of all paths and equality along a recovering path give
$$
 X_i^c=\max_{y\ge0}\{R_i(y;c)+H_i^c(y)\}. \tag{BL4}
$$
The final vertical step enters row $m$ and has already been charged. Every maximizing endpoint in (BL4) has a recovering path to it since equality in the sum of edge inequalities requires equality at every step.

For $r>0$ with $[c-r,c+r]\subset[p-h,p+h]$ put $E_c=\{c-r,c,c+r\}$. For every maximizer $y$ in (BL4), compare the same displacement at $e=c-r$ if $y\ge j$ and $e=c+r$ otherwise. Every secant slope of $q$ between these labels lies between the negatives of the extreme contacts. Thus
$$
 r|y-j|\le X_i^e-X_i^c+H_i^c(y)-H_i^e(y)+rD . \tag{BL5}
$$
In particular let $V_i^c$ be the largest $|y-j|$ over these maximizers. For $R\ge8D$, $r\sqrt R\ge1$,
$$
 \mathbb P(V_i^c>R)\le
   \sum_{e\in E_c}\mathbb P(|X_0^e|>r R/8)
     +C\exp(-c_1 r\sqrt R). \tag{BL6}
$$
Here and below $c_1>0$ can decrease and $C$ can increase with the law and $I$. Off the three large-height events at $i$, on the shell $2^uR<|y-j|\le2^{u+1}R$ at least one terminal increment must have magnitude above $r2^u R/4$ by (BL5). Markov's inequality optimized in (BL3) bounds this probability by $C\exp(-c_1 r\sqrt{2^uR})$. Sum the shells and use stationarity. In particular the maximum defining $V_i^c$ is finite almost surely, also by the direction property since all maximizing paths can be continued.

Here is a tail estimate without a density assumption. Take $R$ an integer as in (BL6), $L=3R$, and $z>0$. For starts $i=0,L$ compare $X_i^c$ to
$$
 U_i=\max_{y\ge0,\ |y-j|\le R}R_i(y;c).
$$
The two $X_i^c$ differ by a difference of horizontal increments of length $L$ on two rows. Thus except on a set of probability at most $C\exp(-c_1 z/\sqrt R)$ we have $|X_L^c-X_0^c|\le z$ and $|H_i^c(y)|\le z$ in both windows, by (BL3). If also $V_i^c\le R$ and $X_0^c>u+2z$, both starts have paths witnessing $U_i>u$. Take the recovering paths with the fixed tie rule. They have different first entrances since their windows are disjoint. They are vertex disjoint below row $m$ since after any meeting they follow the same path. By the product bound for disjoint occurrence of increasing strict path tests in [92, Lemma 4.2](../92-full/tex/paths.tex), this event has probability at most $\mathbb P(U_0>u)^2$. The bound holds for arbitrary weight laws by the increasing binary quantile approximation following that lemma. In the other direction $U_0\le X_0^c+z$ on the terminal increment event, without an exit condition. Consequently
$$
 \begin{split}
 \mathbb P(X_0^c>u+2z)&\le\mathbb P(X_0^c>u-z)^2+E,\\
 E&=C\left(\exp(-c_1 z/\sqrt R)+\exp(-c_1 r\sqrt R)
     +\sum_{e\in E_c}\mathbb P(|X_0^e|>r R/8)\right).
 \end{split} \tag{BL7}
$$

![Paths from two starts to disjoint windows](windows.svg)

The two recovering paths have distinct first entrances. The common rule at a tie forces them to be disjoint below the top row.

## 3. The height bound on the smaller interval

Write $a_c$ for a median of $X_0^c$. For $t>0$ put $P(t)=\mathbb P(X_0^c>a_c+t)$ and $Q(t)=\mathbb P(X_0^c\le a_c-t)$. Both are at most $1/2$. Take $l\ge1$, $z=t/(48l)$ and $\lambda=1-1/(16l)$. Use (BL7) first at $u=a_c+t-2z$ and then at $u=a_c-t+z$. This gives
$$
 P(t)\le \tfrac12 P(\lambda t)+E,\qquad
 2Q(t)-Q(t)^2\le Q(\lambda t)+E.
$$
In particular $Q(t)\le\frac23 Q(\lambda t)+\frac23 E$ even at atoms. The second inequality is needed to control the negative part.

Let $M\ge1$ be a constant to be fixed, and put
$$
 T_0=C_M l^4(r^{-1}+\sqrt D),\qquad
 R=\left\lceil l^{-4}T_0^2(t/T_0)^{3/2}\right\rceil \quad(t\ge T_0).
$$
Choose $C_M$ sufficiently large that $R\ge8D$ and $rR/8\ge M t$. Then $r\sqrt R\ge l(t/T_0)^{1/4}$ and $z/\sqrt R\ge c_2 l(t/T_0)^{1/4}$ with a numerical $c_2>0$. Hence (BL7) may be used at each such $t$ with
$$
 E\le C e^{-c_1 l(t/T_0)^{1/4}}+
       C\sum_{e\in E_c}\mathbb P(|X_0^e|>M t).
$$
Integrate the two median inequalities against $l t^{l-1}\,dt$ on $[T_0,\infty)$. All moments are finite, since at fixed $m,j$ the expression for $X_0^c$ is a sum of a fixed number of increments having exponential tails uniformly on $I$. The contribution from $[0,T_0)$ is at most $T_0^l$. Changing variables in the median terms gives a factor at most $(2/3)\lambda^{-l}\le(2/3)(16/15)<3/4$ by Bernoulli's inequality. The exponential term costs at most $(C T_0)^l$ by substituting $x=(t/T_0)^{1/4}$ and integrating $4l x^{4l-1} e^{-c_1 l x}$. Thus
$$
 \mathbb E|X_0^c-a_c|^l
 \le (C T_0)^l+C M^{-l}\sum_{e\in E_c}\mathbb E|X_0^e|^l.
$$
Since $X_0^c$ is centered, its $l$-norm is at most $2\|X_0^c-a_c\|_l$. Choose $M$ large, independent of $l$, to obtain
$$
 \|X_0^c\|_l\le C l^4(r^{-1}+\sqrt D)+
                \tfrac18\max_{e\in E_c}\|X_0^e\|_l. \tag{BL8}
$$
Take the supremum on $|c-p|\le h(1-2^{-j'})$ at $j'=1,2,\ldots$ with $r=h 2^{-j'-1}$. The right side uses only the next such supremum. They are bounded uniformly in $j'$ at fixed $m,j,l$. Iterating the geometric sum gives
$$
 \sup_{|c-p|\le h/2}\|X_0^c\|_l
        \le C l^4(h^{-1}+\sqrt D).
$$
This proves the first bound of (BL2). Use (BL6) at $c=p,r=h/2$, integrating above $R=8D+4h^{-2}$. The height terms cost at most $C h^{-1}l^4(h^{-1}+\sqrt D)$ in $l$-norm and the exponential term at most $C l^2 h^{-2}$. This gives the second bound of (BL2) for every maximizing endpoint.

## 4. A uniform number of opportunities to increase the score

We adapt the finite-set test in [Duminil-Copin and Tassion, (1.1), Lemmas 1.4 and 1.5](https://arxiv.org/pdf/1502.03050v3) to directed sites. We give the proof since the directed model has different edge rules. There are $a_0<a_1<b$ with $\mathbb P(\omega_0\ge a_1)>0$ and $\mathbb P(\omega_0>a_0)<p_c$, by the assumption on the top atom. For some $c_3>0$, outside probability $C e^{-c_3 n}$ every directed path of $n$ vertices from zero visits at least $c_3 n$ sites with $\omega_z\le a_0$.

First consider independent site percolation at parameter $0<r<p_c$. Ignore the state of zero. Write $\theta_n(r)$ for the probability of a path from zero with the next $n$ sites open. Split every vertex $z\ne0$ in the nonnegative quadrant into $z^-,z^+$ with one random edge $z^-\to z^+$ open when the site is open. Use the starting vertex $0^+$ and deterministic arrows $z^+\to(z+e_i)^-$ for $i=1,2$ at every site. For a finite set $A$ of split vertices containing $0^+$ and closed under deterministic arrows put
$$
 \phi_r(A)=r\!\sum_{z^-\in A,\ z^+\notin A}
    \mathbb P_r(0^+\text{ reaches }z^-\text{ inside } A).
$$
If $\phi_r(A)<1$ then for $n$ above the largest level $N$ of $A$, a path to plus level $n$ first leaves through one of the indicated edges. Reaching the tail inside $A$, opening the edge and continuing to plus level $n$ depend on strictly earlier levels, the site itself and strictly later levels, respectively. Thus $\theta_n(r)\le\phi_r(A)\theta_{n-N}(r)$, giving exponential decay.

If no such $A$ exists, then $\phi_t(A)\ge1$ for every such set and every $t\ge r$. In the finite cone through level $n$ take $A$ to be the set of vertices which cannot reach plus level $n$. On failure from zero, $A$ contains $0^+$ and is closed under the deterministic arrows. No plus vertex of level $n$ is in $A$. Given this set, every random edge directed out of $A$ is closed, and the edges interior to $A$ still have their original product law. Indeed specifying the set requires closure of its outgoing edges and success by all exterior vertices through exterior paths only. A closed edge is pivotal on failure exactly when it goes out of $A$ and its tail is reachable from zero inside $A$. Differentiating the finite product probability in $t$ gives the sum of pivotal probabilities by conditioning on the other sites. Hence for $r\le t<1$,
$$
 (1-t)\theta_n'(t)=
 \mathbb E_t[\mathbf1_{\{0^+\in A\}}\phi_t(A)]/t
 \ \ge\ (1-\theta_n(t))/t,
$$
where the integrand is zero on success. Integrating to any $r'<p_c$ strictly above $r$ gives a common positive lower bound on $\theta_n(r')$. Decreasing intersection and finite branching give an infinite open path with positive probability also after requiring zero open, a contradiction.

Now start with the sites $\omega_z>a_0$ and independently open each of the remaining sites with fixed probability $\epsilon>0$ small enough that the resulting density is below $p_c$. If a path of $n$ vertices from zero has at most $\alpha n$ remaining sites, choose one using only the original configuration. It becomes open with probability at least $\epsilon^{\alpha n}$. Exponential decay for the increased density proves the stated claim for small fixed $\alpha>0$.

## 5. The number of possible terminals

Let $J$ be a finite set of columns. In the slab through row $m-1$, for each $z$ let $\kappa_z$ be the column of the first entrance into row $m$ of the recovering path from $z$ with the stated tie rule. This choice uses the top profile and the slab weights at antidiagonals strictly later than $|z|_1$ when $z\ge0$. In fact the maximum representation (BL4) from that start uses the two possible continuations, with the additive $\omega_z$ common to both choices. The same representation holds for each successive choice by recovery. It is valid with signed coordinate sum for sites outside the quadrant. These are measurable functions of the specified data by the countable maximum and the fixed tie rule.

Use the statistic
$$
 Z=\sum_{z\ge0,\ |z|_1<m}\mathbf1_{\{\kappa_z\in J\}}(\omega_z-m_0).
$$
By independence of the terminal row profile from the slab, the terms have mean zero and are orthogonal by conditioning on this profile and strictly later antidiagonals. On each row the sum of marking probabilities over all columns in $\mathbb Z$ is $\#J$ by translation invariance. Thus $\mathbb E Z^2\le C m\#J$.

Write $X=X_0^p$. Given the top profile and every slab weight except $\omega_z$, the function $X(w)$ is the maximum of a constant and an affine function of $w$ with slope one, with an absent alternative allowed. For an independent copy $w'$ of $w=\omega_z$, the contribution of $z$ to $\mathbb E XZ$ equals
$$
 \tfrac12\mathbb E\left[\mathbf1_{\{\kappa_z\in J\}}
         (X(w')-X(w))(w'-w)\right].
$$
This integrand is nonnegative. When the selected path from zero visits $z$, $w\le a_0$ and $w'\ge a_1$, the product is at least $(a_1-a_0)^2$. On a visit $\kappa_z=K^p_m$. The independent copy meets the threshold with fixed positive probability. Sum over the first $m$ vertices, using §4 to obtain
$$
 \mathbb E XZ\ge c m\big(\mathbb P(K^p_m\in J)-C e^{-c m}\big). \tag{BL9}
$$
Choose $J$ the integers within $C_0 T(p,h,m)^2$ of $j$. The second estimate of (BL2) gives $\mathbb P(K^p_m\in J)\ge3/4$ for fixed large $C_0$. By Cauchy–Schwarz and the first estimate of (BL2),
$$
 m\le C T(p,h,m)^4
$$
for large $m$, hence for all $m$ after increasing $C$. Thus $m^{1/4}\le C(h^{-1}+\sqrt{m\Delta})$. Take $m=\lceil L h^{-4}\rceil$ with $L$ sufficiently large and fixed. Absorbing the first term gives $\Delta\ge c m^{-1/2}\ge c' h^2$.

## 6. Shape and directional limits

Take $x\le y$ in a compact interior interval and supporting slopes $p_x>p_y$ of $G$ at these points. They belong to a common compact subinterval of $(m_0,\infty)$ by concavity and the axis estimates. Put $p=(p_x+p_y)/2$ and $h=\min(1,(p_x-p_y)/4)$. Every contact of every label in $[p-h,p+h]$ lies in $[x,y]$ by the two supporting lines. Thus $y-x\ge c h^2$. At $y=x$ this proves uniqueness of the supporting slope. For $x<y$ it gives the $1/2$-Hölder estimate, with bounded slopes used for separations above a fixed threshold. Since $q$ is locally Lipschitz by the compact contact bounds, $f'(v)=G'(\rho)-q(G'(\rho))$ at $\rho=v/(1-v)$ gives the same regularity for $f$.

For identification apply the crossing proof in [92, Proposition 5.2](../92-full/tex/match.tex). For clarity, different labels have strictly separated contact intervals by existence of $G'$. Couple fields at the fixed label and at countably many labels approaching it from both sides. For horizontal neighbors $x,y=x+e_1$, the quantity $L(x,z)-L(y,z)$ is nonincreasing in the horizontal coordinate along each target antidiagonal, by path exchange. It is at least $B^{p_-}(x,y)$ at the endpoint of the path from $x$ at a smaller label, and at most $B^{p_+}(x,y)$ at the endpoint from $y$ at a larger label. The accumulation directions of these two paths bracket the whole fixed contact interval strictly. Hence the bounds apply eventually throughout a neighborhood of that interval, and also bracket $B^p(x,y)$ by testing its own two paths. For a vertical edge the order and the roles of the labels reverse. The nonnegative widths of the brackets have means $p_+-p_-$ and $q(p_-)-q(p_+)$ respectively. Their infima are zero almost surely. Shrinking rational neighborhoods and taking the countable intersection over edges gives a weights-measurable convergence event, and telescoping handles arbitrary pairs. Reflection identifies the vertical laws with those obtained horizontally under the reflected label and proves (BL1) on the second axis.
