# An edge at a station selected by price

Use the moment class and family of clips of [154](../154-slope-control/proof.md), and compact labels $d$. Let $h$ be a stationary profile as in [117](../117-limits/proof.md), or a profile at any age $t\ge0$ from the affine line $di$. The recursion is the arriving one. Write $J_i=h_{i+1}-h_i$. At positive age or in stationarity the other two types of edges are the height at a station minus the previous height at either of its parents.

Fix real offsets on nonempty finite lists of stations, and let
$$
                U=\max_i(h_i+a_i)-\max_j(h_j+b_j).
$$
Choose any measurable integer $x(\lambda)$, $\lambda\in\mathbb R$. Both the offsets and the station choice may be sampled independently of the entire height process, jointly with each other. The lists and offsets determining $U$ must be the same at every price.

**Theorem.** If $D_x$ is the absolute value of a spatial edge $J_x$ or of either edge to a parent at station $x$, then, for every $\eta>0$, $u\ge1$, $L\ge0$,
$$
   \int_{\mathbb R}\mathbb E\left[
        \mathbf1_{|\lambda-U|\le L}\mathbf1_{D_{x(\lambda)}>u}\right]d\lambda
                       \le C_\eta (L+u)u^{1-r+\eta}.
\tag{SE1}
$$
The constants are independent of the choices, lists, offsets and age. No independence between $U$ and the edge is required. The price selector may vary arbitrarily fast. The proof also works for any real-valued measurable function of the profile, invariant under constant shifts, with supremum-norm Lipschitz bound two.

An application is to the price at which two terminals have equal ordinary scores in a fixed continuation. The boundary station selected by that continuation is independent of the input, but the equality price includes the input.

## 1. Resampling at a price

Condition on the independent data. We will use events $E_x$ depending only on weights in a finite deterministic set $S_x$ in the past of the profile, including its last layer. The sets translate with $x$ and the events use the same translated rule. Define $A_x$ as the maximum sum of absolute weights on any coordinatewise chain of distinct sites in $S_x$, using the usual up-right coordinates. The empty sum is allowed.

Replace all the weights in $S_x$ by independent fresh copies. Write $\widetilde A_x,\widetilde U$ for the new quantities. Then
$$
                      |U-\widetilde U|\le 2(A_x+\widetilde A_x).
\tag{SE2}
$$
Indeed start the recursion at a layer strictly earlier than the replaced weights with a common pin, or use the affine input. In the stationary case the earlier profile differences are independent of all subsequent weights and evolving them gives the original differences. The new field has the original law of differences. Each path uses a chain in $S_x$, which proves the bound for the whole profile up to a common additive constant. The same construction uses only a finite number of layers for each $S_x$.

For a number $a$ with $\mathbb P(\widetilde A_x\le a)\ge1/2$,
$$
 \int\mathbb P\{|\lambda-U|\le L,\ E_{x(\lambda)}\}\,d\lambda
       \le C\big((L+a)\mathbb P(E_0)+\mathbb E[A_0\mathbf1_{E_0}]\big).
\tag{SE3}
$$
At each fixed price require the independent replacement to satisfy the bound on $\widetilde A_x$, at cost at most two. By (SE2) the new price test has radius at most $L+2A_x+2a$. Drop the requirement on the replacement. The pair $(A_x,\mathbf1_{E_x})$ is independent of $\widetilde U$, since all weights in $S_x$ were replaced. The law of the pair does not depend on $x$, and the law of $\widetilde U$ is the original one for every price. Thus the enlarged interval integrates as an ordinary random interval of that radius under this fixed product law. This proves (SE3). It is essential here that the event being charged is a function of the replaced weights.

For any $S_x$ in a square of side $O(n)$, $n\ge2$, by (T3) of [115](../115-tail/proof.md) we can take $a=C n$. For every small $\epsilon>0$ we have
$$
              \mathbb E(A_x-C n)^+\le C_\epsilon n^{3-r+2r\epsilon}.
\tag{SE4}
$$
In fact for dyadic levels $b$ from one up to $n^{1-\epsilon}$, (T3) bounds the counts above $b$ in absolute value by $C(n b^{-r/2}+n^{\epsilon/2})$ except on an event of probability smaller than every power of $1/n$. The sum of twice the levels times these counts is $O(n)$. The clipped contribution on the exception is polynomially bounded since a chain has length $O(n)$. Above the cutoff use the total of all large absolute weights, of expectation $O(n^2 n^{(1-\epsilon)(1-r)})$. These arguments may also delete any prescribed site from the set.

## 2. Straight runs with the price restriction

For a fixed output use the up-right orientation of 154 with the last vertex omitted, so a parent is reached by one positive coordinate step. Consider a run of at least $K$ steps in one axis direction by a recovering path or a winning path to the initial affine line. For all sufficiently large integer $K$, by 154 this is contained, up to a null set, in the union over $n=2^jK$ of ordinary events $E_n$ with threshold $(C_*+2)n^{1-\epsilon}$ and
$$
                     \mathbb P(E_n)\le C n^{2-r+2r\epsilon}.
$$
Use the whole test square of side $2n$ as the replacement set, restricting to the counted layers if there is a finite horizon. We can omit $n$ larger than the affine age in that case. All the tested weights are in the set. By (SE3) and (SE4), the integral with the price test and the run at the chosen site is at most
$$
              C\sum_{n=2^jK}(L+n)n^{2-r+2r\epsilon}
                  \le C(L+K)K^{2-r+2r\epsilon} .
\tag{SE5}
$$

We will also need an ordinary event $E_n$ together with
$$
         D_z'=\{w<|\omega_z|\le H^{1-\epsilon}\},\qquad H\le n,
$$
for a prescribed site in the square and counted layers, at a fixed displacement from the output. This site also translates with the price-selected station. The contribution with the price test and both conditions is at most
$$
                 C (L+n)n^{2-r+2r\epsilon}\mathbb P(D_z').
\tag{SE6}
$$
To see this, $\mathbb P(E_n\cap D_z')\le C n^{2-r+2r\epsilon}\mathbb P(D_z')$ as in (T10) of 115. Replace just $z$, requiring the new absolute weight to be at most $H^{1-\epsilon}$, of probability at least one half for large $H$. Every ordinary test value changes by at most $2n^{1-\epsilon}$. Thus the product sample independent of $D_z'$ fails a test with constant $C_*$. This gives the probability bound. To apply (SE3) to the whole square, on $D_z'$ we have $A_x\le n+A_x^{\setminus z}$ where the latter maximum omits $z$. Bound the part above $C n$ by (SE4) for the set omitting $z$, independently of $D_z'$. The part below $C n$ uses the joint probability bound. This proves (SE6) for large $H$, the range we need.

## 3. Edge comparison

It is enough to handle a single parent and large integer $u$. Smaller $u$ use the trivial bound $2L$ and other thresholds follow by rounding. Take the parent at $z+e_1$ in the up-right convention with output $z$. The edge is bounded below by $\omega_z$. For a first horizontal step after $j$ vertical steps, the upper bound is
$$
           \omega_{z+j e_2}
               +\sum_{i<j}\big(\omega_{z+i e_2}-\omega_{z+e_1+i e_2}\big)
\tag{SE7}
$$
by testing the second column up to the same point, as in (T9) of 115. For a wholly vertical path at affine age $t\ge1$, take $j=t-1$ and add $|d|$ as in (AE5) of [151](../151-affine-edges/proof.md). Thus only the sites at counted levels are needed. The other orientation interchanges the two axes.

Set $K=\lceil u^{3/2}\rceil$, $w=u^{1-\epsilon}$. By (SE5) the price contribution of runs of length at least $K$ is bounded by
$$
              C (L+K)K^{2-r+2r\epsilon}
                          \le C (L+u)u^{1-r}.
$$
For the $L$ term this uses $3(r-2)/2>r-1$ and for the other term $3(r-3)/2>r-2$. Both are strict for $r>5$, for $\epsilon$ sufficiently small depending on $r$.

Consider the two columns up to $K$, cut short at the counted levels if necessary. Clip just for the comparison at $\pm w$. As in 115, by Bernstein's inequality the chance that any clipped partial difference sum exceeds $u/2$ is at most
$$
        C K\exp\{-c u^2/(K+wu)\} .
$$
The summands over the paired indices are independent centered bounded differences with bounded variance. The clipped single-site term and $|d|$ cost less than $u/2$ for large $u$. The price contribution of the exceptional partial sums decreases faster than any inverse power of $u$ times $1+L$. Indeed apply (SE3) on these two columns. The chain maximum has second norm $O(K)$ by summing all their absolute weights, so use Cauchy–Schwarz on the exception and take $a=C K$.

It remains to charge a magnitude above $w$ in the comparison up to the end of the run. This includes also the possible large negative output weight. For columns up to height $u-1$ use (SE3) on each individual site, with $a$ a fixed large constant. For any threshold $l\ge1$ the price integral for one specified magnitude above $l$ costs at most $C(L+l)l^{-r}$ by the moment bound. Thus these two initial parts cost at most $C (L+u)u^{1-r+r\epsilon}$.

For $H=2^i u<K$ consider the indices from $H$ to $2H-1$ that can occur in (SE7) below the cutoff $K$. Magnitudes above $H^{1-\epsilon}$ cost at most $C(L+H)H^{1-r+r\epsilon}$ on this range by the one-site estimate. For the others above $w$ we also require a run of length at least $H$. Apply (SE6) for each site with $n=2^jH$, $j\ge0$, since such a site is in the test square. Sum first over $n$, then over at most $2H$ sites. This costs at most
$$
                C u^{-r+r\epsilon}(L+H) H^{3-r+2r\epsilon}.
$$
Both bounds are summable over these dyadic $H$, with the sums at most $C_\eta(L+u)u^{1-r+\eta}$ by choosing $\epsilon$ sufficiently small in terms of $\eta$ and $r$. This proves (SE1) for the two edges to parents. The spatial difference is the difference of two such edges to a common parent, so apply the two bounds with threshold $u/2$. At affine age zero the spatial difference is deterministic. This finishes the proof. $\square$
