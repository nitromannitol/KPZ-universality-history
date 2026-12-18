# Translating through one update

Let $m_a(h)$ change the entries of a height profile $h$ from $h_r$ to $h_{r+1}+a$ in increasing order of $r\in\mathbb Z$. Each segment has its indicated orientation, including a decrease. At a fixed edge, all earlier entries have changed and all later ones are unchanged. For a map $Q$ of further updates and a test $T$ invariant under addition of constants, use
$$
 M^a_j(h,Q,T):=\mathbb E\int_{m_a(h)}T(Q)\,dQ_j .
$$
In a finite cone this is a finite sum. The horizontal row below uses a convergent sum on a half-line.

**Results.** For i.i.d. weights $0\le\omega\le1$, the finite affine launch estimate (LC2) in [the layer argument](../../synthesis/02-layers.md) is proved here for every $p>\mathbb E\omega$. For the stationary layer recursion the conclusions (4.7)–(4.9) of [Proposition 4.2](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec04.tex#L210-L224) are conditional only on the stationary means, independence, moments and second difference estimate in §4 below. One may use $\gamma_4=1/8$. The constants are uniform on compact slope intervals and for $a$ in each bounded subinterval of $[0,\infty)$.

The ordered paths and the correction on a horizontal row come from [Lemma 3.1](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec03.tex#L107-L175). The two-site modification and the triangle are those of [§4.2](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec04.tex#L178-L300). A single exchange of two weights gives both signs. For the term at large age we condition on the intervening layers. The mean change of the height given these layers is exact.

## 1. A comparison of two graphs

**Exchange formula, proved.** For two independent bounded nonnegative variables $w,U$ of the same law put $S(t)=\mathbb P(w>t)$. Choose $e\in\{0,1\}$ and set $R=e(w+U)$. In two coordinates $(u,v)$ use the oriented polygonal paths
$$
\begin{aligned}
 G&:\quad (0,w)\longrightarrow(w,w)\longrightarrow(w,R),\\
 G'&:\quad (0,U)\longrightarrow(w,U+ew)\longrightarrow(w,R).
\end{aligned}
$$
Let $Q$ be a finite vector of continuous piecewise affine functions on the containing rectangle, with finitely many pieces, independent of $w,U$. Let $T$ be continuously differentiable with bounded first derivatives. Write
$$
 \Omega=T(Q)\,dQ_j,\qquad
 C(u,v)=\sum_l\partial_lT(Q)\det\frac{\partial(Q_l,Q_j)}{\partial(u,v)}.
$$
Conditional on $Q$,
$$
 \mathbb E\left[\int_G\Omega-\int_{G'}\Omega\right]
 =\int_0^\infty\!\int_0^\infty
 \big[S(u)S(v-eu)-S(\max(u,v))\big]C(u,v)\,dv\,du .
 \tag{TR1}
$$
The integrand is taken as zero outside a rectangle containing the paths and the regions between them.

Indeed, close the difference by going from $(0,U)$ to $(0,w)$. This last integral has mean zero by exchangeability. The positively oriented boundary traverses the lower graph to the right. Thus the signed integral is $\int_0^w\int_w^{U+eu} C(u,v)\,dv\,du$, also when the graphs cross. Apply Green's formula separately on each polygon, cutting at the crossing and all changes of affine formulas. Internal edges cancel since the restrictions of $T(Q)$ and the tangential derivatives of $Q_j$ agree. Taking expectations gives (TR1) by independence. Endpoints of the random intervals have zero area even for laws with atoms.

~~~
      e = 0                               e = 1
  v                                   v
  U +----------+                  w+U             +
    |          |                                / |
  w +----------+                      w +-----/---+
    |          |                        |   /     |
  0 +----------+ u                    U + /       |
    0          w                        0         w   u
~~~

The two graphs in (TR1) are drawn with $U>w$ on the left and $U<w$ on the right. The vertical sides close the difference of the paths.

For $e=0$ and distribution function $F$ the coefficient is $-K_F(u,v)$, where $K_F(u,v)=F(\min(u,v))(1-F(\max(u,v)))$. For $e=1$ it vanishes at $v<u$ and equals $S(u)S(v-u)-S(v)$ at $v\ge u$. This is nonnegative for $1\le w\le2$. If both arguments of the product are at least one then $S(v)=0$, and otherwise one factor is one.

**Order, proved.** In the two uses below, every output is a maximum of three offers, a constant and translates of $u$ and $v$, with absent offers allowed. The first variable enters at origins strictly left of those of the second. Paths joining two horizontal rows or two time layers in reversed order meet, since their left-to-right order cannot change without a common site. Exchanging tails gives two new maximizers since neither can improve. Thus a pair of outputs $l<j$ cannot choose the second variable and the first variable respectively at a differentiability point. Their determinant is one if they choose the first and second variables respectively, and zero otherwise. For $l>j$ the signs reverse. Ties within a class do not affect the determinant. Between classes the exceptional lines have zero area.

## 2. A horizontal row

**Launch bound, proved.** Let $p>\mathbb E\omega$, $P=p+1$, $h^{[0]}_i=Pi$ and $h^{[t+1]}=\Psi_W h^{[t]}$ with an independent row of weights $W_i=1+\omega_i$ at each step, where
$$
 y_i=(\Psi_W h)_i=\max_{l\le i}\Big(h_l+\sum_{r=l}^iW_r\Big)=W_i+\max(h_i,y_{i-1}).
$$
For every integer $t\ge0$, $k\ge1$ and $|\theta|\le1/2$,
$$
 \mathbb E e^{\theta(h^{[t]}_k-h^{[t]}_0-Pk)/P}
 \le (e^{-\theta}/(1-\theta))^k\le e^{2k\theta^2}.
 \tag{TR2}
$$
Subtracting $i+t$ at site $i$ on row $t$ restores the unshifted affine launch. Spatial stationarity and replacing $\theta$ by $-\theta$ give (LC2).

**Finiteness, proved.** At fixed depth $t$ and displacement $L$ there are at most $\binom{L+t}t$ paths, each collecting $L+t$ independent terms. Since $P>\mathbb EW_i$, Hoeffding's bound gives probability at most $C_t e^{-c_t(L+z)}$ that some such score exceeds $Pi+z$ at site $i$, for $z\ge0$. The constants depend also on $p$ and the law. Thus all maxima are attained and the excesses over $Pi$ are stationary in $i$, nonnegative and have exponential tails. The rows are increasing. For fixed finitely many outputs after finitely many future rows, only finitely many origins matter simultaneously on $m_0(h^{[t]})$. Indeed the final profile has the law of $h^{[t]}+P$ independently of future rows. At this profile scores through remote origins tend to $-\infty$ by the same summable estimate with each fixed integer threshold applied at the total depth. The initial profile gives a finite lower trial. Each output increases, with expected total change $P$ by the endpoint laws.

**One update, proved.** Let $Q$ apply $s\ge0$ more independent rows and let $T(h)=\phi(h_j-h_i)$ for $i<j$ and bounded nondecreasing $C^1$ function $\phi$ with bounded derivative. For $h=h^{[t]}$ and $y=\Psi_W h$,
$$
 M^0_j(y,Q,T)\le M^0_j(h,Q\circ\Psi_W,T).
 \tag{TR3}
$$
Subtract $\sup\phi$ from $\phi$. This leaves (TR3) unchanged since both expected total changes are $P$. Fix edge $r\le j$. Write $c=y_r$, $H=h_{r+1}$, $b=\max(c,H)$ and $w=W_{r+1}$. Add an independent copy $U$. In the input to $Q$ put $y_{l+1}$ at $l<r$, variables $x,z$ at $r,r+1$, and propagate to the right by the row recursion from $z$ with the original $h_l,W_l$. This map is independent of $w,U$. On compact $(x,z)$ rectangles each tested output is a finite maximum since the origins to the left are fixed and a vertical trial has a uniform lower bound.

The edge of $m_0(y)$ is $c\le x\le b+w$ at $z=b+w$. For the image of the edge of $m_0(h)$ use the first row $W_{l+1},U,W_l$ on $l<r,l=r,l>r$ respectively. It has the required product law separately at each edge. Since $c\ge h_r$, that image traces
$$
 c+U\le x\le b+U,\qquad z=\max(H,x)+w .
$$

Prepend to the image the same graph from $c$ to $c+U$. Append to the direct edge the next such correction, which raises $z$ from $b+w$ by $U$ with $x=b+w$. The appended and prepended corrections coincide in the full profile at successive edges. Exchange $U,w$ on the extended image. Its graph now goes from $c$ to $b+w$ at $z=\max(H,x)+U$. On $[c,b]$ the direct and image integrals have equal expectations. With $x=b+u,z=b+v$, the remaining paths are exactly $G,G'$ with $e=1$. The determinant rule applies because $x$ enters only at $r$ and $z$ at sites $r+1$ and farther right. Thus $C=-\phi'\det\partial(Q_i,Q_j)/\partial(u,v)\le0$. The sign in (TR1) proves the comparison for the extended edges.

Sum from $r=-N$ to $j$. The last appended edge does not change $Q_j$. The first prepended edge, on the right of (TR3), only increases $Q_j$ and therefore has nonpositive integral since $\phi\le0$. Drop it and take $N\to\infty$ by the integrable variations.

**The exponential test, proved.** Iterate (TR3) back to the affine input. Each intermediate profile on its translation differs from the affine input by a nonincreasing sequence. Interpolating linearly to this profile, the derivative of $Q_j-Q_i$ is nonpositive by ordered maximizing origins. Only finitely many origins are used on this interpolation, since the change is bounded by $P$. The total increase of $Q_j$ on the translation is $P$. Thus, for $h=h^{[t]}$,
$$
 M^0_j(h,\mathrm{Id},T)\le P\mathbb E T(h).
$$
This holds for continuous bounded nondecreasing $\phi$ by convolution. Let $f_M$ equal $e^{\theta x/P}$ on $[0,\infty)$, replacing the part above $M>0$ by the tangent line at $M$ if $\theta>0$. Extend to $x<0$ by the tangent at zero. Apply the inequality with $i=-1,j\ge0$ and $\phi=f_M'$. Site $-1$ has moved to $h_0$ when site $j$ moves. Writing $X_j=h_j-h_0$, stationarity gives
$$
 \mathbb E[f_M(X_{j+1})-P f_M'(X_{j+1})]\le\mathbb E f_M(X_j).
$$
On $x\ge0$ one has $f_M(x)-P f_M'(x)\ge(1-\theta)f_M(x)$, also on the linear part since $\theta f_M'(M)\ge0$. Iterate from $X_0=0$ and take $M\to\infty$ by monotone convergence. The power series of $-\log(1-\theta)$ gives the second inequality in (TR2).

## 3. Time layers and the two weights

Let $H(t)$ have stationary differences in space and time, mean spatial increment $d$ and integrable squared unit increments. Suppose
$$
 H_i(t)=\max(H_{i-1}(t-1),H_i(t-1))+W_i(t)
$$
with i.i.d. weights of distribution function $F$ on $[0,1]$. At every time the profile pinned at station zero is independent of strictly later weights. Write $H=H(0)$, $V(k)=\operatorname{Var}(H_k-H_0)$, and use $Q_s$ for the last $s$ updates up to time zero. For a $C^1$ test $T$ on finitely many sites with bounded first derivatives, invariant under adding constants, set $M^a_{j,s}(T)=M^a_j(H(-s),Q_s,T)$. Pinning has no effect on the integrals. All integrals at finite $s$ have finite expectation by the finite cones, the second moments and linear growth of $T$ in the differences.

**Observation edge, proved.** At $s=0$ only edge $j$ contributes. Let $H^{j,t}$ be the profile a fraction $t$ of the way along that edge of $m_0(H)$. The expression needed in [(E1) of the endpoint argument](../../synthesis/02-endpoint.md) is precisely
$$
 M^0_{j,0}(T)=\mathbb E\Big[(H_{j+1}-H_j)\int_0^1 T(H^{j,t})\,dt\Big].
$$

At $s\ge0$ let $h$ be the pinned profile on layer $-s-1$ and $A_l=\max(h_{l-1},h_l)$. For $x\in\mathbb Z$ and real $u,v$ use the altered input to $Q_s$ given by
$$
 L_l^a(u,v)=
 \begin{cases}
 A_{l+1}+a+W_l(-s)& l<x,\\
 A_{x+1}+a+u&l=x,\\
 A_{x+1}+v&l=x+1,\\
 A_l+W_l(-s)&l>x+1.
 \end{cases}
 \tag{TR4}
$$
Let $P(i)$ denote the maximizing origin on this cut for terminal $i$, taking the rightmost in a tie. For $a=0$ write $Q=Q_s(L^0(u,v))$ and, for $i<j$, integers $n\ge1$ and nonnegative measurable $g$, define
$$
 D^{<n}_{ij}(g)=
 \sum_{s=0}^{n-1}\sum_x\int_{(0,1)^2} K_F(u,v)
 \mathbb E[g(Q)\mathbf1_{\{P(i)=x,\ P(j)=x+1\}}]\,du\,dv .
$$
Write $D_{ij}$ for the sum over all ages and $D_{ij}^{\ge n}$ for its restriction to $s\ge n$. Use the same notation for integrable signed tests. Let $P_{sx}(\alpha,\beta)$ be the probability of the corresponding event for $0,k$ with $u=W_x(-s)+\alpha$, $v=W_{x+1}(-s)+\beta$. In particular this experiment uses $L^0$ even when the two values exceed one.

**Finite identities, proved under these assumptions.** For integers $n,k\ge1$, real $a\ge0$ and $T_k(Q)=Q_0-Q_k+dk$,
$$
\begin{aligned}
 M^0_{j,0}(T)-M^0_{j,n}(T)
 &=\sum_{l>j}D^{<n}_{jl}(\partial_lT)-\sum_{l<j}D^{<n}_{lj}(\partial_lT),\\
 M^a_{k,0}(T_k)-M^a_{k,n}(T_k)
 &\le\sum_{s<n}\sum_{x=-s}^0\int_0^a\int_0^\alpha
 P_{sx}(\alpha,\beta)\,d\beta\,d\alpha,\\
 2M^a_{k,0}(T_k)&=(d+a)^2+V(k-1)-V(k).
\end{aligned}
\tag{TR5}
$$
Here and below ages start at zero.

**Changing the two maxima, proved.** Compare the translation after layer $-s$ with its image from the preceding layer. On image edge $x$ write $p=h_x,q=h_{x+1}$. Before adding the two weights the varying entries are
$$
 (\max(p+a,z),\max(z,q)),\qquad z:p\longrightarrow q+a .
$$
Replace this path by changing the first coordinate fully before the second. When $q\le p$ the first coordinate is constant, even for a decreasing edge. When $q>p$ the replacement followed by the reversed original traces the positive boundary, apart from retracing, of
$$
 (q+\alpha,q+\beta),\qquad
 \max(0,p+a-q)<\alpha<a,\qquad 0<\beta<\alpha .
$$
Indeed at height $q+\beta$ the original abscissa is $\max(p+a,q+\beta)$ and the replacement abscissa is $q+a$. There is no area at $a=0$. For $T_k\,dQ_k$ the curl is exactly the indicator of the ordered wins. Here $q=A_{x+1}$, so after adding the two weights the marks are the ones in $P_{sx}(\alpha,\beta)$. All other entries agree with $L^0$ except for the added $a$ strictly to the left of $x$. Removing this addition lowers only competitors. Both wins persist off the area-null tie lines. Dropping the restriction on $p,q$ and integrating over the full triangle bounds the replacement minus image by the corresponding summand of (TR5). The first mark must satisfy $-s\le x\le0$.

**Changing the noises, proved.** In the replacement the two successive motions at station $r$ go from $A_r+W_r$ through $h_r+a+W_r$ to $A_{r+1}+a+W_r$ with all other entries fixed. In the direct translation after the update the final noise is $W_{r+1}$ instead. Here the weights are on layer $-s$. In each case split the oriented segment at $A_r$ and $A_{r+1}+a$, canceling retracing. The middle segments have equal expected integrals since all other noises are distinct independent samples in either calculation.

Pair the last segment at $x$ with the first at $x+1$. Relabel the outside noises, which in both cases have their product law independent of the two marked sites. In the coordinates of (TR4), the direct translation repeats the same noise $w$ on the two sites at their joining point. The replacement takes independent noises $w,U$. Thus the direct path goes from $(0,w)$ through $(w,w)$ to $(w,0)$, and the replacement from $(0,U)$ through $(w,U)$ to $(w,0)$. These are $G,G'$ for $e=0$. Formula (TR1) gives minus the $K_F$ integral of the curl. For $T_k$ this is nonpositive for every $a$. For $a=0$ the determinant rule gives exactly the signs and measures in the first line of (TR5). Summing over the ages telescopes.

**The last edge, proved.** On edge $k$, $T_k\,dQ_k=-\mathrm d(T_k^2)/2$. At its endpoints the test has values $H_1+a-H_k+dk$ and $H_1-H_{k+1}+dk$. Their means are $d+a$ and zero, and their variances are $V(k-1)$ and $V(k)$. This proves the last line of (TR5).

## 4. Conditioning on the last layers

**Hypotheses.** Identify station $i$ on layer $t$ with $(i,t-i)$. On a neighborhood of the compact slope interval assume the stationary inputs just specified at every slope $r$, with time mean $b(r)$ per step at a fixed station. For every displacement by $l\ge1$ steps along either lattice axis assume the centered stationary difference has $L^p$ norm at most $C p\sqrt l$ for $p\ge1$. Assume for all small $h>0$ and admissible $r$,
$$
 b(r+2h)-2b(r+h)+b(r)\ge c h^3 .
 \tag{TR6}
$$
These assumptions are supplied by [the layer argument](../../synthesis/02-layers.md), §1 and §3 through “Width and shape”, given (TR2). To see (TR6), write $b(r)=\max_v(f(v)-rv)$. Take contacts $v_1,v_2$ at $r+h/2,r+3h/2$. They lie in a compact interior interval and $v_1-v_2\ge c h^2$ by concavity and the $1/2$-Hölder bound for $f'$. Convexity gives $2b(r+h)\le b(r+h/2)+b(r+3h/2)$. Testing the two outer slopes at these contacts bounds the second difference below by $h(v_1-v_2)/2$.

**Age estimate, proved under these hypotheses.** For all integers $n\ge1$, $j\in\mathbb Z$, tests as in §3 and $0\le a\le A$ with fixed $A<\infty$,
$$
 |M^a_{j,n}(T)-(d+a)\mathbb E T(H)|
 \le C n^{-1/8}\sum_l |l-j|\|\partial_lT\|_\infty .
 \tag{TR7}
$$
The constant depends only on $A$ and the uniform data in the hypotheses.

**The conditional mean, proved.** Sample the pinned input $h$ at slope $d$ and an independent copy $\hat h$, independently of the last $n$ layers $\mathcal S$. Through these same layers take all the outputs $Q$ of $m_a(h)$, its initial output $Q^0$ and $\hat Q=Q_n(\hat h)$. For the net change $D_j=Q_n((h_{l+1}+a)_l)_j-Q^0_j$, spatial stationarity after pinning gives
$$
 \mathbb E[D_j\mid\mathcal S,\hat h]=d+a.
$$
Indeed $h_{l+1}-h_1$ has the pinned law and the removed constant has mean $d+a$ after adding $a$. It suffices to replace the test along the path by $T(\hat Q)$.

**A bracket at two neighbors, proved.** Write $\Delta_i Q=Q_{i+1}-Q_i$. For each fixed $i$ consider the cones ending at $i,i+1$, pinning each input anew at $i$. Put $\tau=n^{-1/7}$ and use independent stationary inputs on the same slab at slopes $r=d\pm\tau,d\pm2\tau$. Include the two unmodified inputs at slope $d$. For sufficiently large $n$, except with probability $C n^{-12}$, every input and both outputs of each such profile differ from their planes
$$
 r(l-i),\qquad r(m-i)+n b(r)\quad (m=i,i+1)
$$
by at most $E=C_0\sqrt n\log(2+n)$ on the required cones including one extra input neighbor. Indeed the axis bounds give exponential tails on scale $\sqrt n$ by splitting displacements and choosing moment order proportional to $\log(2+n)$. Take a union bound over $O(n)$ sites. Use the same removed constant $h_i$ on the whole path $m_a(h)$. These translated inputs and their outputs then satisfy the same estimates with $4E$ by nonexpansion in the supremum norm.

For a maximizing origin $l$ at terminal $m$ of a slope $r$ profile, testing its path at slope $r'$ gives
$$
 (r'-r)(l-m)\le n[b(r')-b(r)]+16E .
$$
Use $r'=d+\tau$ first with a middle profile at $r=d$ and then with the upper profile $r=d+2\tau$. Every upper origin lies to the right of every middle origin, since their separation is at least
$$
 c n\tau^2-32E/\tau-1>0
$$
by (TR6) and $n\tau^3=n^{4/7}\gg E$. Using $d-\tau$ gives the lower comparison. Switching at an intersection of the upper path to $i$ and the middle path to $i+1$ bounds the middle increment above by the upper increment. Switching with the lower path to $i+1$ gives the other inequality. Thus all increments along the translation and that of $\hat Q$ lie in $[\Delta_i Q^-,\Delta_i Q^+]$ where $Q^\pm$ use $d\pm2\tau$. The expected width on this good event is at most $4\tau+Cn^{-6}$ by the two means and Cauchy–Schwarz on its complement.

**Cost of replacement, proved.** Put $U_i=A+\max_{i-n\le l\le i+1}|h_{l+1}-h_l|$. Its fixed moments in norm are $O(\log(2+n))$ by the exponential tails. Along the translation $Q_j$ has total variation at most $4U_j$. Indeed move all decreases first, preserving the order of increases. Each positive increment of the maximum can only increase under this rearrangement since all competing terms can only decrease. The positive increments now telescope to at most $2U_j$, since by nonexpansion every value stays within $U_j$ of its initial value. Apply the same argument to the reversed path for the negative increments.

Restricting also to $U_j\le C_1\log(2+n)$ costs probability at most $C n^{-12}$ for large enough $C_1$. On the excluded events use
$$
 \sup_Q|\Delta_i Q-\Delta_i\hat Q|\le2U_i+|\Delta_i Q^0|+|\Delta_i\hat Q|
$$
and fourth moments. Together the estimates give, uniformly for all $i,j$,
$$
 \mathbb E\big[4U_j\sup_Q|\Delta_i Q-\Delta_i\hat Q|\big]
 \le C\big(\tau\log(2+n)+n^{-6}\log^2(2+n)\big)\le C'n^{-1/8}.
$$
For bounded $n$ use the same moment bound without the bracket. Subtract the value at $j$ in each profile and telescope each coordinate to $j$. The last display proves (TR7) by bounded first derivatives and the conditional mean.

**Conclusion, proved conditional on the hypotheses of §4.** Apply (TR7) to $T_k$ at $j=k$, whose expectation is zero. In (TR5) at $a=0$ the right side of the identity is $-D^{<n}_{0k}(1)$. Monotone convergence gives
$$
 V(k)-V(k-1)=d^2+2D_{0k}(1),\qquad
 D_{0k}^{\ge n}(1)=-M^0_{k,n}(T_k)\le C k n^{-1/8}.
$$
Stationarity gives the same result at every pair separated by $k$. The measures are finite, so bounded derivatives and (TR7) give (4.8) by passage to the limit in (TR5). For $a>0$ insert (TR7) and the last line of (TR5) in its inequality. This gives (4.9) with $C k n^{-1/8}$ and the original triangular integral, for all $n,k\ge1$.

## 5. The age estimate for a sum over paths

**Extension, proved under the following hypotheses.** Fix $\theta>0$. In §4 replace the maximum evolution through $n$ layers by
$$
 Q_n(h)_m=\theta\log\sum_l B(l,m)e^{h_l/\theta}.
$$
Let $B$ be a random nonnegative matrix, independent of the inputs, supported on $m-n\le l\le m$ with a positive entry for each $m$. Assume all ordered two-by-two minors are nonnegative. Assume the same stationary laws of differences, means, moments and (TR6) for this evolution. Then (TR7) holds with constants also depending on $\theta$.

**Proof.** Additive equivariance gives the same conditional mean and nonexpansion gives the same event for the planes. Let $\pi_m^r$ be the probability on origins proportional to the summands of a profile at slope $r$, allowing the middle changes at $r=d$. Comparing with $r'$ on this event gives
$$
 \sum_l \pi_m^r(l)\exp\left(\frac{(r'-r)(l-m)-n[b(r')-b(r)]}{\theta}\right)\le e^{16E/\theta}.
$$
This follows by bounding the exponential ratio of two input weights using the input planes and then the ratio of sums using the output planes. Thus the origin inequality in §4 holds with $32E$ except for origin mass at most $e^{-16E/\theta}$. The same separation holds since $n\tau^3\gg E$. For the middle terminal $i+1$ and upper terminal $i$, at least fraction $1-2e^{-16E/\theta}$ of the product of sums therefore comes from origins $l<l'$ respectively. Each product $B(l,i+1)B(l',i)$ is at most $B(l,i)B(l',i+1)$ by the minor assumption. Sum and take logarithms. This gives the upper bracket up to $-\theta\log(1-2e^{-16E/\theta})$ for large $n$. Using the lower profile at $i+1$ and the middle profile at $i$ gives the lower bracket with the same error.

The variation proof in §4 still works since $\log(s+x')-\log(s+x)$ decreases in $s$ for $x'>x>0$. All remaining bounds in §4 are unchanged. This extension concerns only (TR7). The two local update computations of §§2–3 use maxima.

**Other powers, proved under the same hypotheses with (TR6) changed.** For either evolution one can replace $ch^3$ in (TR6) by $ch^\nu$ for a fixed $\nu\ge2$. Then (TR7) holds with each exponent $\gamma$ in $(0,1/(2\nu))$. Take $\tau=n^{-\zeta}$ with $\gamma<\zeta<1/(2\nu)$. The separation is at least $cn\tau^{\nu-1}-64E/\tau-1$, which is positive for large $n$ since $n\tau^\nu\gg E$. The factor $\log(2+n)$ is absorbed by $n^{\zeta-\gamma}$.

## Dependencies and use in the proof

**Proved reductions.** Substitute §2 for the import of released Lemma 3.1 in [§1 of the layer argument](../../synthesis/02-layers.md). Use §§3–4 before the two-site comparison. The bracket uses the secant argument of [the short unified proof](../../../../unified/kpz-unified-short.tex#L5302-L5365). The conditional mean removes the averaging over spatial translates, both approximations by affine profiles and any separate estimate for growing test diameter. No insertion, scale exponents, path frequency, coalescence or independence of stationary increments is used here. One may take $K_0>100$ for the age condition $K_0>12/\gamma_4+4$, in addition to the other cutoff requirements of the comparison.

**Scope, proved.** The local formulas and the bound at the affine launch permit arbitrary laws on $[0,1]$. None uses a density. The order of the two classes and the two specific recursions are lattice inputs. Formula (TR1) itself only needs the two curves, the independent pair and the regularity for Green's formula. The conditional mean uses only a stationary pinned input independent of a common slab and equivariance under additive constants. Applying the age estimate to continuous log-concave $F$ with closed support $[0,1]$ requires no further density bound in §§1–4. The later identification of $D_{ij}$ through comparison and the strict inequality $D(d)>d^2$ still require the inputs of [the comparison](../../synthesis/02-comparison.md) and [the excess argument](../../synthesis/02-excess.md).
