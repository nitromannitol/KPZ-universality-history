# Logarithmic information at a single mean

This is a conditional author proof. Use the same hypotheses as [Lemma 45](hidden.md) and [Proposition 48](anchors.md), including (WC1) at the selected direction. In particular all the width, count and density estimates in those notes are being used only under that hypothesis.

## Theorem 49

Under (WC1), for all integers $n\ge1$,
$$
 \mathsf I(\mathcal I_{[-n,0)};\mathcal I_{[0,\infty)})\le C\log(2+n).
 \tag{D49.1}
$$
We compare the true joint law at a fixed code to one obtained by replacing the anchor heights by independent uniforms on sufficiently large intervals. The key point is that a comparison of density in one height is possible while conditioning on all later winning paths, since these avoid the hidden part of the path supplying that height.

### Step 1. The comparison at fixed code

For a finite right length $m$ let $X,Y$ be the two vectors of centered heights relative to zero on $[-n,0)$ and $[1,m]$, respectively. They are in invertible linear correspondence with the two vectors of centered increments. Use the labels, sources, buffer and order of Proposition 48, including its additional right starts. Write
$$
 U=B^c(0,P),\qquad V(z)=B^c(z,P)-U=B^c(z,0).
$$
To the discrete label $\mathcal B$ add the least dyadic integer $L\ge1$ bounding the absolute values of $U$ and $V((i,0))$ on the entire buffer. Denote the enlarged label by $B_*$ and its values by $\ell$. The additional coding cost is bounded by $C\log(2+L)$. In fact
$$
 \mathbb E[(1+D_0)\log(2+L)]\le C\log(2+n).
 \tag{D49.2}
$$
The fixed-height value $U$ has all finite norms at most $C_p H$ by the unit moments. The maximum of the absolute centered heights through the random buffer has all finite norms bounded independently of $n,m$ by the unit moments and the tails of $D_0$ on deterministic dyadic intervals, using Cauchy–Schwarz. Since $H\le C(2+n)^9$, (D49.2) follows for example by taking the second norm of $\log(2+L)$ and using Cauchy–Schwarz once more.

At fixed label $\ell$ there is a product reference law $Q_X^\ell\otimes Q_Y^\ell$ of two output vectors. Draw the two sources from their original independent product laws. Decode the lists by their ranks using the corresponding source. Use independent auxiliary uniforms as follows.
* For each buffer site except zero use an independent uniform on $[-L,L]$ for its centered height relative to zero. The reference value at zero is zero. Give only the right receiver an additional independent uniform $u$ on $[-L,L]$ in place of $U$.
* For every anchor of a used index $r$ use an independent value $v$ uniform on $[-b_r^4 A_r,b_r^4 A_r]$.
* For starts outside the buffer use the maximum rule of Proposition 48 with the new anchor values and, on the right where permitted, the additional candidate with $u$ subtracted. Use any fixed output when the corresponding receiver's rank data are invalid or no feasible candidate exists.

At this fixed label the values for a receiver use only its own source and its own auxiliary uniforms. Only the additional candidates on the right require $u$. The two vectors are therefore independent. We claim for every nonnegative bounded Borel test $G$,
$$
 \mathbb E[\mathbf1_{B_*=\ell} G(X,Y)]\le C_\ell\,(Q_X^\ell\otimes Q_Y^\ell)(G),
 \qquad \mathbb E\log C_{B_*}\le C\log(2+n).
 \tag{D49.3}
$$

### Step 2. Buffer and seam value

Keep all weights except the buffer sites on row zero fixed. The map from the buffer uniforms to the uncentered heights relative to $P$ is triangular with unit diagonal in decreasing order of columns. Indeed the height at each site equals its weight plus the larger of its two successor heights. The rightmost successor outside the buffer and all successors one row up are fixed. Subtracting deterministic means, and then changing to $U$ and the centered heights relative to zero at all other buffer sites, preserves volume. Thus the joint law of these variables conditionally on the fixed weights has density at most one. Replace them by the indicated uniforms, at a multiplicative cost $(2L)^{2D_0+1}$. This step is a domination for arbitrary nonnegative tests, with any restrictions expressed in the new variables. In particular we retain only the necessary restrictions used in Steps 3 and 4 below. The buffer coordinates of the sources are not needed again and can be resampled independently.

For a remaining true anchor $z$ use the value $B^c(z,P)-u$. Here $B^c(z,P)$ uses no buffer coordinate. A start outside the buffer can have a true winning path whose original maximality involved competitors through the buffer. In retaining a recovery condition for such a start, use **maximality among paths avoiding the row-zero buffer**, with the original terminal heights at the indicated upper row relative to $P$. These paths and scores are independent of the discarded weights. The original path satisfies this requirement since it avoided the buffer and was globally optimal. The same restricted notion applies to all subsequent uses of recovering paths from those starts. Uniqueness between prescribed endpoints holds almost surely. For maximizing to an upper row with the true terminal heights, uniqueness still holds: two different first-entrance paths have distinct sets of counted vertices in the independent lower rows, and the upper heights are fixed when these weights are varied. The maximum is attained in the true configurations. In the retained comparisons it suffices to use configurations with an attaining path whenever such a path is specified.

For later use, this restricted maximality is consistent at different heights. A path maximizing to a row at height $s\ge1$ with actual terminal heights relative to $P$ may be continued above that row by a true recovering path. Every continuation value at rows at least one is the true Busemann height, because the row-zero restriction no longer applies. Domination and a recovering extension give the same restricted maximum at every positive row. Thus a true winning prefix as above is characterized by its being part of this unique restricted path, together with the side and first-entrance conditions of the candidate.

### Step 3. Conditions kept when inserting an anchor value

Take the anchors in the order of Proposition 48. Their positions are fixed by labels and by weights in the listing regions, disjoint from all the $\mathcal D_r$. At any step some initial segment of the anchor values is artificial, the rest are true as in Step 2, and the additional right candidate, when available, is last and uses its true upper field with $u$ subtracted. For each start outside the buffer use the winning order in the maximum rule with these values. A true winner means one of the remaining true anchors or an additional right candidate. A true winner must attain the restricted maximum of Step 2 relative to $P$ minus $u$.

Here is an explicit list of requirements retained at this step. We will only need to prove the comparison on the set satisfying them.
1. All rank data are valid and all relevant starts have a feasible candidate.
2. At each remaining true anchor, with $r,b,h,t,e,A,l$ as in Proposition 48, its absolute value after subtracting $u$ is at most $b^4 A$. Its actual maximizing continuation to the first entrance on row $e$ stays in the strip of Proposition 48. The absolute centered heights relative to $P$ minus $u$ on the top of this strip are at most $b^4 A$. All centered scores from this anchor to row $t$ staying in the strip are bounded above by $2 b^4 A$.
3. Each true winner has a restricted maximizing path as in Step 2 up to its winning anchor, or to row $H$ in the additional case. The prefix up to a true winning anchor is required to use its receiver's allowed paths. At the same index $r$, the remaining true anchor paths are pairwise disjoint through rows $[t,e)$. Each remaining true anchor path in its interval $[t,e)$ avoids the prefix to every strictly later true winner from any of the considered starts.

At the initial step these are necessary conditions by Proposition 48, Step 2 and the additional right starts rule. No event used solely to select the label, such as the guard-site or count tests, is kept. The restrictions involving artificial winners only concern their scores in the maximum rule. In particular no recovery condition for an artificial winner is imposed. We may discard ties involving an artificial value. Indeed each artificial value is an independent continuous variable, and the alternative scores for the same start do not use that value. This is a null-set assertion for the successive comparison laws before imposing requirements.

For a true anchor about to be replaced, with parameter $b$ and current index $r$, put $I=[-b^4 A,b^4 A]$. With all earlier artificial variables integrated against their prescribed laws, the claim for this step is
$$
 \mathbb E[\mathbf1_{\text{current requirements}} G(\text{current output})]
 \le C b^C\,
 \mathbb E[\mathbf1_{\text{next requirements}} G(\text{next output})].
 \tag{D49.4}
$$
The next expectation uses one additional independent uniform on $I$. All expectations use the original independent weights of the two sources and the auxiliary laws already prescribed.

### Step 4. Proof of (D49.4)

Fix the data other than the weights of $\mathcal D_r$, including all earlier artificial values and $u$. In the current event partition by the winners for all the finitely many starts. For true winners later than the anchor being replaced, prescribe their restricted maximizing paths through their winning anchors. For additional right winners prescribe their paths to height $H$. For every other remaining true anchor at this same index prescribe its maximizing continuation through row $e$. For a start winning at another true anchor at this same index, extend its prescribed prefix through row $e$ by the prescribed anchor continuation. These choices are countable. No path of the anchor being replaced is fixed.

Freeze the weights on the prescribed paths inside $\mathcal D_r$ and integrate over them afterwards. A prescribed path from a start must maximize up to its indicated terminal row with true terminal values relative to $P$. In all cases this terminal row is at least $e$. This holds for a strictly greater dyadic index by (D48.1), and for the same index by the extension just described. Thus its final values and the scores on the prescribed paths are fixed when the remaining coordinates in $\mathcal D_r$ vary. Path maximality restricts those coordinates to a convex decreasing subset of the cube, given by upper bounds on all competing path scores, with nonnegative coefficients. The same applies to the continuations from other anchors at this index. Prescribe only choices consistent with the retained requirements on the fixed paths. In particular the stipulated separations among these paths and the conditions on the later true anchors are preserved when their maximality is retained. For the latter assertion, all paths and tests *starting* at anchors with strictly larger index use rows at least $e$. The intervals of rank lists are disjoint from $\mathcal D_r$ as well.

On these data the current anchor value equals a maximum $Z$ over paths from this anchor to the top of the strip that stay in the strip and avoid every frozen vertex in the hidden rows. The retained disjointness guarantees this equality on the event being bounded. If no path is available there is no contribution. In the maximum use the true top heights relative to $P$ minus $u$, with the centered passage scores. The segments before row $t$ and the terminal heights are fixed, so $Z$ is a maximum of centered hidden-row scores with additive offsets bounded above by $3 b^4 A$. Only the coordinates in $\mathcal D_r$ not frozen are used in those scores. The hypotheses of Lemma 45 hold with
$$
 R=2 b w_r/w_l,\qquad F=4 b^4 A/A_l
$$
enlarged to at least one if necessary. Indeed (D48.2) supplies the needed lower bound on $l$ and the strip contains the paths. By (D45.1) the density bound is at most $C b^C/A$ throughout $I$. The upper bounds on the pre-strip and terminal parts in requirement 2 for this estimate concern fixed data only. They may be discarded after this estimate.

Replace the particular anchor value symbolically by a parameter $v\in I$. With the prescribed choices the winning score for each start is now a fixed affine function of $v$, as follows.
* If the prescribed winner is the anchor now being replaced, its prefix maximum uses only rows below $t$, so the score is a fixed quantity plus $v$.
* If the prescribed winner was already artificial, its prefix ends at height at most $h$ and its score is fixed.
* For a later true winner the prescribed path and terminal data give its score. Under the maximality conditions the prescribed path is still optimal. The value is fixed.

Consequently all the current outputs on this part of the partition are a fixed function of $v$. Require every competing candidate score to be no larger than its prescribed winning score. This gives further affine upper bounds as in Lemma 46, since a prefix maximum can be expanded into separate inequalities on paths, and coefficients of remaining weights in their scores are nonnegative. In this expansion all remaining true anchor prices except the one under replacement are fixed, either by their prescribed maximizing paths or by their greater heights. The additional right candidate can be expanded over paths to row $H$ with its actual upper heights as well. Call the resulting intersection of upper bounds $K_v$, including the path maximality constraints. For a prescribed later true winner check also that no earlier remaining true anchor is eligible and tied on its prescribed prefix. Such a tie would have to be on the very same restricted maximizing path, by uniqueness, and an earlier anchor would occur at or before the endpoint of the prescribed prefix. This check depends only on its vertices and the allowed domains. It is therefore valid to discard inconsistent prescribed choices. Ties involving an artificial value, including the new independent $v$, are null after integration. The other true winners and any further separation conditions involving them are then exactly as retained in the next requirements.

All original configurations on this part of the partition therefore contribute at most the integral with $Z\in I$ and $K_Z$, testing $G$ on the fixed output function of $Z$. Apply (D46.1) to the remaining uniform coordinates. This dominates the contribution by
$$
 \frac{C b^C}{A}\int_I
 G(\text{prescribed output at }v)\,\mathbb P(K_v)\,dv,
$$
where the inner probability is over just these remaining coordinates. The path constraints ensure that the prescribed output there agrees with the maximum rule with the new price $v$. All requirements for the remaining true anchors and winners hold there. In particular a path that used to win at the current anchor is now an artificial winner and no longer needs to be a recovering path. We have not conditioned on the current winning paths after the new price is inserted.

On integrating the frozen coordinates and summing the choices, the indicated right sides do not count a configuration more than once, outside a null set for the new law. Indeed winners are determined by the maximum rule with its ordering, and all prescribed paths for later winners and for other remaining anchors are their unique maximizing paths. There is no multiplicity from a choice of path for the anchor being replaced. This argument uses uniqueness in the unrestricted product law with the artificial values, so closed inequalities used to impose maximality cause no change. The comparisons apply first to nonnegative bounded tests and all the disintegrations are justified by Tonelli. Multiplication by $|I|=2 b^4 A$ to normalize the new price law gives (D49.4).

### Step 5. Information

After all insertions drop the remaining restrictions. By Steps 2 to 4 the inequality (D49.3) holds with
$$
 C_\ell=(2L)^{2D_0+1}\prod_{r\text{ used}}(C b_r^C)^{b_r^2}.
$$
Its expected log has the bound stated by (D49.2) and the uniform moment bounds in Proposition 48.

Let $q_\ell$ be the actual probabilities of the labels. The measure domination in (D49.3) gives that the relative entropy of the law conditional on the label with respect to $Q_X^\ell\otimes Q_Y^\ell$ is at most $\log(C_\ell/q_\ell)$ when $q_\ell>0$. It bounds the conditional mutual information at this label, by subtracting the relative entropies of the marginals. Hence
$$
 \mathsf I(X;Y)\le H(B_*)+\mathsf I(X;Y\mid B_*)
 \le 2H(B_*)+\mathbb E\log C_{B_*}\le C\log(2+n).
$$
The prefix-code estimates and (D49.2) were used in the last step. The estimate is uniform over the finite right length $m$, so increasing that length proves (D49.1) as in Theorem 41. $\square$

## Scope

This bound concerns the information in the entire vectors. Even a bounded amount of information can carry a signal of the size of a block average's standard deviation. The estimate does not prove (D44.1) or the Brownian limit.
