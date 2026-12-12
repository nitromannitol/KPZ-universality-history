# Short connections with prescribed scalar cost

Use the units of [Lemma 1](lower.md). All full-word kernels here are the **extended integer** kernels of [43](../43-kernel/extended.md) before charging. The two lists of input and output sites have nonempty deterministic finite sets with arbitrary integer offsets $a_l,b_k$. They will be localized near two centers in the moving coordinates, respectively. Put
$$
 V=\min_{l,k}(a_l+C_s(l,k)+b_k),\qquad
 m_*=rs+\min_l(a_l+\lambda j(l))+\min_k(b_k-\lambda j(k)).
$$
Here the duration is $s$, and $w'=W(s)$. In particular
$$
 V-m_*=\min_{l,k}\big(E_s(l,k)+a_l+\lambda j(l)-\min_p(a_p+\lambda j(p))
                   +b_k-\lambda j(k)-\min_q(b_q-\lambda j(q))\big).
 \tag{RT7}
$$

## 1. Full-word regularity at a specified value

**Lemma 3.** Suppose the input and output centers differ by at most $B w'/w$ in moving coordinates. Test all sites in windows of radii $\nu w'/w$ around them, with the two lists supported there. Given $B,R<\infty$, $\xi>0$ and $\epsilon>0$, take $\nu>0$ sufficiently small. Uniformly for all sufficiently large $s$ and $|m-m_*|\le R\sqrt{w'}$, $m$ integer, conditional on $V=m$, with probability at least $1-\epsilon$,
$$
 \sup_{l,k\ {\rm in\ the\ windows}}
       |E_s(l,k)-(m-m_*)|\le \xi\sqrt{w'} .
 \tag{RT8}
$$
This holds even if the lists are strict subsets of the windows.

**Proof.** Use the middle cut at $s/2$ and the two half-words. By [UN6](../48-uniform/conditional.md), events of sufficiently small probability measurable in either half are still rare under this conditioning. Work in units $w',\sqrt{w'}$ relative to the first center, with $\nu\le1$. All half-kernels between endpoints in any fixed compact moving windows have bounded level and spatial modulus as in (MO5)–(MO6), with constants that can be made large to meet any required failure tolerance. Likewise (MO4) for either half with one endpoint in a prescribed window bounds the charged cost from below by a fixed positive constant times absolute scaled displacement minus a tight constant. These assertions follow from [51](../51-moduli/kernels.md), $W(s/2)\asymp w'$ and (UN6). First use a middle site at distance at most one station from the center to get an upper bound for every full cost in the tested windows. Then the two half lower bounds force **every** minimizing midpoint for any such pair into a fixed compact window, with failure at most $\epsilon/2$. These constants can be chosen uniformly for $\nu\le1$, using [LM5](../47-lattice/mass.md) and (UN6) with a common window parameter. Apply (MO6) on the enlarged compact windows in the two half-words with remaining failure at most $\epsilon/2$. Compare any two full costs using the same minimizing midpoint for the first, then reverse the comparison. Their difference in units $\sqrt{w'}$ is at most $C(5\nu+3/w')^\alpha$ for some $\alpha>0$, including both phases. By (RT7) the number $m-m_*$ lies between the smallest and largest of these charges. Taking $\nu$ small, then $s$ large, proves the assertion. $\square$

## 2. Disjoint tubes and a fixed exterior

Consider one or two connections with the same duration
$$
 b_0 T/N\le s\le B_0 T/N,\qquad D=w/w',
$$
where $0<b_0<B_0$ are fixed, $N$ is a sufficiently large fixed integer and $T$ tends to infinity. Each has input center $z$ bounded by a fixed $L$ and output center $z'$ with $|z'-z|\le B/D$. Fix $g>0$ small and require distinct input centers to be separated by at least $4g$. Use disjoint tubes $|x-z|\le g$ throughout the interval, and endpoint windows about $z,z'$ of radii at most $\nu/D$. The centers may be rounded with one station error, allowing enlargement of constants and a small strict margin for each tube. Assume the windows contain sites, and the tested lists are nonempty. Write $V^{\rm loc}$ for the version of $V$ with the kernel restricted to the tube of the connection.

**Lemma 4.** Fix $b_0,B_0,B,L,g$ and a central level constant $R<\infty$. The following hold for all sufficiently large $N$, any fixed $0<\xi\le1$ and sufficiently small $\nu=\nu(\xi)>0$, with $T$ large after these choices.

Sample the clocks on a region containing both tubes, keeping the exterior fixed. With exception of probability at most $C N^{-10}$ in the exterior for each interval, there is a subprobability of the fresh clocks, dominated by their product law, with the following properties.

* For each connection one can require (RT8) with tolerance $\xi$ and **any** prescribed center level in $[-R\sqrt{w'},R\sqrt{w'}]$ in place of $m-m_*$. The cost is a factor bounded below by a constant depending on $\xi$ and the fixed parameters.
* Instead, on one connection one can require a prescribed exact integer $V^{\rm loc}=m$ with $|m-m_*|\le R\sqrt{w'}$, together with (RT8). The cost is a factor at least $c/\sqrt{w'}$. The lists, offsets and target of this connection may depend on the other tube's clocks, independently of the clocks in the designated tube. For this dependence use the procedure in the proof below. It suffices that the centrality requirement hold on success of the other tube's local tests.
* On the resulting subprobability, both full and restricted kernels at all correct pairs are equal and obey the stated bounds. For **every** subpath of the actual interval we have
$$
 e(\pi)\ge c\sqrt D\,d(\pi)-C D^{-1/2}(2+\log N)^H
                   -N^{-3}|x_0(\pi)|.
 \tag{RT9}
$$
In particular, a path between the two different connections or one from a tested input to its prescribed output window leaving its tube has charge tending uniformly to $+\infty$ in macro units as $N\to\infty$, with $T$ large after $N$.

The subprobability has mass bounded below by the product of the indicated factors times a fixed positive constant. In the exact case it can also be taken with mass at most $C/\sqrt{w'}$, conditional on the remaining independent data used for the choices (with auxiliary clocks if needed). The exceptional exterior test depends only on that time interval, with no dependence on the lists, targets or $\xi$. The same bounds apply to independent intervals with no exterior.

**Proof.** Use a full reference word for each connection, using its actual tube and supplying all remaining clocks for that reference independently. Thus the two reference words are independent. For the actual word, take these tubes and the remaining fresh clocks outside the tubes, with the specified fixed exterior.


On each half of the actual interval require (RT2) with $\omega=N^{-4}$, $A=(2+\log N)^{L_1}$, $L_1$ large. Exclude exteriors where either conditional failure probability under fresh clocks exceeds $N^{-12}$. The unconditional probability of either failure is $O(N^{-30})$, so Markov gives the stated exception bound. Require the same half tests in each independent reference, without the exterior restriction there. By (SG1) and (SG7),
$$
 cN^\eta\le D\le C N^{1-\zeta},
$$
and the ratios for a half interval differ by bounded factors. Adding the two half bounds by (RT3) or using one for a shorter subpath yields (RT9) on each word after adjusting constants. If a path from the prescribed input leaves its tube it has diameter at least $g/2$ for $N$ large. A cross-connection has diameter at least $2g$. In either case the last term in (RT9) is bounded using the initial position. Thus the large-cost assertion follows, including in the reference word.

For an interval prescription with target $u\sqrt{w'}$, $|u|\le R$, use one chosen input and output site of the connection with zero offsets. In its full reference word condition on the event
$$
 |V-m_*-u\sqrt{w'}|\le (\xi/3)\sqrt{w'} .
$$
Its probability is at least $c\xi$ by summing [LM5](../47-lattice/mass.md) over integers for sufficiently large $T$. For an exact prescription condition on $V=m$ with the given lists and offsets. By (LM5) the probability is between $c/\sqrt{w'}$ and $C/\sqrt{w'}$. Use these conditionings in sequence, taking the nonexact connection first when there are two and one is exact. When a dependent target or list is undefined or out of range, take a default nonempty list and central target, using the assertion about the other connection below to eliminate this case. All the centrality bounds for these applications can use $R+2$.

Under this sequentially normalized sampling, Lemma 3 with tolerance $\xi/3$ gives (RT8) for the desired levels in both reference words with probability at least $1-2\epsilon$, taking $\epsilon=1/20$. For the first type of condition this uses a mixture of the exact cases. It remains to show that the high-probability tests on the half-words persist **before** removing failures. For any event $G$ concerning one half of one reference word the conditional probability given the preceding draws is at most $C P_0(G)^{1/2}$ by (UN6), where $P_0$ uses an ordinary full reference word. This also holds for each of the interval mixtures with the same constant. The constant uses the fixed range $R+2$ and endpoint bound $B+2$, independent of $\xi$.

For a half test of the actual word, freeze the fresh clocks outside the two tubes and the first reference word. The event concerning the second reference now tests only that half. Apply this square-root bound, with uniform constants even for the data depending on the full first reference word. The resulting unconditioned probability as a function of the first word tests just its own half, since the actual half test does not use the prescription. Average, using Jensen and the square-root bound once more for the first word (one may integrate the independent unconditioned second word first or last). More explicitly, if $p_0$ is the failure probability for the fixed exterior with ordinary independent fresh clocks, the new probability is at most $C p_0^{1/4}$. This follows by Jensen for the outer square root and then conditioning on the ordinary second word and the exterior-of-tubes fresh clocks when applying (UN6) for the first. A single connection uses only one application. Thus the probability that any of the required half tests in any word fails is $o_N(1)$ by the union bound. The fixed lower threshold on $N$ is independent of $\xi$.

On the remaining event, (RT9) in a reference word forces every optimal path for each tested pair into its tube, because (RT8) supplies costs bounded by $(R+2)/\sqrt D$ in macro units. The restricted values agree between that reference word and the actual one. In the latter, (RT9) likewise rules out any improvement outside the tube. This gives the local assertions and rules out the default in the sequential prescription whenever the first connection's local success suffices for the specified data.

Finally the normalized sampling before removing failures has density with respect to the independent draws bounded above by the product of the reciprocals of the indicated lower probabilities, including for the conditional choice of lists and targets. Multiply its restriction to success by the product of these lower probabilities to obtain the promised dominated subprobability. Its mass is at least half that product. In the exact case the scaling of the conditional draw itself can use $c/\sqrt{w'}$, which gives the stated upper bound as well. Projection to the actual clocks preserves domination. $\square$

In particular this argument imposes the integer through one **independent full reference** for a connection, retaining equality with a calculation on the restricted tube. Conditioning an already restricted path minimum on a single value would need a separate argument. 

