# Diverging labels and a deterministic separating curve

Use the independent uniform law and horizontal means $p$ as in [Theorem 26](linear.md). We write $B^p$ for the cocycle of horizontal mean $p$ and $I_i^p=B^p((i,0),(i+1,0))$. The cocycles use the same real weights. For any countably many fixed labels we take the common event with the order, recovery and future measurability of [01](../../results/01-moments/proof.md) and [09](../../results/09-labels/proof.md). Larger means correspond to weaker horizontal motion. The recovering path at each label and start is unique almost surely. In particular its first entrance on each higher row exists by [09, (L1)](../../results/09-labels/proof.md).

Assume the ordinary widths and costs of [19](../../results/19-tilts/basic.md) satisfy
$$
 A_m(p)\le L w_m(p)^\beta\qquad(m\ge1,\ p\in J)
 \tag{MV60}
$$
on an open interval $J\subset(1/2,\infty)$ for some $L<\infty$, $0<\beta<1$. On any fixed bounded open interval with closure in this range such a $\beta<1$ and $L$ exist by [(TU21)](../../results/19-tilts/proof.md). Also a uniform stationary first norm bound $C n^\beta$ or second norm bound $C n^\beta$ on a larger interval suffices by [Theorem 26](linear.md) and [the direction report's Theorem 17](../direction/comparison.md). In particular a uniform linear upper variance bound on such an interval gives (MV60) at $\beta=1/2$. We have no such linear upper bound near $t_*$. The conclusions below hold for any admissible exponent. Constants are uniform on a compact interval $I$ in $J$.

**Theorem 29. Author proof pending check.** Let $p>q$ in $I$ and $D\ge1$ an integer. Set $t=(p-q)D^{1-\beta}$. There is a deterministic continuous piecewise linear function $F$ on $[0,\infty)$ with $F(0)=D/2$ such that, except for probability at most $C_N(1+t)^{-N}$ for any $N>0$,
$$
 \begin{aligned}
  x&< F(h) &&\text{on every path at a mean at least }p
       \text{ from a column }\le0,\\
  x&> F(h) &&\text{on every path at a mean at most }q
       \text{ from a column }\ge D.
 \end{aligned}\tag{MV61}
$$
Here $(x,h)$ ranges over visited vertices, starts lie on row zero, paths are recovering, and we use any fixed countable collection of labels. On the same space with added independent weights there exist **independent** copies of the two families
$$
 (I_i^a:i\le-1,\ a\ge p),\qquad
 (I_i^b:i\ge D,\ b\le q)
 \tag{MV62}
$$
whose two simultaneous identifications with the originals fail with probability at most $C_N(1+t)^{-N}$. The labels in (MV62) have the same countable convention. No lower stationary variance or two-sided shape comparison is required.

## Proof

**Step 1. One slab.** Throughout the proof use (MV38) of [Theorem 26](linear.md), which follows directly from (MV60) by its Steps 1–2 and the tail upgrade there. Let $a=(p+q)/2$, $d=(p-q)/2$, and fix a slab height $m$. Abbreviate $w=w_m(a)$ and $A=A_m(a)$. Let $l,r$ be the extreme cheap columns at $a$, the two ends of the interval $\{y:a_m(y)\le2A\}$, so that $r-l=w-1$. We take $w\ge32$. Write $K_m^b(i)$ for the first entrance column on row $m$ from $(i,0)$ at mean $b$. For $u\ge1$, outside probability
$$
 C_N (1+d w^{1-\beta})^{-N}+C e^{-c u}
 \tag{MV63}
$$
one has the following estimates, at the two indicated deterministic starts $i<i'$.
$$
 \begin{aligned}
  K_m^p(i)&\le i+l+\lceil w/8\rceil,\qquad
   K_m^q(i')\ge i'+r-\lceil w/8\rceil,\\
  x&\le i+v h+C_1 u w &&\text{on the first path},\\
  x&\ge i'+v h-C_1 u w &&\text{on the second path},\qquad
  v=(l+r)/(2m).
 \end{aligned}\tag{MV64}
$$
Include all vertices through first entrance at row $m$.

For the first estimate, by stationarity take $i=0$. The terminal column $y$ maximizes
$$
 R_0^m(y)-B^p((l,m),(y,m))+a(y-l),\qquad y\ge0
$$
by recovery and the cocycle upper bound for passage values. The $R$ scores here and below use mean $a$. By [(TU2)](../../results/19-tilts/basic.md) and [15, (AT5)](../../results/15-all-lengths/proof.md),
$$
 \max_y R_0^m(y)-R_0^m(l)\le d w/32
$$
except on probability $C e^{-c d w/A}$. Indeed the first absolute moment at $l$ is at most $2A+2D_m\le4A$, and the proof of (AT5) uses only log concavity of the distribution function, with universal constants. The stationary deviations
$$
 \left|B^p((l,m),(l+k,m))-p k\right|\le d k/2
 \qquad(k\ge w/8,\ k\in\mathbb Z)
$$
hold except on probability $C_N(1+d w^{1-\beta})^{-N}$. To see this for $d w^{1-\beta}\ge1$ sum the moment bounds of (MV38) on dyadic intervals $2^j w/8\le k<2^{j+1} w/8$, beginning with $j=0$. Since $d w/A\ge d w^{1-\beta}/L$, these estimates forbid $y-l\ge w/8$ up to the error (MV63). At $i'$ use mean $q$ and the column $i'+r$ instead, bounding deviations on its left. The maximal moment there follows by shifting an interval to the origin and subtracting the final value. This proves both entrance estimates.

For the interior of the slab, the first path is weakly to the left of the ordinary geodesic from its start to first entrance at $i+r$, on this event. Likewise the second is to the right of the ordinary geodesic from its own start to $i'+l$. Indeed these ordinary geodesics are paths to the prescribed point one row below the entrance, followed by the final vertical step. The corresponding prefixes of the two recovering paths have this geodesic property as well. Unique ordinary finite geodesics from a common start to ordered columns are ordered by planarity. The scores of the two comparison paths are at least $-C u A$ except on probability $C e^{-cu}$ by the same lower tail bound. By (TU2) the displacements of every vertex from the line with slope $j_m/m$ are at most $C u w$ for those paths, with the same type of error. Changing to slope $v$ costs at most $w$ since $j_m\in[l,r]$, and the terminal vertices also satisfy the resulting bounds. This proves (MV64).

**Step 2. Iteration.** It suffices to prove the assertions for $t$ larger than a fixed constant. Let $D_j=2^j D$, $t_j=(p-q)D_j^{1-\beta}$ and $u_j=t_j^{1/2}$, for $j\ge0$. Choose a fixed small $\epsilon>0$. At this scale use the least dyadic height with width at least $\epsilon D_j/u_j$ at the midpoint. By [(TU1)](../../results/19-tilts/basic.md) the width tends to infinity with height, and the ratios $w_{2m}/w_m$ are bounded by [(TU15)](../../results/19-tilts/height.md). The initial width is uniformly bounded. Since $D_j/u_j\ge c D_j^{(1+\beta)/2}$, for $t$ large these choices give
$$
 32\le\epsilon D_j/u_j\le w\le C_2\epsilon D_j/u_j,\qquad
 d w^{1-\beta}\ge c_\epsilon t_j^{(1+\beta)/2}.
 \tag{MV65}
$$
Fix $\epsilon$ so that $C_1 C_2\epsilon<1/4$.

Start at the deterministic pair $i=0,i'=D$. Whenever the current gap $i'-i$ is in $[D_j,2D_j)$ use a slab of the indicated scale, translated vertically to begin at the current row. Use as separator the line with slope $v$ in (MV64) starting at the pair midpoint. Take as next bounding starts
$$
 i+l+\lceil w/8\rceil,\qquad i'+r-\lceil w/8\rceil .
$$
Their midpoint is the end of the previous line, and the gap increase is between $w/2$ and $w$. Thus there are at most $C_\epsilon u_j$ deterministic tests at scale $j$. The exceptional probabilities in (MV63) sum to $C_N(1+t)^{-N}$ by (MV65), increasing the powers there and using geometric growth of $t_j$. Independence of successive tests is unnecessary.

On the good event the paths at the bounding starts stay strictly on their assigned sides of the line, and their first entrance positions are ordered relative to the new bounding starts as required. All other paths starting farther outward and at the indicated labels inherit these conclusions by planarity and the order of recovering paths. At a vertex shared by two paths the one with the larger horizontal mean goes weakly more vertically by order of the increments and uniqueness, which maintains the ordering on each row. Iteration proves (MV61).

**Step 3. Independent copies.** Retain the original field on $x<F(h)$ for the first family, and replace the other vertices independently. Use a second independent replacement for the second family, retaining the originals only on $x>F(h)$. Rows below zero need not be retained. The new fields are independent. For any finite set of replacements, on the event that the original and changed rays avoid the replaced vertices, the corresponding increment stays the same. This is the finite variational formula to a common future level strictly above those changes, as in [02, Step 2](../../results/02-variance/proof.md). Apply (MV61) to each of the fields before and after replacement.

Exhaust the two sets by finite subsets. Each increment converges in probability to that in the limiting field by approximation in second norm by functions of finitely many coordinates, using the product law of every field. For any finite list, the inequality that at least one value differs is an open condition on the paired lists. Its probability in the limit is bounded by the same upper bound as before. Exhausting the countable lists proves (MV62).
