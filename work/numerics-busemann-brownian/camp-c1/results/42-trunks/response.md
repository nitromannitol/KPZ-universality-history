# Common responses after merging

Use [Theorem 1](rectangle.md). Suppose $s,h\ge1$, $W(s)\asymp W(h)=n$ with fixed comparison constants. Consider a deterministic list of $k$ terminal departures at time zero. They need not be close. Partition them into groups according to equality of their actual sweep ancestor sites at age $s$. Below, word paths use the substitution rule of [39](../39-words/rank.md), with no initial walks. Use the actual lifts of heights, and resolve all comparisons by (WO1) when considering orders.

**Theorem 2.** For $1\le z\le\sqrt n$, except with probability
$$
 C k \exp\{-c(\log z)^{1/4}\},
 \tag{TR5}
$$
the following holds simultaneously for all groups. At age $s+h$ replace the ordinary input heights $H$ by any $H'$ satisfying
$$
 \inf_{b\in\mathbb R}\ \sup_l |H'_l-H_l-b|\le \sqrt n/z.
 \tag{TR6}
$$
Use any input order. In each group all terminal height differences and the complete relative order are unchanged. The vector-minimizing ancestors at age $s+h$ still coincide within each group. In particular, the changes in the terminal heights under this perturbation are identical throughout the group.

One may make the replacement instead at **any** earlier time, even chosen from the full realization, subject to the same sup norm condition there, and evolve on the same word. Here and in (TR6) inputs need not be feasible if the evolution is defined by raw word substitution. An older cut at an opportunity uses compatible left or right limits.

## 1. All nearly minimizing word paths

For duration $t\in\{s,s+h\}$ write $n_t=W(t)\asymp n$ by (SG1). For one terminal departure $F$ consider the set of input sites $l$ satisfying
$$
 H_l(-t)+K^0_{-t,0}(l,F)\le H_F(0)+2\sqrt n/z .
 \tag{TR7}
$$
For some $\gamma>0$, outside an event of probability at most $C z^{-\gamma}$, the stations of these sites have diameter at most $n z^{-\gamma}$.

In detail, the maximum distance from the characteristic in every fixed norm is still $O(n)$ as in [PR3](../41-priority/minima.md). At such an input the difference between tilted and ordinary terminal values after the prescribed pins is at most the difference in input values plus $2\sqrt n/z$. This constant multiple of $\sqrt n$ is absorbed in the tilt comparison for all annuli with sufficiently large inner radius in units of $n$. Now restrict to a window of radius $n z^\gamma$ about the characteristic at cost $C z^{-\gamma}$. On a mesh of intervals of at most $n z^{-\gamma}/8$ stations, a violation would give a pair separated by at least $n z^{-\gamma}/2$ whose two restricted minima differ by at most $2\sqrt n/z$. Take $z$ large and $\gamma<1/2$ so this mesh can have $O(z^{2\gamma})$ intervals. Condition on the word, omitting the infinite entries. By [SP2](../36-separation/ties.md) with $D=Cz^\gamma$, $d=2/z$ and scale $n$, the union bound costs
$$
 C z^{14\gamma}(z^{-1}+n^{-\eta})^{1/4}.
$$
Take $15\gamma<\min(1,\eta)/4$. This proves the assertion simultaneously for the two ages with adjusted constants.

At each age the ancestor of $F$ under the original rule belongs to (TR7). Any path from time $-s-h$ to $F$ within $2\sqrt n/z$ of optimal, evaluated with the actual input height, passes through sets (TR7) at **both** ages. Indeed at $-s$ its prefix plus input height is at least the true height there, and its remaining cost at least the word minimum from that site. In particular this applies to **every** path winning after (TR6), since the cost differences between two paths change by at most $2\sqrt n/z$. This argument applies even if only a height minimum is required.

## 2. Separating the common term

Take $d=n z^{-\gamma}$ in (TR1) for each of the $k$ terminals. We can assume $z$ is sufficiently large. This gives (TR5) including the losses in §1. For a group all the actual ancestors at the two ages coincide within each age. Thus there are common windows $I,J$ of coordinates at $-s-h,-s$ around them of station radii $d$ such that $I\times J$ is not exceptional, and every path in §1 for this group goes through these windows.

Write $K_1$ for the intervening vector costs and $K_2$ for the last word costs, padded by zero components on the other time interval. Delete from $I,J$ all rows or columns without finite entries in the rectangle. Each remaining pair has a finite entry. Indeed for two finite entries (WO2) and nonexceptionality give the two finite cross entries and equality, as in (WO3). Therefore on the remaining rectangle
$$
 K_1(i,j)=u_i+w_j
$$
for fixed vectors, obtained by subtracting one reference row from the other rows. There is at least one entry since the original winning path crosses the rectangle. On restricting paths to the two windows, the terminal vector for $F$ in the group becomes
$$
 \min_i\{(H'_i,-z'_i,0)+u_i\}
       +\min_j\{w_j+K_2(j,F)\}.
 \tag{TR8}
$$
The input ranks $z'_i$ increase in the chosen order. All time coordinates, including the rank component, use the convention of (WO1). The equality of the restricted and unrestricted minima was established in §1. The first term is common to the entire group. The second is unchanged between the original evaluation and the new one. Thus the difference of any two terminal vectors in the group is unchanged, and the unique winning input from the first minimum is common. This proves all the assertions for (TR6). More generally, the argument works for **any** input for which each terminal has a vector-minimizing path through the indicated rectangle.

Under a substitution word the largest absolute difference after the common shift cannot increase, by the minimum formula. Hence a perturbation at any earlier time yields (TR6), with the order at the cut used as the new input order. Comparisons there are consistent because at each opportunity the tie rule uses just heights and the relative order, as in (WO1). For possibly infeasible heights use exactly that substitution and tie rule. Local finiteness of the dependency regions simultaneously over bounded time intervals, and a countable exhaustion in duration, justify the pathwise assertion over all older cuts. $\square$

For instance if $F,G$ have met by age $s$ and satisfy the good event in (TR5), any pair of earlier inputs both within two of the ordinary input produces equal integer changes at $F,G$ for the word between those inputs and the terminal time, provided $\sqrt n/z\ge2$. The common value may depend on the inputs. Two terminals still in separate groups have no such comparison here.

