# An unconditional information bound without a coalescence assumption

Use the model, direction, variables $I$, $Z$, $\mathcal P_m$, $\mathcal P$, $U_n$ and scope of [the smoothing estimate](smoothing.md), including [01](../../main/results/01-moments/proof.md). For comparing the natural histories use also [the fixed-cone estimate (DC12)](../../main/notes/corner/REPORT.md) at its stated author scope. There is no use of R31.

**Theorem 1.** For all $n,m,T\geq1$, any horizontal block $Y$ of length $n$ and either adjacent infinite ray $H$,
$$
 \begin{aligned}
 \mathsf I(Y;\mathcal R_T\mid H)&\leq C n T^{-1/3}\log(2T),\\
 \mathsf I((Z_1,\ldots,Z_n);\mathcal P\mid\mathcal P_m)
 &\leq C n m^{-1/3}\log(2m).
 \end{aligned} \tag{EU1}
$$
Consequently, for each $s>3$ and a constant $C_s$,
$$
 \|\mathbb E[U_n\mid\mathcal P]-\mathbb E[U_n\mid\mathcal P_m]\|_2
 \leq C_s n^{3/2}m^{-1/6}\log^{s+1/2}(2m).
 \tag{EU2}
$$
If $v(l)\leq C_0 l$ for all $l$, the exponents $-1/3$ and $-1/6$ improve to $-1/2$ and $-1/4$, respectively, and each original logarithm to power one in (EU1) is replaced by the fourth power. In (EU2) the logarithm then has power $s+2$.

**Corollary 2.** In either orientation, projective summability for the full natural history is equivalent to
$$
 \sum_{n\geq1} n^{-3/2}\|\mathbb E[U_n\mid\mathcal P_{\lceil n^q\rceil}]\|_2<\infty
 \qquad\text{for any fixed }q>4 .
 \tag{EU3}
$$
It also suffices that the corresponding dyadic series $\sum_{k\geq0}2^{-k/2}\|\mathbb E[U_{2^k}\mid\mathcal P_{\lceil 2^{kq}\rceil}]\|_2$ be finite. For any fixed $0\leq a<1/3$, the dyadic estimate (J1) at exponent $a$ is equivalent to its finite history version at $\lceil n^q\rceil$ if $q>6-4a$.

## Proof of Theorem 1

**Step 1. Coarse terminal heights.** In Step 1 of [the smoothing estimate](smoothing.md) take $R=T^{1/3}$ and $L=2^{\lfloor\log_2 R\rfloor}$. No additional variance hypothesis is needed. Indeed for any length $l$ the maximum of centered profile deviations from the left endpoint has second norm at most $Cl$ by the triangle inequality and the finite second moment in 01. Thus the expected count of bisections per length $l$ in a block of size $L$ is bounded by $C(L/l)l^2/R^2\leq Cl/L$. The sum over dyadic lengths is bounded uniformly. The magnitude of the integer offset at the block start has first moment at most $C(1+L)$ when measured from the preceding start. The maximum integer offset $V$ within a block also has expectation at most $C(1+L)$. The entropy calculation there, with $\mathbb E D\leq C$ for the number of pieces, gives
$$
 \sup_i|F_i-\widehat F_i|\leq2R,\qquad
 \mathrm H(G)\leq C(1+N/T^{1/3})\log(2T).
$$
All statements concern the same terminal interval and centered profile as in that proof.

**Step 2. Perturbation.** Steps 2–5 of the smoothing estimate are unchanged with this $R$ and $s=C_1R/T$. In particular the transport cost per retained vertex is at most $C T^{-4/3}$ and the bound in (ES9) holds with this $R$, since $2R/s=2T/C_1$ is unchanged. The rounding term using $\delta=1/T$ remains $O(n/T)$. Thus for any event $E$ and region as in (ES2),
$$
 \mathsf I_*(Y;\mathcal R_T)
 \leq C\left[(1+N/T^{1/3})\log(2T)+M T^{-4/3}+n/T\right].
 \tag{EU4}
$$
Taking the same limit in Step 5 there proves the first line of (EU1). Under the optional linear variance hypothesis just take (ES1) and (ES2). In what follows write $(c,b)=(1/3,1)$ or $(1/2,4)$ in the two cases.

**Step 3. Across a cut.** Let $H=\sigma(I_i:i\geq0)$ and $A_m=(I_{-m},\ldots,I_{-1})$. We claim
$$
 e(m):=\mathsf I(A_m;H)\leq C m^{1-c}\log^b(2m).
 \tag{EU5}
$$
Use the proof of Theorem 2 of [the smoothing estimate](smoothing.md) with the reversed orientation, now at $d=1$, $\alpha=c$ and $r_0=2^{\lceil(1-c)(\log_2 m)/2\rceil}$. For each separation of gap $r$ and each finite strip in that construction take $T=r$. At this depth the failure probability for each endpoint requirement is $O_B(r^{-B})$ for every fixed $B>0$ by (DC12). To verify this use a translated start at zero. At a vertex $(x,y)$ of the path with $y<r$ and $|x-\rho y|\geq r/2$ the level $l=x+y$ is at least $r/2$ since $0<\rho\leq1$. If $l\leq 2r/(1-t_*)$, then
$$
 |x/l-t_*|=(1-t_*)|x-\rho y|/l\geq (1-t_*)^2/4.
$$
At larger levels $x/l=1-y/l$ gives deviation at least $(1-t_*)/2$. Use (DC12) with a smaller fixed aperture and sum over $l\geq r/2$. Thus all the $O(\log^2(2m))$ simultaneous requirements hold on an event $E$ with $p=\mathbb P(E^c)\leq C_B m^{-B}$ for every fixed $B$.

For each far half of length $k$ the region in that proof has $N\leq C k$ and $M\leq C k^2$, so (EU4) or (ES2) gives the information bound $C k^{1-c}\log^b(2k)$ conditional on $E$. The contribution of a nonfinal group of length $r$ is at most $C r^{1-c}\log^b(2r)$ by Step 2, the indicator transfer (EV5) and the separated information bound (EV7) of [the conditioned argument](conditioned.md). The final groups and last unsplit block cost $C r_0\log(2m)$ each by (EV6). Summing exactly as in (EV9) gives
$$
 \mathsf I_*(A_m;H)\leq C m^{1-c}\log^b(2m)
$$
for dyadic $m$. To remove conditioning, $A_m$ given $H$ has density at most one, because $H$ omits the fresh bottom weights on the block and the triangular inversion still applies. As in Step 5 of the smoothing estimate, $p\mathsf I(A_m;H\mid E^c)\leq C m p\log(e/p)$, interpreted as zero at $p=0$. Adjoin $\mathbf1_E$ at a further cost at most $\log2$. This proves (EU5) on dyadic lengths and hence on all lengths by monotonicity.

**Step 4. Conditioning and clipping.** The common entropy rate $h_*$ of the process in either order is finite and nonnegative by Step 5 of the smoothing estimate. The equality
$$
 e(m)=h(Z_1,\ldots,Z_m)-m h_*
$$
holds by the chain rule. Thus the decreasing nonnegative sequence $u_j=h(Z_1\mid\mathcal P_j)-h_*$, with trivial $\mathcal P_0$, satisfies $\sum_{j=0}^{m-1}u_j=e(m)$. Consequently
$$
 \mathsf I((Z_1,\ldots,Z_n);\mathcal P\mid\mathcal P_m)
 =\sum_{j=m}^{m+n-1}u_j\leq n e(m)/m.
$$
This proves (EU1). For (EU2) let $D=C_s\log^s(2m)$ with $C_s$ large enough that, by (M1) of 01, the second norm of $(I_0-D)^+$ is at most $C m^{-1}$. Clip all $Z_i$ at $D$ before centering. The discrepancy of the two conditional means of the clipped sum is at most $nD$ times the total variation distance of the two conditional laws. Its squared expectation is bounded by $n^2D^2/2$ times the information in (EU1), by the Bernoulli relative entropy inequality. The two excesses cost $C n/m$ in second norm by conditional contraction. This proves (EU2) with the asserted variants. $\square$

## Proof of Corollary 2

A dyadically summable sequence of the normalized finite predictors at histories at least as long as the blocks gives $v(n)\leq C n$. Indeed at dyadic lengths, $w_n=\sqrt{v(n)/n}$ satisfies $|w_{2n}-w_n|\leq \|\mathbb E[U_n\mid\mathcal P_{\lceil n^q\rceil}]\|_2/\sqrt n$ by conditioning on the first of two consecutive blocks, as in (J2) of [the implication note](../../results/implication.md). Sum these inequalities and then use binary decomposition for arbitrary lengths.

If (EU3) holds in the all-length form, first derive dyadic summability with a constant-factor shorter history. Write $b_n(m)=\|\mathbb E[U_n\mid\mathcal P_m]\|_2$. For dyadic $n$ sufficiently large and $n/3\leq l\leq2n/3$, take $m=\lfloor(n/4)^q\rfloor$. Both $\lceil l^q\rceil$ and $\lceil(n-l)^q\rceil$ are at least $m+n$. Splitting the sum at $l$ and enlarging the second conditioning list to contain all preceding observations since the beginning of $\mathcal P_m$ gives
$$
 b_n(m)\leq b_l(\lceil l^q\rceil)+b_{n-l}(\lceil(n-l)^q\rceil).
$$
Average over these $l$, divide by $\sqrt n$ and sum over dyadic $n$. Each positive length belongs to at most two of the middle ranges, so the sum is finite by (EU3). The preceding variance comparison applies for these shortened histories also.

Now apply the linear variance version of (EU2) at the dyadic lengths with whichever of the two histories just proved summable. Dividing the information error by $\sqrt n$ gives $O(n^{1-q/4}\log^{s+2}(2n))$, summable on dyadic lengths since $q>4$. Thus the full normalized dyadic predictors are summable. Binary decomposition using subadditivity of the full predictors gives full projective summability as in [the implication note](../../results/implication.md). The converse to (EU3) follows by conditional contraction.

For a dyadic finite power bound at $a<1/3$, the same variance comparison applies directly. The error in (EU2) at $m=\lceil n^q\rceil$ now has order $O(n^{3/2-q/4}\log^{s+2}(2n))=O(n^a)$ since $q>6-4a$. This gives (J1) at the stated exponent. Its converse again follows from conditional contraction. $\square$
