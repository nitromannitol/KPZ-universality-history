# Comparison of the three identification arguments

Let $P$ be a continuous subsequential lattice limit and $Q$ the Brownian last-passage limit at rational time cuts in [the Brownian construction](../../synthesis/04-brownian.md). Use the normalization of (BL1).

**Recommendation, conditional on the earlier lattice argument.** Use (QP1)–(QP2) from [the pair proof](../../synthesis/04-pair.md) for the common stationary row and its two-input law. Establish rational compactness by (BL2)–(BL3), then [the transition proof](../../synthesis/04-transition.md), followed by (QP3)–(QP6). The common estimate on three Brownian motions can be stated just once. Use [A, §1](../a/proposal.md) for the matrix convention and [B, Step 6](../b/proposal.md) for clipping before Taylor expansion. I found no need to import an identification theorem if the following steps are included. These statements concern the [definition in the released §§1.2–1.3](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec01.tex#L46-L90).

## Rational cuts and one spatial cut

**Row counts, proved.** Construct $Q$ first along sequences $n\to\infty$ eventually divisible by every fixed positive integer. Every finite set of rational cuts and translates then uses the exact row counts eventually. Reversal, time stationarity and independence on adjacent intervals require no comparison between different row counts. For an interval of rational length $t$ use $nt$ in place of $n$ below and its own normalized spatial unit. It is enough to take rational $T$ in both comparisons since all the steps have duration $T/k$ and (RC3) uses integer multiples.

**Exterior connections, proved under (BL3).** In the Brownian construction keep the dyadic lower bounds for the two connections to row boundaries. A candidate diagonal of center $z$ uses raw positions $u_j=j+2n^{2/3}z$ at boundaries $j$. Put its spatial cut on row $j$ at $u_j-1/2$. A path coming from the left and using increments on the right reaches this exact point on the first such horizontal segment, provided the initial point is left of $u_0$. Reversing the rows and changing the horizontal variable $v$ to $n-v$ interchanges sides with $z$ replaced by $-z$. In particular the half-unit convention is unchanged.

```text
     boundary j−1         row j                boundary j
            o----------------*---------------------o
          u_{j−1}          u_j−1/2               u_j
```

The two extensions on the crossing row together use precisely the diagonal increment.

Attach the extension from boundary $-n$ through boundary $j-1$ to the crossing and the extension from the crossing through boundary $j$ to $2n$. Their sum includes the single increment $b_j(u_j)-b_j(u_{j-1})$. The probability that some such increment is below $-a n^{1/3}$ is at most $Cn e^{-ca^2 n^{2/3}}\le C'e^{-c'a}$ for $a\ge1$. The extra centering is two. This removes the four-row construction. The same test works at each side of a strip for composition.

**Condition 4 in the transition proof, proved under the confinement and box bounds.** The finite-section coupling as stated in the Brownian construction costs a factor for the number of centers. For whole intervals use the following argument in both media. At cut zero take terminals $y\le-r$ and truncate their starts to $x\le-r/2$. For $j\le |y|<j+1$ the lost starts have $|x-y|\ge j/2$. Summing the normalized Brownian exit bound on unit intervals from $j=\lfloor r\rfloor$ costs $Ce^{-cr^2}$. Use the reflected restriction on the right. For each finite list truncate starts further to a large compact to pass the maxima from the approximations, with error tending to zero when the compact increases.

For each half independently refresh the opposite medium in the approximations. The two resulting records are independent, since changes use only internal Brownian input increments. A discrepancy on the left requires a path touching the dividing line in at least one version. This forces an optimizing path from $-r/2$ to $-r/2$ to reach that line, rounding the two test endpoints to the right if needed. Indeed the pointwise maximum and minimum of the two paths preserve their total weight and have ordered endpoints. Hence both are optimal. For Brownian paths take maximum and minimum of the horizontal boundary positions, which preserves the sums of the row increments and puts the larger right endpoint on the upper path on each row. The right half uses the lower path. The fixed diagonal crossing test just proved, or (C2) of the lattice proof, costs $Ce^{-cr^2}$ for these two pairs. This uses only the single-point tails and uniform exterior extensions. Pass this bound to limits and products by bounded continuous tests, undo the compact restriction, and use regularity to obtain total variation. The constant is independent of the finite list. Increasing finite subsets of countable dense sets thus give the result for the whole records.

## Checks on the transition and joint arguments

**Proved under their hypotheses.** In (RC4) one cut followed by a second in the marginal costs twice the stated error. The same two cuts separate the original triple from the exterior Brownian increments for smoothing. The Taylor remainder is $O_k(h^{k/60})$. At a random switch the start and end indicators belong inside each bounded test before the replacements, as written. The triple estimate is uniform in these tests. No conditioning on an observed segment or the good event is justified or needed. In (C6) the later and earlier terms move $S_h^\top$ onto $B$ and $Q_h$ onto $-B$ by transposition. The three-motion costs in (C7) give $h^{33/25-o(1)}$ for the discarded expected length, and $h^{12/25-o(1)}$ in (QP4). The latter combined with $\eta^2$ gives $h^{27/25-o(1)}$. Both sums vanish.

Two clarifications shorten [the pair argument](../../synthesis/04-pair.md). For (QP4) the running maximum increases at a record in the small window. All earlier times are bounded by that record, while later times up to the center are covered by the oscillation bound. On the event $F$, clip each $Z_i^K-z_i$ to $[-\eta,\eta]$ before expanding the bounded test. The clipping costs $O(h^\infty)$ in expectation and the linear terms still cancel conditional on exterior data. This removes the second moment requirement. Allow multiplication by bounded measurable tests of all the initial Brownian motions $R,D_i,V_i$, so the subsequent conditioning is explicit. The targets for $D_i-R$ indeed decrease, including on the parts where $p$ is constant.

## Recovery of the specified law

**All row counts, proved under joint identification on rational cuts.** Write $S_n$ for the normalized unit sheet in (BL1). The comparisons against the same $P$ show that along every eventually divisible sequence, $S_n$ converges to the same continuous sheet law. To recover all $n$, choose $d_n=k(n)!\to\infty$ with $d_n=o(n^{1/3})$ and bracket $n$ by consecutive multiples $m_-,m_+$ of $d_n$. Use common rows and the same raw endpoints $2n^{2/3}x,n+2n^{2/3}y$ for all three scores. Extra rows may be given zero length. The lower and upper normalized bounds on $S_n$ are therefore, for $m=m_-,m_+$,
$$
 (m/n)^{1/3}S_m\big((n/m)^{2/3}x,(n/m)^{2/3}y+(n-m)/(2m^{2/3})\big)
 +(m-n)/n^{1/3}.
$$
Both are tight on every compact and converge marginally to the same sheet. Every joint limit is diagonal by ordering and equality in law on countably many dense sites. Their supremum distance tends to zero in probability. This proves full compact sheet convergence, also in the horizontal scaling of the release by Brownian scaling. At rational duration $t$, (BL1) on exactly $nt$ rows thus gives the rescaled sheet law of the release. Rational approximation and continuity of $P$ extend the marginal and independence statements to real times.

**Simultaneous composition, proved for continuous $P$ with superadditivity and (C1).** For $|s|,|u|,|t|,|x|,|y|\le M$, $s<u<t$, and $z\in[j,j+1]$, superadditivity gives
$$
 P(s,x;u,z)\le P(-M-1,0;M+1,j)
 -P(-M-1,0;s,x)-P(u,z;M+1,j).
$$
The last two terms being subtracted have simultaneous compact lower bounds with exponential tails uniformly in $j$ by spatial translation and [Step 3](../../synthesis/01-identification.md). The first score has a penalty $j^2/(2M+2)$. Use thresholds a small fixed multiple of this penalty and sum in $j$. Apply the same argument in the opposite direction to the second part of the composition. The resulting uniform quadratic loss confines maximizing cuts on each compact set of ordered triples by comparison with the trial at zero. Continuity extends rational composition to all triples on one event of probability one. Uniqueness follows by composing independent consecutive slabs on rational cuts.

**Matrix convention, proved under the determinant calculation.** The release defines GUE by matrix density. After [the determinant argument](../../synthesis/04-gue.md) insert the spectral Jacobian calculation from [A, Step 1](../a/proposal.md). With eigenvalues $u_i$ of the matrix before division by $\sqrt m$, the differential in the eigenbasis is $d\operatorname{diag}(u)+[U^*dU,\operatorname{diag}(u)]$. Each complex off-diagonal coordinate gives $(u_i-u_j)^2$, the angular factor is independent of the eigenvalues, and the discriminant vanishes on a null set. This gives exactly the joint density used in that argument and $m^{2/3}(\lambda_{\max}(H_m)-2)$ after scaling.
