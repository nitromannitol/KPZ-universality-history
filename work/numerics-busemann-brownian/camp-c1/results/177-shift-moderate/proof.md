# Spatial shifts through an ordinary continuation

Use the setting and the shift error $E_a(m)$ in [176](../176-shift-large/proof.md). In addition assume (UM1) of [139](../139-one-moment/proof.md) on an open set, working locally uniformly there as in [161](../161-conditional-motion/proof.md). In this result all uses of (UM1) and its consequences are for the law being tested. Set $l=|a|\ge1$, and choose $p>4$ in the range of 161.

**Theorem.** There exists $q_1>2$ such that
$$
          \frac1N\sum_{0\le m<N}\mathbb E |E_a(m)|^{q_1}
                              \le C l^{q_1/2}               \tag{MS1}
$$
for all integers $N\ge1$ and shifts of either sign. The input profile at the cut is stationary with mean slope $d$. In particular the estimate is still averaged over the continuation. There is no supremum over prescribed potential lists.

The proof first gives an estimate for counting failed local tests along a selected path. It then uses comparisons on a family of increasingly long time intervals to make the tests local. A comparison confined to a strip will be used only when the relevant piece of the selected path is contained in that strip.

## 1. Testing a path at intermediate times

End a stationary path at station zero at time zero by translation. Read it toward increasing age, choosing the lower station parent on ties. Write $i_m$ for its station at age $m$, $y_m=i_m+vm$ for its transverse position, $v=v(d)$. Write $W_s=A_s^2$ for the scale from (G1) of [96](../96-geometry/proof.md). For integer $s\ge1$ and $w\ge c W_s$, $w\ge1$, divide the transverse line into bins $[bw,(b+1)w)$ indexed by $b\in\mathbb Z$. Suppose at each $m,b$ an event $B_{m,b}$ of probability at most $\rho\le1$ uses only weights at ages in $[m,m+C_0s]$ within distance $C_0 w$ in transverse position from this bin. The events are deterministic functions of the indicated weights. With $b(y)=\lfloor y/w\rfloor$,
$$
        \mathbb E\sum_{0\le m<N}\mathbf1_{B_{m,b(y_m)}}
                                  \le C N\sqrt \rho .        \tag{MS2}
$$
In particular a path can select the sites based on the full infinite field.

First take $M\ge1$ intervals $[(j-1)s,js]$ and let $d_j$ be the transverse diameter on that interval in units $W_s$. For some $q>2$ we have
$$
       \mathbb P\left\{\sum_{j=1}^M d_j>t\right\}
                   \le C(\sqrt M/t)^q,\qquad t\ge C_1 M .
 \tag{MS3}
$$
Here are the tail details using [164 §§1–3](../164-grid-travel/proof.md). Apply (GT4) in forward arriving time, so the path ends at the prescribed station. In those bounds use bins of width $W_s$. For an endpoint bin list the sum of the exponential-tail variables $U$ has exponential moment bounded by $C_\theta^M$ by independence on different intervals. The last bin of the list is zero. Sum over lists from this end as in §3 there. With $V$ the sum of absolute differences in successive bin indices, except with probability $C e^{-c t}$ every such sum is at most
$$
                  C_2 M+(c_0/4)V+(c_0/8)t .
$$
Indeed multiply the exponential Markov estimate by the added factor $\exp(-\theta c_0 t/8)$ and choose $C_2$ large enough for the remaining geometric sum, where $c_0$ is from (GT4). The weight excesses are controlled by (GT6) with the origin at the terminal cell, since all ranges of bins visited on the intervals form a connected set with at most $C M+\sum d_j$ sites. Apply (GT6) at successively doubled integers starting at $\lceil t\rceil$. On $\sum d_j>t$ and except for probability $C t^{-2-c'}$, the whole excess is at most $(c_0/4)\sum d_j$ by taking $\eta$ sufficiently small and $C_1$ large. Thus by (GT4), $V\le M+\sum d_j$ and additivity, on this event the centered path score $R_d$ satisfies $R_d/A_s\le-c_3 t$, increasing $C_1$ if needed. All these estimates are for the same path on the full interval. By (CM1) of 161 for a unit end window, $\|R_d\|_q\le C A_{Ms}$ for any $2<q<\min(3,p/2)$. Since $A_{Ms}/A_s\le C\sqrt M$ by (G2), decreasing $q$ also below $2+c'$ proves (MS3). The bounds (GT4)–(GT6) used here concern one fixed duration per interval, and apply for all $s\ge1$. Bounded $s$ can also be dealt with by the deterministic diameter bound.

For a fixed residue of $m$ modulo $s$ take $M=\lceil N/s\rceil$. Use the cells $(j,b)$ with $m\in[(j-1)s,js)$ of this residue, taking absent tests to be empty. The path visits a connected set of cells through $(1,0)$ with size at most $L=C_4(M+\sum d_j)$, using the full bin range including both ends in each interval, now at width $w$. Increase $C_4$ so $L\ge M$. Color the cells by residues of $j,b$ modulo a fixed sufficiently large integer for independence of tests in each color. For a color let $J$ count visited cells with a failed test (the event $B_{m,b}$). As in the traversal proof of (GT6), for $k\ge1$ and $R\ge1$,
$$
       \mathbb P\{J\ge k,\ L\le R\}\le
                              \big(C(R/k)^2\rho\big)^k .    \tag{MS4}
$$
In fact a traversal of length at most $2R$ determines a list of $k$ distinct sites with total coordinate increments in absolute value at most $2R$. The number of lists from the given origin is at most $4^k\binom{\lfloor2R\rfloor+2k}{2k}$ for $k\le R$ and we use the independent test probabilities. At $k>R$ the event is empty.

For $\rho>0$ put $x=M\sqrt\rho$. If $x\ge x_0$ for a small fixed $x_0>0$, use the trivial count of terms for $k\le C_5 x$, then take $R=c_5 k/\sqrt\rho$ for larger $k$, with $c_5$ small and $C_5$ large. In (MS4) the bound is at most $2^{-k}$, and by (MS3) the remaining probability is at most $C(\sqrt M\sqrt\rho/k)^q$. Their sum is $O(x)$, since $\sqrt M\sqrt\rho\le x$ and $q>1$. If $x<x_0$, take $R=k\sqrt M\,\rho^{-1/4}$, which is at least $k M/\sqrt{x_0}$. The two bounds are now $(C x)^k$ and $C k^{-q}\rho^{q/4}$. Take $x_0$ sufficiently small for the first series and for applicability of (MS3). Both sums are at most $C x$ since $q>2$. The case $\rho=0$ is immediate by countability. Thus $\mathbb E J\le C M\sqrt\rho$. Summing the colors and the at most $\min(s,N)$ residues proves (MS2), including $s>N$.

## 2. Scales for a moderate error

Consider
$$
       z_0\le z\le h_0\sqrt l,\quad h=z/\sqrt l,\quad
       \Delta=m(d,h),\quad s=\lceil l/\Delta\rceil,\quad
       s_j=2^j s,\quad w_j=s_j\Delta .
 \tag{MS5}
$$
Here $m(d,h)$ is the velocity spread in (UM2) of 139, and $z_0$ is large, $h_0$ small. We have $w_0\asymp l$, $w_j\ge c W_{s_j}$ by (G1)–(G2) since $s_j\ge h^{-2}/\Delta$. In fact $s_j h^2\Delta\asymp 2^j z^2$.

We record explicitly the deviation bound used with nearby tilts. Fix a sufficiently large constant $H$, with $h_0$ small depending on it. For $|e-d|\le Hh$ and $0<r_0\le h$, the spread $m(e,r_0)$ lies between $c_H(r_0/h)^\beta\Delta$ and $C_H(r_0/h)^\alpha\Delta$ by (UM2), extending the interval by fixed factors by doubling. Here $0<\alpha\le\beta$. At duration $S=s_j$ or $2s_j$ let $z'=r_0\sqrt{S m(e,r_0)}$. For $z'$ sufficiently large a stationary selected path at slope $e$ from a prescribed output stays within
$$
             C S m(e,r_0)
 \tag{MS6}
$$
of the line through the output of velocity $v(e)$, except with probability at most $C(z')^{-p}$. Indeed $r_0 A_S(e)$ is at least the required large constant by (G2) with time ratio $(z')^2$ above $r_0^{-2}/m(e,r_0)$. Thus (CM5)–(CM7) of 161 apply at that parameter. The upper bound on $r_0$ there is ensured by shrinking $h_0$. The constant in (MS6) is uniform over a fixed enlarged compact.

## 3. Local tests for the displacement of a selected path

At a cut of age $m$ write
$$
           Y(t)=y_m-y_{m+t}
                 =i_m-i_{m+t}-vt,\qquad t\ge0 .
$$
We show that the expected fraction of $0\le m<N$ where
$$
                         \max_{0\le t\le s}|Y(t)|>C_6 w_0
 \tag{MS7}
$$
is at most $C z^{-p/2}$. For each sign $\sigma=\pm1$ set
$$
          e_j=d-\sigma(1+2^{-b j})h,\qquad
          q_j=\sigma(v(e_j)-v),\qquad j\ge0 .
$$
Take $b>0$ small. We have $q_j\asymp\Delta$ and
$$
            q_j-q_{j+1}\ge c_b 2^{-\beta b j}\Delta
$$
by applying (UM2) at the midpoint of the intervening interval. Choose a small $a_0>0$ with $(2+\beta)a_0<1/2$, then $b$ sufficiently small that $\lambda=\beta b<\alpha a_0$ and $\lambda<1/4$. Put $\delta_j=c_*2^{-\lambda j}$ with $c_*$ sufficiently small so $(q_j-q_{j+1})s_j\ge100\delta_j w_j$. In these choices $H$ may be taken at least 3.

For this sign, mark a crossing at scale $j$ if
$$
                  \max_{0\le t\le s_j}\sigma Y(t)>q_j s_j .
$$
There are almost surely only finitely many such crossings at each cut, by the interior direction of the selected path from 117 and [149](../149-strict/proof.md). If either sign crosses at $j=0$, there is a largest $j$ at which at least one sign crosses. Then
$$
                   |Y(t)|\le C_7 w_j,\qquad 0\le t\le 2s_j ,
 \tag{MS8}
$$
by failure to cross in either sign at $j+1$. This use of the last crossing permits local tests.

Fix a bin $b'$ of width $w_j$ for $y_m$ and a sign. Subdivide it into at most $C/\delta_j$ intervals of length at most $\delta_j w_j$. For each such interval require the existence of the following comparison path over $0\le t\le 2s_j$, evaluated entirely in the strip within $C_8 w_j$ of the bin in the transverse coordinate. If the midpoint of the small interval is $\bar y$, launch at age $m$ at the nearest station with transverse position $\bar y-\sigma 6\delta_j w_j$. Require that at each $t$ the comparison position $\widetilde y(t)$ satisfy
$$
    |\widetilde y(t)-(\bar y-\sigma 6\delta_j w_j
                         -(v(e')-v)t)|\le 2\delta_j w_j,
             \qquad e'=d-\sigma(1+\tfrac12(1+2^{-b})2^{-b j})h .
 \tag{MS9}
$$
The path is required to be the leftmost maximizing path between its own endpoints **in this strip**, that is, at every time it occupies the lowest station among such maximizers. There is no prescribed earlier station. The tilt $e'$ lies between $e_j$ and $e_{j+1}$. By the same intervening-interval bound, decreasing $c_*$ further ensures that $q'=\sigma(v(e')-v)$ is below $q_j$ and above $q_{j+1}$ by at least $40\delta_j\Delta$ on each side. Take $C_8$ large for (MS8) and the full tube (MS9).

A stationary path at label $e'$ supplies the required comparison whenever it stays in the tube. Its selection is by the lower parent, hence it is leftmost between its endpoints by the splicing argument of [104 §2](../104-reports/proof.md). Confining to any strip containing the selected path preserves this property and the optimal value. Rounding costs less than $\delta_j w_j$ by taking $z_0$ large. Use (MS6) with $r_0=c'2^{-a_0 j}h$ for a small fixed $c'>0$. The bound on the displacement there is at most $\delta_j w_j$ by $\alpha a_0>\lambda$ and the upper spread bound. Moreover
$$
         (z')^2\ge c\, 2^{(1-(2+\beta)a_0)j} z^2
                         \ge c\,2^{j/2}z^2 .
$$
Thus the probability of a failed test at this bin in either sign, including all the small intervals, is at most
$$
                     C\,2^{-(p/4-\lambda)j} z^{-p}.
 \tag{MS10}
$$
The event tested is existence of finite paths with the stated strip properties. Stationary fields are used only to estimate the probability. In particular the event is measurable in the indicated strip and layers.

At a last crossing in sign $\sigma$, take the interval containing $y_m$. In the coordinate $\sigma(y_m-\widetilde y(t))$ the comparison starts strictly above zero, stays within $3\delta_j w_j$ of $6\delta_j w_j+q' t$, and is strictly below $\sigma Y(t)$ at the time of the indicated exceedance by $t\le s_j$. It is strictly above $\sigma Y(2s_j)$ by absence of the next crossing. With the unit steps there must be a meeting on each side of the exceedance. Both pieces lie in the strip by (MS8)–(MS9). Between the two meetings they are leftmost maximizing paths in that strip. This is impossible since they differ at the exceedance. For this argument, subpieces of a leftmost maximizer are leftmost with their own endpoints, by replacement in the same strip. Existence and uniqueness of the leftmost path follow by taking the pointwise minimum of maximizers between fixed endpoints, using exchanges between meetings, or by tracing lower maximizing parents from the end. The actual selected path on this piece is leftmost by the same splicing argument as for the comparison.

Consequently the bin of $y_m$ must fail a test at such a $j$. Apply (MS2) at $s_j,w_j$ and sum the square roots of (MS10), which are summable since $p/4>\lambda$. Taking $C_6$ larger than both $q_0/\Delta$ proves the stated estimate for (MS7).

## 4. A local comparison for the cost of a shift

For a fixed width-$w_0$ bin $I$ at age $m$ take the output window of stations at that cut within transverse distance $2w_0$ of $I$, and the input window at age $m+s$ within transverse distance $(C_6+2)w_0$ of $I$. Let $K^*$ be the centered kernel from the latter to the former, charging arrivals and constrained to the strip of radius $C_9 w_0$ about $I$. Require all communication in this rectangle of endpoints and
$$
       |K^*(i,j')-K^*(i,j)|\le C_{10} z\sqrt l
 \tag{MS11}
$$
for every such input $i$ and both outputs $j,j'$ in the window with $|j-j'|\le l$.

We verify failure probability at most $C z^{-p}$ for this local test. Use stationary paths from the two extreme outputs for each of the two labels $e=d\pm Hh$ with large fixed $H$. By (UM2) the velocities differ from $v$ by at least $c H^\alpha\Delta$ in the appropriate direction. Indeed apply the upper ratio bound from $Hh$ to $h$ and the one-sided lower comparison at scale $Hh$ with absolute constants. Choose $H$ so the characteristic displacements relative to the moving frame over the interval exceed $(2C_6+20) w_0$. The upper comparison is a fixed multiple of $w_0$ as well. These choices precede taking $h_0$ small and $z_0$ large. By (MS6) at $j=0$, $S=s$, $r_0=c_H h$ with a sufficiently small constant, the four paths stay within $w_0$ of their respective lines except with probability $C z^{-p}$. Thus with $C_9$ sufficiently large they all stay inside the strip. By order at each label all selected paths from the output window stay there, and their input stations are strictly to the left of the entire input window at the faster velocity, strictly to the right at the slower one. For communication one may use rounded linear interpolation, since $w_0/s=\Delta$ is uniformly small by shrinking $h_0$ and the velocities stay in an interior compact.

Let $j<j'$. At the faster velocity the selected path to $j'$ crosses a constrained maximizer from $i$ to $j$. Exchanging at a meeting gives a path from $i$ to $j'$ in the strip, and the other path, with its stationary starting height, scores at most the stationary height at $j$. Thus $K^*(i,j')-K^*(i,j)$ is at least
$$
              Z_e(j',-m)-Z_e(j,-m)+(e-d)(j'-j).
$$
At the slower velocity exchange using the selected path to $j$ to get the corresponding upper bound. The two centered oscillations on the output interval are at most $C z\sqrt l$ except with probability $C z^{-p}$ by [160, (FM2)](../160-four-plus/proof.md) and $w_0\asymp l$. The tilt cost is at most $H h l=H z\sqrt l$. This proves the probability claim. As in §3 only the constrained kernel test is imposed, independently of any auxiliary profiles.

Apply (MS2) to the failures of (MS11), using the bin of $y_m$. If (MS7) does not occur, the selected piece from age $m+s$ to age $m$ stays inside the strip and attains $K^*$ between its endpoints. Its earlier station $i=i_{m+s}$ is in the input window. The output $i_m+a$ is in the output window since $l\le w_0$. By the variational update,
$$
 \begin{split}
     E_a(m)&\ge H_{i_m+a}(-m)-H_{i_m}(-m)-ad\\
            &\ge K^*(i,i_m+a)-K^*(i,i_m).
 \end{split}
$$
The first inequality tests the original winning station of the future continuation, the second uses the common earlier height and the centered planes. Thus the averaged probability of $E_a(m)<-C z\sqrt l$ is at most $C z^{-p/2}$. Use the sign switch from 176 for the other tail.

Together with (LS2) in 176 this gives
$$
      \frac1N\sum_{0\le m<N}\mathbb P\{|E_a(m)|>C z\sqrt l\}
               \le C z^{-\min(p/2,2+\delta)},\qquad z\ge1 .
$$
Use (LS2) at $u=z\sqrt l$ with $c=h_0$ above the range in (MS5), enlarging the common threshold constant as needed, and increase constants below $z_0$. Integration gives (MS1) for any $2<q_1<\min(p/2,2+\delta)$. $\square$
