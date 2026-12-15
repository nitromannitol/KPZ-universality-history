# Prescribing a large score along one or two lines

**Proved on the compact sets of [the geometry note](geometry.md).** This adapts the two choices of conditioning strength in [Armstrong's planar manuscript, section $\texttt{v:sec}$](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T145302Z/planar.tex). Work in the broadcast convention. Our changes add points of the Poisson process. Thus we need only test paths using at least one added point, including paths which start or end by using an added point.

Use $u,y$ and the units $r,W_r,Q_r$ of [the independent interval note](shells.md), shifting the time origin to the beginning of the interval in these coordinates. Its length $\alpha$ is one or one half. Let $d\ge2$, $0<\delta<1$, and let either one or two straight lines $y=f_i(u)$ be given, with heights and slopes bounded in absolute value by $d$ and, in the latter case, $f_2-f_1\ge\delta$. Round their transverse positions to nearest physical stations by a common rule. Take offsets $\omega_i\in[-d,d]$. All these data may be sample dependent.

Use one or two fields, product in each marginal and with common data on $|y|\le d+1$ independent of the joint exterior. Given $H>d+1$, $0<\epsilon<\delta/20$ and $\eta>0$, there are a deterministic $S\in[10H,C]$, a test of the fields in this interval of probability $\ge 1-\eta$, and a change in just their common region with the following properties.
* The operation is independent of the line and offset data. It is a function of just the common field in the interval and fresh randomness. The output has density bounded by $C$ relative to the input law. The old marks including secondary weights are retained.
* On every passing input, for each choice of data, with conditional probability at least $1/C$ the following hold simultaneously in all the fields.
  1. Each pair of end stations of a line is joined by a path staying within $\epsilon$ of that line, with reduced score in scaled units at least $S+\omega_i-\epsilon$.
  2. Every segment in the interval using an added point, with reduced score at least $S-H$ in scaled units, starts by time $\epsilon$ and ends after $\alpha-\epsilon$. Throughout it stays within $\epsilon$ of a single line $i$ and its scaled score is at most $S+\omega_i+\epsilon$.

The tests and events for given data are measurable. The bounds are uniform for all sufficiently large $r$, with $S$ allowed to depend on $r,v,\alpha$ and the fixed constants. The same $S$ can be used for all choices with these parameters.

## 1. Changes on smaller intervals

Choose a large fixed integer $K$ and cut into $K$ equal intervals of duration $s=\alpha r/K$. Put $w=W_s$. By (1) of the geometry note and monotonicity of $u_t$,
$$
 W_r/K\le 2w,\qquad Q_s/Q_r\le C K^{-\rho},\qquad
 K Q_s/Q_r\ge\sqrt{K/2} .
 \tag{1}
$$
At each short interval use candidate boxes in the middle quarter with transverse radius $D_1w$ about a line of constant transverse position, on a transverse grid of spacing $\lfloor w\rfloor$. Keep candidates inside $|y|\le d+1$ and within distance $2w$ of the range $|y|\le d$ at their centers. There are $O_d(K)$ per interval. The box chosen for a given line has center nearest that line at the midpoint of the interval. For $D_1$ fixed and $K$ large all its stations with two extra columns on each side are within $\delta/20$ of the line, by (1). The two lines use disjoint boxes. Put an anchor at the rounded station on each line at each division time.

The following original tests hold in all fields except on probability $\le\eta/3$ for large $K$, then large $r$. Write $P_K$ for a sufficiently large fixed power of $\log K$ times a constant.
1. From any initial anchor to any point of its short interval box, and from there to the final anchor, there are paths of reduced score $\ge-P_K Q_s$ staying within transverse distance $P_K w$ of the box line. Include the two-column enlargement, and test every candidate and every possible anchor within $(2d+4)w$ of that box line.
2. For every old piece lying in $m$ consecutive short intervals with at least one endpoint in $|y|\le d+1$,
$$
 A\le P_K Q_{ms}-c\,\operatorname{osc}P/Q_{ms} \qquad(1\le m\le K).
 \tag{2}
$$
Here and below $A$ without scaling is physical reduced score. Use the moving-end estimates of the geometry note for the first test on the short interval, since the durations are bounded below by $3s/8$ and the tangent costs are bounded by $C Q_s$. Presence follows by simultaneous inward rounding there. The span bound follows by its (2). For the second test use that same estimate at scale $ms$. Only polynomially many time ranges and transverse cells are involved by (1), so stretched exponential tails suffice. If a point is at an arrival either side can be used by waiting across that point, since no reward has to be taken at the point in these tests.

In a box consider the increasing event that a crossing of the middle quarter between the rounded central stations, confined there and using only box data, has score at least $H_i Q_s$. For $H_i\ge1$ this event has probability at least $\exp(-C H_i^2)$ for large $s$ depending on $H_i$. Indeed use $J=\lceil C_0 H_i^2\rceil$ equal intervals of duration $s/(4J)$ with rounded central joins. The activity bound and (2) of the geometry note give probability at least $c>0$ per interval for score $\ge Q_{s/(4J)}$ and confinement in fixed multiples of $W_{s/(4J)}$. Use that fixed enlargement, with two extra units of margin, to choose $D_1$ independently of $J$. The sum of the scores is at least $\sqrt{J/4}Q_s$ by monotonicity of $u_t$. Take $C_0\ge4$.

Use the increasing coupling of part 1 of [the meeting note](encounters.md), for each candidate separately with each of two values $H_i$. For that change alone, in each field require
$$
 A_{\rm new}\le B_i Q_s
 \tag{3}
$$
for all segments in the short interval between points of the enlarged box, including excursions outside the box. By the density bound just obtained and (2) of the geometry note this fails with probability at most $C\exp(C H_i^2-c B_i)$. Choose $H_1=P_K^2$, then $B_1\ge H_1$ such that this bound is at most $K^{-20}$. Use $H_2=20 B_1$ and choose $B_2\ge H_2$ likewise. All can be taken as at most powers of $\log K$.

Generate the changes with independent fresh uniforms applied to the original boxes. Require both original tests and conditional probability at least $1/2$ that all changes succeed on their specified crossings and (3) when used alone. This input test has the required probability by a union bound and Markov's inequality. Independently choose uniformly among all lists of disjoint candidate boxes with indicated strengths, using at most two per interval. Apply the precomputed changes on that list. For a fixed list the output density is bounded by $\exp(2 C K H_2^2)$ by independence and because the common coordinates have independent Poisson law given the rest. This bound passes to the mixture. All these counts are bounded in terms of the fixed parameters. Tests of paths can be made by enumerating the words in bounded regions and exhausting, with the endpoint inequalities handled as in the meeting note. In particular any nonempty list of suitable choices on the favorable fresh uniforms suffices. It remains to find one for arbitrary given data.

## 2. The accumulated score

Use within each tube $|y-f_i(u)|\le\delta/10$ only the changes on that line. Let $U_j$ be the maximum from its first anchor to anchor $j$ restricted to the tube, $U_0=0$. This is common to the fields. The original connections stay in the tube. If strength $i'$ is chosen in step $j$, then independently of earlier choices,
$$
 H_{i'}-2P_K\le (U_j-U_{j-1})/Q_s\le B_{i'}+C P_K .
 \tag{4}
$$
The first inequality uses the new crossing attached to the previous maximum. In particular all increments are at least $H_1 Q_s/2$. For the other bound follow a maximizing path to the last use before this step of an added mark, say in step $h$, or start at $h=0$ if there is none. The score to that point is at most $U_h+P_K Q_s$ by extending with an old connection. Between the first and last uses in step $j$ take the whole piece, including both steps at the used marks, and apply (3). If there is no use omit it. The remaining pieces have total score at most $C P_K\sqrt{j-h+1}Q_s$ by (2) and monotonicity of $u_t$. Subtracting $(j-1-h)H_1 Q_s/2$ absorbs the square root up to $C P_K Q_s$. This proves (4).

Use
$$
 S=4 B_1 K Q_s/Q_r,\qquad \theta_j=(S+\omega_i)Q_r j/K .
$$
Choose strength 1 if $U_{j-1}\ge\theta_{j-1}$, and strength 2 otherwise. By (1) the target increment in units $Q_s$ is between $3B_1$ and $5B_1$ for large $K$. The weaker increment is at most $2B_1$ and the stronger at least $10B_1$ by (4). The error moves toward zero until it changes sign, when its size is at most $3B_2 Q_s$. Thus for every $j$,
$$
 |U_j-\theta_j|\le3B_2 Q_s .
 \tag{5}
$$

## 3. Competing paths

For any segment using added marks, group consecutive such uses together when they are on the same line and the intervening path stays in that tube. A group includes its first and last steps at the added marks. If they are in intervals $a_j,b_j$ on line $i$, attaching connections at the two ends and applying (5) bounds the score by
$$
 U_{b_j}-U_{a_j-1}+2P_K Q_s\le
 (S+\omega_i)Q_r(b_j-a_j+1)/K+C B_2 Q_s .
 \tag{6}
$$
Between groups, and at both ends, there are old pieces. With $J$ groups use $m_0=a_1-1,m_J=K-b_J$ and $m_j=a_{j+1}-b_j-1$ for internal pieces, allowing $-1$. These lengths plus the group lengths in (6) sum to $K$. Write $G_j$ for the old score on piece $j$ minus $4B_1 m_j Q_s$. From (2),
$$
 G_j\le(C P_K\sqrt{m_j+2}-4B_1 m_j)Q_s .
$$
At either end this is at most $C P_K Q_s$. For $m_j+2\ge K^{3/4}$ it is $\le -c B_1 K^{3/4} Q_s$, a negative multiple of $Q_r$ diverging in size by (1). For a shorter internal piece the span is at least $\delta W_r/20$, because either the lines differ or the path leaves its tube. Here the duration is at most $K^{-1/4}r$ and the lines vary by at most $d K^{-1/4}$. Apply (2) at duration $z=(m_j+2)s$ and use $Q_z/Q_r\le C K^{-\rho/4}$ to get
$$
 G_j\le P_K Q_z-c\delta W_r/(20Q_z)+4B_1Q_s\le -A_K Q_r,\qquad A_K\to\infty.
$$
Thus the sum of (6) and the old portions is at most
$$
 S Q_r+J(d Q_r+C B_2 Q_s)+\sum_{j=0}^J G_j .
$$
A score at least $(S-H)Q_r$ forces a single group, with $m_0+2,m_J+2<K^{3/4}$. Keeping the offset in (6) now gives the upper score in assertion 2 up to an error $o_K(1)$ in scaled units.

Even within this group, split (6) at any two consecutive uses, counting the old portion between them as a separate piece of length parameter $m$. The same upper estimates give $G\ge-C_{H,d}Q_r$ for it and also for each end portion. Therefore $m+2<K^{3/4}$ and $A_{\rm old}\ge-C_{H,d}'Q_r$ on each such piece. By (2) its span is $O_{H,d}(Q_r Q_z+P_K Q_z^2)=o_K(W_r)$. Together with the location of the boxes within $O_d(w)$ of their line, this gives the asserted closeness everywhere, including both states at a changed step. The two end portions give the asserted time bounds. Finally (5) supplies the value in assertion 1. Its maximizer uses an added mark, since otherwise (2) would apply with $m=K$ and $S\ge c B_1\sqrt K$. Assertion 2 then gives closeness to its line since the two tubes are disjoint. Fixing $K$ sufficiently large proves all claims, including the bounds on $S$.

