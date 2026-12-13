# Comparison on principal reports without a band of short absolute durations

Assume **(UM1)** and **(VS1)** as in [201](../201-aligned-overlap/proof.md), with compact-slope uniformity. We use the joint law of all background weights, including unused ones, and the first meeting and successful-source experiments of [188](../188-exterior-upper/proof.md). The terminal stations are $0,k$. Let $\nu_k$ denote the original successful-source measure with mass $q_k$ from (U2) of [117](../117-limits/proof.md), and $\mathbb P_k$ the ordinary law. In particular $q_k\le C$ since $q_j\ge j q_k/k$ for $j\le k$ in 117 and $\sum_{j\le k}2q_j\le V(k)\le C k$ by (UM1).

**Theorem.** With the initial principal report $h_0$ defined below there is a finite $\Delta(d)\ge0$ such that for some $\alpha>0$
$$
 \begin{split}
                 |q_k-\Delta(d)|&\le C k^{-\alpha},\\
   \left|\int\Phi(h_0)\,d\nu_k-
                 \Delta(d)\,\mathbb E_k\Phi(h_0)\right|
                         &\le C k^{-\alpha}\qquad (|\Phi|\le1).
 \end{split}                                                  \tag{PR1}
$$
The second estimate holds for every common measurable report function including any common value on an omitted flag. We may use any $n\le k\le2n$ in defining the report. The first level has duration within a fixed factor of $t_*(n)n^{-g/4}$ where $g$ is a sufficiently small fixed parameter of 192 and $W_{t_*(n)}=n$. Thus this report leaves a large unrevealed box. We have not yet replaced arbitrary terminal-height tests by functions of this report.

## 1. Two bands and the ordinary law

Use $n\le k\le2n$, $N=\log_2 n$, $Q_n=\log_2 t_*(n)$. Take a fixed residue modulo the progression step of [197](../197-slack-band/proof.md), and use in decreasing order the exponents in
$$
     [Q_n-gN/2,Q_n-gN/4],\qquad
               [Q_n-9gN/10,Q_n-7gN/10] .                    \tag{PR2}
$$
Call these principal and fine bands, and index the observations by $r=0,\ldots,J$ on the principal band and consecutive indices thereafter. Write $T_r$ for their durations. Both lengths of the bands in number of indices lie between positive multiples of $N$, with $J\ge c_J\log n$ for a fixed $c_J>0$ at large $n$. By (G2), $\log_2 t_*(k)=Q_n+O(1)$, so both bands lie in (NA1) at length $k$ for any fixed $b\le g/8$ and sufficiently large $n$.

For the observation grids use one common shear $v_n$ nearest $v$ among multiples of $16/T_J$. The half-open cells at $r$ in $t,i-v_n t$ have lengths $T_r/8$ and $2^{\lfloor\log_2 W_{T_r}\rfloor}/64$, centered on the midpoints of grid intervals with grid origin zero. For boxes use the corresponding integer centers, rounding the station with translation invariant tie rule when necessary, and the original $v$ in local $X$. The error in width units is $o(1)$, since
$$
   |v_n-v|T_r/W_{T_r}\le C n^g/n^{1-g}
$$
by (G2), also throughout the enclosing progression with $b=g/8$. On principal levels the centers are integral, as $v_n T_r/16$ is integral and the spatial half-length is an integer. Translation by the difference of two centers at that level identifies their cells and all principal descendants including boxes. In the sheared grid coordinates the difference is a multiple of both cell lengths and hence of each finer one. This gives the alignment of 201. Use a common fixed radius $D$ sufficiently large for that proof and [199](../199-fresh-bracket/proof.md), and all positions in each cell. Nesting holds across the gap too by the increasing scale ratios and the cell bounds.

At the coarsest principal observation keep all cells meeting (SB2) of 197 with one fixed $\eta_0$ sufficiently small for $b=g/8$, and all their descendants. The omitted probability and mass sum to $O(n^{-\eta_a})$ for some $\eta_a>0$ by 191. The ordinary law uses a flag with full data on omissions, distinguishable in every report. Restrict the displaced measure to the retained cells, calling it $\nu$, and take it zero on the flag. Each nonflag report $h_r$ is the cell together with the pinned profile at the original cut of age $\lceil k^6\rceil$ and the exterior weights through time zero, as in 197. The resulting increasing sigma fields are denoted by $\mathcal H_r$. Each report has full densities $a(h_r),b(h_r)$ from 201 against cell count and exterior law, with the refinement rule (U1) of 110. There is no passing restriction or recorded terminal difference in the report. In particular these are precisely the full densities needed for (AO1).

Use the ordinary conclusion (VG1) of [200](../200-positive-gap/proof.md), first on the exact-shear progression with sufficiently small $b$, taking its loss to cost at most $J/16$ on the principal band. This is an application to the same stationary realization. The actual gap depends on the center time and the paths, and the time grids agree. Thus with some fixed $\delta>0$ we have $g_r\ge\delta A_r$ except for at most $J/16$ such levels, up to polynomially small probability. This bound includes the exceptions to the conclusion on its own exact-shear cells. Independently of this choice of grids impose the passing tests of 199 on the observed levels with loss at most $J/16$ on the principal band in the same sense. For the latter assertion one can use the enclosing progression with $b=g/8$ and the observation shear. Only the realized positions and tests of 199 at these levels are used, so adding other tested indices does not require any additional report data for qualification. Choose the fractional loss small enough also to use fewer than one quarter of the fine levels in the later application.

A principal report qualifies if there is positive fresh ordinary density of a passing witness of 199 with gap at least $\delta A_r$. Here and below $A_r=A_{T_r}$. Such a condition is measurable and holds almost surely on the indicated ordinary realizations by disintegration. Fix a lag $l$ as in 201. In two independent ordinary experiments at lengths $k_1,k_2$ in the range let $\mathcal F_r$ be the joint report filtration and $\mathcal R_r$ the event that both reports qualify. It follows after adding the end losses and flags that
$$
       \mathbb P\left\{\sum_{r=0}^{J-l}\mathbf1_{\mathcal R_r}<J/2\right\}
                                         \le C n^{-\eta_p}             \tag{PR3}
$$
for some $\eta_p>0$. The constants in (PR3), the lag, and the constant of (AO1) are fixed before the small parameter of the next section.

## 2. Restricting the displaced experiment on the fine band

Fix $\zeta>0$ as small as desired. Apply the displaced conclusion of 200 with exact shear and cap coefficient $a_*>0$ sufficiently small for
$$
                  2a_*/\log 2<\zeta/2,\qquad
                     e^{-a_*\log_2 k}\ge T_r^{-\lambda_0}
$$
on the fine band with $\lambda_0$ in (FB1). Choose $b$ in this application sufficiently small and the allowed loss below one quarter of the number of fine levels. Except on mass $C n^{-c_\zeta}$ the gap bound $g_r>A_r e^{-a_*\log_2 k}$ holds on at least three quarters of the fine levels. Again we transfer just this gap assertion to the common time grid. Combine it with a loss of at most a quarter of these levels for the tests of 199 on the observed cells and a loss of at most a quarter for the tests of (EU2) of 188, including (EU1) by 192. At any index in the intersection the ordinary fresh density satisfies
$$
              a(h_r)\ge c e^{-2a_*\log_2 k}\ge n^{-\zeta/2}
$$
for large $n$ by (FB1) with $\epsilon=1/2$. The conditions for (EU2) here are imposed on the actual successful realization inside its reported cell.

Retain $\nu'$ from $\nu$ on the event that at **some** fine level $r$ the ordinary density is at least $n^{-\zeta/2}$ and the realized outcome passes the tests for (EU2). Thus for some $\eta_f>0$ possibly depending on $\zeta$,
$$
                  (\nu-\nu')(1)\le C n^{-\eta_f}.             \tag{PR4}
$$
In general this retention is not detectable from the fine reports. We only use its following consequence on the principal reports. For any event $E$ at a principal level, sum the upper integrals over all the fine levels separately. At a given fine report the earlier event is determined. The density of passing displaced realizations is bounded by a constant by (EU2), including the confinement test, so on the threshold event this is at most $C n^{\zeta/2}a(h_r)$. Consequently
$$
                   \nu'(E)\le C (\log n)n^{\zeta/2}\mathbb P_k(E)
                              \le L_n\mathbb P_k(E),\qquad L_n=n^\zeta .
                                                               \tag{PR5}
$$
This step uses the passing part of the displaced integral and allows large values of the full density on fine cells.

At a principal level write $b'(h_r)$ for the fresh displaced integral including the retention indicator. On the ordinary space define
$$
              M_r=b'(h_r)/a(h_r),\qquad
              X_r=\min(L_n,b(h_r)/a(h_r)),
$$
both zero at zero denominators and flags. By (PR5) $M_r$ is the density of $\nu'$ there, and
$$
       0\le M_r\le X_r\le L_n,\qquad
            \mathbb E_k(X_r-M_r)\le(\nu-\nu')(1).             \tag{PR6}
$$
The expectation inequality integrates $b-b'$ on positive denominators only. There is no assumption that the full displaced measure has an ordinary density on all reports. The $M_r$ form a martingale with mean $\nu'(1)$ on these levels by the definition of restriction to the report fields.

## 3. Growth on qualifying pairs

Use the argument of [113 §4](../113-comparison/proof.md), which we detail to check the dependence of powers. For the two independent ordinary experiments let
$$
    D_r=M_r^1-M_r^2,\qquad
        R_r=\sum_{j=1}^2
           \mathbb E[X_{r+l}^j-M_{r+l}^j\mid\mathcal F_r].
$$
Use $R_r$ only for $r\le J-l$. On $\mathcal R_r$, (AO1) with $L=L_n$ and $z_j=M_r^j$, followed by the triangle inequality, gives
$$
            |D_r|\le C_1\big(
                \mathbb E[|D_{r+l}-D_r|\mid\mathcal F_r]+R_r\big) .
                                                               \tag{PR7}
$$
Indeed for each $j$ the integral in (AO1) is the ordinary conditional expectation of $|X^j_{r+l}-M_r^j|$. The conditional expectation of the absolute difference of the two martingale increments dominates that of each separately by conditional independence and centering. Use $C_1\ge1$ independent of $\zeta$.

For $1<p\le2$, (C12) of 113 states that if $Y$ has mean zero and finite $p$th moment, $u=\mathbb E|Y|$, then
$$
      \mathbb E|x+Y|^p\ge |x|^p+
                  \frac{p-1}{2}\,\frac{u^2}{(|x|+u)^{2-p}}
$$
with the gain zero at $x=u=0$. The Taylor remainder is bounded below by $p(p-1)Y^2(|x|+|Y|)^{p-2}/2$ by integrating the second derivative with weight $1-t$ on the segment. Cauchy–Schwarz and concavity for power $2-p$ give the displayed bound. Conditionally on $\mathcal F_r$ use $x=D_r$, $Y=D_{r+l}-D_r$. On $\mathcal R_r$ when $R_r\le |D_r|/(2C_1)$ the conditional $u$ is at least $|D_r|/(2C_1)$ by (PR7). Otherwise $|D_r|^p\le (2C_1)^2 R_r^p$. Thus on $\mathcal R_r$, with $0<c_1\le1$ independent of $p,\zeta$,
$$
  \mathbb E[|D_{r+l}|^p\mid\mathcal F_r]\ge
       \Lambda |D_r|^p-C_2 R_r^p,\qquad
       \Lambda=1+c_1(p-1),\qquad
       \mathbb E R_r^p\le C L_n^{p-1} n^{-\eta_f}.           \tag{PR8}
$$
The last bound is unconditional by $0\le R_r\le2L_n$ and (PR4),(PR6).

Start at zero with count zero. At a visited $r\le J-l$ on $\mathcal R_r$ increase the count by one and advance $l$ steps. Otherwise advance one step, holding at $J$ once reached. At current count $a_0$ the conditional expectation of the next $|D|^p\Lambda^{-\mathrm{count}}$ is at least the present $|D_r|^p\Lambda^{-a_0}$ minus $C_2 R_r^p$ on advancing the count, by (PR8). On other moves this holds with no subtraction by conditional Jensen. This iteration is justified by partitioning on the visited index and the count, measurable at that index. In $J$ iterations each potential error is charged at most once. Except on the event in (PR3), at least $J/(2l)$ advances of the count occur, since such an advance accounts for at most $l$ qualifying indices, and no other move can pass one of those counted in (PR3). Thus
$$
  \begin{aligned}
     \mathbb E |D_0|^p
         &\le C L_n^p n^{-\eta_p}
         + \Lambda^{-J/(2l)}\mathbb E |D_J|^p
                       + C J L_n^{p-1}n^{-\eta_f}\\
         &\le C\left(n^{\zeta p-\eta_p}
                +n^{(\zeta-c_2)(p-1)}+J n^{\zeta(p-1)-\eta_f}\right),
       \quad c_2=c_Jc_1/(4l).
  \end{aligned}                                                  \tag{PR9}
$$
Indeed $|D_J|\le L_n$ and $\mathbb E|D_J|\le\nu'_1(1)+\nu'_2(1)\le C$, and $\log\Lambda\ge c_1(p-1)/2$. Choose $0<\zeta<\min(\eta_p/4,c_2/2)$ after (PR3) and (AO1), then obtain $\eta_f$ and take $1<p\le2$ sufficiently close to one for $\zeta(p-1)<\eta_f/2$. Thus $\mathbb E|D_0|\le C n^{-\alpha_0}$ for some $\alpha_0>0$.

By taking expectations and by conditioning on the first copy when both lengths are the same, respectively, we have
$$
 |\nu'_1(1)-\nu'_2(1)|\le C n^{-\alpha_0},\qquad
 \mathbb E_k |M_0-\nu'(1)|\le C n^{-\alpha_0}.
$$
Restoring the masses from (PR4) and §1 shows $|q_{k_1}-q_{k_2}|\le C n^{-\alpha}$ for all $n\le k_1,k_2\le2n$ and $\alpha=\min(\alpha_0,\eta_a,\eta_f)>0$, reduced if necessary. The sum of these bounds on the successive doubled intervals starting at $n$ is $O(n^{-\alpha})$. This proves existence of the limit and the first estimate in (PR1). Integrate a bounded report function against $M_0$, apply the second bound, and restore the same lost mass to obtain the second estimate. This proves the theorem.
