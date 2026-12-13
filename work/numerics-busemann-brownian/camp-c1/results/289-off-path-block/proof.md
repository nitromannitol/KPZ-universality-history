# Lower deviations beside the selected history

Assume the hypotheses, ordinary finite arrays, price and level measure $\mathcal P_R$ of [288](../288-loss-resampling/proof.md), with either of its rules for $y$. All weights before the affine line are unnecessary. Choose a deterministic nonempty finite set
$$
      E\subset\{(j,l):0\le j\le L,\ |l|\le L\}
$$
of distinct integer offsets, $L\ge1$. At a strict loss let
$$
      w_{j,l}=\omega(y+l,t-j),\qquad
      A_E=\{t>\max_E j,\quad y+l>P_j\text{ for every }(j,l)\in E\}.
$$
Write $N=|E|$. For a Borel decreasing event $D$ on $\mathbb R^E$ and $K,B\ge1$ with $\mathbb P(\omega\le B)>0$, let $p_B(D)$ be its probability under independent weights with the individual law conditioned on $\omega\le B$. Then
$$
 \mathcal P_R\big(A_E,\ w\in D,\ \min_E w_{j,l}\ge-K\big)
 \ \le\ \frac{2L+1}{2}
           (2R+N(K+B))^2 p_B(D).                            \tag{OB1}
$$
The factor $2L+1$ may be omitted for $y=x$. There is no cost for the number of cuts or the number of possible histories in this estimate.

For example, let $0<\gamma<2$, $L=\lceil R^\gamma\rceil$ and $\mu=\mathbb E\omega$. Fix $c>0$. On any family of at most $C R^C$ deterministic sets $E$ as above of sizes $N\le C L$, the measure of a union of
$$
                  A_E,\qquad \sum_E(w_{j,l}-\mu)<-cR         \tag{OB2}
$$
is bounded for large $R$ by
$$
         C' L^2 R^{2-r(1-\epsilon)}+O_M(R^{-M})
                                                               \tag{OB3}
$$
for every $M>0$, provided $\epsilon>0$ is sufficiently small depending on $r,\gamma$. If $2\gamma<r-2$, this is summable over dyadic $R$ for small enough $\epsilon$. For sets on the particular ray $l=1-j$ the $L^2$ can be replaced by $L$, yielding summability for **all** $\gamma<2$ when $r>5$. All these conclusions apply uniformly to sufficiently high two-sided clips with the corresponding means. Reflection gives the other side of the right loss.

## 1. Multiple increases

At fixed array, price, age and level on $A_E$, increase weights on any subset of $E$, by a total of $v$. The resulting changes $\delta_i=h'_i-h_i$ satisfy
$$
           0\le\delta_i\le v,\qquad
               \delta_i\le\delta_{i'}\quad(i<i'\le y).        \tag{OB4}
$$
To see this take an old maximizing path to $i'$ lying weakly to the left of the old leftmost maximizing path to $y$ at all layers. Such paths exist because leftmost optimal histories are ordered. Explicitly, at a common site take the smaller maximizing predecessor, and histories in this rule cannot reverse order or separate again going backwards after a meeting. Hence every altered site is strictly right of this old path at its layer. If $\delta_i>0$, take a new maximizing path to $i$ and consider the **last** site with positive increase visited by that path, in forward order. It must subsequently meet the old path to $i'$ since its endpoint is left of $i'$. Splice the prefixes to the opposite tails there. The new prefix retains all its increases, the old path uses no changed sites, and the new tail after this meeting has no increases. This gives $h'_i+h_{i'}\le h'_{i'}+h_i$, proving (OB4).

With $u'=u+\delta_x$ this gives the strict loss at the same age and the gap bound $0<\mathcal M'-u'\le2R+v$, as in (LR6) of 288. With rule (LR2) and its original tolerance $R/2$, $y'$ exists, $y'\le y$ and either $y'=y$ or $\delta_{y'}>0$. In the latter case some altered site must reach $y'$ by a directed path, so $y'\ge y-L$. For the fixed rule $y'=x=y$.

## 2. Coupling and summation

Expand by the age and the value of $y$, so the set of sites is deterministic. Condition on all other sites. On the sites of $E$, also condition on which weights exceed $B$ and on their values. In these coordinates retain the common values. The other weights have independent laws conditioned to be at most $B$. Let $p$ be the resulting conditional probability of $D$. It is at most $p_B(D)$ since replacing each exceptional value by an independent draw at most $B$ can only aid $D$.

Whenever $p>0$ couple a sample conditioned also on $D$ to one without this last condition so that the second sample is coordinatewise larger or equal. Indeed, reveal the first sample sequentially. Given each admissible past, the one-coordinate conditional law is tilted from its product marginal by a nonnegative decreasing function, the conditional probability of $D$ over the remaining ordinary draws. Its distribution function dominates the untilted one by the covariance inequality for two decreasing functions of a real variable, obtained by taking an independent copy and multiplying differences. Use fresh independent uniform variables for the pairs of quantiles, keeping the second sample unconditional given the high sites. This also handles atoms. The test $\min_E w_{j,l}\ge-K$ and $A_E$ are imposed on the resulting first sample, outside the conditioning for this construction.

Pay the factor $p$ for using the first sample. On the event in (OB1), the second array is obtained by increases of total at most $N(K+B)$, since the weights above $B$ have not changed. Apply §1 to the paired samples. At each fixed age and proposed $y$, the coupling is independent of $u$ and the change of $u$ is a translation for fixed arrays and price. The boundary $x$ used in the translation depends solely on the continuation and price. Relax the first sample tests to the new strict loss and gap bound, existence of $y'$ and $y'\le y\le y'+L$. Bound $p$ by $p_B(D)$ and remove all other conditions. After integrating out the high-site data and exterior, the second array now has the ordinary product law at every proposed age and site. The new array, price and translated level allow at most one age with a strict loss and at most $L+1$ candidate values of $y$, or just one for the fixed rule. Integrate on the price-level triangle of [288](../288-loss-resampling/proof.md) with gap at most $2R+N(K+B)$. This proves (OB1), even with $L+1$.

## 3. Application

Take $B=K=R^{1-\epsilon}$. On the event in (OB2) with all the weights at least $-K$, membership holds in the decreasing event
$$
                \sum_E(\max(w_{j,l},-K)-\mu)<-cR .
$$
Under the law conditioned to be at most $B$, these truncated variables have bounded variance and their individual means differ from $\mu$ by at most $C K^{1-r}$ using the $r$th moment. Consequently their total mean error is $o(R)$ for small enough $\epsilon$. Bernstein's inequality bounds $p_B$ by
$$
         C'\exp\{-c'\min(R^2/L,R^\epsilon)\}.
$$
The factor in (OB1) and the number of sets are polynomial, so this part costs $O_M(R^{-M})$ at every fixed $M$.

For the other part every relevant site with weight below $-K$ is at offset $(j,l')$ from the history as in (LR3), with $0\le j\le L$, $1\le l'=y+l-P_j\le2L$. This accounts for **all** the sets simultaneously. Use (LR3) with the bound $C R^{2-r(1-\epsilon)}$ from the moment assumption. On the ray $l=1-j$, $P_j\ge y-j$ forces $l'=1$. These counts give (OB3) and its ray variant. All moment, quantile and conditional estimates used here are uniform for the stated clips. The argument with station order reversed uses the rightmost histories and the mirrored offsets. $\square$

For instance, follow the leftmost history backwards from $y$. As long as all preceding steps decrease the station, $P_j=y-j$. The detour to $y+1$ can use the sites $(y+1-j,t-j)$ in parallel on that run. Thus lower deviations of the detour of length up to $R^\gamma$ can be handled even after the choice of price, level and cut. The same calculation does not control high scores on the maximizing run itself.
