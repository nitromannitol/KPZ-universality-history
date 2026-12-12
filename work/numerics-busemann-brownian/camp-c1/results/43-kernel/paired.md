# Keeping a relation between two witnesses

Here is a paired form of disjoint occurrence for the clock paths. In particular one may require matching approximate positions at many observation times.

**Lemma 6.** Let $\omega$ have independent binary coordinates, on a finite set. For a finite list of pairs of increasing events $A_i,B_i$ write $\square$ for occurrence certified by disjoint coordinates. For independent copies $\omega_1,\omega_2$,
$$
 P\{\omega\in\bigcup_i(A_i\square B_i)\}
 \le P\{\exists i:\ \omega_1\in A_i,\ \omega_2\in B_i\}.
 \tag{KE10}
$$

**Proof.** Add an unused independent second copy on the left. Condition, coordinate by coordinate, on the unordered pair of values of the two copies. Coordinates with equal values are now fixed. On the remaining coordinates the first word is uniform and the second is its complement. On the left take the union over the index $i$ and over all choices of disjoint certificates compatible with the fixed coordinates. For increasing events only ones are needed in each certificate. Indeed leaving the zeros free still forces the event by monotonicity. Thus each choice forces ones in the first word on two disjoint sets $S,T$ of free coordinates. For the right side it suffices to force ones on $S$ and zeros on $T$ in that same first word, using the second copy for the second event.

For any collection of subcubes of a binary cube, making every requirement at a single coordinate equal to one, wherever that coordinate is prescribed, cannot increase the size of the union. In the two slices of the old union the unconstrained part is included in the intersection. After the operation the slice at one is the union of the old slices, and that at zero is just the unconstrained part. This proves the claim about sizes. Apply it successively to all free coordinates of the mixed requirements on the right to obtain exactly the all-ones requirements on the left. Conditional counting gives (KE10). $\square$

## Application to a clock word

Use deterministic finitely many cut times and bounded station windows there, including at the two ends. Take a finite list of pairs of path requirements. Each requirement asks for a path with allowed sites at the cuts and upper bounds on its charged cost on stated portions between cuts, possibly including a total upper bound. One can prescribe the actual sites at all cuts before taking the finite union. Allow the voluntary constraint walks from [the kernel proof](extended.md). In the two paths in a pair one may thus specify any joint relation of their sites at the cuts. Upper bounds refer to each path separately once the index in the union has been fixed.

**Corollary 7.** The probability in one clock word of such a pair with disjoint path witnesses is at most the probability of a pair satisfying the listed requirements with the first path in one word and the second in an independent word. For one word it suffices on the left to have two raw paths occupying different sites at all times, including immediately before and after each opportunity. The right side allows extended paths and imposes no disjointness.

**Proof.** Use the finite range of stations between the outermost endpoints, since motion is weakly downstream. Make independent time bins with a fixed sequential order inside each bin, separating the cut times. Encode **absence** of an opportunity by a one. For the extended path events, removing any opportunity still allows every previously possible path by taking the same step voluntarily if needed. These events are increasing in the binary word. At the potential opportunity for any tested site, a path is certified by the indicator there if it occupies that site through this test. In fact an actual forced edge needs no certification, since it can be taken voluntarily upon deletion. For an unoccupied site an extra opportunity leaves the path unchanged. Hence two paths using distinct sites through the tests have disjoint witnesses, so (KE10) applies. One can use the same reasoning for voluntary paths kept strictly separated even during their walks. As the mesh vanishes, with probability tending to one all actual opportunities in this finite range occupy distinct bins and the chronological word relative to the cuts is reproduced in both copies. This proves the assertion. $\square$

For example one may prescribe two paths of total charged cost at most $C\sqrt w$ each and at mutual station distance at most $\delta w$ at every time of a fixed subdivision, including both endpoints. It would lose the content of (KE10) to sum the two-copy bounds over all possible position lists after taking probabilities. The right side allows the union **before** taking probability.

