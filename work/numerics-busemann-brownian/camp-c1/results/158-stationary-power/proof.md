# A stationary spatial bound in a moment above two

Assume i.i.d. real vertex weights with $\mathbb E|\omega|^r<\infty$ for $r>5$ and mass below $p_c$ at the upper endpoint. Work uniformly on compact intervals of labels $d$, also for the sufficiently high integer two-sided truncations of [115](../115-tail/proof.md). Let $H_i(t)$ be the stationary heights of [117](../117-limits/proof.md) in the arriving convention and write
$$
       Z_k=H_k(0)-H_0(0)-dk,\quad V(k)=\mathbb E Z_k^2,\qquad k\ge1 .
$$

**Theorem 1.** For every
$$
                       \beta>\frac{r}{2(r-2)}
\tag{ST1}
$$
there are $p_1>2$ and a constant $C$ such that
$$
            \|Z_k\|_{p_1}\le C k^\beta,\qquad
               V(k)\le C k^{2\beta},\qquad q_k\le C k^{2\beta-1}
                     \quad(k\ge1).
\tag{ST2}
$$
Here $q_k$ is the full stationary mass in (U2) of 117. In particular one can take $\beta<5/6$ throughout the moment range. The moment order and constants can depend on the law, compact and chosen exponent.

We use two affine inputs at slopes slightly higher than the stationary slope. A large positive stationary difference forces the maximizing origin for station $k$ past the origin for zero at the higher affine slope, unless that affine profile already has a large difference. We then use just the lower affine slope on both scores. This tests the stationary input at a separation that is large compared with $k$. The initial point of this test uses only the ordinary slab.

## 1. Parameters and a choice of slope band

It suffices to prove the result for $r/(2(r-2))<\beta<1$. Use [157](../157-affine-concentration/proof.md). Choose
$$
        1/(r-1)<\alpha<1/3,\qquad \nu>2r/(r-4),
        \qquad b_*> \max(2,1/(1-\beta)),\qquad \delta>0
$$
with
$$
       \alpha\big(1+(1-\beta)[(1+\delta)\nu+b_*\delta]\big)<2\beta-1.
\tag{ST3}
$$
Indeed at $\delta=0$ and the limiting $\alpha,\nu$ equality occurs at $\beta=r/(2(r-2))$, and increasing $\beta$ makes it strict. Choose an order $2<p\le3$ for (AC2)–(AC3) at $\alpha$, reducing $p$ toward two as needed so there are $p<p'<r-1$ and a small $\eta>0$ with
$$
                 (r-2-\eta)(1-p/p')>p(1-\beta).
\tag{ST4}
$$
At $p=2,p'=r-1,\eta=0$ the left side exceeds one while the right side is below one. Take a symmetric compact label interval containing the required slopes. We will test affine data on a fixed enlargement.

Let $v(d)$ be the contact fraction, and fix $0<s\le s_0$ for a sufficiently small $s_0$. We can choose
$$
 \begin{gathered}
       s^{1+\delta}\le h\le s/10,\qquad
        m=v(d+h)-v(d+2h)\ge c h^\nu ,\\
            v(d+h/4)-v(d+8h)\le C m .
 \end{gathered} \tag{ST5}
$$
To verify this, use $h_j=2^j s^{1+\delta/2}$ over the integers with $h_j\le1/8$. Put $m_j=v(d+h_j)-v(d+2h_j)$. By (AC1) at the central label and radius $h_j/2$ we have $m_j\ge c h_j^\nu$. Choose $j$ maximizing $m_j 2^{-A|j|}$ for a sufficiently large constant $A$. The maximum exists since $0<m_j\le1$. Comparison with $j=0$ yields
$$
                  |j|\le C+A^{-1}(1+\delta/2)\nu\log_2(1/s).
$$
Choose $A$ so the coefficient of the logarithm is below $\delta/4$. Then for small $s_0$, $h=h_j$ satisfies the stated size bounds and $j-2,\ldots,j+2$ are all allowed. Each of the corresponding masses is at most $2^{2A}m_j$, which proves (ST5). The constants need not be small.

## 2. The affine origins

Let $z$ now denote a positive threshold satisfying
$$
                k^\beta\le z\le s_0 k,\qquad s=z/k .
$$
Take $h,m$ from (ST5). For a fixed $L\ge4$, to be made large independently of the law in the truncation family, put
$$
            W=L k(s/h)^{b_*},\qquad t=\lceil W/m\rceil .
$$
Thus $W\le tm\le2W$, and by (ST3)
$$
 \begin{split}
       t&\le C L k\,s^{-[(1+\delta)\nu+b_*\delta]},\\
       k t^\alpha&\le C_L k^{2\beta},\qquad
       \frac{t^\alpha}{W h^2}\le\frac{t^\alpha}{k s^2}
                                    \le C_L(k^\beta/z)^2 .
 \end{split}\tag{ST6}
$$
The last line uses $s\ge k^{\beta-1}$ and $b_*\ge2$.

In a slab of $t$ independent ordinary layers let $A_t(l)$ be the output height at zero from affine input $li$ at station $i$. Use the same layers for all affine slopes, and later for a stationary input independent of this slab. Let
$$
              a=d+h/2,\qquad e=d+3h ,
$$
and take maximizing origins $u_a,u_e$ for the corresponding affine outputs at zero, with a deterministic rule for ties. We have
$$
                 \mathbb P\{u_e-u_a<W/2\}\le C_L(k^\beta/z)^p .
\tag{ST7}
$$
Indeed at each of $a,d+h,d+2h,e$ the affine height error from the plane is at most $W h/40$ except for the indicated probability. Apply (AC3) centered at the specified slope with radius $h/8$ and $D=C_0 W$ for a fixed sufficiently large $C_0$, using (ST5) and (ST6). The four intervals are contained in $[d+h/4,d+8h]$. Testing each winning path at the other indicated slope gives
$$
 \begin{split}
     u_a&\le [A_t(d+h)-A_t(a)]/(h/2)\le -t v(d+h)+W/10,\\
     u_e&\ge [A_t(e)-A_t(d+2h)]/h\ge -t v(d+2h)-W/20
 \end{split}
$$
because $b'=-v$ is increasing. This gives (ST7). By (AC2) and (ST6) we may also require for both $l=a,e$ that
$$
                      H_k^l(t)-H_0^l(t)-lk\le z/8
\tag{ST8}
$$
with additional failure probability at most $C_L(k^\beta/z)^p$. Here the superscript $l$ denotes the affine evolution, not the stationary one.

## 3. The comparison

Evolve a stationary input at $d$ with its own pin in the same slab. Write $Z_i=H_i(0)-H_0(0)-di$ also for negative $i$. Let $w$ be any winning origin for the stationary output at $k$. On the success of the bounds in (ST7) and (ST8), suppose
$$
                          H_k(t)-H_0(t)-dk>z .
$$
Then $w>u_e$. In fact if $w\le u_e$, the stationary path to $k$ and the affine path at $e$ to zero meet by order. Exchanging their remaining parts gives
$$
          H_k(t)-H_0(t)\le H_k^e(t)-H_0^e(t)
                       \le ek+z/8\le dk+3z/10+z/8,
$$
a contradiction. Thus $w-u_a\ge W/2$. Now test the path from $w$ with the affine input at $a$ and the path from $u_a$ with the stationary input. This gives
$$
 \begin{split}
         H_k(t)-H_0(t)-dk
             &\le H_k^a(t)-H_0^a(t)-ak+(a-d)k\\
             &\hspace{8mm}+Z_w-Z_{u_a}-(a-d)(w-u_a).
 \end{split}
$$
The first line is at most $z/8+z/20$. The random station $u_a$ is independent of the stationary input. Therefore, by spatial and temporal stationarity of differences,
$$
       \mathbb P\{Z_k>z\}
          \le C_L(k^\beta/z)^p+
              \mathbb P\{\exists l\ge W/2:\ Z_l>hl/2\},
\tag{ST9}
$$
where the index $l$ is a positive integer. In passing to the last probability we have dropped the conditions on the slab and the choice of $w$. The origin for the remaining test is determined by the slab alone. Reflection of the station and advancing the reflection by one index per time step gives the same estimate for $-Z_k$ at the original label by applying (ST9) at $-d$. Indeed in the original coordinates this just exchanges the axes and reverses the spatial difference, with the same i.i.d. law.

## 4. Linear and larger thresholds

For the fixed $s_0$ above we have
$$
                  \mathbb P\{|Z_k|>s_0 k\}\le C_\eta k^{2-r+\eta}.
\tag{ST10}
$$
It suffices by symmetry to take the positive side. Use a new comparison at $e=d+s_0/4$. The difference $v(d)-v(e)$ has a uniform positive lower bound by (AC1). Choose $t=\lceil C_* k\rceil$ with $C_*$ large enough that the two velocities are separated by at least $4k/t$. At length $t$ the displacement fraction of a stationary winning path from $k$ back to an input station lies within one fourth of the velocity gap of $v(d)$, and that of an affine path from zero at $e$ lies within one fourth of the gap of $v(e)$, except for probability $C_\eta t^{2-r+\eta}$. For the stationary path one may take a recovering path of the stationary recursion. Use [154, (SLP1)–(SLP2)](../154-slope-control/proof.md) with $\epsilon$ sufficiently small and clipped slope interval containing both labels with unit margin. For a sufficiently small fixed tolerance on the slope, (SC1) of [149](../149-strict/proof.md) gives the required tolerance on velocity. The power in (SLP2) tends to zero for fixed $\epsilon$ and the dyadic error probabilities sum. Bounded lengths are covered by the constant.

Thus the stationary origin is left of the affine origin. The same crossing argument bounds the positive difference by the affine one. Each of the two affine outputs is within $s_0 k/4$ of its own plane except with probability $C_\eta t^{2-r+\eta}$ by (T2) of 115 on the two cones and a rounded contact. This proves (ST10).

The $p'$-norm of $Z_k$ is at most $C k$ by the edge moments of 117. Hence by (ST4),
$$
       \mathbb E\left[|Z_k|^p\mathbf1_{|Z_k|>s_0 k}\right]
          \le C k^{p-(r-2-\eta)(1-p/p')}\le C k^{p\beta}.
\tag{ST11}
$$
This will handle all $z\ge s_0 k$.

## 5. Uniformity as the cutoff grows

For a single sufficiently large finite cutoff consider
$$
        M=\sup_{d\in I,\ k\ge1,\ z>0}
                  (z/k^\beta)^p\,\mathbb P\{|Z_k|>z\},
$$
where the supremum is over all labels of the symmetric compact $I$, all positive integers $k$ and all positive real $z$. This number is finite at fixed cutoff. Indeed (BL1) of [93](../93-bounded/proof.md) applied to the centered absolute $p$th power bounds each of the two axis sums in $p$-norm by a constant times $\sqrt k$, with a constant possibly depending on that cutoff. The gamma bound here follows for $p\le3$ from the fourth moment of a sum of independent centered exponentials. The spatial sum is a difference of two axis sums by additivity. The axis means on this compact are bounded at fixed cutoff by the plane formulas.

The following bound uses only this number and stationarity:
$$
           \mathbb P\{\max_{1\le i\le n}|Z_i|>y\}
                   \le C M n^{p\beta}y^{-p}\qquad(n\ge1,\ y>0).
\tag{ST12}
$$
Round up to a dyadic length $N<2n$ or $N=n$. At subdivision level $j$ take the $2^j$ increments of length $N 2^{-j}$ and give the maximum absolute value allowance $c y 2^{-\gamma j}$, with $0<\gamma<\beta-1/p$ and $c$ making the allowances sum to at most $y$. Every prefix is a sum of at most one such increment per level. The union bound costs a multiple of $M(N^\beta/y)^p\sum_{j\ge0}2^{j(1-p\beta+p\gamma)}$, proving (ST12).

Summing (ST12) on dyadic lengths above $W/2$ shows
$$
 \begin{split}
  \mathbb P\{\exists l\ge W/2:\ Z_l>hl/2\}
     &\le C M (W^{\beta-1}/h)^p\\
     &\le C M L^{-(1-\beta)p}(k^\beta/z)^p .
 \end{split}
$$
Indeed $(W^{\beta-1}/h)/(k^\beta/z)=L^{\beta-1}(s/h)^{1-b_*(1-\beta)}$. Here the constant multiplying $M$ is independent of $L$. Use (ST9) for both signs. For $z<k^\beta$ the defining expression for $M$ is at most one, and for $z\ge s_0 k$ use (ST11). Hence
$$
                        M\le C_L+C L^{-(1-\beta)p}M .
$$
Fix $L$ sufficiently large to absorb the second term. We obtain $M\le C$ uniformly over all the finite cutoffs. Integrate the resulting tail for any fixed $2<p_1<p$ to get the first bound of (ST2). Pass to the original law for each fixed $k,d$ by 117, since $p_1<r-1$. The second estimate follows by decreasing the norm. Finally by (U2), $V(k)=kd^2+2\sum_{i\le k}q_i$ and $q_i\ge(i/k)q_k$ for $i\le k$, hence $(k+1)q_k\le V(k)$. This proves (ST2). $\square$

This conclusion does not reach (UM1) of 139, which would require exponent $1/2$. The sole use of a finite-cutoff bound with an uncontrolled constant was to make $M$ finite before absorption.
