# A uniform exponential identity for ties at an extremum

Use the stationary counts $x_i=L_i(0)$ of [SI](signed.md) on the line, with Bernoulli zero probability $p$ and $m=1-p$, or the stationary counts on a ring as there. In the latter case lift periodically to the line. Let $z_i=\mathbf1_{\{x_i>0\}}$, $\lambda=E z_i$, $H_0=0$ and $H_{i-1}-H_i=x_i$. Thus $H_i$ is a completion height, with an arbitrary additive normalization.

For any finite nonempty set $J$ of indices and deterministic integers $(b_i)_{i\in J}$, put $Y_i=H_i+b_i$. In the ring case require that the indices in $J$ are distinct modulo the ring size. Let $K$ be the number of indices attaining the largest $Y_i$ with $z_i=1$. This counts active sites among all maximizers, so $K$ is allowed to be zero. Let $D$ be the number of all minimizers, and $E_*$ the event that all these minimizers have $z_i=1$.

**Theorem SX, proved.** For every such choice,
$$
 E\big[m^{-K}\mathbf1_{\{K>0\}}\big]=\lambda/m,\qquad
 E\big[(1-(-p/m)^D)\mathbf1_{E_*}\big]=\lambda/m .
 \tag{SX1}
$$
In particular $P(K\geq r)\leq\lambda m^{r-1}$ for every integer $r\geq1$. At $p=1/2$ the formulas are
$$
 E[2^{K-1}\mathbf1_{\{K>0\}}]=P(E_*,\,D\text{ odd})=\lambda .
 \tag{SX2}
$$
These hold also with random integer offsets independent of the counts, by conditioning. They concern ties at the exact extreme, with an occupation restriction. No estimate for the number of near-maximizers without that restriction follows here.

## Proof, proved

Let $\Psi$ be the maximum or the minimum of the $Y_i$. The function $\Psi-H_0$ uses only finitely many counts. It is integrable under both signed updates of (SI3), since the relevant signed sum has bounded total variation and the heights change by bounded amounts. Thus (SI3) applies by truncation, or directly by dominated convergence using the first moment of each count.

For any vector of simultaneous moves $d$, one can use heights $H_i+d_i$ after updating, since the differences give the new counts. To normalize at zero subtract $d_0$ from every updated height. The signed average of $d_0$ under the weights of (SI1) is $s z_0$, for every real $s$. Define $G_s$ as the signed average of the change in $\Psi$ under $H_i\mapsto H_i+d_i$ without the normalization. Hence (SI3) gives
$$
 E[G_1-G_{-p/m}]=(1+p/m)\lambda=\lambda/m.
$$
For the maximum, integrality implies that the change is one if any active maximizer moves and zero otherwise. Thus $G_s=1-(1-s)^K$. The difference on the left is $m^{-K}\mathbf1_{\{K>0\}}$ before averaging. For the minimum the change is one if all minimizers move and zero otherwise. This gives $G_s=s^D\mathbf1_{E_*}$. Both polynomials are calculated by the independent choices of the relevant indices in (SI1). The formulas prove (SX1), and the tail bound and (SX2) follow immediately.
