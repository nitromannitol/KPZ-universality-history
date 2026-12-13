# A tightness and support criterion for the Brownian theorem

Take the real i.i.d. weight law of [117](../117-limits/proof.md), with absolute moment $r>5$ and top mass below $p_c$. Write $H_i^d(t)$ for its arriving profile of slope $d$, $Z_i^d=H_i^d(0)-H_0^d(0)-di$, $M_l^d=\max_{|j|\le l}Z_j^d$. Strict concavity has been proved in [149](../149-strict/proof.md), with $v(d)=-b'(d)$ and $m(d,h)=v(d-h)-v(d+h)$.

**Theorem.** Locally on an open set of labels each of the following hypotheses is equivalent to the others. In the tightness and lower probability statements all bounds apply uniformly to labels in compact subintervals.

* For some $p>2$, $\|Z_l^d\|_p\le C\sqrt l$ for all $l\ge1$, namely (UM1).
* The family $M_l^d/\sqrt l$ is tight, and for every fixed $a>0$ both tails of $Z_l^d/\sqrt l$ above $a$ in magnitude have probabilities bounded below by a positive constant for all sufficiently large $l$. This is (TD1) of [267](../267-tight-doubling/proof.md).
* The family $M_l^d/\sqrt l$ is tight and the first absolute moments of $Z_l^d/\sqrt l$ are uniformly integrable.
* The variables $M_l^d/\sqrt l$ are uniformly integrable.

Consequently the conclusion on the two axes at every corresponding fixed direction follows under any of these conditions by [253](../253-one-condition/proof.md). Explicitly, in the physical coordinates with $\mu_1=b(d)+d$, $\mu_2=b(d)$, in $D([0,1],\mathbb R^2)$ with the $J_1$ topology we obtain
$$
 \left(n^{-1/2}\big[B^d(0,\lfloor ns\rfloor e_j)
                        -\mu_j\lfloor ns\rfloor\big]\right)_{j=1,2}
        \ \Longrightarrow\
        \left(\sqrt{(1-v)D(d)}\,B_1(s),\sqrt{vD(d)}\,B_2(s)\right)
$$
with $v=v(d)$, independent standard Brownian motions and $0<D(d)<\infty$. There is no shrinking-tilt or logarithmic tail assumption in the second condition. The general assertion that it holds is open here.

## 1. Direct implications

The first condition implies the last by the $L^p$ dyadic maximum bound, since $p>2$ as in [139 §1](../139-one-moment/proof.md). The last implies the third because each sign of a single increment is bounded in law above by this maximum, by translating the negative difference to the opposite displacement. The third implies the second by the positive-part lower bounds in [138, (B11)](../138-bounded-theorem/proof.md). Indeed the expectation beyond any sufficiently large fixed cutoff in the normalized units can be made smaller than half the positive lower bound at $a$, uniformly in the family.

## 2. Squeezing the affine origins

Assume the second condition. Then 267 and [268](../268-tilted-routes/proof.md) give doubling and
$$
           \|U_i^e(T)-ei-T b(e)\|_{5/2}\le C\sqrt{W_T(e)}
                                                   \qquad(T\ge T_0)
$$
for ordinary output from affine initial data of slope $e$. The width solves $W_T(e)=T m(e,1/\sqrt{W_T(e)})$. All subsequent estimates are local on a compact enlarged a fixed amount, using its reflected interval also for estimates with the opposite sign.

Work as in [215 §§2–3](../215-variance-doubling/proof.md) but without its variance hypothesis or interpolation step. We give the absorption details because no a priori power tail for the tight maxima is assumed. From [158](../158-stationary-power/proof.md) fix $\beta$ satisfying $r/(2(r-2))<\beta<1$, then $p_1>2$ such that $\|Z_l^d\|_{p_1}\le C l^\beta$. Fix
$$
      2<p<\min(5/2,p_1)
$$
close enough to two that 215 §1 gives for its unconditional exponent $\epsilon_1>0$,
$$
      \mathbb E[|Z_k^d|^p\mathbf1_{|Z_k^d|>k^{1-\epsilon_1}}]
                                                   \le C k^{p/2}. \tag{TC1}
$$
Indeed (VD2) and the bound $\|Z_k^d\|_{p_2}\le C k$ for $p_2<r-1$ give this by choosing $p_2$ near $r-1$ and the loss exponent in (VD2) small. At $p=2$ the strict inequality needed is $(r-2)(1-2/(r-1))>1$.

For any fixed $L\ge4$, take
$$
          10\sqrt k\le u\le s k,\quad h=u/(10k),\qquad
          a=d+h/2,\quad b_1=d+h,\quad b_2=d+2h,\quad e=d+3h,
$$
where $s>0$ is fixed small enough to keep the slopes in the enlargement and the widths on the large-time branch for the lengths considered. We may take $k$ sufficiently large throughout, using the one-edge moments for the bounded remaining lengths. Write
$$
           m_1=v(b_1)-v(b_2),\qquad T=\lceil Lk/m_1\rceil .
$$
For each of the four slopes $f$ here, $m(f,h)\le C m_1$ by doubling, using the interval $[b_1,b_2]$ as a reference. If $W_T(f)>k$ then
$$
                  W_T(f)\le T m(f,h)\le C_L k,
$$
since $h\ge1/\sqrt k$. Thus except with probability at most $C_L(\sqrt k/u)^{5/2}$, the eight affine heights at stations $0,k$ and these slopes in one slab are within $\min(u/16,Lkh/40)$ of their planes.

On this event let $u_a,u_e$ be maximizing inputs for output zero at slopes $a,e$. Test their paths at $b_1,b_2$ respectively. The convexity of $b$ and $b'=-v$ give
$$
            u_a\le -T v(b_1)+Lk/10,\qquad
            u_e\ge -T v(b_2)-Lk/20 .
$$
For example, testing the first path at $b_1$ adds $(h/2)u_a$ to its height, so the error in the secant costs at most $2(Lkh/40)/(h/2)$. Thus $u_e-u_a\ge Lk/2$. At $a,e$ the affine output increments between $0,k$ are within $u/8$ of their nominal slopes times $k$.

Take a stationary input of label $d$, independent of the slab. If the centered stationary output increment exceeds $u$, any maximizing input $w$ for station $k$ must satisfy $w>u_e$. Indeed otherwise its path intersects the affine path to zero at $e$. Exchanging tails then bounds the output increment by the corresponding affine one, whose excess over $dk$ is at most $3hk+u/8<u$. Test the stationary path to $k$ at $a$, and the affine path from $u_a$ to zero in the stationary field. Together they give
$$
                 u<u/8+hk/2+Z_w^d-Z_{u_a}^d
                                         -(h/2)(w-u_a).
$$
In particular $Z_w^d-Z_{u_a}^d>u(w-u_a)/(20k)$. The location $u_a$ depends only on the slab, independently of the input differences, so stationarity at this location after dropping the restrictions gives
$$
 \mathbb P(Z_k^d>u)
    \le C_L(\sqrt k/u)^{5/2}
          +\mathbb P\{\exists j\ge Lk/2:\ Z_j^d>u j/(20k)\}.    \tag{TC2}
$$
Use reflection for the negative tail. The stationary input in the last probability can have the very same distribution for every threshold $u$, even though $T$ changes.

## 3. One absorption without interpolation

For $R\ge1$ let
$$
       g_R(k)=\sqrt k\max(1,k/R)^{\beta-1/2},\qquad
          C_R=\sup_{d,\ k\in\mathbb N_{>0}}\|Z_k^d\|_p/g_R(k),
$$
where the supremum in the label is over the original working compact and its reflection. This is finite for every $R$ by the fixed power of 158. Since $g_R(l)/g_R(k)\le\sqrt{l/k}$ for $l\le k$, dyadic subdivision gives
$$
               \left\|\max_{1\le j\le n}|Z_j^d|\right\|_p
                                           \le C_p C_R g_R(n).
$$
In detail round $n$ up to a power of two, at most a factor $2^\beta$ in the cost, and sum the level norms with ratios $2^{-l(1/2-1/p)}$. For $n\ge k$ we have $g_R(n)/g_R(k)\le(n/k)^\beta$. Thus
$$
       \left\|\sup_{j\ge Lk/2}20 k |Z_j^d|/j\right\|_p
                        \le C_{p,\beta} C_R g_R(k)L^{\beta-1}
$$
by geometric summation starting at the indicated length. The constants here do not depend on $L,R$.

Integrate (TC2) for both signs against $p u^{p-1}du$. The first error costs at most $C_L k^{p/2}$ since $p<5/2$. The lengths below the cutoff for (TC2) and thresholds below $10\sqrt k$ are immediate. For $u>s k$ use (TC1) for $k$ large and the fixed-length moment bound otherwise. The other term costs at most the $p$th moment just bounded, in each orientation. Taking roots and suprema gives
$$
                       C_R\le C_L+C_{p,\beta}' C_R L^{\beta-1}.
$$
Choose $L$ so the last coefficient is at most $1/2$ and then let $R\to\infty$ at each fixed $k$. This proves (UM1) and all of the equivalences. $\square$
