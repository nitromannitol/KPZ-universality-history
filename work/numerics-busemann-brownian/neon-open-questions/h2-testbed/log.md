# Research log: `h2-testbed/`

## 2026-12-07

### Phase A: "Before you start" repairs completed
Applied all four repair rounds required by `h2-testbed/PROMPT.md`, recorded each in its `corrections-2026-12-06.txt`, and added readiness lines to `../fixes/REPORT.md`:
1. `../power-variance/REPORT.md` Round 7 (`checks/2026-12-06-power-variance-fix-check-2.md`, Issues 1 to 8).
2. `../nonrandom-fluct/REPORT.md` Round 5 (`checks/2026-12-06-nonrandom-fluct-fix-check.md`, Issues 1 to 13).
3. `../all-n-variance/REPORT.md` Round 4 (`checks/2026-12-06-all-n-variance-delta-check-2.md`, Issues 1 to 7).
4. `../testbeds-refereed/REPORT.md` Round 1 (`checks/2026-12-06-testbeds-refereed-part-1-referee.md` [J1], Issues 1 to 12; Section 4 left untouched while J2 runs).

### Phase B: Initial mathematical investigation of `(H2)`, `(H2_alpha)`, and fixed-direction $D(n\xi)\ge c n^\delta$ on Testbeds 1A, 1B, and 2

1. **Route C (two-scale `R20` argument on the diagonal by symmetry):**
   - Putting $W=(2N_0+K,2N_0+K)$ and $d_K=(K,K)$ with symmetric offsets $v_1=(N_0+S,N_0-S)$ and $w_1=(N_0-S,N_0+S)$ gives $2D(N_0+S,N_0-S)+D(K,K)-D(2N_0+K,2N_0+K)\ge\frac{1}{2}\mathbb E|Y_{K,1}^{\mathrm{tube}}-Y_{K,2}^{\mathrm{tube}}|-\mathbb E[G'_{0,(K,K)}-Y_K^{\mathrm{tube}}]-2(g(N_0,N_0)-g(N_0+S,N_0-S))$.
   - Found a sharp elementary obstruction function $D_{\mathrm{off}}^{(\xi_*)}(x,y):=c_0\min(|(1-t_*)x-t_*y|^{2/3},(x+y)^{1/2})$ (plus optional $\log(1+x+y)$ floor) against $g_0(x,y)=2\sqrt{xy}$: exact curvature-subadditivity $D(u+v)\le D(u)+D(v)+g_0(u+v)-g_0(u)-g_0(v)$ holds for all $u,v\in\mathbb Z_{\ge 0}^2$ (for $c_0=1/16$ and every $t_*\in(0,1)$), diagonal symmetry holds at $t_*=1/2$, $D_{\mathrm{off}}^{(\xi_*)}(\lfloor n\xi_*\rfloor)\le c_0$ (or $O(\log n)$ with log floor), yet $2D_{\mathrm{off}}(N_0+S,N_0-S)\asymp S^{2/3}\gg K^{1/8}$ (and even $\gg K^{1/3}$ at KPZ scale $S=K^{2/3}$) satisfies every symmetric diagonal 3-layer and 2-waypoint inequality.
   - Also tested diagonal split into Catalan half-spaces $y>x$ vs $x>y$ (gives wrong sign on $D(K,K)$), bridging $(n+r,n-r)$ from $(n-L,n-L)$ (cost $\min_L(S^2/L+\sqrt L)\asymp S^{2/3}\gg K^{1/8}$), and `R3` BKS $O(n/\log n)$ variance in block concatenation (insufficient for divergence).

2. **Route A (non-monotone coupling $\omega^\varepsilon=\omega^0+\varepsilon V$):**
   - Keeping $\Gamma_0$ bounds $G(\omega^\varepsilon)$ from below (wrong sign for `(H2)` and $D_\varepsilon$).
   - Upper bounding via $\Gamma_\varepsilon$ gives $\mathcal M_{m,\kappa,r_0}^{(\varepsilon)}\le\mathcal M_{m,\kappa,r_0}^{(\infty)}+\max_k(\varepsilon\sum_{v\in\Gamma_{\varepsilon,k}}\widetilde V_v-(\widetilde\mu_\varepsilon-2)(k+m))$.
   - **New positive result discovered:** Proving via even-level corner switching + 7-vertex resampling + Cramér turn count that $\widetilde g_\varepsilon(1,1)-g_0(1,1)\ge c_{\mathrm{lb}}(V)\varepsilon^2$ for small $\varepsilon>0$ (matching the $2\Lambda_{\widetilde V}(\varepsilon)\le C\varepsilon^2$ upper bound of `testbeds-refereed` Theorem 7(1)!), and by convexity of $\phi(\varepsilon):=\widetilde g_\varepsilon(1,1)-g_0(1,1)$ with $\phi(0)=\phi'(0)=0$, proving $\varepsilon\phi'_-(\varepsilon)-\phi(\varepsilon)>0$ for EVERY fixed $\varepsilon>0$ (and $\ge c'\varepsilon^2$ for small $\varepsilon$). This proves that the $\Gamma_\varepsilon$ upper bound diverges linearly to $+\infty$ past $m\asymp\varepsilon^{-3}$!
   - **Exact Stein/Gaussian IBP identity in Testbed 1B:** $F'_m(t)=\sum_{v\in[0,m]^2\setminus\{(m,m)\}}\mathbb E[\varphi(\tau_v(t)/t)]$ and $F''_m(0)=\mathbb E[\#\{v\in\Gamma_{0,m}\setminus\{(0,0),(m,m)\}:\theta_v>0\}]$. Quick sanity check for $m\le 32$ shows $F''_m(0)/m$ rising monotonically from $1.00$ to $1.44$.
   - **Exact $\varepsilon$-convexity/interpolation obstruction discovered:** Explicit $C^1$ strictly convex (in $\varepsilon$) and superadditive (in $(x,y)$) family $F_{(x,y)}(\varepsilon)=g_\varepsilon(x,y)-D_\varepsilon(x+y)$ with $D_\varepsilon(n)=c_0 n^{1/3}(1+4u^2-5u^{8/5})\mathbf 1_{\{u\le 1\}}$, $u=|\varepsilon|n^{1/3}/(2\sqrt{c_0})$ (plus optional $\log$ floor), matches exact KPZ $c_0 n^{1/3}$ at $\varepsilon=0$ and $\Theta(\varepsilon^2)$ shape sandwich yet collapses to $D_\varepsilon(n)=0$ (or $O(\log n)$) for every fixed $\varepsilon\neq 0$ and $n\ge 8 c_0^{3/2}|\varepsilon|^{-3}$.

3. **Route B (direct variational bound via `R18` Theorem 3(3), `(HO18a)`):**
   - Cocycle-recovery mechanism of `R18` Theorem 3(1) gives $-\mathbb E[\mathcal M_{m,0,r_0}]\ge\mathbb E[((Y_J-Y_{K^*})+(W_J-W_{K^*}))_+]$, which fails without subdiffusive upper bound $\chi_{\mathrm{up}}\le\frac{\alpha\beta}{1+\alpha-\beta}$ ($=1/3$ even with exact $C^{1,1}$ shape and diffusive Busemann CLT!).
   - Moreover, deterministic field $Y_k=-C_1-D_{\mathrm{off}}(k,m)-\Delta_m(k)$ paired with exact Brownian motion $W_k$ satisfies $\mathbb E[\max_{|k-m|\le m/2}(Y_k+W_k)]\le 0$ for all $m$ while $D(m,m)=C_1$ and $\mathbb E[\mathcal M_{m,0,1/2}]=-C_1$.
   - For Condition 2 of `(HO18a)` ($\kappa=0\to\kappa>0$): explicit $1$-Lipschitz mean-zero $\chi$-sub-Gaussian tent field $Z_k=\eta(m^\chi-|k-k_1|)_+$ at $k_1=m+\lfloor m^{(1+\chi)/2}\rfloor$ with $\Delta_m(k)=(k-m)^2/m$ and $D_m(k)=c_1 m^\alpha$ satisfies $\mathcal M_{m,0,1/2}=-c_1 m^\alpha$ deterministically yet $\mathbb E[\mathcal M_{m,\kappa,1/2}]\ge\frac{1}{2}\kappa m^\chi-c_1 m^\alpha-2\to+\infty$ for every $\kappa>0$ whenever $\chi>\alpha$ (so passing from $\kappa=0$ to $\kappa>0$ via one-point concentration requires $\chi\le\alpha$, e.g. $\chi\le 1/3$ for `(H2)`).

4. **Interrupted to handle `checks/2026-12-06-coalescence-exit-delta-check.md` per `h2-testbed/PROMPT.md` line 24.** Will apply its repairs immediately, then return here and also check Dembin–Elboim–Peled / midpoint-avoidance routes (Hassler $\sqrt{\log n}$ vs `(NF15)` $m^{(1-\gamma)/2}$) before drafting `REPORT.md`.
