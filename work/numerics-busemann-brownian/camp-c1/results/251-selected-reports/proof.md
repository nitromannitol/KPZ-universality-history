# Mass and terminal comparisons at comparable selected lengths

Use **(UM1)** locally uniformly on an open label interval under the general weight hypotheses of [117](../117-limits/proof.md), taking a compact inside it. At a tested length $k$ and label $d$ assume **(ST4)** of [232](../232-separate-tails/proof.md) with its fixed exponents. Let $\nu_k$ be the successful-source measure of mass $q_k(d)$ with ordinary background weights retained. Use $\mathbb P_k$ for the ordinary experiment. By (U2) and $q_j\ge j q_k/k$ for $1\le j\le k$ we have $q_k\le C$ at **all** lengths since $2\sum_{j=1}^k q_j\le V(k)\le C k$.

**Theorem.** For two lengths $k_1\le k_2\le2k_1$ each satisfying (ST4) at the same label,
$$
                   |q_{k_1}(d)-q_{k_2}(d)|\le C(\log k_1)^{-c}.   \tag{SRa}
$$
For a single such length $k$ put $M_k=\log_2 k$. Let $\phi$ be invariant under common shifts and depend only on $|i-j|\le k M_k^{\epsilon_0}$ for some fixed sufficiently small $\epsilon_0>0$. Suppose $|\phi|\le1$ and
$$
                 |\phi(h)-\phi(h')|\le k^{-1/2}
                           \max_{|i-j|\le k M_k^{\epsilon_0}}|h_i-h'_i| .
$$
Then
$$
       |\mathcal D_{j,j+k}(\phi)-q_k(d)\mathbb E\phi(H)|
                                      \le C M_k^{-c}.         \tag{SRb}
$$
Here $\mathcal D$ is the terminal displaced integral of 117. Constants may depend on the compact, law and fixed exponents. These claims make no assertion about convergence of $q_k$ by summation of (SRa).

## 1. Reports

Adapt the two bands of [202](../202-principal-reports/proof.md). Put $n=k_1$, $M=\log_2 n$, $N=\log_2 M$, $Q=\log_2 t_*(d,n)$ and take $n\le k\le2n$ equal to one of the two lengths. Use $g$ as in [249](../249-rounded-start/proof.md). On the fixed progression there take in decreasing order
$$
             [Q-gN/2,Q-gN/4],\qquad [Q-9gN/10,Q-7gN/10].
$$
Call these principal indices $0,\ldots,J$ and fine indices respectively, each band of size comparable to $N$ with $J\ge c_J\log M$ for fixed $c_J>0$. By (G2), $\log_2 t_*(d,k)=Q+O(1)$. Both bands are inside (LC1) with $b=g/8$ and also any fixed smaller $b>0$, at either length.

Take shear $v_n$ nearest $v(d)$ among multiples of $16/T_J$, translation invariant rounding at cell centers and true velocity $v$ in local coordinates. The grid of 249 with this shear is allowed since $|v_n-v|T_r/W_{T_r}\le C M^g/(n M^{-g})=o(1)$ throughout the enclosing progression. Center stations on the principal levels are integral without rounding since $v_n T_r/16$ is integral, as is each spatial half-length. The difference of two centers at a common principal level translates their cells and identifies all principal descendants and fresh sets. Indeed in the sheared coordinates this difference is a multiple of both respective lengths and hence of the corresponding smaller ones. This is exactly the alignment in [248](../248-selected-overlap/proof.md). Nesting also holds across the gap and on the fine levels.

At the first principal level retain all cells meeting (RC2) with the parameters of the enclosing band $b=g/8$, and keep all their descendants. They satisfy (WB2). The omitted probability and mass are $O(M^{-\eta_a})$ for some $\eta_a>0$ by 238. Put a flag with full data on omitted ordinary realizations and discard displaced mass there, writing $\nu$ for the retained measure with zero mass on flags. Use nonflag reports $h_r$ consisting of cell, earlier pinned profile and the exterior weights up to time zero. Reports form an increasing filtration $\mathcal H_r$. Write $a(h_r),b(h_r)$ for the full ordinary and full displaced densities against cell count and exterior law, using the refinement rule of 249. These densities include no passing test. The earlier cut determines all subsequent heights for the centers in question, and the flag is distinguishable at each level.

First use the ordinary conclusion of [250](../250-short-band-gaps/proof.md) on exact shear with the same residue and sufficiently small $b$. Take the loss below $J/16$ on the principal band. Since the time cuts are identical the resulting assertion $g_r\ge\delta A_r$ for some fixed $\delta>0$ holds with this loss on the observed grid, except at power cost in $M$. Independently impose the tests of [247](../247-inclusive-entrance/proof.md) on the observations using $b=g/8$, with loss below $J/16$ on the principal band and below one quarter of the fine band. Use (EU2) and its tests on the fine band by 243 with that loss as well. We can use the tests on the enclosing progression without adding anything to the observed reports. All observation radii $D$ are taken the same, sufficiently large for these results and 248. The earlier application on exact shear can use its own radii.

Qualify a principal report if it admits ordinary witnesses of 247 with gap at least $\delta A_r$ at positive density. On the indicated ordinary outcomes qualification follows almost surely by disintegration. Use a fixed lag $l$ from 248. Take independent ordinary copies at the two lengths (possibly equal), with joint filtration $\mathcal F_r$ and event $\mathcal R_r$ that both reports qualify. Summing the losses and endpoint costs gives for some $\eta_p>0$
$$
       \mathbb P\left\{\sum_{r=0}^{J-l}{\bf1}_{\mathcal R_r}<J/2\right\}
                                     \le C M^{-\eta_p}.         \tag{SRc}
$$
All constants here and in (SO1) precede the next small parameter.

## 2. A bounded density on the principal reports

Fix $\theta>0$ arbitrarily small. Apply the displaced conclusion of 250 on exact shear with the same time grid and cap $a' \log_2 M_k$, taking $2a'/\log 2<\theta/2$. Take $b$ there sufficiently small and the loss below a quarter of the fine band. Again transfer only the gap assertion to the observations. In this application the fixed constants may depend on $\theta$. In the intersection of the gap, 247 and (EU2) tests, (IE1) gives
$$
         a(h_r)\ge c\exp(-2a'\log_2 M_k)\ge M^{-\theta/2}
$$
for large $n$, using $T_r\ge k^{1/2}$ so the lower threshold is met. The intersection is nonempty except on mass $C M^{-c_\theta}$.

Restrict $\nu$ to outcomes with **some** fine level at which $a(h_r)\ge M^{-\theta/2}$ and the actual realization passes the requirements for (EU2). Call this $\nu'$ and write
$$
                        (\nu-\nu')(1)\le C M^{-\eta_f}        \tag{SRd}
$$
for some $\eta_f>0$ depending on $\theta$. For an event $E$ at a principal report bound $\nu'(E)$ by summing separately over all fine levels. The earlier event is then known and (EU2) bounds the passing displaced integral by a constant, at most $C M^{\theta/2}a(h_r)$ on the threshold event. Therefore
$$
              \nu'(E)\le C N M^{\theta/2}\mathbb P_k(E)
                               \le L_M\mathbb P_k(E),\quad L_M=M^\theta .
$$
This calculation does not require retention itself to be measurable at a fine report.

Use $b'$ for the displaced report density with retention and set on principal levels
$$
          M_r'=b'(h_r)/a(h_r),\qquad X_r=\min(L_M,b(h_r)/a(h_r)),
$$
both zero at zero denominators and flags. Then $M_r'$ is a martingale in the ordinary filtration, with mean $\nu'(1)$, and
$$
            0\le M_r'\le X_r\le L_M,\qquad
                        \mathbb E_k(X_r-M_r')\le C M^{-\eta_f}.
$$
The error integrates $b-b'$ only on positive denominators. This is valid even for a full displaced measure singular in part on some reports.

## 3. Growth at jointly qualifying reports

Write $D_r=M_r'{}^1-M_r'{}^2$ for the difference of the two copies and
$$
    R_r=\sum_{j=1}^2\mathbb E[X_{r+l}^j-M_{r+l}'{}^j\mid\mathcal F_r]
$$
for $r\le J-l$. By (SO1) with $z_j=M_r'{}^j$ and $L=L_M$ we have on $\mathcal R_r$
$$
         |D_r|\le C_1\big(\mathbb E[|D_{r+l}-D_r|\mid\mathcal F_r]+R_r\big)
$$
with $C_1\ge1$ independent of $\theta$. Indeed the two integrals are the conditional expectations of $|X_{r+l}^j-M_r'{}^j|$. Each conditional mean absolute martingale increment is bounded by that of their difference by independence and conditional centering.

For centered $Y$, $u=\mathbb E|Y|$ and $1<p\le2$, the Taylor remainder for $|x+Y|^p$ after first order is at least $p(p-1)Y^2(|x|+|Y|)^{p-2}/2$. This follows by integration, including across zero. Cauchy–Schwarz and concavity at power $2-p$ give
$$
        \mathbb E|x+Y|^p\ge |x|^p+\tfrac12(p-1)u^2/(|x|+u)^{2-p}
$$
with zero gain at $x=u=0$. Apply conditionally with $x=D_r$ and $Y=D_{r+l}-D_r$. On $\mathcal R_r$ either $u\ge |D_r|/(2C_1)$ or $|D_r|\le2C_1 R_r$. Therefore for $0<c_1\le1$ independent of $p,\theta$, on $\mathcal R_r$
$$
 \mathbb E[|D_{r+l}|^p\mid\mathcal F_r]\ge
     \Lambda |D_r|^p-C_2 R_r^p,\qquad \Lambda=1+c_1(p-1).
$$
Unconditionally $\mathbb E R_r^p\le C L_M^{p-1} M^{-\eta_f}$ by the first moment bound and $R_r\le2L_M$.

Advance from zero, taking $l$ steps on $\mathcal R_r$ with $r\le J-l$, otherwise one step, stopping at $J$. Count the long moves. At each advance the conditional expectation of $|D|^p\Lambda^{-\mathrm{count}}$ is at least its current value minus $C_2 R_r^p$ on a long move, or at least the current value by Jensen on a single step. The visited index and count can be partitioned on events measurable at that index, and each potential error is charged at most once. Except on (SRc)'s exceptional event the count is at least $J/(2l)$ because each long move covers at most $l$ qualifying indices and no other move passes one of those counted. Thus
$$
 \begin{split}
 \mathbb E|D_0|^p
   &\le C L_M^p M^{-\eta_p}+\Lambda^{-J/(2l)}\mathbb E|D_J|^p
                    + C J L_M^{p-1}M^{-\eta_f}\\
   &\le C\big(M^{\theta p-\eta_p}
            +M^{(\theta-c_2)(p-1)}
            +J M^{\theta(p-1)-\eta_f}\big),\qquad c_2=c_Jc_1/(4l).
 \end{split}
$$
In the last line use $|D_J|\le L_M$, $\mathbb E|D_J|\le C$ by the mass bounds and $\log\Lambda\ge c_1(p-1)/2$. Take $\theta<\min(\eta_p/4,c_2/2)$, obtain $\eta_f$ and then take $p>1$ sufficiently near one that $\theta(p-1)<\eta_f/2$. This proves $\mathbb E|D_0|\le C M^{-c}$.

Taking expectations and restoring the discarded mass gives (SRa). With equal lengths, conditioning on the first copy also gives $\mathbb E_k|M_0'-\nu'(1)|\le C M^{-c}$. Integrating a common bounded report test $|\Phi|\le1$ and restoring the discarded masses proves
$$
      \left|\int\Phi(h_0)\,d\nu_k-q_k(d)\,\mathbb E_k\Phi(h_0)\right|
                              \le C M^{-c},                   \tag{SRe}
$$
with an arbitrary common value on the omitted flag.

## 4. A terminal window

Use equal lengths $n=k$ and $j=0$. Take $\epsilon_0=\eta/2$ for the fixed observation parameters with $b=g/8$. For the reported first box use admissibility (WB3) of [244](../244-window-bridge/proof.md), a test of the ordinary background without requiring the reported meeting. Define $\Phi$ to be the average of $\phi(H)$ over admissible ordinary fillings at the given exterior, normalized by their probability and set equal to zero at zero probability and on flags. The denominator is positive almost surely on actual admissible realizations in either measure. Indeed at each fixed cell the unrestricted background is product relative to the earlier profile. The zero-probability exception remains null on restriction to a meeting or a successful displacement by Fubini, retaining the two unused ordinary weights and integrating the finite area kernel for each source.

On admissibility (WB3) gives $|\Phi-\phi(H)|\le M^{-\xi b/4}$ in both experiments. For the actual displaced heights $Q'$ in $\nu_k$, (WB1) gives $|\phi(Q')-\phi(H)|\le M^{-\beta_*}$ outside a power error. The total mass is bounded and the failures of admissibility and flag costs are themselves power errors. Applying (SRe) proves (SRb), using stationarity for general $j$ and shift invariance for the common pin. $\square$
