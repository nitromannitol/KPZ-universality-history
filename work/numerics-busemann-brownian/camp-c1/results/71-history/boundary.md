# Boundary data supplied by a successful old realization

Use the [setup](setup.md) and [Proposition 1](regularity.md). We work in one of the bands. At a reported cell $c$, write $T,W,A$ for its scales, $h=T/8$, $D=D_i$ for its box radius, $X$ for the original local position and $p=(j,t)$ for a point, using absolute station and time in plane subtractions. Use one ordinary old realization of the weights with its initial stationary profile. The old observation may be justified by an ordinary meeting or a successful source in the cell with the reported bin. In the latter case it is computed with that particular modified transition on this array.

Denote by $\star$ either no modification or one prescribed source transition in $c$, at any one of its lattice points. Write
$$
 Z^\star(p)=H^\star_j(t)-d j-bt,\qquad
 E^\star(p,q)=\text{maximum centered score from }p\text{ to }q .
$$
Here $E^\star$ uses the transition only if traversed. Let $\circ$ be the option used in the old observation and abbreviate $\mathcal Z_Y=Z^\circ(Y)$ for the centered old terminal values. At a pin $p_*$ in height units, define
$$
 P^\star(p)=(Z^\star(p)-p_*)/A,\quad
 R_Y^\star(p)=(E^\star(p,Y)+p_*-\mathcal Z_Y)/A
        \qquad(Y=F,G).
 \tag{H17}
$$
At the top cut of the box, continuation scores are independent of the option and of all weights inside. All calculations use the same additive pin initially.

**Proposition 2.** For each desired small positive loss fraction one can take a fixed $L_0\ge1$ and then for any fixed upper bound on $D\ge L_0+3$ take $B_0$ sufficiently large with the following properties. Under either $\mu$ or $\nu$, except for total probability or mass $O(n^{-D_0})$ (with the flag counted under $\mu$), at all but the prescribed fraction of levels there is an old realization justifying the report with these bounds.

* Its selected sites $j_F,j_G$ at the top cut are distinct, $j_F<j_G$, in $|X|\le L_0$, and satisfy (H10). Both continuations are finite from every top point in $|X|\le D+2$.
* For some common pin, on the enlarged box $-2T\le s\le2T,\ |X|\le D+2$, for every $\star$,
$$
 |P^\star(p)|\le B_0,\qquad R_Y^\star(p)\le B_0,\qquad
 |R_Y^\star(p)|\le B_0\quad\text{at the top cut}.
 \tag{H18}
$$
Also $|Z^\star(Y)-\mathcal Z_Y|\le A$.

One can use a measurable condition on histories implying existence of such a realization for almost every passing history under the corresponding measure. On the principal band all choices can be made independently of $\zeta$.

### Proof

In a polynomial region containing all cones from the displayed points and terminals back to $-t_0'$, require
$$
 |H_{j+1}(t)-H_j(t)|\le C\log^P n
$$
in the ordinary field. By the unit tails in [01](../01-moments/proof.md), which apply on both axes, this has failure probability smaller than any required inverse power at suitable $C,P$. For purposes of this bound the field before the initial cut may be extended by its stationary realization. At a single changed layer the possible change is bounded by the largest neighboring difference on the preceding layer, since it replaces $\max(H_{i-1},H_i)$ by $\max(H_i,H_{i+1})$ at the affected sites. The update is nonexpansive for the supremum norm. Hence all $H^\star$ differ from the original by at most $C\log^P n$ on the needed points and cones, simultaneously. For either fixed band this is $o(A)$, by polynomial growth and (H1).

By [66, Corollary 2](../66-bands/application.md) and the count of retained levels, we may choose $L_0$ large enough to have the following on the old selected paths at all but an arbitrarily small fraction of the levels. The common earlier path at local time $-4T$ and the paths to the two terminals at local times $2T$ and $4T$ all lie in $|X|\le L_0$. Indeed the arms are required only through distances $5T$ from their starting points, with $T\le n^{3/20}$, and their centering errors from the reported cell are at most $\epsilon_x/2+o(1)$ plus $O(1/W)$ for a possible adjacent site. At a source the two children use the same parent. The common earlier path from that parent is an ordinary stationary backward path. The later two arms on the selected source event are ordinary optimizing paths from their respective starting children. The time and station bounds for Corollary 2 can be increased by any fixed power to cover (H4) and its boundary cells. The old arrays, including the stationary past if needed, thus satisfy these requirements outside an arbitrary inverse power error. For $\nu$ we allow for the polynomial sum of source choices before choosing the error exponent. At the top, the two sites are distinct, and (H10) holds except for its stated error whenever both continuations there are finite.

Take the test $\mathcal K(C)$ on $[-8T,8T]$ of Proposition 1 with window including $|X|\le D+2$ and $|X|\le L_0$, duration threshold $T/2$ and $\gamma=1$. This too discards an arbitrarily small prescribed fraction with the required power error. Let $p_-$ be the selected common site at $-4T$ and $q_Y$ the selected site on the path to $Y$ at $4T$. Put $p_*=Z^\circ(p_-)$. By calibration $Z^\circ(q_Y)-p_*=E^\circ(p_-,q_Y)$, bounded in absolute value by $C' A$ with $C'$ fixed by the tests and windows. At each point in the enlarged box, by testing connections in the old array,
$$
 \begin{split}
 E^\circ(p_-,p)&\le Z^\circ(p)-p_*
        \le Z^\circ(q_Y)-p_*-E^\circ(p,q_Y),\\
 E^\circ(p,q_Y)+\mathcal Z_Y-Z^\circ(q_Y)
   &\le E^\circ(p,Y)\le \mathcal Z_Y-Z^\circ(p).
 \end{split}\tag{H19}
$$
The first two connections have duration at least $2T$. These inequalities give absolute bounds for $P^\circ,R_Y^\circ$ on the enlarged box, including finiteness of both continuations. For other options the height comparison gives absolute bounds for $P^\star$ and the two terminal changes. The inequality $E^\star(p,Y)\le Z^\star(Y)-Z^\star(p)$ gives the required upper bound for $R_Y^\star$, and at the top all options have the same continuation scores. Increasing $B_0$ proves (H18).

We have verified the event on the actual old experiments. Require on histories positive conditional probability of such an experiment, conditioning separately in the two finite measures (normalize the second when nonzero). Equivalently use (H6) with the extra indicators and require its value to be positive. These tests imply existence, and include the actual qualifying histories up to null sets by conditioning. If desired use just existence through either positive integral. No uniform probability bound for the size of this conditional probability is needed.


## Using this information after replacing the box

In a new realization at the same history change only the weights in $\mathcal B_c$. Use one option $\star$ in the new path calculation. Prior to any path comparisons do not require a successful source or meeting, nor that the difference belong to the bin. For a candidate from the initial state to $Y$ subtract the centering plane at $Y$ and $\mathcal Z_Y$ and divide by $A$. If the candidate avoids the closed box including its bottom cut, this normalized value is at most one. Indeed it is available in the old array with this *same* option, including any change of transition outside the box, and $Z^\star(Y)-\mathcal Z_Y\le A$ there.

Otherwise let $p_1$ be its first contact with this box, moved back by one step if that first vertex is on a counted layer of the box, and $p_2$ its last contact without such a move. Then its normalized value is at most
$$
 P^\star(p_1)+e(\pi|_{[p_1,p_2]})+R_Y^\star(p_2).
 \tag{H20}
$$
Indeed the earlier part uses only old weights, as does the later continuation excluding its initial vertex. Plane terms and pins cancel. The position of the first cut lies in $|X|\le D+2/W$, since even the altered step changes moving position by at most $2/W$. A first cut off the bottom lies at distance at most $2/W$ from a lateral face. A last contact off the top must likewise be within $2/W$ of a lateral face. These statements also cover a path merely touching one cut, with the first cut chosen by the specified rule. They follow directly by taking the neighboring vertex outside the box. For a path ending inside the box, with its normalized new centered height measured relative to $p_*$, the upper estimate is the first two terms of (H20) through its endpoint.

Conversely a constructed route using a maximizing input at the bottom and maximizing continuation from the top gives exactly the value in (H20) at these two time cuts, with the new score on the indicated middle path. This comparison is valid for any internal path, including one that leaves the box and returns. A candidate to an internal point uses the analogous formula without the last term. The bound on changed heights in the proof of Proposition 2 is needed on the old realization only. The new realization can have arbitrary changes inside the box.

## A smaller upper bound on a larger window

We record a choice of deterministic box radii on the principal band. It will be used for an upper bound on $a(h)$. Fix an arbitrarily small positive loss fraction $\epsilon$. For an integer $m_0\ge1$ and $i\ge m_0$ write
$$
 D_i=\min\{D_{\max}, W_{i-m_0}/W_i\} .
 \tag{H21}
$$
For $i<m_0$ put $D_i=D_{\max}$. Take $D_{\max}\ge8^{m_0}$. Then $D_i\ge8^{m_0}$ and $D_i W_i$ decreases by factors at least eight as required, because each of $D_{\max} W_i$ and $W_{i-m_0}$ does. On the smaller band any fixed sufficiently large radius works for all sufficiently large $n$ by the polynomial separation of the bands and (E5).

For any fixed $m_0$, choose $D_{\max}$ sufficiently large that truncation on $i\ge m_0$ occurs on fewer than $\epsilon J$ indices, deterministically for all large $n$. Indeed $\sum_{i=m_0}^J \log_2(W_{i-m_0}/W_i)\le C m_0 N$ by telescoping, and $J\ge cN$. Indices $i<m_0$ may also be discarded at negligible cost.

On the principal band under $\mu$, for all but a prescribed small fraction (including the preceding deterministic losses), there is on the actual realization a pin, possibly different from the one used for (H18), with
$$
 |R_Y^\circ(p)|\le C_* D_i^\beta
        \quad\text{on the enlarged level-}i\text{ box},\qquad \circ=\text{ordinary}.
 \tag{H22}
$$
Here $\beta<1$ is from (E1). The total exceptional probability is $O(n^{-D_0})$ and $C_*$ can be fixed **before** $m_0,D_{\max}$. To see this, at $i-m_0$ apply the path location bounds of Proposition 2 and the original regularity test with fixed window large enough for those paths and $|X|\le5$. Use (H19) there on $|X|\le4$, local times $|s|\le2T_{i-m_0}$. These bounds have fixed constants independent of all box radii, using Proposition 1 with a fixed loss fraction and error exponent. As $i$ varies, the earlier index occurs at most once. The current enlarged box lies in that region by nesting, the location of cell centers, and $D_i W_i=W_{i-m_0}$ on these indices. The time ratio is at most $1/8$, and the centering error in the larger spatial units is at most $\epsilon_x/2+o(1)$. The earlier pin thus gives the current bound at cost $A_{i-m_0}/A_i\le C D_i^\beta$ by (E1). This proves (H22). In particular one can ensure $C_* D_i^\beta$ is any prescribed small fraction of $D_i$ at those levels. This choice uses no upper bound on gaps between consecutive record indices.

