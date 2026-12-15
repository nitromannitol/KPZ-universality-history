# Exchanging two site contributions

**Proved for the ranges of [the response note](response.md).** We prove (9) and hence (1) of that note. This is the measure-preserving choice of a scale in [Armstrong's planar manuscript, section $\texttt{x:sec}$](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T145302Z/planar.tex). Here the site weight can be taken as $X_o+Y_o$ by the pathwise bound proved in (5) of the response note.

In the notation there use a barred independent sample for the second problem. Write $\Lambda_o=X_o+Y_o$ and
$$
 m(F)=\sum_{o,\bar o} E[\Lambda_o\bar\Lambda_{\bar o} F],
$$
where $o,\bar o$ range over the two retained sets and the integrand may depend on them. By (5) there, $m(1)\le C(\log n)^C$. A simultaneous exception of probability $O(n^{-c})$ also has $m$-mass $O(n^{-c/3})$ by the moment bounds there. For the moment fix the two sites. Use the assignments and regions of [the matching note](matching.md), now with scores in physical units, and let $\sigma_r$ be the interchange of all marks in $\mathcal C_r$, including the secondary coordinates, by translation. It preserves the product measure, is its own inverse and commutes with all the other such interchanges at this same pair of sites. Use independent extensions of the two fields beyond their endpoints in simultaneous interval tests.

## 1. A decision unchanged by later exchanges

Write $E(I,r)$ for all tests in the independent interval $I$ at level $Z$ for radius $r$, for both fields even after any subset of exchanges at radii $\le r$ in $\mathcal D_n$. See part 5 of [the independent interval note](shells.md). Use
$$
 E_r=A_r\cap B_r,\qquad
 A_r=\bigcap_{I\subset\{|u|\le h\}} E(I,r),\qquad
 B_r=\bigcap_{I\text{ remaining}} E(I,r).
$$
Let $\mathcal F_r$ be the exterior of the two copies of $\mathcal H_r$, including data in the same time range outside the spatial bound. Test $J_r$ as follows on all four assignments, requiring attainment and uniqueness of the ordinary selected paths as in the response note.
1. Each assignment is confined.
2. Those with fixed second index match in both exterior values.
3. For fixed first index the two values of $\Delta$ differ by at most $4Q_r$.

Use
$$
 G_r^0=\{P(A_r\cap J_r^c\mid\mathcal F_r)=0\},\qquad
 G_r=A_r\cap G_r^0 .
$$
Use the conditional probability version obtained by integrating the two interior fields with their original product law. The tests are measurable by finite word enumeration and exhaustion, and subtraction of a fixed value in each window suffices for the equalities. Almost surely $G_r$ implies $J_r$.

The event $G_r$ is invariant under $\sigma_r$. Indeed $\sigma_r$ permutes second indices, preserves $A_r$ by its definition, and acts by separate permutations inside and outside the two copies of $\mathcal H_r$. Changing variables inside in the defining integral proves the claim. Also $G_r$ is invariant under $\sigma_s$ for $s\le hr$, $s\in\mathcal D_n$. This exchange has all its support in the two interior regions by $W_s\le W_r$, and it preserves $A_r$ by the same subset property.

On $G_r$ the exchange $\sigma_r$ interchanges $(X_o,Y_o)$ and $(\bar X_{\bar o},\bar Y_{\bar o})$, almost surely. Indeed the two assignments with fixed second index agree between the windows on $|y|<D/2$ in all relevant data. Their relevant paths are confined there and the site and one-column shifts have the required margin. Thus (6) of the response note applies. The interchange sends the original assignments $(1,1),(2,2)$ to $(1,2),(2,1)$ and the first $\Delta$ changes by at most $4Q_r$. In particular the product weight is unchanged.

Take any decreasing list $r_1,\ldots,r_J$ from $\mathcal D_n$ with $r_{i+1}\le h r_i$. Set $j_*$ to the first $j$ passing $G_{r_j}$, or $J+1$ on failure. On first success use $\sigma_{r_{j_*}}$, and on failure use the identity. This is a measure-preserving involution, since on each success event the chosen fixed interchange preserves both the event at that radius and all preceding failure events. All null sets in these statements may be omitted along with their finitely many fixed images.

## 2. Many possible changes

We detail why a successful exchange typically exists under $m$. Use the operation $\Xi_r$ of the matching note, which is distinct from $\sigma_r$. It acts on only four intervals, adds points there, and has a bounded density. In particular for every nonnegative measurable $f$ of the samples
$$
 E f(\Xi_r)\le C_\Xi E f ,
 \tag{1}
$$
including the fresh randomness in the expectation on the left. For a positive integer $B$ with $2^{1-B}\le h$ define
$$
 P_r=\bigcap_{\substack{s\in\mathcal D_n\\s\ge 2^B r}}
              \ \bigcap_{I\text{ in (1) of the matching note at }r} E(I,s).
$$
The four intervals in that intersection are single intervals of the independent tests. Let $K_r$ require, after $\Xi_r$, that $G_r^0$ and $P_r$ hold and both samples' exterior values match their respective original ones. The conditional probability of $K_r$ given the input, integrating only the fresh randomness of $\Xi_r$, is $\mathcal F_r$-measurable since the operation and all quantities tested use only the exterior. With $p_*$ the lower probability in the matching note put
$$
 L_r=A_r\cap B_r\cap P_r\cap\{P_\Xi(K_r)\ge p_*/2\}.
 \tag{2}
$$
Only $A_r$ here involves the interior.

We claim that outside $m$-mass at most $C n^{-c_1}$, both original assignments are confined at every radius passing $E_r$, and at least $0.9|\mathcal D_n|$ radii pass $L_r$. Denote this event by $\mathcal U$.

To prove the claim fix $\delta_*=1/200$ and choose $Z$ for the simultaneous tests over all site pairs at failure fraction $\delta_*$ and exceptional probability $O(n^{-10})$ in part 5 of the independent interval note. The choice is independent of $D$. Then choose $D,D_0$ as in the matching note. Use [the meeting estimate](encounters.md) at $R_0=4$, range $D_0$, interval tolerance $1/16$ for $\xi$, choose $w$, then repeat at tolerance $w/10$ for $\xi'$. Take $h$ small enough in the matching note and also so that (3) of the independent interval note is strictly below $w$ on $|u|\le h$ for large $n$. The meeting tests and the other original tests at positive sites now hold simultaneously, apart from the interval requirements and at most a fraction $\delta_*$ of radii, outside polynomially small exceptional mass. Use the meeting estimate with a sufficiently small fraction for each of the two applications and each sample. The tests of part 4 of the response note giving (3) of the independent interval note hold at all positive sites outside such an exception. Thus every $E_r$ gives confinement of the original paths even when the meeting tests fail.

Choose the additional input error $\eta$ of the matching note small enough as follows. Its tests for a fixed site pair use only times at absolute distance $[r/2,2r]$ from the site in each sample. They are therefore independent in each parity of dyadic indices. The probability of more than a fraction $\delta_*$ of failures is bounded by
$$
 2\cdot 2^{|\mathcal D_n|}\eta^{\delta_*|\mathcal D_n|/2}.
$$
Since $|\mathcal D_n|\ge c\log n$ and there are polynomially many site pairs, this gives a simultaneous $O(n^{-10})$ exception for sufficiently small $\eta$. This fixes $C_\Xi,p_*$.

For any prescribed $\eta_1>0$ choose $B$ large enough that for each site pair and radius
$$
 P_r\quad\text{and}\quad P_\Xi(P_r^c\ \text{after }\Xi_r)\le p_*/2
 \tag{3}
$$
hold together with probability at least $1-\eta_1$. Indeed as $B\to\infty$ failure of $P_r$ has probability tending uniformly to zero by the stretched exponential bound on $V_I$ of part 5 of the independent interval note at threshold $Z 2^{B\lambda/2}$ for the four intervals. Include their separate reachability exceptions by a polynomial union. The second test follows by (1) and Markov's inequality. These two tests also use only those four intervals, since $P_\Xi$ integrates out fresh randomness. Choose $\eta_1$ and then $B$ so the same independence by parity gives the simultaneous assertion with failure fraction $\delta_*$ and probability $O(n^{-10})$.

At any radius remaining, $E_r$ with the empty set and the single exchange at $r$ gives all four initial interval tests of the matching note. On the favorable event of that note, the new exterior values match the required originals. For the new exterior, any filling passing $A_r$ meets the interval conditions of admissibility, by the same two arrangements. The almost sure uniqueness and finiteness requirements hold for almost every such filling for almost every changed exterior, by (1) applied to the set of exteriors with positive conditional probability of an exception. The conclusions of that note then imply $J_r$ for almost every such filling. Indeed (2) there bounds the change of $\Delta$ between assignments for a fixed first index by $4Q_r$. Both assignments with the same second index match the same original exterior values. Thus $G_r^0$ holds after the operation. By (3) also requiring $P_r$ leaves conditional probability $\ge p_*/2$. This proves (2) at that radius. The sum of the exceptional fractions is below $0.1$, which proves the claim.

## 3. Preserving earlier outcomes

At every input of $\mathcal U\cap L_r$, up to null sets, with probability at least $p_*/2$ after $\Xi_r$ all of the following hold.
* $G_r$ passes.
* The two original vectors $(X_o,Y_o),(\bar X_{\bar o},\bar Y_{\bar o})$ remain unchanged.
* For every $s\ge2^B r$ in $\mathcal D_n$ the indicators of both $G_s,L_s$ remain unchanged.

Use $K_r$. The operation does not affect $A_r$. Hence $G_r$ holds, and (1) allows using $J_r$ almost surely. Both original assignments are then confined after the change and were confined before by $\mathcal U$ and $E_r$. Their interior data are untouched. By the exterior equalities in $K_r$ and (6) of the response note their vectors are unchanged. For any earlier $s$ as specified, the four changed boxes lie entirely inside the regions $\mathcal H_s$ because $2r\le hs$ and $W_r\le W_s$. Thus all exterior tests are untouched there. The affected interval tests in $A_s$ pass before and after by $P_r$, even if $A_s$ itself fails. This proves the last assertion.

## 4. The first success

Use a decreasing list of radii with consecutive ratios at least $2^B$. Let $a_j=\sum_{i<j}\mathbf1_{L_{r_i}}$. For $\lambda_*>1$ near one,
$$
 m(\lambda_*^{a_{j_*}})\le2m(1)+C n^{-c_1/2}.
 \tag{4}
$$
Indeed for each $j$,
$$
 m(\mathbf1_{\mathcal U}\mathbf1_{\{j_*>j\}}\mathbf1_{L_{r_j}}\lambda_*^{a_j})
 \le (2C_\Xi/p_*)\,m(\mathbf1_{\{j_*=j\}}\lambda_*^{a_j}).
$$
Apply (1) for each fixed pair to the right integrand including its weight. On the left event, part 3 gives first success exactly at $j$ while preserving the weight and $a_j$, with conditional probability at least $p_*/2$. Only then sum over pairs. The successful events on the right are disjoint. The sum of $\mathbf1_{L_{r_j}}\lambda_*^{a_j}$ over $j<j_*$ is $(\lambda_*^{a_{j_*}}-1)/(\lambda_*-1)$. Multiply the sum of inequalities by $\lambda_*-1$, choosing it small enough to absorb half the left moment, and also $\lambda_*^{|\mathcal D_n|}\le n^{c_1/2}$. The discarded part on $\mathcal U^c$ costs $O(n^{-c_1/2})$. This proves (4).

Partition the decreasing radii into blocks of $2B$ consecutive indices, discarding any incomplete last block. Choose independently and uniformly one of the first $B$ indices of each block. The list meets the spacing and $J\ge c_B\log n$. On $\mathcal U$ the expected number of failures of $L$ under this randomization is at most $0.1|\mathcal D_n|/B\le J/4$ for large $n$. The probability of $a_{J+1}<J/2$ is at most $e^{-cJ}$ by exponential Markov for independent indicators. If all $G$ fail and $a_{J+1}\ge J/2$, use (4). Thus averaging over lists gives
$$
 E_*m(j_*=J+1)\le C n^{-c_2}
$$
for some $c_2>0$, since $m(1)$ grows at most polylogarithmically.

Finally for a fixed list the involution of part 1 reverses the sign of $X_o\bar Y_{\bar o}-Y_o\bar X_{\bar o}$ on success and leaves the weight unchanged. Average the original integral with its image. The absolute value of this factor is bounded by the weight, while the test changes by at most $4Q_r/Q_n\le C n^{-h_0/80}$ by (1) of the geometry note. The sum in (9) of the response note therefore has absolute value at most
$$
 C n^{-h_0/80}m(1)+m(j_*=J+1).
$$
Its left side is independent of the list. Average to prove (9), giving the comparison (1) there.

