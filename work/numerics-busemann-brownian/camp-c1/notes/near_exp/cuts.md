# A summable spatial derivative of the local-test response

Use [Theorem 22](translate.md) and its notation, with the original tandem moving left. Put the stationary ordinary queues on the whole integer line. Their restrictions to any half-line ending at a fixed right endpoint use independent Poisson input of rate $z$ at that endpoint. This is consistent by the product equilibrium and reversal argument of [Theorem 21](aggregation.md).

At time zero put one low-priority tag at every site. The tags move left and coalesce on unused services, without changing the ordinary process. For $i<j$ let $W_{ij}$ indicate that the first meeting of the tags started at $i,j$ occurs at an empty ordinary queue, and set it to zero if they never meet. At the meeting the trailing tag moves left to the leading tag's current site. It is the emptiness of this latter site that is tested. Set $W_{ji}=-W_{ij}$ and $W_{ii}=0$. Define
$$
 \bar\beta_{ij}=\mathbb E[W_{ij}\mid X(0)],\qquad
 C_{ij}=\bar\beta_{ij}-\bar\beta_{i-1,j}-\bar\beta_{i,j+1}+\bar\beta_{i-1,j+1}.
$$
The full-profile kernel $\bar\beta_{ij}$ uses the actual initial states to the right of $j$, in contrast with $\beta_{ij}$ of (NY4), where those states have been integrated out.

**Theorem 23. Author proof.** For each $j$,
$$
 |C_{ij}|\le1,\qquad
 \sum_{i\in\mathbb Z}\mathbb E|C_{ij}|\le 4 .
\tag{NZ1}
$$
For a local $F\in L^2(\nu)$ and $\mathcal R$ of (NY1),
$$
 \begin{split}
 \mathcal R(\Delta_j^*F)
 &=-\mathbb E[V_jV_{j+1}F]+z\sum_i\mathbb E[\bar\beta_{ij}\mathcal D_i F],\\
 \mathcal R(\mathcal D_j^*F)
 &=\mathbb E[V_{j+1}(V_{j+2}-V_j)F]+z\sum_i\mathbb E[C_{ij}\Delta_i F].
 \end{split}
\tag{NZ2}
$$
In particular, if bounded local functions $F_a$ have pairwise disjoint supports avoiding $j,j+1,j+2$ and $\|F_a\|_\infty\le1$, then
$$
 \sum_a |\mathcal R((b_j-b_{j+1})F_a)|\le 8z^2 .
\tag{NZ3}
$$
The second identity of (NZ2) and (NZ3) also hold with $\mathcal R_0$, the fixed-density version of Theorem 22. The spatial difference in (NZ3) is essential to this proof.

## Step 1. The first derivative identity

For $s\in\mathbb Z$ use the finite interval $[s,m]$ with $m\ge\max(s+1,j+1)$ and containing all sites of the test to the right of $s$, with one spare site at the right. On tests extending to the left of $s$ we may simply average over those sites. The single-tag probabilities $h_i$ used on this interval have boundary $h_{s-1}=V_{s+1}$. For $s\le j$ differentiate (NW6) in coordinate $j$, with the rightmost difference $\mathcal D_m=\Delta_m$ in the finite system. The commutators and (NW5) give
$$
 \Delta_j U_{[s,m]}=
 -\mathbf1_{\{j=s\}} V_s V_{s+1}
 +z\sum_{i=s}^m\mathcal D_i^*(\Delta_i h_j-\Delta_j h_i).
\tag{NZ4}
$$
Indeed the local commutator contributes $-V_jh_j+\mathbf1_{\{j>s\}}V_jh_{j-1}$, equal to $-K h_j-\mathbf1_{\{j=s\}}V_sV_{s+1}$. Regrouping $-K h_j$ as $z\sum_i\mathcal D_i^*\Delta_i h_j$ proves the formula. If $j<s$ the derivative is zero. Projection from $U^{(s)}$ to the finite interval gives exactly this derivative when paired with $F$ since $\Delta_j^* F$ is local.

For $i<j$ the difference $\Delta_i h_j-\Delta_j h_i$ equals the probability in (NW7) for tags started at $i,j$ with exit at $s$. It remains to sum this probability over $s\le i$ keeping the right endpoint $m$ fixed. One may use one common base process and both tags as in (NY4). The rate of all the counted jumps of the leading tag before coalescence is
$$
 \mathbf1_{\{Q=P+1\}} V_P V_Q
$$
at positions $P<Q$. This is also the rate of an actual coalescence at an empty leading site, since the trailing tag then moves left. Stop before exiting a finite left boundary and integrate both rates. The sum of the probabilities of the counted jumps equals the probability of such a coalescence before the exit. Let the boundary decrease to minus infinity. The tags cannot make infinitely many jumps in finite time by the rate-one bound, so the resulting probability is the expected mark $W_{ij}$ given the initial profile through $m$, with higher sites averaged over. As $\mathcal D_i F$ uses only sites through $m$, the same pairing results from $\bar\beta_{ij}$. For $i>j$ use antisymmetry. The summation over $s$ is justified by (NY4) with the longer fixed right endpoint, whose proof uses only the two clocks at the tag positions and applies unchanged. This verifies the first identity in (NZ2). Subtraction at $j+1$ followed by regrouping $\mathcal D_i=\Delta_i-\Delta_{i+1}$ gives the second identity.

## Step 2. The cut graph

For an initial cut $k$ between $k$ and $k+1$ let $T_k$ be the time when these two tags meet, allowing infinity, and let $w_k=W_{k,k+1}$. Finite meeting times of different initial cuts are distinct almost surely. Indeed service marks are not simultaneous, and the initial labels present in any cluster at a finite time form an interval. A merge of two disjoint consecutive intervals removes just the cut between them. The interval property follows from order preservation. Equivalently it suffices to check these facts for any finite set of consecutive initial labels, with a countable intersection over the sets.

The meeting time for $i<j$ is $\max_{i\le k<j}T_k$, and its mark $W_{ij}$ is the mark at that maximum if finite, and zero otherwise. Join distinct cuts $a<b$ by an edge if every $T_k$ strictly between them is strictly smaller than $\min(T_a,T_b)$. Adjacent cuts always have an edge. The graph has no crossing edges. Indeed edges $a<c<b<d$ joined as $(a,b),(c,d)$ would require both $T_c<T_b$ and $T_b<T_c$.

For a realized flow replace $\bar\beta$ in $C_{ij}$ by $W$ to define $\widetilde C_{ij}$. If $i-1=j$ then $\widetilde C_{ij}=0$ by antisymmetry. In all other cases
$$
 |\widetilde C_{ij}|\le\mathbf1_{\{\text{edge between }i-1\text{ and }j\}}.
\tag{NZ5}
$$
To verify this first take $i<j$. The four terms are the marks of the maximum over the interior interval of cuts $[i,j-1]$, over the interval extended by the left endpoint $i-1$, over the interval extended by the right endpoint $j$, and over the interval with both extensions. If the interior maximum is at least one endpoint time, that endpoint extension has no effect in either comparison and the difference vanishes. A tie at infinity has mark zero. Otherwise the result is the difference between the interior mark and the mark of the smaller endpoint, of absolute value at most one, with endpoint ties at infinity again giving zero marks. When $i=j$ the interior is empty and the same calculation uses interior mark zero. For $i>j+1$ reverse the interval and use antisymmetry, with an empty interior when $i=j+2$. This proves (NZ5).

On any $n\ge2$ consecutive cuts a graph with no crossings has at most $2n-3$ edges. One can draw the vertices in order around a convex polygon, and complete the noncrossing edges to a triangulation with $n$ sides and $n-3$ diagonals for $n\ge3$. For $n=2$ the statement is direct. By spatial stationarity, if $p_l$ is the probability of the edge $(0,l)$,
$$
 \sum_{l=1}^{n-1}(n-l)p_l\le 2n-3 .
$$
Divide by $n$ and let $n$ increase to obtain $\sum_{l\ge1}p_l\le2$. The expected degree at each cut is at most four. Conditional expectation in (NZ5) proves (NZ1).

## Step 3. Disjoint tests

If $F_a$ avoids $j,j+1,j+2$, the first term of the second identity in (NZ2) vanishes by independence. Also $\mathcal D_j^*F_a=z^{-1}(b_j-b_{j+1})F_a$. For each $i$, at most one of $\Delta_i F_a$ is nonzero, and its absolute value is at most two. Thus (NZ1) gives (NZ3). Finally the product mean of $\mathcal D_j^*F$ at any parameter $u$ near $z$ is zero even though the adjoint uses the parameter $z$: each of the two shifted terms in the adjoint contributes $u/z$ times the product mean of $F$. Its derivative at $z$ is therefore zero. This proves the statements for the density adjustment. $\square$



## Variations of functions observed on a pair of tags

Use the same infinite product equilibrium. For a cut $j$ observe the pair of tags from $j,j+1$ until they meet, together with the ordinary counts at their occupied sites during this interval, including the meeting mark. One may include the potential service marks at the current tag sites. Take any bounded measurable function $F$ of these observations and let $h_j(x)$ be its conditional expectation for initial ordinary counts $x$ under independent future clocks. Measurable versions suffice, since each map $x\mapsto x+e_k$ preserves absolute continuity with respect to $\nu$.

**Proposition 24. Author proof.**
$$
 \sum_{k\in\mathbb Z}\mathbb E_\nu|\mathcal D_k h_j|\le10\|F\|_\infty.
\tag{NZ6}
$$
This applies in particular to the meeting probability $\bar\beta_{j,j+1}$ itself.

**Proof.** With fixed clocks compare the ordinary system from $x$ with the systems from $x+e_k$ and $x+e_{k+1}$. In each comparison the extra ordinary customer is carried by the corresponding base tag trajectory from $k$ or $k+1$ since it moves only on a service unused by the base customers. The two modified ordinary systems coincide after $T_k$ on all subsequent events. Until one of these discrepancies meets a tag from $j,j+1$, the observed pair evolves as in the base system with identical ordinary counts at its current sites.

Take $k<j$, with a nonempty interval of cuts strictly between. For an effect on the observations, the inner two tags from $k+1$ and $j$ must meet strictly before both $T_k$ and $T_j$. Otherwise either the two modified systems have agreed before any contact, or the observed pair has already met without any contact. Finite ties are excluded by the distinct cut times. If contact never occurs the observations agree throughout. The required condition is exactly that $(k,j)$ be an edge of the cut graph. The case $k>j$ uses the same ordering, and an adjacent cut is always joined. For $k=j$ take the trivial bound. Thus the absolute difference of the two conditional expectations is at most $2\|F\|_\infty$ times the conditional probability of the edge, with the value one used at $k=j$. Summing and using the degree bound proves (NZ6). $\square$

