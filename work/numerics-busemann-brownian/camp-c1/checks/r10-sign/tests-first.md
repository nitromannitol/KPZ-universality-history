# A rare event at the first entrance

Use independent uniform weights, the direction of [15, (AT1)](../15-all-lengths/proof.md) and the notation $R_{m,x},U_{m,x},D_m,e_m,j_m,A_m,w_m$ from [the tube estimate](boxes.md). For the recovering path from zero let $K_m$ be the column of its first entrance at height $m$ and $C_m=R_{m,0}(K_m)$. Write $P$ for product probability and $\theta_z$ for translation to $z$. For events or observables on the future rows put
$$
 Q_T f=\frac1T\sum_{r=T}^{2T-1}\mathbb E f(\theta_{(K_r,r)}\omega).
$$

**Theorem 1.** Proved, author claim. There are $c_*,\gamma_*>0$ and $T_0<\infty$ depending only on the law and direction such that for every integer $T\ge T_0$ satisfying
$$
 \mathbb E|C_j|\le\sqrt j\qquad(T\le j\le 6T)
\tag{ET1}
$$
there is an event $E_T$ using only rows of strictly positive index with
$$
 P(E_T)\le T^{-\gamma_*},\qquad Q_T E_T\ge c_* .
\tag{ET2}
$$

Use the positive fraction of heights in [the two-path argument, (SP2)](separation.md) and the exponential estimate [for tube scores, (BX3) and Corollary 2](boxes.md). The path may select unusually high scores. We first sum over lists of cells to control the total displacement. We then sum over the sublists selected at high scores, using only a first moment bound on that displacement.

## Step 1. A bound on selected segments, proved under (ET1)

Let $m\le T^{1/4}$ be dyadic. Suppose $V\ge A_m$ and $A_j\le C_0(j/m)^\delta V$ for all dyadic $j\le m$, for fixed $C_0\ge1$ and $0<\delta<1$. Put $w=w_m(V)$, $v=j_m/m$. For every $1\le h\le m$ and $T'\in\{T,2T\}$ we claim
$$
 Q_{T'}\left(\frac{|K_h-hv|}{w}
                   +\left(\frac{U_{h,0}^+}{V}\right)^2\right)\le C .
\tag{ET3}
$$
The constant depends only on the law, direction and $C_0,\delta$. The path is unique after all countably many lattice shifts simultaneously by recovery and the continuous fresh weights. Successive entrances therefore lie on the continuation of the same path.

For a residue class write $r_i=r_0+i h$ with $T'\le r_0<T'+h$ and $0\le i<n$ up to the last row below $2T'$. Thus $cT^{3/4}\le n\le 2T$ for large $T$. Put $x_i=K_{r_i}$ also for $i=n$. In slab $i$ of rows $[r_i,r_{i+1})$, partition starting columns into cells with indices
$$
 k_i(x)=\left\lfloor (x-i h v)/w\right\rfloor .
$$
Let $Y_{i,k}$ be the positive part of the supremum over starts $x$ with $k_i(x)=k$ and terminal columns $y\ge x$ of
$$
 \frac{R_{h,x}(y)}V+c_0\frac{|y-x-hv|}w ,
$$
with the rewards evaluated in that slab.
For small fixed $c_0>0$ these variables satisfy
$$
 P(Y_{i,k}>z)\le C e^{-c z}\qquad(z\ge0)
\tag{ET4}
$$
by (BX3) with center $i h v+k w$ relative to the starting row. Indeed the last visited row of a segment has relative index $h-1$, giving only the extra $v/w$ besides the starting offset at most one cell. The bound $v\le C$ is from Step 1 of the tube estimate. Different slabs are independent for fixed cells.

Write $k_i=k_i(x_i)$, $L=\sum_{i<n}|k_{i+1}-k_i|$. Testing the actual endpoints gives
$$
 c_0(L-n)\le \sum_{i<n}Y_{i,k_i}-(C_{r_n}-C_{r_0})/V .
\tag{ET5}
$$
Indeed the successive segment rewards telescope by the first-entrance convention.

For $\epsilon>0$ we have $\mathbb E\sum_{i<n}Y_{i,k_i}\le \epsilon\mathbb E L+C_\epsilon n$. Choose $\lambda>0$ giving a uniform exponential moment by (ET4). Sum over deterministic lists $a_0,\ldots,a_n$ the variables
$$
 (1+|a_0|)^{-2}\exp\left(\lambda\sum_{i<n}Y_{i,a_i}
    -\lambda\epsilon\sum_{i<n}|a_{i+1}-a_i|\right).
$$
The expectation of the sum is at most $C_\epsilon^{n+1}$ by independence and summability of $e^{-\lambda\epsilon |j|}$ on the integers. Its logarithm bounds the log of the selected term. Jensen's inequality gives the claim, using $\mathbb E\log(1+|k_0|)=O(\log(2T))$ by [05, (B6)](../05-slab/proof.md). All selected displacements have finite first moments by that same estimate.
Take $\epsilon<c_0/2$ and use (ET1), (ET5) and $V\ge1/4$. This gives $\mathbb E L\le Cn$. The displacement bound follows from $|x_{i+1}-x_i-hv|\le w(1+|k_{i+1}-k_i|)$.

Let $R(z)$ count $i<n$ with $Y_{i,k_i}>z$. For $z\ge1$ put $\alpha=c/4$ using (ET4), and $b_z=e^{-\alpha z}$. This time sum over all $0\le r\le n$, subsets $0\le i_1<\cdots<i_r<n$, and cells $a_0,\ldots,a_r$ the terms
$$
 \frac{1}{(1+|a_0|)^2}\prod_{j=1}^r
 \left(e^{\alpha z-b_z|a_j-a_{j-1}|}\mathbf1_{\{Y_{i_j,a_j}>z\}}\right).
$$
After taking expectation, each selected index costs at most $C e^{-3\alpha z}/b_z$ when summing over the next cell. The expected sum is thus at most $C(1+C e^{-2\alpha z})^n$. Its logarithm dominates
$$
 -2\log(1+|k_0|)+\alpha z R(z)-b_z L
$$
by choosing the entire sublist of exceedances and $a_0=k_0$. By Jensen,
$$
 \mathbb E R(z)\le C\{\log(2T)+n e^{-\alpha z}\}.
\tag{ET6}
$$
Integrate against $2z$ up to $z_*=C_1\log(2T)$, using $R(z)\le n$ below one. This costs at most $C n$ for fixed $C_1$. For the rest, (ET4) and Cauchy–Schwarz give
$$
 P(Y_{i,k_i}>z)
 \le C e^{-c z/2}\sum_{k\in\mathbb Z}P(k_i=k)^{1/2}
 \le C e^{-c z/2}\left(\mathbb E(1+|k_i|)^2\right)^{1/2}
 \le C T e^{-c z/2}.
$$
The last step uses (B6) and $i h\le2T$. Taking $C_1$ sufficiently large yields $\mathbb E\sum_{i<n}Y_{i,k_i}^2\le C n$. Since these variables before squaring dominate the corresponding normalized positive ordinary maxima, summing over residue classes and dividing by $T'$ proves (ET3).

## Step 2. Separating two means, proved under (ET1)

By [the negative mean estimate (SP2)](separation.md) there are fixed $\delta,c_2,c_3>0$ and $C_2\ge1$ and at least $c_3\log T$ dyadic heights $m\le T^{1/4}$ satisfying
$$
 b_m=-\mathbb E U_{m,0}\ge c_2 A_m,\qquad
 A_j\le C_2(j/m)^\delta A_m\quad\text{for all dyadic }j\le m.
\tag{ET7}
$$
We may discard heights below a fixed threshold, decreasing $c_3$ once. Take fixed powers of two $2\le K<L$ to be chosen below, $m\ge L$, and write
$$
 A=A_m,\quad w=w_m,\quad s=m/K,\quad l=m/L,\quad h=m-s .
$$
For $V_l=C_2 L^{-\delta}A$, (ET3) applies at height $l$ using parameter $V_l$ with $h$ there replaced by $l$. Indeed $A_j\le (j/l)^\delta V_l$ for all dyadic $j\le l$. Also
$$
 w_s\ge c(K) w,\qquad w_l(V_l)\le C L^{-\delta} w.
\tag{ET8}
$$
The first bound is [15, (AT6)](../15-all-lengths/proof.md) over the fixed number of doublings. For the second, concatenate $L$ displacements at height $l$ with cost at most $2 V_l$ apiece. The resulting interval has length $L(w_l(V_l)-1)+1$ and cost at most $2L V_l$ at height $m$. By convexity, as in (BX5), its length is at most $C(LV_l/A)w$, since $LV_l\ge A$. Absorb the additive one by $w\ge c A$ and $V_l\ge A_l\ge1/4$.

Let $I$ be an interval of $w_s$ integer columns centered to within one half at $j_l$, and put
$$
 X_m=A^{-1}\max_{i\in I}U_{h,i}(\theta_{(0,l)}\omega),\qquad
 Z_m=\max(-M,\min(M,X_m))
$$
for a fixed $M\ge1$ to be chosen. Only rows $[l,l+h)$ are used. We compare $P$ and $Q_T$ on this bounded variable.

Under $P$, prepend an independent slab of $s$ rows, beginning below zero if needed. The displacements at height $s$ with cost at most $2A_s$ form an interval with $w_s$ choices. From a fixed start whose displacement interval reaches $I$, connect to the maximizing column of $X_m$. Independence of the new slab gives expected reward at least $-2A_s$ for this connection. The combined score is bounded by an ordinary maximum at height $m$. Hence
$$
 \mathbb E_P X_m\le -b_m/A+2A_s/A\le -c_2+2C_2K^{-\delta}.
$$
Fix $K$ large enough that the last summand is at most $c_2/4$. The negative part of $X_m$ is bounded by that from one start. Since $h=m/2+\cdots+m/K$, concatenating ordinary maxima bounds $\mathbb E U_{h,0}^-$ by $C A$ independently of $K$ by (ET7). Since $\mathbb E U_{h,0}\le0$, we have $D_h\le C A$ also. Thus [15, (AT5)](../15-all-lengths/proof.md) gives $\mathbb E_P(X_m^-)^2\le C$, whence
$$
 \mathbb E_P Z_m\le -3c_2/4+C/M .
\tag{ET9}
$$

For the path law take $\Theta^l\omega=\theta_{(K_l,l)}\omega$, $Y=A^{-1}C_h\circ\Theta^l$ and $E=\{K_l\notin I\}$. By (ET3) at height $l$ and (ET8),
$$
 Q_T E\le C(K)L^{-\delta}.
$$
For every nonnegative $f$, uniqueness of continuation and $l<T$ give $Q_T(f\circ\Theta^l)\le Q_T f+2 Q_{2T}f$ by shifting the averaging range. Thus $Q_T[(Y^+)^2]\le C$ by (ET3) applied with $m,h,V=A$ at both parameters, since $C_h\le U_{h,0}$. Moreover
$$
 |Q_T Y|=\frac1{T A}\left|\sum_{r=T}^{2T-1}\mathbb E(C_{r+l+h}-C_{r+l})\right|
 \le C h/\sqrt T\le C T^{-1/4}
$$
by telescoping, (ET1) and $A\ge1/4$. Finally $X_m\ge Y$ on $E^c$. Truncation and Cauchy–Schwarz yield
$$
 Q_T Z_m\ge Q_T Y-C/M-M Q_T E-C(Q_T E)^{1/2}.
$$
Fix $M$ sufficiently large and then $L$ sufficiently large, so for all large $T$ we have $Q_T Z_m-\mathbb E_P Z_m\ge c_2/4$ simultaneously on the chosen set of heights.

![The delayed tests in disjoint slabs](tests.svg)

The test at height $m$ uses the rows starting at $l=m/L$ and ending before $l+h$. The extra slab for estimating its expectation is used separately in each comparison.

## Step 3. The event, proved under (ET1)

Choose a subset of $k\ge c_4\log T$ of these heights separated by factors at least $2L$, for example the largest class of the dyadic indices modulo $\log_2(2L)$. Their tests use disjoint slabs since the next delay is at least $2m$ whereas $l+h<m$. Write $Y_*=k^{-1}\sum_m(Z_m-\mathbb E_P Z_m)$ for the average over the selected $k$ heights. They are independent under $P$. For $0<u\le1/(2M)$ the Taylor bound on the exponential and $|Z_m-\mathbb E_P Z_m|\le2M$ give $\log\mathbb E_P e^{u kY_*}\le C k u^2 M^2$. For small enough fixed $u>0$, the event $E_T=\{Y_*\ge c_2/8\}$ then has $P(E_T)\le e^{-c_5 k}$. On the other hand $|Y_*|\le2M$ and $Q_T Y_*\ge c_2/4$, so $Q_T E_T\ge c_2/(16M)$. All delays are at least one.
