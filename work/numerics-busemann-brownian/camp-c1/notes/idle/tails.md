# Stationary upper tails from groups of short slabs

Take the iid uniform law on $[0,1]$. Use the ordinary estimates [19, (TU1), (TU2), (TU4), (TU6)](../../results/19-tilts/basic.md) and the comparison in [20, (PF8)](../../results/20-profile/proof.md). The supporting coefficients are a horizontal mean $a>1/2$ and a vertical mean $\mathfrak b(a)=\sup_{x\ge0}\{g(x,1)-ax\}$. Fix compact intervals $I\subset\operatorname{int}J\subset J\subset(1/2,\infty)$. Write $B_a$ for the point-to-point limit at a contact of this plane and
$$
 S(x,k)=B_a((x,0),(x+k,0))-ak
 \qquad(x\in\mathbb Z,\ k\ge0).
$$
For a comparison mean $b\in J$ write $R_i^m(y;b)$ for the maximum score from $(i,0)$ to first entrance at $(y,m)$ with $b(y-i)+m\mathfrak b(b)$ subtracted and the final site omitted. We use the cost scale $A_m(b)$ and width $w_m(b)$ of 19.

**Theorem 29. Author proof pending checks.** Suppose for some $0<\beta<1$ and finite $L$ that
$$
 A_m(b)\le L w_m(b)^\beta\qquad(m\ge1,\ b\in J).
 \tag{IST1}
$$
For $a\in I$, integers $n\ge1$ and real $u\ge1$ there are $c,C>0$ depending only on $I,J,\beta,L$ and the fixed law such that
$$
 \mathbb P\left\{\max_{0\le k\le n}|S(0,k)|>u n^\beta\right\}
 \le C\exp\left[-c\min\left(u^{1/(1-\beta)},u n^\beta\right)\right].
 \tag{IST2}
$$
In particular the stationary increments have an exponential moment uniformly on $I$ by [19, (TU21)](../../results/19-tilts/proof.md), which gives (IST1) with some exponent below one. Uniform first absolute moments at scale $\sqrt n$ on $J$ imply (IST1) with $\beta=1/2$ by [20, (PF4), (PF14)](../../results/20-profile/proof.md). In this case (IST2) gives Gaussian tails up to linear deviations. The implication for $\beta=1/2$ needs information near the mean, not just the first moment bound at that mean.

The transfer from one interval to a longer one is the argument of [the moments helper, Theorem 26](../moments/linear.md) and [20, Steps 2–3](../../results/20-profile/proof.md). In place of one comparison at width $r$, we use $q$ slabs at width $r/q$. The two reference paths concatenate deterministically. The free maximum is controlled by counting sequences of cells as in [17, (ET3)–(ET5)](../../results/17-variance-power/tests.md).

![Short slabs at a comparison mean](tails.svg)

## Proof

**Step 1. A comparison with high probability.** Use positive integers $r,q$ with $q\le r$ and fixed $b\in J$. For any fixed $D>0$ there are a height $H$, two deterministic displacements $d_-<d_+$ separated by at least $8r$, and a tolerance
$$
 z=C_D q^{1-\beta}r^\beta
$$
such that, for any interval $V$ of at most $2r+1$ consecutive starting columns and a fixed anchor $i_*$, except with probability $C e^{-Dq}$ one has
$$
 \sup_{i\in V,\ y\ge i}R_i^H(y;b)\le z,\qquad
 R_{i_*}^H(i_*+d_\pm;b)\ge-z.
 \tag{IST3}
$$
The constants are uniform over $b,r,q,V,i_*$.

Choose the first dyadic $m$ with $w=w_m(b)\ge16r/q$. By (TU1),(TU6), $w$ tends to infinity with the height and $w\le C r/q$ at this choice, including $m=1$. Put $A=A_m(b)$ and $H=qm$. The one-slab displacements of mean cost at most $2A$ form an interval of $w$ consecutive integers. Write $l_-,l_+$ for its endpoints and put $d_\pm=q l_\pm$. Their separation is $q(w-1)\ge8r$. Concatenate $q$ fixed displacements, all equal to $l_-$ or all to $l_+$. The corresponding slab scores for a fixed choice are independent. Their first absolute moments are at most $4A$ since the positive part is bounded by the positive part of the ordinary free maximum. By (TU4) the negative parts divided by $A$ have uniformly bounded exponential moments at some fixed parameter. Chernoff's inequality gives the two lower bounds with tolerance $C_D q A$.

For the upper bound choose any contact ratio $\rho$ at $b$. In the column coordinates at entrance to slab $j$, use cell index
$$
 k_j(x)=\left\lfloor (x-jm\rho)/w\right\rfloor,\qquad 0\le j\le q.
$$
At most $C q$ starting cells meet $V$. For each $j<q$ and cell index $p$ put
$$
 Y_{j,p}=\sup_{x,y:\ k_j(x)=p,\ y\ge x}
 \left\{R_x^m(y;b)/A+c_0|k_{j+1}(y)-p|\right\},
$$
where the score uses slab $j$. For $c_0>0$ small, (TU2) gives $\mathbb E e^{c_1 Y_{j,p}}\le C_1$ with fixed $c_1,C_1>0$. Indeed the displacement of the entrance at the next row differs by at most $\rho$ from that at the final included vertex, and the cell index difference is at most one plus normalized displacement. The ratio $\rho$ is uniformly bounded. For any deterministic sequence of cell indices these variables are independent from slab to slab. A path with indices $p_0,\ldots,p_q$ has total score divided by $A$ at most
$$
 \sum_{j=0}^{q-1} (Y_{j,p_j}-c_0 |p_{j+1}-p_j|).
$$
The union bound after exponential Markov gives, for exceeding $Kq$,
$$
 C q\,e^{-c_1 K q}\left(C_1\sum_{h\in\mathbb Z}
          e^{-c_0c_1|h|}\right)^q .
$$
Choose $K$ large in terms of $D$. Since $qA\le C L q^{1-\beta}r^\beta$ by (IST1), both parts give (IST3).

**Step 2. Testing a whole class of lengths.** Fix $n\ge1$ and an integer $Q$ with $1\le Q\le c_2 n$ for a sufficiently small constant $c_2>0$. Put
$$
 r_j=2^j n,\qquad q_j=Q+j,\qquad
 z_j=C_D q_j^{1-\beta}r_j^\beta,\qquad
 t_j= Q^{1-\beta}n^{\beta-1}+\sum_{i\ge j}4z_i/r_i,\qquad j\ge0.
$$
Here $D$ is a large fixed constant, say $D=10$. We have $q_j\le r_j$, $t_j-t_{j+1}=4 z_j/r_j$ and $t_0\le C Q^{1-\beta}n^{\beta-1}$. Decrease $c_2$ so that $a\pm t_j\in J$ for all $j$. Class zero tests $1\le k\le n$. A class $j\ge1$ tests $r_j\le k<2r_j$. The unused lengths between $n$ and $2n$ are never reached by the iteration.

For a sign $\sigma=\pm1$ at class $j$ use (IST3) with $b=a+\sigma t_{j+1}$, $q_j,r_j,z_j$. A positive excess $\sigma=1$ has fixed right endpoint $x+k$ and moving start $x$. A negative one $\sigma=-1$ has fixed left endpoint $x$ and moving right endpoint $x+k$. Translate the slab in (IST3) to start at the current row. The fixed endpoint is the anchor and the moving one runs in the specified interval $V$. Write
$$
 P(y)=B_a((y,H),(0,H))+b y,\qquad
 F_i=\max_{y\ge i}\{R_i^H(y;b)+P(y)\}.
$$
Recovery gives maximizing columns $Y_i$ and [20, (PF8)](../../results/20-profile/proof.md) gives
$$
 F_x-F_{x+k}=S(x,k)-(b-a)k .
$$
The following statements use these translated coordinates.

Suppose that $\sigma(F_x-F_{x+k})>2z_j$ and (IST3) succeeds. For $\sigma=1$ we must have $Y_x<x+k+d_-$. Otherwise, by testing this optimizer at the right start and exchanging crossing paths,
$$
 F_x-F_{x+k}\le R_x^H(x+k+d_-;b)-R_{x+k}^H(x+k+d_-;b)\le2 z_j.
$$
Now compare to the right candidate at $x+k+d_+$ to get $P(Y_x)>P(x+k+d_+)$. This gives a positive centered increment in the upper row, greater than $t_{j+1}$ times its length, of length at least $8r_j$ with right anchor $x+k+d_+$. For $\sigma=-1$, the other optimizer must satisfy $Y_{x+k}>x+d_+$ by the reversed comparison, since $d_+\ge8r_j\ge k$. Testing the left candidate at $x+d_-$ gives $P(Y_{x+k})>P(x+d_-)$ and hence a negative centered increment in the upper row of absolute value greater than $t_{j+1}$ times its length, with left anchor $x+d_-$ and length at least $8r_j$. Both exchanges use that the difference of ordinary scores from the left and right starts is nonincreasing in the common terminal column by planarity.

In class zero an initial $\sigma S(x,k)>C_3 Q^{1-\beta}n^\beta$ ensures the needed strict excess by the bound on $t_0$ and the choice of $z_0$, with $C_3$ sufficiently large. In each later class $\sigma S(x,k)>t_j k$ suffices by the difference of thresholds. Therefore each successful test produces a new excess in some strictly later class, since the thresholds are nonincreasing with $j$.


**Step 3. Iteration.** For each sign begin at a fixed deterministic anchor in class zero. The anchor and row in a later class $j$ are determined by the subset of preceding classes used, since every update translates the anchor by a deterministic vector. The probability of any failure among these tests is therefore at most
$$
 C\sum_{j\ge0}2^j e^{-D(Q+j)}\le C e^{-c Q}.
$$
Without a failure the initial excess would lead to unboundedly many classes containing an increment with absolute centered slope at least $Q^{1-\beta}n^{\beta-1}>0$. For fixed $n,Q$ there are at most $2^j\cdot 2r_j$ tested intervals in class $j$. By [09, (L1)](../../results/09-labels/proof.md) at this fixed slope threshold, the sum over $j$ of the probabilities of any such excess in the class is finite. Thus an infinite sequence of such intervals has probability zero. This is the only use of the fixed-aperture estimate. The argument also works by (PF2)–(PF3) and arbitrarily high moments with their exponent strictly below one. We have proved in particular
$$
 \mathbb P\{|S(0,n)|>C_3 Q^{1-\beta}n^\beta\}\le C e^{-c Q},
 \qquad 1\le Q\le c_2 n .
 \tag{IST4}
$$
The sign-specific maximal estimates hold at the corresponding fixed anchors.

**Step 4. Fixed interval at all thresholds.** It follows that uniformly in $a\in I$, $n\ge1$ and $z\ge0$,
$$
 \mathbb P\{|S(0,n)|>z\}\le
    C\exp\left[-c\min\left\{(z/n^\beta)^{1/(1-\beta)},z\right\}\right].
 \tag{IST5}
$$
Indeed for $z\le C_4 n$, take $Q=\lfloor c_4(z/n^\beta)^{1/(1-\beta)}\rfloor$ with $c_4$ small enough in terms of $C_3,C_4,c_2$. If $Q<1$ enlarge the probability constant. For $z>C_4 n$ put $a_{\max}=\max I$, take $C_4\ge 8(1+a_{\max})$ and $n'=\lceil z/(4(1+a_{\max}))\rceil$. We have $n'\ge n$, and nonnegative raw increments prevent a negative excess of size $z$ and force $S(0,n')>z/2$ upon a positive one. Apply the first case at $n'$ and $z/2$, since $z/2\le C_4 n'$ and $n'\asymp z$.

**Step 5. Maximal bound.** Put $z=u n^\beta$, $u\ge1$, and enlarge $n$ to the next power of two $N<2n$ or keep $N=n$ if it is dyadic. If $z\ge4(1+a_{\max})N$, then by nonnegative raw increments any prefix excess gives $S(0,N)>z/2$. This gives the desired bound by (IST5). Bounded $z$ is absorbed into the constants. Otherwise take the least $j_*$ with $N2^{-j_*}\le z/(4(1+a_{\max}))$, for $z\ge4(1+a_{\max})$. Each prefix sum is bounded in absolute value by the largest absolute prefix sum on this grid plus $z/4$, by comparison to its two neighboring grid points using nonnegative raw increments.

Choose $0<\alpha<\beta$. If every dyadic block of length $N2^{-j}$ at each $0\le j\le j_*$ has centered sum of absolute value at most $c_\alpha z 2^{-\alpha j}$, then every grid prefix sum has absolute value at most $z/2$ by binary expansion, taking $c_\alpha$ small. The lengths tested are all at least $z/(8(1+a_{\max}))$, so (IST5) bounds the exceptional probability by
$$
 C\sum_{j\ge0}2^j\exp\left[-c u^{1/(1-\beta)}
                         2^{j(\beta-\alpha)/(1-\beta)}\right]
 \le C'\exp\left[-c' u^{1/(1-\beta)}\right].
$$
This finishes (IST2).

## Scope

Under (IST1) at $\beta=1/2$ on a neighborhood, every subsequential limit of the spatial profiles at Brownian normalization therefore has Gaussian upper bounds on both tails of its supremum on compact intervals. This does not say those limits are Gaussian or determine the variance. The power $\beta<1$ from (TU21) alone gives (IST2) at that exponent without the assumption on nearby first moments.

