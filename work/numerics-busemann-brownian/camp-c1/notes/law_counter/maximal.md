# A one-sided maximal inequality from variance bounds on a label interval

Use the Pareto setting of [Lemma 12](slopeslab.md), allowing any fixed $\nu$ in $(5,6)$ in place of $21/4$. The lemma and its proof still apply. Indeed choose the raw moment order $p_0=(5+\nu)/2>5$ in Theorem 1. The exponent $p_0-2-1/8>23/8$ in the two entrance tails of Step 1 of Lemma 12 is greater than one, as needed for the dyadic sum with exponent $(1-(p_0-2-1/8))/2<0$, and is smaller than $\nu-1$. The score of Step 4 retains the same formula. All unit increments have uniformly bounded fourth moments by Theorem 1 on the compact label intervals used below.

For an integer $j$ of either sign let
$$
S_j^b=B^b(0,je_1)-bj,\qquad M_N^b=\max_{|j|\le N}(-S_j^b).
$$
Thus $M_N^b$ includes the large positive sums ending at 0 from its left as well as large negative sums starting at 0 to its right.

**Theorem 14. Proved, author claim pending review.** Suppose $1/2<\beta<1$ and for a compact interval $J$ of horizontal mean labels with nonempty interior we have
$$
v_b(n)\le C_0 n^\beta\qquad(b\in J,\ n\ge1).
\tag{LC63}
$$
For every $h$ with $\beta/2<h<1/2$ there is $p\in(1,2]$ with $p(1-h)>1$ such that, on each compact interval $J'$ in the interior of $J$,
$$
\|M_N^b\|_p\le C N^h\qquad(b\in J',\ N\ge1).
\tag{LC64}
$$
The constant may depend on the intervals, $\beta,h,p,C_0$ and the law.

This proof uses the conditioning and crossing argument in [04, Steps 3 through 7](../../results/04-spread/proof.md). A choice of two nearby labels produces a whole interval of ordinary passage estimates through the crossing from the final end of the slab in [Theorem 13, Step 2](pareto.md). The height can then be chosen separately for each maximal amplitude.

## Step 1. Initial exponent, proved

Call $(h,p)$ admissible if (LC64) holds as stated, with $\beta/2<h<1/2$ and $p(1-h)>1$. First
$$
h_0=\tfrac12-\tfrac18(1-\beta),\qquad p=2
$$
are admissible. For positive indices split the interval of length $N$ into blocks of length $l$ a dyadic rounding of $N^{1/4}$. For the maximum of sums through the last completed block, use a binary decomposition on this grid. At each dyadic length $d\ge l$ the $L^2$ norm of the largest absolute sum among the $O(N/d)$ aligned blocks is at most $C\sqrt N\,d^{(\beta-1)/2}$ by (LC63). This sums to at most $C N^{h_0}$. For the remainder use absolute values of all unit increments in a block. Its $L^4$ norm is at most $C l$, so the maximum of $O(N/l)$ such block costs has norm at most $C N^{1/4} l^{3/4}\le C N^{7/16}$. This is at most $C N^{h_0}$ as $\beta>1/2$. Use the same decomposition reading to the left.

## Step 2. Consequences of an admissible pair for a slab, proved

Assume $(h,p)$ admissible. Use all quantities $K_b,J_b,R_b,F_b,H_b,Y_b,Z_b,D_b$ and $A_\pm$ from Lemma 12 for a height $T$. All labels in this step are on a fixed compact interval in the interior of $J$. Take $\delta>0$ with $b-\delta,b+\delta$ there and let $w\ge \rho_{b-\delta}-\rho_{b+\delta}$. Define
$$
W=1+wT+D_b/\delta,\qquad L_T=\log(2T).
$$
Then
$$
Y_b\le C W,\quad Z_b\le C W^h,\quad D_b\le C L_T W^h,\qquad
W\le C\left\{1+wT+(L_T/\delta)^{1/(1-h)}\right\}.
\tag{LC65}
$$
The first bound follows from the tilted comparison before (LC45). For the second, hold the entire centered horizontal profile $F_b$ at row $T$ fixed, writing $\mathbb P_s,\mathbb E_s$ for conditional probability and expectation. For any $l\ge1$, put $q_l=\mathbb P_s(|K_b-\rho_b T|\ge l)$. The pointwise comparison from Step 3 of Lemma 12 gives
$$
\delta l q_l\le\mathbb E_s\max(A_+,A_-)-\mathbb E_s R_b(K_b).
$$
The $A_\pm$ depend only on the slab and have first absolute moments bounded by $C(\delta w T+D_b)$ there. The expectation of the absolute value of the last conditional expectation is at most $D_b$. Hence $\mathbb E q_l\le C W/l$. For $p'=p/(p-1)$ this gives $\|q_l\|_{p'}\le C (W/l)^{1/p'}$.

We have $\mathbb E F_b(K_b)\le0$, by $\mathbb E R_b(K_b)=\mathbb E F_b(K_b)$ and $\mathbb E U_b\le0$ in Lemma 12. Thus $Z_b\le 2\mathbb E(-F_b(K_b))^+$. The cost at distances at most $W$ from $\rho_b T$ is bounded by $C W^h$ using (LC64) about the anchor $k_0=\lfloor\rho_b T\rfloor$. On an annulus $l\le|K_b-\rho_b T|<2l$ with $l=2^j W$, $j\ge0$, condition on the profile. The maximal deviation there is bounded by the translated maximum in (LC64) with radius $\lceil2l+1\rceil$. Hölder's inequality against $q_l$ gives cost at most $C l^h(W/l)^{1/p'}$. The sum converges since $h<1/p'$. In fact this proof of the second bound only needs the unconditional first moment of $K_b$ once the maximal norm has order above $1/(1-h)$.

The quantile comparison in Lemma 12, Step 2 gives
$$
p_1\{w_U(3p_1/4)-w_U(p_1)\}\le C(Z_b+\sqrt{p_1 v_b(d)}),
\quad d=\lceil32Y_b/p_1\rceil,
$$
where $w_U$ denotes the quantile width of $U_b$. For $0<p_1\le1/2$ the variance term is at most $C Y_b^{\beta/2}$ by (LC63). The same sum down to $T^{-4}/2$ therefore gives $D_b\le C L_T(1+Z_b+Y_b^{\beta/2})\le C L_T W^h$. For the last bound in (LC65), use the definition of $W$. Either $W\le2(1+wT)$ or $W/2\le C L_T W^h/\delta$, which proves it.

## Step 3. Local choice of labels, proved

Fix a compact $J'$ in the interior of $J$ and a slightly larger compact interval $J''$ still in that interior. Suppose $0<d<1$ and $\tau$ satisfy
$$
dh<\tau<d,\qquad \beta/2<\tau<h.
$$
For large $N$ put $n=\lfloor N^d\rfloor$, and consider $N^\tau\le u\le n$. Take
$$
\delta=\frac{u}{n\log^2 N}.
$$
For every $b\in J'$ we can choose an integer $j\in[1,C\log N]$ so that on putting
$$
w=\rho_{b-j\delta}-\rho_{b+j\delta}
$$
we have
$$
\delta^3\le w,\qquad
\rho_{b-(j+3)\delta}-\rho_{b+(j+3)\delta}\le 2w. \tag{LC66}
$$
Indeed the first bound holds at $j=1$ by (LC46), and failure of the second at $j=1,4,7,\ldots$ would double the width more than $C_1\log N$ times, impossible for sufficiently large $C_1$ since $\delta\ge N^{-1}/\log^2 N$ and the total width on $J''$ is bounded. All the tested labels stay in $J''$ because $\delta\log N\to0$ uniformly in $u$.

Take $T=\lceil n/w\rceil$. Then $n\le wT\le 2n$ for large $N$, and $L_T\le C\log N$. For every label $b'$ among $b+i\delta$ with integer $|i|\le j+2$, apply (LC65) using the common width $2w$. Since
$$
L_T/\delta\le C n\log^3 N/u=o(n^{1-h})
$$
by $\tau>dh$, the estimates give uniformly
$$
Y_{b'}\le Cn,\qquad D_{b'}\le C n^h\log N=o(\delta n)=o(u).
\tag{LC67}
$$
In particular (LC45) shows for any two such labels $b'<b''$ that the probability of $K_{b'}<\rho_{b''}T-n/12$ or $K_{b''}>\rho_{b'}T+n/12$ is $o(1)$. This applies also at the reflected orientation. All the estimates are uniform in the labels, $b,u$ as above. The arguments need no simultaneous probability event over all real labels.

## Step 4. An interval of ordinary rewards, proved

With the same choices form the integer interval
$$
\mathcal I=\left[\rho_{b+j\delta} T+wT/3,\ \rho_{b-j\delta} T-wT/3\right]\cap\mathbb Z.
$$
Its length is at least $c n$ and its points are all within $2n$ of $\rho_b T$. For each $y\in\mathcal I$ we have, for all large $N$,
$$
\mathbb P(R_b(y)\ge-u/4)\ge 3/4. \tag{LC68}
$$
Here a separate event for each $y$ suffices.

Let $b_L=b-(j+1)\delta$, $b_R=b+(j+1)\delta$. From zero take the $b_L$ recovering path, and call its entrance column $z=K_{b_L}$. By (LC67), (LC45) and comparison with the labels $b-j\delta,b-(j+2)\delta$, except on probability $o(1)$,
$$
\rho_{b-j\delta}T-n/12\le z\le \rho_{b-(j+2)\delta}T+n/12,\qquad
R_{b_L}(z)\ge -u/16 .
$$
Consequently $y\le z\le y+6n$. The change from $R_{b_L}(z)$ to $R_b(z)$ costs at most $C(j+1)\delta n=o(u)$ by (LC42) and the displacement bounds. Take the backward $b_R$ path from $(y,T-1)$. At height zero its column is at least $y-\rho_{b+j\delta}(T-1)-n/12>0$ except on probability $o(1)$ by the same comparisons at height $T-1$. The estimates (LC67) hold at $T-1$ as well since $w(T-1)$ and $n$ are comparable.

The two paths cross by the order of their endpoints, because the first path visits $(z,T-1)$ immediately before its first entrance on row $T$. As in (LC58), maximality from zero and backward recovery imply
$$
R_b(z)-R_b(y)\le
\bar B^{b_R}((z,T-1),(y,T-1))-b(z-y).
$$
The centered backward term at any $z$ in $[y,y+6n]$ is bounded above by the maximum $M_{6n}^{b_R}$ translated and reflected, since the first argument in reflected coordinates is to the left of the second argument. Thus it costs at most $u/16$ with probability tending to one by (LC64), with no independence of $z$ required. Its deterministic mean correction is at most $6n(b_R-b)=o(u)$. Combining the estimates yields (LC68). The occurrence in (LC68) itself is determined only by weights of the slab below row $T$.

## Step 5. Conditional comparison with a fixed start, proved

Write $k_0=\lfloor\rho_b T\rfloor$, $x_*=-k_0$, and
$$
\begin{aligned}
F^*(y)&=B^b((0,T),(y,T))-b y,\\
V_x&=B^b((x,0),(0,T))+b x-c(b)T\\
   &=\max_{k\ge0}\{R_{b,x}(k)-F^*(x+k)\},
\end{aligned}
$$
where $R_{b,x}$ translates the ordinary slab reward to start $x$. Conditional on $F^*$ use $\mathbb P_s$ for probability over the slab. The profile relative to 0 and the one relative to $k_0$ determine each other by subtraction.

We claim
$$
\mathbb P\{\mathbb P_s(V_{x_*}>u/2)>1/4\}
\le C \left(\frac{n^h\log^2N}{u}\right)^p .
\tag{LC69}
$$
For $l=2^i n$, $i\ge0$, require
$$
\max_{|y|\le2l}(-F^*(y))\le\delta l/8.
$$
The probability that some requirement fails is at most the right-hand side of (LC69) by (LC64) and geometric summation. For the slab translated to $x_*$ the two ordinary maxima $U_{b-\delta},U_{b+\delta}$ are both at most $u/8$ except on probability $o(1)$ by (LC67), independently of $F^*$. On that event, using the one of these labels favorable to each sign, (LC42) and (LC66) imply
$$
R_{b,x_*}(k)\le u/8-\delta|k-k_0|+C\delta n
\qquad(k\ge0).
$$
Indeed for large $k$ use $b-\delta$, for small $k$ use $b+\delta$, and both line crossings are within $C n$ of $k_0$. The profile requirements give $-F^*(k-k_0)\le \delta(n+|k-k_0|)/8$. Since $\delta n=o(u)$, this implies $V_{x_*}\le u/2$ for all large $N$. This proves (LC69).

On the event $\max_{|y|\le N}(-F^*(y))\ge u$, take the least such $y$ with $-F^*(y)\ge u$. For each $x\in y-\mathcal I$, the candidate $k=y-x$ gives $\mathbb P_s(V_x\ge 3u/4)\ge3/4$ by (LC68) and independence of the slab. Outside the exceptional profiles of (LC69) this implies $\mathbb P_s(V_x-V_{x_*}\ge u/4)\ge1/2$ for each of these at least $c n$ starts. They all satisfy $|x-x_*|\le 2N$ for large $N$ since $n=o(N)$. Unconditionally
$$
\sum_{|x-x_*|\le2N}\mathbb E (V_x-V_{x_*})^2
=\sum_{|i|\le2N} v_b(|i|)\le C N^{1+\beta}
$$
by additivity, with $v_b(0)=0$. Thus
$$
\mathbb P(M_N^b\ge u)\le C\left(
\frac{N^{1+\beta}}{n u^2}+
\frac{n^{hp}\log^{2p}N}{u^p}
\right)
\quad(N^\tau\le u\le n). \tag{LC70}
$$

## Step 6. Lowering the exponent, proved

Given an admissible $(h,p)$, choose $\tau,p_1,d$ with
$$
\begin{aligned}
&\beta/2<\tau<h,\qquad 1<p_1<p,\qquad p_1(1-\tau)>1,\\
&dh<\tau<d<1,\qquad d>1+\beta-2\tau,\qquad
ph-d(p-p_1)<p_1\tau.
\end{aligned}
\tag{LC71}
$$
Then $(\tau,p_1)$ is admissible. To see this integrate the tail of $M_N^b$ against $p_1 u^{p_1-1}\,du$. Below $N^\tau$ use the bound one. In (LC70) the first term costs at most $C N^{1+\beta-d+\tau(p_1-2)}\le C N^{\tau p_1}$ since $p_1<2$. The second costs at most $C N^{dhp+\tau(p_1-p)}\log^{2p}N\le C N^{\tau p_1}$ since $dh<\tau$. The remaining integral above $n$ is at most $C n^{p_1-p}\mathbb E(M_N^b)^p\le C N^{ph-d(p-p_1)}$ by the preceding admissible bound. This is sufficient by the last inequality of (LC71).

For clarity the steps in (LC71) can approach $\beta/2$ arbitrarily closely. Fix $h_*\in(\beta/2,h_0)$. On $[h_*,h_0]$ put $p(x)=(1+\lambda x)/(1-x)$ for $\lambda>0$ small enough that $p(h_0)\le2$. The pair $(h_0,p(h_0))$ is admissible by Step 1. Subdivide $[h_*,h_0]$ into sufficiently small equal lengths $\Delta$. For a downward step from $h$ to $\tau=h-\Delta$, put $p=p(h)$, $p_1=p(\tau)$ and $d=1-2\Delta/h$. Then $dh=h-2\Delta<\tau$ and the requirements $\tau<d$ and $d>1+\beta-2\tau$ hold uniformly by $h_*>\beta/2$. The last inequality of (LC71) is equivalent to
$$
p(1-h)-p_1(1-\tau)>(1-d)(p-p_1).
$$
Its left-hand side is $\lambda\Delta$ and the right-hand side is $O(\Delta^2)$ uniformly on the compact interval. All requirements follow. A finite iteration proves admissibility at $h_*$. At $h\ge h_0$ below $1/2$ Step 1 already gives the result with $p=2$. This proves Theorem 14.
