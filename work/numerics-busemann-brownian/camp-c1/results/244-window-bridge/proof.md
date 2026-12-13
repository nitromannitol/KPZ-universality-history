# Terminal heights across one change or an unrevealed box

Use the law, compact sets, **(UM1)** and **(ST4)** of [243](../243-local-comparisons/proof.md). Let
$$
      a_*=\chi/32,\qquad \beta_*=\xi a_*/4,\qquad
            0<b<g<\beta_*,\quad 0<\eta<\xi b/16,\quad
                                      0<\sigma<\eta/8 .
$$
Use $S,R_*$ and the layer options in [242](../242-global-locality/proof.md). Write $H_j^\star$ for the terminal profile using an option and $H_j$ for the ordinary one, with identical pin before the slab. The same definitions apply in both experiments with the ordinary weights retained.

**Theorem.** Except with probability and mass $C M^{-c}$, the following estimate holds uniformly in every layer option of 242:
$$
                \max_{|j|\le k M^{\eta/2}} |H_j^\star-H_j|
                                      \le A_* M^{-\beta_*}.   \tag{WB1}
$$
In particular the error is $o(A_r)$ throughout (LC1) and applies also to the actual displaced profile $Q$ at a further power cost. For each dyadic report level $r$ of (LC1) consider the fresh boxes at fixed radius $D$ of 188 meeting the following restrictions on their rounded centers:
$$
      t_* M^{-\sigma/3}\le -t_c\le t_* M^{\sigma/3},
                   \qquad |y_c|\le R_*/2 .                   \tag{WB2}
$$
There are tests of admissibility of an ordinary filling determined by the corresponding box, earlier pinned profile and full ordinary weights, with no condition that the meeting or displacement be in this box. They hold simultaneously over these boxes on ordinary backgrounds in the two experiments up to probability and mass $C M^{-c}$. For two such fillings of the same report, meaning that the earlier profile and exterior are identical,
$$
     \max_{|j|\le k M^{\eta/2}}
                 |H_j^{(1)}-H_j^{(2)}|\le A_* M^{-\xi b/4}.
                                                               \tag{WB3}
$$
The fixed dyadic endpoints of (LC1) may be shifted by bounded amounts with the same proofs, or by allowing strict margins in $g,b$.

## 1. The cost of a connection

Use $T=T_r$, $W=W_r$, $A=A_r$ for an index between $Q-a_* N-2$ and $Q-bN$. We use (BL2)–(BL3) of [241](../241-slab-baseline/proof.md) in the following way. Fix a small $\theta>0$. For pairs of sites in $|y|\le3R_*$ in the slab, of duration from $T$ to $8T$ with
$$
                      |\Delta y|\le C M^\theta W,
$$
there is an ordinary link in (BL0) with both endpoint weights omitted, charging the full plane, of score at least $-C' M^{(P+2)\theta}A$ for a fixed $P>3/\xi$. Take $\theta$ small after $P$. Indeed subdivide into $\lceil M^{P\theta}\rceil$ links of nearly equal integer lengths and follow linear interpolation in $y$, using the better weight of two adjacent choices at internal cuts. Each length is in $[h,2h]$ up to a factor two with $h$ a common dyadic rounding down of the length of the shortest link. We have $h\ge c T M^{-P\theta}$, in (BL1) by choosing $P\theta<\chi/8$, and
$$
       \frac{C M^\theta W}{M^{P\theta} W_h}
                                      \le C' M^{(1-\xi P)\theta}=o(1)
$$
by (G2). Thus rounding costs fit the windows of (BL3). Each link costs at most $M^\theta A_h$ and the join charge $-D_z$ is at most the actual weight. The confinement follows by the same interpolation, since $W_h\le C k$ while the region (BL0) is larger than $3R_*$ by a growing factor. The sum proves the assertion.

This also gives a connection with one changed arrival in the interior if the durations to the two cuts just before and at the changed step, from the respective endpoints, are both in $[T,8T]$. At these cuts take a station near the interpolation with both ordinary weights at least $-U$, possible by the four-site pair test of [240](../240-short-pieces/proof.md). Use the same station at both cuts, which is permitted for every option. The new step and the preceding arrival together cost at most $2U+C H+C$ when added to the two ordinary links. This is $o(A)$ since $A\ge c A_* M^{-a_*/2}$. The link bound holds with a larger constant for the whole connection. In either situation every competing piece in (BL0) with the same endpoints has score at most $C M^\theta A$ by (BL2). For this last assertion with the endpoint weights omitted, apply (BL2) to the portion through the penultimate cut, including any changed arrival, and add the bounded plane correction for the last step. For the longer duration across a transition one may use $h=4T$ in (BL2).

## 2. One transition

For (WB1) take $r=\lfloor Q-a_*N\rfloor$. Use part 1 of 243 for this index, allowing its band upper-width parameter $g$ to be, for example, $3a_*/2$, and taking $\epsilon=\theta$. Use 242 for all terminal paths of all the stated options. Fix a terminal and a changed layer, and compare that option with the ordinary one. In either graph take an optimizer selected by the lower parent rule. The ordinary pieces continuing to the terminal from the child and back to time $-S$ from the parent are leftmost on every subinterval. They satisfy (LC2) and its duration and position requirements for large $k$ by (GC1), 242 and the time margins. Thus at time $2T$ before the parent and $2T$ after the child the transverse positions differ by at most $C M^\theta W$ by (LC3), including the transition shift.

Replace the part between these cuts by a path in the other graph as in §1. The difference between the upper and lower scores costs at most $C M^{(P+2)\theta} A$. The two endpoints on these cuts have the same actual weights before and after replacement, so one can indeed compare after omitting them. The earlier and later portions are unchanged. Starting with the optimizer in the other graph gives the reverse comparison. By (G2), $A/A_*\le C M^{-\xi a_*/2}$, so (WB1) follows by taking $(P+2)\theta<\xi a_*/4$. The actual shifted pair of weights and its age obey the option restrictions by 232 and 238 except for power errors. Finally $A_r\ge c A_* M^{-g/2}$ in (LC1), giving the asserted relative error.

## 3. A common exterior

At an indicated box use cuts of local time $-3T,3T$, now with its own $r$ as in the theorem. For admissibility require the following ordinary data.

* Each selected optimizer into a terminal in (WB3) that uses a site in the box stays in $|y|\le 3R_*$ between these two cuts and has transverse displacement between the cuts bounded by $C M^\theta W$.
* For every such terminal and every such path its internal centered score between the cuts, omitting the endpoint weights, is at most $C M^{(P+2)\theta} A$. For all pairs of stations on the cuts in the stated position and displacement ranges the corresponding ordinary internal maximum is at least $-C' M^{(P+2)\theta} A$.

These are measurable from the ordinary data of the report and the filling, using for example an original cut of age $\lceil k^6\rceil$ as in [203](../203-terminal-window/proof.md). They hold simultaneously at the asserted cost. Indeed from any site used in the box both portions of the selected ordinary path, up to the terminal and back to the earlier time $-S$, meet the hypotheses of 243 by (WB2) and 242. All time margins hold since $T\le t_* M^{-b}$ and $\sigma<b/8$. Both cuts are within $5T$ of that site. Thus (LC3) gives the displacement, and §1 gives the score bounds. This uses the simultaneous assertions, without a sum over all possible path sites.

For two admissible fillings of the same report, a path entirely avoiding the fresh box remains available without change. Otherwise keep its prefix and suffix and use the lower link in the other filling. Both endpoint weights are outside the box, so the comparison of internal scores suffices. Reverse the comparison and use $A/A_*\le C M^{-\xi b/2}$ with $(P+2)\theta<\xi b/4$. This proves (WB3). $\square$
