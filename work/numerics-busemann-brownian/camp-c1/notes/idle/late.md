# A long disjoint competitor late on a stationary ray

Use the selected uniform-law direction $t_*$, the conventions of [Theorem 33](along.md), the real score deficits $D(v)$, and the antidiagonal level sets $\mathcal A_s(u)$. Write $\gamma=(\gamma_0,\gamma_1,\ldots)$ for the true recovering ray from zero, indexed by antidiagonal level. Below we use the single-mean hypothesis [(WC1)](../../results/21-counts/growth.md) for the selected mean $a$ and some $0<\alpha<1$.

A path from zero to level $s$ has total real deficit $B_a(0,\pi_s)-L(\pi)$, omitting the final weight. All subpath deficits are nonnegative and add, so every vertex of a path of total deficit $\le u$ belongs to $\mathcal A_r(u)$ at its own level $r$. One can append the recovering ray at its end without increasing the deficit.

**Theorem 34. Conditional author proof pending checks.** Given (WC1), for all integers $s\ge d\ge1$, all $u\ge0$ and every $N>0$,
$$
 \begin{split}
 &\mathbb P\left\{
  \exists\pi\text{ from zero to level }s\text{ of total real deficit }\le u
          \text{ with }\pi_i\ne\gamma_i\ (s-d<i\le s)
     \right\}\\
 &\hspace{50pt}\le C_N\{u(\log(2d))^C/A_d+d^{-N}\}.
 \end{split}\tag{ILA1}
$$
The bound holds also for the existence of two sites in $\mathcal A_{s-d}(u)$ with distinct recovering exits on level $s$. Furthermore, for integer $m\ge1$, uniformly in $s\ge0$,
$$
 \mathbb P\{\operatorname{diam}\mathcal A_s(u)\ge w_m\}
 \le C_N\{u(\log(2m))^C/A_m+m^{-N}\},
 \tag{ILA2}
$$
where diameter uses first-coordinate distance. Thus the right side for diameter at least $D\ge1$ can be taken as $C_N\{u(\log(2D))^C/D^\alpha+D^{-N}\}$. The diameter estimate extends to the set $\mathcal K_s(L)$ reachable with integer loss at most $L$ on taking $u=L+1$.

I use the disjoint-path argument of [the moments helper, Lemma 39](../moments/disjoint.md). The new localization is uniform in the time of observation. Only a tube of middle rows needs to be unexposed. To bound the contributions from all the remaining rows I restrict the family of competitors to paths with sufficiently small **exterior** score. This restriction is measurable when those rows and the maximizing path are exposed.

![The hidden middle slab and the reference ray](late.svg)

## Proof

**Step 1. Localization at the last common site.** By [(WC2)](../../results/21-counts/growth.md), for $l\ge d$,
$$
 c(l/d)^\eta\le w_l/w_d\le C l/d,\qquad
 A_l\asymp w_l^\alpha .
 \tag{ILA3}
$$
Also $w_l\le C l^{3/4}\log(2l)^{1/4}$. Indeed $A_l\le C\sqrt{l\log(2l)}$ by [19](../../results/19-tilts/basic.md), and $a_l(j)\ge l\{a(j/l)+\mathfrak b(a)-g(j/l,1)\}$ by (TU3), with $a(j/l)$ denoting $a$ multiplied by $j/l$. By the quadratic supporting inequality at $t_*$ the quantity in braces is at least $c|j/l-\rho|^2$ for $j\le C' l$ with fixed $C'$. All displacement costs under $2 A_l$ occur in that range by the linear penalty in (TU3).

We can take $u\le A_d$, since (ILA1) follows by increasing $C_N$ otherwise. Fix one of the lengths $l=2^j d\le s$, $j\ge0$. Take $R=C_N'\log(2l)$ and assume that $l$ is sufficiently large in terms of these constants. The constants below may absorb any fixed multiple in a bound $u\le C A_l$. We test the event in (ILA1) for competitors whose last common level with $\gamma$ before $s$ is $r$ satisfying $l\le s-r<2l$.

By (IAL2), outside an event of probability $\le C_N l^{-N-2}$, the following estimates hold.
 
* From any $q\in\mathcal A_r(u)$ at any of these levels $r$, every segment of deficit $\le u$ to first entrance $3l$ rows higher stays within $C R w_l$ of the line of ratio $\rho$ through $q$. Here transverse distance from $q$ means the absolute value of $x_1-q_1-\rho(x_2-q_2)$.
* Let $h=\lfloor l/(6(1+\rho))\rfloor$. From any site of $\mathcal A_i(u)$, $s-l\le i\le s$, every path of deficit $\le u$ to first entrance $h$ rows higher has centered score at least $-C R A_l$.

Indeed only $O(l)$ deterministic levels and the two prescribed heights are tested, with the widths and costs comparable by (ILA3). By $u\le C A_l$ the polynomial factors in (IAL2) are absorbed by choosing $C_N'$ sufficiently large.

Let $z=\gamma_s$. Use the horizontal slab with counted rows $[z_2-3h,z_2-2h)$ and the tube
$$
 |x_1-z_1-\rho(x_2-z_2)|\le C_1 R w_l
 \tag{ILA4}
$$
through this slab and its upper entrance row, for sufficiently large $C_1$. By appending recovering paths to $\pi$ and $\gamma$ and using the first estimate from $q=\gamma_r=\pi_r$, both paths lie in this tube in the tested rows. In detail, $z_2-q_2=(s-r)/(1+\rho)+O(Rw_l)$ and $\pi_{s,2}-z_2=O(Rw_l)$. These errors are $o(l)$, so the slab is crossed by both between $r$ and $s$. Also every tube vertex in those rows including the upper entrance has level in $[s-l+1,s-1]$ since its difference from $s$ equals $(1+\rho)(x_2-z_2)+O(Rw_l)$. Thus $\pi$ avoids $\gamma$ throughout the counted rows. Its segment from first entrance in the slab to first entrance in its upper row has centered score at least $-C R A_l$ by the second estimate.

**Step 2. Conditional disjoint comparison.** Use rewards $V(v)=B_a(v,v_*)$ at level $s$ for any fixed $v_*$ there. They are measurable in the field on and above that level. The maximum $M$ from zero to level $s$ with these rewards, omitting the terminal weight, is attained by $\gamma$ up to $s$. It is almost surely unique by recovery and the independent continuous weights of the two children for each next-step choice. A path of deficit $\le u$ has total score at least $M-u$.

Expose $\gamma$ up to level $s$ and all weights except those in (ILA4) in the counted rows off $\gamma$. If the slab lies outside the path's row range, or its tube is not restricted to levels strictly between $s-l$ and $s$, declare the competing family empty, which cannot affect the tested event on the good event of Step 1. Conditional on this exposure, $M$ and the slab are fixed. In the finite cone one can disintegrate over the finitely many choices of $\gamma$ and then first reveal the weights specified for that choice, including the field above the cone determining $V$. For this choice the event of being optimal consists of upper bounds by $M$ on affine functions of the remaining coordinates with nonnegative coefficients. Thus their conditional law is uniform on a convex decreasing subset of the remaining cube, ignoring conditioning values of zero conditional probability. This is the calculation of [Lemma 39, Step 2](../moments/disjoint.md).

Consider all paths from zero to level $s$ crossing the slab, with their middle segments in the tube, disjoint from $\gamma$ in its counted rows, and having exterior contribution at most $M+C R A_l$. The exterior contribution is the full score with $V$ minus the centered middle score. It uses only the exposed data because the middle goes from first entrance to first entrance. In particular this family is fixed after the exposure. On the good event of Step 1, a tested competitor qualifies. Write $M^*$ for the maximum full score in the family, with $-\infty$ for an empty family.

If it is nonempty, the conditional CDF $F$ of $M^*$ is log concave by Brunn–Minkowski applied to its sublevel sets inside the conditional convex set. The score of every member depends on an unexposed coordinate, so $F$ is continuous. We have $F(M)=1$. For a fixed $P<\infty$,
$$
 F(M-A_l)\ \ge\ \exp(-C' R^P).
 \tag{ILA5}
$$
Indeed split the $h$ rows into $K=\lceil C_2 R^{1/(1-\alpha)}\rceil$ slabs with heights $m$ differing by at most one. For sufficiently large $l$ all heights are sufficiently large for (WC3) with both parameters equal to one. By (ILA3), $w_l/w_m\le C K$ and $A_m\ge c K^{-\alpha}A_l$. At the first row of each subslab cover the tube's columns by at most $C R K$ intervals of at most $w_m$ columns. In a separate independent uniform field require for every such interval that all centered scores starting there and running to first entrance at the next cut be at most $-A_m$. Each event has probability bounded below by (WC3), and all are decreasing, so Harris's inequality gives probability at least $\exp(-C R K^2)$ for their intersection. Summing by first entrances shows that every confined middle score is then at most $-c K^{1-\alpha}A_l\le -(C R+1) A_l$ with $C_2$ sufficiently large.

For the disjoint segments alone this low event thus has probability at least $\exp(-C R K^2)$ in an independent field on the unexposed coordinates, by independently filling the other coordinates to apply the preceding argument. It is decreasing in these coordinates. By Harris's inequality the decreasing optimality constraints cannot lower this probability. The exterior cutoff now proves (ILA5). Consequently
$$
 \mathbb P\{M^*\ge M-u\mid\text{exposure}\}\le C' R^P u/A_l
$$
by log concavity and continuity if $u\le A_l$, and trivially otherwise. The same upper bound holds for an empty family. No conditioning on the good event of Step 1 was needed.

Summing over $l=2^j d$, use (ILA3) to give $A_l/A_d\ge c\,2^{j\alpha\eta}$. This proves (ILA1), absorbing bounded values of $d$ into the constants. For the two earlier sites in the statement, at least one recovering suffix to level $s$ ends away from $\gamma_s$. Such a suffix cannot meet $\gamma$ from level $s-d$ on, by uniqueness and coalescence upon meeting. Prepend its site's ordinary maximizing prefix, obtaining the required path for (ILA1).

**Step 3. The diameter.** If the diameter is at least $w_m$, choose a near endpoint whose first coordinate differs by at least $w_m/2$ from that of $\gamma_s$. An ordinary maximizing prefix to this site has total deficit $\le u$ and last common level $r$ with $s-r\ge w_m/2$. Take $d_m=\lfloor m/(C_3\log(2m))^{B}\rfloor$ for $B>1/\eta$, with $m$ large, and restrict to $u\le A_{d_m}$. Larger $u$ are covered by (ILA2) since $A_m/A_{d_m}\le C(m/d_m)^\alpha$. If $s-r\ge d_m$ apply (ILA1) at $d_m$, increasing the error power there. Otherwise use the first tube estimate of Step 1 at dyadic $l\in[w_m/4,d_m]$ with $l\le s-r<2l$. For these heights $u\le A_{d_m}$ alone would not ensure $u\le C A_l$. We treat the slack as follows.

By (IAL2), with errors bounded by $C_N m^{-N}$ over these scales since $w_m\ge c m^\eta$, the transverse width bound from the common site for each such $l$ is
$$
 C_N w_l\{\log(2l)+u/A_l\}.
$$
Here the factors $1+l+u$ remain polynomial in $l$ since $u\le A_{d_m}\le C\sqrt{m\log(2m)}$ and $l\ge c m^\eta$. By (ILA3) and $\alpha<1$, the right side is at most $C_N' w_{d_m}\log(2m)=o(w_m)$ as $m\to\infty$. At level $s$ the two positions then differ in first coordinate by $o(w_m)$, a contradiction. This proves (ILA2).

For large $D$ take the dyadic height preceding the first dyadic height with $w_l>D$. Its width lies in $[cD,D]$ by (ILA3), and its size is between $cD$ and $C D^{1/\eta}$. Apply (ILA2). Finally by [Corollary 23](competitors.md) and the forward construction [(IP3)](labels.md), one can couple all integer terminal scores to floors of simultaneous real scores conditional on the upper profile. Every admissible terminal with integer loss at most $L$ thus has real deficit at most $L+1$ in this coupling. This proves the assertion on $\mathcal K_s(L)$.

## First gap

The statement about two earlier sites uses their genuine maximizing suffixes. Distinct selected clock labels can arise even when the true maximizing suffixes merge. Replacing these suffixes by arbitrary integer-optimal paths under a common coupling with real near-optimal paths is not justified by (IP3), which controls scores at a single terminal cut.

