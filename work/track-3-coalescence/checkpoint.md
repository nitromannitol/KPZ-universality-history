# Track 3 Checkpoint (Saved at Project Pause, 2026-11-18 13:10 EST)

All three Track 3 notes were completed on disk before the pause and are currently `CLAIMED` (awaiting a fresh-context independent referee audit in `checks/track-3-round1-check.md` upon resume):

1. [strip-coalescence-lpp.md](strip-coalescence-lpp.md) (`(SC1)`–`(SC19)`):
   - **Theorem 1 (`CLAIMED`):** Without any shape hypothesis, simultaneous strip-crossing coalescence on $S_{[0,L],h}$ holds with probability $\ge 1/2$ at window length $W_h = 4605\,(h+1)^3$ in Gaussian LPP and $W_h^\varepsilon = 1260525\,(h+1)^3$ in Perturbed Exponential LPP ($\varepsilon \in [0,1]$), lowering FPP Result 76's $5e^{2\cdot 10^7}(h+1)^8$ from exponent $8$ to $3$, with exponential decay $2^{-\lfloor(L+1)/W_h\rfloor}$ and four-point expectation $\mathbb E[Z_Q] \le 20(h+1)2^{-\lfloor(L-2h)/W_h\rfloor}$.
   - **Proposition 2 (`CLAIMED`):** Matching off-path Cameron–Martin lower bound $\|\eta\|_2^2 \ge \lfloor h/2\rfloor \Delta^2 / m$, proving $m \gtrsim h^3$ is optimal whenever $\Delta \gtrsim h$.
   - **Theorem 3 (`CLAIMED`):** Half-Gaussian two-edge tail $\mathbb P(|Q_G| > z \mid \mathcal F^0) \le e^{-z^2/4}\mathbb P(Q_G \neq 0 \mid \mathcal F^0)$, directed hub-vertex threshold law, and deterministic failure of bounded-radius terminal neighborhood domination.

2. [unrestricted-coalescence-lpp.md](unrestricted-coalescence-lpp.md) (`(UC1)`–`(UC23)`):
   - **Proposition 1 (`CLAIMED`):** Exact distribution-free Sparre Andersen boundary non-coalescence identity at $(n,1)$.
   - **Theorem 2 (`CLAIMED`):** Unconditional existence of quadratically exposed near-axis slopes $u_* \in \mathcal E_{\mathrm{quad}}(g)$ (and $\sqrt\varepsilon$-dense exposed slopes in $[-1/2,1/2]$ for $\mathrm{Exp}(1)+\varepsilon V_v$) where $\mathbb P(D(x_0,x_1;z) > r) \le C_1 r^{-1/4}\log(2+r)$ (Gaussian) and $C_1 r^{-1/4}(\log(2+r))^2$ (Perturbed Exponential), with no external shape regularity or tower-exponential starting scale.
   - **Theorem 3 (`CONDITIONAL` on polynomial shape moduli, `CLAIMED`):** Under $|u-u_*|^{1+\beta}$ upper and $|u-u_*|^p$ lower shape contact, tilted diagonal geodesic connectors give coalescence exponent $\alpha(p,\beta) = \frac{2p-1}{4(2p-1)-2\beta} > 1/4$ ($3/10$ at $p=2,\beta=1$) and $\alpha(\chi) = \frac{1-\chi^2}{1+3\chi} \in [3/10, 4/9]$ under longitudinal fluctuation exponent $\chi \in [1/3,1/2]$.
   - **Theorem 4 (`CLAIMED`):** Unconditional coalescence exponent $2/3 > 1/2$ across $t(z) \le c_0\varepsilon^{-3/2}$ in Perturbed Exponential LPP and $4 \le m \le c_0 n^{3/7}(\log n)^{-3/7}$ in Gaussian LPP.

3. [profile-increments-lpp.md](profile-increments-lpp.md) (`(PI1)`–`(PI20)`):
   - **Theorem 1 (`CLAIMED`):** Contiguous target-interval property $I_N(v)$ and pointwise $\langle \nabla_\omega U_{N,j_1}, \nabla_\omega U_{N,j_2}\rangle \le 0$ (while single-vertex resampled covariances of non-adjacent increments can sum positively at $N=3$), Pisier Gaussian rotation bound $\mathbb E|P_N(k) - \mathbb E P_N(k)| \le \sqrt{\pi/2}\,\mathbb E\sqrt{M_N(k)}$, and conditional $L^q$ power saving $k^{q - \theta_q(\alpha)}$ for all $1 \le q < 2\alpha$ when $\alpha > 1/2$ (plus $L^2$ under uniform $L^{q_0}$ step bounds, $q_0 > 2$).
   - **Proposition 2 (`CLAIMED`):** Explicit Gaussian ramp functional with gradient-norm tail $r^{-\alpha}$ ($\alpha \in (1/2,1]$) and $L^1$ scale $O(\sqrt k)$ yet $\operatorname{Var} F_k \ge c_{2/3} k^{7/3}/\log k \gg k^2$ at $\alpha = 2/3$, proving optimality of $q < 2\alpha$ without uniform $L^{q_0}$ step bounds.
   - **Theorem 3 (`CLAIMED`):** Unconditional sub-quadratic profile-increment variance bounds $\operatorname{Var} P_N^\varepsilon(k) \le C_3(k + \varepsilon^2 N^2)$ in Perturbed Exponential LPP and $\operatorname{Var} P_{n,m}^{\mathrm{vert}}(k) \le C_4(\frac{n+1}{m}k + m^2\log n)$ in near-axis Gaussian LPP.

## Where to Resume
Launch a fresh-context independent referee (`checks/track-3-round1-check.md`) on the three files above, alongside resuming the interrupted fresh-context referees for Track 1A (`checks/track-1a-round1-check.md`) and Track 2 (`checks/track-2-round1-check.md`).
