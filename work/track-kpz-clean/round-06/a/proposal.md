# A horizontal estimate and the stationary field

Let $[i,t]=(i,t-i)$. The **station** of a vertex is $i$, its **layer** $t$. The two steps increase $t$ by one and increase $i$ by zero or one. Use independent copies of a real random variable $Y$, with distribution function $F$, mean $m$ and essential supremum $b_*$. For arrival sums let $L_{s,t}(i,j)$ maximize the sum from $[i,s]$ to $[j,t]$ counting $(s,t]$. For departure sums let $L(x,z)$ count the source and omit the target. Set impossible scores to $-\infty$ and empty scores to zero. A **geodesic** maximizes between its endpoints. Use the largest maximizing predecessor at every tie unless otherwise specified. This gives the **rightmost geodesic**. Its subpaths obey the same rule by splicing, since a switch to a larger maximizing predecessor would improve the reverse lexicographic order of the entire path.

Assume first that $F$ is continuous and log-concave with support $[0,1]$. The arguments here only need a nonconstant law on $[0,1]$ and a gap below $b_*$ at the contacts under consideration. A positive affine change of units is allowed. We include the changes for unbounded weights. In this case assume an exponential moment of $|Y|$ and, after a fixed translation making $m>0$ and $0<F(0)<1$, assume for some $a\ge0$ and $c,C>0$ that $S=1-F$ satisfies
$$
 S(u+v+a)\le C S(u)S(v),\qquad F(-u-v)\le C e^{-cv}F(-u)
 \quad(u,v\ge0).
 \tag{HR1}
$$
Appendices A and B prove the horizontal estimate for this case and treat directions attaining $b_*$. Appendix C gives the additional conclusions for a continuous log-concave distribution function.

Let $g(z)=\lim_{n\to\infty} n^{-1}\mathbb E L(0,nz)$ on nonnegative lattice vectors, with continuous homogeneous extension to the quadrant. Write
$$
 f(v)=g(v,1-v),\qquad b(d)=\max_{0\le x\le1}(f(x)-dx),\qquad
 p=d+b(d),\qquad \psi_d(x)=b(d)+dx-f(x).
$$
Coordinate exchange gives $f(x)=f(1-x)$. A **contact** of $d$ is a zero of $\psi_d$. Let $\mathcal V=\{0<v<1:f(v)<b_*\}$ and let $\mathcal D$ consist of the slopes $d$ with all contacts in $\mathcal V$. Use constants uniform on each fixed compact subset of $\mathcal D$, allowing dependence on the law and a fixed compact neighborhood in $\mathcal D$.

**Proposition, proved here and in the next two sections.** The function $f$ is locally $C^{1,1/2}$ on $\mathcal V$. Every $d\in\mathcal D$ has one contact $v(d)$, locally Hölder as a function of $d$, and $b'(d)=-v(d)$. For each fixed $v\in\mathcal V$, almost surely the limits
$$
 B^v(x,y)=\lim_{n\to\infty}\big[L(x,z_n)-L(y,z_n)\big]
$$
exist simultaneously for every lattice pair and every sequence $|z_n|_1\to\infty$ with $z_n/|z_n|_1\to(v,1-v)$. They are independent of the sequence. In the array reversed in both axes they have the representation $H(-x)-H(-y)$, where $H([i,t])=H_i(t)$ has stationary differences and satisfies
$$
 H_i(t)=Y_{[i,t]}+\max(H_i(t-1),H_{i-1}(t-1)).
$$
Its mean increments in the two lattice directions are $p,b(d)$ for $d=f'(v)$. The profile on each layer, pinned at station zero, is independent of the later layers. Every centered axis increment over $l$ steps has $L^u$ norm at most $Cu\sqrt l$ for $u\ge1$, and
$$
 \left\|\max_{|i|\le l}|H_i(t)-H_0(t)-di|\right\|_u\le C u\sqrt l
 \qquad(l\ge1,\ u\ge1).
 \tag{LC3}
$$

First we construct stationary differences for every supporting line with slope in $\mathcal D$. Upper bounds on their fluctuations give differentiability. This identifies the field on the original probability space and allows us to insert one site between two sources. The resulting lower bound on spatial fluctuations gives both powers in the scale comparison.

## Shape and concentration

**Proved.** A maximum over a nonempty finite family of paths with fixed prices, using at most one arrival on each of $n$ independent layers, has centered $L^u$ norm at most $Cu\sqrt n$. For bounded laws use bounded differences. For (HR1) choose $b$ with $CS(b)\le1/2$ and iterate the first inequality at $v=b$. This gives $S(x+t)\le C'e^{-c't}S(x)$ for $x,t\ge0$, also for $x$ bounded below with adjusted constants.

Indeed, condition on all layers but one. The maximum is $\max_i(a_i+Y_i)$ for deterministic prices on that layer, possibly clipped from below by a constant. Before clipping let $M$ be a median and put $r_i=M-a_i$. Then $F(r_i)\ge1/2$, $\sum S(r_i)\le\log 2$ and $\sum\mathbb P(Y\ge r_i)\ge1/2$. The residual bound and a union bound give upper tail $Ce^{-ct}$ at $M+t$. For the lower tail below $M-t$, if some $r_i\le t/2$, use $F(-t/2)$. Otherwise the residual bound at $r_i-t/2$ with the upper argument tending up to $r_i$ gives $\sum_i S(r_i-t/2)\ge c'e^{c't}$. Use the product formula. Clipping is a contraction. Thus the centered exponential moment is at most $e^{C\theta^2}$ for $|\theta|\le c$ by Taylor's formula. Reveal the layers in order. Jensen's inequality over the remaining layers gives the same conditional estimate for each martingale increment. Multiplication and the choices $\theta=\pm c/\sqrt n$ prove the claim.

Superadditivity along multiples gives $g$ on integer rays and its concave homogeneous extension on rational vectors. Every point mean is at most its shape. On the simplex $f\ge m$, and for each $\lambda>0$ with finite moment the binomial count gives
$$
 f(x)\le\frac{\log\mathbb E e^{\lambda Y}-x\log x-(1-x)\log(1-x)}{\lambda}.
$$
This gives continuity at the two endpoints by sending $\lambda$ down to zero after approaching the endpoint. Concavity gives continuity in the interior. For finite $b_*$ and no atom there, $\mathbb E e^{\lambda(Y-b_*)}\to0$ as $\lambda\to\infty$. The same bound thus gives $\sup f<b_*$. In particular $\mathcal V=(0,1)$ in the continuous case, also when $b_*=\infty$.

For the uniform lower estimate on means at length $n$ round both coordinates of the displacement down to multiples of $\lfloor n/K\rfloor$ for fixed $K\ge2$. There are finitely many rays and a deterministic continuation of at most $2n/K$ steps, with mean $m$ per step. Use uniform continuity and let $K$ tend to infinity. The concentration just proved and a polynomial union give the same uniform convergence of scores divided by $n$, almost surely and in first mean, for each fixed $C<\infty$ simultaneously over all pairs at duration $n$ in $[-Cn,Cn]^2$. This applies separately to both conventions. At displacement $(n,1)$ the two boundary paths, after removing their common counted endpoint, give independent sums of $n$ variables. The central limit theorem gives an expected absolute difference at least $c\sqrt n$ for large $n$. Thus $g(n,1)\ge(n+1)m+c'\sqrt n$ and likewise at $(1,n)$. Both $p,b(d)$ exceed $m$ by a uniform margin on compact slope sets, and the contacts stay uniformly interior. The contact graph is closed, so $\mathcal D$ is open. By Appendix B every supporting slope at a point of $\mathcal V$ belongs to $\mathcal D$. Thus all the estimates below apply uniformly over every compact subset of $\mathcal V$. Indeed supporting slopes there are bounded by the secants to the endpoints and have a closed graph, so their union is compact in $\mathcal D$. Whenever we vary a slope by an amount tending uniformly to zero we use one larger compact subset of $\mathcal D$ and take the same exponent $\kappa$ throughout.

## Translating a horizontal row

**Lemma, proved.** From $h_i^0=pi$, $p>m$, iterate with a fresh independent row at each step,
$$
 y_i=(\Psi_Y h)_i=\max_{l\le i}\left(h_l+\sum_{k=l}^iY_k\right)
 =Y_i+\max(h_i,y_{i-1}).
$$
Write $h^n$ for the resulting row at depth $n$. Uniformly on compact subintervals of $p>m$, for $n\ge0$, $k\ge1$ and $|\theta|\le c$,
$$
 \mathbb E e^{\theta(h_{i+k}^n-h_i^n-pk)}\le e^{Ck\theta^2}.
 \tag{LC2}
$$
At fixed depth the maximum is attained. Indeed at horizontal displacement $l$ there are at most $(1+l+n)^n$ paths of $l+n$ steps. Apply exponential Markov with a small fixed $\theta>0$ for which $\mathbb E e^{\theta(Y-p)}<1$ and sum over $l$. The vertical trial gives the other tail. Thus $|h_i^n-pi|$ has tail $C_n e^{-cx}$ at $x\ge0$, with $c$ independent of depth.

Here is the proof for $0\le Y\le1$. For (HR1) use Appendix A. Add one to each weight and to $p$, raising the height at $(i,n)$ in row coordinates by $i+n$. Write $W=1+Y$, $P=p+1$ and use the shifted rows until the end of the proof.

For a profile $h$ let $m_0(h)$ change each $h_r$ to $h_{r+1}$ in increasing order of $r$. At edge $r$ the entries to its left have changed and those to its right have not. For a further sequence $Q$ of independent row updates, possibly empty, and indices $i<j$ put
$$
 M_j(h,Q)=\mathbb E\int_{m_0(h)}\phi(Q_j-Q_i)\,dQ_j
$$
for bounded nondecreasing $C^1$ functions $\phi$ with bounded derivative. Each row is increasing, so $Q_j$ increases along the translation, with total expected change $P$ by spatial stationarity of increments. The calculation reduces almost surely to finitely many origins. The completely translated input has the law of $h+P$ independently of future rows. Scores through remote origins at this input tend to $-\infty$ by the same summable path estimate at the total depth, whereas the initial input supplies a finite trial. We show that for $y=\Psi_W h$,
$$
 M_j(y,Q)\le M_j(h,Q\circ\Psi_W).
 \tag{TR3}
$$

**Area calculation, proved.** Fix edge $r\le j$ and put $C_0=y_r$, $H=h_{r+1}$, $B=\max(C_0,H)$, $w=W_{r+1}$. Use a fresh copy $U$ of $w$. For the inputs of $Q$ put $y_{l+1}$ at sites $l<r$, variables $X,Z$ at $r,r+1$, and propagate to the right by the original row recursion starting from $Z$. This map is independent of $w,U$. The direct edge moves $X$ from $C_0$ to $B+w$ at $Z=B+w$. In the image of the input translation use the first row $W_{l+1},U,W_l$ for $l<r,l=r,l>r$ respectively. It has the right law on each edge. Since $C_0\ge h_r$, on this image
$$
 X:C_0+U\longrightarrow B+U,\qquad Z=\max(H,X)+w.
$$
Prepend the same graph from $C_0$ to $C_0+U$. Append the next such correction to the direct edge by raising $Z$ by $U$ with $X=B+w$. These corrections agree between consecutive edges in the full profile. Exchange $U,w$ on the extended image. Up to $X=B$ the expected integrals agree. In the coordinates $u=X-B$, $v=Z-B$ the remaining direct path runs from $(0,w)$ through $(w,w)$ to $(w,w+U)$, the other from $(0,U)$ to $(w,w+U)$ on $v=u+U$.

For a form $\Omega=T(Q)\,dQ_j$ write $\mathcal C=\sum_l\partial_l T(Q)\det\partial(Q_l,Q_j)/\partial(u,v)$. Closing the left side adds zero in mean by exchangeability. Thus the expected direct integral minus the expected image integral is $\mathbb E\int_0^w\int_w^{U+u}\mathcal C\,dv\,du$, also when the graphs cross. This is Green's formula on each affine piece of the maxima, with internal boundaries canceling since tangential derivatives agree. On compact rectangles there are finitely many pieces by the preceding path estimate and a fixed lower trial. The mean signed multiplicity is
$$
 S_W(u)S_W(v-u)-S_W(\max(u,v)),\qquad S_W(z)=\mathbb P(W>z),\quad u,v>0 .
 \tag{TR1}
$$
It vanishes at $v<u$. At $v\ge u$ it is nonnegative since either one factor is one, or $v\ge2$ so the subtracted term vanishes.

The determinant for $l<j$ is zero or one. Indeed each output is the maximum of a constant and translates of $u,v$, with absent offers allowed. The origin of the first variable is strictly to the left of those of the second. Paths in reversed order must meet, and exchanging their tails would give ties between different offers. These ties are confined to finitely many lines. Thus the determinant is one exactly for the two ordered choices, almost everywhere. For $l>j$ the signs reverse. In our test $\mathcal C=-\phi'\det\partial(Q_i,Q_j)/\partial(u,v)\le0$. This proves the extended-edge inequality.

Subtract $\sup\phi$ without changing (TR3). Sum from $r=-N$ to $j$. The last appended correction leaves $Q_j$ unchanged and the first prepended correction has nonpositive integral on the right since it only increases $Q_j$. Discard it and take $N\to\infty$ by integrability of the total changes.

**Exponential test, proved.** Iteration of (TR3) gives $M_j(h^n,\mathrm{Id})\le P\mathbb E\phi(h^n_j-h^n_i)$. Indeed each intermediate profile of the initial translation is the affine input plus a nonincreasing sequence. Along linear interpolation to this profile, $Q_j-Q_i$ cannot increase by the ordering of maximizing origins. The total change of $Q_j$ on translating the affine input is exactly $P$.

Let $G(x)=e^{\theta x/P}$ on $x\ge0$, $|\theta|\le1/2$, using the tangent beyond a cutoff $M>0$ for $\theta>0$, and extend by the tangent below zero. Use $\phi=G'$ by smooth approximation, $i=-1$ and $j\ge0$. When site $j$ moves, site $-1$ has already moved to $h_0^n$. Writing $X_j=h_j^n-h_0^n$, stationarity yields
$$
 \mathbb E[G(X_{j+1})-P G'(X_{j+1})]\le \mathbb E G(X_j).
$$
On $x\ge0$ the bracket is at least $(1-\theta)G(x)$, including on the linear part. Iterate and let $M$ increase to infinity by monotone convergence. Thus
$$
 \mathbb E e^{\theta(X_k-Pk)/P}\le \big(e^{-\theta}/(1-\theta)\big)^k\le e^{2k\theta^2}.
 \tag{TR2}
$$
Undoing the shift proves (LC2).

## Stationarity without differentiability

**Proved.** In unshifted coordinates put $H_i(t)=h_i^{t-i}$ for depth $t-i\ge0$. This solves the layer recursion at positive depths. At $r\ge1$ and $k\ge1$ one has
$$
 H_0(r+k)-H_0(r)=\max_{l\ge0}
 \{B_l+L_{r-l,r+k}(-l,0)-pl\},\qquad
 B_l=H_{-l}(r-l)-H_0(r)+pl.
$$
Horizontal steps on the starting row are allowed by the recursion at positive depth. Independence of the $B_l$ from the scores is unnecessary. Take $a>0$ small compared with $p-m$. For $l>Dk$ the probability that the $l$th offer beats the vertical trial by $z\ge0$ is at most $Ce^{-c(l+z)}$. Indeed exclude $B_l>al+z/3$, $L_{r-l,r+k}(-l,0)-pl>-2al+z/3$ and a vertical score below $-al-z/3$. Use (LC2), the path bound with $\binom{k+l}k\le e^{o_D(1)l}$, and the exponential moment, taking $D$ large. Summation gives truncation error $O(u)$ in $L^u$.

Resetting $B_l$ to zero for $0\le l\le Dk$ costs $Cu\sqrt k$ in $L^u$. Indeed (LC2) bounds each centered horizontal increment of length $l$ by $Cu\sqrt l$. In a dyadic interval of length comparable to $k$, the maximum increment of each subdivision depth $j$ has norm at most $Cu\sqrt k\,2^{-j(1/2-1/u)}$ by summing moments. Sum for $u\ge4$ and use order four below four. The reset maximum has centered norm $Cu\sqrt k$ by layer concentration. Its mean $m_k$ is independent of $r$, and $m_k/k\to\sup_{z\ge0}(g(z,1)-pz)=b(d)$ by uniform shape convergence and homogeneity, since $D$ can include all contact ratios $v/(1-v)$.

Translate the origin to an independent uniform depth among $1,\ldots,N$, pin at this origin and take a joint subsequential weak limit of the field and the weights in the countable product. Extend the launch by $pi$ at nonpositive depths. At each fixed finite set of sites the extension is used with probability tending to zero. For fixed sites only finitely many shifts place them near the launch row, with finite moments by the fixed-depth estimate. The bounds for unit increments give tightness, and horizontal stationarity of differences and telescoping the depth average give joint translation invariance of the limiting differences and weights. The recursion passes by continuity. At finite depth each finite list of layer differences is independent of the weights in strictly later layers. This passes on cylinders since the translated weight law is fixed. Uniform integrability gives horizontal mean $p$. If the vertical mean is $q$, then $|kq-m_k|\le C\sqrt k$ for every $k$, so $q=b(d)$. The bounds give both axis estimates. Splitting a layer increment along the two axes and repeating the dyadic estimate gives (LC3).

# Width, fluctuations and differentiability

Work at slope $d$. Let $K_{s,t}(i,j)=L_{s,t}(i,j)-d(j-i)-b(d)(t-s)$, $K_h(y)=K_{0,h}(0,y)$ and $R(\pi)$ the score of a path centered by the same plane. We use $X^-=\max(0,-X)$, so $\mathbb E K_h(y)^-$ is the expected negative part. Let $a_h(y)=-\mathbb E K_h(y)$ and let $c_h$ be the first integer minimizing $\mathbb E K_h(y)^-$ over $0\le y\le h$. For $T\ge1$ set
$$
 A_T=T^{1/8}+\max_{0\le h\le T}\mathbb E K_h(c_h)^-,\qquad
 I_T=\{0\le y\le T:a_T(y)\le MA_T\},\qquad W_T=\#I_T,
$$
using integer displacements and one fixed sufficiently large $M$. For bounded laws one may use $1$ in place of $T^{1/8}$ throughout, with both definitions made only for $T\ge1$. The term $T^{1/8}$ covers the largest weights before we have a lower bound for $A_T$.

**Scale comparison, proved here and in the next section.** There are $c,C>0$ and $0<\kappa<1/4$ such that for all $1\le h\le T$,
$$
 A_T^2\asymp W_T,\qquad W_T\ge c\sqrt T,\qquad
 c(T/h)^\kappa\le W_T/W_h\le C(T/h)^{1-\kappa}.
 \tag{LC1}
$$
We first prove $T\le CA_T^2W_T$ and $A_T^2\le CW_T$. These two bounds suffice for differentiability.

## One path and all its segments

**Elementary bounds, proved.** Put $A=A_T$, $W=W_T$. For $h\le T$ let $U_h(i)$ and $V_h(j)$ be the maximum centered scores from one start and to one terminal, respectively, with the other endpoint free. Their means are nonpositive. Choosing each successive optimizing endpoint before exposing the next slab gives superadditive means, forward for $U$ and backward for $V$. Their limiting rates are zero by uniform convergence to the shape. Testing displacement $c_h$ now shows that their positive parts have means at most $A$. Concatenating such deterministic trials gives subadditivity of $A_T$, which is also nondecreasing. Crossing and exchanging tails gives, for ordered starts $i<i'$ and ends $j<j'$,
$$
 K(i,j)+K(i',j')\ge K(i,j')+K(i',j)
$$
on common cuts. Taking starts $0,1$ and ends $y,y+1$ and averaging proves convexity of $a_h$ on integers. In particular $I_T$ is an interval containing $c_T$.

**Disjoint witnesses, proved.** Consider finitely many lists of $k$ tests in finitely many independent real coordinates. In each list the tests depend on disjoint sets of coordinates and all are increasing. The probability that some list passes can only increase if each test position uses an independent copy of the array. Indeed split one coordinate at a time. Given all other variables, each list fails, succeeds automatically or imposes an upper set condition at just one position. In the last case the probability of the union with one shared coordinate is the largest of the position probabilities by nesting. Independent copies give at least this probability. Iterate. Reversing order proves the same statement for decreasing tests.

For a finite layered graph with prescribed start and end sets let $K$ be the largest score among the connecting paths. Let $G_s$ be the event that some such path has every segment of score strictly greater than $-s$. If each centered step is at least $-s$, then
$$
 \mathbb P(K\le-2ks)\le(1-\mathbb P(G_s))^k\qquad(k\ge1).
 \tag{SA7}
$$
At each reachable vertex put $D$ equal to minus the best score there from the starting set. Along an edge $D$ increases by at most minus its score, hence by at most $s$. On the left event, every connecting path goes from $D=0$ to $D\ge2ks$. For $0\le j<k$ take the first visit to $D\ge(2j+1)s$ and the last preceding visit to $D\le2js$. The intervening segment scores at most $-s$ and all its counted arrivals lie in $B_j=\{2js<D\le(2j+2)s\}$. For a fixed set $B$ the event that every path has such a low segment counted entirely in $B$ depends only on $B$, decreases in its weights and implies $G_s^c$. The observed $B_j$ are disjoint. Apply the preceding inequality to the finite list of possibilities, then discard the restrictions to $B_j$ in the independent copies.

On at most $CT^2$ sites and for $s\ge aT^{1/8}$, $a>0$ fixed, the error $E_s^\pm=\sum_z(\pm Y_z-s/2)_+$ satisfies
$$
 \mathbb E e^{cE_s^\pm}\le\exp(C'T^2 e^{-c's})\le C_a .
 \tag{SA8}
$$
This follows by independence and the exponential moment. Lower clipping at $-s/2$ thus makes (SA7) available when $s/2$ exceeds the bound on the absolute plane step. It can only help $G_s$ and increases $K$ by at most $E_s^-$. For bounded weights with the bounded convention use $s$ above a fixed constant.

**Lower tail, proved.** For each feasible prescribed pair of duration $h\le T$ with score $K$, $u\ge0$ and $0<r\le1$,
$$
 \mathbb P(K\ge-u)\ge r
 \quad\Longrightarrow\quad
 \mathbb P(K<-z)\le C\exp\big[-cz/(u/r+A/r^2)\big]\quad(z\ge0).
 \tag{LC4}
$$
Indeed the probability of some prefix from this start scoring above $bA$, $b>2$, is at most $2/(b-2)$. Stop at the first such end and append a trial with displacement $c_l$ for the remaining duration $l$. With conditional probability at least $1/2$ it loses at most $2A$. Use the free positive-part bound. Stopping backwards gives the same bound for suffixes to this terminal. Take $b=2+8/r$. Except with probability $r/2$ all these upper bounds hold, so with probability at least $r/2$ a high path has all segments scoring above $-s$ for $s=u+C A/r$ with $C$ large. Equations (SA7) and (SA8) after clipping bound $\mathbb P(K\le-3ks)$ by $(1-r/2)^k+C e^{-cks}$. This proves (LC4). In particular the choice $y=c_h$ gives an exponential lower tail in units $A$ by Markov's inequality. The same reasoning uses only fresh layers, including when stopping backwards since the starting cut is omitted.

## All paths from a moving interval

**Path estimate, proved.** Put $q=c_T/T$. In a deterministic interval of $T$ steps consider all path segments with either endpoint in a prescribed interval of width $W$ in the coordinate $i-qt$. With $\operatorname{diam}_q$ denoting diameter in this coordinate,
$$
 \mathbb P\left(\sup_\pi\{R(\pi)/A+c\,\operatorname{diam}_q(\pi)/W\}>z\right)
 \le Ce^{-cz}\quad(z\ge1).
 \tag{LC5}
$$

First $|c_h-qh|\le2W$ for every $h\le T$. Indeed sums of up to three preferred displacements $c_l$ of combined duration $T$ lie in $I_T$ for $M\ge3$ by concatenation. Subtracting two such sums with the same remainder gives $|c_{r+s}-c_r-c_s|\le W$ for $r+s\le T$. Thus $c_r-qr$ is additive to error $2W$ on residues modulo $T$, splitting at $T$ for a wrap. Average in the second residue.

For $W$ consecutive starts on the initial cut the probability of some $U_T(i)>zA$ is at most $8/z$ when $z\ge4(M+1)$. Prepend an independent $T$-slab from a fixed site whose translate of $I_T$ covers the starts. Conditional on the chosen start the incoming negative part has mean at most $(M+1)A$, by the mean cost and free positive-part bound. Use Markov and $\mathbb E U_{2T}^+\le2A$.

Take a cell of width $DW$ in moving coordinates and let $H=\epsilon DM$. Test whether a segment starting in this cell at some time scores at least $HA$, or has absolute moving displacement at least $DW$ and score at least $-HA$. We make the probability at most $10^{-12}$ by choosing $\epsilon$ small, then $D$ a large integer, then $M$ large.

Stop at the earliest successful end and append a preferred trial to the last cut. On the relaxed event ending there, stop backwards at the latest successful start and prepend a preferred trial from the first cut. Each extension loses at most $2A$ with conditional probability at least $1/2$ and changes the moving displacement by at most $2W$. Thus at factor four in probability we may test full paths from a cell enlarged by $2W$ on either side, relaxing thresholds by $4A$ and $4W$.

Except with probability $CD/H$ the free scores there are at most $HA/2$ once $\epsilon D$ is large. For right displacement round the start up to a grid point $i'$ of mesh $\lfloor DW/8\rfloor$. The boundedly many preferred grid scores are at least $-HA$ except with probability $C/H$. The terminal $j$ lies at or beyond $i'+c_T+DW/2$. Switch with the preferred path from $i'$ and subtract the free upper bound from the original start. This gives $K_{0,T}(i',j)\ge-4HA$.

At this grid start put $y=c_T+\lfloor DW/2\rfloor$, discarding $y>T$. Let $r$ be the probability of a score at least $-4HA$ to some end at or beyond $i'+y$. A preferred path from $i'+y-c_T$ to $i'+y$ scores at least $-2A$ with probability at least $1/2$. The intersection has probability at least $r/2$ by positive association of increasing events, which follows by conditioning on coordinates and the one-variable independent-copy covariance formula. For $r>0$ exclude a free score above $4A/r$ from the latter start at cost at most $r/4$. Switching now gives $\mathbb P(K_T(y)\ge-(4H+2+4/r)A)\ge r/4$. By (LC4) and convexity,
$$
 c D M A\le a_T(y)\le C(H/r+1/r^2)A .
$$
Indeed $a_T(c_T)\le A$ and the first point outside $I_T$ is at most $W$ steps away in this direction. Thus $r\le C(\epsilon+(DM)^{-1/2})$. Round down and reverse sides for left displacement. All bounds have the stated size in the indicated order of choices.

Clip from above at $HA/2$ so each step scores at most $HA$. The tests in this array imply those in the original array. Cut a path whenever the score from the last cut first reaches $HA$ or the absolute moving displacement first reaches $DW$. A completed piece scores at most $2HA$ and below $-HA$ unless its cell passes. The last incomplete piece scores at most $HA$. For $l$ completed pieces there are at most $2\cdot5^l$ lists of starting cells using a fixed partition into cells of width $DW$. For each list the probability of $k$ specified tests in order on disjoint counted layers is at most $10^{-12k}$. Stop successively at the earliest possible end in the specified cell. Every subsequent test must remain possible and uses fresh layers. Thus the existence of a path with $l\ge1$ completed pieces and at least $l/4$ successes costs at most $2\cdot10^l10^{-3l}$. Otherwise its score is at most $(1-l/4)HA$. Its diameter is at most $2(l+1)(DW+1)$. Taking the coefficient of the diameter at most $H/[16(D+1)]$, the penalized quantity is at most $2H$ off this exceptional event and at most $4H(l+1)$ always. Sum in $l$ and restore the weights by (SA8) over the $O(T^2)$ possible sites. A half-turn handles a terminal window. The endpoint correction is at most twice the largest absolute endpoint weight, bounded by $C A+2E_{CA}^++2E_{CA}^-$ on the same union of cones.

**Relation to the shape, proved.** Let $\ell_d(s)$ be the length of $\{\psi_d\le s\}$ in $[0,1]$. Then
$$
 |Tx-c_T|\le C W(1+T\psi_d(x)/A),\qquad
 W\asymp T\ell_d(A/T).
 \tag{LC6}
$$
At cuts $rT$ partition stations into cells of $W$ sites shifted by $rc_T$, with cell zero containing zero at the initial cut. Let $Y_{ij}$ be the maximum centered score in units $A$ between cells $i,j$ of consecutive cuts. Equation (LC5) implies
$$
 \mathbb E e^{\theta Y_{ij}}\le C e^{-2\delta |i-j|}
 \tag{H2}
$$
for some $\theta,\delta>0$. Sum products over cell lists across $n$ independent slabs, keeping half the decay for net displacement and summing the rest. This gives $\mathbb E e^{\theta K_{nT}(y)/A}\le C^n e^{-\delta|y-nc_T|/W}$. Jensen with $y=\lfloor nTx\rfloor$ and the mean shape limit prove the displacement bound and $T\ell_d(A/T)\le CW$. Conversely $a_T(y)\ge T\psi_d(y/T)$, and dilation towards a contact gives $\ell_d(Ms)\le M\ell_d(s)$. The extra lattice unit is absorbed by $T\ell_d(A/T)\ge c$ since $A\ge1$ and $f$ is uniformly Lipschitz near contacts. Equation (LC5) therefore holds also in the frame of every contact $v$, by a bounded cover. In (H2) we may likewise replace $c_T$ by $\lfloor vT\rfloor$.

## Two comparisons before insertion

**A selected path, proved.** We have $T\le CA^2 W$. For $V=V_T(0)$, (LC4) on the preferred trial and (LC5) give $\|V\|_2\le CA$ and confine a selected maximizing path $\pi$ to a deterministic tube of radius $CW$ with probability at least $3/4$. The relation $A_T=o(T)$ follows uniformly by testing rounded contacts in the definition, applying uniform shape convergence and bounding the small durations separately. The maximizing displacement $y$ has $\psi_d(y/T)\to0$ in probability by the same convergence. Thus for some fixed $a<b_*$ above all the values of $f$ at contacts on our compact set the raw score of $\pi$ is at most $aT$ with probability tending to one, by compactness.

Let $S$ sum the centered weights in the tube. For a fresh independent $Y'$ put $\Phi(t)=\mathbb E(Y'-t)_+^2$. At each visited site $z$, replacing $Y_z$ by $Y'>Y_z$ raises $V$ by at least $Y'-Y_z$. All other products of differences in the one-site covariance formula are nonnegative. Hence
$$
 \operatorname{Cov}(V,S)\ge
 \tfrac12\,\mathbb E\sum_{z\in\pi\cap\mathrm{tube}}\Phi(Y_z)
 \ge \tfrac14 T\Phi(a)>0
$$
for large $T$, summing counted sites. The last inequality uses Jensen on the confinement and raw score event of probability at least $1/2$, since $\Phi$ is convex and decreasing. Cauchy–Schwarz gives the upper bound $CA\sqrt{TW}$. Bounded heights only affect the constant.

**Low connections, proved.** Suppose $A$ is large, $\max_{l\le T}\mathbb E K_l(c_l)^-\ge A/2$ and for some $a_0>0$,
$$
 W_l/W_T\ge a_0(A_l/A_T)^2\qquad(1\le l\le T).
 \tag{LC7}
$$
There is a deterministic $b_T\in[1,T]$ with the following property. On two cuts $b_T$ steps apart prescribe a station interval of length at most $RW_T$ on either cut, $R\ge1$, leaving the other end free. All paths across the cuts with the indicated endpoint in the interval score at most $-A/8$ with probability at least $\exp(-C_{a_0}(1+R))$.

Let $t$ attain the maximum in the hypothesis. Every feasible pair at duration $t$ has probability at least $p_0>0$ of scoring below $-A/4$. Indeed if this probability is below $1/2$, then (LC4) bounds the second norm of the negative part by $CA$, and its mean is at least $A/2$. Apply Cauchy–Schwarz. Take the first $u$ with $A_u\ge\epsilon A$. By subadditivity $A_u\le2\epsilon A$ for large $A$, and $4u<t$ for $\epsilon<1/16$. Use $b_T=t-2u$.

~~~
            fixed end
                *
               / \
              /   \
             [-----]  t-u
                |
             [-----]  u
              \   /
               \ /
                *
           fixed start
~~~

The two windows have $W_u$ sites. Every middle connection has two attachments with displacements in $I_u$.

For these windows choose the fixed outer endpoints as drawn, possible since $I_u$ is an interval. Choose a best middle connection using only its own layers. If it exists, then conditionally the mean total negative cost of the two fresh attachments is at most $2(M+1)A_u$. Choose $\epsilon$ so $32(M+1)\epsilon<p_0/2$. A score above $-A/8$ then gives an outer score above $-A/4$ except with probability below $p_0/2$ by Markov. Thus the middle upper bound has probability at least $p_0/2$, including unreachable windows. First prescribe just one interval of $W_T$ sites. Across the middle cuts the probability of a score above $-A/8$ from this interval to a site farther than $L W_T$ from its center in the moving frame of speed $q$ is at most $1/2$ for fixed large $L$ by (LC5). For nearer endpoints cover the two windows by intervals of $W_u$ sites. Their number is bounded since $W_u\ge a_0\epsilon^2 W_T$. Intersect the decreasing events for the pairs and the far sites by positive association. This gives a fixed positive probability with the opposite end free. The same proof works with a prescribed terminal window. Cover a longer prescribed interval by at most $R+2$ windows of $W_T$ sites and use positive association once more.

**Stationary and free paths, proved.** On an interval of $h\le T$ layers with terminal $j$ put $i_0=j-c_h$ and $Z_i=H_i(0)-H_0(0)-di$. The free and stationary values are
$$
 V_j=\max_i K_{0,h}(i,j),\qquad
 J_j=\max_i\{K_{0,h}(i,j)+Z_i-Z_{i_0}\}
     =H_j(h)-H_{i_0}(0)-dc_h-h b(d).
$$
In particular $\mathbb E J_j=0$. Whenever $\sqrt W\le C_0 A$, (LC3) gives, for fixed $\delta>0$,
$$
 \mathbb P\left(\sup_i\{|Z_i-Z_{i_0}|/A-\delta |i-i_0|/W\}>z\right)
 \le C_\delta e^{-c_\delta\sqrt z}\quad(z\ge1).
 \tag{ST1}
$$
Indeed on doubled shells of radii $lW$ the tail is $Ce^{-c(z+\delta l)/\sqrt l}$ for $l=1,2,4,\ldots$, and in the center $Ce^{-cz}$. Sum using $(z+\delta l)/\sqrt l\ge c_\delta(\sqrt z+\sqrt l)$. Taking $\delta$ less than half the diameter coefficient in (LC5) and using $|qh-c_h|\le2W$ gives the following joint estimate. Except with probability $Ce^{-c\sqrt z}$ both $|V_j|,|J_j|$ are at most $CzA$ and every path whose offer in either maximum is within $zA$ of that maximum stays in the tube of radius $CzW$ about the line through $j$ of speed $q$. For the lower bound use the trial at $i_0$ and (LC4).

**Upper comparison, proved.** Suppose $A_T^2/W_T$ is unbounded. At each selected slope replace $T$ by a maximizing height up to $T$ for this ratio. Along the resulting sequence (LC7) holds with $a_0=1$ and $\sqrt W=o(A)$. Since $T\le CA^2 W$, also $T^{1/8}=o(A)$. Thus the low connection estimate applies.

Use $h=b_T$. Inside the tube of radius $LW$, $V_j,J_j$ differ by at most the profile oscillation over radius $(L+2)W$ when their optima stay there. For the free maximum restricted to the tube and floored at $-LA$ write $\widehat V_j$. By (LC3), (ST1) with its joint estimate, and Cauchy–Schwarz,
$$
 \|V_j-J_j\|_1+\|V_j-\widehat V_j\|_1\le C_L\sqrt W+CA e^{-c\sqrt L}.
$$
Translate $j$ by $\lceil3LW\rceil+2$ to $j'$. The restricted variables are independent copies while $\|J_j-J_{j'}\|_1\le C_L\sqrt W$ by (LC3) on both cuts. Conditional Jensen therefore bounds $\|\widehat V_j-\mathbb E\widehat V_j\|_1$ by $\|\widehat V_j-\widehat V_{j'}\|_1$. Since $\mathbb E J_j=0$, taking the sequence limit first and then $L\to\infty$ gives $\mathbb E|V_j|=o(A)$.

But the low estimate at the single terminal gives $\mathbb P(V_j\le-A/8)\ge c>0$, contradicting $\mathbb E|V_j|=o(A)$. Hence $A_T^2\le CW_T$.

**Differentiability, proved.** The two comparisons give $W\ge c\sqrt T$ and $W^3\ge cTA^2$. By (LC6), $\ell_d(s_T)\ge c s_T^{2/3}$ for $s_T=A_T/T$. Since $A_T\le C\sqrt T$, the first dyadic $T$ with $s_T\le s$ exists and gives $s_T>s/2$ for small $s$ by monotonicity of $A_T$. Thus $\ell_d(s)\ge c s^{2/3}$. For supports of slopes $d_1>d_2$ at $x\le y$ the two tangents bound the middle slope's sublevel length by $y-x+4s/(d_1-d_2)$. Locally these middle slopes stay in a compact subset of $\mathcal D$, since the entire supporting interval at each point of $\mathcal V$ lies there and the support graph is closed with locally bounded slopes. At $x=y$ take $s$ small to exclude distinct slopes. For nearby $x<y$ choose $c s^{2/3}=2(y-x)$ to get $d_1-d_2\le C\sqrt{y-x}$.

# Insertion, the two powers and spatial comparison

## Directional limits and one new site

**Directional identification, proved.** Reverse both axes of the stationary field and of its array. The additive differences $B(x,y)=H(-x)-H(-y)$ dominate departure sums, with equality on paths that follow successive maximizing predecessors in the original field. We call these **recovering paths**. The axis moment bounds give sublinear centered errors simultaneously on all forward cones from all lattice sites by a union bound and summability. Thus every accumulation velocity of every recovering path is a contact by the shape limit.

For fixed $d$ realize the stationary fields at $d$ and $d\pm1/n$ for all large $n$ on the same weights by conditional sampling. Contact intervals are strictly ordered in reverse order since concavity orders them and differentiability excludes common contacts. For $y=x+e_1$ the difference $L(x,z)-L(y,z)$ decreases in terminal station along each distant layer by switching. At a target on a recovering path from $x$ it dominates the field difference, and at one from $y$ it is bounded above by that difference. Thus recovering paths from $x$ at $d-1/n$ and from $y$ at $d+1/n$ give a lower and an upper bound, respectively, throughout a neighborhood of the entire middle contact interval on all sufficiently late layers. Testing its two recovering paths shows that the middle field difference lies in the same bracket. For $y=x+e_2$ the monotonicity reverses and the slopes exchange roles. The nonnegative widths have means tending to zero by continuity of $p,b$. Their infimum is therefore zero almost surely, simultaneously on the countably many edges. Telescoping gives convergence for all pairs and every sequence approaching the contact interval. The vanishing oscillation assertion uses countably many targets and a countable base of neighborhoods. A deterministic sequence gives a version measurable in the weights.

For each deterministic such sequence the convergence holds also in every finite $L^u$. Keep one pair of bracketing slopes fixed. Outside a fixed neighborhood of their respective contact intervals each of their paths loses a fixed positive fraction of its length in the shape comparison. At length $N$, uniform mean convergence, layer concentration and the axis bounds over $O(N)$ endpoints therefore give probability at most $Ce^{-c\sqrt N}$ of an endpoint on the wrong side. Use the bracket on the complement and the crude $L^{2u}$ bound $C_u N$ on individual scores on this exceptional event. This gives uniform integrability at order $u$.

**Terminal increment, proved.** For a maximum $M(Z)$ from finitely many fixed sources with arbitrary fixed prices, and a deterministic sequence $Z$ tending to a contact at slope $d$, reversal in $\widehat Y_x=Y_{Z-x}$ gives
$$
 M(Z)-M(Z-e_2)=\widehat B(0,e_2)+\widehat Y_{e_2}-\widehat Y_0+o_{L^1}(1).
$$
Indeed each source has the same approximation by the first-mean convergence, and a maximum preserves this bound. The main term has fixed integrable law of mean $q=b(d)$. Its centered expectation against each uniformly bounded test converging in probability to a variable measurable in the original weights tends to zero. Truncate the main term, replace the test by its limit, and approximate both in first mean by bounded functions of finitely many weights in their respective frames. These sets are eventually disjoint.

**Variance increment, proved.** For $V(k)=\operatorname{Var} B(0,(k,-k))$ and $k\ge1$,
$$
 V(k+1)-V(k)\ge
 \mathbb E(Y-p)_+^2+\mathbb E(Y-q)_+^2\ge c>0.
 \tag{INS1}
$$
Indeed $\min(p,q)\le f(v)$ at a contact and the contact values are uniformly below $b_*$ on our compact set.

To prove the first inequality put $A=0$, $C=(r,-u)$ with $r,u\ge1$, $m_0=-pr+qu$, $X_{r,u}=-B(A,C)-m_0$ and $H_{r,u}(s)=\mathbb E(s+X_{r,u})_+$. For $\Psi(z)=\mathbb E(Y-z)_+$ we will show
$$
 H_{r,u+1}(s)-H_{r,u}(s)\ge
 \mathbb E\big[\mathbf1_{\{s+X_{r,u}\le0\}}\Psi(q-s-X_{r,u})\big].
 \tag{INS2}
$$
In array zero price the two sources at $0,\lambda$, where $\lambda=s-m_0$. Label each reachable site left if the offer from $A$ is at least the other offer, right otherwise. The labels on a layer are known before exposing its departure weights. At the first layer where both sources have started their reachable intervals are disjoint, with the second beginning at station $r$. Thereafter the right sites form a final interval among the reachable stations. Its first station stays fixed or increases by one at each step, since only that station can receive competing labels and its right neighbor remains right.

Construct array zero from a fresh product array one. Map left sites to themselves and each right site to the site one layer earlier at the same station, in direction $-e_2$, and use the weight at the image. A collision would require a left site and a right site one layer later at the same station, excluded by the boundary motion. Before both sources are present the last earlier layer either ends before $r$ or has only right sites. The list of indices to reveal is determined before each layer, so by induction unused weights remain independent with their original law. This gives the product law on the reachable set.

For a distant common target write $Z_0=\lambda+L^0(C,Z)-L^0(A,Z)$ and $G=L^0(A,Z)+(Z_0)_+$. In array one let $M$ use $A,C-e_2$ at prices $0,\lambda-q$. On $Z_0\le0$ a geodesic from $A$ stays left and keeps its score. A geodesic from $C$ changes once from right to left since a weak advantage of $A$ persists along that path by continuation. The switch is vertical from the first right station of its layer. Insert the missing site at this station between the shifted and unshifted pieces.

~~~
     original sites                 image sites
       left   *                      left   *
              |                             |
      right   *                 inserted    o
                                            |
                                    right   *
~~~

The two possible preimages of the inserted site are right on the earlier layer and left on the later layer. Neither maps there.

The insertion and its location are decided by the exposed images through the last departure layer, so the inserted weight $Y'$ is fresh. Testing both paths gives $M(Z)-G\ge(Y'-q+Z_0)_+$ on $Z_0\le0$. On $Z_0>0$ a geodesic from $C$ stays right and ends in the image at $Z-e_2$. Hence $M(Z)-G\ge M(Z)-M(Z-e_2)-q$ there.

Take expectations. The two terms from $A$ cancel in mean. If $\mathbb P(s+X_{r,u}=0)=0$, then the indicator of $Z_0>0$ converges in probability in this one coupling to a variable measurable in array one. The terminal estimate makes its contribution tend to zero. The positive parts in $\mathbb E[M(Z)-G]$ converge to $H_{r,u+1}(s)$ and $H_{r,u}(s)$ respectively, since replacing $C$ by $C-e_2$ raises $m_0$ by $q$. Conditional averaging of $Y'$ in the other term and first-mean convergence of the positive parts prove (INS2). Approach exceptional $s$ from below by continuity of the left side and domination by $\Psi(q)$ on the indicated half-line.

For a centered finite-variance variable $X$ the integral of $\mathbb E(s+X)_+-s_+$ over the real line equals $\mathbb E X^2/2$. Subtract $X\mathbf1_{\{s>0\}}$ inside the expectation to leave a nonnegative triangle of this area. The right side of (INS2) integrates to $\int_0^\infty\Psi(q+y)\,dy=\mathbb E(Y-q)_+^2/2$. Reflecting the axes and exchanging the sources gives the variance gain for increasing $r$ with $p$ in place of $q$. Add the two bounds along $(k,k),(k,k+1),(k+1,k+1)$.

**Two trials, proved.** The centered stationary profile $Z_i=H_i(0)-H_0(0)-di$ satisfies
$$
 \mathbb E(Z_{i+l}-Z_i)_+\ge c\sqrt{|l|}\qquad(|l|\ge2)
$$
by (INS1), the fourth moment from (LC3), interpolation and centering. At one output the stationary maximum has mean zero after centering and pinning the initial profile at a fixed start. Test only the displacements $y,y'$, pinning at $-y$ for output zero. Condition the larger offer on the profile and use convexity of the maximum and independence of the future. Thus
$$
 a_T(y)\ge
 \mathbb E\big(Z_{-y'}-Z_{-y}-a_T(y')+a_T(y)\big)_+ .
 \tag{P1}
$$
For the two extreme points of $I_T$ this gives $W\le CA^2$. Thus $A\ge c T^{1/4}$. In particular both hypotheses of the low connection estimate hold at every sufficiently large height with one $a_0>0$.

We will also use a strict bound on the best mean. Minimize $a_T$ at $y$ and take $y'$ at distance $\lfloor\epsilon W\rfloor$ towards the farther endpoint of $I_T$, for fixed $0<\epsilon<1/4$. Convexity bounds $a_T(y')-a_T(y)\le3M\epsilon A$ for large $T$. Hence (P1) gives
$$
 \min_y a_T(y)\ge c\sqrt{\epsilon W}-3M\epsilon A\ge c' A
 \tag{P1a}
$$
by fixing $\epsilon$ small, since $A\asymp\sqrt W$.

## Powers and nearby slopes

**Large losses, proved.** For $r=T/h$, $X=W_T/W_h$, (LC6), monotonicity of $A_T$ and dilation imply
$$
 c\le X\le Cr\max(1,A_T/(rA_h))\le C(r+\sqrt X),\qquad X\le C'r.
 \tag{LC8}
$$
For $R\ge2$, $T\ge CR^4$, a deterministic starting interval of length at most $RW_T$ and integer $t\in[T/R,T]$,
$$
 \mathbb P\{\text{every path of duration }t\text{ from this interval scores at most }-RA_T\}
 \ge\exp(-CR^8).
 \tag{LC9}
$$
With probability at least $1/2$ every such path leaving a window of radius $C_1 RW_T$ in the contact frame scores at most $-RA_T$ by (LC5) over $O(R)$ cells. With probability at least $1/2$ every segment starting in this wider window scores at most $C_2 RA_T$ by the same estimate. Fix $C_1,C_2$ first.

Take $m=\lfloor T/(K R^4)\rfloor$ with $K$ a large fixed integer and increase the height threshold so the low connection estimate applies at $m$. Impose it from the wider starting window, leaving the end free, on $B=\lfloor T/(Rm)\rfloor$ successive blocks of duration $b_m\le m$, which fit since $Bb_m\le T/R$. Each block uses the prescribed window on its own initial cut, with center moving at the contact speed. All conditions decrease. Their joint probability is at least
$$
 \tfrac14\exp[-CB(1+RW_T/W_m)]\ge\exp(-C_K R^8)
$$
by $B\asymp KR^3$ and (LC8). Confined paths score at most $C_2RA_T-BA_m/8$ after including the remainder. Since $A_m/A_T\ge c/(\sqrt K R^2)$, choosing $K$ large proves (LC9).

**Lower power, proved.** Suppose $W_T\le2W_h$, so $A_T\le CA_h$. With probability at least $1/2$ a geodesic from zero of displacement $c_T$ stays within $C W_T$ of the contact line and every segment scores at least $-C A_T$. Indeed apply Markov to its negative part, then (LC5) to its diameter, prefixes and suffixes. Each of the first $\lfloor T/h\rfloor$ slabs of length $h$ must therefore allow a path from its deterministic window scoring at least $-C' A_h$. For large $h$ these independent requirements cost at most $(1-p_0)^{\lfloor T/h\rfloor}$ by (LC9) at fixed large radius. Hence $T/h$ is bounded, also for bounded $h$ by $W_T\ge c\sqrt T$. At an integer factor $B$ above this bound $W_{Bh}>2W_h$. Iterate, using (LC8) for the remainder, to get lower exponent $\log_B 2$.

**Upper power, proved.** Write $s=A/T$. For large $T$,
$$
 \psi_d(x)\le2s\quad\Longrightarrow\quad |f'(x)-d|\le C A/W.
 \tag{LC10}
$$
These sublevels lie uniformly inside $\mathcal V$ and their derivatives approach $d$ uniformly by compactness and differentiability. Put $e=(d+f'(x))/2$, $\delta=|e-d|$, and take a contact $z$ of $e$. If $\delta>0$, then $z$ lies between a contact of $d$ and $x$, and
$$
 \psi_d(z)+\delta|x-z|\le2s,\qquad
 \psi_e(y)\ge\delta|y-z|-2s.
$$
For the second bound subtract the tangent of $\psi_d$ at $z$ on the side opposite $x$ and use $\psi_d\ge0$. On the side of $x$ use the tangent of $\psi_e$ at $x$, with $|\psi_e'(x)|=\delta$ and $\psi_e(x)\ge0$. With $V=A_T(e)$, (LC6) gives $V^2\le C(V+2A)/\delta$. If $\delta W/A$ diverges along a sequence, then $V=o(A)$. At $y=c_T(e)/T$ we have $T\psi_e(y)\le V$. The negative cost at $e$ has mean at most $V$ and changing back to $d$ loses at most $T(\psi_d(z)+\delta|y-z|)\le V+4A$. This contradicts (LC9) at $R=10$ for one start by Markov.

Both ends of $\{\psi_d\le s\}$ travel at least $c W/T$ as the level doubles by (LC10). Thus $\ell_d(2s)\ge(1+c_0)\ell_d(s)$ by (LC6). Choose a fixed integer $B'$ with $s_{B'h}\le s_h/2$ by (LC8). Multiply the resulting contractions of sublevel lengths along powers of $B'$, using (LC6) only at the two ends. Equation (LC8) handles the remaining factor. This gives upper exponent $1-\log_{B'}(1+c_0)$. Bounded heights affect only constants. For (LC1) use half the minimum of $1/4,\log_B 2,\log_{B'}(1+c_0)$.

Now $\ell_d(s_T)\le CT^{-\kappa}$, so the contact $v(d)$ is unique. At the first dyadic $T$ with $s_T\le s$ we have $s_T>s/2$ and $T\ge1/s$, so dilation gives $\ell_d(s)\le C s^\kappa$. The support inequality $\psi_d(v(e))\le|e-d|\,|v(e)-v(d)|$ gives local Hölder continuity of $v$. The two support inequalities squeeze $b'(d)$ to $-v(d)$. This proves the directional assertions above.

**Nearby slopes, proved.** Put $\Delta_T=A_T/W_T$, $R_T=W_T/T$. For $|e-d|\le\epsilon\Delta_T$, (LC6) and the support inequality give $|v(e)-v(d)|\le C R_T$ by absorbing the distance term for small fixed $\epsilon$. The affine difference of the two losses vanishes between the contacts, so $|\psi_e-\psi_d|\le C\epsilon(s+\psi_d)$ by (LC6). Thus $\ell_e(s)\asymp\ell_d(s)$ by dilation. For $Y_0=A_T(e)/A$,
$$
 Y_0^2\asymp\ell_e(Y_0 s)/\ell_e(s)\in[\min(1,Y_0),\max(1,Y_0)],
$$
so $Y_0\asymp1$. For every fixed $L$ this extends to $|e-d|\le L\Delta_T$ at large $T$, with constants allowed to depend on $L$. Apply the small comparison at $U=\lfloor T/K\rfloor$ since $\Delta_T/\Delta_U\le CK^{-\kappa/2}$ by (LC1), then return to $T$ by (LC1).

By (LC10) an interval of radius $2aR_T$ around $v(d)$ is in $\{\psi_d\le s\}$ for small fixed $a>0$. Thus velocities there have labels within $C\Delta_T$ and comparable scales at $T$. In particular for $u$ in a compact subinterval of $(0,\infty)$,
$$
 v(d-u/\sqrt W)-v(d+u/\sqrt W)\asymp W/T.
$$
For the upper bound use the preceding comparison at $\lfloor T/K\rfloor$ and (LC1). For the lower bound prescribe velocities $v(d)\pm aR_{KT}$ at $KT$ with $K$ fixed large enough that $C\Delta_{KT}\le u/\sqrt W$, then use monotonicity and (LC1).

## Simultaneous estimates

Use a deterministic interval of $T$ layers, speed $v=v(d)$, arbitrary intercept $c_*$ and position $x(i,t)=(i-vt-c_*)/W$. Let $a_\pi$ denote the diameter of a segment in this coordinate. Put $\theta=\kappa/4$, $P=\lceil10/\kappa\rceil$.

**Upper bound on segments, proved.** Simultaneously for all segments of positive duration $h$ and either endpoint position $x$,
$$
 R(\pi)/A\le X(h/T)^\theta\log(2+|x|)-c(T/h)^\theta a_\pi,
 \qquad \mathbb P(X>z)\le Ce^{-cz}\quad(z\ge1).
 \tag{LC11}
$$
For dyadic $u\le T$ cover durations $h\in[u,2u)$ by $O(T/u)$ intervals of length $3u$. Divide each strip $l\le x<l+1$ into $O(T/u)$ cells of width at most $W_{3u}$ stations by (LC8). Apply (LC5) at threshold $Cz\log((2+|l|)^2T/u)$. The sum of failure probabilities over $l,u$ and all cells is at most $C'e^{-c'z}$ by taking the exponent at least $5z$ against the count $(T/u)^2$. By (LC1), $A_{3u}/A\le C(u/T)^{\kappa/2}$ and $(A_{3u}/A)(W/W_{3u})\ge c(T/u)^{\kappa/2}$. The first power absorbs $\log(T/u)$ with exponent $\theta$ left.

For one stationary path traced back $T$ steps from a prescribed terminal, the joint estimate after (ST1) now holds with the actual velocity $v$, by (LC6). In particular confinement to radius $zW$ fails with probability at most $Ce^{-c\sqrt z}$. The centered height increment between this terminal and the nearest station to its characteristic on the initial cut has the same tail in units $A$. Indeed the change of pin costs a spatial increment over at most $CW$ stations by (LC6) and (LC3).

**Two comparison paths, proved.** For $R\ge2$, $T\ge CR^P$, consider all cut pairs $s<t$ in the interval with $t-s\ge T/R$ and windows $|x|\le R$. All pairs communicate since $R^2W/T\le CR^2T^{-\kappa}$ and $v$ stays uniformly interior. Put
$$
 U=\left\lfloor T/(C_0R)^{3/\kappa}\right\rfloor,\quad N=T/U,\quad
 q=aW_U/U,\qquad e_\pm=f'(v\pm q)
$$
using the small $a$ from the neighboring slope estimate. Use stationary fields $H^\pm$ at these slopes on the same array. Uniformly for both signs,
$$
 qT\ge cN^\kappa\max(W,W_{2T}(e_\pm)),\qquad
 qT/W+|e_\pm-d|W/A+A_T(e_\pm)/A\le CN.
 \tag{ST2}
$$
Indeed $W_U(e_\pm)\asymp W_U$ and $|e_\pm-d|\le C A_U/W_U$, so (LC1) gives both inequalities. Choose $C_0$ so $qT\ge100R^2\max(W,W_{2T}(e_\pm))$, increasing the lower threshold on $T$ afterwards.

Except with probability $Ce^{-c\sqrt R}$, simultaneously on every such cut pair, the positive-sign stationary paths from the terminal window originate to the left of the initial window. The negative-sign paths originate to its right. To prove this, use mesh times spaced $\lfloor T/(16R)\rfloor$ apart, including one beyond the interval. For each sign $\sigma$ and mesh time $m$ trace the stationary path back $2T$ steps from the nearest station to $\sigma W x=qT/(4R)$. Except with probability $C R e^{-c\sqrt R}$ each path is within $qT/(32R)$ of its own line by (ST2) and the fixed-terminal estimate. Choose the first mesh point $m\ge t$. At cut $l$ the signed position differs from $qT/(4R)-q(m-l)$ by at most $1+qT/(32R)$ in stations. At $l=t$ it is above $RW$ and at $l=s$ below $-RW$. Stationary predecessors preserve order by the common tie rule. This proves the assertion, absorbing the factor $R$ into the exponential.

~~~
          cut t        j1        j2
                         \      /
                          \    /
                           \  /
                            x
                           /  \
                          /    \
          cut s         *     [ i ]
~~~

The positive-sign path to the right terminal starts on the left. Its intersection with a path to the left terminal gives the lower bound on terminal increments.

In fact let $Q_j$ maximize $h_i+L_{s,t}(i,j)$ over prescribed starts with arbitrary prices with maximizing origins in the initial window at both $j_1<j_2$. A single fixed start is allowed. Switching the positive-sign path to $j_2$ with the selected path to $j_1$ gives the lower bound below. The negative-sign path to $j_1$ gives the upper bound. Use stationary domination on the exchanged piece.
$$
 H^+_{j_2}(t)-H^+_{j_1}(t)\le Q_{j_2}-Q_{j_1}
 \le H^-_{j_2}(t)-H^-_{j_1}(t).
 \tag{ST3}
$$
No independence or uniqueness of the selected origins is required.

**Spatial regularity and lower bounds, proved.** On the same windows, except with probability $Ce^{-c\sqrt R}$ all scores satisfy $|K_{s,t}(i,j)|\le C R^P A$. At each cut pair the oscillation between pairs $(i,j),(i',j')$ obeys
$$
 |K_{s,t}(i,j)-K_{s,t}(i',j')|
 \le C R^P A\left(\frac{|i-i'|+|j-j'|}{W}\right)^\theta .
 \tag{ST4}
$$
For fixed $R$ and all $T$ the assertions hold for feasible pairs with $C R^P$ replaced by a common random multiplier with tail $C_R\exp(-c_R z^{1/(4P)})$ at $z\ge1$. For each prescribed feasible pair in the windows the variable $|K|/(R^P A)$ has an exponential tail with uniform constants.

For the proof let $Z^e(i,t)=(H^e_i(t)-ei-b(e)t)/A$ at either neighboring slope. For a deterministic pair put $\Delta=|t-s|/T+|x(i,s)-x(j,t)|$. Split the increment at the nearest station on the earlier cut to the characteristic of slope $e$ through the later site. By (LC1), (ST2) and the stationary time estimate the time part has scale $CN(|t-s|/T)^{\kappa/2}$. The spatial part has scale $C\sqrt{N\Delta+\sqrt\Delta}$ by (LC3), since for distinct times $1/W\le C\sqrt\Delta$. Both tails at $z$ times the scales are at most $Ce^{-c\sqrt z}$ for $z\ge1$. Thus the difference has scale $CN R^{1/2}\Delta^{\kappa/2}$ when $\Delta\le1+2R$.

In $(t/T,x)$ take deterministic representatives of occupied dyadic squares of side $2^{-l}$, $l\ge0$. Compare neighboring representatives including corners, each to its parent, and all level-zero pairs. There are at most $CR^24^l$ links at level $l$. Use threshold $CzR(1+l)^4$ times the preceding scales. Summing the failure probabilities costs at most $Ce^{-c\sqrt z}$. Sum the increments from the first mesh just larger than $\Delta$ down to singletons, using the level-zero comparisons for large $\Delta$. Reducing the exponent to $\theta$ absorbs $(1+l)^4$. This gives $|Z^e(i,s)-Z^e(j,t)|\le C z N R^2\Delta^\theta$ simultaneously, with the extra power of $R$ covering coarse pairs.

Use $z=R$ and (ST3) at each fixed start. The change of plane contributes at most $CN|j-j'|/W$ in normalized units by (ST2). A half-turn gives the starting-point estimate. The endpoint error for a nonzero change is absorbed in $C R^P A W^{-\theta}$, since $A\asymp\sqrt W$, $W\ge c\sqrt T$ and the largest absolute weight in the $O(RT^2)$ sites exceeds $C(\log(2+RT)+\sqrt R)$ with probability at most $Ce^{-c\sqrt R}$. This proves (ST4), using $N\le C R^{3/\kappa}$.

Choose one geodesic of duration $T$ starting nearest $x=0$ with displacement $c_T$. Its endpoints have bounded $x$ by (LC6). Its full score is at least $-RA$ except with probability $Ce^{-cR}$ by (LC4). Apply (LC5) from its start and to its terminal. Except with the same size of error its diameter is at most $CR$ in moving units and every prefix and suffix scores at most $CRA$. Thus every segment scores at least $-C'RA$. Compare at the same two cuts inside a window enlarged by a fixed factor. This gives a simultaneous lower bound by (ST4) with the power $P$ as follows. Equation (LC11) gives the upper bound.

More precisely the normalized spatial multiplier just obtained before replacing it by $CR^P$ is at most $C R^{3/\kappa+3}$, including the change of plane and endpoint errors. Multiplying by $(CR)^\theta$ on the enlarged window still leaves the bound $C R^P$. For fixed $R$ replace $R$ by $R+z$ whenever $T\ge C(R+z)^P$. Otherwise the score bound $CT$ times one plus the maximum absolute weight and the minimum nonzero spatial distance $1/W$ give a multiplier at most $C_R(1+z)^{2P}$ except with probability $Ce^{-cz}$ by the exponential moment. This proves the stated common tail. For one prescribed feasible pair the probability of the lower bound $-C R^P A$ is at least $1/2$ by increasing $R$ by a fixed factor in the large-height assertion. At smaller heights use one deterministic trial of expected negative cost at most $CT$. Apply (LC4) to this single pair and (LC5) for its positive part.

# Two marked sites in the stationary evolution

Use the layer recursion with slope $d$. Write $H=H(0)$, $V(k)=\operatorname{Var}(H_k-H_0)$, and let $Q_s$ apply the last $s$ updates up to time zero. At each station $r$ in increasing order, $m_a(h)$ changes the entry $h_r$ to $h_{r+1}+a$ along the oriented segment, allowing decreases. For a $C^1$ test $T$ of finitely many coordinates invariant under addition of constants and with bounded first derivatives, set
$$
 M^a_{j,s}(T)=\mathbb E\int_{m_a(H(-s))} T(Q_s)\,d(Q_s)_j.
$$
Each integral has finite expectation by finite cones and second moments. A constant added to the input and held fixed along the entire translation has no effect. In particular we may pin the initial row before translating it. At $s=0$ only edge $j$ contributes. With $H^{j,t}$ a fraction $t$ along this edge of $m_0(H)$,
$$
 M^0_{j,0}(T)=\mathbb E\left[(H_{j+1}-H_j)\int_0^1 T(H^{j,t})\,dt\right].
$$

Let $h$ be the pinned profile on layer $-s-1$, $A_l=\max(h_{l-1},h_l)$, and write $W_l$ for the noise at station $l$ of layer $-s$ in this calculation. At $x,x+1$ put marks $u,v$. Use the following input to $Q_s$,
$$
 L_l^a(u,v)=
 \begin{cases}
 A_{l+1}+a+W_l&l<x,\\
 A_{x+1}+a+u&l=x,\\
 A_{x+1}+v&l=x+1,\\
 A_l+W_l&l>x+1.
 \end{cases}
 \tag{TR4}
$$
For $a=0$ write $Q=Q_s(L^0(u,v))$ and let $P(i)$ be the rightmost maximizing origin for terminal $i$. Put $K_F(u,v)=F(\min(u,v))(1-F(\max(u,v)))$. For $i<j$ and nonnegative measurable $g$ define
$$
 D^{<n}_{ij}(g)=\sum_{s=0}^{n-1}\sum_x\int_{\mathbb R^2}
 K_F(u,v)\,\mathbb E[g(Q)\mathbf1_{\{P(i)=x,\ P(j)=x+1\}}]\,du\,dv.
$$
Write $D_{ij}$ for all ages and $D_{ij}^{\ge n}$ for ages $s\ge n$. Use the same notation for integrable signed functions. For terminals $0,k$ let $P_{sx}(\alpha,\beta)$ denote the event probability with $u=W_x+\alpha,v=W_{x+1}+\beta$, still using $L^0$. By Fubini, for each nonnegative $f$,
$$
 \int f(u,v)K_F(u,v)\,du\,dv
 =\tfrac12\mathbb E\int_{Y\wedge Y'}^{Y\vee Y'}\int_{Y\wedge Y'}^{Y\vee Y'} f(u,v)\,du\,dv.
$$
Here $Y'$ is an independent copy. Thus the mark mass is $\operatorname{Var}Y$ and its normalized law has an exponential moment of the maximum absolute mark. For $[0,1]$ weights integration may be restricted to the unit square.

**Finite identities, proved.** For $k,n\ge1$, $a\ge0$ and $T_k(Q)=Q_0-Q_k+dk$,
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

**Changing two maxima, proved.** Compare translation after the update at layer $-s$ with the image of translation before it. On image edge $x$ put $p_0=h_x,q_0=h_{x+1}$. Before adding the two weights the moving entries are
$$
 \big(\max(p_0+a,z),\max(z,q_0)\big),\qquad z:p_0\longrightarrow q_0+a .
$$
Replace the image by moving the first coordinate fully before the second. If $q_0\le p_0$, then the first coordinate is constant even on a decreasing edge. Otherwise the replacement followed by the reversed image traces, apart from retracing, the positive boundary of
$$
 (q_0+\alpha,q_0+\beta),\qquad
 \max(0,p_0+a-q_0)<\alpha<a,\qquad 0<\beta<\alpha.
$$
Indeed at height $q_0+\beta$ the original abscissa is $\max(p_0+a,q_0+\beta)$ and the new one $q_0+a$. At $a=0$ the area is zero. For the form $T_k\,dQ_k$ the curl is exactly the indicator of the two ordered wins by the determinant rule in (TR1). Here $A_{x+1}=q_0$, so after adding the noises the marks are the shifted pair defining $P_{sx}$. All other entries agree with $L^0$ except for $a$ added strictly to the left. Removing this addition lowers only competitors, so both wins persist off the area-null tie lines. Dropping the restriction from $p_0,q_0$ gives the full triangle in (TR5). The first mark must satisfy $-s\le x\le0$.

**Changing two noises, proved.** In the replacement the two successive motions at station $r$ go from $A_r+W_r$ through $h_r+a+W_r$ to $A_{r+1}+a+W_r$ with all other entries fixed. In the direct translation the final noise is $W_{r+1}$ instead. Split the oriented segment at $A_r$ and $A_{r+1}+a$, canceling retracing. The middle segments have equal expected integrals since the outside noises are distinct independent samples in both calculations.

Pair the last segment at $x$ with the first at $x+1$. In (TR4) coordinates the direct translation repeats the same noise $w$ at the joining point. It goes from $(0,w)$ through $(w,w)$ to $(w,0)$. With independent noises $w,U$ the replacement goes from $(0,U)$ through $(w,U)$ to $(w,0)$. Relabel the remaining noises using their product law. The same signed area calculation as for (TR1) gives the mean multiplicity
$$
 \mathbb E[(\mathbf1_{\{u<w\}}-\mathbf1_{\{u<0\}})
 (\mathbf1_{\{v<U\}}-\mathbf1_{\{v<w\}})]=-K_F(u,v).
$$
The closing vertical segment again cancels in expectation. The area is at most $(|w|+|U|)^2$. For $T_k$ the contribution is nonpositive for every $a$. At $a=0$ the determinant rule gives exactly the signed measures in (TR5). Summing over ages telescopes. Finally on edge $k$ at age zero, $T_k\,dQ_k=-d(T_k^2)/2$ in differential notation. At the two ends the test has means $d+a,0$ and variances $V(k-1),V(k)$, proving the last line.

## The cost of large ages

**Age estimate, proved.** For $0\le a\le a_*$, $a_*<\infty$ fixed, uniformly in all $j$ and $n\ge1$,
$$
 |M^a_{j,n}(T)-(d+a)\mathbb E T(H)|
 \le C n^{-1/8}\sum_l |l-j|\|\partial_l T\|_\infty .
 \tag{TR7}
$$
Take two independent pinned stationary inputs $h,\widehat h$ on the same last $n$ layers $\mathcal S$, independently of those layers. Write $Q$ for the outputs along $m_a(h)$, $Q^0$ for the initial output and $\widehat Q=Q_n(\widehat h)$. For the net change $D_j$ of the $j$th output, $\mathbb E[D_j\mid\mathcal S,\widehat h]=d+a$. Indeed $h_{l+1}-h_1$ has the pinned law and the removed constant $h_1+a$ has mean $d+a$. It suffices to replace $T(Q)$ by $T(\widehat Q)$ under the integral.

Put $U_i=a_*+\max_{i-n\le l\le i+1}|h_{l+1}-h_l|$. Its fixed moments in norm are $O(\log(2+n))$ by (LC3). Every output at $i,i+1$ deviates from its initial value by at most $U_i$ by nonexpansion. The total variation at $j$ is at most $4U_j$. Indeed the output is the maximum of the offers from all origins, each of which moves once. Move all decreases first preserving the order of increases. At each increase the gain can only grow since competitors have only been lowered. The gains now telescope to at most $2U_j$. Apply the same argument on reversing the path to bound the decreases.

For a fixed adjacent pair $i,i+1$ use (ST2)–(ST3) with $T=n$, $R=n^{\kappa/24}$ and intercept placing $i$ at the terminal center. For large $n$ the height condition holds and $U$ in (ST2) is comparable to $n^{7/8}$. Couple the two additional stationary fields conditionally on $\mathcal S$, each with its stationary joint law with these layers. In particular each additional input is independent of $\mathcal S$. With failure at most $C n^{-12}$, both $U_i,U_j$ are at most $C_1\log(2+n)$, and all maximizing origins for $Q,\widehat Q$ at these terminals lie in the initial window. Indeed all perturbed maximizing origins are within $2U_i$ in score of the original optimum. Apply the joint estimate after (ST1) at a small fixed multiple of $R$, using $A_n\ge c n^{1/4}$ and (LC6) to change frames. The same probability bound covers (ST3). Thus every adjacent increment in question lies between the same two stationary increments. Their expected difference in this order is $e_- -e_+\le C/\sqrt{W_U}\le C n^{-7/32}$. Restriction to the good event increases the bound by at most $Cn^{-6}$ by Cauchy–Schwarz.

On the excluded events use $\sup_Q|\Delta_iQ-\Delta_i\widehat Q|\le2U_i+|\Delta_i Q^0|+|\Delta_i\widehat Q|$, where $\Delta_i Q=Q_{i+1}-Q_i$. Fourth moments and the good event bound give
$$
 \mathbb E\left[4U_j\sup_Q|\Delta_iQ-\Delta_i\widehat Q|\right]
 \le C\big(n^{-7/32}\log(2+n)+n^{-6}\log^2(2+n)\big)\le C'n^{-1/8}.
$$
For bounded $n$ use just the moment bounds. Pin both outputs at $j$ and telescope each test coordinate to $j$. This proves (TR7). We can also take $R=C_2\log^2(2+n)$ with $C_2$ sufficiently large for the same failure bound. Then (LC8) gives $W_n/W_U\le C\log^{6/\kappa}(2+n)$, so the factor $n^{-1/8}$ in (TR7) can be replaced by $\log^{1+3/\kappa}(2+n)/\sqrt{W_n}$.

**Stationary identity, proved.** Apply (TR7) to $T_k$ at $j=k$, whose mean is zero. At $a=0$ the first line of (TR5) has right side $-D^{<n}_{0k}(1)$. Monotone convergence gives
$$
 V(k)-V(k-1)=d^2+2D_{0k}(1),\qquad
 D_{0k}^{\ge n}(1)=-M^0_{k,n}(T_k)\le C k n^{-1/8}.
$$
Translation gives finiteness for all pairs. Hence the first line of (TR5) passes to the limit with $M^0_{j,n}(T)$ replaced by $d\,\mathbb E T(H)$ and the full measures on the right. For $a>0$ the other two lines give
$$
 \tfrac12\big((d+a)^2+V(k-1)-V(k)\big)
 \le C k n^{-1/8}+
 \sum_{s<n}\sum_{x=-s}^0\int_0^a\int_0^\alpha P_{sx}(\alpha,\beta)\,d\beta\,d\alpha .
$$

# Positive scores on prescribed connections

**Proposition, proved.** For every $D,L\ge1$ there are $p>0$, $C_*>0$ and $T_0<\infty$, depending also on the law and compact slope set, such that for $T\ge T_0$ and $|j-i-vT|\le D W_T$,
$$
 \mathbb P\{\text{some path from }[i,0]\text{ to }[j,T]
 \text{ scores above }L A_T\text{ and stays within }C_* W_T
 \text{ of }i+vt\}\ge p .
 \tag{H1}
$$
A path of nearly optimal score over many slabs cannot avoid a loss on most of them. Its score must then contain a positive segment. The simultaneous estimates let us choose deterministic endpoints.

**A loss inside a slab, proved.** Write $w=W_H$ and $F_0=A_H$ at a large height $H$. For a cell of $w$ consecutive starts let $G$ mean that some path of duration $H$ has all its segments scoring strictly above $-\epsilon F_0$. Uniformly for $0<\epsilon\le1/8$, $H\ge H_0(\epsilon)$,
$$
 \mathbb P(G)\le C\epsilon .
 \tag{SA18}
$$
Indeed by (LC9) all paths score at most $-2F_0$ with probability at least $p_0>0$. After clipping from below at $-\epsilon F_0/2$, (SA8) leaves probability at least $p_0/2$ that all scores are at most $-F_0$, since $F_0\ge cH^{1/4}$. Clipping only helps $G$. Apply (SA7) with $s=\epsilon F_0$, $k=\lfloor1/(2\epsilon)\rfloor$ to get $p_0/2\le(1-\mathbb P(G))^k$.

**A segment of one long path, proved.** Use the cells of (H2) at height $H$ shifted by $\lfloor vH\rfloor$ at each cut. Denote the maximum score in units $F_0$ between cells $i,j$ of slab $l$ by $Y_{l,ij}$ and the preceding event at its starting cell by $G_{l,i}$. By (H2) and Cauchy–Schwarz, for a sufficiently small $\theta_0>0$ and all $\lambda\ge1$,
$$
 \sup_{l,i}\sum_j\mathbb E\!\left[e^{\theta_0Y_{l,ij}}\lambda^{\mathbf1_{G_{l,i}}}\right]
 \le C(1+\lambda\sqrt\epsilon).
$$
Choose $\lambda=\epsilon^{-1/2}$. For $m$ independent slabs, sum over all cell lists starting at zero and use Markov's inequality. The probability that some path from zero scores at least $-C_0\sqrt m F_0$ and passes $G$ at least $m/2$ times is bounded by
$$
 e^{\theta_0 C_0\sqrt m}(2C\epsilon^{1/4})^m .
$$

Take one geodesic of displacement $c_{mH}$ from zero. By (LC8) and $A^2\asymp W$ it meets this lower bound with probability at least $3/4$ for a fixed $C_0$. Fix $\epsilon$ small, then $m$ large so the last probability bound is below $1/8$ and $m\epsilon/8>C_0\sqrt m$. With probability at least $5/8$ the geodesic meets the bound and more than half its slabs have a segment scoring at most $-\epsilon F_0$. If every segment contained in one slab scored at most $\epsilon F_0/4$, then each such slab would score at most $-\epsilon F_0/2$ by including the prefix and suffix. Every other slab would score at most $\epsilon F_0/4$. Their sum contradicts the lower bound.

**Rounding the endpoints, proved.** With loss of probability at most $1/8$, confine the geodesic to a fixed moving window of radius $C_m w$ by (LC5) and bound the multiplier in (LC11) at height $H$ on all $m$ slabs by a fixed constant. A positive segment as above remains of score above $\epsilon F_0/8$ after rounding both ends inwards to a temporal mesh of spacing at most $\delta H$, with fixed small $\delta>0$. Indeed the two discarded pieces cost at most $\epsilon F_0/16$ each by (LC11). Intervals shorter than two mesh spacings cannot have the original high score by the same bound, decreasing $\delta$ if necessary. Use an almost equal integer subdivision with spacings at least $\delta H/2$. At the resulting cuts apply (ST4) at a fixed radius covering the window and the minimum duration, taking the multiplier bounded outside probability $1/8$. Round both stations to a fixed sufficiently fine mesh in units $w$. This costs at most another $\epsilon F_0/16$. All pairs communicate for large $H$. The number of resulting pairs of sites is bounded independently of $H$. Pigeonholing and translating yields deterministic $h,y$ with
$$
 c_2H\le h\le H,\qquad |y-vh|\le C_2 W_H,\qquad
 \mathbb P(K_h(y)>c_2 A_H)\ge c_2
 \tag{SA19}
$$
for uniform constants. Only simultaneous estimates were used on the selected path.

**Prescribing the pair, proved.** Choose $C_D$ so a prescribed connection of duration in $[T/2,T]$ with displacement within $(D+1)W_T$ of its characteristic scores at least $-C_D A_T$ with probability at least $1/2$ by (ST4) and the accompanying lower bound. Take $H=\lfloor T/M_0\rfloor$ and
$$
 J=\left\lceil\frac{(L+C_D+1) A_T}{c_2 A_H}\right\rceil .
$$
By (LC1) and (LC8),
$$
 J\le C_{D,L}\sqrt{M_0},\qquad
 Jh/T\le C_{D,L}/\sqrt{M_0},\qquad
 J|y-vh|/W_T\le C_{D,L}\sqrt{W_H/W_T}\le C'_{D,L}M_0^{-\kappa/2}.
$$
Fix $M_0$ large enough for the last two bounds to be at most $1/2$ and one, respectively. Concatenate $J$ translated copies of (SA19) and the remaining prescribed connection. The cuts and endpoints are deterministic. Independence gives a probability at least $c_2^J/2$, uniformly positive since $M_0$ is fixed. Finally (LC5) makes the probability of such a high path leaving a sufficiently large fixed tube smaller than half this lower bound.

# Disjoint paths and additive rectangles

Use $A=A_T$, $W=W_T$, $v=v(d)$ and $x(i,t)=(i-vt-c_*)/W$ as before. For fixed $B\ge1$ restrict both endpoint windows to $|x|\le B$ unless otherwise indicated.

**Short windows, proved.** For arbitrary starting and terminal intervals of radii at most $\epsilon_0 W$ on cuts $0,T$, let
$$
 Y_0=\max\{-a_0,\max_{i,j\ \mathrm{in\ the\ two\ intervals}}K_{0,T}(i,j)/A\}.
$$
For fixed large $a_0\ge1$ and sufficiently small fixed $\epsilon_0>0$ we have, uniformly for large $T$,
$$
 \mathbb E Y_0\le -c,\qquad \mathbb E e^{c|Y_0|}\le C .
 \tag{P2}
$$
Indeed take $\epsilon_0\le1$ and let $D$ be the distance between moving centers in units $W$. For large $D$ each connection has normalized diameter at least $D-2$, so clipping at $-1$ and integrating (LC5) gives upper mean $-1+Ce^{-cD}$. For bounded $D$ fix one pair. Its second moment in normalized units is uniformly bounded by the simultaneous estimate at fixed radius, so clipping increases the mean by at most $C/a_0$. Equation (ST4) bounds the expected oscillation over the intervals by $C\epsilon_0^\theta$. Apply (P1a) and choose first $a_0$ large and then $\epsilon_0$ small. The exponential moment follows by clipping and (LC5). Empty families cause no problem.

**Counting lemma, proved.** Each of the following counts on $[0,T]$ has tail at most $C_B e^{-c_B k^\eta}$ at $k\ge1$ for some $\eta>0$.

1. The largest size of a vertex-disjoint family of paths scoring at least $-BA$, with both endpoints in the windows.
2. The largest size of a vertex-disjoint family of geodesics with both endpoints in the windows.
3. The number of different starting sites of stationary paths traced back from the terminal window, with no initial restriction.

For each count we can take a realizing family with all paths in $|x|\le X$, full scores at least $-XA$ and all segment scores at most $XA$, where $X$ has a stretched exponential tail uniform in $T$. For the first two counts use (LC11) and the simultaneous lower bound for (ST4). For the third select one path per ancestor. They are disjoint since stationary paths coalesce on meeting. They are confined between the two extreme stationary paths by order, with the stated type of tail by the single-terminal estimate. To bound their scores use the centered stationary height increment between one output and its characteristic start, then (LC3) on the two cuts. On a deterministic interval of radius $zW$ the norms of order $u$ of the centered oscillations are at most $Cu\sqrt{zW}$. Taking $u$ of order $\sqrt z$ and using $A\asymp\sqrt W$ bounds the full absolute scores by $Cz^2 A$ off probability $Ce^{-c\sqrt z}$ on this confinement event. Equation (LC11) bounds all segment scores from above. Enlarging $X$ by a fixed polynomial preserves a stretched exponential tail.

From one interval of $W_H+1$ starts the probability of some path of duration $H$ scoring at least $-A_H$ is at most $1-c$ for large $H$, by (LC9). Thus the probability of $j$ disjoint such paths is at most $(1-c)^j$ by the disjoint witness inequality.

If a count is at least $k$, then $T\ge c_B k$ for large $k$ by the number of outputs. Put $m=\lfloor k^{1/5}\rfloor$, $H=\lfloor T/m\rfloor$ and work on $X\le k^{1/20}$. Each selected path scores at least $-A_H$ on some one of the first $m$ successive slabs of length $H$. Otherwise its full score is below $-m A_H+XA<-XA$ for large $k$ by $A/A_H\le C\sqrt m$. All possible starting sites on these cuts are covered by a deterministic list of at most
$$
 C m(1+k^{1/20}W/W_H)\le C k^{1/20}m^2<\sqrt k
$$
intervals of $W_H+1$ starts, by (LC8). Hence $\lfloor\sqrt k\rfloor$ disjoint paths pass a common test. Sum the last product bound over the list and include the tail of $X$. Bounded $k$ change only constants.

**Stationary coalescence, proved.** Let $\tau_k$ be the first meeting time going backwards from two stations $k$ apart on one cut. The expected number of changes of ancestor at depth $T$ across $W+1$ consecutive outputs is $W\mathbb P(\tau_1>T)$. By order this is bounded by the expected third count. A meeting by depth $T$ forces at least one path to deviate by $k/2$ from its characteristic. Hence
$$
 \mathbb P(\tau_k>T)\le C k/W,\qquad
 \mathbb P(\tau_k\le T)\le C e^{-c\sqrt{k/W}} .
 \tag{P3}
$$

**Additive rectangles, proved.** Let $I,J$ be two nonempty intervals of consecutive stations in the endpoint windows, $m=\max(\#I,\#J)$. The probability that $K$ fails to have the form $a(i)+b(j)$ on $I\times J$ is at most $C_B m/W$. For $m>W$ or $T$ bounded in terms of $B$ this follows directly. We may therefore suppose $m\le W$ and all pairs communicate by (LC1). Translate both intervals together by $0,m,\ldots,\lfloor W/m\rfloor m$. A failure supplies an ordered rectangle with strictly positive rectangular difference, since all differences are nonnegative by crossing and vanishing gives the representation by one row and column. Select a geodesic from the smaller start to the smaller terminal at each failure. Two selected pairs span a rectangle containing the earlier strict rectangle, so its difference is positive by subdivision. The two geodesics cannot meet since a meeting gives equality by switching. The expected number of failures is bounded by the expected second count at $B+2$. Translation invariance proves the claim.

# Separation of disjoint geodesics

**Proposition, proved.** For every $B\ge1$, $\varepsilon>0$ there exists $\delta>0$ such that for large $T$, with probability at least $1-\varepsilon$, each pair of disjoint rightmost geodesics across $[0,T]$ in $|x|\le B$ is separated by at least $\delta W$ stations at some layer. One can in addition find a deterministic finite list of time subintervals, each of duration at least a fixed positive fraction of $T$, and pairs of separated tubes so each such pair travels in one listed pair throughout its subinterval. With atomless weights the assertion holds for all geodesics.

**The middle segment, proved.** Split into thirds up to rounding. For a family of these geodesics let $N_j$ bound the number of pairwise vertex-disjoint restrictions on third $j$. The number of distinct middle restrictions is at most $N_1N_2^2N_3$. Indeed at the first interior cut take one representative per occupied site, in order. Give each representative two ranks, the largest length of an increasing chain ending there of paths disjoint on the first and second thirds, respectively. Disjointness in this order is transitive on each side since disjoint paths retain strict order. Two representatives cannot meet on both sides since they would agree between the two meetings by consistency. In at least one coordinate the later representative therefore has a larger rank. There are at most $N_1N_2$ occupied sites. Likewise the next cut has at most $N_2N_3$ and the two sites determine the whole middle path.

By the simultaneous lower estimate at fixed radius choose $U$ so that with failure probability less than $\varepsilon/3$ all paths under consideration score at least $-UA$ on each third. For a fixed middle path $p$ let $E_p$ mean it occurs as a restriction in the family respecting these three lower bounds. Let $F_p$ require another path disjoint from $p$ on this middle third, scoring at least $-UA$ and within $\delta W$ of $p$ at specified cuts. Condition on all variables except the counted arrivals off $p$ on the middle third. Lowering these arrivals preserves each witness for $E_p$, since the chosen path is unchanged and all competitors can only lose. The rightmost rule is preserved. The event $F_p$ increases and uses only the unconditioned arrivals. Negative correlation of oppositely monotone tests under a product law gives
$$
 \mathbb P\Big(\bigcup_p(E_p\cap F_p)\Big)
 \le\sum_p\mathbb P(E_p)\mathbb P(F_p)
 \le\mathbb E[N_1N_2^2N_3]\sup_p\mathbb P(F_p).
 \tag{MA2}
$$
Here $N_j$ can count disjoint geodesics between the cuts of the third with endpoints in the strip. By (LC1) and the second counting bound their fourth moments are bounded uniformly. Hölder bounds the prefactor by $C_B$.

**Prescribed cuts, proved.** Split the middle third into $m$ almost equal durations $h_i$, minimum $h$, with $m$ fixed large before $T$. Choose $\delta$ so the prescribed windows centered on $p$ at these cuts have radius $\delta W\le\epsilon_0 W_{h_i}$ for every piece, possible by (LC8). To bound $\mathbb P(F_p)$ drop disjointness. The clipped maxima $Y_i$ from (P2) in units $A_{h_i}$ are independent on the separate pieces. Since $A_{h_i}/A_h\asymp1$, their negative means and uniform exponential moments give $\mathbb E e^{t A_{h_i}Y_i/A_h}\le1-c't$ for one small $t>0$ by Taylor's formula. Therefore
$$
 \mathbb P(F_p)\le e^{tUA/A_h}(1-c't)^m
 \le \exp(CtU\sqrt m-c'tm).
$$
Fix $m$ large enough to make this at most $\varepsilon/(3C_B)$. This proves the separation assertion.

Finally, except with probability $\varepsilon/3$, (ST4) with its lower estimate bounds the full scores below and (LC11) bounds all complementary pieces above by fixed multiples of $A$. Thus every subpath has score at least $-CA$ and diameter in moving units at most $C(h/T)^\theta$ for duration $h$. Subdivide deterministically into almost equal intervals with this diameter below $\delta/100$ on each. A spatial grid of spacing $\delta/100$ and tubes of radius $\delta/8$ gives the stated finite list by taking the interval containing a separating time. Atomlessness gives uniqueness by conditioning on one differing counted site for each pair of distinct paths, and taking a countable union.

## Appendix A. The horizontal estimate for signed weights

**Lemma, proved.** Under (HR1), with $m>0$, (LC2) holds. The second inequality in (HR1) can also be replaced by
$$
 S(y-b)\le C e^{\lambda b} S(y)\quad(y,b\ge0),\qquad
 \mathbb E e^{-rY}<\infty\quad\text{for some }r>\lambda>0 .
$$
We average the comparison of row updates over several deterministic translations of the weights. Changes of direction of each segment must now be counted with their signs.

**The area, proved.** Add $l\ge0$ to every row weight and to $p$, raising the height at station $i$ and depth $n$ by $(i+n)l$. In the horizontal calculation use the form $\psi'(Q_j-Q_i-(j-i)l)\,dQ_j$ for $i<j$, $\psi(x)=e^{\theta x}$ and $|\theta|$ sufficiently small. Write $h,y$ for unshifted successive rows at depths $n,n+1$. At edge $r$ put $C_0=y_r$, $H=h_{r+1}$, $B=\max(C_0,H)$, $w=Y_{r+1}$ and take a fresh copy $U$ of $w$.

Subtract $(r+n+1)l$ at the two moving coordinates $X,Z$ in the input to the future rows. The direct translation moves $X$ from $C_0$ to $B+w+l$ at $Z=B+w+l$. In the image use the next weight to the left of $r$, $U$ at $r$ and unchanged weights to its right before adding $l$. Then
$$
 X:\max(C_0,h_r-l)+U+l\longrightarrow B+U+l,\qquad
 Z=\max(H,X)+w+l.
$$
Prepend this graph starting from $X=C_0$. Append the next correction to the direct path, at $X=B+w+l$, moving $Z$ to $\max(B+w+l,H)+U+l$. The corrections cancel between consecutive edges after taking expectations. Exchange $w,U$ on the extended image. It now ends at the same point as the extended direct edge. The vertical segment between the two starts again cancels in mean.

Put
$$
 t=X-B,\quad z=Z-B-l,\quad c_*=C_0-B,\quad h(t)=\max(H-B,t),
 \qquad u=t-l,\quad v=z-t .
$$
For this display $h(t)$ denotes a scalar function. Green's formula as in (TR1) expresses direct minus image as the negative integral in $dt\,dz$ of $K_l J_l$ in expectation. Here $J_l$ is $\psi''$ at the tested difference times the determinant for $Q_i,Q_j$, nonnegative by order. The signed multiplicity is
$$
 K_l=
 \begin{cases}
 S(u)S(z-h(t))-S(\max(u,z)),&t\ge c_*,\\
 -F(u)S(z-h(t))+(F(u)-F(z))_+,&t<c_*.
 \end{cases}
 \tag{HR3}
$$
Indeed the horizontal orientation and the signed vertical interval give the product
$$
 (\mathbf1_{\{u<w\}}-\mathbf1_{\{t<c_*\}})
 (\mathbf1_{\{z<U+h(t)\}}-\mathbf1_{\{z<w\}}).
$$
Taking expectations proves (HR3).

After undoing the plane the marked entries are $B+t,B+z$, the left exterior gains $l$, and the right recursion continues from $B+z$ with unshifted weights. Thus at fixed $u,v$ both marked offers increase by the change of $l$, at least as much as every competitor. If both marks win in order, then they continue winning and their difference stays fixed. Consequently $J_l$ is nondecreasing in $l$ at fixed $u,v$. At fixed $t,z$ only the competitors on the left increase, so $J_l$ is nonincreasing. The statements are needed only almost everywhere, since distinct affine offers tie on lines.

**Summability, proved.** The fixed-depth estimate in (LC2)'s proof bounds the unshifted height errors by tails $C_n e^{-cx}$ with $c$ independent of depth. The diameters and lengths of all the drawn paths, and the changes in the two marked entries after undoing the plane, are bounded by a constant times
$$
 1+l+|w|+|U|+|h_r-C_0|+|H-C_0|.
$$
The right recursion propagates this error by at most its size. For an upper bound at each output propagate both the ordinary input and its translate plus $l$, taking the larger value and adding the error. For a lower bound use the vertical trial at each output. Thus at fixed total depth and fixed $i,j$ the lengths, squared lengths and exponential tests have bounded moments of order four for small $|\theta|$, with bound $C(1+l)^C e^{C'|\theta|l}$ where $C'$ is independent of depth. The bounds also ensure that only finitely many origins occur on each compact rectangle of disturbances almost surely.

For a nonzero differential of $Q_j$ on these edges, or a nonzero determinant in their interiors, an optimizing continuation from $r$ or $r+1$ must reach $j$, possibly first through the rest of this row. Its initial height in unshifted coordinates is at most $pr+C(1+l)$ plus a variable with the above exponential tail. A vertical trial at $j$ is at least $pj-C(1+l)$ minus such a variable. For $k=j-r>C'(1+l)$ the gap $p-m>0$, the polynomial path count at fixed depth and exponential Markov therefore give probability at most $C_n e^{-c k}$, with the prefactor now depending on total depth. Apply the same bound to the correction remaining at the left cutoff. Cauchy–Schwarz gives absolute summability over $r$ and removes the first correction on sending the cutoff to $-\infty$. These bounds allow subsequent integration against a measure with an exponential moment by reducing the common allowed $|\theta|$.

**Averaging the signs, proved.** Let $\mu$ be the law of $L+\operatorname{Exp}(\alpha)$, with rate $\alpha$, and $\nu=\mu-\epsilon\delta_0$. We choose $\alpha>0$ small, $\epsilon>0$ small and $L$ large, in that order. We claim
$$
 \int\!\!\int_{\mathbb R^2} K_l J_l\,du\,dv\,d\nu(l)\ge0 .
 \tag{HR4}
$$
Write $M=\max(0,-u,-v)$ and $R=S(u)S(v)$.

1. If $l\ge L$ and $4M\le l$, then $K_l\ge R/2$. Indeed $t>0$, $h(t)=t$, $z\ge u$, so $K_l=R-S(u+v+l)$. For $u,v\ge0$ apply (HR1) and the residual bound proved in the concentration argument to get $S(u+v+l)\le C e^{-cl}R$. For one negative argument apply that residual bound over at least $3l/4$ using $S(0)>0$ for the other factor. For two negative arguments use $u+v+l\ge l/2$.
2. For $l\ge L$ outside $t<0,v\ge0$, the negative part is at most $Ce^{-cM}R$ and vanishes for $4M\le l$. Indeed at $t\ge0$ the loss is at most both $F(u)S(v)$ and $S(u)F(v)$ since $z\ge v$. Use the more negative argument. At $t<0,v<0$ both lines of (HR3) bound the loss by $\min(F(u),F(z))$ since the first line there has $h(t)=0$. Here $u\le t<0$, $z\le v<0$, giving the claim. Also $K_0^+\le Ce^{-cM}R$ everywhere. In the first line of (HR3) a positive value at $l=0$ requires $t>0,v\ge0$ and is at most $R$. In the second it requires $v<0$ and is at most $F(t)F(v)$ since $h(t)\ge t$.
3. On $t<0,v\ge0$ keep $t,z$ fixed. Then $K_l=-F(t-l)S(z-h(t))$ since $z\ge t$ and the first line there has $h(t)=0$. Thus by (HR1) and the second monotonicity,
$$
 K_l^- J_l\le Ce^{-cl}K_0^-J_0 .
$$

For part 2 compare at fixed $u,v$ to the shifts $l'\ge\max(L,4M)$ of part 1. By the first monotonicity their mass $e^{-\alpha(4M-L)_+}$ multiplies a lower bound $R J_l/2$ for each losing shift $l<4M$. The same lower bound with $J_0$ covers the loss at the atom. For $4\alpha<c$ the ratio of the continuous loss to this contribution tends to zero uniformly as $L$ increases, since $M>L/4$. The loss $\epsilon K_0^+J_0$ costs at most $C\epsilon$ times this contribution. For part 3 the positive term $\epsilon K_0^-J_0$ suffices at large $L$. Both changes of coordinates have determinant one. This proves (HR4).

Under the alternative assumption the region in part 3 is already covered by part 2. Indeed $u=t-l\le-l$, $M=-u$ and $t-h(t)\ge t$ there. Hence
$$
 F(t-l)S(z-h(t))\le C e^{r(t-l)-\lambda t}S(v)
 \le C'e^{-(r-\lambda)M}R.
$$
Use the same proof with $\epsilon=0$.

**Returning to the affine input, proved.** At the initial row the translation has increment $P=p+l>0$. The integral there is at most $P\psi'$ at the original output gap, as in the bounded proof. Its deficit is nondecreasing in $P$. Indeed subtract $P$ from every input along the translation and undo the plane. When the current site lacks $w\in[0,P]$ of its total increase, the changes from the original inputs on its left, at it and on its right are $0,-w,-P$. At fixed $w$ the output gap is nonincreasing with $P$ by order. The indicator that the current site supplies $Q_j$ increases since only competitors are lowered. Integrate this indicator times the nonnegative decrease of $\psi'$ over $0\le w\le P$ and sum over sites, using total change $P$. Thus integrating the deficit against $\nu$ still gives a nonnegative number.

Let $D_k$ have the unshifted horizontal difference law over $k=j-i$ sites at the final depth. At the last translation only site $j$ contributes while $i$ has already advanced. Thus the integral has expectation $\mathbb E[\psi(D_k)-\psi(D_{k-1}-l)]$. Summing (HR4) over rows and using the affine bound gives
$$
 \mathbb E e^{\theta D_k}\le
 \frac{\int e^{-\theta l}\,d\mu(l)-\epsilon}
 {(1-\epsilon)(1-\theta\bar P)}
 \mathbb E e^{\theta D_{k-1}},\qquad
 \bar P=p+\frac{\int l\,d\mu(l)}{1-\epsilon}.
$$
The logarithm of the fraction is $p\theta+O(\theta^2)$ on a common interval around zero. Iterate from $D_0=0$.

**Examples, proved for the hypotheses.** For a Gaussian, the density ratio at $x+a$ and $x$ decreases in $x$ for every $a\ge0$. Hence the survival ratio $S(x+a)/S(x)$, its average over the tail above $x$, decreases too. This gives $S(u+v)\le S(u)S(v)/S(0)$ and the exponential lower residual bound by reflection. For $Y=E+Z$ where $E$ is independent rate-one exponential and $Z$ is bounded or Gaussian, with fixed translations absorbed into $Z$, conditioning on $Z$ gives $S(x)\asymp e^{-x}$ on $x\ge0$. For the upper bound use $\mathbb E e^Z$, for the lower bound retain $Z\ge-B$ for a fixed large $B$. On the left condition on $E$ and use the Gaussian lower residual bound uniformly below zero, or use the finite lower endpoint. These examples have unbounded upper support.

## Appendix B. Contact directions at the upper endpoint

**Proposition, proved.** If $f(w)=b_*<\infty$, then every supporting slope there is zero. Hence every supporting slope at a nonsaturated interior velocity lies in $\mathcal D$.

For $a<b_*$ call an arrival open when $Y>a$. Let $R_h(a)$ be the rightmost station attainable in $h$ steps from all stations $i\le0$ using only open arrivals. It is at most $h$ and has a geometric lower tail by independent vertical trials. For each fixed $h$,
$$
 \mathbb E R_h(a)\ge hw .
 \tag{SA6}
$$
Indeed a geodesic from zero to $\lfloor nhw\rfloor$ in $nh$ steps has $o(n)$ nonopen arrivals in probability by the shape limit. For a fixed list of at most $\delta n$ blocks of $h$ steps update an upper bound on the station from zero, advancing by $h$ on the list and otherwise by the ordinary right edge from the whole half-line up to that bound. This dominates every path using open arrivals outside the list. Increments off the list are independent copies of $R_h(a)$ by fresh layers. If (SA6) failed, then $\log\mathbb E e^{\lambda R_h(a)}-\lambda hw<0$ for small fixed $\lambda>0$. Exponential Markov gives exponentially small probability of reaching the required terminal, uniformly for small $\delta$ with exponent bounded away from zero. The list count has exponential rate at most $-\delta\log\delta-(1-\delta)\log(1-\delta)$ for $\delta<1/2$. Taking $\delta$ small contradicts the shape limit.

At $h=1$ the right edge equals one minus the number of failures scanning left from one. Hence (SA6) forces an atom at $b_*$. Let $a\uparrow b_*$ at fixed $h$ to get (SA6) for top arrivals alone by the geometric bound and finiteness of the relevant cones.

Suppose a support has slope $-d_0<0$. Choose finite $B$ with $\mathbb P(b_*-B\le Y<b_*)>0$ and integer $l>\max(1,B/d_0)$. Evolve the reached set from the half-line through $n$ blocks of $l$ steps using top arrivals. At each block with current right edge $x$, test whether column $x+1$ throughout the block has weights in $[b_*-B,b_*)$ while the other columns from $x$ to $x+l$ have only top weights. This has fixed conditional probability $\rho>0$. On success the ordinary new edge is $x$. Allow the addition of stations $x+1,\ldots,x+l$, each attainable from $x$ by waiting and then moving right at total loss at most $B$.

Compare allowing this addition on the first $k$ blocks and on the first $k-1$. On success in block $k$ the ordinary set $A$ after this block lies in $H=(-\infty,x]\cap\mathbb Z$. Let $D=\{x+1,\ldots,x+l\}$ and denote the final edge after the remaining ordinary blocks by $r(\cdot)$. Then
$$
 r(A\cup D)-r(A)\ge r(H\cup D)-r(H).
$$
Indeed $r$ takes unions to maxima, with empty edge $-\infty$. The sets descended from the half-line have infinitely many sites almost surely by the vertical trials. The conditional mean of the right side is $l$ by translation. Thus the fully modified final edge $R$ has $\mathbb ER\ge nlw+nl\rho$ by (SA6), and is attainable at loss at most $BN$, where $N$ counts successes and $\mathbb EN=n\rho$. When $R\ge0$ the realizing start lies in $[-nl,0]$. The support inequality gives $d_0(R-nlw)\le BN+E_{nl}$, where $E_{nl}$ is the largest positive deviation above the mean over these starts and feasible endpoints. This also holds for $R<0$. Uniform concentration gives $\mathbb E E_{nl}=o(n)$ at fixed $l$, a contradiction. Reflection excludes positive slopes. A horizontal support at saturation cannot touch a point of $\mathcal V$.

## Appendix C. Priced maxima for a log-concave distribution function

**Lemma, proved.** Assume now that $F$ is continuous and log-concave. Let $H$ be large and restrict the two endpoints of paths of length $H$ to fixed moving windows in units $W_H$. Give the two windows arbitrary nonempty finite price lists with maximum zero on each cut, allowing omissions. For prices $a_i,b_j$ put $X=\max_{i,j}\{a_i+K_{0,H}(i,j)+b_j\}/A_H$. For each $D\ge1$ the law of $X$ dominates $c_D\,dy$ on $[-D,D]$ and is bounded above by $C_D\,dy$ on $[-D,\infty)$. The upper bound holds for every deterministic subfamily, and the lower bound holds whenever the pair of best prices admits a path in the subfamily with score above $D A_H$ with probability at least a fixed $p_1>0$. The constants depend also on the windows, law, compact slope set and on $p_1$ in the latter case. The statements are conditional on every fixed choice of family and prices independent of the tested arrivals.

Indeed $\log F$ is strictly increasing in the interior of the support since a constant stretch at a value below zero would force constancy thereafter. Thus each weight can be written $F^{-1}(e^z)$ with an independent coordinate of density $e^z$ on $z<0$. This function of $z$ is increasing and convex. The epigraph of the priced maximum is convex. Integrating its indicator against the product density gives a log-concave distribution function $G$.

For completeness, integrate one variable at a time in a log-concave function. For two slices of positive finite integrals $A,B$ let $x(p),y(p)$ be the normalized quantiles. At fraction $t\in(0,1)$ integrate the intermediate slice along $(1-t)x(p)+ty(p)$ for $0<p<1$. Its value is at least $(A/x'(p))^{1-t}(B/y'(p))^t$ almost everywhere, and the derivative of the argument is at least $x'(p)^{1-t}y'(p)^t$. On closed interior probability intervals the quantiles are absolutely continuous since the densities are positive and continuous inside their interval supports. Change variables and exhaust to obtain the lower bound $A^{1-t}B^t$. Zero integrals give the inequality immediately. All slices used here have finite integrals by the product density bound.

By (LC9) with a fixed large radius we have $G(-D-1)\ge p_0>0$ uniformly, also for each restricted family, extending the tested arrivals by independent copies if needed. Thus the right derivative of $\log G$ on $[-D,\infty)$ is at most $-\log p_0$. For the unrestricted lower bound take the two price-maximizing endpoints. Equation (H1) gives $G(D)\le1-p_1$ uniformly. By (LC5) choose $D'>D$ so $G(D')\ge1-p_1/2$. The secant to $D'$ bounds the derivative of $\log G$ below on $[-D,D]$ by
$$
 \frac{\log((1-p_1/2)/(1-p_1))}{D'+D}.
$$
Multiply by $p_0$ for the derivative of $G$. Concavity of the finite logarithm gives local absolute continuity. The same proof works conditionally for paths restricted to a tube when prices use only exterior weights and all tested arrivals are in the tube. An empty family has only mass at $-\infty$.

**Distribution examples, proved.** On the interior of its support $\log F$ is locally Lipschitz. Since $F$ is continuous at finite endpoints this gives absolute continuity of the law without a higher integrability requirement on its density. For example $F(x)=(1-\log x)^{-1}$ on $0<x\le1$ extended by zero and one has $(\log F)''=\log x/(x^2(1-\log x)^2)\le0$ in the interior and a downward derivative jump at one. Its density $1/(x(1-\log x)^2)$ belongs to no $L^{1+\eta}$ for $\eta>0$ by the substitution $x=e^{-s}$. The marginalization proof also gives log-concavity of a Gaussian distribution function by integrating its density up to a variable endpoint, and of sums of independent variables with continuous log-concave distribution functions by the same convex coordinate representation. Thus the last lemma covers a Gaussian and an exponential plus independent Gaussian or uniform noise of fixed size. The earlier scale and path bounds alone allow arbitrary bounded perturbations of an independent exponential. They do not supply the density conclusion for those perturbations.

## Scope and dependencies

**Dependency list, proved.** All lattice arguments above start from independence, the directed planar graph and the stated one-site hypotheses. The horizontal calculation uses the law through boundedness after a positive affine change, or through the tails in Appendix A. The concentration estimate for unbounded weights uses the upper residual bound and the two exponential moments only. Appendix B uses concentration and the shape, and precedes all claims about nonsaturation on a neighborhood. No differentiability enters the construction of the field. The disjoint witness inequality gives (LC4) and first uses no stationary information. The selected free optimizer gives $T\le C W_T A_T^2$ before the stationary comparison yields $A_T^2\le C W_T$. Differentiability and directional identification then justify (INS1). Its consequences are (P1), the reverse scale inequality and the two powers. The same two auxiliary slopes in (ST2) suffice for (ST4) and (TR7). The latter uses no variance-rate limit. The high event and separation use the scale and spatial estimates without the two-site formulas. Only Appendix C uses log-concavity. The conclusion of (INS1) alone is a positive variance increment. The strict inequality for the limiting variance rate relative to $d^2$ requires the later comparison.

**Transfer, proved under explicit inputs.** The argument for (H1) works for other space-time translation invariant path scores on the same integer cuts with additive concatenation, attained measurable maxima between cells and independent disjoint slabs. It suffices to have (LC1), (LC5), (ST4) with its lower estimate, the preferred trial with expected negative part at most $A_T$, and (SA18) uniformly over cells. Indeed (LC1) and (LC5) give (LC11) and (H2) in the contact frame. The weighted sum over cell lists, positive segment, deterministic mesh and concatenation then apply as above. For this transfer one can replace (SA18) by a uniform estimate $\mathbb P(|M|\le\epsilon A_H)\le C\epsilon^\alpha$ for some $\alpha>0$ and the free maximum $M$ from each starting cell of width $W_H$. In the cell sum use this event for $G$, with $\lambda=\epsilon^{-\alpha/2}$. On the selected path more than half the starting cells then have maxima outside this interval. If every visited cell has $M\le\epsilon A_H/4$, then the sum is below $-m\epsilon A_H/8$, a contradiction. Thus a full slab from a visited cell has a path of score above $\epsilon A_H/4$. There are boundedly many possible visited cells on confinement at fixed $m$. Use (LC5) in these cells to bound the endpoint of the new path in a fixed window at arbitrarily small probability cost. Apply (ST4) and the same concatenation. The independent witness inequality applies as stated to edge variables with disjoint counted edge sets. The count of middle restrictions only needs order, consistency between meetings and the stated disjoint counts. The launch, insertion, area formulas for two sites and signed comparison used specific features of vertex weights. No assertion here extends those formulas to a different recursion.

**Provenance.** The ordered translation and the two marked sites are from the released LPP proof, [Lemma 3.1](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec03.tex#L80-L226) and [Proposition 4.2](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec04.tex#L210-L419). The insertion is the two-source argument in the [common manuscript](../../../../unified/kpz-unified-short.tex#L3874-L4129). Its disjoint sets of arrivals, independent low intervals and signed translations occur at [lines 11296–11329](../../../../unified/kpz-unified-short.tex#L11296-L11329), [lines 11471–11502](../../../../unified/kpz-unified-short.tex#L11471-L11502) and [lines 14074–14308](../../../../unified/kpz-unified-short.tex#L14074-L14308). Two applications of (SA7) give the lower tail and the high event. Jensen on one selected optimum suffices for the projection. Leaving one end free in the low event improves the exponent in (LC9) from $13$ to $8$. One pair of comparison slopes suffices for both the spatial and age estimates. These proofs do not take the manuscript claims as external theorems.
