# A deterministic antidiagonal above the whole observed past

Use the uniform model, $t$, $B$ and $\bar B$ of [the characteristic estimate](characteristic.md). Write $v_i(r)=(i,r-i)$, $X_i=\bar B((i,0),(i+1,0))$ and
$$
 D_i^r=\bar B(v_i(r),v_{i+1}(r)),\qquad D_i=D_i^0,\qquad
 \mathcal L=\sigma(X_i:i<0),\qquad \mathcal D_b=\sigma(D_i:i<b).
$$
The $D_i$ are centered slopes along a fixed antidiagonal. These variables have all finite moments and are stationary along each line by [01, Theorem 1 and Corollary 2](../../main/results/01-moments/proof.md) at their recorded scopes. Both $X$ and $D$ are ergodic under their respective shifts as factors of independent weights. For $Z=X,D$ write $t^Z_n=\|\sum_{i=0}^{n-1}Z_i\|_2$ and $b^Z_n=\|\mathbb E[\sum_{i=0}^{n-1}Z_i\mid\sigma(Z_i:i<0)]\|_2$. This note concerns **forward** prediction.

## 1. Separating the two parts

**Theorem 1.** Author derivation using 01 and [the corner note, Theorem 3, (DC12)](../../main/notes/corner/REPORT.md). For $k\geq1$ put
$$
 Y_k=\sum_{i=k}^{2k-1}X_i,\qquad d_k=\|\mathbb E[Y_k\mid\mathcal L]\|_2,\qquad
 b=\lfloor 2tk+(1-t)k/3\rfloor,\quad a=\lfloor2tk+2(1-t)k/3\rfloor,\quad z=\lfloor(1+t)k\rfloor .
$$
Let $\rho_k$ be the maximal correlation between $\mathcal D_b$ and $\sigma(D_i:a\leq i<2k)$, namely the operator norm of conditional expectation onto the former on centered $L^2$ of the latter. For every $A>0$,
$$
 d_k\leq \rho_k t^X_k+C_A k^{-A}. \tag{DG1}
$$
There is also the estimate
$$
 d_k\leq
 \left\|\mathbb E\left[\sum_{i=z}^{2k-1}D_i\ \middle|\ \mathcal D_b\right]\right\|_2
 +\|\bar B(0,v_{\lfloor tk\rfloor}(k))\|_2+C_A k^{-A}. \tag{DG2}
$$
In particular $\sum_{k=1,2,4,\ldots}\rho_k<\infty$ gives Maxwell–Woodroofe summability for the horizontal forward predictor and the positive Brownian functional limit. The bound $\rho_k=O(k^{-\alpha})$ for $\alpha>1/6$ gives (J1) for $\max(0,1/2-\alpha)<a'<1/3$. These implications use [the relative criterion](REPORT.md) with its stated inputs, applied to the forward ordering.

**Proof.** Work at the deterministic terminal level $T=2k$. For any lower start $x$ and any reference $v_j(T)$, domination and recovery show that $\bar B(x,v_j(T))$ is the maximum over paths $\pi$ from $x$ ending at some $v_i(T)$ of
$$
 R(\pi)+\bar B(v_i(T),v_j(T)),
$$
where $R(\pi)$ is the sum of weights omitting the terminal vertex, less the dot product of the mean vector with the path displacement. The entire terminal profile $D^T$ depends only on weights at levels at least $T$ and is independent of all fresh weights below this level.

Write $s(x)=x_1-t(x_1+x_2)$. For every start $(i,0)$ with $i\leq0$ restrict the maximum to paths with $s(x)\leq b-tT$ throughout, using reference $v_b(T)$. Call the result $L_i$. The paths exist by taking vertical steps for all large $k$. Also restrict the maximum for the start $(k,0)$ to $s(x)\geq a-tT$, using reference $v_{2k}(T)$. This gives a variable $Y'$ with candidates including the all-horizontal path. For bounded $k$ one may always use the trivial estimates by increasing constants.

With probability at least $1-C_A k^{-A}$ for each $A$ all the differences $L_i-L_{i+1}$ for $i<0$ equal $X_i$, and $Y'=Y_k$. Indeed the recovering path from zero stays on its side of the cut, and that from $(k,0)$ on the other side, except for the stated error by (DC12). To see this quantitatively, a violation requires a change of at least $(1-t)k/4$ in $s$ from its initial value, hence at least $(1-t)k/4$ steps and a horizontal fraction differing from $t$ by at least $(1-t)/8$ on some prefix of length at most $2k$. Apply (DC12) and a union bound over these lengths at both starts. For all the earlier starts together, at level zero their paths have first coordinate at most zero. Thereafter they remain weakly to the left of the path from zero by planarity and unique continuation upon meeting. At negative levels their second coordinate is nonnegative so $s\leq0$. This proves the simultaneous assertion without a sum over the infinite past.

Put $\mathcal L'=\sigma(L_i-L_{i+1}:i<0)$. The observation replacement from Step 3 of [the relative criterion](REPORT.md) gives
$$
 \big|d_k-\|\mathbb E[Y_k\mid\mathcal L']\|_2\big|\leq C_A k^{-A}.
$$
Here $\|Y_k\|_4\leq C k$, and the countable observation vector is in a standard Borel space. Also $\|Y'-Y_k\|_2\leq C_A k^{-A}$ by Hölder, since $\|Y'\|_4\leq C k$ by the deterministic bound on the fresh scores and the sum of the absolute terminal increments over at most $2k$ sites.

The observations use terminal coordinates strictly below $b$ and independent fresh weights on their side. The variable $Y'$ uses coordinates $[a,2k)$ and independent fresh weights on the disjoint side. Integrate the fresh weights for $Y'$ first and enlarge $\mathcal L'$ to the sigma field of its entire terminal past and its own fresh weights. The latter fresh weights give no information on the upper profile. The centered part is therefore bounded by $\rho_k$ times its norm, and the mean of $Y'$ is $O_A(k^{-A})$. This proves (DG1). Alternatively the exact decomposition
$$
 Y_k=\bar B((k,0),v_z(T))+\sum_{i=z}^{2k-1}D_i^T
$$
and enlargement of $\mathcal L'$ in the second term alone give (DG2). Finally $t^X_k\geq1/\sqrt{12}$ by the independent weight at the start. Thus the summable error in (DG1) stays summable upon division by $t^X_k$. This verifies the stated relative implications. $\square$

## 2. Linear prediction of the static slopes

**Theorem 2.** Author derivation using the inputs of Theorem 1 and the first-moment calculation [in the uniform path note, Lemma 2](../../results/paths/proof.md). Suppose
$$
 \sum_{n\geq1} n^{-3/2} b^D_n<\infty . \tag{DG3}
$$
Then the same holds for $b^X_n$. The two limits of normalized variance exist and satisfy
$$
 \lim_n (t^X_n)^2/n=(1-t)\lim_n(t^D_n)^2/n. \tag{DG4}
$$
Thus a positive limiting variance in (DG3) suffices for the positive horizontal Brownian functional limit. If $b^D_n\leq C n^a$ for all dyadic $n$ with $0\leq a<1/2$, then
$$
 b^X_n\leq C' \big(n^a+n^{1/3}\log^6(2n)\big)\quad(n\geq1). \tag{DG5}
$$
For $a<1/3$ the limiting variance in (DG4) is strictly positive by [04, (P2)](../../main/results/04-spread/proof.md) and Proposition 3 below. In general summability alone does not establish positivity in this proof.

**Proof.** Subadditivity of $b^D$ and $(n-1)b^D_n\leq 2\sum_{r<n}b^D_r$ imply $\sum_{n=1,2,4,\ldots} b^D_n/\sqrt n<\infty$ by interchanging the sums. The adjacent-block variance comparison
$$
 |t^D_{2n}/\sqrt{2n}-t^D_n/\sqrt n|\leq b^D_n/\sqrt n
$$
follows by conditioning the covariance on the past at the division of the two blocks. Summing over dyadic lengths and using binary expansion gives $t^D_n\leq C\sqrt n$ for all $n$.

We claim under just this variance upper bound that
$$
 \|\bar B(0,v_{\lfloor tn\rfloor}(n))\|_2
 \leq C n^{1/3}\log^6(2n). \tag{DG6}
$$
Use the notation of [the uniform path note, Lemma 2](../../results/paths/proof.md) at level $n$. Write $H$ for this characteristic centered height, $U$ for the free maximum of the centered scores to the level, $J$ for a maximizing endpoint index using only the fresh weights and $K$ for the recovering endpoint index. The hypothesis (UR2) in the proof of that lemma enters only to provide (UR5). Here (UR5) holds directly from $t^D_n\leq C\sqrt n$ by the dyadic maximum argument in (CH3) of [the characteristic estimate](characteristic.md), even with one logarithm. The remaining proof of (UR4), with that maximal estimate, gives
$$
 \mathbb E|U|+\mathbb E|H|\leq C n^{1/3}\log^6(2n),\qquad
 \mathbb E|J-tn|\leq C n^{2/3}\log^4(2n).
$$
By the log-concave distribution calculation of (CH7), $\|U^-\|_2\leq C\mathbb E|U|$. By domination $H$ is bounded below by $U$ plus the centered terminal cocycle from the free endpoint to $v_{\lfloor tn\rfloor}(n)$. Its squared norm is at most $C(1+\mathbb E|J-tn|)$ by independence. Therefore $\|H^-\|_2\leq C n^{1/3}\log^6(2n)$. For an initial upper bound, $H^+$ is bounded by $U^+$ plus the terminal centered maximum on the level, of norm $O(\sqrt n\log(2n))$. Also $\mathbb E U\leq0$ by the concatenation argument of the cited Lemma 2, and revealing the $n$ independent levels of fresh weights one by one gives $\operatorname{Var} U\leq n$, since changing an entire level changes each path score by at most one. Thus $\|U^+\|_2\leq\sqrt n$. Use [Lemma 2 of the characteristic estimate](characteristic.md) along the stationary sequence from $z_j=v_{\lfloor tj+U_0\rfloor}(j)$ with independent uniform intercept $U_0$ as in its Step 3. Changing the endpoint by one site costs a bounded norm. The lemma with $\delta=1/3$, $a=12$, $b=2$ proves (DG6).

The first term in (DG2) is at most $b^D_{2k-z}$ by the tower property, since $b\leq z$. For $k$ dyadic, $2k-z=\lceil(1-t)k\rceil$ is comparable to $k$. The dyadic sum of $b^D_{2k-z}/\sqrt k$ is finite by the same inequality $(n-1)b^D_n\leq 2\sum_{r<n}b^D_r$ and geometric summation. By (DG6), $\sum_k d_k/\sqrt k<\infty$ over dyadic lengths. Summing $b^X_{2k}\leq b^X_k+d_k$ gives dyadic and then full summability. Under the dyadic power assumption, binary expansion bounds $b^D_n$ by $C n^a$ if $a>0$, and by $C\log(2n)$ otherwise. The same argument and (DG6) give (DG5).

Both limiting variances exist by the projective theorem in [the projective note, Proposition 1](../../main/notes/projective/REPORT.md), using only its summability step via [Peligrad and Utev, Theorem 1.1](https://arxiv.org/pdf/math/0406606v2). The sequences are ergodic as observed above. The exact decomposition at the end of Theorem 1 and (DG6) give $|t^X_k-t^D_{\lceil(1-t)k\rceil}|\leq C k^{1/3}\log^6(2k)$, proving (DG4). $\square$

**Proposition 3.** Under 01 and the slope geometry in the proof of (UR4), a bound $t^D_n\leq C n^a$ for all $n$ with $0\leq a<1/3$ is impossible by (P2). Thus under the power hypothesis of Theorem 2 with $a<1/3$, the limit of $(t^D_n)^2/n$ is positive.

**Proof.** We first record the refinement of the argument for (DG6) under this stronger standard deviation assumption. For some $\gamma$ with $a<\gamma<1/2$ one has
$$
 \left\|\max_{|j|\leq l}|\bar B(v_0(0),v_j(0))|\right\|_2\leq C l^\gamma .
$$
Indeed at dyadic interval length $r\leq2l$ the maximum of aligned absolute sums in a padded interval of size at most $2l$ has norm at most $C l^{1/2}r^{a-1/2}$ by summing second moments. The fourth moment bound by the triangle inequality also gives $C l^{1/4}r^{3/4}$. Summing the minimum of these two bounds over lengths yields a power strictly below $1/2$, by splitting at $r=l^{1/5}$. The shorter lengths contribute $O(l^{2/5})$ and the longer lengths contribute $O(l^{1/2-(1/2-a)/5})$. Apply on both sides of the anchor.

For clarity the changes to [the proof of (UR4)](../../results/paths/proof.md) are as follows. In its notation at level $n$ put $Z=\mathbb E|F(K)|$, $D_*=1+\mathbb E|U|+Z$ and $Y=1+\mathbb E(|K-tn|+|J-tn|)$. The tilted-maximum argument (UR6) gives $Y\leq C\sqrt{nD_*}$ unchanged. The dyadic annulus argument now gives
$$
 Z\leq C+C\sum_{l=1,2,4,\ldots}l^\gamma\min(1,\sqrt{Y/l})\leq C' Y^\gamma .
$$
In the quantile comparison (UR7), at tail probability $p$ and distance $d=\lceil32Y/p\rceil$ the mean difference between the two translated characteristic heights on an event of mass at most $p$ is bounded in absolute integral by $C\sqrt p\, d^a\leq C Y^\gamma$. This uses the two spatial sums of length $d$ at the bounding levels. The contribution from replacing either characteristic height by the ordinary free maximum is at most $2Z$ as in (UR4). Hence the quantile span $w(p)$ in that proof obeys $p(w(3p/4)-w(p))\leq C Y^\gamma$. Summing those inequalities down to the first geometric $p\leq n^{-4}/2$ and using $|U|\leq C n$ past the cutoff gives $D_*\leq C Y^\gamma\log(2n)$. The comparison of $|\mathbb E U|$ to $Z$ used there is unchanged. Therefore, with $\chi=\gamma/(2-\gamma)<1/3$,
$$
 D_*\leq C n^\chi\log^{2/(2-\gamma)}(2n).
$$
The negative-part argument of (DG6) now costs at most $C(D_*+Y^a)$ because $\mathbb E|J-\lfloor tn\rfloor|^{2a}\leq C Y^{2a}$ for $a>0$, and the terminal cost is bounded if $a=0$. Thus the characteristic norm is $O(n^{\chi'})$ for each $\chi<\chi'<1/3$ by (CH2), since the initial upper estimate is unchanged. The exact decomposition of $Y_k$ then gives $t^X_k=O(k^{\max(a,\chi')})$, contrary to (P2).

Finally if $b^D_n\leq Cn^a$ on dyadic $n$ and the variance limit in (DG4) were zero, backward dyadic telescoping of the adjacent comparison in Theorem 2 would give $t^D_n\leq Cn^a$ for dyadic $n$. Binary expansion gives $t^D_n\leq C' n^{a'}$ for every integer $n$ and every $a<a'<1/3$. This is impossible by the first assertion. $\square$

The spatial slope estimates in Theorems 1 and 2 remain hypotheses. In particular (DG5) gives the projective summability conclusion under a strict slope power without providing a strict horizontal power below $1/3$ via this comparison.
