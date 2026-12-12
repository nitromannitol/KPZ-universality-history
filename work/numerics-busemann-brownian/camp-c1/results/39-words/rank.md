# When a word of clock opportunities fixes the local order

Take the two-rate system at the label of [38](../38-cells/STATUS.md). Use physical order in the line
$$
 \ldots,P_i,D_i,P_{i+1},D_{i+1},\ldots
$$
when writing $i_1<i_2$ for coordinates, and write $j(i)$ for a site's downstream station. The random sweep order is denoted by $\prec$. For a duration $s$ put $n=W(s)$, and consider only paths meeting prescribed finite terminal sets. For fixed $s$ their entire dependence region including all substitution choices is finite almost surely.

## 1. Costs with a tie rule

For a clock path as in [38, Lemma 2](../38-cells/flat.md), let the first component of its cost be its ordinary nonnegative integer sum of edge costs. Append one component for each opportunity, in increasing **forward** time order, equal to $-1$ if the path uses that opportunity at its current site, and zero otherwise. Use addition and lexicographic comparison. For input coordinate $i$ and terminal coordinate $j$ write $K(i,j)$ for the least such vector cost, $+\infty$ if no path, and $K^0(i,j)$ for the integer component. This does not require a global finite schedule. For any finite list of terminals use the finite backwards dependence region and insert zero components if more opportunity times are added. Equivalently compare finite-support functions at their earliest differing time.

Given an input profile and sweep order, insert one more comparison component **between** the integer cost and the opportunity components. Give the input at $i$ integer height $H_i$ and additional component $-z_i$ with $z_i$ strictly increasing in sweep order, chosen on all needed inputs. The input has zero opportunity components. Let the path vectors have zero additional component. Then the vector of the output at $j$ is
$$
 V_j=\min_i\{(H_i,-z_i,0)+K(i,j)\}.
 \tag{WO1}
$$
The integer component gives the ordinary output, and among all sites the order of **decreasing** remaining vectors, without comparing the integer heights, is the output sweep order.

Indeed, at an opportunity the least vector among the neighbors with their ordinary edge costs chooses a minimizing neighbor, last in the old sweep order among ties. Subtracting one in the new opportunity component places the copy just after that neighbor in the order of decreasing remaining vectors, without changing its relation to other retained sites. Distinct remaining vectors stay distinct, as the new component has not previously been used. Thus the formula follows by induction using translation of vector sums, and the winning input is unique. This proves (WO1) and the order claim, including for blocked opportunities. On the line the induction may use a finite truncation containing all the dependencies. In particular comparing sites from different input configurations uses the **same** cost vectors in their common clock word.

The costs satisfy the Monge inequality
$$
 K(i,j)+K(i',j')\le K(i,j')+K(i',j)
 \qquad (i<i',\ j<j').
 \tag{WO2}
$$
If the two paths on the right exist, they meet by physical order, since a backward step moves one site to a neighbor with no simultaneous update. Exchanging continuations preserves the sum of the vector costs. This proves (WO2). In particular if the left side is finite and the inequality is strict, no pair of minimizing paths for the left side can intersect.

## 2. The exceptional rectangles

For station intervals $I,J$ use every input coordinate above $I$ and every terminal coordinate above $J$. An exceptional rectangle $I\times J$ is one where (WO2) is strict for some two inputs and two terminals with **finite left side**. No bound on these costs is imposed. If the rectangle is not exceptional then for any two input configurations for which all the tested terminal ancestors belong to $I$, the output differences on $J$ agree **exactly** and so do the restrictions of the output orders on $J$. Moreover, within either configuration all those ancestors coincide.

To verify this take any two terminals $j,j'$ and winning inputs $i,i'$ in the two configurations respectively. The two corresponding entries are finite. If these are the aligned entries of (WO2), equality and finiteness of the other two follow from nonexceptionality. If reversed, use (WO2) first for finiteness of the aligned entries and then again use nonexceptionality. Equality is automatic if an input or a terminal coincides. Thus
$$
 K(i,j')-K(i,j)=K(i',j')-K(i',j).
 \tag{WO3}
$$
For a single configuration take its two winning inputs at the two sites. By (WO3) each minimizes at the other as well, so uniqueness in (WO1) forces equality of the inputs. Hence the difference of output vectors in each configuration is the difference of the two word costs from its common input. A further application of (WO3) equates those differences between configurations. Their integer components and the comparisons of the remaining components give both assertions. This argument also applies to any nonempty sublist of terminals in $J$ when only that list has its ancestors in $I$.

**Theorem 1.** For each fixed $B<\infty$, take nonempty deterministic station intervals
$$
 I\subset[-vs-Bn,-vs+Bn],\qquad J\subset[-Bn,Bn]
$$
and let $m=\max(\# I,\# J)$. Then for $s\ge1$
$$
 P\{I\times J\text{ exceptional}\}\le C_B\,m/n .
 \tag{WO4}
$$
In particular, if both large windows are partitioned into intervals of size at most $m$, with at most $C_B n/m$ intervals on each axis, the expected number of exceptional rectangles in the grid is at most $C'_B n/m$.


## 3. Reduction to disjoint paths

We use the following estimate proved in [the cost comparison](cost.md).

**Lemma 2.** The maximum number of disjoint vector-minimizing paths with input station in $[-vs-Bn,-vs+Bn]$ and terminal station in $[-Bn,Bn]$ has bounded moments of every fixed order, uniformly for $s\ge1$. Here each path minimizes for its own two prescribed coordinates.

Vector-minimizing paths can use arbitrary first or last phases when reachable. To check the uniqueness property used in the lemma, two such paths between the same two coordinates having the same vector must coincide. At a backward step separating them from a common site the next distinct sites must meet again before or at the common input. During separation a step of one path uses an opportunity at a site at which the other path is absent. This gives different components. The same observation applies to any subinterval, and a minimizing path minimizes on every subinterval, by splicing a better path if available.

To prove Theorem 1, translate the rectangle simultaneously in both axes by multiples of $m$ to give $1+\lfloor n/m\rfloor$ ordered rectangles, in the windows enlarged to constant $B+2$. Each has the same exception probability. From each exceptional one take a strict witness and a minimizing path for its lower-left entry $K(i,j)$, where $i<i'$ and $j<j'$ are from (WO2). These paths from distinct rectangles are disjoint. To see this, for a subsequent rectangle denote the selected entry by $K(k,l)$, so $i<i'<k$ and $j<j'<l$. If the two selected paths intersected, tail exchange and (WO2) would give
$$
 K(i,j)+K(k,l)=K(i,l)+K(k,j)
$$
with finite entries. This contradicts the earlier strict witness. In detail, the inverted pair $i\to l,\ k\to j$ together with $i'\to j'$ can be reordered to $i\to j',\ i'\to j,\ k\to l$ without increasing the sum. Swap the first two outputs and then the last two, using (WO2) in both operations. Finiteness follows at each step. Cancelling $K(k,l)$ yields the reverse of the strict inequality of the first witness. This reasoning allows infinite off-diagonal entries before intersection is assumed.

Thus the count of exceptions among the translates is bounded by the maximum in Lemma 2. Taking expectations proves (WO4), including the direct grid conclusion by summation. $\square$

