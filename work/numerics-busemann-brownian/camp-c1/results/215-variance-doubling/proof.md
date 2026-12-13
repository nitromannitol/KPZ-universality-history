# A variance and contact criterion for the square root spatial moment

Take i.i.d. real weights with $\mathbb E|\omega|^r<\infty$ for some $r>5$, with top atom below $p_c$. Use the stationary fields, labels and shape of [117](../117-limits/proof.md) and [149](../149-strict/proof.md). Put
$$
    Z_k^d=H_k^d(0)-H_0^d(0)-dk,\qquad
    V_d(k)=\mathbb E (Z_k^d)^2,\qquad
    m(d,h)=v(d-h)-v(d+h).
$$

**Theorem.** On any open set of slopes the following are equivalent, with constants and exponent allowed to depend on the compact subinterval.

1. Locally, $\|Z_k^d\|_p\le C\sqrt k$ for some $p>2$, $k\ge1$.
2. Locally, for some $h_0>0$,
$$
              V_d(k)\le C k,\qquad
               m(d,2h)\le C m(d,h)\quad(k\ge1,\ 0<h\le h_0).    \tag{VD1}
$$
In the variance hypothesis one may equivalently require $q_k^d\le C$ for the displaced masses of (U2) of 117. Indeed $(k+1)q_k^d\le V_d(k)$ by $q_j^d\ge j q_k^d/k$ for $1\le j\le k$, and the reverse implication is immediate from the variance differences. Assertion 1 is exactly (UM1) of [139](../139-one-moment/proof.md). It implies assertion 2 by that result and norm monotonicity. We prove the converse.

Work inside a fixed compact interval with a small further enlargement in the open set. The arguments can be localized to each of finitely many such intervals. When taking reflections we also use the reflection of the open set and its available bounds. Indeed exchanging the axes changes $d$ to $-d$, reverses the stationary spatial increment in distribution and sends $v(d)$ to $1-v(d)$.

## 1. An initial exponent with a strict gap

For each sufficiently small $\zeta>0$ there exists $\epsilon_1>0$ such that uniformly on this compact
$$
       \mathbb P\{|Z_k^d|> k^{1-\epsilon_1}\}\le C_\zeta k^{2-r+\zeta}.
                                                               \tag{VD2}
$$
This step is unconditional. Use the original coordinates and stationary recovering paths from $z_0=0$ and $z_1=(-k,k)$, each for $n=\lceil k^{1+\epsilon/4}\rceil$ steps. Use (SLP1)–(SLP2) from [154](../154-slope-control/proof.md) for both starts with sufficiently small $\epsilon$ and fixed $\nu_0>106$, and (T2) of [115](../115-tail/proof.md) on a square of side $4n$ containing both cones. The failure probability is at most $C n^{2-r+2r\epsilon}\le C k^{2-r+\zeta}$ by summation over dyadic lengths and choice of $\epsilon$. On success each endpoint $y_i$ has displacement fraction $p_i$ from its own start with
$$
             |f'(p_i)-d|\le C n^{-\epsilon/(1+\nu_0)}
$$
for large $k$. The clipping in 154 is inactive because of the unit margin there. These fractions are uniformly interior by 115. Thus the other start also reaches that endpoint, with displacement fraction differing by $k/n$. By additivity, domination and recovery, $H_k^d(0)-H_0^d(0)=B^d(z_1,z_0)$ is bounded above by $L(z_1,y_1)-L(z_0,y_1)$ and below by $L(z_1,y_0)-L(z_0,y_0)$. In each case the shape difference is $dk$ up to
$$
             C k[n^{-\epsilon/(1+\nu_0)}+(k/n)^\lambda]
$$
by local Hölder continuity of $f'$ at some $\lambda>0$ in [157](../157-affine-concentration/proof.md). The ordinary error is at most $C n^{1-\epsilon}$. All three errors are smaller than $k$ by a fixed power. Decrease $\epsilon_1$ to absorb constants, enlarging the probability bound at small lengths. This proves (VD2).

Choose $2<p\le 21/10$ sufficiently close to two and $p_2<r-1$ sufficiently close to $r-1$ so that
$$
                (r-2-\zeta)(1-p/p_2)>p/2.
$$
At $p=2,p_2=r-1,\zeta=0$ the left side exceeds one. By the edge moments in 115 and 117 the $p_2$ norm of $Z_k^d$ is at most $Ck$. Thus the $p$th moment on the exceptional event of (VD2) is at most $C k^{p/2}$ by Hölder. On its complement the variance assumption bounds the moment by $C k^{1+(p-2)(1-\epsilon_1)}$. This yields
$$
     \|Z_k^d\|_p\le C k^{1/2+e_0},\quad
     e_0=\frac{p-2}{2p}(1-2\epsilon_1)
                 <\frac{p-2}{2p}.                            \tag{VD3}
$$
Use $0<\epsilon_1<1/2$.

## 2. One improvement

Choose $2<p'<p$, $0<\theta<1$ such that
$$
       1/p'=(1-\theta)/2+\theta/p.
$$
Let $I$ be a compact interval and $I^{+}$ its enlargement on both sides by $10s$ within the working compact, with $0<s\le s_0$ as in [213](../213-enlarged-scales/proof.md). Suppose
$$
           \|Z_k^d\|_p\le K k^{1/2+e}
             \quad(d\in I^+,\ k\ge1),\qquad K\ge1,\quad0\le e\le e_0.
$$
We claim that for some fixed $C,P_1>0$ independent of $K,e,s,I$,
$$
       \|Z_k^d\|_p\le C s^{-P_1} K^\theta k^\beta
         \quad(d\in I,\ k\ge1),\qquad \beta=1/2+\theta e.       \tag{VD4}
$$
Interpolation with (VD1) gives $\|Z_k^d\|_{p'}\le B k^\beta$ on $I^+$ with $B=C_0 K^\theta\ge1$. Use 213 and [214](../214-affine-scales/proof.md) with spatial exponent $p'$ in their notation, and $\beta_*=1/2+\theta e_0\le27/50$. The strict gap holds since
$$
           \theta e_0<\theta (p-2)/(2p)=(p'-2)/(2p').
$$

For a fixed $L\ge4$ and any threshold
$$
         10 B k^\beta\le u\le s k,\qquad h=u/(10k),
$$
put
$$
   a=d+h/2,\qquad b_1=d+h,\qquad b_2=d+2h,\qquad e'=d+3h,
   \qquad m_1=v(b_1)-v(b_2),\qquad
                      T=\lceil L k/m_1\rceil .
$$
For each $\ell$ among these four slopes apply (AS1) at label $\ell$. Its band $[\ell-4s,\ell+4s]$ is in $I^+$. Here $k\ge W_0=(B/s)^{1/(1-\beta)}$, $B k^{\beta-1}\le h$, and $[b_1,b_2]\subset[\ell-s,\ell+s]$. Thus $T\ge W_0/m(\ell,s)$. By doubling, $m(\ell,h)\le C m_1$, using the interval centered at $(b_1+b_2)/2$ of radius $h/2$. If $W_T(\ell)>k$, then
$$
           W_T(\ell)=T m(\ell,B W_T(\ell)^{\beta-1})
                  \le C T m_1\le C_L k.
$$
In all cases $A_T(\ell)\le C_L B k^\beta$. In particular the eight affine heights, at zero and $k$ for each slope in the same slab, differ from their respective planes by at most $\min(u/16,L k h/40)$ except on an event of probability
$$
                C_L (s^{-P} B k^\beta/u)^{5/2},                \tag{VD5}
$$
where $P$ is as in (AS1).

Take affine maximizing origins $u_a,u_{e'}$ for output zero. On this success event the secants of the affine height at zero, as in [158 §2](../158-stationary-power/proof.md), give
$$
        u_a\le -T v(b_1)+ Lk/10,\qquad
        u_{e'}\ge -T v(b_2)- Lk/20.
$$
Indeed test the path at $a$ also at $b_1$, then the path at $e'$ also at $b_2$, using convexity and $b'=-v$. Hence $u_{e'}-u_a\ge L k/2$. Also the centered affine increments at $a,e'$ are at most $u/8$. Evolve the stationary input of label $d$ in the same slab, with starting differences independent of the slab. If its centered output increment is above $u$, any winning input $w$ for output $k$ must exceed $u_{e'}$, since otherwise crossing with the affine path to zero at $e'$ bounds the increment by $u/8+3hk<u$. Compare both outputs with the affine input $a$. Testing $w$ there and $u_a$ in the stationary input gives
$$
      u < u/8+hk/2+ Z_w^d-Z_{u_a}^d-(h/2)(w-u_a).
$$
Thus using stationarity of differences and independence of $u_a$ from the input after dropping all slab restrictions,
$$
 \mathbb P(Z_k^d>u)\le C_L (s^{-P} B k^\beta/u)^{5/2}
               +\mathbb P\{\exists j\ge L k/2:\ Z_j^d>u j/(20k)\}.    \tag{VD6}
$$
This is for each fixed $u$, and the last probability uses the same label and length-independent stationary input law. Apply it at the reflected slope for the other sign.

## 3. Absorption in length

For real $R\ge1$ define
$$
 g_R(k)=k^\beta\max(1,k/R)^{(1-\theta)e},\qquad
 M_R=\sup_{k\ge1,\,d\in I\cup(-I)}\|Z_k^d\|_p/g_R(k).
$$
This supremum is finite by the input inequality at exponent $1/2+e$. At every such label
$$
 \left\|\max_{1\le j\le n}|Z_j^d|\right\|_p\le C M_R g_R(n)
$$
by dyadic subdivision as in 213 §1, since $g_R(l)/g_R(n)\le(l/n)^{1/2}$ for $l\le n$ and doubling the length costs at most $2^{1/2+e_0}$. Therefore
$$
 \left\|\sup_{j\ge Lk/2}20 k|Z_j^d|/j\right\|_p
      \le C M_R g_R(k)\sum_{i\ge0}(2^i L)^{-1/2+e_0}
      \le C M_R g_R(k)L^{-1/2+e_0}.                           \tag{VD7}
$$
We used $g_R(n)/g_R(k)\le(n/k)^{1/2+e_0}$ for $n\ge k$. The constant here is independent of $L$.

Integrate the absolute tail over all $u>0$ against $p u^{p-1}du$. Below $10 B k^\beta$ use probability one. For $u>s k$ the integral is at most $C k^{p/2}$ if $k\ge s^{-1/\epsilon_1}$ by §1, and at most $C k^p\le C s^{-p/(2\epsilon_1)} k^{p/2}$ otherwise. These bounds suffice also if the middle range is empty. In that middle range integrate (VD6) for both signs. The first error capped at one costs at most $C_L(s^{-P} B k^\beta)^p$, since $5/2>p$, even though the test durations vary with $u$. The second error integrates using (VD7) in the two orientations. Taking roots and suprema gives
$$
              M_R\le C_L s^{-P_1} B+C M_R L^{-1/2+e_0}
$$
with $P_1=\max(P,1/(2\epsilon_1))$. Choose $L$ large once to absorb, and let $R$ tend to infinity at each fixed length. This proves (VD4).

## 4. Iteration in the slope interval

Fix a target compact interval $I_0$ strictly inside the working interval. Use nested enlargements $I_j\subset I_{j+1}$ by $10s_j$ on each side, $s_j=s_* 2^{-j}$, $j\ge0$, with $s_*>0$ so small that all enlargements fit. For each $N$ start with (VD3) on $I_N$ and use (VD4) successively inward. The resulting exponent on $I_0$ is $1/2+\theta^N e_0$ and the log of the constant is at most
$$
          \theta^N\log K_0+
             \sum_{j=0}^{N-1}\theta^j\log(C s_j^{-P_1})
$$
where $K_0$ is a fixed constant for (VD3). The series is bounded independently of $N$. Let $N\to\infty$ at each length. This proves assertion 1 and the theorem. $\square$

No assumption of a spatial moment of order greater than two at the square root scale was made in proving this direction. Both inequalities in (VD1) are still hypotheses for general unbounded laws.
