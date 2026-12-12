# Fast growth of a flat profile

Use the law, label $p$ and stationary estimates of [34](../34-ages/ancestry.md). Use physical downstream indexing and the same two-clock rules. Here the **initial data** for these rules are deterministic,
$$
 D_j(0)=P_j(0)=\lfloor-\lambda j\rfloor .
$$
As before $r=1/p$, $\lambda=\mu_2/p$, $v=1/(\rho p+\mu_2)$ and $W(t)=w_{\max(1,\lfloor t\rfloor)}$. The statements are at a fixed label. Translation of the spatial origin is allowed with the same flat initialization relative to that origin.

**Lemma 1.** For any fixed $F>0$ there is $b_F>0$ such that for all sufficiently large $t$, with $w=W(t)$,
$$
 P\{ D_j(t)\ge rt-\lambda j+F\sqrt w
                       \text{ for all }0\le j\le w\}\ \ge b_F .
 \tag{CE1}
$$

**Proof.** Put $k(j)=\lceil rt-\lambda j+F\sqrt w\rceil$. From these initial heights no service has a first phase already completed without departure. Therefore the times of the initially uncompleted labels $(k,j)$, $k>\lfloor-\lambda j\rfloor$, have the ordinary last-passage recursion with independent weights of the sum law, with completed predecessors assigned time zero. Indeed the two successive holding times for each service from activation to completion are independent exponentials with the two rates. Equivalently use independent holding times and schedule each one when its phase becomes enabled, giving the same race rates by memorylessness. For the finite list of terminal labels in question this concerns a finite graph. The predecessor cone stops at station $j'$ as soon as the relevant labels are all initially completed there, since $\lambda>0$.

Thus it suffices to bound the sums on all paths from uncompleted $(k',j')$ to $(k(j),j)$ with both ends included. Such paths stay on originally uncompleted sites. Write $h=j-j'+1$. Then $k'>-\lambda j'$ and $k'\le k(j)$ imply $1\le h\le C t$ with fixed $C$, and
$$
 p(k(j)-k')+\mu_2 h\le t+pF\sqrt w+C' .
 \tag{CE2}
$$
We may extend the field to all sites by independent weights. Reflect both coordinates and traverse each path from $(-k(j),-j)$ to $(-k',-j')$. Its score is its sum minus the left side of (CE2), exactly as in [32](../32-scale/slabs.md).

We use [SW12](../32-scale/paths.md) on arbitrary pieces in a range of $O(t)$ rows. In this application take its height to be a fixed large integer multiple of $\lfloor t\rfloor$, shifting the rows to include $[-w,Ct+1]$. Its width is comparable to $w$ and its cost scale to $\sqrt w$ by (SG1) and (SW17). The reflected starting sites all satisfy $|x-\rho u+rt|\le C_0 w$ in row $u$. Cover that starting range by a bounded number of the strips permitted by (SW12). It follows that with probability at least $3/4$, simultaneously for all the reflected paths in question,
$$
 R(\pi)\le\sqrt w\left(C_1-c_1\max_{(x,u)\in\pi}
                                  |x-\rho u+rt|/w\right).
 \tag{CE3}
$$
Here $R(\pi)$ is the charged score, and constants absorb shifts of strip centers. This event is decreasing in the weights. Take $A$ large enough that any path leaving the strip of radius $A w$ now has sum at most $t$ by (CE2).

For paths inside that strip with $h\le\gamma t$, choose a fixed small $\gamma>0$. The horizontal displacement is at most $\rho h+2A w$. The mean charge in (CE2) is then at most $h/v+2pA w$. Together with (CE3) this gives sum at most $t$ for large $t$ by $w=o(t)$ and $\gamma<v/2$.

All remaining paths stay inside the strip and include the full slab $[u_0,u_1)$ with $u_0=\lfloor\gamma t/4\rfloor$, $u_1=\lfloor\gamma t/2\rfloor$, since $w=o(t)$. Break them at first entrances to rows $u_0,u_1$, so the three charged scores add. Again by (SW12) with a bounded cover now depending on $A$, there is a decreasing event of probability at least $3/4$ on which both outside pieces have scores at most $C_A\sqrt w$. Indeed both start inside the indicated strip and the estimate allows all such pieces. For the middle slab impose that all free scores starting anywhere in this strip on row $u_0$ are at most
$$
 -(2C_A+pF+2)\sqrt w .
$$
By [SG2](../33-growth/growth.md) and (SG1), (SW17), this decreasing event has probability bounded below by a positive constant. Intersect all three decreasing events using Harris's inequality for the independent weights, by finite truncation for unrestricted families. Then (CE2) gives total sums at most $t$ for these paths also. Every tested label is completed by $t$, proving (CE1). $\square$

## A disjoint occurrence bound

For fixed clock opportunities define a path from the end of a time segment to its input by the substitution of upper bounds as in [36](../36-separation/meeting.md). In backward traversal, when the current site has an opportunity go to any one of the entries of its upper bound, paying the specified cost $0$ or $1$. Otherwise stay at the current site with cost zero. Minima over these paths give the output heights when their input heights are added. For a path from terminal station $j$ to input station $j'$ through duration $t$, define its charged cost
$$
 E(\pi)=\text{sum of paid costs}+\lambda(j-j')-rt .
$$
This cost adds over consecutive time segments. If the input is flat, the path bounds the terminal height above by $rt-\lambda j+E(\pi)$. The same assertion holds relative to any translated station origin for data flat relative to that origin.

**Lemma 2.** In any interval of at most $W(t)+1$ consecutive terminal stations, the probability of $l$ disjoint paths with $E(\pi)\le\sqrt{W(t)}$ each is at most $(1-b_2)^l$ for all sufficiently large $t$. Here $b_2$ is from (CE1) with $F=2$. A terminal can be of either type. Disjoint paths use distinct coordinates at each instant, including the times on both sides of every opportunity.

**Proof.** Translate so the interval starts at zero. Use initial flat data as above. The event that some terminal departure height is at most $rt-\lambda j+\sqrt{W(t)}$ is decreasing in the clock configuration, by monotonicity of every update and $T_i h\ge h$. Its probability is at most $1-b_2$ by (CE1). Each of the paths in the lemma witnesses this event, since a first phase height is at least its departure height.

For detail, first suppress clocks outside a large finite interval and replace clocks inside by independent indicators of nonempty equal time bins for each site, making one opportunity for each nonempty bin, with a fixed order of sites inside a time bin. Each path is witnessed by the status of the tested site in the sequential list of potential opportunities whenever the path is at that site. Both the paid steps and the stays are thus certified. Every completion of the configuration on all other indicators still permits this path, hence forces the decreasing low-height event, whether or not this path minimizes in that completion. Disjoint paths have disjoint witnesses, since at each sequential test their current sites are distinct. The disjoint occurrence inequality for decreasing events, equivalently the increasing-event inequality on the complemented variables as in [32, paths](../32-scale/paths.md), bounds the probability by the $l$th power of the probability of the low-height event. This use of the inequality concerns the low-height event. The event of having a particular path need not itself be monotone.

As the bin size decreases, with probability tending to one all opportunities on this finite system are in distinct bins and the actual ordered list is reproduced. As the space interval increases, the full backward cone from finitely many terminals for this fixed $t$ is contained in it with probability tending to one by the finite propagation estimate of [35](../35-order/ancestors.md). This includes every possible path choice. Hence the bound passes to the line, proving the lemma. $\square$

