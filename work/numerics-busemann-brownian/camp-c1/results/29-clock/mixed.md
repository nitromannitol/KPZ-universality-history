# Variance increments across every down-right displacement

Let the i.i.d. weight at each site be a sum of independent exponentials of rates $0<a<b$. Put $\varepsilon=a/b$. Take a deterministic exposed interior differentiability direction, for example [T1](../../checks/c2-0411/transfer.md) with $a=1,b=4$. Write $B=B^\xi$ in the endpoint-omitting convention, $\mu_i=E B(0,e_i)$, and put
$$
 V(m,n)=\operatorname{Var}B(0,m e_1-n e_2),\qquad m,n\ge0.
$$

**Claim.** For every $m,n$ including zero,
$$
\begin{aligned}
 (1-2\varepsilon)\mu_1^2 &\le V(m+1,n)-V(m,n)\le\mu_1^2,\\
 (1-2\varepsilon)\mu_2^2 &\le V(m,n+1)-V(m,n)\le\mu_2^2 .
\end{aligned}\tag{MC1}
$$
Thus with rates $1,4$ the variance on every down-right displacement lies between half and all of $m\mu_1^2+n\mu_2^2$. This extends [Theorem 11](../../checks/c2-0411/lower.md) from the axes. The proof uses its clock construction, with details of the inputs in [my check](check-input.md). I give the additional two-station argument below.

## Clocks and conventions

In an ordinary stationary time sample, $D_j$ is the lifted departure count at station $j$, $P_j$ the first-phase completion count, $D_j\le P_j\le\min(D_{j-1},D_j+1)$. Independent opportunities update $P_j$ to its upper bound at rate $a$ and $D_j$ to $P_j$ at rate $b$. Use first the $N$-station lifts of period drop $M$ with $M/N\to\mu_2/\mu_1$, and then a local limit on the line. All observations of heights are differences. Denote the limiting common success rate by $r=1/\mu_1$. For integers $h$ put
$$
 Z_h(t)=D_h(t)-D_0(0),\qquad t\ge0 .
$$
Write $Z^\circ_h$ for the corresponding variable in the event law rooted just after a typical successful departure at zero, and $Z^{\rm pre}_h$ for the law rooted just before it, **without** performing that jump. Each uses independent future clocks. Define for any integer $k$
$$
\begin{aligned}
 R_{h,k}(t)&=P(Z^\circ_h(t)\le k)-P(Z_h(t)\le k),\\
 L_{h,k}(t)&=P(Z_h(t)\le k)-P(Z^{\rm pre}_h(t)\le k).
\end{aligned}
$$
The two laws rooted at the jump couple by a single increase at $D_0$ followed by common clocks, so $Z^\circ_h\le Z^{\rm pre}_h\le Z^\circ_h+1$. Both $R,L$ are nonnegative by [P1](../../checks/c2-0411/pairs.md) applied to the upper tail with the same initial normalization in the two samples compared. In particular $R+L\le P(Z^\circ_h=k)$.

In the event law let $T(k,h)$ be the time of label $k$ at station $h$, with $T(0,0)=0$. By the checked transfer, its simultaneous distribution on finite lists is that of $B(-k e_1-h e_2,0)$, with finite second moments by the axis bounds and the cocycle. In this notation $T(k,h)$ can be negative. For every $t>0$,
$$
 P(Z^\circ_h(t)\le k)=P(T(k+1,h)>t).
 \tag{MC2}
$$
This is an equality on a ring. Passage to the limit follows from the two local convergences and absence of atoms at $t>0$. For the latter, the time of a positive-time event is an opportunity at station $h$ of rate $b$, so its probability in an open subinterval of $(0,\infty)$ is bounded by $b$ times the length on every ring and hence also in the weak limit.

## Opposite orders on the two sides of time zero

For all $n\ge0$, $t>0$ we have
$$
\begin{aligned}
 0\le R_{-n,k}(t)&\le\varepsilon P(Z^\circ_{-n}(t)=k) &&(k\in\mathbb Z),\\
 (1-\varepsilon)P(Z^\circ_{n}(t)=k)\le R_{n,k}(t)&\le P(Z^\circ_{n}(t)=k) &&(k<0).
\end{aligned}\tag{MC3}
$$
Here the second line applies only at **negative** thresholds. This is important for an observation at a downstream station.

For the proof, use the pair notation of [P1 and P3](../../checks/c2-0411/pairs.md). At the source an enabled increase newly enables another one. Evolve the initial profile, the profile after the first increase, and that after both, using identical opportunities. At time $u$ observe $F=D_0(u)$ and at time $u+t$ observe $G=D_h(u+t)$. The two successive differences $A,B$ in the triple have disjoint discrepancy intervals. For a cut $C$ write $C^i$ for its value in sample $i=0,1,2$. In the pair integral for $r R$ the indicator is
$$
 A_F B_G\,\mathbf1_{\{G^1-F^1=k\}},
$$
and in that for $r L$ it is
$$
 B_F A_G\,\mathbf1_{\{G^0-F^0=k\}}.
$$
These are (L7) and (L8) with the later station changed. The measure is the stationary initial law times the law of the clock lists, times $du$ and the product of the two rates, summed over all source pairs. A pair is called backward if the right site in the order $\cdots P_j,D_j,P_{j+1},D_{j+1}\cdots$ increases first. These are just $D_j\to P_j$ with $D_{j-1}-D_j\ge2$ and $P_j=D_j+1$. Other pairs are called forward.

To pass to the line with these two stations, (P3) again bounds the remaining integral beyond $U$ by $r_N-e_U(F,G)$ with the future word of duration $t$ averaged. All fixed-duration integrands pass by local convergence as in [intervals, step 4](../../checks/c2-0411/intervals.md). This includes indicators of $G^i-F^i$, since $h$ is fixed. The limiting tail bound equals the expected rate of initial single changes affecting $D_0$ at $U$ but not $D_h$ at $U+t$. By translating the two possible source coordinates from station zero over targets, this is at most
$$
 b(2|h|+2bt)\sum_{j=P_0,D_0} P(I_j(U)\ne\varnothing).
$$
Indeed the departure sites in a surviving interval $I_j(U)$ are a consecutive string. At most $2|h|$ of them have the translated site outside the string at $U$. Subsequent loss can occur only through endpoint removals at total rate at most $2b$. The displayed bound tends to zero by the single-change extinction argument in [my check](check-input.md). This justifies the pair integrals on the line, including the separation of forward and backward terms.

For $h=-n$, $A_F B_G$ can only come from a backward source. Indeed in a forward pair the $B$ interval would be strictly to the right of $D_0$ at $u$, or empty. No discrepancy can return from that side since the half-line through $D_0$ uses only its own heights.

For $h=n$, consider $B_F A_G$ at $G^0-F^0=k<0$. If the pair were forward then at $u$ the $A$ discrepancy would be strictly to the left of $D_0$. Every route of dependence from there to $D_n$ after $u$ must then pass through $D_0$. More explicitly, truncate the system to stations $1,\ldots,n$ taking the path of $D_0$ as boundary input. At $u$ these stations agree between samples zero and one. All updates are minima of coordinates plus nonnegative integers, and all boundary values in both samples are at least $F^0$. Thus a terminal value below $F^0$ in sample zero is identical in sample one. One can see this by truncating every height from above at $F^0$, which commutes with each update followed by the same truncation. This contradicts $A_G=1$. For $n=0$ the negative threshold is impossible. The same truncation argument at the initial **pre** height proves
$$
 R_{n,k}(t)+L_{n,k}(t)=P(Z^\circ_n(t)=k)\quad(k<0).
 \tag{MC4}
$$
In fact on $Z^\circ_n=k<0$ the final height is strictly below the initial post height. The boundary values for the pre sample can be one lower. Truncate both samples at the **pre** height. The post final height is at most this level, and if equal to it, the pre final height is at least this level by equality of the truncations. Monotonicity now gives equality in either case. Thus the normalized pre count is the post count plus one on this event.

It remains to compare each backward contribution to the opposite integral. With $p=e_{P_j}$, $d=e_{D_j}$ use
$$
 U^0=U,\quad U^1=U+p,\quad U^2=U+p+d,\quad U^3=U+2p+d
$$
at a source with $P_j=D_j$ in $U$ and $D_{j-1}-D_j\ge2$. The backward triple is $(U^1,U^2,U^3)$, the forward triple $(U^0,U^1,U^2)$. If a cut $C$ changes on $U^1\to U^2$, its values at 0 and 1 are equal since $U^2\le U^0+\mathbf1$. If it changes on $U^2\to U^3$, its values at 1 and 2 are equal since $U^3\le U^1+\mathbf1$. In this latter case its value at 0 is one less than at 2, since a minimum of translated coordinates increasing on the last edge has $P_j$ as unique minimizer at 2. Write $F_i,G_i$ for the values at $U^i$.

* For $R_{-n,k}$ the backward term uses $F_2-F_1=G_3-G_2=1$. It gives $F_2-F_1=G_1-G_0=1$ for the forward term of $L_{-n,k}$ and $G_0-F_0=G_2-F_2$.
* For $L_{n,k}$ the backward term uses $F_3-F_2=G_2-G_1=1$. It gives $F_1-F_0=G_2-G_1=1$ for the forward term of $R_{n,k}$, with the identical threshold $G_1-F_1$.

Both comparisons hold for each station and opportunity list. The products of rates are $ab$, and (L3) of [lower](../../checks/c2-0411/lower.md) bounds the initial probability ratio by $\varepsilon/(1-\varepsilon)$ on the same exterior. This comparison can first be integrated on the rings, then passed to the line using the tail bound. It gives $R\le\varepsilon(R+L)$ in the first case and $L\le\varepsilon(R+L)$ in the second. Together with (MC4) this proves (MC3).

## Integrating the two halves

On each ring, match all point pairs with labels $l$ at station zero and $l+k$ at station $h$. Count the pairs for which the first point is at or before physical time zero and the second strictly after $t$. The count is $(k-Z_h(t))^+$. Its mean is $r_N E(T(k,h)-t)^+$ by integration over the first point's time $s\le0$ of the event-law probability of $T(k,h)>t-s$. The stationary intensity formula used here follows directly by translation of the expectation over roots in a unit interval, first on time intervals and then by nonnegative approximation. Take the first difference in $k$ and pass to the line. The difference of positive parts is bounded by the single-customer gap at station $h$ whose second moment is uniformly bounded by [N6](../../checks/c2-0411/counts.md) and shift invariance of the event array. We obtain
$$
 P(Z_h(t)\le k)=r E\big[(T(k+1,h)-t)^+-(T(k,h)-t)^+\big].
 \tag{MC5}
$$
This difference form avoids any uniform second-moment assumption on the entire queue in an ordinary sample.

Fix $m,n\ge0$ and write $U=T(m,-n)$, $U'=T(m+1,-n)$. By event shift invariance $(T(-m-1,n),T(-m,n))$ has the marginal laws of $-U',-U$, respectively. Integrating (MC5) for $(-n,m)$ and subtracting its integral for $(n,-m-1)$ gives
$$
 \frac r2 E[(U')^2-U^2]=
 \int_0^\infty[P(Z_{-n}(t)\le m)-P(Z_n(t)\le -m-1)]\,dt .
 \tag{MC6}
$$
Each term is integrable by (MC5) and the second moments. With event counts instead, (MC2) gives the corresponding integrals $E(U')^+$ and $E U^-$. Put
$$
 p=r E[(U')^+-U^+]\in[0,1],\qquad
 I_+=r\int_0^\infty R_{-n,m}(t)\,dt,\qquad
 I_-=r\int_0^\infty R_{n,-m-1}(t)\,dt .
$$
Here $E(U'-U)=1/r$. By differencing (MC2), the two point probabilities on the right of (MC3) have integrals $p/r$ and $(1-p)/r$, since $rE[U^--(U')^-]=1-p$. Thus
$$
 0\le I_+\le\varepsilon p,\qquad
 0\le 1-p-I_-\le\varepsilon(1-p).
$$
Substitution in (MC6) and subtraction of the squared means give
$$
 r^2[V(m+1,n)-V(m,n)]
 =2p-1-2I_++2I_-
 =1-2\big[I_++(1-p-I_-)\big].
 \tag{MC7}
$$
This proves the first bound. Reflect the vertex law and direction by interchanging the coordinate axes. After reversing the displacement by stationarity, the resulting variance is $V(m,n)$ with the roles of the indices interchanged. The reflected direction is again exposed and differentiable. This proves the second bound. $\square$

For example, if $K(m,n)=\operatorname{Cov}(B(0,m e_1),B(0,n e_2))$, then $2K=V(m,0)+V(0,n)-V(m,n)$. Consequently
$$
 |K(m,n)|\le\varepsilon\min(m\mu_1^2,n\mu_2^2),\qquad
 |\operatorname{Cov}(B(0,m e_1),B(m e_1,(m+n)e_1))|
       \le \varepsilon\mu_1^2\min(m,n).
 \tag{MC8}
$$
Both estimates follow by subtracting two sums of variance increments of the same length. They are linear at balanced lengths. No sublinear covariance conclusion follows from this subtraction.

## A one-step stochastic inequality and finite-length convex comparisons

Keep $U,U'$ as above. Define $Y$ to have density $rP(U\le x<U')$ at $x\in\mathbb R$. This integrates to one by $E(U'-U)=1/r$. Then
$$
 (1-\varepsilon)\mathcal L(U')+\varepsilon\mathcal L(U)
 \ \le_{\rm st}\ \mathcal L(Y)\ \le_{\rm st}\ \mathcal L(U').
 \tag{MC9}
$$
Indeed the tail of $Y$ at $x$ is $r E[(U'-x)^+-(U-x)^+]$. For positive $x$ use (MC5) with $(-n,m)$ and the first part of (MC3). For $x=-t<0$ the complementary probability of $Y$ is $r E[(-U-t)^+-(-U'-t)^+]$ by integration from the left. Use (MC5) with $(n,-m-1)$ and the second part of (MC3). In detail, the latter bounds this complementary probability between $P(U'<x)$ and $(1-\varepsilon)P(U'<x)+\varepsilon P(U<x)$. Taking right limits gives the cdf bounds at every negative $x$, and the positive side gives the value at zero by right continuity.

Write $E_c$ for an independent exponential variable of mean $c$ and $\le_{\rm cx}$ for convex order. Each occurrence of added noise is independent. Then
$$
 U'\le_{\rm cx} U+E_{\mu_1},\qquad
 U+E_{(1-\varepsilon)\mu_1}\le_{\rm cx}U'-E_{\varepsilon\mu_1}.
 \tag{MC10}
$$
To prove this put $H_Z(x)=E(Z-x)^+$, and write $\partial$ for differentiation in $x$. Inequality (MC9) yields almost everywhere
$$
 (1+\mu_1\partial)H_{U'}\le H_U,\qquad
 (1+(1-\varepsilon)\mu_1\partial)H_{U'}
          \ge(1-\varepsilon\mu_1\partial)H_U .
$$
For $c>0$, averaging a function at $x-E_c$ inverts $1+c\partial$, and averaging at $x+E_c$ inverts $1-c\partial$. This follows by integrating by parts for these Lipschitz functions of at most linear growth. Apply the first averaging operator in the first inequality, and both relevant averaging operators in the second, using Fubini. The resulting positive-part inequalities and the equal means prove (MC10). In particular the one-step variance bounds follow once more by taking second moments.

Let $G_c(m,n)$ denote the difference of independent gammas with integer shapes $m,n$ and respective **scales** $c\mu_1,c\mu_2$, using zero for shape zero. Set $Z=B(0,m e_1-n e_2)$. Iteration gives
$$
 Z\le_{\rm cx}G_1(m,n),\qquad
 G_{1-\varepsilon}(m,n)\le_{\rm cx} Z-G_\varepsilon(m,n).
 \tag{MC11}
$$
For a vertical downward step apply (MC10) with the axes interchanged and reverse signs. Each comparison is preserved by adding independent noise with the same law to the two sides, so the successive comparisons telescope, including the noise on the right of the lower comparison. This uses no independence of the Busemann increments themselves.

