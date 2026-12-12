# A finite slab with an average over single starting sites

## 1. Statement

Use the bounded laws and compact sets of nonzero slopes of [96](../96-geometry/proof.md). Use $T,W,A,K_{s,t},x$ there, so $A=\sqrt W$, and fix $B\ge2$. Take an ordinary independent slab of duration $t$ between $T/B$ and $BT$, starting at time zero for convenience. All sites in the lists below have $|x|\le B$ at their specified times. On the final cut take lists $L,R$ as in [101](../101-cut/proof.md) with arbitrary fixed offsets, with
$$
 G=(\max L,\min R)\cap\mathbb Z,\qquad m=\#G\ge W/B .
$$
Write $M_L,M_R$ for the two offset maxima and $X=M_R-M_L$. Use raw profiles for these tests. On the initial cut take an integer interval $P$ with $p=\#P\ge W/B$.

For each $r\in P$ start from the **single station** $r$ with height $dr$. This means that paths must begin there. Write $H^r_j=dj+bt+K_{0,t}(r,j)$ for the ordinary final height, and $X_r=X(H^r)$. In the slab use the displaced transitions and area measure of [94, (AR1)–(AR2)](../94-rectangles/proof.md) at all sources at times $1,\ldots,t$, starting at the same single station. The altered step at the marked pair uses the same two parents with one unweighted maximum and the two integrating weights. Denote by $Q$ the final displaced profile. Let $\mathcal V^r_{L,R}$ be the measure restricted to the success of the two lists. This means that every winner in the left list has every maximizing path from $r$ passing through the left mark, and likewise on the right with the right mark. All entries on the lists and on $G$ are accessible even with a changed step at large $T$. Indeed the transverse errors are $O_B(W)=o(T)$ and one can impose a stay on the changed step. A stay is available at every station.

**Theorem 1.** There exist $C<\infty$, $\kappa>0$ depending only on $B$, the law and the compact of slopes, such that for all sufficiently large $T$, all $0<\epsilon\le1$ and all real $z$,
$$
 \begin{split}
 \frac1p\sum_{r\in P}\mathcal V^r_{L,R}(1)&\le C, \tag{A1}\\
 \frac1p\sum_{r\in P}
  \left(\mathcal V^r_{L,R}\{|X(Q)-z|\le\epsilon A\}
       +d^2\mathbb P\{|X_r-z|\le\epsilon A\}\right)
       &\le C(\epsilon+W^{-\kappa}). \tag{A2}
 \end{split}
$$
The offsets may be supplied by independent later data. The estimate leaves the ordinary law of the counted layers unchanged. It requires no stationarity of the input. In the proof we use a common slab when comparing different starting stations.

## 2. The initial line integral

Let $\phi$ be continuously differentiable, with $0\le\phi'\le1$. Let
$$
 D_r=M_L((H^r_{l+1})_l)-M_L(H^r),\qquad
 S_r=\sum_{j\in G}(H^r_{j+1}-H^r_j-d).
$$
Using an ordered shift at the initial cut, move station $r-1$ from height $-\infty$ to $dr$ and then $r$ from $dr$ to $-\infty$. Write $U^r$ for the image path in the final profile, and $I_{rj}$ for the signed integral of $\phi(X(U^r))\,dU^r_j$ along it. The initial and terminal profiles of this path are $H^r$ and $H^{r-1}+d$. As in [101, (C4)](../101-cut/proof.md), now at finite depth,
$$
 m\int\phi'(X(Q))\,d\mathcal V^r_{L,R}
 \ \le\
 \mathbb E[(md+S_r)\phi(X_r-D_r)]-\sum_{j\in G}\mathbb E I_{rj}.
 \tag{A3}
$$
Here are details covering the single input. At fixed $T$ use a common very low finite height at every other input, say $-M$, tending to $-\infty$. On all the relevant cones and tests the outputs are as specified for $M$ sufficiently large. A path from the prescribed seed reaches every tested station in every option, and a path from any low input cannot compete by the uniform bound on the weights including the two integration coordinates. During the input shift at least one of $r-1,r$ is at height $dr$, so the same fact holds along its image. We only need sources in finite cones to give a contribution between tested stations. Apply the finite-depth formula in [94, §1](../94-rectangles/proof.md) using the smoothed maxima of [101, §2](../101-cut/proof.md) and let the smoothing tend to zero. Its calculation is conditional on the initial profile, and the two marked classes are consecutive by ordered maximizing origins. All the nonnegative derivative signs and the bounds by the full contributions on success in (C4) therefore apply. On an output edge at $j\in G$, the left list has moved one site and the right list has not moved. This gives (A3). The integrals have finite variation at fixed $T$ and only the two moves specified above can have any effect on the output.

By the nonnegative rectangle differences of the kernel, $X_r$ is nondecreasing in $r$ in the common slab. More explicitly, for $r'<r$ the difference $H^r_j-H^{r'}_j$ is nondecreasing in $j$, so it raises the right maximum at least as much as the left maximum. Along the image path $X(U^r)$ is nonincreasing. While the left input rises, its advantage over $r$ is nonincreasing in the final site, so the increase in any output over a subsegment is nonincreasing in that site. While the right input falls, its advantage over $r-1$ is nondecreasing in the final site, so the decrease in each output is nondecreasing in that site. In either case the change in the right maximum is no greater than the change in the left one.

Use a test with $|\phi|\le4a$ for $1\le a\le A$, or a linear test $\phi(y)=y-z_0$ with
$$
 z_0=M_R((dl)_l)-M_L((dl)_l),
$$
in which case put $a=A$. By (G4) on an enlarged fixed window we can use a random $U\ge1$ with all fixed moments uniformly bounded such that
$$
 \max |K_{0,t}|\le U A,\quad
 \max |K_{0,t}(r,j)-K_{0,t}(r-1,j)|\le U A W^{-\theta}.
$$
The maxima include all the stations in use and their neighbors. We may decrease $\theta$ to be at most $1/2$. Thus $|S_r|\le 2 U A$, $|\phi(X_r-D_r)|+|\phi(X_r)|\le C U a$ (the linear shift also costs at most $|d|$ beyond the centered kernel terms). By monotonicity,
$$
                 \sum_{r\in P}|\phi(X_r)-\phi(X_{r-1})|\le C U a .
$$
At a fixed output $j$ the total variation of $U^r_j$ is exactly the absolute difference of its two endpoint heights, since its height between the two moves is their maximum. Hence
$$
 \begin{split}
 \frac1{mp}\sum_{r\in P,\ j\in G}
    |I_{rj}-(H^{r-1}_j+d-H^r_j)\phi(X_r)|
   &\le (|d|+U A W^{-\theta}) C U a/p,\\
 \frac1{mp}\left|\sum_{r\in P,\ j\in G}
    (H^{r-1}_j-H^r_j)\phi(X_r)\right|
   &\le C U^2 A a/p .
 \end{split}
$$
The second bound follows by summation by parts in $r$ using $H^r_j-dj-bt=K_{0,t}(r,j)$. Including the $S_r$ term in (A3), averaging and using $p,m\ge W/B$ gives
$$
 \frac1p\sum_r\int\phi'(X(Q))\,d\mathcal V^r_{L,R}
 \le C a/A+\frac d p\sum_r
        \mathbb E[\phi(X_r-D_r)-\phi(X_r)]. \tag{A4}
$$
For the linear test use spatial translation of the slab by one to get
$\mathbb E D_r=d+\mathbb E M_L(H^{r-1})-\mathbb E M_L(H^r)$. Each expected maximum differs from the same deterministic value $M_L((dl)_l)+bt$ by at most $C A$. Thus the last term in (A4) is $-d^2+O(A/p)$. This proves (A1).

## 3. A local output estimate

For $0\le u\le W$ an integer, put $X_{r,u}=X((H^r_{l+u})_l)$ and
$$
 D_{r,u}= M_L((H^r_{l+u+1})_l)-M_L((H^r_{l+u})_l).
$$
Use the same definitions at the extra seeds $r'$ within $W+1$ of $P$. There is an exponent $P_0$ such that, with $B_T=C\log^{P_0}(2+T)$,
$$
 \left\|\max_{l\in L\cup R}|H^r_{l+u}-H^r_l-du|\right\|_2
                                  \le B_T\sqrt u \qquad(1\le u\le W).
 \tag{A5}
$$
The same estimate holds when the final lists are translated by up to $W+1$ stations.

To check (A5) apply the two auxiliary slopes of [96, §3](../96-geometry/proof.md) at duration $t$, with its window parameter a sufficiently large power of $\log(2+T)$ absorbing all fixed enlargements. By (G2) the widths at $t,T$ are comparable. The simultaneous crossing estimate there, used **before** the modulus bound, sandwiches the raw difference $H^r_{l+u}-H^r_l$ between the raw stationary increments on the same cut and interval at $e_\pm=d\pm D/A_t$, with $D$ bounded by a fixed power of $\log(2+T)$. This follows by exchanging an optimizing path from $r$ with a stationary path starting on the opposite side of $r$ in the input layer, for each bound. The failure probability is at most $C T^{-10}$ on taking the power large enough. The difference of means from $du$ is at most $D u/A_t\le C D\sqrt u$. At each slope the centered stationary increment has $q$-norm at most $C q\sqrt u$ by (G8), so taking $q$ of order $\log(2+T)$ controls the maximum over the polynomial number of tested sites. On failure use the deterministic $C_B T$ bound for the kernel difference and the means. This proves (A5).

## 4. The interval test

Set $a=\max(\epsilon A,W^{1/3})$ and use the test of [101, §3](../101-cut/proof.md) with $|\phi|\le4a$, with $\psi=\phi'$ equal to one on $[z-a,z+a]$, valued in $[0,1]$ and of Lipschitz constant at most $1/a$. For integers $1\le k\le W$,
$$
 \left|\frac1p\sum_{r\in P}\mathbb E[(D_r-d)\psi(X_r)]\right|
 \le C\left(B_T k/p+B_T^2\sqrt{k}/a+B_T/\sqrt{k}\right).
 \tag{A6}
$$
Indeed the joint law of $(D_{r,u},X_{r,u})$ equals that of $(D_{r-u},X_{r-u})$ by spatial translation, as the added common pin $du$ cancels. Averaging $u=0,\ldots,k-1$ costs $C B_T k/p$ for the ends of the seed interval by (A5) at unit distance. Return from $\psi(X_{r,u})$ to $\psi(X_r)$ at cost $C B_T^2\sqrt k/a$ by (A5) at distances $u,1$ and Cauchy–Schwarz. The telescoping sum of $D_{r,u}-d$ over $u<k$ has second norm at most $B_T\sqrt k$, also by (A5). This proves (A6).

Use
$$
 |\phi(X_r-D_r)-\phi(X_r)+D_r\psi(X_r)|\le D_r^2/(2a)
$$
in (A4). By (A5) and (A6) with $k=\lceil a\rceil$, the last term in (A4) is
$$
     -\frac{d^2}p\sum_r\mathbb E\psi(X_r)
            + O\big(B_T k/p+B_T^2/\sqrt a\big).
$$
Since $W\ge c\sqrt T$ the error and $W^{1/3}/A$ are $O(W^{-\kappa})$ for any fixed $0<\kappa<1/6$. Both derivatives dominate their respective indicators. This gives (A2).

The averaging over possible seeds is essential to this calculation. The estimate at a single seed chosen after inspecting the fresh weights does not follow. To use the bound for a selected source one needs a lower bound on the size of a set of successful seeds in the **same** slab.
