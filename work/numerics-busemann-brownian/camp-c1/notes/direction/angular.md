# A quantitative angular average

Use [the independent uniform model and (DO1)](predictors.md) with $\beta=1/2$. Let $\phi,\psi$ be real one-Lipschitz functions on $\mathbb R$ supported in $[0,1]$ and define
$$
 Z_n^\phi(p)=n^{-1/2}\sum_{i\in\mathbb Z} \phi(i/n) X_i(p),\qquad
 C_n(p,p')=\operatorname{Cov}\big(Z_n^\phi(p), Z_n^\psi(p')\big).
$$
As in [the direction report](REPORT.md), use a jointly measurable version, for example by point-to-point limsup along the unique contact direction at each mean.

**Theorem 31. Conditional on (DO1) with $\beta=1/2$, author proof pending check.** For $h\geq1$ and $n\geq1$,
$$
 \iint_{\substack{p,p'\in J_0\\|p-p'|\sqrt n\geq h}}
      |C_n(p,p')|\,dp\,dp'
 \leq C n^{-1/2} h^{-1/3}.
 \tag{DT1}
$$
In particular for any bounded measurable $g:J_0\to[-1,1]$,
$$
 \operatorname{Var}\left(\int_{J_0} g(p) Z_n^\phi(p)\,dp\right)
 \leq C n^{-1/2}.
 \tag{DT2}
$$
For $p_*\in J_0$ with a two-sided quadratic contact as [in (DL3)](balanced.md), we also have
$$
 \int_{\substack{p'\in J_0\\|p_*-p'|\sqrt n\geq h}}
      |C_n(p_*,p')|\,dp'
 \leq C_* n^{-1/2}h^{-1/3}
 \tag{DT3}
$$
where the constant may depend on that contact.

Mean separation $1/\sqrt n$ corresponds to changing the deterministic mean over a block by $\sqrt n$. In (DT1) the tail at larger distances is summable in dyadic ranges of the separation. Smooth spatial tests allow us to use the localized characteristic height covariances in [Theorem 28](spectral.md). The average over horizontal means supplies the exponent even when the widths at a fixed row vary considerably with the mean.

## Proof

**Step 1. Pair estimates, conditional on (DO1) with $\beta=1/2$.** Use $d,\Delta,W_T,v_T,T_0,H$ as in [the mixed estimate](mixed.md), with $H=1+d\sqrt n$. Uniformly for $p,p'\in J_0$, $|C_n(p,p')|\leq C$ by [(DQ3)](spectral.md). For $d\sqrt n\geq1$ we claim
$$
 |C_n(p,p')|\leq
 C\frac{w_{T_0}(p)}{n}\frac{w_{T_0}(p')}{n}+C_N H^{-N}
 \qquad(N>0).
 \tag{DT4}
$$
For every positive dyadic $T$ and also $T=0$ with $w_0(p)=1$, one has
$$
 \|V_T Z_n^\phi(p)\|_2\leq C w_T(p)/n .
 \tag{DT5}
$$
Indeed $V_T X_i(p)$ is a first difference of the height process $D_{2T}-D_T$, or $D_1$ at $T=0$. As in [Step 3 of the spectral proof](spectral.md), the sum of the absolute covariances of that height process is at most $C w_T(p)^2$ by (DQ1). The squared Euclidean norm of the first differences of the coefficients $n^{-1/2}\phi(i/n)$ is at most $C n^{-2}$. Summation by parts followed by Cauchy–Schwarz for the translated coefficient products gives (DT5).

For $T\leq T_0$ apply (DT5) at both means and sum the products using (DL5). This gives the first term in (DT4), including $T=0$. For $T>T_0$ the centers of the two tested blocks in the rows $[T,2T)$ are separated by at least $T\Delta-n\geq T\Delta/2$ before the independent auxiliary shifts. Thus the argument of [(DS5)](mixed.md), using total Lipschitz coefficients at most $\sqrt n$ for both observables, gives
$$
 |\mathbb E[(V_T Z_n^\phi(p))(V_T Z_n^\psi(p'))]|
 \leq C_s (n/W_T)(1+T\Delta/W_T)^{-s}
 \qquad(s>0).
$$
By (DL5) and (DS4), $W_T/(T\Delta)\leq C (T/T_0)^{-\eta} H^{-\nu}$. Also $n/W_T\leq T\Delta/W_T$. The sum for $T>T_0$ is at most $C_N H^{-N}$ for any fixed $N$ after taking $s$ sufficiently large. This proves (DT4) by orthogonality.

**Step 2. Average of a width, conditional on (DO1) with $\beta=1/2$.** Let $B=[b,b+\delta]$ lie in a slightly larger compact interval inside $J$, with $\delta>0$ sufficiently small depending only on the fixed intervals. Put $\Delta_B=\rho(b)-\rho(b+\delta)$, $T_B=\lceil n/\Delta_B\rceil$ and $H_B=\delta\sqrt n\geq1$. Then
$$
 \delta^{-1}\int_B\frac{w_{T_B}(p)}{n}\,dp\leq C H_B^{-2/3}.
 \tag{DT6}
$$
The same estimate holds if $T_B$ is changed by a bounded factor, by [(DL5)](balanced.md). We may take $T_B$ sufficiently large, shrinking the allowed $\delta$ and using $\delta\sqrt n\geq1$. The width is a measurable function of the label by its definition in terms of expected costs and countably many displacements.

For $z\geq H_B^{-2}$ put $\ell=(zn)^{-1/2}\leq\delta$. If $p\in B$ and $w=w_{T_B}(p)\geq zn$, the drop of $\rho$ over $[p,p+\ell]$ is at least $c w/T_B\geq c' z\Delta_B$ since $\ell\geq w^{-1/2}$, by (DL2), (DL5), (DL9). The integral of this drop over all of $B$ is at most $C\ell\Delta_B$ by monotonicity and (DL2) applied at the right endpoint. Hence
$$
 \delta^{-1}|\{p\in B: w_{T_B}(p)/n\geq z\}|
 \leq C H_B^{-1}z^{-3/2}
 \qquad(z\geq H_B^{-2}).
$$
Integrate the trivial bound one up to $H_B^{-2/3}$ and this estimate thereafter to prove (DT6). Here and below interval lengths and label integrals are Lebesgue.

**Step 3. Integrating the pair estimate, conditional on (DO1) with $\beta=1/2$.** Consider pairs with $\delta\leq d\leq2\delta$ for small enough $\delta$ as in Step 2, $H_B=\delta\sqrt n\geq1$. Partition the line into consecutive intervals of length $\delta$. Those meeting $J_0$ lie in a slightly larger compact interval inside $J$ as required there. Each interval $B$ meets only a bounded number of possible partner intervals $B'$. By (DL2) and monotonicity, $\Delta\asymp\Delta_B\asymp\Delta_{B'}$ for the pairs under consideration, since the interval with endpoints $p,p'$ has length between $\delta$ and $2\delta$ and lies within bounded multiples of $\delta$ of both. For instance one can compare a bounded chain of neighboring intervals of length $\delta/4$, at least one of which is contained in $[p\wedge p',p\vee p']$. Consequently $T_0\asymp T_B\asymp T_{B'}$. Use (DL5) in (DT4) and integrate the product over the entire rectangle $B\times B'$ after replacing the widths by those at $T_B,T_{B'}$. By (DT6) this costs at most $C\delta^2 H_B^{-4/3}$, which also covers the second term of (DT4) with $N=2$. Summing over the $O(1/\delta)$ rectangles gives
$$
 \iint_{\substack{p,p'\in J_0\\ \delta\leq d\leq2\delta}}
 |C_n(p,p')|\,dp\,dp'\leq C n^{-1/2}(\delta\sqrt n)^{-1/3}.
 \tag{DT7}
$$

Distances above a fixed small $\delta_0$ have $\Delta$ bounded above and below by positive constants by strict monotonicity and compactness. Use a fixed finite cover by intervals $B$ of length $\delta_0$ as in (DT6), so $T_B\asymp T_0\asymp n$. The same argument gives a bound $C n^{-2/3}$ for the integral at $d\geq\delta_0$ when $\delta_0\sqrt n\geq1$. This is enough for (DT1) since pairs counted there require $h\leq |J_0|\sqrt n$. For the bounded remaining $n$ the constant bound on the covariance suffices. Summing (DT7) for $\delta=2^j h/\sqrt n$ up to $\delta_0$ proves (DT1). The constant covariance bound for $d\sqrt n\leq1$ and Fubini prove (DT2).

Finally at the point $p_*$ in (DT3), $\Delta\asymp d$ by [(DL3)](balanced.md) and concavity. Indeed the convex deficit $r\mapsto p_* r+\mu_2(p_*)-G(r)$ is comparable to $|r-\rho(p_*)|^2$ nearby by the coordinate change in (DL3). At displacement $x$ its absolute derivative is between the secant slopes in absolute value over the segments from $0$ to $x$ and from $x$ to $2x$, and is thus comparable to $|x|$. Away from $p_*$ use compactness. By (DL4),
$$
 w_{T_0}(p_*)/n\leq C_* n^{-1}(n/d)^{2/3}
                 =C_*(d\sqrt n)^{-2/3}.
$$
Apply (DT6) to the bounded number of intervals of length $\delta$ covering the allowed $p'$ with $\delta\leq d\leq2\delta$, holding $p=p_*$ fixed. The product estimate (DT4) now integrates to $C_* \delta(\delta\sqrt n)^{-4/3}$ on that set. Handle larger fixed distances as above. The dyadic sum proves (DT3). $\square$

## Scope

The theorem concerns covariance across different means, integrated at a fixed length. It does not bound the same-mean adjacent covariance below its natural order or show convergence of the single-mean diffusivity.

