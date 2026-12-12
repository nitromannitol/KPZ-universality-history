# Total variation for separated blocks of increments

Use the independent uniform model, compact interval of means and exponent $0<\beta<1$ from [(MV60)](separation.md). Here we use [the common label coupling of the idle report, Proposition 3](../idle/stabilization.md). Use **strictly supported means** in the assertions, meaning that the supporting plane of horizontal coefficient $p$ has only one contact ratio $\rho$. These include the label of $t_*$. Put
$$
 X_i^p=\widetilde B^p((i,0),(i+1,0)).
$$
Each row process at a single fixed label has the same law as the original horizontal Busemann increments. In this coupling $X_i^a-X_i^b$ is a nonnegative integer whenever $a>b$. The real vertex weights differ between labels, so the mixed estimates below do not assert the same results at two labels in common real weights.

Write $\|\nu\|_{\rm TV}=\sup_{|h|\le1}|\int h\,d\nu|$ for a finite signed measure on a Euclidean space or countable product of such spaces, with measurable test functions. For random variables $X,Y$ write
$$
 T(X,Y)=\mathcal L(X,Y)-\mathcal L(X)\otimes\mathcal L(Y).
$$

**Theorem 31. Author proof pending check.** Let $p\ge q$ be strictly supported and $D,k\ge1$ integers. Put $t=(p-q)D^{1-\beta}$, and let $\mathcal A$ be a countable set of strictly supported means at least $p$ in the compact interval, including $p$. Then for any $N>0$,
$$
 \sum_{i=D}^{2D}\|T(X_0^p,X_i^q)\|_{\rm TV}
 \le C_N D^{2\beta-1}(1+t)^{-N},
 \tag{MV73}
$$
and
$$
 \left\| T\big((X_i^a)_{a\in\mathcal A,\ i<0},
               (X_i^q)_{D\le i<D+k}\big)\right\|_{\rm TV}
 \le C_N\min(1,k D^{\beta-1})(1+t)^{-N}.
 \tag{MV74}
$$
The reflected version of (MV74), with a left block and a right half-row, holds with the same order of the means. At $p=q$ both bounds apply to the original single-label law. For example at an interior label of an interval with a uniform linear upper variance bound the total variation of a length $k$ block against a distant half-row is at most $C k/\sqrt D$. No linear upper variance hypothesis is needed for (MV73)–(MV74) with the exponent from [(TU21)](../../results/19-tilts/proof.md).

## Proof

**Step 1. Separation in the common label field.** The proof of [Theorem 29](separation.md) works for the present label variables. For each fixed mean the real weights are independent uniforms and their joint law with the increments gives the ordinary recovering paths. For the two extreme paths in each deterministic slab, (MV63)–(MV64) used only their individual marginal laws and a union bound. In particular the midpoint used there can be an arbitrary horizontal mean and its ordinary geodesic is taken in the real field of the path being estimated. It need not be a label in the current coupling. For the ordering of paths started farther out, the decision at every vertex is monotone by the opposite ordering of the two real outgoing increments in [the idle proposition](../idle/stabilization.md) and uniqueness of the minimizing edge. Thus the deterministic curve works here as well.

Apply the two independent replacements now to the underlying i.i.d. labels $U$. If no replaced vertex lies on an original or changed real path, its calibrated integer score from that start to a common later level is unchanged. Indeed each real recovering path maximizes the integer score with the integer upper boundary, two finite replacements preserve the boundary beyond them, and comparison in both directions gives equality. This argument applies to any finite set of replacements. The real values have the additional endpoint labels, which also did not change. This is the variational argument of [the idle report, Proposition 8, Step 1](../idle/mixed.md). The limiting argument of (MV62) gives independent copies of the two families in the label coupling with the same rapid error bound.

**Step 2. Two finite lists of coordinates.** Let $L,R$ be index intervals of at most $K D$ integers separated by distance at least $D$, with $L$ on the left. We claim
$$
 \sum_{i\in L,\ j\in R}\|T(X_i^p,X_j^q)\|_{\rm TV}
 \le C_{N,K} D^{2\beta}(1+t)^{-N}.
 \tag{MV75}
$$
Use the two expansions of [Theorem 30, Step 2](variation.md) in the mean. Where a label is not strictly supported choose nearby strictly supported labels. To specify the grid, choose $\delta$ as there and $s=D^{\beta-1}$. For $s<\delta/4$, take points at distances in $[2^i s,(5/4)2^i s]$ for $i\ge0$ with $2^i s\le\delta$, in increasing distance, above $p$ on the left and below $q$ on the right. The final separation on either side is at least $\delta/2$. Such choices exist since only countably many horizontal coefficients can have more than one contact ratio, by concavity and disjoint interiors of the resulting intervals. For $s\ge\delta/4$ the estimates follow by trivial bounds after increasing constants.

For a test $h_{ij}$ with absolute value at most one, telescope its expectation against $T$ in both labels. On one rectangle with left endpoints $a<a'$ and right endpoints $b<b'$, compare the original mixed difference of $h_{ij}(X_i^a,X_j^b)$ to that of the independent copies given by Step 1 for all four labels at once. The absolute value of the original mixed difference is at most
$$
 4\mathbf1_{\{X_i^{a'}\ne X_i^a\}}
  \mathbf1_{\{X_j^{b'}\ne X_j^b\}}
 \le 4(X_i^{a'}-X_i^a)(X_j^{b'}-X_j^b).
$$
The same estimate holds in the copies. Sum over pairs, using the common disagreement event. The fourth norms of the two sums of increments are bounded as in (MV71) by the individual one-label laws and monotonicity. Conditional independence of changes is not used. We obtain (MV72), up to constants. When only one coordinate is differenced, pay a factor $K D$ on the other side. The same argument covers the final term without any differences. If $a=b'$ the bound without any coupling accuracy suffices. Summing as in Theorem 30 proves (MV75), since it is uniform in all the tests and they may be chosen separately for each pair. Translation averaging over pairs at a lag as there proves (MV73).

**Step 3. Averaging the location of the block.** The bound without the factor $k D^{\beta-1}$ follows directly from Step 1 or the trivial bound when $p=q$. Take $k\le D$ and $D\ge4$. For every $0\le x\le\lfloor D/2\rfloor$ translate both arguments of $T$ in (MV74) by $x$ in space. The resulting joint laws and products have unchanged values by stationarity. The left arguments are all contained in the half-row of indices $i<\lfloor D/2\rfloor+1$ and the right arguments in $[D,3D)$. Apply a common bounded test $h$ of absolute value at most one at each translate. Telescope in the right mean only, from $q$ down to the final grid point of Step 2. For an interval $b<b'$ of that expansion use Step 1 to couple all the translates at once in the two families of means $\mathcal A$ and $\{b,b'\}$, with spatial separation at least $D/4$. On the original variables the sum over translates of the absolute changes of the test is at most
$$
 2\sum_{x=0}^{\lfloor D/2\rfloor}\sum_{i=D+x}^{D+x+k-1}
  (X_i^{b'}-X_i^b)
 \le 2k\sum_{D\le i<3D}(X_i^{b'}-X_i^b).
$$
The same bound holds for the copies. Use the common disagreement event and (MV71) with second norms. After division by the number of translates, the cost is at most
$$
 C_M k D^{\beta-1}
 \big(1+(b'-b)D^{1-\beta}\big)
 \big(1+(p-b')D^{1-\beta}\big)^{-M}.
$$
If $p=b'$ take the disagreement event to be the whole space. The sum over the grid has the desired bound with $M>N+2$. The term at the final label costs $C_M(1+\delta D^{1-\beta})^{-M}$ directly by Step 1. Increasing $M$ absorbs it into the same bound. This proves (MV74), and interchanging sides uses the same averaging in the opposite direction.
