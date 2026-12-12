# The view from a meeting and strict axis variance bounds

Let $\omega_z$ be independent uniforms on $[0,1]$. In the setting of [81](../81-diagonal/proof.md) write
$$
     H(i,l)=B((-i,-l),0),\qquad \eta_{(i,l)}=\omega_{(-i,-l)}.
$$
A vertex $z=(i,l)$ has station $i$ and layer $i+l$. Its parents are $z-e_1,z-e_2$, and $H(z)=\eta_z+\max(H(z-e_1),H(z-e_2))$. The backward paths always follow the higher parent. All assertions are at a fixed slope $d$, with constants uniform for $d$ in any fixed compact interval. The contact is $(v,1-v)$, the means are $\mu=(a,b)$, $a-b=d$, and the variance rates on the two axes are $(1-v)D(d),vD(d)$ respectively. Denote the variance at distance $k$ on axis $j$ by $V_j(k)$.

For any two specified terminals write $O$ for the first common vertex of their backward paths, including either terminal. We use the three pairs consisting of $0$ and one of $(k,-k),(k,0),(0,k)$, $k\ge1$. Put
$$
        \mathcal V_R(O)=(\eta_{O+u}:u\in[-R,R]^2\cap\mathbb Z^2).
$$

**Theorem 1.** For some $c,\kappa>0$ and each slope $d$ there is a probability law $\mathsf M_d$ on $[0,1]^{\mathbb Z^2}$ with the following property, with total variation the supremum over events. For all three pairs, $R=k^\kappa$,
$$
       \big\|\operatorname{Law}(\mathcal V_R(O))
                   -\mathsf M_d|_{[-R,R]^2}\big\|_{\rm TV}
                              \le C k^{-c}. \tag{IN1}
$$
In particular the law of a fixed finite list in the limit is absolutely continuous with respect to the product of uniforms.

**Theorem 2.** For some $c_0>0$ and both axes,
$$
       V_j(k)-V_j(k-1)\le\mu_j^2-c_0
                       \quad(k\ge1).
 \tag{IN2}
$$
In particular, with $c_0$ reduced if necessary,
$$
        d^2+c_0\ \le\ D(d)\
          \le\ \min\left\{\frac{a^2-c_0}{1-v},\frac{b^2-c_0}{v}\right\}.
 \tag{IN3}
$$
The horizontal interval counts of [89, (SP4)](../89-split/proof.md) satisfy at every slope
$$
       c/k\le A_{1,k}^-, A_{1,k}^+\le C/k,\qquad
       |A_{1,k}^- - A_{1,k}^+|\le C k^{-1-\theta}
 \tag{IN4}
$$
for large $k$ and some $\theta>0$. The same holds after interchanging the axes.

We will use the ordinary part of the comparison of two independent experiments in [78, §§18–26](../78-uniform/uniform.pdf) to show that even a bounded measurable function of the weights near the meeting is insensitive to the separation of the terminals. For the axis bound we couple the changed row in [77](../77-row/proof.md) to the actual ordinary stationary system so that any ordinary first meeting contributes to that row integral. Although the two weights are selected at the meeting, (IN1) ensures a uniformly positive chance of both being in the interior of their support.

## 1. A bounded observable in the innermost part of a report

Here both terminals lie on the same layer, at stations $0,k$. The test of the meeting will only use weights, with no displacement of an update. Use the stationary field, the scales and the compact interval estimates of [81](../81-diagonal/proof.md). In particular $A_h\asymp\sqrt{w_h}$ on the whole compact set and
$$
 c\sqrt h\le w_h\le C h^{1-\lambda},\qquad
 c(h/H)^{1-\lambda}\le w_h/w_H\le C(h/H)^\lambda
          \quad(1\le h\le H)
$$
for some $0<\lambda<1/2$. After 81 the all-height estimates in 78 apply here. Specifically the lower scale bound now follows on compact sets including zero from 81 §3, so that the powers, contact estimates, ordinary kernels and path comparisons in 78 §§7–17 hold uniformly. In the remaining sections the only dependence on the restriction on $d$ is through these estimates. Alternatively use the principal levels of 81 §2 directly, with the corresponding bounds from [71](../71-history/setup.md) and [72](../72-overlap/whole-proof-check.md).

Fix large $n$ and $n\le k\le n^2$. Use the principal levels and the ordinary reports of [78 §18](../78-uniform/tex/reports.tex), with $N=\lfloor\log_2 n\rfloor$, $0<\gamma<\lambda/8$. Recall their data and estimates.

* At each retained exponent in $[\gamma N/4,9\gamma N/20]$ let $T_i$ be the corresponding power of two and $W_i=w_{T_i}$. In decreasing order there are $J+1$ levels $0\le i\le J$ with $c N\le J\le C N$. The meeting cell $c_i$ has time length $T_i/8$ and transverse length at most $W_i/64$ in the coordinates of §18. The report includes its label, a bin for the terminal difference, the initial profile and all later weights through the terminal layer outside the box $\mathcal B_{c_i}$ in (18.3) there. The box has time radius $2T_i$ and transverse radius $D_i W_i$ with $D_i\ge2$. The reports, including the flag convention, form an increasing sequence of information fields $\mathcal H_i$. A meeting not covered by the admissible cells has probability $O(n^{-10})$ by that section. In particular the meeting is finite almost surely, by the tail bound of [78 §12](../78-uniform/tex/counts.tex).
* Off the flag the density $a(h)$ of a report $h$ is obtained by integrating the ordinary meeting-cell and terminal-bin test over a fresh product array in the box. For a refinement through $l_0$ levels with new data $y$ the conditional law given $h$ has density $a(h,y)/a(h)$ with respect to the count over descendant cells times the additional product draw $M_h(dy)$, as in §18. Here $l_0$ is a fixed integer chosen in [78 §§22–24](../78-uniform/tex/hidden.tex).
* At a good level $i\le J-l_0$ the history passes the tests of [78 §§23–24](../78-uniform/tex/suffix.tex) and $a(h)\le C_a\delta_i$ as in [78 §21](../78-uniform/tex/upper.tex), where $\delta_i$ is the common terminal-bin length divided by $A_{T_i}$. For two independent ordinary experiments with possibly different $k$'s, the event $\mathcal R_i$ that both reports are good is measurable at level $i$. By the first estimate of [78 §26](../78-uniform/tex/martingale.tex),
$$
        \mathbb P\left\{\sum_{i=0}^{J-l_0}\mathbf1_{\mathcal R_i}<J/2\right\}
                       \le C n^{-\alpha}. \tag{IN5}
$$
The constants here are independent of the test to be used.

Take $0<\kappa_0<\gamma/8$ and let $f$ be any measurable function into $[0,1]$ of the weights in $\mathcal V_{n^{\kappa_0}}(O)$. Write $F$ for this value in each experiment and $L_i=\mathbb E[F\mid\mathcal H_i]$. This definition on the full infinite array also applies on a flag. For each unflagged report and each completion realizing it, all the weights in the test belong to the report's **unobserved** box. Indeed a shift of at most $n^{\kappa_0}$ in each axis changes time and transverse position by at most $2n^{\kappa_0}$ each. This is $o(T_i)$ and $o(W_i)$ since $W_i\ge c n^{\gamma/8}$. The meeting is in the cell at distance at most $T_i/16$ in time and $(1/128+o(1))W_i$ in transverse position from the center. Principal level translations identify identical coordinate offsets in both boxes by the grid divisibility in §18.

For two good histories $h_1,h_2$ at the same principal level $i\le J-l_0$, we claim that the overlap inequality of [78 §25](../78-uniform/tex/overlap.tex) holds with $X_j(y)=L_{i+l_0}^j(h_j,y)$ for the $j$-th experiment. Thus for every $d_1,d_2\in\mathbb R$,
$$
       |d_1-d_2|^2
          \le C\sum_{j=1}^2\int |L_{i+l_0}^j(h_j,y)-d_j|^2
                    \frac{a(h_j,y)}{a(h_j)}\,M_{h_j}(dy). \tag{IN6}
$$
The claim concerns almost every good pair under the ordinary laws.

We detail the modification of §25. Form the additional density $a_f$ at the descendant level by multiplying the ordinary cell and bin indicator by $F$ before integrating out the hidden array. Then $0\le a_f\le a$ and the conditional expectation is $a_f/a$ at positive denominators. On the event $E$ of the shared prefix in [78 §23](../78-uniform/tex/prefix.tex), and on the suffix event with threshold $q\in\mathcal I$ of [78 §24](../78-uniform/tex/suffix.tex), the product test for the descendant $c'$ in each experiment is precisely the common reference test
$$
     \{\text{ordinary reference meeting in } c',\
                            m^{\mathrm o}\in[q,q+\delta_i)\}.
$$
Here $m^{\mathrm o}$ is the normalized difference of the common reference heights on the two sides. In particular the actual meeting on this event equals the reference meeting, as a lattice vertex, by the common prefix paths in §23. Its whole test neighborhood is in $\mathcal B_{c'}$ by the preceding size estimate. Consequently the common hidden draw gives the very same $F$ for both experiments whenever their tests are compared at this $q$. In the notation of §25 the denominator $a(h_j,y)$ equals the common function $\mathfrak a_{c'}(u,q)$ of the visible prefix $u$ and threshold, and $a_f(h_j,y)$ equals the same reference integral with the factor $f$ included. This comparison holds for almost every hidden draw before imposing success. The argument does not condition on a meeting at a specified real height.

For clarity, restrict the two integrals on the right of (IN6) to these events. Given the visible prefix the suffix thresholds in each experiment dominate a common positive multiple of Lebesgue measure on $\mathcal I$ by §24. The two denominators at the original histories are at most $C_a\delta_i$. Thus the sum is at least
$$
    \frac{c|d_1-d_2|^2}{\delta_i}
       \sum_{c'}\int\!\!\int_{\mathcal I}
                     \mathfrak a_{c'}(u,q)\,dq\,d\Pi_{c'}(u)
           \ \ge\ c' |d_1-d_2|^2 .
$$
Here $\Pi_{c'}$ is the product law of the visible prefix outside the descendant box, and $\mathfrak a$ is taken zero outside $E$. The first inequality uses two squared distances from the same ratio, costing a factor of two. The second is the final integral estimate of §25. On the event of fixed positive probability forcing an ordinary meeting in the parent cell, the meeting belongs to one descendant and a full interval of thresholds of length $\delta_i$ passes the reference test. Only this ordinary lower bound, independent of $f$, is needed. This proves (IN6).

In the two independent experiments set $D_i'=L_i^1-L_i^2$ and write $\mathcal F_i$ for their joint information. On $\mathcal R_i$, use (IN6) with $d_j=L_i^j$. By the conditional independence and mean zero of the two martingale increments this gives for some $\Lambda>1$
$$
            \mathbb E[(D'_{i+l_0})^2\mid\mathcal F_i]
                                 \ge \Lambda (D_i')^2 .
$$
Elsewhere the square is a submartingale. Advance $l_0$ levels on joint success and one otherwise until reaching $J$, counting successes in $b$. After reaching $J$ keep the process constant. The reached squared difference times $\Lambda^{-b}$ is a submartingale for the successive observations, by conditioning at the current level. At least $J/(2l_0)$ successes are counted outside (IN5), since a successful move accounts for at most $l_0$ good indices and unsuccessful moves cannot pass over one. Using $|D_J'|\le1$ and taking expectations through $J$ moves,
$$
 \operatorname{Var}(L_0^1)+\operatorname{Var}(L_0^2)
       +|\mathbb E F^1-\mathbb E F^2|^2
    =\mathbb E(D_0')^2
       \le \Lambda^{-J/(2l_0)}+C n^{-\alpha}.
 \tag{IN7}
$$
This proof uses no fine band, density cutoff or comparison of unbounded masses.

Thus the two laws restricted to the weight window have total variation distance $O(n^{-c})$ for some $c>0$, taking arbitrary indicators in (IN7). Compare a fixed large $k$ with all larger lengths by the sequence $k,k^2,k^4,\ldots$, up to a last step within the current interval. The sum of the errors is $O(k^{-c})$ including on the whole original window of radius $k^{\kappa_0}$. In particular on each fixed window we have a Cauchy sequence in total variation. The consistent probability limits define a law $\mathsf M_d$ on the countable product, and the same estimates apply in comparison to the limit. For each finite length the law in a fixed window is absolutely continuous with respect to product uniforms, since a product-null event at a randomly chosen lattice vertex is contained in a countable union of such null events at fixed vertices. Absolute continuity on each fixed window passes to the total variation limit.

## 2. Terminals on an axis

For the two axis cases the later terminal has time $k$ and its projection onto time zero along the characteristic has station $(1-v)k$ or $-vk$. Use an integer $m$ nearest the corresponding projection. The station $j$ reached at time zero by its actual backward path satisfies
$$
                   |j-m|\le k^{1-\lambda/2}
$$
except with probability decaying faster than every power, by the prescribed ray estimate of [78 §10](../78-uniform/tex/kernel.tex). Let $T$ be the first dyadic height with $w_T\ge k^{1-\lambda/4}$, so $w_T$ is within fixed factors of this threshold. In the ordinary stationary layer at time zero, all rays from the deterministic interval $|i-m|\le k^{1-\lambda/2}$ have met at depth $T$ except with probability $O(k^{-\lambda/4})$. Indeed use the upper bound on the probability of still distinct ancestors of the two extreme sites and ordering. The ray from 0 has not met the one from $m$ by this depth except with a stretched exponential error by the opposite bound, since $|m|\ge c k$. Both estimates are in [78 §12](../78-uniform/tex/counts.tex). These events are used in the ordinary law without conditioning on $j$.

On joint success the first common vertex for the original terminal pair equals that of the two sites at time zero with stations $0,m$. This proves almost sure finiteness at all fixed lengths also, independently of the estimates on large lengths, by coalescence at time zero for all integer pairs. When $m<0$ a translation and interchange of the two terminals suffices, preserving the orientation of the array. Since $|m|\asymp k$ for large $k$, reducing $\kappa$ to be positive and smaller than $\kappa_0$ gives (IN1) for all three choices.

A consequence we will use is
$$
  \lim_{\epsilon\downarrow0}\ \sup_{d,k}\ 
       \mathbb P\{\min(\eta_O,1-\eta_O,\eta_{O+e_1},1-\eta_{O+e_1})
                                               \le\epsilon\}=0 ,
 \tag{IN8}
$$
where the supremum is over the prescribed compact set and all positive lengths for each choice of terminals. This also holds with $e_2$. Indeed first consider a finite number of lengths. The meeting lies in a fixed finite set except with arbitrarily small probability uniformly in $d$, by the coalescence bound of §12 at bounded separation and $w_T\ge c\sqrt T$. For the axes the later ray reaches time zero within distance $k$ of station zero by the step sizes, so the same claim follows by testing all those pairs. A union over that finite set and the uniform single-weight laws prove the assertion for bounded lengths. For the rest choose a large fixed $k_*$ and compare all $k\ge k_*$ to that one length through (IN1) on radius one, with total error at most $2C k_*^{-c}$. Letting $k_*$ grow proves (IN8). This proof also shows uniform absolute continuity on any fixed window with respect to product uniforms.

## 3. Inserting a horizontal site

We use [77, (R12) and (R17)](../77-row/proof.md). For horizontal axis terminals $F=(0,0)$ and $G=(k,0)$ in our coordinates put
$$
          Q_k=\tfrac12\{a^2-V_1(k)+V_1(k-1)\}
                     =\mathcal R_{0k}(1).
$$
Write $O_k$ for their ordinary first common vertex. With $K_+(u,w)=\min(uw,(1-u)(1-w))$ we have
$$
             Q_k\ge\mathbb E K_+(\eta_{O_k},\eta_{O_k+e_1}).
 \tag{IN9}
$$

To see this, take a possible meeting $P=(r,t)$ with $r\le0,t\le0$. The corresponding term in (R12) has marked column $r$ and $-t$ later rows. Couple it to the ordinary **unconditioned** system as follows. Supply the input
$$
      h_l=H(l-1,t-1)
$$
and, for the first row through column $r$, the weights $\eta_{(l-1,t)}$ at $l\le r$. At $l>r+1$ use $\eta_{(l,t)}$. For the integration variables take
$$
           u=\eta_{(r,t)},\qquad w=\eta_{(r+1,t)}
$$
and use the ordinary weights for all later rows. This is the required product law. The shifted input differences are stationary and independent of all these fresh weights. Any unused weights may be supplied independently. The input can be pinned, as all comparisons are invariant under adding a common constant.

In the notation of 77 §2 the ordinary first-row output through $r$ from these inputs is $y_l=H(l-1,t)$ there. Thus $q=\max(y_r,h_{r+1})=\max(H(r-1,t),H(r,t-1))$. The modified row $Y=Y(x,z)$ at $x=q+u$, $z=x+w$ has the following exact values.
$$
 \begin{split}
       Y_l&=H(l,t) &&(l<r),\\
       Y_r&=x=H(r,t),\\
       Y_{r+1}&=z=H(r,t)+\eta_{(r+1,t)},\\
       Y_l&=\max(Y_{l-1},H(l-1,t-1))+\eta_{(l,t)}
                                    &&(l\ge r+2).
 \end{split} \tag{IN10}
$$
Consequently $Y_l\le H(l,t)$ everywhere by horizontal monotonicity, which follows from the recursion and the nonnegative weights. Equality holds through $r$. At $r+1$ equality holds if the ordinary parent there is $P$. Equality continues to hold along each subsequent portion of the row whose ordinary path comes from $P$.

![Comparison of the ordinary and changed row](insertion.svg)

*Figure 1. On a split at $P$, the path on the left takes a vertical step from $P$ and the path on the right takes a horizontal one. The shifted input to the right supplies lower competing values. The ordinary winners remain available.*

Every ordinary winning path through $P$ to an output on row zero has unchanged value under (IN10) and the common subsequent rows. In fact along the path on row $t$ the just-verified equalities apply, and from that row on the path is available with its original value. All competitors have value no larger than before. If the step from $P$ is vertical, the output belongs to the derivative class of $x$ in (R12). If horizontal, it belongs to the class of $z$. These derivatives are in the two independent coordinates before evaluating at $x=q+u,\ z=x+w$. The path stopping at $P$ itself belongs to the first class. The assertions hold almost surely by uniqueness. Alternatively, after fixing all other data, ties between the two derivative classes or with a third class occur only on a planar null set in $(u,w)$ by their different affine slopes.

On $O_k=P$, if $P$ is strictly earlier than $F$, the two paths from $P$ take different first steps. The left one goes toward $F$ vertically and the right one horizontally toward $G$. Indeed at layer zero the ray from $G$ is at a station at least zero. If distinct from $F$ there it is strictly to the right and the order persists to the first common vertex. Otherwise $P=F$, and the path to $G$ starts horizontally since $G$ is on the same row. In both cases the determinant in (R12) is one. The measure factor there equals $K_+(\eta_P,\eta_{P+e_1})$. Summing these nonnegative lower bounds over all possible $P$ proves (IN9). The coupling for each term has used the same ordinary array before testing the meeting.

By (IN8), with some fixed $\epsilon>0$ the right-hand expectation in (IN9) is at least $\epsilon^2/2$ uniformly over $k$ and $d$. This proves (IN2) for the horizontal variance. Exchange axes for the vertical one. Sum the bounds and pass to the variance limits of 81. Together with [89, (SP1)](../89-split/proof.md) this gives (IN3).

## 4. Axis counts

Use the interval representation of [89 §2](../89-split/proof.md) with measure $\lambda_1$ on lengths $r_1,s_1$. For any event $E$ concerning these lengths the integral $\int_E N_{r_1,s_1}(k)d\lambda_1$ equals the mass of the horizontal insertion for $F,G$ with those length restrictions, by horizontal translation. The identity
$$
       \operatorname{Cov}(B(0,e_1),B(ke_1,(k+1)e_1))
                      = A_{1,k}^+-A_{1,k}^-
$$
uses no restriction on $d$. Here $A_{1,k}^-$ counts $\min(r_1,s_1)>k$ and $A_{1,k}^+$ counts $\max(r_1,s_1)\le k<r_1+s_1$, both in $\lambda_1$.

We first give the pointwise covariance bound at every slope. For two centered unit axis increments at distance $k$ the transverse separation $R$ of their initial sites in layer coordinates is $(1-v)k$ or $vk$, in particular $R\asymp k$. Take the first dyadic $T$ with $W=w_T\ge R/\log^{P_0}(2+k)$ for large fixed $P_0$. Then $T/k$ grows at least as a power by the upper width estimate in Section 1 and $T\le C k^2$. Cut at time $T$ layers before the earlier start and use the two moving intervals of radius $R/5$ around the two characteristic lines. Each true winner stays there until the cut except with probability smaller than every inverse power of $k$, by the prescribed-ray tail and width comparison. Compare with restricting the maximizing paths to these intervals as in [85 §4](../85-current/proof.md). The restricted variables have moments of every fixed order bounded polynomially by the bounded weights, elapsed time and axis and antidiagonal maximal inequalities. Thus the errors in any fixed norm are smaller than every inverse power. The restricted variables are independent given the cut and its past, so their covariance is that of their predictors.

The fourth norms of the two predictors are at most $C R^{-1/2}\log^P(2+k)$. Indeed apply (CY8) of 85 at $h=1$ on duration $T$ or $T+k$, comparing with an independent stationary initial profile and using common fresh layers. The second copy has conditional mean zero given the cut and its past. With a common pin near the projected site, the fourth norm of the supremum of the input discrepancy over the specified interval is bounded by $C\sqrt W\log^P(2+k)$ by [82, (SA4)](../82-approximation/proof.md). This argument works for either horizontal or vertical steps since their layer displacement in station is within one of $v$. Each restricted predictor is a function just of input differences in its own interval. Hence [84, (PR4)](../84-prediction/proof.md) applies to these intervals at separation comparable to $k$. Cauchy–Schwarz against the variation measure of the difference from the product law bounds the covariance by the product of the fourth norms times $O(k^{-\theta'})$, for some $\theta'>0$, exactly as in 85 §4. This proves the pointwise bound in (IN4).

Consequently $V_1(k)-V_1(k-1)$ converges with a power error by summing the covariances. Its limit is $(1-v)D(d)$ by Cesàro averaging and 81. Thus $Q_k$ is uniformly bounded above. Since $k A_{1,k}^-\le Q_k$ by the interval formula, the two counts are $O(1/k)$.

For the lower bound choose a small $\xi>0$ and take $T$ the first dyadic time with $w_T\ge\xi k$. For $l=\lfloor\epsilon k\rfloor$, $0<\epsilon<1/4$, use the further terminals $F'=(l,0)$ and $G'=(k-l,0)$. With probability at least $3/4$ for all large $k$, the pairs $F,F'$ and $G',G$ have both met at depth $T$ measured from time zero, and $F,G$ have distinct ancestors there. To see this, project each terminal onto layer zero. Its random station is within $\epsilon k$ of $(1-v)$ times its horizontal coordinate outside a probability tending to zero, by the same ray estimate as in Section 2. The stations of each close pair are enclosed by a deterministic interval of length $C\epsilon k$, using one about zero and one about $(1-v)k$. For small $\epsilon$ the intervals have gap at least $c k$. The probability the inner ends have met by depth $T$ is at most $C\exp(-c'\xi^{-\theta''})$ by 78 §12. Take $\xi$ small. The probability that either whole interval fails to coalesce by that depth is at most $C\epsilon/\xi$ by the same estimates on the extreme sites. Now take $\epsilon$ small. This proves the assertion by ordering and the union bound.

On the stated event $P=O_k$ precedes time $-T$. Both close pairs use the two respective first steps from $P$ and their paths have unchanged values under (IN10). Thus the two intervals selected by that insertion have lengths at least $l+1$. By (IN8) we can also require the two weights at $P,P+e_1$ to be in $[\delta,1-\delta]$ for fixed $\delta>0$ while keeping probability at least $1/2$. Using (IN9) with these restrictions gives
$$
       \int_{\min(r_1,s_1)\ge l+1}N_{r_1,s_1}(k)\,d\lambda_1
                                     \ge \delta^2/2 .
$$
Since $N_{r_1,s_1}(k)\le k$, this gives $A_{1,l}^-\ge \delta^2/(2k)$. For every sufficiently large integer $l$ take $k=\lceil l/\epsilon\rceil$, so $\lfloor\epsilon k\rfloor=l$ and $k\asymp l$. This proves the lower bound for the first count, and the power estimate gives it for the second. Reflection gives the vertical statement. $\square$

**Scope.** Both terms of the difference in (IN4) are now known to have order $1/k$. At $v=t_*$ the sharper one-sided bound (B4) asks for (SP5) in 89. Estimating the terms separately loses the cancellation in this difference.
