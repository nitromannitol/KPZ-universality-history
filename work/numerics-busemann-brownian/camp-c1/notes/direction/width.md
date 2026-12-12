# A width estimate from a single ordinary scale

Take i.i.d. uniform vertex weights. Use $R_x^m(y),U_x^m,a_m(j),j_m,e_m,D_m,A_m,w_m$ as in [the ordinary growth argument](growth.md), with label $a=f'(t)$ in an arbitrary fixed compact interval $I$ (possibly a single label). We do not assume (DG1) or any contact estimate.

**Theorem 14. Author proof pending check.** For each $0<\delta<1/2$ there are $\eta>0$ and $M_0<\infty$ depending only on $I,\delta$ such that at every integer $M\geq M_0$
$$
 A_M\geq M^\delta\qquad\Longrightarrow\qquad w_M\leq M^{1-\eta}.
 \tag{DH1}
$$

**Corollary 15. Author proof pending check.** For a fixed label $a=f'(t)$, at least one of the following holds.

* For some $c>0$ and $p<\infty$,
$$
 f(t)+a(u-t)-f(u)\geq c|u-t|^p\qquad(0\leq u\leq1).
 \tag{DH2}
$$
* There is a deterministic sequence of integers $n_j\to\infty$ with
$$
 \mathbb E|S_{n_j}^a|=o(n_j^\epsilon)\qquad\text{for every }\epsilon>0 .
 \tag{DH3}
$$

In particular (DH3) applies to every label of a nontrivial affine interval. If any strict label lacks a finite power lower bound on its tangent deficit, then the uniform model has a negative direction for the primary target. This is a conditional implication. No such strict label has been exhibited.

The proof uses [15, (AT3), (AT5)–(AT8), (AT13) and (AT29)](../../results/15-all-lengths/proof.md), [17, (BX3)](../../results/17-variance-power/boxes.md), [17, (SE1)](../../results/17-variance-power/separation.md) and [the deterministic approximation of bounded variation functions, Step 6](growth.md). The idea is to observe a long ordinary optimizing path on a uniformly chosen interval. A single large ordinary cost forces many earlier dyadic heights where the ordinary mean is negative on that scale. If the ratio $w_M/M$ is too large, at many of these heights the widths divided by height are comparable. The chosen intervals then have a limit with bounded variation, which is impossible by the negative means.

## Proof of Theorem 14

**Step 1. Preliminary estimates and records, author proof.** For clarity we specify the uses of prior estimates without their quadratic contact hypothesis. Uniformly in $I$,
$$
 \begin{gathered}
 1/4\leq D_m\leq A_m\leq C\sqrt{m\log(2m)},\qquad
 0\leq j_m\leq C m,\qquad c A_m\leq w_m\leq C m,\qquad
 D_m^2 w_m\geq c m,\\
 A_{k m}\leq 2k A_m,\qquad w_{2m}\leq C w_m .
 \end{gathered}
 \tag{DH4}
$$
Indeed the upper bounds on $A_m,j_m$ and the linear width bound use the fixed gap at the axis and [01, (M3)](../../results/01-moments/proof.md), as in Step 1 of [the regularity note](regularity.md). In detail at $j\geq C' m$ the tangent deficit for $(j,m)$ is at least $c' j$ for uniform constants by compactness of the labels and the strict gap at the axis, and the uncentered expected reward to that displacement is at most $g(j,m)$. This replaces the $C A_m^2$ bound on $w_m$ in (DR4), which we do not use. The other estimates in (DH4) are the terminal test (AT29), the linear lower width by horizontal extension and (AT6) as checked there. No lower power for $A_m$ or $w_m$ is being used. The proof of (AT8) is unchanged, using (AT3), (AT28), concatenation and the width doubling in (DH4).

For a dyadic height $m$ fix the record conditions
$$
 b_m\geq c_1 A_m,\qquad A_h\leq C_1 (h/m)^\alpha A_m
              \quad(h\leq m\text{ dyadic})
 \tag{DH5}
$$
with constants $\alpha,c_1,C_1>0$ to be chosen in terms of $I,\delta$. At such a height the proof of (BX3) applies uniformly and gives [the path estimate (DG8)](growth.md) with $V=A_m,W=w_m$. The exponent $1/4$ in (DG7) can be replaced by $\alpha\in(0,1)$ because the original (BX1) allows this exponent. The inputs in the box estimate are precisely the bounds on $j_m/m,\mu_i$ and $A_m\geq1/4$, the lower width, convexity, crossing, width doubling, negative tails and nonpositive means listed in [Step 2 of the regularity note](regularity.md). None requires the lower quadratic deficit. These same observations apply to (SE1) when the second bound in (DH5) holds and $D_m\geq c_2 A_m$. In that proof the requirement $w_m\to\infty$ follows here from $A_m\geq m^\alpha A_1/C_1$ and (DH4). All constants are uniform for fixed choices of the record parameters.

Whenever $A_M\geq M^\delta$ and $M$ is large, there are at least $c_3\log_2 M$ distinct record heights $m=2^i\leq M$ satisfying (DH5) with fixed constants. We can require also $i\geq c_3\log_2 M$ after decreasing $c_3>0$. Indeed $A_M\leq2\sum_{2^i\le M} A_{2^i}$ by binary concatenation as in Step 2 of the growth argument. Take $\alpha=\delta/4$. The running maximum of $\log_2 A_{2^i}-\alpha i$ at $\lfloor\log_2 M\rfloor$ is at least $(\delta/2)\log_2 M$ for large $M$. Its initial value is uniformly bounded and it increases by at most two at a step by (DH4). Thus it strictly increases a positive fraction of the time. At each corresponding sufficiently large height $l$, apply (AT8) for $\alpha$ to get $D_{l/L}\geq c A_l$ with a fixed power of two $L$. At $m=l/L$ we then have $D_m\geq c A_m$ and the second bound in (DH5) with fixed parameters. By (SE1) we have its first bound for all sufficiently large $m$ uniformly. The fixed shift $\log_2 L$ and discarding the smallest exponents leave the required count.

**Step 2. Comparison from any record, author proof.** At every record height $m$ we have
$$
 w_n\leq C(n/m) w_m,\qquad |j_n-n j_m/m|\leq C(n/m) w_m\qquad(n\geq m).
 \tag{DH6}
$$
We also have the deterministic implication
$$
 \Delta_a(r)=\mu_1(a)r+\mu_2(a)-g(r,1)\leq A_m/m,\quad r\geq0
 \quad\Longrightarrow\quad |r-j_m/m|\leq C w_m/m .
 \tag{DH7}
$$
To prove these, split a path from zero into $q$ nonempty slabs of prescribed heights $1\leq h_i\leq m$. Use first entrances to the respective rows, with final displacement equal to the column of the last vertex before taking the final vertical step. Write $x_i$ for these columns, $x_0=0$. For each fixed $C_2$ we have, outside probability at most $C e^{-c q}$, simultaneously for all such paths of score at least $-C_2 q A_m$,
$$
 \sum_{i=0}^{q-1}|x_{i+1}-x_i-h_i j_m/m|\leq C_4 q w_m.
 \tag{DH8}
$$
As in (DG15), group the starts in row $s_i=\sum_{l<i}h_l$ of slab $i$ by the integer index $\lfloor(x_i-s_i j_m/m)/w_m\rfloor$. For any given list of changes $u_i$ of those indices the total score divided by $A_m$ is at most $\sum_i Z_i+c q-c\sum_i|u_i|$, with independent $Z_i$ having a uniformly bounded exponential moment by (BX3), each defined from only the relevant rows as in (DG8). Exponential Markov and summation over the lists with $\sum_i|u_i|\geq C_5 q$ prove (DH8). Indeed the probability bound for each list is $\exp(C' q-c'\sum_i|u_i|)$. Retain half of the negative exponent and sum the other half by a geometric series for each coordinate. We may make the failure bound at most $1/4$ also at small $q$.

For $n\geq m$ take $q=\lceil n/m\rceil$ with full slabs followed by a possible shorter remainder. Concatenating gives $A_n\leq C q A_m$, since the remainder has cost at most $2\sum_{h<m,\ h\text{ dyadic}} A_h\leq C A_m$ by (DH5). Each displacement $y$ of cost at most $2A_n$ has probability at least $3/4$ of a path of reward at least $-16 A_n$ by the first absolute moment bound $4 A_n$. Choose $C_2$ sufficiently large. Positive probability of simultaneous success gives $|y-n j_m/m|\leq C_4 q w_m$ deterministically for each such $y$. This proves (DH6). For (DH7), take $n=q m$ and $y=\lfloor r n\rfloor$ and let $q\to\infty$ with $m,r,a$ fixed. By (M3), $R_0^n(y)/n\to -\Delta_a(r)$ in probability. Thus under the hypothesis of (DH7) a reward at least $-2q A_m$ has probability tending to one. Apply (DH8), divide by $n$ and let $q$ tend to infinity.

**Step 3. Heights with comparable relative widths, author proof under the contrary assumption.** Suppose (DH1) fails for fixed $I,\delta$. Take a sequence of labels in $I$ and integers $M\to\infty$ with
$$
 A_M\geq M^\delta,\qquad w_M\geq M^{1-o(1)}.
 \tag{DH9}
$$
Write $n=\lfloor\log_2 M\rfloor$. For the record exponents $i$ given in Step 1, let $r_i=w_{2^i}/2^i$ and let $R_i$ be the running minimum of those ratios at record exponents up to $i$. Then
$$
 e^{-o(n)}\leq R_i\leq r_i\leq C R_i,\qquad r_i\leq C
 \tag{DH10}
$$
by (DH4), (DH6) and (DH9). Hence the integer parts of $-\log_2 R_i$ form a nondecreasing sequence using only $o(n)$ distinct values.

Group exponents with equal integer part. Their spans from first to last exponent, inclusive, have total length at most $n+1$. There is a group with length tending to infinity and a fixed positive lower density of record exponents within its span. Indeed groups with density smaller than $c_3/3$ together contribute fewer than $c_3(n+1)/3$ exponents and the number of groups is $o(n)$. Within such a span choose $i_*$ maximizing the number of group members up to that index minus $c_3/6$ times the elapsed length of the span. This maximum is at a group member and its distance from the beginning of the span tends to infinity, by comparison with the last member. Each suffix of the span up to and ending with $i_*$ has density at least $c_3/6$ by maximality, including the suffix starting at the first member since the total maximum is positive.

Set $H=2^{i_*}$. Pass to a subsequence where for each integer $d\geq0$ membership of $i_*-d$ in the chosen group is eventually constant. The dyadic integers $k=2^d$ with eventual membership form an infinite set $\mathcal K$ containing one by the density statement. For each fixed $k\in\mathcal K$, for all sufficiently late terms (threshold depending on $k$), $m=H/k$ and $H$ both satisfy (DH5) and
$$
 c w_H/k\leq w_m\leq C w_H/k,\qquad
 |j_H-k j_m|\leq C w_H .
 \tag{DH11}
$$
Indeed the running minima for those two records differ by a factor at most two, so (DH10) proves the width comparisons and (DH6) gives the other bound. Also $w_H\to\infty$ by the second bound of (DH5).


**Step 4. A long path and its subdivisions, author proof under the contrary assumption.** Fix a sufficiently large power of two $L_1$, put $\theta=1-1/L_1$ and let $k\in\mathcal K$ with $m=H/k$ as above. Then $h=\theta m$ is an integer eventually. There are fixed constants $d_0,\lambda,c_6>0$, independent of $k$, such that for every integer interval $J$ of length at most $d_0 w_H/k$ and at least one,
$$
 \mathbb E\exp\left(\lambda\max_{x\in J}U_x^h/A_m\right)\leq e^{-c_6}.
 \tag{DH12}
$$
Indeed $s=m/L_1$ has $A_s\leq C_1 L_1^{-\alpha} A_m$ by (DH5). Prepend $s$ independent rows as in (DG18). The required width $w_s\geq c(L_1) w_m\geq c'(L_1) w_H/k$ follows from (DH4), (DH11). Taking $d_0$ small enough, that comparison gives
$$
 \mathbb E\max_{x\in J}U_x^h\leq -b_m+2 A_s\leq -c_1 A_m/2
$$
for the fixed sufficiently large $L_1$. The positive tail in units of $A_m$ is uniformly exponential by (BX3) and $|J|\leq w_m$ after reducing $d_0$. The negative tail in those units is bounded by that of one fixed start, using (AT5) and $D_h\leq C A_m$ by the binary concatenation and (DH5). This proves (DH12) by Taylor's inequality.

Take $P=M^4$ and consider ordinary paths from the origin through $P\theta H$ rows. The maximal score is at least $-P^{3/4}$ with probability tending to one, by (DH4) and Markov since $P\theta H\leq M^5$. Such a path has a subdivision of $Pk$ segments of height $h=\theta H/k$. Denote its first entrances by $x_i$, $0\leq i\leq Pk$, at rows $ih$, including the final entrance after supplying the last vertical step. For fixed $k$, except on probability $C e^{-c Pk}$ all such paths satisfy
$$
 \sum_{i=0}^{Pk-1}|x_{i+1}-x_i-\theta j_H/k|\leq D P w_H
 \tag{DH13}
$$
with one $D$ independent of $k$. Indeed apply (DH8) with $q=Pk$ and $C_2=4$ since $A_m\geq1/4$, then use (DH11).

For each of the $P$ portions of height $\theta H$, record the centered displacements on this partition, divided by $w_H$,
$$
 X_l(i/k)=\frac{x_{lk+i}-x_{lk}-i\theta j_H/k}{w_H},
 \qquad 0\leq i\leq k,\qquad 0\leq l<P.
 \tag{DH14}
$$
The notation suppresses the dependence on the path and on $H$. These values agree between all mesh denominators whenever the corresponding row indices are defined. Their variations along the mesh, averaged over $l$, are bounded by $D$ on (DH13).

**Step 5. Prescribed lists on most portions, author proof under the contrary assumption.** Choose $d>0$ with $10d<d_0$. We use finite collections $\mathcal L_k$ of deterministic lists $z=(z_i)_{0\leq i<k}$ with
$$
 |\mathcal L_k|\leq e^{c_6 k/8}.
 \tag{DH15}
$$
A portion $l$ is called represented if for one such list we have
$$
 \max_{0\leq i<k}|X_l(i/k)-z_i|\leq d/k.
 \tag{DH16}
$$
There exist $\tau>0$ and $k_0$ independent of the collections such that for every fixed $k\in\mathcal K$ with $k\geq k_0$, except on probability tending to zero, every path of score at least $-P^{3/4}$ has more than $\tau P$ portions not represented.

We prove the assertion on the event in (DH13), which has probability tending to one. Suppose all except at most $\tau P$ portions are represented. Put $b=d w_H/k$. At each portion boundary round the value of $(x_{lk}-l\theta j_H)/b$ to a nearest integer $p_l$. Then $p_0=0$ and
$$
 \sum_{l<P}|p_{l+1}-p_l|\leq (D/d+1)P k.
$$
The same bound holds for the sum of absolute successive changes at the finer mesh on just the unrepresented portions, rounding $(x_i-i\theta j_H/k)/b$ and using those portions' rounded left anchors $p_l$. Indeed (DH13) bounds the whole fine variation before rounding.

Record which portions are unrepresented, the rounded changes at portion boundaries, one list for every represented portion and the extra rounded changes on the other portions. A record specifies intervals for the starts in all $Pk$ segments as follows. On a represented portion the centers for the $k$ starts are
$$
 l\theta j_H+i\theta j_H/k+b p_l+w_H z_i,\qquad 0\leq i<k .
$$
The actual starts lie within distance $2b$ of those centers by (DH16) and rounding. On the other portions use the rounded values times $b$ plus the deterministic centering. Take all integer columns within distance $2b$ of the centers. These intervals have lengths at most $4b+1\leq d_0 w_H/k$ for all sufficiently late terms, since $w_H\to\infty$ for fixed $k$. Ignore impossible records.

The number of records is at most $\exp(c_6 P k/2)$ after choosing $\tau$ sufficiently small and $k_0$ sufficiently large. In detail the subset costs a factor at most $2^P$ and the represented lists cost at most $\exp(c_6 P k/8)$. For the boundary and extra changes use
$$
 2^j {R+j\choose j}\leq (2e(R+j)/j)^j,\qquad
 R=\lceil(D/d+1)P k\rceil,
$$
counting integer lists of length $j$ with sum of absolute values at most $R$. Take $j=P$ for the boundary changes, and $j=\lceil\tau P k\rceil$ with zeros as padding for the extra changes. The logarithms divided by $Pk$ are bounded by $O_d(\log(2k)/k)$ and $O_d(\tau\log(2/\tau))$ respectively for large $P$ with fixed $\tau$, constants also depending on $D$.

For each fixed record the probability of any admitted path with sufficiently high score is at most
$$
 \exp(\lambda P^{3/4}/A_m-c_6 P k),
$$
since the actual score is at most the sum of the ordinary maxima over its prescribed intervals on the independent slabs, to which (DH12) applies. The preceding count and $A_m\geq1/4$ prove the assertion by summing over records.

**Step 6. Limit of the observed portions, author proof under the contrary assumption.** Take $D_*>2D/\tau$. By [the deterministic lists in Step 6 of the growth argument](growth.md), choose collections satisfying (DH15) such that for every fixed function $X$ of variation at most $D_*$ on $[0,1]$ with $X(0)=0$ and all sufficiently large dyadic $k$ depending on that function,
$$
 \min_{z\in\mathcal L_k}\max_{0\leq i<k}|X(i/k)-z_i|\leq d/(2k).
 \tag{DH17}
$$
That proof allows arbitrarily small positive constants in the exponential bound and the approximation error by the choices of the coarse partition and the grid. Increase $k_0$ if necessary.

For each finite cutoff in $\mathcal K$ choose a sufficiently late term and a deterministic path with score at least $-P^{3/4}$, satisfying (DH13) for every $k\in\mathcal K$ up to the cutoff and the conclusion of Step 5 at each such $k\geq k_0$. This is possible since each event to be intersected has probability tending to one for a fixed finite set. Take a sequence of these choices with cutoffs tending to infinity. For each path choose $l$ uniformly from its $P$ portions to give a law on the dyadic coordinates of $X_l$ in (DH14). Set unused coordinates to zero. At any fixed dyadic point the value is defined by (DH14) eventually because the set of mesh denominators is unbounded and nested.

These laws have a weakly convergent subsequence on the countable product of copies of the compact interval $[-\infty,\infty]$. All coordinates of the limit are finite almost surely, by (DH13) and Markov since the expected mesh variation at each fixed $k\in\mathcal K$ is eventually bounded by $D$, and each mesh starts at zero. In detail the probability of every open set where a fixed absolute value exceeds $u$ is at most $D/u$ in the limit. On each finite mesh passage to that limit preserves the bound on expected variation by truncation, since all limit coordinates are finite. On the nested meshes the variations are nondecreasing. Thus the total variation on all dyadic points has mean at most $D$ by monotone convergence.

Almost surely the limiting values extend to a function $X$ on $[0,1]$ with no larger variation. Keep the assigned values and use right limits along dyadic points at the remaining points, as in Step 7 of the growth argument. With probability at least $1-\tau/2$ this variation is at most $D_*$, by Markov. For every fixed sufficiently large $k\in\mathcal K$ the probability of
$$
 \min_{z\in\mathcal L_k}\max_{0\leq i<k}|X(i/k)-z_i|\geq d/k
$$
is at least $\tau$ by Step 5 and the closed-set bound for weak convergence. Indeed this inequality with the non-strict threshold describes a closed subset of the finite coordinates in the compact space. But on the variation event of probability at least $1-\tau/2$ these indicators tend to zero by (DH17). This contradicts bounded convergence and proves (DH1).

## Proof of Corollary 15

**Step 7. The two cases, author proof.** Suppose first that no $\delta>0$ has $A_M\geq M^\delta$ at all sufficiently large integers $M$. Choose a sequence $M\to\infty$ with $A_M=M^{o(1)}$. By (DH4), $w_M\geq M^{1-o(1)}$. Taking $n=w_M-1$ gives $\mathbb E|S_n^a|\leq4 A_M$ by the two-terminal choice in Step 1 of the regularity note. That comparison used only independence and centering. This proves (DH3).

Otherwise choose $0<\delta<1/2$ with $A_M\geq M^\delta$ for all large $M$. Step 1 gives, for every such $M$, a record height $m$ between $M^{c_3}$ and $M$. By (DH1), $w_m/m\leq m^{-\eta}$ eventually. For $r_0=t/(1-t)$ we have $\Delta_a(r_0)=0$. Thus (DH7) implies
$$
 \Delta_a(r)\leq A_m/m\quad\Longrightarrow\quad
 |r-r_0|\leq C M^{-c_3\eta}.
$$
For each small $s>0$ take $M=\lceil(2C/s)^{1/(c_3\eta)}\rceil$. If $|r-r_0|=s$, the deficit is therefore larger than $A_m/m\geq 1/(4M)$, a finite positive power bound in $s$. Transform back to $f$ as in Step 9 of the growth argument, and use convexity away from the contact for the remaining distances. This proves (DH2).

The power in (DH2) can be taken uniform in any set of labels on which the lower power for $A_M$ holds uniformly. In particular if $\mathbb E|S_n^a|\geq c n^\beta$ for some $\beta>0$ uniformly in the set and all $n\geq1$, then the two-terminal comparison gives $w_M\leq C A_M^{1/\beta}$ there, with the constant enlarged using $A_M\geq1/4$. Thus $D_M^2 w_M\geq c M$ from (DH4) implies $A_M\geq c' M^{\beta/(1+2\beta)}$. This observation needs no stationary variance bound.


## A sharper consequence on an affine interval

**Corollary 16. Author proof pending check.** At every label $a$ with a nontrivial affine interval,
$$
 A_M=M^{o(1)},\qquad \mathbb E|S_n^a|=n^{o(1)}
 \tag{DH18}
$$
as $M,n\to\infty$, without restriction to subsequences. In particular these labels do not support the Brownian conclusion, though they are outside the target.

**Proof.** Suppose $A_M\geq M^\delta$ for some fixed $0<\delta<1/2$ on an unbounded sequence. Apply Step 1 to get unbounded record heights $m$ satisfying (DH5) with $\alpha=\delta/4$. Then $A_m\geq m^\alpha/(4C_1)$. Apply (DH1) at $m$ with exponent $\alpha/2$ to see that $w_m/m\to0$ along the records. But all ratios $r$ with $\Delta_a(r)=0$ lie in an interval of length $C w_m/m$ by (DH7), contrary to the nontrivial affine interval. Thus $A_M=M^{o(1)}$ by the lower bound $1/4$. Take $M=n^2$, so $w_M>n$ for all sufficiently large $n$ by (DH4). Choose two displacements of mean cost at most $2 A_M$ separated by exactly $n$. The two-terminal comparison gives $\mathbb E|S_n^a|\leq 4 A_M=n^{o(1)}$. A fixed lower bound follows from the additive independent contribution of the initial uniform variable.

