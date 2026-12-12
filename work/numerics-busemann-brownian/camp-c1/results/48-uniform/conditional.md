# Conditioning on a single value

Fix $B,R\ge1$ and use the data of [Theorem 2](mass.md), now with $|m-m_*|\le R\sqrt w$. Let $s$ be a cut with $\gamma t\le s\le(1-\gamma)t$ for fixed $0<\gamma\le1/2$. For large $t$ choose any minimum in $V$ and extended path attaining its cost. We also allow the set of all such paths.

**Corollary 3.** Under the conditioning $V=m$ the following bounds hold uniformly in all the deterministic data, with constants depending on $B,R,\gamma$.

* The largest absolute displacement $|j-vs|/w$ from the predicted center of the cut over the intermediate stations of **all** such paths has every fixed moment bounded, using a common translation if necessary.
* For each event $G$ measurable with respect to just the first or just the second of the two clock intervals, and any fixed $0<\theta<1$,
$$
 P(G\mid V=m)\le C_\theta P(G)^\theta .
 \tag{UN6}
$$

**Proof.** Write the intermediate positions in bins $b=\lfloor(j-vs)/w\rfloor$. On the event tested, if a minimizing path uses bin $b$, the value with the intermediate position restricted to that bin is exactly $m$. Write this restricted minimum as $V_b$. Conditional on either half, its computation in the other uses arbitrary integer offsets by composition, including only terms with finite offsets. If an entire list is lost the event is impossible. For example after conditioning on the first interval the new input offset at $i$ is $\min_l(a_l+C_{0,s}(l,i))$ for sites in that bin. Both pairs of tested windows fit the requirements of (UN2) with radius parameter $C_\gamma(B+|b|+2)$ since both widths are comparable to $w$. Thus for an event $G$ in either one interval we have
$$
 P(G,\ V_b=m)\le
        \frac{C}{\sqrt w}(1+|b|)^{H_0} P(G).
 \tag{UN7}
$$

For large $|b|$ there is a second bound
$$
 P\{V_b=m\}\le C_q w^{-1/2}(1+|b|)^{-q},
 \quad q\ge1.
 \tag{UN8}
$$
Indeed (KE3) from the prescribed initial window gives the lower bound $c|b|\sqrt w-L_1\sqrt w$ for the charged cost of the first portion to the bin, and from the final window in the other direction gives $c|b|\sqrt w-L_2\sqrt w$ for the second. We can include additive constants in the $L_i$, which are each measurable in the corresponding word and have bounded moments of all orders. A path giving $V_b=m$ must have sum of charges at most $R\sqrt w$ since each adjusted offset is at least its minimum. Hence $L_i\ge c'|b|$ in one half for all large $|b|$. Apply (UN7) with that event and take high moments. The remaining bounded $b$ can be included by (UN7) itself.

Now divide the tail sum of (UN8) by the lower bound (LM5). For (UN6) use the minimum of (UN7) and (UN8), bounded by their product to the respective powers $\theta,1-\theta$. Take $q$ large to sum over $b$ and divide by the same lower bound. $\square$

In particular, a high-probability condition on a subinterval still holds with high probability after imposing the prescribed height, provided the subinterval leaves a fixed positive fraction at one end. Conditions on both halves separately can be imposed with the union bound. No such comparison for arbitrary conditions on the whole word is claimed.
