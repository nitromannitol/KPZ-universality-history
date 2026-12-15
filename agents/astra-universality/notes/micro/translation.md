# Shifting a group of starts in an ordered layer

Consider scores computed by a logarithm of a sum of exponentials on a layered graph. At a layer, a station $x\in\mathbb Z$ sends one or more edges of nonnegative weight $a_{xy}$ to the next row. A missing edge has weight zero. Outgoing lists relative to the source are independent and identically distributed within a row, and the rows are independent. The weights multiply along a path. Require that if $x<x'$ and $a_{xy}a_{x'y'}>0$, then $y\le y'$. Use finitely many layers, bounded jumps, at least one positive entry in each list, and terminal weights one. Write $F(x)$ for the logarithm of the total path weight from $x$. Take two nonempty finite ordered groups $A<B$ of starts with positive deterministic offers $f_x$. Put
$$
 M_A=\log\sum_{x\in A} f_x e^{F(x)},\qquad
 M_B=\log\sum_{x\in B} f_x e^{F(x)},\qquad
 M'_B=\log\sum_{x\in B} f_x e^{F(x+1)},\qquad \Delta=M_A-M_B.
$$
On each row take the log continuation from each reachable station, including both unit translates in the comparisons. Let $G$ be the maximum absolute adjacent difference there over all rows, enlarged to be at least one. Assume all the logarithms on these finite sets have second moments.

**Proved.** For every real $l$ the difference
$$
 \mathbb E\log(e^{M_A}+e^{l+M'_B})-\mathbb E\log(e^{M_A}+e^{l+M_B})
$$
is a sum over destinations of expectations of nonnegative functions $J_y(l)$ of the ordinary array. On each realization simultaneously in $l$,
$$
 \sum J_y(l)\le 2\min\{G+1,e^{G-|l-\Delta|}\}.
 \tag{Tr1}
$$
Here and in the integral below the sum includes the row index. Consequently for every real $q\ge0$ the integral of this sum times $(1+|l-\Delta|)^q$ is bounded by $C_q(1+G)^{2+q}$. For maximum scores in logarithmic units the corresponding bound on the sum is $G{\bf1}_{\{|l-\Delta|\le G\}}$, with the same integral estimate.

The comparison for maxima uses the argument of [Section 22 of the deposition paper](../../results/deposition.tex), following the proof of Armstrong's planar response theorem. The proof for sums uses an ordered family of thresholds and a concave function of the distribution of a conditional probability.

## Proof for sums

**Proved.** Give group $B$ the additional factor $e^l$. At a cut let $c_x$ be the total prefix weight at $x$ and let $b_x$ be the fraction from $B$, omitting sites with zero total weight. Denote the continuation weight by $h_x$. The $b_x$ are nondecreasing. Indeed at the next row the new $b'_y$ is the weighted mean of the incoming $b_x$ with weights $c_x a_{xy}$, and the incoming sets at successive destinations are ordered. Write $c'_y$ for the new prefix weights and $h'_y$ for the continuations there. With $u$ uniform on $(0,1)$ consider the logarithm of
$$
 \sum_x c_x h_{x+{\bf1}_{\{b_x>u\}}}.
$$
At the first and last cuts this gives the two observables. At one step, conditioned on the prefix, $u$ and the next continuation, we may replace its argument in law by
$$
 \sum_{x,y} c_x a_{xy} h'_{y+{\bf1}_{\{b_x>u\}}}.
$$
The chosen sources are distinct by order. The logarithm of the last display is to be compared in expectation with that obtained using $b'_y$ in the indicator. It suffices to use the same layer for both.

**Proved.** Only a destination with more than one incoming fraction matters. The open intervals from smallest to largest incoming fraction have disjoint interiors. Fix such a $y$ and its interval $(d,e)$. Put $m=c'_y$, $U=h'_y$, $V=h'_{y+1}$. The contribution $C$ of all other destinations to the argument of the logarithm is constant on this interval. The lower ones are unshifted, the upper ones shifted. Let $w(u)$ be the fraction of $m$ arriving with $b_x>u$. Then
$$
 \int_d^e w(u)\,du=b'_y-d.
$$
The integral of the difference of logarithms on this interval is
$$
 \int_d^e \left[\log(C+mU+m(V-U)w)-(1-w)\log(C+mU)-w\log(C+mV)\right]du.
 \tag{Tr2}
$$
It is nonnegative. Use this function on $U\ge V$. On $U<V$ use its translate by replacing every $h'_j$ by $h'_{j-1}$, including in the indicator of this second case. The sum defines $J_y(l)$. Its expectation is the expectation of (Tr2) by independence and stationarity of the next continuation. The two terms may be positive on the same realization. Summing the cut differences proves the representation.

**Proved.** For each cut let $p_x=c_x h_x/Z$, where $Z=\sum c_x h_x$ is independent of the cut. Write $T(u)=\sum_{b_x>u}p_x$ and set $\delta=e^{-G}$. Use the two quantities
$$
 I_+=\int_0^1\log(\delta+T(u))\,du,\qquad
 I_-=\int_0^1\log(\delta+1-T(u))\,du.
$$
For the translated term the unshifted $h'_y$ is the larger value $V$ in the translated notation. On $(d,e)$ put $t=\sum_{j>y}c'_j h'_j/Z$ and $p=mV/Z$. The old $T$ equals $t+pw$ there by splitting the paths at the step. The new $T$ equals $t+p{\bf1}_{\{b'_y>u\}}$. Thus the drop of $I_+$ on this interval has the form (Tr2) with $C+mU$ replaced by $t+\delta$ and $m(V-U)$ by $p$. This proves nonnegativity, whether the translated term is active or not. Off all the intervals the tails are unchanged up to a finite exceptional set.

**Proved.** For $0\le w\le1$ the expression $\log(1+zw)-w\log(1+z)$ increases in $z\ge0$ by differentiation. In the translated term
$$
 C+mU\ge Z(t+\delta(1-t))\ge Z(1-U/V)(t+\delta).
$$
Indeed the higher destinations now have their unshifted weights. All remaining continuation factors cost at most $G$ in logarithmic units, and $U/V\ge\delta$. Hence this term is bounded by the drop of $I_+$ on the interval. For the unshifted term use $1-w$ in place of $w$. Now $U=h'_y\ge V$ and the lower destinations are unshifted. Taking $t=\sum_{j<y}c'_j h'_j/Z$ gives the bound by the drop of $I_-$. Both potentials use the same $\delta$ on the entire realization and at all cuts, even though the comparison in expectation used translations separately.

**Proved.** At every cut $\int_0^1 T(u)\,du=\pi=(1+e^{\Delta-l})^{-1}$ by conditioning on the station visited at that cut. At the initial cut $T(u)=\pi$ throughout. By the chord bound for the logarithm on $[\delta,1+\delta]$, the total decrease of $I_+$ is at most
$$
 \log(\delta+\pi)-(1-\pi)\log\delta-\pi\log(1+\delta).
$$
This is at most $G+1$, at most $\pi/\delta$ by $\log(1+z)\le z$ and at most $(1-\pi)/\delta$ since $\log((1+\delta)/\delta)\le1/\delta$. Interchanging $\pi$ and $1-\pi$ gives the bound for $I_-$. This proves (Tr1). Integrate first over $|l-\Delta|\le G$ and then use the exponential tail to get the moment assertion.

## Maxima

**Proved.** Work with scores equal to the logarithms of the weights. At fixed array outside a finite set of lags the winning group of every reachable prefix is strict. Use these labels, zero and one, in the shift comparison. The source reindexing still works. At most one destination has incoming prefixes of both labels. Its post-step choice is made using prefix scores alone. The pre-step maximum includes all post-step terms, together with the possible displaced losing offer. Separate the positive excess according to the losing label and translate the continuation by minus one in the contribution for label one, so that the losing label always uses its ordinary continuation. This defines the nonnegative terms. At each lag the ordinary best score through a specified label is nonincreasing with the cut, since each winning prefix was winning for that label at the preceding cut. Its maximum over labels is constant, say $M$. The positive excess at a destination is at most the length of the part of this decrease between $M-G$ and $M$, because the post-step maximum includes the surviving unshifted terms of that label and is at least $M-G$. Only the losing group can contribute. Its initial deficit is $|l-\Delta|$. Hence the sum is at most $G{\bf1}_{\{|l-\Delta|\le G\}}$. This proves the two asserted bounds for the maximum. One may also take pointwise right limits in the lag since all lists are finite. This agrees in expectation with the difference of maxima by continuity and integrability.


## Where a positive term can occur

**Proved.** In the sum case, write $p_j(y)=c_j a_{jy}h'_y/Z$ and let $\mathcal P_A,\mathcal P_B$ be the two ordinary path laws conditional on their groups. For independent paths with these laws let $q_y$ be the conditional probability that the first common site is $y$ at this step. For the single destination term,
$$
 J_y(l)\le 2e^{4G}\pi(1-\pi) q_y .
 \tag{Tr3}
$$

**Proof.** For $0\le w\le1$ the nonnegative gap $\log(1+zw)-w\log(1+z)$ is at most $z^2 w(1-w)/2$ for $z\ge0$ by the second derivative. In the two terms of (Tr2) take the ratio against the smaller continuation and use the smaller of the two totals bounded below by $e^{-G}Z$. The numerator in absolute value is at most $e^G m h'_y$, giving
$$
 J_y(l)\le e^{4G}\sum_{i<j}p_i(y)p_j(y)(b_j-b_i)
$$
after integration in $u$. For $i<j$ the summand is the difference of the weights for the two prescribed orders of groups at the two incoming sites, including their steps to $y$, normalized by $Z^2$. Exchange suffixes at the first common vertex up to and including the incoming row. The intersecting families cancel, and the opposite order without an intersection is impossible. The continuations after $y$ are unrestricted. Summing the remaining terms gives the asserted bound, even without the factor two. In particular it uses no choice of one path of large probability.

**Proved consequence.** The estimates apply unchanged to a succession of deterministic layers and random layers as above with different laws, and to a single activation of one source under the intensity integral for independent homogeneous Poisson clocks. For the latter assume bounded jumps, uniformly bounded scores and positive rates common over the stations for each rule. An activation leaves all other sources fixed, with destinations ordered also against those waiting sources. Subtract the identity operation in both cut comparisons. For fixed $u$, a pre-step change uses the inserted source $j$ only if $j=x+{\bf1}_{\{b_x>u\}}$ for a prefix station $x$. This $x$ is unique. Sum over $j$ and translate that one operation to $x$, all other sources still waiting. The resulting sum is the pre-step sum with displacement after the activation and labels carried along incoming edges. As in [Section 22](../../results/deposition.tex), independence of the past and future at the inserted time gives the same expectation for the translated term and the intensity formula returns the sum over ordinary activations. The finite-cone and moment justification is the chronological counting argument of [Section 2](../../results/deposition.tex). With at most $D$ alternatives per activation and rate at most $\lambda$, the expected number of prescribed chronological choices of length $k$ from one start over time $T$ is at most $(D\lambda T)^k/k!$. The same series bounds the tails of the longest such list. The logarithm of the number of full paths is at most $\log D$ times that length, by the branching bound. Polynomial windows containing the reached sites and both translates suffice by summing these tails over the possible radii.

