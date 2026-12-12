# The terminal sites selected by a phase rotation

Use the uniform model at $t=t_*$ of [01](../../results/01-moments/proof.md) in the independent phase realization [Proposition 3](stabilization.md). For $z=(i,j)$ put $|z|=i+j$ in this note. Write $S_T=\{z:|z|\leq T\}$ for the lower set cut at level $T$, and use $Q_{S_T}$ and the uniform variables $T_{z,S_T}$ from [Proposition 4](cuts.md). We call the latter variables clocks and use $T_z$ when the cut is fixed. Put $W_z=\min_{l=1,2} B(z,z+e_l)$, the recovered independent uniform weights. All results are author proofs.

A step $z\to w$ is admissible if $B(z,w)<1$. From a site $z$ below the cut, consider all sites at level $T$ accessible by admissible steps. There is at least one, since recovering steps are admissible. Let $\kappa_T(z)$ be the first coordinate of the accessible site with smallest $W$. The terminal weights are almost surely distinct. On the cut itself take $\kappa_T(z)=z_1$. This map uses all qualifying steps in the definition, even when only one step is a real recovering step.

With $v_i=(i,-i)$, set
$$
 p_T^\circ=\mathbb P(\kappa_T(v_0)<\kappa_T(v_1)),\qquad
 q_T^\circ(k)=\mathbb P(\kappa_T(v_{-k})<\kappa_T(v_0)<\kappa_T(v_k)).
$$

**Theorem 18.** For each $z$ with $|z|\leq T$, $T_z$ equals the weight at the site selected by $\kappa_T(z)$. As $T\to\infty$,
$$
 p_T^\circ=o(T^{-1/3}),\qquad
 \sum_{j=T}^{2T-1} q_j^\circ(k)
 \leq C_k\log^{12}(2T) p_T^\circ\qquad(T,k\geq1).
 \tag{IBS1}
$$
For $a=(-m,0)$, $o=(0,0)$, $b=(n,0)$ and $X=B(a,o)$, $Y=B(o,b)$, put
$$
 d_T(m,n)=-\langle Q_{S_T}X,Q_{S_T}Y\rangle.
$$
Then
$$
 0\leq d_T(m,n)\leq\tfrac14\quad(T\geq n),\qquad
 \sum_{T\geq n+L}d_T(m,n)\leq C_{m,n} L^{-1/3}\log^{12}(2L)
 \quad(L\geq1).
 \tag{IBS2}
$$
The time sums in these estimates do not rely on monotonicity of $q_T^\circ(k)$.

The counting and the tests follow [11, (BA3) to (BA12)](../../results/11-basins/proof.md). The new part is a representation of the preimage of a fixed site. After moving its clock to the end of the unit interval, that preimage is the set of sites from which **every** admissible exit is at the fixed site. A coupling of the marked and unmarked heights restores the monotonicity needed by the tests. Since membership in the preimage is no longer predictable, the scores use an extra layer.

## The representation

**Step 1. Selection by the clocks, proved.** At level $T$ the two children are outside the cut, and the change of the height at $z$ under the rotation by $u$ is the change of its weight from $W_z$ to $\{W_z+u\}$. Indeed the two increments on its outgoing edges change by the same amount, have fractional parts shifted by $u$, and their minimum is in $[0,1)$ both before and after the rotation. By (IC1) this gives $T_z=W_z$.

Below the cut, (IC1) gives the change of each edge $z\to w$ as
$$
 -\mathbf1_{\{T_z+u\geq1\}}+\mathbf1_{\{T_w+u\geq1\}}.
$$
All statements hold jointly for almost every phase field and rotation. The integer part of a rotated edge is nonnegative and at least one outgoing integer part is zero. Until the last originally admissible child has switched, the parent cannot switch, as this would give a negative edge. Once all originally admissible children have switched, the parent must switch, as otherwise no edge has zero integer part. Thus
$$
 T_z=\min_{w:\ z\to w\ {\rm admissible}} T_w .
 \tag{IBS3}
$$
This proves the selection formula by induction. A path choosing an admissible child of equal clock at every step carries the selected clock to its terminal site. If two such paths meet, their terminal sites are the same. Consequently $\kappa_T$ is nondecreasing along each level, by planarity.

For each deterministic rotation $u$, almost surely $T_z$ changes to $\{T_z+u\}$. This follows by applying (IC1) first at $u$ and then at a variable rotation, and comparing with their composition. The unique jump in the second variable specifies the shifted clock. This holds simultaneously at countably many sites. In particular the map $\kappa_T$ is unchanged almost surely by each deterministic rotation, since equality of clocks is preserved. Its whole array is independent of each single terminal weight: integrate the joint law against a uniform $u$, using measure preservation and the rotation of that weight.

**Step 2. Moving one clock to one, proved.** Translate so the cut is at level zero. Use $v_{s,i}=(i,-s-i)$ for $s\geq0$. For a terminal at $v_{0,0}$ write
$$
 A_s=\{i:\kappa_0(v_{s,i})=0\},\qquad N_s=|A_s|.
$$
These sets lie in $[-s,0]$ and are intervals by Step 1. Their joint law is given by the following procedure. Take the stationary heights at level zero with an arbitrary fixed reference at level one, and replace $W_0$ by one, shifting just the height at $v_{0,0}$ by $1-W_0$. Mark just that site. Expose independent uniform weights at successive levels $-s$, $s\geq1$, and calculate heights by the usual maximum recursion. Mark a site when **all** its admissible children are marked. The marked indices have the law of $(A_s)_{s\geq0}$.

Indeed, for any finite list of times we can restrict the calculation to finitely many starting points and paths. By Step 1, conditioning the selected array on $W_0\in(1-\epsilon,1)$ does not change its law. The other weights retain their product law. Couple these conditional samples by $W_0=1-\epsilon V$ for one independent uniform $V$, writing the original heights at level zero relative to the reference at level one. Heights at other sites of level zero do not use $W_0$. Eventually the weight at the target exceeds all the other finitely many terminal weights under consideration, and then it is selected exactly when it is the only accessible terminal. In the limiting field every edge tested strictly below level zero has noninteger increment almost surely, by the independent continuous weight at its initial site. The comparisons for admissibility below the cut therefore stabilize by continuity. This proves the procedure for every finite list of times. The altered weight equal to one at the terminal is never tested for admissibility.

**Step 3. An ordered coupling, proved.** At a parent let $A$ be the larger height among marked children and $D$ the larger height among unmarked children. Use $-\infty$ for an empty group. With one fresh uniform $U$ generate the parent by
$$
 \begin{cases}
 \text{marked with height } A+U, & A+U>D+1,\\
 \text{unmarked with height } D+1-U, & A+U\leq D+1 .
 \end{cases}
 \tag{IBS4}
$$
If there are two marked children or none this is the required translation of a uniform with the prescribed color. For a mixed pair with $A\le D$ the parent is unmarked, and for $A\ge D+1$ it is marked. For $D<A<D+1$ the true height has density one on $[A,A+1]$, with the parent marked precisely above $D+1$. The unmarked branch of (IBS4) has density one on $[A,D+1]$ and the marked branch on $[D+1,A+1]$. These laws prove (IBS4) in all cases. Conditional independence across a level permits independent such $U_{s,i}$ at all sites.

Order the states by placing every marked state above every unmarked one, by increasing height among marked states and decreasing height among unmarked states. Increasing any child in this order increases $A$ weakly and decreases $D$ weakly. Rule (IBS4) is nondecreasing in both child states and in $U$. Moreover a marked height follows a maximizing marked child with weight $U$, and an unmarked height follows a maximizing unmarked child with weight $1-U$. Thus on every region of strict comparisons, the derivative of a marked height in a variable $U_{r,j}$ is the indicator of a visit to $v_{r,j}$ by its marked path. The derivative of an unmarked height is nonpositive. These paths need not describe the original unmarked maximizing paths of Step 2.

![A marked interval with its two possible boundary sites and a path for the derivative](clock-basins.svg)

## Counting and testing

**Step 4. Counts and scores, proved.** Use $A_s,N_s$ for the process of Step 3. The empty interval is absorbing. For $r\geq1$, the set
$$
 C_r=A_{r-1}\cup (A_{r-1}-1)
$$
contains $A_r$, is known before drawing the uniforms at $r$, and has size at most $N_{r-1}+1$. By stationarity of the original selected map and the same count as in (BA3) of 11,
$$
 \mathbb E N_s=1,\quad \mathbb P(N_s>0)=p_s^\circ,\quad
 q_s^\circ(k)\leq k\,\mathbb P(1\leq N_s<2k).
 \tag{IBS5}
$$
In detail, summing the membership probabilities over $i$ gives the sum of the probabilities that a fixed starting site selects terminal index $-i$. Counting just first members gives the probability of a change between adjacent starts. Counting indices with strict inequalities to the starts $k$ to either side gives $q_s^\circ(k)$. Such indices are among the first and last $k$ in the interval, giving the last bound. Hence $p_s^\circ$ is nonincreasing by absorption and $p_s^\circ\geq1/(s+1)$.

Let $h_i(s)$ be the height at $v_{s,i}$ in (IBS4). With $K\geq1$, $R>0$, $a_*=\mu_1-\mu_2$ and $\phi(x)=\max(0,\min(1,1/2+x/(2R)))$ put
$$
 X_{s,i}=h_i(s)-h_{i-K}(s)+a_*K,\qquad
 F_s=\begin{cases}
 0 & N_s=0,\\
 \max_{i\in A_s}\phi(X_{s,i})&1\leq N_s\leq K,\\
 1&N_s>K.
 \end{cases}
 \tag{IBS6}
$$
These are the tests of (BA4) in 11. The heights with colors forgotten have the law of Step 2. The change from the unmodified stationary field is at most one at every site, by the maximum recursion. Thus the absolute value of every $X_{s,i}$ is bounded in that coupling by one plus the corresponding absolute centered stationary gap.

The test $F_s$ is nondecreasing in every fresh $U$, by Step 3. While $N_s\le K$ a previously marked index remains marked, and the reference of each such index remains unmarked by the interval property. This property also follows directly from (IBS4), as all parents with two marked children are marked and only the two boundary parents can be optional. Thus the old marked heights can only increase and the corresponding unmarked reference heights can only decrease. Once $N_s>K$ the test stays at one. On $1\leq N_s\leq K$ with all the tested $|X_{s,i}|<R$, take a maximizing index $i_*$ for the gap. For each $1\leq r\leq s$,
$$
 \partial_{U_{r,j}}F_s\geq
 (2R)^{-1}\mathbf1_{\{v_{r,j}\text{ lies on the marked path from }v_{s,i_*}\}} .
 \tag{IBS7}
$$
This holds almost surely by the derivative rule in Step 3. The needed comparisons are strict almost surely. Given the preceding level the new heights have independent continuous laws. The finitely many linear comparisons of distinct gaps are also strict off null sets, since their coefficient vectors in the current heights differ. All finite tests are piecewise affine on slices with at most finitely many pieces.

For a bounded nondecreasing test $G$ in these uniforms and nonnegative bounded coefficients $\lambda_r$ known before layer $r$, the score
$$
 Z=\sum_r \lambda_r\sum_{j\in C_r}(2U_{r,j}-1)
$$
over finitely many layers satisfies
$$
 \mathbb E[GZ]\ \geq\
 \mathbb E\sum_r\lambda_r\sum_{j\in C_r} U_{r,j}(1-U_{r,j})\partial_{U_{r,j}}G.
 \tag{IBS8}
$$
This is (BA6) of 11, by integration by parts in one uniform. The omitted jumps or singular part of the monotone derivative are nonnegative. The coefficients and the membership in $C_r$ stay fixed when that uniform varies.

**Step 5. The probability of a nonempty interval, proved.** For a fixed $\eta>0$ take
$$
 K=\lceil8/p_T^\circ+T^{1/4}\rceil,\qquad R=\eta K .
$$
In (IBS8) take $G=F_T$, with $\lambda_r=1$ for $1\leq r\leq T$. The score has variance at most $2T/3$ by conditional centering, orthogonality and $\mathbb E |C_r|\leq2$. By (IBS5), $\mathbb P(N_T>K)\leq p_T^\circ/8$. The probability that one of the $X_{T,i}$ with $-T\leq i\leq0$ has absolute value at least $R$ is $O_\eta(T^{-4})$. Indeed in the coupling of Step 4 the unmodified gap is a difference of horizontal and vertical centered sums of length $K$ up to the common northeast corner. Use [09, (L1)](../../results/09-labels/proof.md) with exponent 20 and tolerance $\eta/4$ on each, then the union bound and $K\ge T^{1/4}$.

Also outside probability $Ce^{-cT}$ all length $T$ paths ending at the origin have at least $T/2$ of their initial $T$ sites with $U\in[1/128,127/128]$. The union bound costs at most $2^T 2^T(2/128)^{T/2}$. Thus with probability at least $p_T^\circ/2$ for all sufficiently large $T$ the derivative bound (IBS7) contributes at least $cT/R$ in (IBS8). Everywhere else the terms are nonnegative. By Cauchy–Schwarz and $0\le F_T\le\mathbf1_{\{N_T>0\}}$ this gives
$$
 c p_T^\circ T/R\le \mathbb E[F_T Z]\le (2 p_T^\circ T/3)^{1/2}.
$$
Consequently $p_T^\circ\le C\eta^2 K^2/T$ with $C$ independent of $\eta$. When $1/p_T^\circ\ge T^{1/4}$ this implies $T(p_T^\circ)^3\le C'\eta^2$. Otherwise it yields $p_T^\circ\le C'\eta^2 T^{-1/2}$. Taking the limit superior and then sending $\eta$ to zero proves the first bound of (IBS1).

## Visits to short intervals

**Step 6. Counting visits, proved.** We give the details of the change in scoring time from 11. Fix $K$ and an integer $T\geq2$. On $J_0=[T,2T)\cap\mathbb Z$ use $R=C_K\log^4(2T)$ in (IBS6). Outside probability $T^{-25}$ all the $X_{s,i}$ for $s\in J_0,-s\le i\le0$ have absolute value less than $R/2$. This follows from the coupling of Step 4 and [01, (M1)](../../results/01-moments/proof.md) with exponent $1/4$ and a union bound over $2K$ increments per site. Take $C_K$ sufficiently large.

Bisect $J_0$ recursively into two intervals of lengths differing by at most one until reaching singletons. For each resulting interval $J$ write $a_J,b_J$ for its first and last times, and put
$$
 M_J=\sum_{r\in J}\mathbf1_{\{1\le N_r\le K\}},\qquad
 L_J=\mathbf1_{\{N_{b_{\widehat J}}>0\}}
$$
where $\widehat J$ is the parent and $L_{J_0}=0$. Set $M=M_{J_0}$, $E_J=\{N_{b_J}>0,\ L_J=0\}$ and $D_J=\{N_{a_J}>0,\ L_J=0\}$. With $l_T=1+\lceil\log_2 T\rceil$ one has
$$
 M=\sum_J\mathbf1_{E_J}M_J,\qquad
 \sum_J\mathbf1_{E_J}\le l_T\mathbf1_{\{N_T>0\}},\qquad
 \sum_J\mathbf1_{D_J} M_J\le l_T M .
 \tag{IBS9}
$$
Indeed the intervals counted by $E_J$ partition the live prefix by its maximal full intervals. Apart from the root, each such interval is the left child of an interval containing the transition to the empty set. At most one occurs at each depth. The third inequality uses disjointness at each depth.

Fix $J$ and $m$ with $C_0\log(2T)\le m\le |J|$, for a sufficiently large numerical $C_0$. Let $G$ be the maximum of $L_J$ and the average of the $m$ smallest values of $F_s$ on $J$. It is a nondecreasing function of the uniforms, since each test is nondecreasing and the average is the minimum over all subsets of size $m$. Put $b=\lfloor m/4\rfloor$, $a=\lceil m/8\rceil$, $b'=b-a+1$. For a visit at time $s\in J$ of rank from $a$ to $b$ among visits in $J$, score the next layer $r=s+1$ provided $r\in J$. Thus the resulting indicator $\lambda_r$ is known before drawing the layer. A scored layer has $|C_r|\le K+1$ and no score occurs at $a_J$.

The score in (IBS8) has absolute value at most $b(K+1)$. With probability at least $1-T^{-25}$ its absolute value is at most $C\sqrt{m(K+1)\log(2T)}$. To see this, the conditional exponential moment at parameter $t$ of each layer sum is at most $\exp(t^2\lambda_r|C_r|/2)$ by the independent centered bounded summands. Divide out this predictable bound and iterate, using $\sum_r\lambda_r|C_r|\le b(K+1)$, then optimize for both signs. Call a scored layer bad if any of its $C_r$ uniforms lies outside $[\epsilon,1-\epsilon]$, $\epsilon=1/(64(K+1))$. Its conditional probability of badness is at most $1/32$. Except with probability $T^{-25}$, fewer than $b'/2$ scored layers are bad. Indeed the conditional exponential moment of the bad-layer indicator at parameter one is at most $\exp((e-1)\lambda_r/32)$. Iterating as above and taking $C_0$ large gives the estimate.

On $E_J\cap\{M_J\ge m\}$, away from these exceptions, all $b'$ selected visits have a following layer in $J$, and at least $b'/2$ of these layers are good. All times in $J$ are alive, nonvisit tests equal one and visit tests lie strictly between $1/4$ and $3/4$. Thus $G$ is an average of $m$ visit values, at least $m-b-1$ of them strictly later than all scored layers. The unclipped visit maxima at distinct times do not tie almost surely, by conditioning on the fresh layer at the later time. Each such later term has a marked path reaching the origin. For each good scored layer that path visits $C_r$, so (IBS7) contributes at least $\epsilon(1-\epsilon)/(2R)$ before averaging. All other contributions are nonnegative. It follows that
$$
 \mathbb E[GZ]\ge c_K (m/R)\big(\mathbb P(E_J,M_J\ge m)-2T^{-25}\big).
$$

For the upper bound subtract $\mathbf1_{\{N_{a_J}>0\}}$ from $G$. This indicator is known before the first possible scored layer, so its product with $Z$ has mean zero. The difference vanishes outside $D_J$ by absorption and the definition of $G$. Also $Z$ vanishes unless $M_J\ge a$. Using the score bound gives
$$
 \mathbb P(E_J,M_J\ge m)
 \le C_K R\sqrt{\frac{\log(2T)}m}\,
       \mathbb P(D_J,M_J\ge\lceil m/8\rceil)+O_K(T^{-20}).
$$
For $m>m_0=\lceil C'_K R^2\log^3(2T)\rceil$ sum this over $m\le |J|$ and all $J$. Below or at $m_0$ use $\mathbb P(E_J)$. By (IBS9) the result is
$$
 \mathbb E M\le m_0 l_T p_T^\circ+
 8 C_K R\sqrt{\frac{\log(2T)}{m_0}}\,l_T \mathbb E M+O_K(T^{-18}).
$$
Choosing $C'_K$ sufficiently large and using $p_T^\circ\ge1/(T+1)$ yields
$$
 \sum_{s=T}^{2T-1}\mathbb P(1\le N_s\le K)
 \le C_K\log^{12}(2T)p_T^\circ .
 \tag{IBS10}
$$
The fixed-$k$ estimate in (IBS1) follows with $K=2k-1$ by (IBS5). An enlargement of the constants covers $T=1$.

**Step 7. Projected adjacent covariances, proved.** For $T\geq n$ all three starts are in $S_T$. Given the invariant sigma field for its rotation, the covariance of $X,Y$ over the rotation is in $[-1/4,0]$ by [Proposition 4, (IC3)](cuts.md). It vanishes when either of the neighboring clock pairs agrees. The average of its negative is $d_T(m,n)$. The three selected terminal indices are in nondecreasing order. Indeed the path from $a$ at level zero lies weakly to the left of $o$, and at level $n$ both earlier paths lie weakly to the left of $b$ by nonnegativity of their vertical coordinates. Meeting forces agreement of the selected sites. When both neighboring pairs differ, the three selected terminal indices are therefore distinct.

All three paths at level $n$ lie in the deterministic interval of first coordinates $[-m,n]$. If their selected terminal sites are distinct, the full map from that interval to level $T$ has at least one nonempty preimage wholly between the two extreme first coordinates. Such a preimage has width at most $m+n-1$ and its first index lies strictly between $-m$ and $n$. Summing over those possible first indices and translating the count in (IBS5) gives
$$
 d_T(m,n)\le\tfrac14(m+n-1)\mathbb P(1\le N_{T-n}\le m+n-1).
$$
Here a fixed index is the first member of a preimage of size at most $K$ with probability $\mathbb P(1\le N_{T-n}\le K)$, by summing over possible terminal sites as in Step 4. Apply (IBS10) on successive dyadic intervals starting at $L$, then the first estimate of (IBS1) and summability of $\sum_{j\ge0}2^{-j/3}(1+j)^{12}$ to obtain (IBS2).

## Scope

Equation (IBS2) is a summability result for each fixed pair of lengths. The terms use the projections onto nonzero total phase frequencies on the respective lower sets. The projections overlap and their sum is not the identity. The result therefore gives neither the desired one-sided estimate [06, (I3)](../../results/06-idle/proof.md) nor a Brownian limit.
