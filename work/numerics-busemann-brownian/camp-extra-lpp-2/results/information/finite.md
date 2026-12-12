# A shorter observation window for the projective criterion

Use the uniform last-passage model, direction and scopes of [the information estimate, Theorem 4](proof.md). Thus we use [01](../../main/results/01-moments/proof.md), [(DC12)](../../main/notes/corner/REPORT.md) and [07, (O9)](../../main/results/07-variation/proof.md) at the recorded R31 scope. Write $Z_i=I_{i-1}$ for the forward order or $Z_i=I_{-i}$ for the reverse order, choosing one order throughout. Write
$$
 U_n=\sum_{i=1}^n (Z_i-\mu),\qquad
 \mathcal P_m=\sigma(Z_i:1-m\le i\le0),\qquad
 \mathcal P=\sigma(Z_i:i\le0),
$$
where $\mu=\mathbb E Z_0$. Use $b_n(m)=\|\mathbb E[U_n\mid\mathcal P_m]\|_2$ and $b_n=\|\mathbb E[U_n\mid\mathcal P]\|_2$. The latter is the full natural predictor in [(J1)](../../main/notes/projective/REPORT.md). All observations are stationary Busemann increments.

**Theorem 1.** Author proof conditional on the stated finite observation bound. Let $m(n)$ be positive integers with $m(n)\ge n^4$. Assume that for a fixed $0\le a<1/2$ and $K<\infty$,
$$
 b_n(m(n))\le K n^a\qquad(n=1,2,4,\ldots).
 \tag{FW1}
$$
Then for every $2<p<4(1-a)$, with $\kappa=1/2-1/p$ and $\lambda=\log(\sqrt{p-1})/\log4$, the dyadic estimates are
$$
 \begin{aligned}
 \|U_n\|_p&\le C_p\sqrt n\,\log^\lambda(2n),\\
 b_n&\le K n^a+
 C_p \sqrt n\,\log^\lambda(2n)
      \big(n m(n)^{-1/4}\log^2(2m(n))\big)^\kappa .
 \end{aligned}
 \tag{FW2}
$$
In particular the following conclusions hold.

1. For any $q>4$ and $m(n)=\lceil n^q\rceil$, the existence of some $a<1/2$ in (FW1) is equivalent to a power bound with some exponent strictly below $1/2$ on the full dyadic predictor. Either implies projective summability.
2. For $a\le1/3$ it suffices for full summability in (FW1) to take $m(n)=\lceil n^4\log^{48}(2n)\rceil\vee n^4$. Under either this choice or that of part 1, (FW1) with $a<1/3$ implies the positive Brownian functional limit using [04, (P2)](../../main/results/04-spread/proof.md). For $a=1/3$ use [the endpoint result, (CP1)](../endpoint/proof.md) in addition.

We use only finite histories to estimate higher moments. At the smallest block size whose available history covers the entire sample, the estimate for its moment is invoked recursively. Each iteration divides the logarithm of the sample length by approximately four.

## Proof

**Step 1. A moment inequality, proved.** For $p>2$ and an $L^p$ martingale difference list $D_1,\ldots,D_s$,
$$
 \left\|\sum_{i=1}^s D_i\right\|_p^2\le (p-1)\sum_{i=1}^s\|D_i\|_p^2.
 \tag{FW3}
$$
For a partial sum $X$ and the next difference $Y$, let $f(t)=(\epsilon+\mathbb E|X+tY|^p)^{2/p}$ with $\epsilon>0$. Its first derivative at zero vanishes by conditioning. In its second derivative the term from the outer second derivative is nonpositive, and Hölder gives
$$
 f''(t)\le 2(p-1)(\epsilon+\mathbb E|X+tY|^p)^{2/p-1}\mathbb E[|X+tY|^{p-2}Y^2]\le 2(p-1)\|Y\|_p^2.
$$
Differentiation is justified by the $p$th moments on compact $t$-intervals. Integrate from zero to one, let $\epsilon\downarrow0$ and iterate.

For each dyadic block of length $r$, a prediction $B$ of its centered sum from an immediately preceding history of length at most $m(r)$ satisfies
$$
 \|B\|_p\le C_p r^{1-2(1-a)/p}=C_p r^{1/2-\eta}\quad\text{for some }\eta>0.
 \tag{FW4}
$$
Indeed $\|B\|_2\le K r^a$ by the tower property. The uncentered sum is at most $C_0 r$ except on an event of probability at most $C_D r^{-D}$ for every $D>0$ by [the corner comparison, Lemma 2(a)](../corner.md). This applies also to the reversed order by translation. For the part of $B$ clipped to $[-C_1r,C_1r]$, $C_1=C_0+\mu$, bound its $p$th moment by $(C_1r)^{p-2}\|B\|_2^2$. The excess has bounded $p$th moment by conditional Jensen applied to $(|x|-C_1r)_+^p$, the $2p$th norm $O_p(r)$ from 01 and Cauchy–Schwarz with $D>2p$. This proves (FW4).

**Step 2. Finite observation recursion, proved.** Write $n=2^k$ and $r_0=2^{\lceil k/4\rceil}$. Let $\mathcal G_i=\sigma(Z_1,\ldots,Z_i)$ with $\mathcal G_0$ trivial. At dyadic length $r$ dividing $n$, let $X_{l,r}$ be the centered sum from $lr+1$ to $(l+1)r$, and put $B_{l,r}=\mathbb E[X_{l,r}\mid\mathcal G_{lr}]$. For $r\ge r_0$ we have $m(r)\ge r^4\ge n$, so (FW4) applies to all these block predictions.

The differences $X_{l,r_0}-B_{l,r_0}$ are martingale differences at consecutive block ends. For each $r_0\le r<n$ the terms
$$
 B_{2l,r}+B_{2l+1,r}-B_{l,2r},\qquad 0\le l<n/(2r),
$$
are martingale differences at the consecutive ends of the blocks of length $2r$, by conditioning on their starts. The sum of all differences over all these lists is $U_n$, since $B_{0,n}=0$. Put $D_k=2^{-k/2}\|U_{2^k}\|_p$. Apply (FW3) within each list and the triangle inequality between lists. For the first list use $\|X_{l,r_0}-B_{l,r_0}\|_p\le \|U_{r_0}\|_p+C_p r_0^{1/2-\eta}$. This gives
$$
 D_k\le \sqrt{p-1}\,D_{\lceil k/4\rceil}
       +C_p \sum_{r_0\le r\le n,\ r\ \mathrm{dyadic}} r^{-\eta}
 \le \sqrt{p-1}\,D_{\lceil k/4\rceil}+C'_p.
$$
For $k\ge2$ iteration reaches $1$ after $\lceil\log_4 k\rceil$ steps. Summing the geometric recurrence proves the first estimate of (FW2), including $k=0,1$ by 01.

**Step 3. Information and moments, proved.** For the laws $\nu,\nu'$ of the target block conditional on $\mathcal P,\mathcal P_m$ respectively, let $\Delta$ be their total variation distance with the supremum-over-events convention. By (EN9) and the Bernoulli argument following (EN10),
$$
 \mathbb E\Delta^2\le C n m^{-1/4}\log^2(2m)=:L.
$$
Write $W$ for the difference of the two conditional means. Its second moment is at most $4\|U_n\|_p^2$. When $0<L<1$, truncate $U_n$ at absolute value $u=L^{-1/p}\|U_n\|_p$ (the zero-norm case is immediate). The clipped part costs at most $2u\sqrt L$ in $L^2$ by total variation. For the remainder use twice $\|U_n\mathbf1_{\{|U_n|>u\}}\|_2\le 2u^{1-p/2}\|U_n\|_p^{p/2}$. Thus $\|W\|_2\le 4\|U_n\|_p L^\kappa$ in all cases. Apply Step 2 and (FW1) to obtain the second estimate of (FW2).

**Step 4. Conclusions, proved under (FW1).** For $m(n)=\lceil n^q\rceil$ and $q>4$, the second term in (FW2) has power $1/2-\kappa(q/4-1)$ times a power of a logarithm. A slightly larger exponent below $1/2$ absorbs that logarithm. The converse follows from contraction of the conditional expectation. When $a\le1/3$ take $p=21/8<8/3$, so $\kappa=5/42$ and $\lambda<1/4$. The logarithmic window in part 2 has $L=O(\log^{-10}(2n))$. Here $10\kappa-\lambda>1$ since $\lambda=\log(13/8)/\log16<4/21$ (equivalently $(13/8)^{21}<16^4$). Thus $\sum_{n\ \mathrm{dyadic}} b_n/\sqrt n<\infty$ in either part. By [the implication note](../implication.md) this proves full projective summability and the Brownian functional limit with nonnegative variance coefficient.

The covariance comparison (J2) involves only two consecutive blocks of length $n$. Since $m(n)\ge n$, its right side is bounded by $b_n(m(n))/\sqrt n$ at dyadic $n$. If the limiting variance were zero, backward summation would give $\|U_n\|_2\le C n^a$ for dyadic $n$. For $0<a\le1/3$ this extends to every integer $n$ by binary decomposition. For $a=0$ it gives $O(\log(2n))$ at every integer. These bounds contradict (P2) for $a<1/3$, using any $2a<\beta<2/3$, and (CP1) at the endpoint. $\square$

**Unresolved.** No estimate (FW1) with $a<1/2$ is established here. In part 2 the positive limit is deduced directly from the finite predictors and full summability. The resulting full predictors need not have the same power bound by this proof.
