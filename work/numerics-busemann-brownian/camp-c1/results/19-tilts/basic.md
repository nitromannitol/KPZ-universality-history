# Ordinary passage estimates uniform in the slope

Take independent uniform $[0,1]$ vertex weights. Each path goes up or right. Write $L$ for the maximum with last weight omitted, $g$ for its shape, $G(x)=g(x,1)$, and
$$
 \mathfrak b(a)=\sup_{x\ge0}\{G(x)-a x\},\qquad
 \psi_a(x)=a x+\mathfrak b(a)-G(x).
$$
Fix a compact interval $I\subset(1/2,\infty)$ and let $a\in I$. The parameters $a,\mathfrak b(a)$ are the coefficients of the supporting plane. Let $\rho$ be any contact ratio, so $\psi_a(\rho)=0$. Write
$$
 \ell(s)=|\{x\ge0:\psi_a(x)\le s\}|\qquad(s>0)
$$
with Lebesgue length. We suppress the parameter $a$ when unambiguous and allow the constants to depend on $I$. By the axis expansion [in 01, Step 1](../01-moments/proof.md) and symmetry, $\mathfrak b(a)>1/2$ uniformly and all contact ratios lie in a compact subinterval of $(0,\infty)$. Indeed for large $x$ we have $G(x)=x/2+O(\sqrt x)$, excluding all large ratios, and near zero the expansion gives $G(x)-a x>1/2$ at a common positive $x$. We use continuous differentiability of $G$ in the interior by [Janjigian, Rassoul-Agha and Seppäläinen, version 1, Theorem 2.1](../../sources/2611.33433v1.pdf) and concavity. The arguments of this file also work without differentiability.

Use slabs of rows $0,\ldots,m-1$. From column $i$ to first entrance at column $y\ge i$ on row $m$, put
$$
 R_i^m(y)=L((i,0),(y,m-1))+\omega_{(y,m-1)}-a(y-i)-\mathfrak b(a)m,\qquad
 U_i^m=\max_{y\ge i}R_i^m(y).
$$
For a path piece in any slab the same subtraction uses horizontal displacement and the number of rows it visits, counting all vertices. Define
$$
 \begin{gathered}
 a_m(d)=-\mathbb E R_0^m(d),\quad e_m=\min_{d\ge0}a_m(d),\quad
 j_m=\min\{d:a_m(d)=e_m\},\\
 D_m=\mathbb E|U_0^m|,\quad A_m=e_m+D_m,\qquad
 w_m(V)=\#\{d\ge0:a_m(d)\le2V\}\quad(V\ge A_m),\quad w_m=w_m(A_m).
 \end{gathered}
$$
The arguments $d$ of $a_m$ are integers. This is the convention of [15](../15-all-lengths/proof.md).

**Proposition 1. Author claim.** Uniformly for $a\in I$, $m\ge1$, $1\le h\le m$, $V\ge A_m$, with $W=w_m(V)$, the following estimates hold.
$$
 \begin{gathered}
 1/4\le D_m\le A_m\le C\sqrt{m\log(2m)},\qquad
 A_h\le C A_m,\quad c A_m\le w_m\le C m,\quad D_m^2 w_m\ge c m,\\
 c m\ell(V/m)\le W\le C m\ell(V/m),\qquad
 |j_m-\rho m|\le C w_m .
 \end{gathered}\tag{TU1}
$$
For any interval of at most $W$ starting columns in row zero and $z\ge0$,
$$
 \mathbb P\left\{\sup_{i,P}
  \left(\frac{R(P)}V+c\max_{(x,r)\in P}\frac{|x-i-\rho r|}W\right)>z\right\}
 \le C e^{-c z}.
\tag{TU2}
$$
Here $P$ starts in column $i$ of the interval and lies in rows $0,\ldots,2m-1$. The bound holds also with $j_m/m$ in place of $\rho$.

The argument uses the extension of [17, (BX3)](../17-variance-power/boxes.md) in [the all-height note](../../checks/r19/allscales.md), and the exponential sum over paths in [the width comparison](../../checks/r19/shape-width.md). We give the details, including the changes needed for general slopes. The comparison at parameter $V$ larger than $A_m$ will be used even when no *lower* bound on $A_m$ at a new slope is available.

## Proof

**Step 1. Bounds not using a curvature hypothesis.** The linear penalty $\psi_a(x)\ge c x$ for $x\ge C$ is uniform on $I$. We have
$$
 a_m(d)\ge m\psi_a(d/m),\qquad \mathbb E U_0^m\le0 .
\tag{TU3}
$$
The first follows from $\mathbb E L\le g$ by including the vertical step onto row $m$. Exceeding the score of the vertical path at displacement $d\ge C'm$ costs probability $C e^{-c d}$ by the same inequality and [01, (M3)](../01-moments/proof.md). This gives attainment and integrability. To see the second bound, concatenate independent optimal slab choices from the successive entrance points. By the law of large numbers and (M3) with a union bound over linearly many columns, the long-run reward per slab cannot exceed zero.

Apply [15, Steps 1–2](../15-all-lengths/proof.md) as follows. The fixed column $\lfloor\rho(m-1)\rfloor$ has absolute first moment of the reward at most $C\sqrt{m\log(2m)}$ by (M3) and the bounded slopes of $G$ on a compact neighborhood of all contact ratios. This bounds $e_m,D_m$, using $D_m\le2\mathbb E(U_0^m)^-$. We obtain $j_m\le C m$ and $w_m\le C m$ from the linear penalty. These replace the uses of the quadratic penalty. Convexity of $a_m$ by crossing and the lower bound $w_m(V)\ge cV$ by extension both hold. The log-concavity argument of (AT5) and (AT28) applies unchanged. In particular, for $X=U_0^m$ or $R_0^m(d)$, $u\ge0$,
$$
 \begin{split}
 &\mathbb E|X|\ge1/4,\qquad
 \mathbb P(X<-u\,\mathbb E|X|)\le C e^{-cu},\\
 &\mathbb P(R_0^m(d)\ge-H)\ge p>0,\quad H\ge0
 \quad\Longrightarrow\quad a_m(d)\le C(H/p+D_m/p^2).
 \end{split}\tag{TU4}
$$
Also $\mathbb P(U_0^m\le-cD_m)\ge c$. The crossing (AT3) gives
$$
 \mathbb P(\exists d:\ |d-j_m|\ge L W,\ R_0^m(d)\ge-z V)\le C(z/L+L^{-1/2}),\qquad z,L\ge1 .
\tag{TU5}
$$
Indeed at the first column tested on either side convexity gives cost at least $L V$ and the crossing comparison with displacement $j_m$ costs at most $2V$ in first norm. Thus the calculation with (AT28) gives (TU5). The terminal test (AT29) uses the uniform density and translation along each row. Applying it with (TU5) at $V=A_m$ gives $D_m^2 w_m\ge c m$ exactly as there.

The concatenation and splitting arguments of (AT6) give
$$
 A_{k m}\le2 k A_m,\qquad
 w_{2m}(V')\le C_L w_m(V)\quad(A_{2m}\le V'\le L V).
 \tag{TU6}
$$
In fact a path to a column of cost $\le2V'$ has reward $\ge-16 V'$ with probability at least $3/4$, since the positive part has first moment at most $D_{2m}$. Both halves are bounded above by ordinary maxima from the two ends, reversing the second slab. With probability at least $1/2$ both half rewards are then above $-C_L V$. By (TU5) both displacements lie within $C'_L W$ of $j_m$ with positive probability, proving the width bound. The proof of (AT7) by splitting a path to the minimizing displacement at $M$ gives $D_s\le C A_M$ for every $s\le M$. Indeed if $s<M$, on an event of fixed positive probability the first ordinary maximum is at most $-cD_s$ and the independent reversed one nonpositive by (TU4). This forces the same negative bound on the whole reward, whose negative part has expectation at most $e_M+D_M$. In particular
$$
 \sup_{1\le s\le4m} D_s\le C A_m.
 \tag{TU7}
$$

**Step 2. Connections at all smaller heights.** Fix $m$, put $A=A_m,w=w_m$, and let $z_s$ be an integer median of the optimizing displacement at height $s$ from zero. Use $z_0=0$. For every $L\ge1$, $\epsilon>0$, there is $C(L,\epsilon)$ such that for $1\le r\le m$, $c_r=j_m-z_{m-r}$,
$$
 \mathbb P\{\exists y\ge0:\ |y-c_r|>C(L,\epsilon)w,\ R_0^r(y)\ge -L A\}\le\epsilon .
\tag{TU8}
$$
For $r=m$ use (TU5). Otherwise select a qualifying $y$ on the right on the event of existence, using only rows below $r$. Append the optimal free-end path through $m-r$ more rows. Conditional on the first slab, with probability at least $1/4$ this path displaces at least $z_{m-r}$ at reward at least $-C A$, by (TU7). Then (TU5) bounds the original probability on the right by $\epsilon/2$ for sufficiently large $C(L,\epsilon)$. For the left use displacement at most $z_{m-r}$.

Put $k_r=z_r$ for $1\le r<m$, $k_m=j_m$. We claim
$$
 |k_r-c_r|\le C w,\qquad a_r(k_r)\le C A\qquad(1\le r\le m).
\tag{TU9}
$$
Consider $r<m$. Take $L$ large using (TU7) and $\epsilon=1/16$ in (TU8). With probability at least $7/8$ the maximum is attained within $C_1 w$ of $c_r$ with score at least $-LA$. The median is in that interval. Each half of the interval cut at the median, including the median in both, offers a path of this score with probability at least $1/4$.

Use the right half directly and rotate the left event by a half turn about the midpoint of the origin and $(k_r,r-1)$. Reversal keeps all counted vertices. Harris's inequality gives probability at least $1/16$ that both increasing events hold. The paths start in order and end in reverse order, so exchanging tails gives
$$
 R_0^r(k_r)+\max_{0\le i\le 2C_1 w} U_i^r\ge-2 L A .
\tag{TU10}
$$
Partition the starting range into a bounded number of intervals of $w$ or fewer columns. For one interval choose a deterministic point $m$ rows below from which every column of this interval is reachable at mean cost $\le2A$. Attach an independent slab from this point to the maximizing start in that interval. Given the original slab this connection has expected negative part $\le3A$. Thus the probability that the maximum in the interval exceeds $(6+T)A$ is at most $2 D_{m+r}/(TA)$. Choose a fixed $T$ so that the total of these bounds is at most $1/32$, by (TU7). Use (TU4) for $R_0^r(k_r)$ at probability $1/32$ to prove (TU9). This gives $A_r\le C A_m$.

For $r+s\le m$, concatenating $k_r,k_s$ gives a fixed displacement of mean cost $\le C A$ and hence expected negative part $\le C' A$ by (TU7). By (TU8) at $\epsilon=1/4$ and sufficiently large $L$ it lies within $C w$ of $c_{r+s}$. Set $k_0=0$. Thus
$$
 |k_r+k_s-k_{r+s}|\le C w\qquad(0\le r,s,\ r+s\le m).
$$
For $v=j_m/m$ put $p_r=k_r-rv$. Then $p_0=p_m=0$. If $0\le r,s<m$ and $r+s\ge m$, use the preceding inequality on $(r+s-m,m-s)$ and $(m-s,s)$ to obtain
$|p_r+p_s-p_{r+s-m}|\le2Cw$. Average $p_r+p_s-p_{(r+s)\bmod m}$ over $s$ to bound $|p_r|$ by $2C w$. For $m<r\le2m$ take $k_r=j_m+k_{r-m}$. By (TU7), (TU9) and concatenation we have
$$
 |k_r-rv|\le Cw,\qquad \mathbb E|R_0^r(k_r)|\le C A\quad(1\le r\le2m).
\tag{TU11}
$$

**Step 3. Application of the path estimates.** Here are the precise changes to [17, proof of (BX2)–(BX3)](../17-variance-power/boxes.md). Use $V,W$ in place of $A,w$ there, at an arbitrary integer $m$. Replace the beginning of Step 1 through (BX6) by (TU11), valid also with $W,V$ as upper bounds on the right. The two connections from and to the outer rows in that proof use $K$ slabs of height $m$ with displacements of cost at most $2V+a$ and one remaining height $\le2m$ using $k_r$. Their expected negative parts are thus bounded by $C V$ without a geometric series. For $M=(2K+2)m$ with $2K+2$ a fixed power of two, (BX7) at $V'=C_2 V$ follows from (TU6) and concatenating the interval defining $W$. That interval of sums contains $(2K+2)j_m$ and has length in integers at least $W$.

Steps 2–5 there now apply with these connections. More explicitly the disjoint occurrence argument uses independent uniform weights, the split inequality (BX8) uses the bounded plane coefficients, and the estimate at a single quantile uses [17, (ST1)](../17-variance-power/stopping.md). The stopped test in that proof uses (TU3) at each height and the consecutive cheap interval extended by one column at cost $\le2V+a$, with $V\ge1/4$. All constants are therefore uniform. The transverse traversal proof (BX9) uses (TU5) at $M,V'$ and (BX7). The final exponential sum over disjoint traversals uses $v\le C$ and the same lower bound on $V$. This gives (TU2) with $v$ as slope, since the initial interval can be centered at a common column at distance at most $W$ from each start.

**Step 4. Width determined by the shape.** Use slabs of height $m$ and cells
$$
 I_{r,l}=[r j_m+l W,r j_m+(l+1)W)\cap\mathbb Z
$$
on rows $r m$. Let $Y^{(r)}_{l,k}$ be the maximum reward divided by $V$ of paths through slab $r$ from cell $l$ to cell $k$ at the next row of the partition. Use $-\infty$ for empty families. The arrays are independent over $r$. By (TU2) at slope $v$, with some $\theta,\delta>0$,
$$
 \mathbb E e^{2\theta Y^{(r)}_{l,k}}\le C e^{-2\delta|k-l|}.
\tag{TU12}
$$
In fact the terminal transverse distance relative to the start is at least $(|k-l|-1)W-v$ at the last counted vertex.
Sum over all cell sequences starting in cell 0 for $q$ slabs, bounding the exponential of a maximum by the sum of exponentials. The expected sum with parameter $2\theta$ and extra weight $e^{\delta\sum |l_{i+1}-l_i|}$ is at most $C_1^q$ by (TU12). For $y=\lfloor q m x\rfloor$, $x\ge0$, with final cell $l_q$ this gives
$$
 2\theta\,\mathbb E R_0^{q m}(y)/V+\delta |l_q|\le q\log C_1
$$
by Jensen. Divide by $q$ and let $q\to\infty$. The expected reward divided by $q$ tends to $-m\psi_a(x)$ by (M3) and continuity of the shape, also at $x=0$. Hence
$$
 |m x-j_m|\le C W\{1+m\psi_a(x)/V\}\qquad(x\ge0).
\tag{TU13}
$$
This gives $m\ell(V/m)\le C W$ and, at $V=A_m$, $|j_m-\rho m|\le Cw_m$. The latter allows the change of slope in (TU2). Conversely by (TU3), $W\le1+m\ell(2V/m)\le1+2m\ell(V/m)$, using convexity about $\rho$. The additive one is absorbed since $m\ell(V/m)\ge V/a$ by monotonicity of $G$, and $V\ge1/4$. This completes the proof of Proposition 1.
