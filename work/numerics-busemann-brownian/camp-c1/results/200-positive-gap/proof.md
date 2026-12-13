# Ordinary visibility and the frequency of positive continuation gaps

Use (UM1) and (VS1), the near-age progression of [197](../197-slack-band/proof.md) with **exact shear**, and the same two experiments, slacks, depth $y_i$, cap $aN$ and full fresh boxes as there. Here $N=\log_2 k$ and $g>0$ is fixed in the range (NA1) of [192](../192-near-age-arms/proof.md). The time length of a cell is $T_i/8$ with grid origin zero. Use $\eta_0<b$ in (SB2), as small as needed in 194, with $0<b<g/2$. The two measures are not renormalized on retained cells. Put a flag on other ordinary outcomes, with full data. Write
$$
       a(\mathfrak h;I)=\mathcal L_{\mathfrak h}(Z\in I),\qquad
                         a(\mathfrak h)=a(\mathfrak h;\mathbb R)
$$
for the ordinary fresh density at a fixed report, including the meeting condition. This function is distinct from the cap coefficient $a$.

**Theorem.** For every sufficiently small fixed $a>0$ and every $\eta>0$, take $b>0$ sufficiently small. There are tests as in [199](../199-fresh-bracket/proof.md) and 197 and constants $Y<\infty,\alpha>0$ such that at large $k$ the following hold.
1. In either experiment except on probability or mass $C k^{-\alpha}$ at most $\eta N$ levels fail and at **every** passing level $y_i<aN$, in particular $g_i>A_i e^{-aN}$.
2. In the ordinary experiment except on probability $C k^{-\alpha}$ at all but $\eta N$ levels the tests pass and
$$
                            g_i\ge A_i e^{-Y}.                \tag{VG1}
$$

The cap can be fixed before the losses and geometric constants. These conclusions concern the actual gaps, so the inequalities for the gaps can be used for the same meeting or source with different spatial cells at the same time cuts. All constants are uniform on the chosen compact of labels.

## 1. Ordinary tests visible after a bounded refinement

We first record the missing estimate of [110, (U4)](../110-tests/proof.md). Use the interval labels of 197 at $i$, with radius $A_i e^{-b_i}$ and $1\le b_i\le aN$ integral. We can include ordinary tests so for some fixed lag $l\ge2$ the ordinary passing event at $i$ is contained up to null sets in a condition $\mathcal U_i$ visible at report $h_{i+l}$, and for every fixed admissible label at almost every $h_{i+1}$,
$$
     \mathcal L_{h_{i+1}}(Z\in4I_i,\ \mathcal U_i)
                              \le C_\epsilon e^{-(1-\epsilon)b_i}
                     \qquad(0<\epsilon<1).                  \tag{VG2}
$$
No condition on the realized array beyond $\mathcal U_i$ and the ordinary event in this integral is needed. This and all other tests can be imposed with any fixed loss in units of $N$ at a cost $O(k^{-c})$ in either applicable measure. They do not depend on $\epsilon$. At available indices use the estimates of 197 and 199 as well. In particular, if $i$ passes and $y_i<aN$, then
$$
   a(h_i;[Z-A_i e^{-y_i},Z+A_i e^{-y_i}])
                            \ge c_\epsilon e^{-(1+\epsilon)y_i}.        \tag{VG3}
$$
Indeed $e^{-y_i}=\min(1,g_i/A_i)$, so (FB1) gives this for $a$ small enough by $T_i\ge k^{1/2}$. Indices near the ends lacking the needed other levels can always be included in the allowed failures.

To prove (VG2) set $r=i+1$ and take a large fixed $j_0$ to be chosen. At $r>j_0$ write
$$
       T=T_r,\quad W=W_r,\quad A=A_r,\qquad
              D'_r=W_{r-j_0}/W_r .
$$
Thus $8^{j_0}\le D'_r\le C(j_0)$ by (SB1) and the chosen step. The original ordinary continuation prices, using an earlier common pin, satisfy on a required test
$$
             |R_Y(p)|\le C_* \sqrt{D'_r}
           \qquad (|s|\le2T,\ |X|\le D'_r).                 \tag{VG4}
$$
In fact the indicated sites lie within two earlier time units and four earlier width units at level $r-j_0$ by the grid bounds. Use (PM1) of [198](../198-price-meeting/proof.md) there on that fixed smaller window. Convert back to units of $A$ using $A_{r-j_0}/A=\sqrt{D'_r}$. Keep the earlier pin throughout. The constant $C_*$ is fixed before $j_0$ and the observation radius $D$. Such tests are imposed with the same allocated loss since each earlier level is used at most once.

In the actual ordinary weights impose (LT1) on $[-2T,2T]$, and the tests at zero and the translated lines in §2 of 199 giving connections from any exit of $H^+$ to positions within two of zero at time $h=T/8$, avoiding $H^-$. Also require a lower connection from there to the station $q_+$ nearest zero in $X$ at $2T$. These tests follow from [196](../196-slab-tests/proof.md) with fixed constants before $j_0,D$. Require the ordinary barriers of [194](../194-ordinary-barriers/proof.md). Increase $D$ to exceed every $D'_r+3$ as well as the lower requirements in 199, after fixing $j_0$. Then choose $l$ so the closed fresh box of each descendant at $i+l$ lies strictly in $H^-$ at level $r$ by the scale ratios and center bounds.

Consider any change inside that descendant with a meeting still in the descendant cell. On either new selected path take $p'$ the last contact after and including the meeting with $H^+$, and $p''$ the last contact with the temporary box $|s|\le2T,|X|\le D'_r$. Since $D'_r$ is large, $p''$ is at or after $p'$. The site $p'$ is an exit and the path through the avoiding connections to $q_+$ is available in the changed array. From $p'$ onwards the selected path uses unchanged weights, since after $p'$ it is outside $H^+$ (or above its upper time cut). Therefore
$$
          e(\pi|_{[p',p'']})+R_Y(p'')\ge -C'+R_Y(q_+)
$$
for fixed $C'$. Here the left continuation is bounded above using the old unrestricted continuation. The portion between contacts stays in $|y|\le7M$ by the old barriers applied to this changed array, because both contacts are inside $|y|\le3M$. This allows (LT1) on the old weights even if the path leaves the temporary box and returns. Its diameter is at most $C''\sqrt{D'_r}$ by (VG4) and the fixed starting window of $p'$. Now choose $j_0$ large enough that this forces the entire portion within $|X|\le D'_r-3$. Hence $p''$ is on the upper cut. In particular both new selected paths lie in this window throughout $[T,3T/2]$.

Finally on that strip require the pair assertion of [170 §4](../170-intervals/proof.md) for disjoint geodesics with this bound, including its acceptance tests. One can use the common fixed window of radius $\sup D'_r-2$ with its enlargement by two inside the fresh observation box. This portion precedes the original terminals and is after the descendant and meeting, so the two paths are disjoint and every counted tube site there is unchanged in the new draw. Thus any such new realization has a listed tube occupation including its endpoint windows and acceptance events. These strip assertions have arbitrary small failure before selection and hence the claimed frequency as in 197.

Call the combined ordinary requirements at $r$ just constructed $\mathcal T_r$, including the use of the earlier price test. Take $\mathcal U_i=\{\mathbb P(\mathcal T_{i+1}\mid h_{i+l})>0\}$ off flags, and require $\mathcal T_{i+1}$ for ordinary passage at $i$. This gives the asserted inclusion. At a report where this probability is positive there is a witness array with the same descendant report. Every other ordinary realization with that report thus satisfies the tube conclusion, since only the descendant interior can change.

At fixed $h_{i+1}$ integrate in the full ordinary fresh law. A specified occupied pair gives equality of each terminal height with its own maximum constrained through the corresponding tube and windows. After conditioning on all but the counted left tube sites, the right constrained maximum is fixed. The left one uses the restricted kernel with prefix and suffix offsets fixed by the conditioning. Its acceptance event holds, and $Z\in 4I_i$ puts it in a fixed interval given the conditioning data. Apply (IB9) of 170 with $T=T_{i+1}$ and normalized radius $4(A_i/A_{i+1})e^{-b_i}$. This radius is above the threshold at the chosen small $a$, with radii larger than one covered by a constant. Infeasible constraints cannot contribute. Sum over the bounded list of pairs. This proves (VG2) including after disintegrating the possible null sets, since the occupation statement concerns all ordinary realizations on $\mathcal U_i$ almost surely, and we use a finite family of labels at each $k$.

## 2. First depth and the cap

Here we verify the counting argument of [111](../111-frequency/proof.md) on this progression. The loss estimate on the full tests in §1 is a fixed power. All probability bounds below on prescribed jumps will use the fixed-exterior conclusions and do not multiply the loss probability by an inverse density.

Fix a small $\beta<a/4$ and a small $\delta>0$. Work with at most $\delta N$ failures and the bound (SB3) for the passing subsequence
$$
             i_1<\dots<i_J,\qquad d_h=i_{h+1}-i_h.
$$
The discarded terms cost some power in the two measures. Take $\delta$ much less than the lower bound on $m/N$. We have $\sum_{h<J}(d_h-1)\le\delta N$. The number of possible cells at any level $i+1$ for $i\le1+\delta N$ in the retained part is at most
$$
                           C\exp(C_1(b+\delta)N).            \tag{VG5}
$$
Indeed the top duration is within a fixed factor of $t_* k^{-b}$ and the top width at least $c k^{1-b}$ by (G2). The time and moving-position spans in (SB2) are bounded by $C t_* k^{\rho\eta_0/4}$ and $C k^{1+\eta_0}$, with $\eta_0<b$. The grid refinement at the next levels costs at most $e^{C_{\rm grid}(1+\delta N)}$ by 197. In particular $C_1$ can be fixed independently of $b$ and the test constants.

If $y_{i_1}\ge\beta N$, then (SB4) at that index after summing over the bounded list and over the depth labels gives a bound $C e^{-\beta N}$ per cell at the next level. The exterior is integrated with its product probability and the pinned initial law. By (VG5) and a sum over possible first indices this event costs a power when $C_1(b+\delta)<\beta/4$. Take $y_{i_1}<\beta N$ henceforth.

For fixed $i<j$ and depth labels $b_1,b_2\ge0$ with $b_2\ge1$, in either measure the cost that both pass with these integer parts and $y_i<aN$ is at most
$$
            C_\epsilon \exp((1+\epsilon)b_1-b_2+
                                       C_{\rm grid}(j-i)).   \tag{VG6}
$$
By (VG3) the ordinary density at $h_i$ must be at least $c_\epsilon e^{-(1+\epsilon)(b_1+1)}$. At $j+1$ the conditional fresh upper cost is $C e^{-b_2}$ by (SB4) and the interval inclusion for some label. Extend the earlier report to $j+1$ using (U1) of 110 with total cost at most $e^{C_{\rm grid}(j+1-i)}$. In integrating the remaining cell count and exterior at $i$ bound the indicator of that necessary density threshold by $c_\epsilon^{-1} e^{(1+\epsilon)(b_1+1)}a(h_i)$, whose integral is at most the prefactor. This proves (VG6) without any displaced lower density.

For a first hit of the cap consider the consecutive passing transitions starting at the last previous depth below $aN/2$. The positive jumps have sum at least $aN/2$, are changes of raw gap by (SB1), and have final depths at least $aN/2$. Thus there are at most $R=1+\lceil 2C_*/a\rceil$ by (SB3), where now $C_*$ is its constant. Their total length is at most $R+\delta N$. Choose $C_{\rm grid}\delta<a/16$ initially and $\epsilon C_*<a/16$ after the tests have been chosen. Summing
$$
       \lfloor y_{i_{h+1}}\rfloor-(1+\epsilon)\lfloor y_{i_h}\rfloor
                       -C_{\rm grid}d_h
$$
over the positive jumps gives at least $aN/4$ at large $k$. At least one has this excess divided by $R$. Apply (VG6) to that pair, summing the polynomial number in $N$ of possible pairs and their depth labels. This costs a power of $k$ and proves the first claim for $\delta<\eta$. The bound on $\delta$ used here does not depend on $R$.

## 3. Ordinary jumps

For the remainder work in the ordinary law where all passing depths are below the cap. Declare jumps $y_{i_{h+1}}-y_{i_h}>K$ large for $K\ge3$. Fix an ordered list of such transitions $(u_s,v_s)$, $1\le s\le q$, with $u_{s+1}\ge v_s+l$. Prescribe the depth labels $b_s,b_s'$ and the interval labels at $v_s$ including their validity, and use $I_s$ for the resulting intervals at these indices. The probability of the prescription on the retained outcomes is at most
$$
       \prod_{s=1}^q C_\epsilon\exp\big((1+\epsilon)b_s
                    -(1-\epsilon)b_s'+C_{\rm grid}(v_s-u_s)\big).
                                                               \tag{VG7}
$$
To verify this take $4I_0=\mathbb R$. A necessary report event at $u_s$ is
$$
          B_s=\{a(h_{u_s};4I_{s-1})
                            \ge c_\epsilon e^{-(1+\epsilon)(b_s+1)}\}.
$$
Indeed the old $Z$ lies in $I_{s-1}$ when $s>1$, and
$$
       A_{u_s}e^{-y_{u_s}}=\min(A_{u_s},g_{u_s})
                                    \le A_{v_{s-1}}e^{-b'_{s-1}}
$$
by monotonicity and the absence of the cap. Thus the entire interval of (VG3) fits inside $4I_{s-1}$. The event $B_s$ is visible at $u_s$ because $I_{s-1}$ is known at $v_{s-1}+1$.

Let $P_s$ be the probability off the flag of all $B_j,\mathcal U_{v_j}$ for $j\le s$ with the single additional constraint $Z\in4 I_s$. Put $P_0$ equal to the probability off the flag. All earlier event requirements are visible at $u_s$. Apply the refinement integral to $v_s+1$ and then (VG2) to this last interval and event $\mathcal U_{v_s}$. It costs at most $C_\epsilon \exp(-(1-\epsilon)b_s'+C_{\rm grid}(v_s-u_s))$ per report at $u_s$. Bound the remaining indicator of $B_s$ by
$$
        c_\epsilon^{-1} e^{(1+\epsilon)(b_s+1)}
                                         a(h_{u_s};4I_{s-1}).
$$
The integral with this density and the earlier events recovers precisely $P_{s-1}$. This proves (VG7) by multiplication, since the prescription implies the events of $P_q$. In particular the estimate (VG2) is used on the entire ordinary event visible after refinement, irrespective of the weights still to be resampled.

Separate the large jumps by their order among large jumps modulo $l+1$. This gives the required separation within each class. For any $\tau_0>0$ and sufficiently large $K$, except on probability $C k^{-c}$ each class satisfies
$$
        \sum_s \big(y_{v_s}-y_{u_s}
                         -C_{\rm grid}(v_s-u_s)\big)\le\tau_0 N .
$$
In fact $q\le C_* N/K$, $\sum_s(b_s+b'_s)\le C_* N$ by (SB3). A violation gives upper probability in (VG7) for each prescription of at most
$$
        \exp(-\tau_0 N+\epsilon C_*N+(1+\log C_\epsilon)q).
$$
Use $\epsilon C_*<\tau_0/4$. The number of ordered endpoint lists is at most $\binom{m}{2q}$, the number of depth lists at most $\binom{\lfloor C_*N\rfloor+2q}{2q}$ and the interval labels cost at most a fixed constant to power $q$. Their joint logarithm is $o_K(1)N$ by the elementary binomial bound, uniformly for $q\le C_*N/K$. Take $K$ large enough that this and $(1+\log C_\epsilon)q$ together cost at most $\tau_0 N/2$, then sum over $q$ and the fixed number of classes. Thus
$$
    \sum_{\rm large}(y_{i_{h+1}}-y_{i_h})
             \le \big((l+1)\tau_0+C_{\rm grid}(\delta+C_*/K)\big)N ,
                                                               \tag{VG8}
$$
using the skipped indices only once in total.

## 4. Counting levels

Telescope $(y_{i_h}-Y_0)^+$ along the passing subsequence for a large constant $Y_0$. At an unchanged raw gap starting at depth at least $Y_0+c_0$ it decreases by at least $c_0$ by (SB1) and absence of the cap. At changes with positive contribution and depth increase at most $K$ the final depth exceeds $Y_0$, so by (SB3) the total of such contributions is at most $K C_* N/Y_0$. Use (VG8) for the rest. The number of unchanged transitions starting at such high depths is therefore at most
$$
       c_0^{-1}\left[\beta+(l+1)\tau_0+
                C_{\rm grid}(\delta+C_*/K)+K C_*/Y_0\right]N.
$$
Changes with starting depth larger than $Y_0$ number at most $C_* N/Y_0$. Include the last passing level and at most $\delta N$ failed levels.

Choose $\beta$ first small relative to $a$ and $c_0\eta$, then $b,\delta$ sufficiently small for §2 and for the terms just involving $\beta,\delta$ to cost less than $\eta N/3$. Take all the tests and constants including $l,C_*$ at this loss. Choose $\tau_0$ small for that lag, the auxiliary $\epsilon$'s as in the estimates, then $K$ sufficiently large and $Y_0$ sufficiently large, making the total at most $\eta N$ at large $k$. This proves (VG1) with $Y=Y_0+c_0$. All discarded errors have a positive power of $k$, which can be decreased for their finite sum. $\square$
