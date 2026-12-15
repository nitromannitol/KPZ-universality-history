# Matching the exterior values of two deposition problems

**Proved under the estimates in [the response](response.md), [independent interval](shells.md), [meeting](encounters.md) and [line](curves.md) notes.** We use the matching argument of [Armstrong's planar manuscript, section $\texttt{y:sec}$](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T145302Z/planar.tex), including the choice of offsets. The paths are directed in continuous time. The displacement option here can be taken anywhere in space at the time of a specified clock, even if this clock has a different time in the two samples.

Fix two sites $o_1,o_2$ in the respective sets $\mathcal O$ of two independent problems as in the response note. Fix $r\in\mathcal D_n$ and use the common units $(u,y,A/Q_r)$ of the independent interval note, centered at each site. All prices, exterior values and maxima below use this score unit. Use the assignments $(k,b)$, $k,b\in\{1,2\}$, which take problem $k$ with all marks in
$$
 \mathcal C_r=\{|u|\le1,\quad |y|\le D\}
$$
from field $b$ by translation, using mark times and ringing columns, and including secondary data. Let $h$ be small dyadic and $0<w<1/4$. The inner region to be filled later is
$$
 \mathcal H_r=\{|u|\le h,\quad |y|\le D\},\qquad
 \mathcal W_\pm=\{u=\pm h,\quad |y|\le w\}.
$$
Call an assignment confined if every relevant path of part 3 of the response note visits both windows and stays within $|y|<D/2$ between them, including both sides of a displacement. Two assignments match in their exterior values if their pairs of primary and secondary optimal values on the earlier window differ by constants for each class separately, and those on the later one by a single pair of constants, all finite. Both the prefix and suffix values here only use clocks outside the interiors of the two time faces.

An admissible filling replaces both fields in $\mathcal H_r$, before the assignments, by finite lists of marked clocks so that the interval tests of part 2 of the independent interval note at level $Z$ on the time range $|u|\le h$ hold in all four assignments. These tests include all stations in their original definition, including exterior stations. Because $hr$ and $r$ are dyadic divisions and $hr>L$ for large $n$, the time intervals tested lie wholly inside or wholly outside that range. Use fillings without simultaneous times in an assignment or clocks on deterministic cuts used here, as holds almost surely for independent fillings. The old finiteness conclusions for path problems persist under any finite changes in a bounded region of time and space. Indeed after any added mark a path can restart at one of three stations. From each one the reachable original diagram is finite on any fixed bounded time interval almost surely, simultaneously over integer stations and intervals with integer endpoints by the word bound. Iteration gives the assertion. We only need uniqueness after random fillings, which will have the original null sets.

## Input and conclusion

Use the following tests on the original data.
1. The interval tests at level $Z$ hold in all four assignments before the changes with the original fillings. Every option of each original sample has maximum at most $M_J+\varepsilon_n$, also allowing a single displacement at an arbitrary time in the site's time cell. Here and below $\varepsilon_n=o(1)$ uniformly in $r$. Every ordinary path in class $J$ of slack at most one visiting $|y|\le1$ at some time with $|u|\le1/16$ has the bounds of part 4 of the independent interval note on $|u|\le8$. In particular transverse positions and absolute scores of pieces are bounded by $D_1=D_1(Z)$, and the transverse modulus is at most $D_1(t+L/r)^\alpha$ on scaled durations $\le t\le1$.
2. In each sample there are ordinary paths $\pi_A,\pi_B$ of class slacks $\le\varepsilon_n$ with $|y(0)|\le\varepsilon_n$ and no common state on $u<0$.
3. In each original sample for each class impose the following on ordinary paths staying in $|y|\le D_0$ on $|u|\le8$. Any two of slack at most $\xi\le1$ have a common used mark in each time interval of length $1/16$ within $|u|\le4$. For those of slack also at most $\xi'\le1$ the central positions have diameter $\le w/10$.

For the extra option bound in item 1, the proof of (5) of the response note bounds both one-column differences of the continuation, uniformly over a polynomial station box at every time cut, with overwhelming probability. At a fixed station the value changes only by the deterministic time term between rings of that station in the broadcast convention. Thus the difference changes only at a ring of one of the two stations. Test the post-clock cut at such times by insertion, and the initial or terminal cut as needed. This gives a polylogarithmic bound with the required probability, allowing a station box enlarged by one and using the word bound on the original starts. Repair any such option without the jump by optimizing its continuation. This costs at most that bound in physical units. Hence on positive sites item 2 and the non-interval tests in item 1 hold simultaneously at the indicated passing radii except on the overwhelming exceptions of the response and independent interval notes. The disjoint prefixes for item 2 extend up to the contributing clock in $[t_o,t_o+1)$, and the word bound for duration one costs only a power of $\log n$ in the position at $t_o$. One may take a common $\varepsilon_n=(\log n)^C/\min_{r\in\mathcal D_n} Q_r$.

For each $Z$ there exist $D_0\ge D_1,D$ such that for each $\xi>0$ one can take $w>0$ so that for every $\xi'>0$ and all sufficiently small dyadic $h>0$ the following holds for sufficiently large $n$. For each $\eta>0$ there is a further input test with failure probability $\le\eta$, and a randomized operation with density at most $C_\Xi$ relative to the pair law, both using only the two samples on the four intervals
$$
 [-2,-1],\quad[-1,-1/2],\quad[1/2,1],\quad[1,2].
 \tag{1}
$$
Only clocks at $|y|< D-1$ there change. On passing inputs there is a measurable event of conditional probability $\ge p_*>0$ on which in every assignment and for every admissible filling the following hold after the operation.
* The assignment is confined. Its ordinary maxima obey
$$
 |M_J^{k,b}-M_J^k-S_*|\le1
 \tag{2}
$$
for the same deterministic $S_*$ and the original maxima of $k$.
* Its exterior values match those of the original sample $b$.

Here $C_\Xi,p_*$ are uniform in all problem data including $r,v$ for the fixed parameters above. The event may inspect both full inputs. It suffices to prove the assertions for the prescribed successful line changes. Part 5 below gives the probability statement.

## 1. Lines and offsets

Suppress the sample index and use $y_J(u)$ for positions of the given paths. Normalize with $c_0$ the suffix score of $\pi_A$ from time 0 including terminal price. Put
$$
 x_J(u)=(\text{prefix of }\pi_J\text{ including price})-M_J+c_0,\qquad
 z_J(u)=(\text{suffix of }\pi_J\text{ including price})-c_0 .
$$
Then $-\varepsilon_n\le x_J+z_J\le0$ and $z_B(0)=o(1)$. For this last claim swap the two suffixes from time $1/2$ on, correcting the starts at zero. By the compact endpoint estimate of part 3 of the independent interval note, these suffixes can be taken from the other station at cost $o(1)$ in either direction. The terminal price is common, so optimality up to $\varepsilon_n$ proves the claim. Consequently on $|u|\le3$ all three functions $x_J,z_J,y_J$ are bounded by $C_1=C_1(Z)$ by item 1 of the input tests.

At $u=-2,-1/2$ we have $y_B(u)-y_A(u)\ge\delta_1>0$ with $\delta_1$ depending on $Z,\xi$. Indeed the order is strict before zero by nearest-neighbor jumps at distinct times and disjointness of the states. If the gap is smaller than $\delta_1$, exchange the suffixes from $u+1/8$ onward with starting positions corrected at $u$. The sum of the two slacks is at most $2\varepsilon_n+C(\delta_1+L/r)^\alpha$ by the compact estimate. Each slack is nonnegative. Both paths visit near zero at zero, so satisfy the $D_1$ bound for small $\delta_1$. The new path of $A$ agrees with $\pi_B$ on $[-1/4,-1/8]$ and shares no mark there with $\pi_A$, contradicting the first part of item 3 for sufficiently small $\delta_1$.

Write $s_A=-1,s_B=1$. Use the following lines for the rows of (1) with end positions as displayed and offsets added to the row score $S_i$ of the line note.
$$
\begin{array}{c|c|c}
 i &\text{end positions}&\text{offset}\\ \hline
 1&(y_J^k(-2),s_J)&-x_J^k(-2)\\
 2&(s_J,y_J^b(-1/2))&x_J^b(-1/2)\\
 3&(y_A^b(1/2),0)&z_A^b(1/2)\\
 4&(0,y_A^k(2))&-z_A^k(2)
\end{array}
\tag{3}
$$
The first two rows each have two lines and the last two have one. The two middle rows depend only on $b$, the outer ones only on $k$. Use the same physical rounding at common times, possible by the integer translation. Choose $d$ depending only on $C_1$, and separation $\min(\delta_1,1/2)$. Choose $D>d+5$ larger as specified below. The line operation has parameters $H>d+1$ large and $\epsilon$ small. Take the same parameters and scores in each row of both samples, and $S_*=\sum S_i$. Each row assertion applies to any path in that row, including paths leaving the common spatial region. In the two inner rows this is required for both choices of $k$. None of the row assertions use the filling.

In the rest of the proof $\tau$ denotes an error at most
$$
 C(h+\epsilon+L/r)^\beta+o_n(1)
 \tag{4}
$$
for a fixed $\beta>0$ decreased a finite number of times. It follows from the compact estimates for score, endpoints and transverse motion in part 3 of the independent interval note. The constants in (4) and in $C w^\beta$ below can be taken independent of $D,H,S_i$, the filling and $\xi,\xi'$. We first justify all bounds in which this matters.

## 2. Forcing visits to all four rows

There is a competitor for $J$ of value at least $M_J^k+S_*-\tau$. Even through a specified station of either window the lower bound holds with extra loss $C w^\beta$. Indeed take $\pi_J^k$ up to $-2$, the four prescribed paths for $J$ in (3) and $\pi_A^k$ from 2 on, leaving only the central connection from $-1/2$ to $1/2$. Before filling, the two pieces of $\pi_J^b$ from $-1/2$ to zero and $\pi_A^b$ from zero to $1/2$ have total score $-x_J^b(-1/2)-z_A^b(1/2)+o(1)$. Use transverse position zero or the prescribed position at both $-h,h$ up to rounding. Trimming the two pieces at $-h,h$ costs at most $\tau$ by the short upper estimate. Correct their new ends by at most $w+\tau$ with loss at most $C w^\beta+\tau$ by the endpoint estimate. All these replacements have bounded range depending only on $Z,C_1$, so are available unchanged for large $D$. In the filled region join the rounded positions at cost at most $\tau$ by the short lower estimate for equal transverse positions in the completed assignment before changes. The upper bound on its range is also independent of $D$. The $w$ terms are absent for the first choice. Summing (3) proves the stated bounds.

Consider now any option path of value
$$
 V\ge M_J^k+S_*-1 .
 \tag{5}
$$
Mark its uses of added clocks in the four rows and its uses of clocks in $|u|\le1, |y|\le D+1$, with both endpoint states at these uses. With none the path is available in sample $k$ with its possible displacement at an arbitrary time, contrary to (5). Ignored clocks have no effect. The part before the first marked use and that after the last use are unchanged parts in sample $k$. Normalized as for $x_J,z_J$, their scores are bounded above by $C_D$. In fact join the first end to $\pi_J^k$ at time 3 and follow that suffix, or join from $\pi_J^k$ at time $-3$ to the last end. The original connection has bounded cost by the compact estimates. Any displacement already used in the retained part is kept at its time, so item 1 of the input tests applies even if there is no clock at the site at that time in sample $k$.

Remove in each visited row the full piece from first to last use of an added point in that row, including those steps. The at most five remaining pieces between extreme marks use the completed assignment before changes, with at most one extra displacement and bounded endpoints. Each has score at most $C_D$ by the compact estimates. Write $b_i$ for the removed scores and $\mathcal I$ for the visited rows. Then
$$
 \sum_{i\notin\mathcal I} S_i+\sum_{i\in\mathcal I}(S_i-b_i)\le1+7 C_D.
$$
Each term of the second sum is at least $-d-1$ by the second assertion of the line note, whether $b_i\ge S_i-H$ or not. Choose $H>1+7 C_D+4(d+1)$. Since $S_i\ge10H$, every row is visited and $b_i\ge S_i-H$ in every row. Each of the four pieces follows a single prescribed line within $\epsilon$, starting and ending within $\epsilon$ of the row endpoints.

The first and last marks now belong to rows 1 and 4. The outer two normalized portions and the three intervening portions therefore have upper bounds depending only on $Z,d$, using $d+2$ in place of $D+2$ in the preceding argument. Each also has a lower bound in the same terms by (5) and $b_i\le S_i+d+1$. In particular the pieces across times $-1,1$ have score at most $\tau$ and displacement at most $\tau$ by the short upper estimate and motion bound. The two lines at $-1$ are separated by two units, so the incoming indices agree, say they are $l$. For the middle piece $\pi_0$ between the uses in rows 2 and 3, its positions, absolute scores on all pieces and motion constant are bounded by $C_2=C_2(Z,d)$ by the compact estimates. This determines a sufficient choice $D>4C_2+10$ in addition to the earlier requirements.

## 3. Comparison to the old paths

The normalized outer prefix and suffix scores have upper bounds
$$
 x_l^k(-2)-(\xi/2)\mathbf1_{\{l\ne J\}}+\tau,\qquad
 z_A^k(2)+\tau .
 \tag{6}
$$
Indeed the first end is within $C_d\epsilon$ of the anchor in both coordinates. In the original sample $k$ connect to $\pi_l^k$ at $-3/2$ and then follow it. Compared with that witness from time $-2$, the loss on the connection is at most $\tau$ by moving the initial endpoint in the compact estimate. If $l=J$ use optimality and the witness slack. If $l\ne J$ the resulting path has slack greater than $\xi$, since otherwise it and $\pi_J^k$ have the $D_1$ bounds by their visits at zero, yet share no used mark on $[-5/4,-1]$. This proves the first inequality. For the second use the original prefix of $\pi_A^k$ to time $3/2$ and connect to the last end, using the common terminal offer.

In original sample $b$ we can replace $\pi_0$ by a path between the two central anchors at $-1/2,1/2$ losing at most $\tau$, retaining its pieces on the bands
$$
 [-3/8,-1/4],\qquad[1/4,3/8].
 \tag{7}
$$
Its transverse position at zero differs from the two window positions of $\pi_0$ by at most $\tau$. To see this trim to $[-1/2,1/2]$, losing at most $\tau$ by the short upper estimate. The new endpoints are within $\tau$ of the anchors by the motion estimate. Outside $[-h,h]$ the remaining pieces use the original sample $b$ since they stay in $|y|\le C_2$ and use no added points. Correct their outer endpoints up to time $-7/16$ and from time $7/16$ using the compact endpoint estimate. Between $-h,h$ the old portion has score at most $\tau$ and displacement at most $\tau$, including the possible extra jump. In $b$ keep its position at $-h$ and join to the equal rounded transverse position at $h$ with score at least $-\tau$ and motion at most $\tau$. Rejoin at $1/8$ by the endpoint estimate. This proves the assertion.

Complete this path by the original prefix of $\pi_l^b$ and suffix of $\pi_A^b$. It has slack $s_b\ge0$ for $l$ in the original problem and
$$
 s_b\le -x_l^b(-1/2)-A(\pi_0)/Q_r-z_A^b(1/2)+\tau ,
$$
where $A(\pi_0)$ is physical reduced score. Its positions on $|u|\le8$ have a bound depending only on $Z,d,C_2$ by the compact estimates and witness bounds. Include this bound when choosing $D_0$. Adding (6), the four row upper bounds with offsets (3), and the intervening pieces gives
$$
 V-(M_J^k+S_*)\le -s_b-(\xi/2)\mathbf1_{\{l\ne J\}}+\tau .
 \tag{8}
$$

## 4. Exact agreement

Choose $w$ so that all errors $C w^\beta$ together are smaller than $\xi/10$, then $h,\epsilon$ small and $n$ sufficiently large so that all errors $\tau$, and $4L_n/Q_r$, together are smaller than $\min(\xi,\xi',w)/20$. The first lower bound of part 2 and (8) imply (2). For every relevant path they give $l=J$ and $s_b\le\min(\xi,\xi')$. By the second part of input item 3 the restored transverse position at zero differs from that of $\pi_J^b$ there by at most $w/10$. By the comparison of positions in part 3 both window positions are within $w$ of zero. The intervening path is bounded by $C_2<D/2$ as required.

For any station of $\mathcal W_-$ join a prefix maximizing the primary then secondary score in the assignment to a best continuation. By the prescribed-station bound in part 2, (8) applies and gives $l=J,s_b\le\xi$. Its prefix agrees on the first band of (7) with that of the restored path. The same holds for any maximizing suffix from $\mathcal W_+$ using $J=A$ and the second band. In the original problem $b$, best paths through any given window station have slack at most $Cw^\beta+\tau$, by changing the witness at that station between times $-1/2$ and $1/2$ using the compact estimates on either side. Their positions therefore have the $D_1$ bound by item 1. Include $D>2D_1+2$ in the earlier choice.

For any two earlier stations $z,z'$ the maximizing prefix for $J$ to $z$ in the assignment and one to $z'$ in sample $b$ thus meet in the first band by item 3 applied to the restored and original paths. After that meeting up to the window both use only common marks. Interchanging these parts, including their secondary scores, gives for the prefix pairs in lexicographic order
$$
 D_{k,b}^J(z')+D_b^J(z)\ \ge_{\rm lex}\ D_{k,b}^J(z)+D_b^J(z').
$$
Interchanging the stations in the argument proves equality. This gives a constant difference in each coordinate. Apply the same argument from the later window up to a meeting in the second band with $J=A$. The resulting constant for continuations is independent of the class because the terminal offer is common. This proves exact agreement.

## 5. The operation on the rows

Take the eight changes of the line note, one per sample in each row, with input errors at most $\eta/8$. In each outer row the field for fixed $k$ is the one field. In each inner row for fixed $b$ the two fields for $k=1,2$ have common marks in $|y|\le D$ independent of their joint exterior. Their tested paths can use the entire row. Different operations act on disjoint coordinates of the original samples and use only those coordinates in their changes, so their densities multiply as upper bounds. The input tests may depend on all row data. The eight conditional probabilities for the chosen line data multiply as lower bounds, since the fresh uniforms are independent. Choose the witnesses in fixed measurable order among the finitely many available lists. The event of their specified eight line changes satisfying the two assertions of that note is measurable, and implies the claims for every admissible filling by the deterministic proof. This uses no intersection of probability events indexed by all fillings.

