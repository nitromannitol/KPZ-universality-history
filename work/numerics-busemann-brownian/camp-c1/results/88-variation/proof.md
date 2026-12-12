# A linear bound in total variation for a change of initial heights

Take the uniform model and the notation of [83](../83-smoothing/proof.md). The input is $h$ on a nonempty subset $S$ of a layer. Its evolution uses independent uniform $[0,1]$ weights and centered path scores on layers $1,\ldots,T$. Write $W=w_T$, $A=A_T$ and $x=(j-vt-c_*)/W$ at site $(j,t)$, with an arbitrary transverse origin $c_*$. Let $P_h$ denote the joint law of the heights at all $|x|\le R$ in $3T/4\le t\le T$ together with all weights on $(T/3,T]$. As in 83 use the compact slope estimates of [81](../81-diagonal/proof.md). For probability measures use total variation as supremum over events. In bounds on finite measures we may use the larger norm given by tests bounded by one.

**Theorem 1.** There are $C,P<\infty$ and $c,\theta>0$ uniform on compact slope intervals with the following property. For $R\ge2$, $T\ge C R^P$, $S$ in $|x|\le R$ and $h,h'\in[-RA,RA]^S$,
$$
 \|P_h-P_{h'}\|_{\rm TV}
 \le C R^P\,\frac{\|h-h'\|_\infty}{A}
                   + C\exp(-cR^\theta). \tag{VT1}
$$

This improves (TS1) of 83. We choose an interval where the winning paths have the same grouping at two cuts and retain their stations at **both** cuts. The earlier station gives the common height change of a group under a change in input. The later station gives all the height differences within that group. Between them we estimate the variation of a scalar density restricted to the event that a candidate achieves the true maximum. This avoids adding a further smoothing variable to the heights.

## 1. An estimate for the equality part of a measure

Work in score units $A$. Let $Z,Q$ be random variables with $Z\le Q$. Suppose $Z$ has a density. Write $g_b$ for the density of the subprobability on $Z$ restricted by $Q\le b$. Assume that on $J=[-B,B]$, $B\ge1$, for every $b$ these densities have one-sided limits satisfying
$$
 0\le g_b\le K,\qquad
          g_b(y-)\le g_b(x+)+K(y-x)
             \quad(-B<x<y<B). \tag{VT2}
$$
This holds, increasing $K$ by at most a square and a constant, if every conditional distribution function $F$ of $Z$ given $Q\le b$ at positive mass is positive and log concave on a neighborhood of $J$ with $0\le(\log F)'\le K$ there. Indeed its density is the product of $F$ and a nonincreasing version of $(\log F)'$. Use $F(y)-F(x)\le K(y-x)$ and multiply by the probability of conditioning. At zero mass use zero.

Let $\nu$ be the subprobability on $Z$ restricted by $Q=Z$, $Z\in J$, and $\tau_u$ denote translation by $u$. For $0<|u|\le1$ we have
$$
 \|\nu-(\tau_u)_*\nu\|_{\rm TV}
      \le C(B+1)K |u|+
          2\,\mathbb P(Z\in J,\ 0<Q-Z\le |u|). \tag{VT3}
$$
The factor two allows the larger norm. To prove this, let $f$ be the density of $\nu$ extended by zero, and let $f_s$ be the density of $Z$ on $Z\in J$, $Q-Z\le s$, with $s=|u|$. Both are at most $K$ there, using $g_{B+1}$ on $J$. If $x,y=x+s$ are interior points of $J$ with $x$ a Lebesgue point of $f_s$ and $y$ one of $f$, then
$$
     f(y)\le g_y(y-)\le g_y(x+)+K s\le f_s(x)+K s.
$$
For the first inequality average on intervals just to the left of $y$, where $Q=Z$ implies $Q\le y$. For the last one average to the right of $x$, where $Q\le y$ implies $Q-Z\le s$. The one-sided limits in (VT2) justify using the changing value of $y$ in this argument. Integrating the positive part of $f(x+s)-f(x)$ costs at most $2BKs+\int_J(f_s-f)$ and an additional $Ks$ at the left endpoint. The negative part has the same integral. This gives (VT3), including the other sign by translation.

## 2. Two cuts determined by the winning paths

Use the ordinary estimates and the list and density bounds in 83 §1, and the list of anchors at $s=T/2$ in 83 §2. We recall the properties we need. All time cuts are rounded to integer layers. By a polynomial below we mean $C R^P$ with fixed constants, allowing the power to increase at finitely many steps. Each bound requiring $T$ above a polynomial is included by increasing the final one. Errors called small below have bound $C\exp(-cR^\theta)$, stable under any fixed polynomial factor.

The anchors are an ordered list at $s$, determined from layers in $(7T/16,9T/16]$ using the middle sites of ordinary optimal paths. The list has a deterministic polynomial cap $M$ by taking it empty on overflow. Except for small error, for each of $h,h'$ all winning paths to the outputs pass through anchors. Thus their heights at $s$ together with the weights after $T/3$ determine the outputs by maximizing over the list, up to small error. These statements include simultaneous coverage for all the specified output sites. The anchor sites have $|x|$ bounded by a fixed polynomial. The time and width bounds of [78, (10.1)](../78-uniform/tex/kernel.tex) give deterministic feasibility of the input paths to the anchors for large enough $T$. As in 83 fix the least input site on a tie at a common first vertex. Otherwise distinct paths with different counted vertices have distinct scores almost surely. Winners to the anchors therefore have identical pasts at any meeting, and at each time form consecutive groups according to common ancestry.

Form $M+1$ disjoint closed bands in $[T/8,T/4]$, each divided into five successive slabs of equal integer length at least $cT/(M+1)$. For example take slab length $\lfloor T/(80(M+1))\rfloor$ and leave a layer between bands. In a given band use cuts
$$
 t_0<t_1<t_2<t_3<t_4<t_5,\qquad U=(t_2,t_3] .
$$
Take the **latest** band where the partitions of anchors at $t_1$ and $t_4$ are equal. There is always such a band since the number of partition changes throughout the evolution is at most $M$ by coalescence. Even an empty list has a prescribed choice. For a fixed candidate band $b$ record all weights outside its $U$, denoted by $\mathcal W_b$. Always use the original product law before testing selection of $b$. Keep the record
$$
           (b,\mathcal W_b,\mathcal L_b,Y), \tag{VT4}
$$
where $\mathcal L_b$ gives both stations at $t_1,t_4$ of every winning path to an anchor, $Y$ gives all the anchor heights and $b$ is the selected band. All observations may be restricted to a deterministic finite space box containing the relevant cones. Unused independent weights in the statement can be restored at the end.

![A band and the two labels](labels.svg)

*Figure 1. The two circles at $a$ and $c$ mark the stations at which common ancestry is recorded. The two slabs about each cut test whether a competitor passes through the true station. Only $U$ is used for varying the group score.*

We specify the ordinary controls $\mathcal G$ used below. Their complements have small probability under the original product law. Require the anchor coverage and the following assertions simultaneously for all bands and both inputs.

* All anchor heights have magnitude at most $BA$ for a polynomial $B\ge1$. Every path scoring within $A$ of its anchor maximum, including its input reward, stays in $|x|\le D_0$ with $D_0$ polynomial. All portions of such paths have scores bounded in absolute value by another polynomial times $A$.
* Make middle lists at $t_1$ between $t_0,t_2$ and at $t_4$ between $t_3,t_5$ by 83 §1. Use windows and score bounds large enough to include the true paths by the preceding control. Each list uses only $\mathcal W_b$ and has a fixed polynomial cap $M_1$, made empty on overflow. Require coverage of all true stations at these two cuts.
* For paths to the anchors with their endpoints of any one of the five slabs in $|x|\le D_0$, the sum of the two exterior scores including the input reward is at most $B_1 A$ with $B_1$ polynomial. This last bound does not require any restriction on the interior.

These controls follow in order from the ordinary lower bound, (TS2) applied to the whole and to subpaths, and the polynomial middle list bound, just as in 83 §2. The ratio of $T$ to each slab length is polynomial in $R$ since the anchor cap is fixed first. Thus there are polynomially many applications, each with small error.

For one input $h$ and $0<r\le1$ let $\mathcal N_r$ be the event of a path to an anchor losing at most $rA$ which shares **no** counted vertex with its true winner on some one of the four slabs adjacent to $t_1$ or $t_4$, in some band. Then
$$
                       \mathbb P(\mathcal N_r\cap\mathcal G)
                             \le C R^P r . \tag{VT5}
$$
Indeed for a given band, slab and anchor the proof of [83, (TS4)](../83-smoothing/proof.md) applies. Freeze the exterior, the true path and its weights. The remaining uniforms in the slab have convex decreasing restrictions from the maximality of that path. Use as competitors all paths avoiding it throughout the counted layers of this slab, with the slab endpoints in $|x|\le D_0$ and exterior score at most $B_1 A$. The maximum of this family when nonempty has conditional density at most $C R^P/A$ above $-(B+1)A$ by 83 §1. It must lie in an interval of length $rA$ below the true value on the indicated event. The event $\mathcal G$ was used just for inclusion. The anchor list is known from the exterior of any such slab. Sum over the polynomially many choices.

Consequently on $\mathcal G\setminus\mathcal N_r$, a path within $rA$ of a true value that is ordinary optimal throughout $[t_0,t_2]$ and $[t_3,t_5]$ in band $b$ has both true labels there. On the two sides of each cut it meets the true path, and between the meetings ordinary uniqueness applies. This statement will also be used for paths that are **not** required to be ordinary optimal across $U$.

## 3. Translation of one group

Fix $b$ and a nonempty interval $G$ of indices in $\{1,\ldots,M\}$. Let $\mu_{b,G}$ be the subprobability law of (VT4) for $h$ on selection of $b$ and $G$ being a whole group at both cuts. Let $u$ be any measurable function of $(b,\mathcal W_b,\mathcal L_b)$ with $|u|\le r\le1$. Let $\tau$ add $A u$ to all anchor heights in $G$, keeping the other data fixed. We claim
$$
          \|\mu_{b,G}-\tau_*\mu_{b,G}\|_{\rm TV}
                   \le C R^P r+C\exp(-cR^\theta). \tag{VT6}
$$

### 3.1. A representation by a scalar maximum

Work at fixed $\mathcal W_b$. If some label in $G$ is absent from the anchor list, use zero contribution. Specify the winning paths to all anchors **outside** $G$ and freeze their weights in $U$. This fixes their heights and labels. Conditional on these choices, the remaining free uniforms in $U$ have convex decreasing constraints from the requirement that all specified winners are optimal. This follows by the affine inequalities for all competing paths with nonnegative coefficients in the free weights, allowing the fixed tie rule. As in 83 §3 they can be imposed after freezing the specified path weights and the conditional laws are used only at positive conditional volume. The frozen choices are integrated with their probabilities. There is no factor from their number.

For each pair $a,c$ on the two capped middle lists, assign the corresponding labels to all of $G$. Require that the resulting partitions at $t_1,t_4$ agree and have $G$ as one whole group. Require that from $c$ every anchor in $G$ can be reached. For $i\in G$ take as its suffix from $c$ the ordinary optimizer to its site $j_i$ at $s$. With the true exterior paths these suffixes determine all station partitions in later bands. Require that no such band has equal partitions at its two cuts. These tests need no free weights, since $t_4>t_3$. They certify the choice of $b$ if the assigned labels are true.

Let $i_0=\min G$ and set
$$
        \alpha_i=K_{t_4,s}(c,j_i)-K_{t_4,s}(c,j_{i_0}),
               \qquad i\in G,
$$
with $K$ the ordinary centered kernel. Use the following family of paths to $j_{i_0}$.

1. At $t_2,t_3$ the path visits $z,z'$ respectively, both in $|x|\le D_0$. Its prefix through $z$ is the optimal path to $z$ from $h$, and has station $a$ at $t_1$.
2. For **every** $i\in G$ the ordinary optimal suffix from $z'$ to $j_i$ at $s$ exists and uses $c$ at $t_4$. Use this suffix to $j_{i_0}$ and require the total score exterior to $U$, including the input reward, to be at most $B_1 A$ for that path.
3. On the counted layers of $U$ avoid every frozen vertex of the exterior paths.

The path family is fixed by the data preceding it, independently of the values of the free uniforms. Skip empty families. Write $A Z$ for its maximum score, using the full input and both exterior portions. For the true anchor values $Y_i$ define
$$
               Q=\max_{i\in G} (Y_i-\alpha_i)/A .
$$
By changing just the suffix from $z'$ in an attaining path to use each of the other anchors,
$$
                    Y_i\ge A Z+\alpha_i\quad (i\in G),\qquad Q\ge Z .
 \tag{VT7}
$$
On $Q=Z$ all these paths are true winners. They give the assigned labels by uniqueness and the common tie rule on the prefix. Hence $b$ is selected and $G$ is as required.

Use one contribution on $Q=Z,\ |Z|\le B$, with the assigned labels and $Y_i=A Z+\alpha_i$ on $G$. The sum of these contributions integrated over the conditioning data is a submeasure of $\mu_{b,G}$. Indeed, on a given array the true labels allow at most one pair $a,c$ to contribute. On $\mathcal G$ all arrays counted by $\mu_{b,G}$ contribute. The true paths to $G$ have common past through $c$, so supply the required prefix and suffix conditions. No exterior path meets them in $U$, since this would imply equality of their stations at $t_1$. All bounds on the family and lists hold by $\mathcal G$. Thus this submeasure differs from $\mu_{b,G}$ by at most a small error in total mass.

### 3.2. The strict near ties and the density

For a candidate pair in this construction, on $\mathcal G$,
$$
                        0<Q-Z\le r \quad\Longrightarrow\quad \mathcal N_r .
 \tag{VT8}
$$
To verify it, take an attaining path for $Z$ with each of the suffixes in (VT7). They lose at most $r A$ by (VT7) and the definition of $Q$. They are ordinary optimal in the two intervals about the cuts by the prefix and suffix requirements. In the absence of $\mathcal N_r$ all their labels are true. The true paths to $G$ must then also have these labels and meet at $c$. Their common past is disjoint in $U$ from every frozen path by the distinct labels at $t_1$. As in Section 3.1, the true path to $i_0$ belongs to the family, by the bounds on $\mathcal G$, and the others have height offsets $\alpha_i$. This would imply $Q=Z$.

Conditionally as above, $Q\le y$ is a further convex decreasing constraint on the free coordinates of $U$ for any fixed $y$, since the $Y_i$ are maxima of affine functions with nonnegative coefficients. Under this additional conditioning at positive mass, $Z$ has the distribution function bound used in (VT2) with polynomial $K$, on a neighborhood of $[-B,B]$. Indeed every path in its family uses only free weights on the counted layers in $U$. Its endpoints and offsets are bounded as required by 83 §1. The proof of the conditional density estimate there gives the log-concavity and the upper bound for the derivative of the log distribution function in normalized units, with a polynomial parameter chosen also to cover $B+2$. This applies as well before the further constraint. Thus (VT3) applies to the equality part in Section 3.1.

The shift $u$ is fixed for each such contribution because the exterior labels are frozen and $a,c$ specify the remaining ones. Translating the scalar $Z$ by $u$ gives exactly the prescribed change to the vector representing that contribution. Sum (VT3) over the at most $M_1^2$ pairs and integrate. The probability terms are bounded in sum by
$$
                 M_1^2\big(\mathbb P(\mathcal G^c)
                       +\mathbb P(\mathcal G\cap\mathcal N_r)\big)
$$
by (VT8) and the law of total probability, whether or not some pair tests have failed. With (VT5), the polynomial bounds and the two mass errors of Section 3.1 this proves (VT6).

## 4. Comparison of the inputs

Let $\Delta=\|h-h'\|_\infty/A$. The cases $\Delta=0$ and $\Delta>1/2$ are immediate. Otherwise use common weights. On $\mathcal G\setminus\mathcal N_{2\Delta}$ all winning paths for $h'$ at the anchors have the same two labels as for $h$ in every band. Indeed each loses at most $2\Delta A$ for $h$ and is ordinary optimal on both testing intervals. Thus the selected band and its label record agree. For a group with station $a$ at $t_1$, the difference of anchor heights is constant throughout the group and is exactly
$$
                     Y_{h'}(a,t_1)-Y_h(a,t_1).
$$
This follows by optimizing via $a$ in both systems. This difference is computable from $\mathcal W_b$ alone given $a$, and its magnitude is at most $\Delta A$.

On the record for $h$ apply these translations group by group, with zero shifts on invalid data if needed. The change in its law is at most a polynomial times the bound in (VT6) with $r=\Delta$. In detail, for each candidate $b,G$ translate only on the event defining $\mu_{b,G}$, acting as the identity elsewhere. The distance of this image from the original law is bounded by (VT6). All maps preserve the data used for any of the translations. Telescope the composition against the original law and use contraction of variation under each map. There are at most $(M+1)M^2$ maps. The translated record agrees with the record for $h'$ under the common weights outside $\mathcal G^c\cup\mathcal N_{2\Delta}$. The probability of this exceptional set is bounded by (VT5) and the small errors. Passing to the output and the weights after $T/3$ incurs only the two small coverage errors, since the weights after $T/3$ are included in every $\mathcal W_b$. This proves (VT1). $\square$

## 5. The optimal power for linked exterior observations

In the setting and notation of [87, Theorem 1](../87-exterior/proof.md) take $1\le n\le g$, with $I$ the central box and $E$ the pair of infinite exterior regions. Recall that $\mathcal Z(E)$ includes differences between the two sides. Then
$$
 c\,\frac{\sqrt{n/g}}{\log^2(2+g/n)}
   \ \le\ \beta(\mathcal Z(I),\mathcal Z(E))
   \ \le\ C\log^P(2+g)\sqrt{n/g} . \tag{VT9}
$$
Here $\beta$ compares the joint law with the product in total variation. The left bound is (EX5). For the right one repeat the construction of 87 §§1,3 with the following changes.

Keep the first dyadic cut $T$ of 87 with $w_T\asymp g/\log^{P_0}(2+g)$ and the same replacement outside the central band. Put $R=\log^{P_3}(2+g)$, with fixed $P_3$ large enough for the errors below. Use as $T'$ the first dyadic time with $W'=w_{T'}\ge n\log^{P_4}(2+g)$, so $W'\asymp n\log^{P_4}(2+g)$. Choose $P_4$ sufficiently large after $P_3$ to have $T'\ge C R^P$ as required by (VT1) and $T'\ge 8\lceil C_0 n\rceil$ for large $g$, using $w_h\le C h^{1-\lambda}$. Treat $g/n\ge\log^{P_1}(2+g)$ with $P_1>P_0+P_4+1$ so that $W'/w_T\to0$ and hence $T'/T\to0$. In the other range the claimed upper bound is trivial by enlarging its logarithmic power.

As in 87, take the profiles on $|p|\le R W'$ at time $\lceil C_0 n\rceil-T'$, with separate pins at the station nearest $p=0$. Use the original and the independent stationary input at $-T$, evolved with a common replacement slab. In each marginal the path restriction to these starts costs at most $O(g^{-3})$ by the prescribed-ray tails, increasing $P_3$ to cover the union over $O(g^2)$ endpoints. The input norm failure $\|h\|_\infty>R A_{T'}$ or $\|h'\|_\infty>R A_{T'}$ also costs $O(g^{-3})$, since the estimate with linear moment constant following [78, (5.9)](../78-uniform/tex/match.tex) gives tails $C\exp(-c\sqrt R)$ at this threshold. Conditional on the two profiles and the reconstructed exterior, (VT1) applies as in 87 §3. Its exponential cost is $O(g^{-3})$ with the same choice of sufficiently large $P_3$. By (EX4) the first term averaged over the good inputs is at most
$$
    C R^P\,\frac{R W'}{\sqrt{g}\sqrt{W'}}\log^P(2+g)
             \le C'\log^{P'}(2+g)\sqrt{n/g}.
$$
The proof of (EX4) used only $T+\lceil C_0 n\rceil-T'\asymp T$ for the elapsed time there. This completes the comparison to an independent central copy, with all other errors as in 87 §1. $\square$

The upper bound is valid also for observing just the separate exterior increments. The lower bound uses a linking sum and does not provide a lower bound for those observations.
