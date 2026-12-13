# Counting changes of continuation slacks from a later cut

Use **(UM1)** and **(ST4)** as in [244](../244-window-bridge/proof.md), with its parameters $a_*,\beta_*,b,g,\eta,\sigma$, and $b<g/2$. Take a full decreasing progression on (LC1) with fixed large step $L$ giving both time and width ratios at least eight, using indices $i=1,\ldots,m$ and scales $T_i,W_i,A_i$. Use $M=\log_2 k$, $N=\log_2 M$. We have $c_g N\le m\le C N$ for large $k$ with the lower bound independent of $b<g/2$, and
$$
                c_0(j-i)\le \log(A_i/A_j)\le C_0(j-i)
                                               \quad (i<j).       \tag{RC1}
$$
Take the grids, full fresh boxes and reports of [197](../197-slack-band/proof.md), including the exact time cuts and allowing the principal grids of [202](../202-principal-reports/proof.md) with vanishing shear errors on the retained region. Retain the first cells meeting
$$
  t_* M^{-\sigma/4}\le-t\le t_* M^{\sigma/4},\qquad
                               |y|\le k M^{\eta/2}              \tag{RC2}
$$
and all descendants. These satisfy (WB2) for large $k$ and suffice by (RA1) of [238](../238-relative-age/proof.md) at cost $C M^{-c}$. We can take fixed-factor enlargements of (RC2). Their number, including all refinements, is polynomial in $M$ by (G2). For both grids the refinement count over $j-i$ steps is bounded by $\exp(C_{\rm grid}(j-i))$. Use a deterministic earlier pinned profile at e.g. age $\lceil k^6\rceil$. The product refinement of [110](../110-tests/proof.md), (U1), applies since descendant fresh sets nest and the two marks of its sources belong to those sets.

Use $t_i=t_{c_i}+2T_i$ and the slacks of [108](../108-slacks/proof.md), (S9). Thus $Z$ is the raw height of $F$ minus that of $G$, $\Delta$ the corresponding continuation difference at a station $l$ omitting that site's weight, and
$$
 \ell_i=\Delta(t_i,l_F(t_i))-Z,\quad r_i=Z-\Delta(t_i,l_G(t_i)),\qquad
   g_i=\ell_i+r_i,\quad y_i=\min(aN,(\log(A_i/g_i))^+).
$$
Here $l_F,l_G$ follow the selected paths. Impossible crossed continuations have infinite slack and the depths at zero and infinite gap are $aN$ and zero respectively. The slacks are nonnegative and nonincreasing with $i$ since prescribing the selected prefix of one path then optimizing to the other terminal loses exactly that slack in the raw height.

**Theorem.** Choose $0<a<\beta_*(\log 2)/4$. For either experiment and any fixed $\lambda_1>0$, except on probability and mass $C M^{-c}$, all but $\lambda_1 N$ indices pass tests as in 197 including the good levels of 108, using the pair selection of [170 §4](../170-intervals/proof.md). We have both conclusions below.

1. Simultaneously over subsequences $i_1<\dots<i_J$ of passing levels, with $\mathcal C=\{h<J:g_{i_h}>g_{i_{h+1}}\}$,
$$
       \sum_{h\in\mathcal C}(1+y_{i_h}+y_{i_{h+1}})\le C_* N .    \tag{RC3}
$$
2. At a passing $i<m$ with $y_i\ge1$ put $b_i=\lfloor y_i\rfloor$. There is a label from a bounded list with $Z\in I_i$, the interval of radius $A_i e^{-b_i}$ centered at a number specified by that label and $h_{i+1}$. For any fixed label, depth $1\le b_i\le aN$ integral and report $h_{i+1}$,
$$
   \mathcal L_{h_{i+1}}(Z\in4I_i,\ i\text{ passes})
   +\mathcal D_{h_{i+1}}(Z\in4I_i,\ i\text{ passes})\le C e^{-b_i}.
                                                               \tag{RC4}
$$
Here the integrals include the ordinary meeting or the displaced success in the cell. The test $i$ passes in this bound uses the local requirements, including a test at $i+1$. It does not require that (RC3) hold. The cap coefficient can be fixed before the loss, the test constants and $b$.

## 1. Tests

Use the old arm bound in [246](../246-new-prices/proof.md) through $4T_i$ for communication and confinement in both strips $[2T_i,3T_i]$ and $[T_i,3T_i/2]$ in local time. Require the pair selection of 170 on both strips at this fixed window. This uses part 3 of 246, taking its ordinary product failure arbitrarily small. Require the tests for (EU2) at $i+1$ by [243 part 2](../243-local-comparisons/proof.md), charging the final index to the loss. All such requirements can be imposed together with 247. On both strips the selected paths are disjoint because they are strictly after the first meeting in the ordinary case and strictly after the forced two marks in the displaced case. In the latter case intersection would permit a common prefix by exchange.

The interval construction and (RC4) follow directly as follows. Take the gap between the occupied pair's two input windows on its subinterval of $[T_i,3T_i/2]$, with intermediate station nearest the midpoint. The deterministic label identifies this cut and station. It is earlier than $t_i$, so both selected stations there have feasible continuations to both terminals, and the intermediate one does also by order. At it $\Delta$ differs from $Z$ by at most $g_i$ by monotonicity in station and the slack bounds along the paths. Use its value for the center of $I_i$, defaulting to zero for infeasible unused labels. The cut is later than the finer fresh box, making this exterior data. Use (EU2) of [188](../188-exterior-upper/proof.md) at $i+1$ with normalized radius $4(A_i/A_{i+1}) e^{-b_i}$. The scale ratio is bounded, the error $W_{i+1}^{-\kappa}=o(e^{-aN})$ since $W_{i+1}\ge c k M^{-g}$, and radii above one use the total bound. This gives (RC4).

## 2. A deterministic list of starting sites

We cannot afford a union over the sites inside a cell. Instead put
$$
        u=2^{\lfloor\log_2 t_*-a_* N\rfloor},\quad w=W_u,\quad
                  t'=t_{c_m}+T_m/2 .
$$
Thus $u/T_m\to0$. The three cuts $t'-u,t',t'+u$ are strictly after the actual center and before **all** $t_i$, with margins a fixed multiple of $T_m$. Take a deterministic grid at $t'$ of mesh $\lfloor w\rfloor$ covering $|y|\le R_*+2w$, including also the right neighbor of each station. Over every candidate finest cell and both grids this list has polynomial size in $M$ by (G2), $w\ge c k M^{-a_*}$.

We claim that, except on probability and mass $C M^{-c}$, for either of the selected paths there is a single site $z$ on its list such that the selected prefix through $t'+u$ can be replaced by one using $z$ at cost at most
$$
             E_0=A_* M^{-\beta_*}=o(A_i e^{-aN})\quad
                                              \text{for every }i . \tag{RC5}
$$
Indeed use the actual confinement of [242](../242-global-locality/proof.md) and the actual marks and ages on its tests. Start (LC3) at the path's site on $t'-u$ in the direction of its own terminal. The whole remaining path is ordinary and leftmost on each subinterval. Its start satisfies (LC2) and there is at least $t_*M^{-\sigma/2}/4$ duration by (RC2) and $\sigma<b$. For the index of $u$ use the enlarged band of 244 §2, with $g$ there replaced by $3a_*/2$. Thus the displacement over these $2u$ steps is at most $C M^\theta w$ for any small fixed $\theta>0$.

Choose a grid station within $2w$ of the starting moving line or its neighbor, with weight at least $-U$ by the pair exclusion of [240](../240-short-pieces/proof.md). Use 244 §1 for both links of length $u$ through it, omitting both endpoints on each link with full plane cost. Restore this middle weight. The outer endpoint weights cancel when comparing with the old segment, whose upper cost with these endpoints omitted is bounded there as well. The total loss is at most
$$
                    C M^{(P+2)\theta} A_u+U
$$
for fixed $P>3/\xi$, with $\theta$ small as required there. Since $A_u/A_*\le C M^{-\xi a_*/2}$, take $(P+2)\theta<\xi a_*/4$. This gives the first bound of (RC5). Its second follows from $A_i\ge c A_* M^{-g/2}$ and $g<\beta_*$ with $a/(\log 2)<\beta_*/4$.

This replacement is used only for candidate values, with all membership in tubes later than $t'+u$ retained. In particular, if a continuation prescribing this selected prefix loses at most $g_p$ relative to some terminal height, it gives from $z$ a candidate within $g_p+E_0$ of the unrestricted maximum from $z$ to that terminal, with $z$ uncharged. To see this, attach the same replaced prefix up to and including $z$ before every such unrestricted path. Its resulting score cannot exceed the actual terminal height. This removes the earlier weights, the marked variables and the precise starting site inside the center cell from all near-equality comparisons.

## 3. Multiplication of the tube bounds

Consider a change with $h>1$, $p=i_{h-1},\,i=i_h,\,j=i_{h+1}$. If $\ell_i>\ell_j$, follow an optimal continuation $C$ from the selected left station at $t_j$ to $G$, taking the selected right path after their first meeting. By order $C$ is weakly to the left of that right path. Throughout the strip $[2T_i,3T_i]$ it is strictly right of the selected left path. Indeed if it were at or left of it at a cut $t$ there, feasibility of the crossed continuation to $F$ follows by the ordered endpoints of the two feasible intervals. Comparing first along $C$, then by station order and finally by time gives
$$
   Z+\ell_j\ge\Delta(t,C(t))\ge\Delta(t,l_F(t))\ge Z+\ell_i ,
$$
a contradiction. For $r_i>r_j$ use the right station to $F$, with all inequalities reversed and the slack subtracted from $Z$. In either case the selected path on that side and $C$ are a disjoint pair in the tested window and use a listed pair with its two acceptance tests.

From the site $z$ of §2 take the two candidates to the opposite terminal. The first uses the selected path after the replacement through $t_p$, then optimizes. The second does so through $t_j$ and then takes $C$. The unreplaced losses are at most $g_p$ by monotonicity. The first candidate occupies the selected tube on the strip of $i$, called the reference tube, since that strip ends before $t_p$. The other uses the alternate tube.

Select changes of a common parity in $h$ and a common side with $y_p\ge1$. Specify their subsequence, assignments of tube pairs and integers $m_h=\lfloor y_p\rfloor$. Order the selected tests by increasing physical time. For each test maximize from the same listed $z$ to the common opposite terminal, requiring occupation of all physically earlier reference tubes with their windows and of one specified tube with its windows at the current test. Take both choices at this test. Every earlier strip ends before $t_j$ by parity and the ratios. Thus the candidates are admissible, both maxima finite, with difference in absolute value at most
$$
               g_p+E_0\le 2A_p e^{-m_h}.
$$
From now on use just these necessary conditions and the alternate acceptance tests. They depend only on ordinary weights strictly after $t'$.

Under product law integrate the alternate tubes in the indicated chronological order. All later maxima use the reference tube through the current interval and all later acceptance tests are on disjoint intervals. The reference maximum at the current test avoids the counted alternate sites as well. Conditional on all other sites the alternate maximum uses the restricted kernel with fixed offsets and possible sublists at the input and output. A missing feasible list cannot contribute. Thus (IB9) of 170 with $\epsilon=1/2$ gives the conditional upper bound
$$
                C\exp(-m_h/2+C_5(i-p)).
$$
Indeed $2A_p e^{-m_h}/A_i\ge e^{-aN}$ exceeds the threshold since $T_i\ge k^{1/2}$ for large $k$, using $t_*\ge k$. Use (RC1) and the trivial bound if the radius exceeds one. The sum of $i-p$ over all these tests is at most $m$.

The deterministic choices of finest cell, starting site, subsequence, subset, side, parity and tube labels together cost at most $\exp(C_6 N)$. The finer cells determine the coarser ones. For $\sum_h m_h\ge H_0 N$, write
$$
                  e^{-\sum_h m_h/2}
                         \le e^{-H_0 N/4}\prod_h e^{-m_h/4}.
$$
The sum over integer labels thus costs only another $\exp(C_7 N)$ before the factor $e^{-H_0 N/4}$. This yields a product error smaller than any prescribed inverse power of $M$ for $H_0$ large.

For transfer use (HW5) of [239](../239-tiny-windows/proof.md) at depth $\lceil C_8 N\rceil$ with $C_8$ fixed sufficiently large. Require (HW3), choosing $C_1$ there for (RC2). For a possible finer cell in (HW4) use the union just bounded only over finest observation cells meeting that finer cell. For each such choice the starting cut $t'$ is later than the entire finer fresh box, since the observation time length is $T_m/8$ and the finer duration is $o(T_m)$. This remains true if the cell grids have different shears. Thus the necessary product event is exterior for (HW5). Take the desired product power large compared with $C_3 C_8$ there. This gives the claimed power bound in both experiments, in addition to the errors of (RC5) and localization.

Including rounding, smaller depths and the four choices of side and parity proves
$$
               \sum_{h\in\mathcal C,\ h>1} y_{i_{h-1}}\le C N .
$$
Finally $y_i\le y_j+C_0(j-i)$ for $i<j$ by gap monotonicity and (RC1), including the cap. For each change except the final two charge its two depths to the predecessor index of the change two places later in the ordered list of changes. This index is at least the second index of the current change. The charged predecessors are distinct, and the charged lengths sum to at most twice the full range per depth by telescoping. At most four caps and $m$ unit terms remain. This proves (RC3). $\square$
