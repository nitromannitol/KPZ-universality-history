# A comparison that preserves the strict projective exponent

Take the uniform law on $[0,1]$, the direction $t=t_*$ and the point-to-point Busemann cocycle as in [01, Corollary 2](../../main/results/01-moments/proof.md). Let $\mu_i=\mathbb E B(0,e_i)$, $\lambda=(1-t)/t$, $k_0=\lfloor\lambda n\rfloor$ and write
$$
 \mathcal H=\sigma(B(ie_1,(i+1)e_1):i\geq0),\qquad
 A_n=B(-ne_1,0)-n\mu_1,\qquad V_k=B(0,ke_2)-k\mu_2,
$$
$$
 h_n=\mathbb E[A_n\mid\mathcal H],\qquad j_k=\mathbb E[V_k\mid\mathcal H],\qquad
 b_n=\|h_n\|_2,\qquad d_k=\|j_k\|_2.
$$
Here $b_n=b_n^-$ uses the exact natural conditioning of [the projective note](../../main/notes/projective/REPORT.md).

**Theorem 1.** At the scope of [the critical comparison](critical.md) and [the quantitative profile estimate](quantitative.md), there is $\tau>0$ such that for every $1/3-\tau\leq a\leq1/3$ the following estimates are equivalent.
$$
 b_n=O(n^a),\qquad d_n=O(n^a).
 \tag{FS1}
$$
Each estimate can be required at dyadic lengths alone. Under either estimate,
$$
 \|h_n+j_{k_0}\|_2=o(n^a).
 \tag{FS2}
$$
Consequently (J1) for the reversed horizontal natural predictor holds if and only if (J1) holds with $d$ in its place, allowing different exponents. Either strict hypothesis also gives a strict vertical forward natural predictor bound at the same Busemann direction.

The theorem uses the recorded R31 coalescence input (O9) only through [the quantitative profile estimate](quantitative.md). The other inputs there and in the critical comparison include (DC12), (AD3), 01 and the preliminary power result of [the corner comparison](../../results/corner.md). The conclusions are conditional. No initial bound in (FS1) is proved.

## Proof

**Step 1. A version with an exponent below $1/3$.** Assume either estimate in (FS1). The bounds $b_l+d_l\leq C l^{1/3}$ now follow from [the critical comparison, Theorem 1](critical.md) including from the dyadic form of either estimate. Put $\eta=1/3-a$ and
$$
 K_a(T)=1+\sup_{1\leq s\leq T}d_s/s^a.
$$
The proof first takes $0\leq\eta\leq1/24$, with a smaller upper bound to be chosen later. For the vertical forward variables in [the critical comparison, Lemma 3](critical.md), the same decomposition gives
$$
 \begin{aligned}
 \|Y_{m,r}\|_2&\leq C\sqrt m\,r^{a-1/2}K_a(2r),\\
 \|Y_{m,r}\|_4^2&\leq C m r^a q^{-\kappa} K_a(Crq),
 \quad q=\min(m/r,\sqrt r),\quad \kappa=1/16.
 \end{aligned}
 \tag{FS3}
$$
Here $r,m$ are dyadic with $1\leq r\leq m$. The vertical natural predictor norm is at most $d_s$ by the independent lower strip. For clarity, in that lemma the initial clipped bound becomes $\|P_{i,r}\|_4^2\leq C r^{1+a} K_a(r)$ and the crude maximal bound (FC7) becomes $\|M_l\|_4^2\leq C l^{1+a}K_a(4l)$ by the same geometric summation since $a>0$. With $Q$ consecutive blocks, $u=rQ^{-1/8}$, (FC8) is unchanged. Then $\|W_i\|_2\leq C K_a(4r) r^a Q^{1/8}$ and $\|(M_{Qr}-Qu)^+\|_2\leq C K_a(4Qr)r^a Q^{a+1/8}$. Since $a\leq1/2$, for $L=\sum_{i<Q}P_{i,r}^2$ the bound corresponding to (FC9) is
$$
 \|L\|_2\leq (C Q r u\,Q r^{2a} K_a(r)^2)^{1/2}
 +C K_a(4Qr)r^{1+a}Q^{5/8}
 \leq C K_a(4Qr) r^{1+a} Q^{1-1/16}.
$$
The group partition and (FC6) prove (FS3). The constants may depend on the preliminary endpoint bound but not on any supremum of $K_a$.

**Step 2. Freeze the profile far from the characteristic.** With $G(k)$ the passage maximum from $(-n,0)$ to $(-1,k)$ counting both endpoints, set
$$
 R(k)=G(k)-n\mu_1-k\mu_2,\quad U=\max_{k\geq0}R(k),\quad D(k)=V_k-V_{k_0},\quad
 M=A_n+V_{k_0}=\max_{k\geq0}(R(k)-D(k)).
$$
Let $J,K$ maximize $U,M$ respectively, using first entrances. Write $\mathbb E_s,\mathbb P_s$ for integration over the independent strip $-n\leq x<0$. From [the power transfer, Steps 2 and 3](transfer.md) and (FC1), $\mathbb E|J-k_0|+\mathbb E|K-k_0|\leq C n^{2/3}$ and $|\mathbb E U|\leq C n^{1/3}$. Put $\zeta=1/204800$ as in (FQ1), $\epsilon=\zeta/2$ and
$$
 j_0=\lceil\epsilon\log_2 n\rceil,\quad L=2^{j_0}n^{2/3},\qquad
 D_0(k)=D(k)\mathbf1_{\{|k-k_0|\leq L\}},\qquad
 M_0=\max_{k\geq0}(R(k)-D_0(k)).
$$
The profile outside the interval is set to the anchor value, which is zero in these centered coordinates. The ordinary upper tail from [the power transfer, Step 2](transfer.md) ensures the maximum is attained. Let $K_0$ be a maximizing exit. Conditional on the full vertical profile, $\mathbb E_s M_0$ is a deterministic $2$-Lipschitz function of the vertical partial sum path from $u=k_0-\lfloor L\rfloor$ over length $2\lfloor L\rfloor$, for the maximum norm. Indeed all differences $V_k-V_{k_0}$ in the interval change by at most twice the maximum change of that path. For large $n$, $u\geq0$, and the filter $\mathcal G_u$ in [the quantitative profile estimate](quantitative.md) contains $\mathcal H$. Since the strip is independent of both the profile and $\mathcal H$, (FQ1) gives
$$
 \|\mathbb E[M_0\mid\mathcal H]-\mathbb E M_0\|_2
 \leq C L^{1/2-\zeta}\leq C n^{1/3-\zeta/3}.
 \tag{FS4}
$$
This first averages over the strip and then projects on $\mathcal H$. The strip itself need not be independent of $\mathcal G_u$.

**Step 3. Conditional prices for far exits.** Let $E$ be the event $|K-k_0|>L$ and $E_0$ the event $|K_0-k_0|>L$. The following inequalities hold pointwise.
$$
 \begin{aligned}
 M-M_0&\leq \mathbf1_E\big(|D(K)|+|D_0(J)|-(U-R(K))\big),\\
 M_0-M&\leq \mathbf1_{E_0}\big(|D(J)|-(U-R(K_0))\big).
 \end{aligned}
 \tag{FS5}
$$
On a near exit of the first maximum in each difference its value is available to the other maximum. Otherwise compare the second maximum to its value at $J$, using $D_0(K_0)=0$ on $E_0$. Define
$$
 z=\mathbb E_s[\mathbf1_E(U-R(K))],\qquad
 z_0=\mathbb E_s[\mathbf1_{E_0}(U-R(K_0))].
$$
For $L\leq l\leq n$, the conditional tilt bound gives
$$
 \begin{aligned}
 \mathbb P_s(|K-k_0|>l)&\leq C\min(1,\sqrt{n(n^{1/3}+z)}/l),\\
 \mathbb P_s(E_0)&\leq C\min(1,\sqrt{n(n^{1/3}+z_0)}/L).
 \end{aligned}
 \tag{FS6}
$$
In detail the proof of [the power transfer, (FT9)](transfer.md) applies to any competing exit $Q$ with integrable loss, because for the two ordinary tilted maxima $U_\pm=\sup_k(R(k)\pm\alpha(k-\lambda n))$ that proof gives
$$
 \alpha\mathbb E_s|Q-\lambda n|\leq
 \mathbb E\max(U_+,U_-)-\mathbb E U+\mathbb E_s(U-R(Q))
 \leq C(n\alpha^2+n^{1/3})+\mathbb E_s(U-R(Q)).
$$
Use $Q=K$ on $E$ and $Q=J$ off $E$, and similarly $K_0$ on $E_0$ and $J$ otherwise. These have losses $z,z_0$. For $K$ integrability follows from the run bound (FT6). Whenever $K_0$ is far, it is an ordinary maximizer among the far exits, and $U-R(K_0)\leq |D_0(J)|$ by the choice $J$ in $M_0$, so its loss is integrable. Alternatively integrability of the position follows from the displayed tilt inequality. Optimizing $\alpha$ as in (FT9) proves (FS6).

For $l\geq L$ let $Z_l=\max_{k\geq0,\ |k-k_0|\leq2l}|D(k)|$. For the second difference in (FS5) the part with $|J-k_0|> L$ in $|D(J)|$ costs in second norm after averaging the strip at most
$$
 C\mathbb E[\sqrt{|J-k_0|}\,\mathbf1_{\{|J-k_0|>L\}}]
 \leq C n^{2/3}/\sqrt L
 \tag{FS7}
$$
by independence of $J$ from the profile and the vertical variance bound. The rest is bounded after averaging by $Z_L\mathbb P_s(E_0)-z_0$ when retaining the assigned loss. For the first difference in (FS5), $|D_0(J)|\leq Z_L$ everywhere. Fix $0<\delta<\min(1,\lambda/4)$. The event $|K-k_0|>\delta n$ costs in second norm at most one in the two absolute-value terms, for sufficiently large $n$ depending on $\delta$. This uses the fixed-cone estimate (DC12), (FT6) and the fourth moments, exactly as in [the critical comparison, Section 3](critical.md). For $l=2^j n^{2/3}$, $j\geq j_0$, $l<\delta n$, take the annulus $l<|K-k_0|\leq2l$. There both absolute-value terms are bounded by $Z_l$ each. Give that annulus $\varepsilon_l z$ of the loss, where
$$
 r_*=l^3/n^2,\quad m_*=\min(\sqrt{r_*},l/r_*),\quad
 \beta=\kappa/2,\quad\nu=\kappa/4,\quad\gamma=\beta/6,\quad
 \varepsilon_l=c m_*^{-\nu}.
$$
As in (FC11), choose $c$ so the sum of these coefficients is at most one. The same estimate applies to $Z_L\mathbb P_s(E_0)-z_0$ using just the coefficient $\varepsilon_L$ on $z_0$. By (FS6), each resulting expression is bounded by
$$
 C\frac{n^{2/3}}l Z_l+C\min\left(Z_l,\frac n{l^2\varepsilon_l}Z_l^2\right).
 \tag{FS8}
$$
Here the loss is allocated after conditioning, so $z$ and $z_0$ may include the entire exceptional tails. The first terms in (FS8) have sum of second norms at most $C n^{2/3}/\sqrt L$.

**Step 4. The large-scale absorption.** For the minimum in (FS8), (FS3) gives the following extension of (FC12) for a fixed $C_1$.
$$
 \left\|\min\left(Z_l,\frac n{l^2\varepsilon_l}Z_l^2\right)\right\|_2
 \leq C n^{1/3} r_*^{-\eta}m_*^{-\gamma} K_a(C_1l).
 \tag{FS9}
$$
For details take $m$ the smallest dyadic integer at least $4l+2$, dominate $Z_l$ by the sum of the $Y_{m,r}$ and split at $r_0=r_*m_*^\beta$. The sum $Q$ at $r>r_0$ has second norm at most
$$
 C\sqrt l\,r_0^{a-1/2}K_a(C_1 l)
 \leq C n^{1/3} r_*^{-\eta} m_*^{-\gamma}K_a(C_1l).
$$
The remaining sum $P$ has squared fourth norm at most $C l r_0^a \min(m/r_0,\sqrt{r_0})^{-\kappa}K_a(C_1l)$ by geometric summation since $a>\kappa/2$. Multiplying this by $n/(l^2\varepsilon_l)$ gives the bound on the right of (FS9) since $\min(m/r_0,\sqrt{r_0})\geq m_*^{1-\beta}$ and $a\beta+\nu-\kappa(1-\beta)\leq-\gamma$. Use $\min(x,ux^2)\leq2Q+4uP^2$ for $0\leq x\leq P+Q$ to finish (FS9).

Fix $\tau=\epsilon\gamma/2$ and take $0\leq\eta\leq\tau$. Then $n^{1/3}r_*^{-\eta}=n^a(n/l)^{3\eta}$. For the annuli in Step 3,
$$
 \sum_{j\geq j_0,\ l<\delta n}(n/l)^{3\eta}m_*^{-\gamma}
 \leq C n^{\eta-3\epsilon\gamma/2}+C\delta^{2\gamma-3\eta}.
 \tag{FS10}
$$
Indeed $m_*^{-\gamma}\leq2^{-3j\gamma/2}+(l/n)^{2\gamma}$ and $n/l\leq n^{1/3}$. The first term on the right tends to zero and the second term can be made arbitrarily small at fixed $\eta$. Both (FS4) and (FS7) are $o(n^a)$. Center $\mathbb E_s(M-M_0)$ and then condition on $\mathcal H$, using independence of the strip from the joint profile and observing ray. Since $M$ is centered and $\mathbb E[M\mid\mathcal H]=h_n+j_{k_0}$, (FS4)–(FS10) show that for each such fixed $\delta$,
$$
 \frac{\|h_n+j_{k_0}\|_2}{n^a}
 \leq o(1)+\big(o(1)+C\delta^{2\gamma-3\eta}\big) K_a(C_1\delta n).
 \tag{FS11}
$$
The constant $C$ is independent of $\delta$.

If $d_n=O(n^a)$, then $K_a$ is bounded and (FS11) first with $n\to\infty$ and then $\delta\downarrow0$ gives (FS2), hence the bound on $b_n$. If $b_n=O(n^a)$, take $n=\lfloor k/\lambda\rfloor$ for large $k$. Replacing $j_{k_0}$ by $j_k$ costs a bounded second norm since $|k-k_0|\leq\lambda+1$. Choose $\delta$ so small that $C_1\delta<\lambda$ and the coefficient of $K_a(k)$ after scaling by $k^{-a}$ is at most $1/2$ for large $k$. Then $d_k/k^a\leq C'+K_a(k)/2$. Taking the supremum over $k\leq N$ and absorbing the bounded lengths gives $K_a(N)\leq C''+K_a(N)/2$ for every $N$. Thus $K_a$ is bounded and the same limiting argument gives (FS2).

Finally the predictor sequences $b,d$ are subadditive by [the corner comparison, Step 4](../../results/corner.md). Binary decomposition passes each dyadic power bound at $a>0$ to arbitrary lengths. A strict (J1) estimate with exponent below $1/3-\tau$ implies the estimate at $1/3-\tau$ and hence the strict estimate for the other predictor at this last exponent. The vertical forward natural predictor is bounded by $d$ as in Step 1. This proves the theorem.

**Open.** Neither strict (J1) estimate nor unconditional summability follows. The estimate in (FS11) uses an initial bound to obtain a diffusive moment and a quantitative conditional comparison of the vertical profile.
