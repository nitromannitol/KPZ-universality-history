# From one diffusive moment to a moment above four with power tails

Assume the moment and top-atom hypotheses of [117](../117-limits/proof.md), so in particular $\mathbb E|\omega|^r<\infty$ for $r>5$. **In this result assume also (UM1) of [139](../139-one-moment/proof.md)** on an open set of slopes. With the stationary arriving process at slope $d$ and $Z_k=H_k(0)-H_0(0)-dk$, this means that locally uniformly for some $p_0>2$,
$$
                         \|Z_k\|_{p_0}\le C\sqrt k\qquad(k\ge1).
$$
All estimates are on a compact subset of that open set, with room for fixed enlargements. No exponential moment is assumed. Use $v(d)$ for the contact and $m(d,h)=v(d-h)-v(d+h)$ for the spread. Take $0<\alpha<1$ small enough for the upper ratio power in (UM2), including on the enlargements.

**Theorem 1.** For every
$$
                       0<p<\min(4+2\alpha,r-1)
\tag{FM1}
$$
we have
$$
       \left\|\max_{|i|\le k}|H_i(0)-H_0(0)-di|\right\|_{p}
                                               \le C_p\sqrt k .
\tag{FM2}
$$
For $p<1$ the notation denotes the corresponding moment to power $1/p$. In particular there is an order strictly above four.

We prove an ordinary upper tail at a time chosen for the deviation threshold, then compare two affine origins as in [158](../158-stationary-power/proof.md). The assumption at $p_0$ will make it possible to improve the order with a truncated supremum. We do not assume any spatial estimate in a higher order before doing so.

## 1. Scales adapted to a deviation

Let $k\ge1$ be an integer. For $1\le z\le s_0\sqrt k$, $s_0$ sufficiently small, set
$$
        h=\frac{z}{10\sqrt k},\qquad u=z\sqrt k=10hk,\qquad
        T\asymp\frac{k}{m(d,h)}.
\tag{FM3}
$$
Here $T$ is integer and constants can depend on the fixed positive lower and upper comparison factors for $T$, as well as a fixed $C_0$ for the slopes $|l-d|\le C_0 h$ below. Restrict $s_0$ to keep even a fixed enlargement in the given open set. Take $A_T(l),W_T(l)=A_T(l)^2$ as in (G1)–(G2) of [96](../96-geometry/proof.md), supplied by 139. In this proof $A_T(l)$ denotes a fluctuation scale, not an affine output. We can use all the following estimates for sufficiently large $z$, with bounded $z$ handled by the final constants.

Uniformly at slopes $l$ in this range,
$$
 \begin{split}
      m(l,h)&\asymp m(d,h),\qquad |v(l)-v(d)|\le C m(d,h),\\
      c k/z^2&\le W_T(l)\le C k,\qquad
            c\le h A_T(l),\qquad u/A_T(l)\ge c z .
 \end{split}\tag{FM4}
$$
The first line follows by doubling in (UM2), enlarging the two intervals to contain one another. At height $1/h$ the time for label $l$ is $h^{-2}/m(l,h)$, hence the ratio of $T$ to this time is comparable to $z^2$. Use (G2) and $h^{-2}=100k/z^2$ for the second line. If needed reduce $s_0$ so this height lies on the branch of (G1).

For a path in a slab of duration $T$ let $R_l$ be its score counted at arrivals minus $l$ times the station displacement and $b(l)$ times its duration. For all subpieces with one end in a specified window
$$
          |i-v(l)t-c_*|\le C_2 k
$$
in station and time coordinates, for fixed $c_*$, either end allowed, we claim that for every fixed $\epsilon>0$,
$$
      \mathbb P\{\sup R_l>\epsilon u\}\le C z^{-4-2\alpha}.
\tag{FM5}
$$
Constants may depend on $C_2,\epsilon$. Moreover for the affine evolution $H_i^l(T)$ started from $li$,
$$
      \mathbb P\{|H_i^l(T)-li-T b(l)|>\epsilon u\}
                           \le C(z^{-4-2\alpha}+z^{-r}).
\tag{FM6}
$$
The upper tail follows from (FM5) at the prescribed output. For the lower tail test the input origin at the rounded characteristic. By (CL1) of [146](../146-confined-lower/proof.md) the negative part of its centered score has bounded $r$th norm in units $A_T(l)$, so use (FM4). The choice of moving frame has no effect on the bound.

## 2. Upper scores in the wider window

First reduce (FM5) to the following tests, with fixed $C_3,c_3>0$, a choice of slope $e$ in $\{l,l-h,l+h\}$ and $J=1,2,4,\ldots$:
$$
  \text{some subpiece entirely in } |i-v(l)t-c_*|\le C_3 J k
                \ \text{ has }\ R_e> c_3 J u .
\tag{FM7}
$$
For a path in (FM5) of transverse diameter at most $C_4 k$ use $J=1$ and $e=l$, taking $C_4$ large. For larger diameter, take the dyadic $J$ such that it lies in $(C_4 J k,2C_4 J k]$. Split at a station farthest in the transverse coordinate from the specified end. The sum of the two absolute transverse displacements is at least half the diameter. For either part with displacement $\Delta i$ over $\Delta t$, choose $e=l\pm h$ to give
$$
        R_e\ge R_l+h|\Delta i-v(l)\Delta t|-C h m(d,h)\Delta t .
$$
This follows from $b'=-v$ and (FM4). The sum of the two errors is at most $C k h$, so for $C_4$ sufficiently large one part passes (FM7). The slab width follows from the diameter and the specified endpoint. All constants are fixed independently of $J$.

Fix the choice in (FM7), and write $A=A_T(e)$, $W=A^2$, $y=J u/A$. We have
$$
                y\ge c J z,\qquad J k/W\le C y.
\tag{FM8}
$$
In the $e$-frame the strip in the test also has width at most $C J k$ by (FM4). We use the strict increasing crossing tests of [145 §2](../145-power-passage/proof.md). In units of $W$ partition the transverse coordinate into unit bins. By (UM7) and its subpiece version there exist $q>1$ and $\kappa>0$ such that the probability of some subpiece from bin $i$ to bin $j$ with
$$
                       R_e/A+\kappa |\Delta x_e|>D
$$
is at most $C(D+|j-i|)^{-q}$ for $D\ge1$, where $\Delta x_e=(\Delta i-v(e)\Delta t)/W$. Use half the coefficient of the corresponding bound without the end constraint, as in 145. Thus a sufficiently large fixed $D$ gives row sums at most $1/2$. Starting at a fixed bin the probability of $n$ consecutive completed crossings along a piece is at most $2^{-n}$. The successive charged sets of path vertices are disjoint, and the product bound on strict increasing path events summed over the successive bins gives this inequality.

As in (PP5), if there are $a$ completed crossings, then for any fixed $B\ge1$ the total expression is at most
$$
       D+(D+C+B)a+\sum_{s\text{ on the piece}}(\omega_s/A-B)^+.
$$
Indeed the expression is subadditive on concatenation and the final step of each crossing contributes at most $C+\omega_s/A$. Thus the probability of (FM7) is at most $C y e^{-c_B y}$ plus
$$
          \mathbb P\left\{\sum_{s\text{ in the strip}}(\omega_s/A-B)^+
                                      >c_3 y/3\right\}.
\tag{FM9}
$$
Use (FM8) for the number of starting bins. Here $y$ is large, and we sum only over the counted layers.

Write $U_s=(\omega_s/A-B)^+$. The number of vertices is at most $C T Jk$. By (PP1) of 145 and (FM8),
$$
         \sum_s\mathbb E U_s\le C y B^{-3-\alpha},
                       \qquad \sum_s\mathbb E U_s^2\le C y .
$$
Choose $B$ sufficiently large. The probability in (FM9) is at most
$$
            C_N y^{-N}+C T J k\,\mathbb P\{\omega>\rho J u\}
\tag{FM10}
$$
for any fixed $N$ and some sufficiently small $\rho>0$. Indeed cut the $U_s$ at $\rho y$, paying for any exceedance by the second term. For $s_0'=K\log y/y$, the log moment generating function of the truncated sum is at most
$$
           s_0' c_3 y/12+C y (s_0')^2\exp(s_0'\rho y)
$$
by the second-moment expansion and independence. Choose $K$ so $K c_3/4>N$, then $K\rho<1/2$, and use exponential Markov.

It matters here to use (PP1) at the proposed large weight itself. From [145 §1](../145-power-passage/proof.md) at label $d$,
$$
           \mathbb P\{\omega>b\}\le C\,m(d,1/b)\,b^{-4}
\tag{FM11}
$$
for all sufficiently large $b$. With $b=\rho J u$ we have $(1/b)/h=10/(\rho J z^2)$. By (UM2), (FM3) and (FM11),
$$
   T Jk\,\mathbb P\{\omega>\rho J u\}
       \le C J^{-3} z^{-4}\frac{m(d,1/(\rho J u))}{m(d,h)}
       \le C J^{-3-\alpha} z^{-4-2\alpha}.
\tag{FM12}
$$
Choose $N>4+2\alpha$ in (FM10), and sum (FM7) over $J$ and the three slopes. This proves (FM5) and hence (FM6).

## 3. The stationary recursion

Take $\max(4,p_0)<p_*<\min(4+2\alpha,r-1)$, decreasing $p_0$ if needed while keeping $p_0>2$. At fixed $k,z$ in (FM3) let
$$
  m_1=v(d+h)-v(d+2h),\qquad
  T=\lceil L k/m_1\rceil,\qquad W_*=L k,\qquad L\ge4.
$$
Here $L$ is a fixed constant chosen later. By (UM2), $m_1\asymp m(d,h)$, since the interval contains an interval of radius $h/2$ inside a constant enlargement about $d$. Thus (FM3)–(FM6) hold with constants depending on $L$. At the slopes $a=d+h/2,e=d+3h$ let $u_a,u_e$ be the maximizing origins for output zero in the same slab, chosen by a deterministic tie rule.

With failure probability at most $C_L z^{-p_*}$ we have
$$
            u_e-u_a\ge W_*/2,\qquad
          H_k^l(T)-H_0^l(T)-lk\le u/8\quad(l=a,e).
\tag{FM13}
$$
In fact use (FM6) at $a,d+h,d+2h,e$, requiring both station deviations from the planes to be at most $\min(u/16,W_* h/40)$. Since $W_* h=L u/10$ the required fraction is fixed. The secant bounds of (ST7) now give $u_e-u_a\ge T m_1-3W_*/20$ and the increment assertions are immediate.

Apply the stationary comparison of [158 §3](../158-stationary-power/proof.md) in the same slab. At a difference larger than $u$, the stationary winner at $k$ cannot begin to the left of or at $u_e$ because crossing would give a difference at most $u/8+3hk<u$ after centering. Testing the two outputs with the common lower tilt $a$ gives the positive drift threshold $h/2$ per station for the centered stationary input, measured from the independent station $u_a$. Thus
$$
     \mathbb P\{Z_k>z\sqrt k\}\le C_L z^{-p_*}+
        \mathbb P\{\exists j\ge Lk/2:\ Z_j> z j/(20\sqrt k)\}.
\tag{FM14}
$$
The other sign follows by reflecting the label and the stations. We use the union of the compact under study and its reflection. The original hypotheses transfer to the reflected open set by exchange of the axes. For $z\ge s_0\sqrt k$ and $z\ge1$, (LT2) of [159](../159-linear-tail/proof.md) bounds the probability on the left in either orientation by $C z^{-p_*}$.

## 4. Raising the power

Let $B\ge1$ and put
$$
               f_B(z)=z^{p_0}\min(z,B)^{p_*-p_0},\qquad
   M_B=\sup_{k\ge1,\,d\in I,\,z>0} f_B(z)\,\mathbb P\{|Z_k|>z\sqrt k\},
$$
where the label ranges over the union $I$ just specified and the length over all positive integers. The supremum is finite for each $B$ by (UM1). We need a uniform bound. We have
$$
          \mathbb P\{\max_{1\le j\le n}|Z_j|>y\sqrt n\}
                          \le C M_B/f_B(y)\qquad(y>0).
\tag{FM15}
$$
To see this round up to a dyadic length. At subdivision level $i$ allow a fraction $c\,2^{-\gamma i}$ of the target on each of its increments, with $0<\gamma<1/2-1/p_0$ and $c>0$ making the fractions sum to at most one. In units of the square root of the length of one increment the threshold is at least $c' y\,2^{(1/2-\gamma)i}$. The function $f_B$ at this argument is at least $(c')^{p_*}2^{p_0(1/2-\gamma)i}f_B(y)$ for $c'\le1$. Sum the union bound for the $2^i$ increments over the levels to obtain (FM15).

In (FM14) split the lengths above $Lk/2$ into dyadic shells. Using (FM15) at the largest length rounded up, the threshold in square-root units is at least $c z (2^i L)^{1/2}$ on shell $i\ge0$. Since $f_B(c t z)\ge c^{p_*} t^{p_0} f_B(z)$ for $t\ge1$, $0<c\le1$, the last term is bounded by $C M_B L^{-p_0/2}/f_B(z)$. Combining the two signs, the high range from 159 and the trivial bound for $z<1$ gives
$$
                   M_B\le C_L+C L^{-p_0/2} M_B .
$$
The coefficient constant is independent of $L,B$. Choose $L$ sufficiently large, then let $B\to\infty$. We obtain a uniform $z^{-p_*}$ tail, also for the spatial maximum by (FM15), and for negative stations by reflection. Integration gives (FM2) at every order strictly below $p_*$. Taking $p_*$ arbitrarily close to the bound in (FM1) proves the theorem. $\square$

The bounded-cutoff gamma comparison is not used in this improvement. The required finiteness of $M_B$ for the original distribution is precisely where (UM1) is needed, in addition to its use for the ordinary estimates and scales.
