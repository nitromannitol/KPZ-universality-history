# Restoring a low weight near a cut selected by the loss

Use the finite affine setting of [285](../285-spatial-deletion/proof.md), including the ordinary chain through $T$, the two terminals at stations $0,k$ and the price $\lambda$ at $k$. Assume $\mathbb E|\omega|^r<\infty$, $r>5$. The affine line has slope $d$. Write $\mathcal M=\max(H_0(T),H_k(T)+\lambda)$ and $\mathcal L_s$ for the ordinary restricted left maximum at age $s$. Use the following positive measure on the ordinary array with a price, an absolute score level $u$ and a cut. For $R\ge1$ it integrates by
$$
   \mathcal P_R(\phi)=
    \mathbb E\int_{\mathbb R^2}\sum_{s=1}^T
       \mathbf1_{\mathcal L_s<u<\mathcal L_{s-1}}\,
       \mathbf1_{\{R\le\mathcal M-u\le2R\}}\,\phi\,du\,d\lambda .
                                                                  \tag{LR1}
$$
This measure has mass at most $2R^2$, since at fixed array and price the loss intervals are disjoint and the price on a strict loss satisfies
$$
            0<\lambda-\big(H_0(T)-H_k(T)\big)\le\mathcal M-u .
$$
Only null sets of tie prices are omitted. All uniform statements below allow arbitrary $k,T$.

At a strict loss put $t=T-s$, $h=H(t)$, $z_i$ the priced continuation from this cut, and $x$ the last left station on the **next** cut, with the convention of 285. Use $a,b$ as in (SD3). Then $a<b$, the older boundary is $x-1$ and
$$
             \mathcal L_s=\max_{i<x}(h_i+z_i),\qquad
             \mathcal L_{s-1}=\max(\mathcal L_s,h_x+a).
$$
In (LR1) define
$$
               y=\min\{i\ge x:h_i+z_i>u+R/2\}.                \tag{LR2}
$$
The set contains a right winner. For an integer $0\le j<t$ let $P_j$ be the **leftmost** ancestor of $y$ at time $t-j$ among maximizing histories to $y$ in the ordinary affine chain. In particular $P_0=y$.

**Theorem.** For every fixed pair of integers $j\ge0$, $l\ge1$, and $K\ge1$,
$$
  \mathcal P_R\{j<t,\ \omega(P_j+l,t-j)<-K\}
      \ \le\ C\,
        \mathbb E\big[(R+|\omega|)^2\,;\ \omega<-K\big].
                                                                  \tag{LR3}
$$
Here $\omega(i,v)$ denotes the arriving weight in the affine chain at $(i,v)$. A second version takes $y=x$ instead of (LR2) throughout, dropping its high-score requirement. Reflection gives the versions for a right loss, using the rightmost ancestor and a site on its left. Constants can be chosen uniformly for sufficiently high two-sided clips, using the original-law bound on the right of (LR3).

For example, choose any deterministic set of at most $R^{3+\delta}$ offsets $(j,l)$ at scale $R$ with $0<\delta<r-5$. The sum over dyadic $R\ge1$ of (LR1) restricted to a negative weight below $-cR$ at any of these offsets, for fixed $c>0$, is bounded uniformly. In the actual positive gain of (SD3) at shift one, (LR2) satisfies
$$
                        h_y-h_{y+1}>R/2-d                      \tag{LR4}
$$
on the contributing levels of (LR1). In particular the bound controls a negative weight at the neighboring station and any prescribed polynomial number as above of off-path positions that could contribute to such a large gradient. It does not estimate a large **positive** weight on the path.

## 1. Ordered changes at a fixed cut

Fix one array, price, level and loss as in (LR1), with $j<t$. Increase the weight at station $b_*=P_j+l$ on layer $t-j$ by $v\ge0$, using primes for the new data. This layer precedes every weight in the continuation scores $z_i$. Put $\delta_i=h'_i-h_i$. We have
$$
           0\le\delta_i\le v,\qquad
                 \delta_i\le\delta_{i'}\quad (i\le i'\le y).    \tag{LR5}
$$
For the second assertion take leftmost maximizing origins on layer $t-j$ for each station at the cut. These are nondecreasing in the station by path exchange, so the old one for $i'$ is at most $P_j<b_*$. If $\delta_i>0$, every new optimal path to $i$ must pass through $b_*$ on that layer. Consider first $i<i'$. These two suffixes must intersect by order of their endpoints. Exchange their tails to bound $h'_i+h_{i'}\le h_i+h'_{i'}$, since only the weight on the starting layer has changed. This proves the ordering, also valid if $j=0$ since then all heights at $i\le y$ are unchanged. The case $i=i'$ is immediate.

Change the level to
$$
                          u'=u+\delta_x .
$$
By (LR5) and $x\le y$, all the earlier left scores at $i<x$ increase by at most $\delta_x$ and the candidate $h_x+a$ increases by exactly $\delta_x$. Thus
$$
        \mathcal L'_s<u'<\mathcal L'_{s-1},\qquad
                           0<\mathcal M'-u'\le2R+v .           \tag{LR6}
$$
The continuation and therefore the preference boundary at this cut are unchanged. The upper bound follows from $0\le\mathcal M'-\mathcal M\le v$. For (LR2), compute $y'$ with the new data and the **same** $R/2$ tolerance. This set contains $y$ since $\delta_y\ge\delta_x$, hence $y'\le y$. If $y'<y$ then $\delta_{y'}>0$ since this candidate did not previously pass and $u'\ge u$. With the second version of the theorem we simply use $y'=x$.

## 2. Recovering the site after the change

In the new array let $P'_j$ be the leftmost maximizing ancestor of $y'$ as in the original rule. Then
$$
                         b_*\in\{P'_j,P'_j+l\}.               \tag{LR7}
$$
Indeed if $\delta_{y'}>0$ then every such ancestor is $b_*$. Otherwise $y'=y$ and the original leftmost ancestor still realizes the maximum. No new ancestor strictly to its left can have appeared since only the weight at $b_*>P_j$ changed on the starting layer. The assertion follows. This proof also covers the fixed rule $y=x$.

To integrate, assume first $K>B_0$ for a fixed $B_0\ge1$ with $\mathbb P(|\omega|\le B_0)\ge1/2$. Expand the event in (LR3) by its selected age and changed station. At the specified site draw the old weight $\alpha<-K$ with its unnormalized marginal there, and the new weight independently with its ordinary marginal restricted to $[-B_0,B_0]$. The additional restriction costs at most a factor two. The increase $v$ is at most $|\alpha|+B_0$. For each fixed age, price, station and pair of arrays the level change is a translation with unit Jacobian, since $\delta_x$ is then independent of $u$. Before summing, relax the conditions on the old data to (LR6) with $v$ replaced by $|\alpha|+B_0$, the existence of $y'$ when needed, and (LR7). Drop the bounded-value restriction in the new array. For each specified site, integration now uses an ordinary new array and the separate subprobability law of $\alpha<-K$. These are the same measures at every candidate site, so we can sum pointwise on them. At fixed new array, price and new level there is at most one possible age by the strict loss condition. The boundary and the new rule for $y'$ determine $P'_j$, so at most two stations contribute by (LR7). The area in price and level is at most $(2R+|\alpha|+B_0)^2/2$ by the same disjoint triangle bound as in (LR1). This proves (LR3) for this range of $K$.

For $1\le K\le B_0$ one can instead choose the new sample in $[-K,\infty)\cap[-B_1,B_1]$ whenever that event has probability bounded below. More explicitly choose a fixed $b_1$ with $\mathbb P(|\omega|\le b_1)\ge3/4$. If $\mathbb P(\omega<-K)\ge1/4$, use the total mass bound. Otherwise use $B_1=b_1$ in this restriction, of probability at least $1/2$, and the same argument. This also shows uniformity for the clips since the clipped lower-tail expectation is bounded by the original one.

The union and summation assertion uses $C_c R^{2-r}$ at one offset for large $R$. Finally a contributing level in (SD3) belongs to the left loss with $u>\max_{i\ge x}(h_{i+1}-d+z_i)$. Using $i=y$ gives (LR4). The right-loss conclusion follows by reflecting the ordinary affine chain and interchanging terminals and prices up to a common translation, or by reversing the station order in (LR5)–(LR7). $\square$
