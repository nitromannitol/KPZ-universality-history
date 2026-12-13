# A comparison at a single radius under the spatial hypothesis

Use the laws and notation of [204](../204-conditional-brownian/proof.md). In this result assume only the spatial estimate (UM1) of [139](../139-one-moment/proof.md), locally uniformly on an open set of labels, in addition to the original weight assumptions. Use compact sets in that open set with room for small enlargements in all estimates. Fix
$$
                           0<\delta<r-5,\qquad
                           \nu=r-4-\delta>1 .
$$
Thus $m(d,h)=v(d-h)-v(d+h)$ and $b'=-v$. For small $h>0$ put
$$
                 L(d,h)=\frac{b(d+h)+b(d-h)-2b(d)}{h^2}.
$$

**Theorem.** At any sufficiently small radius $h$ with
$$
                            m(d,h)\ge h^\nu ,                 \tag{SR1}
$$
we have for some $C,\kappa>0$ independent of $h,d$,
$$
   \sup_{h/4\le u\le4h}
         |L(d,u)/L(d,h)-1|\le C h^\kappa .                  \tag{SR2}
$$
Only one instance of (SR1) is needed for this comparison. In particular we do not take the mass limit in (PR1) of 202 at the beginning of the proof.

## 1. Local use of the volume hypothesis

Write $t_*(e,k)=k/m(e,k^{-1/2})$, so $W_{t_*}(e)=k$ at large $k$. We first check the following use of [202](../202-principal-reports/proof.md) and [203](../203-terminal-window/proof.md). At a label $e$ and length $k$, assume
$$
               t_*(e,k)\,k\, k^{-r/2}\le k^{-c_0}            \tag{SR3}
$$
for a fixed $c_0>0$. For every pair $k_1,k_2$ of comparable lengths with $k_1\le k_2\le2k_1$, both satisfying (SR3) at $e$, the mass comparison is
$$
                  |q_{k_1}(e)-q_{k_2}(e)|\le C k_1^{-\alpha}.
                                                                  \tag{SR4}
$$
At a single length $k$ satisfying (SR3), and for the tests of (CB7) of 204 centered at the first station $j$ of the pair, we have
$$
       |\mathcal D_{j,j+k}(\phi)-q_k(e)\,\mathbb E\phi(H)|
                                   \le C k^{-\alpha}.         \tag{SR5}
$$
Here $\alpha,\epsilon_0>0$ in the rate and support allowance can depend on $c_0$. All quantities in (SR5) are at $e$.

Here are the details of the localization, since later an estimate on every smaller scale would be circular.

* All scale and moment bounds used from 139 and 145–189 in the proof of 190–203 are from the general weight hypotheses and (UM1) alone. In [190](../190-both-tails/proof.md) the additional hypothesis first enters at (BT3). For this length, the error after the age exception is at most $C k^{P'\chi}\log^2 k\, t_* k\, k^{-r/2}$. Thus (SR3) suffices with the same fixed $\chi>0$ sufficiently small and with any smaller fixed positive choice, and also for the ordinary product bound. Earlier and later time windows relative to $t_*$ in this proof use (G2) for the width ratio, not an extra hypothesis at those widths.
* [191](../191-through-source/proof.md) and [192](../192-near-age-arms/proof.md) use this cutoff at the original terminal length, and then estimates on the product tests before imposing the cutoff. The tilt tests in (NA4)–(NA6) use the scale ratios, (CL1), (GT4) and the imposed cutoff. They require no (SR3) at the auxiliary labels. In [193](../193-change-layer/proof.md) the bound for (CH2) uses $C\log(2+k)t_* k^{1+\gamma} k^{-r(1/2-\chi)}$ for ordinary weights and $C t_* k^\gamma k^{(2-r)(1/2-\chi)}$ for the marks. Both are small powers by (SR3) with small $\chi,\gamma$. The wider terminal tests of 193 and [194](../194-ordinary-barriers/proof.md) still use the original experiment at length $k$ and only its (BT3). The same applies for (TW2).
* [195](../195-cutoff-lower/proof.md) estimates a joint event. For the use in [196](../196-slab-tests/proof.md) and 203 every needed cutoff region fits in (BT3), with bounded enlargement. For any one fresh draw, the upper bound on the additional failure probability is the direct ordinary product estimate there. The tests on product samples and complementary regions in [197](../197-slack-band/proof.md), [198](../198-price-meeting/proof.md), [199](../199-fresh-bracket/proof.md) and [200](../200-positive-gap/proof.md) use these same estimates. In [201 §1](../201-aligned-overlap/proof.md) the auxiliary product argument at a single near-age level is covered by (BT3) after translation, as there. Its bound on the largest positive weight in a fixed window in (SL8) also follows directly. For $T\ge c t_* k^{-g}$ with $T\le t_*$, (G2) gives $A_T\ge c k^{1/2-g/2}$, so $T W_T A_T^{-r}\le C k^{rg/2-c_0}=o(1)$ for small fixed $g$. This applies also to bounded factors in these lengths and windows.
* Consequently the entire comparison of 202 up through (PR9) and the two Jensen bounds is valid with just (SR3) at the two lengths. The common grids need only (G2) and the power margins on the two bands. For (SR4) take $n=k_1$ and restore the mass losses. Taking both lengths equal to $n=k$ gives the bounded report comparison with $q_k(e)$, since all losses from the restrictions are bounded by the same type of power. This needs no longer sequence of intervals. Use 203 through the common admissible average, including its maximum-norm estimates, to get (SR5) as in 204 §1.

## 2. A band of lengths and labels

Let $H_*=1/h$ here, unrelated to the spatial profile $H$. There is $0<\rho<1/4$, depending only on the fixed bounds, such that (SR1) gives (SR3) with some fixed $c_0>0$ for **every**
$$
          |e-d|\le H_*^{-1+\rho},\qquad
               H_*^{2-\rho}\le k\le H_*^{2+\rho}.            \tag{SR6}
$$
In fact $m(e,2H_*^{-1+\rho})\ge m(d,h)$. By the lower ratio bound (UM2) at center $e$, with its exponent $\beta$,
$$
        m(e,k^{-1/2})\ge c H_*^{-\nu-3\beta\rho/2}.
$$
Thus $k^{2-r/2}/m(e,k^{-1/2})\le C H_*^{-\delta+((r-4)+3\beta)\rho/2}$, at most $H_*^{-\delta/2}$ for sufficiently small $\rho$ and large $H_*$. We may use $c_0=\delta/8$.

At every such label put
$$
        k_*=\lfloor H_*^2\rfloor,\qquad
        D_*(e)=e^2+2q_{k_*}(e).
$$
By (SR4), summing along a doubling sequence within (SR6) and using the last bounded-ratio step, we get
$$
       |q_k(e)-q_{k_*}(e)|\le C H_*^{-a_1}                   \tag{SR7}
$$
on (SR6) for some $a_1>0$. All masses, including those below the band, are bounded by (UM1) and $q_j/j$ nonincreasing as in 202. Summing (U2) including the short lengths therefore gives
$$
     |V_e(k)/k-D_*(e)|\le C H_*^{-a_2}
        \quad (H_*^{2-\rho/2}\le k\le H_*^{2+\rho})           \tag{SR8}
$$
for some $a_2>0$. In particular $0<c\le D_*(e)\le C$ for large $H_*$ by the lower first moment (B11) of [138](../138-bounded-theorem/proof.md) at $M=0$.

For $|e-d|\le H_*^{-1+\rho/8}$ take $k=\lceil H_*^{2-\rho/2}\rceil$ in (SR8). By ordered coupling in 117,
$$
 \left\|(Z_k^e-Z_k^d)/\sqrt k\right\|_1
                  \le 2\sqrt k |e-d|\le C H_*^{-\rho/8}.
$$
Both normalized variables have bounded fourth moment by (FM2) in [160](../160-four-plus/proof.md). Interpolating to order two and using Cauchy–Schwarz for the squares shows for some $a_3>0$ that
$$
                  |D_*(e)-D_*(d)|\le C H_*^{-a_3}.           \tag{SR9}
$$
This uses the first norm of the **whole centered difference** under the coupling before interpolation.

## 3. Smooth tests and maxima inside the band

For $|e-d|\le H_*^{-1+\rho/8}$ and
$$
                      H_*^{2-\rho/8}\le n\le H_*^{2+\rho/8}
$$
we claim the replacement bound
$$
   \left|\mathbb E\max_{i\in I}(a_i+Z_i^e/\sqrt n)
     -\mathbb E\max_{i\in I}(a_i+\sqrt{D_*(e)} B(i/n))\right|
                         \le C H_*^{-a_4}                    \tag{SR10}
$$
for $I$ any nonempty finite subset of $[-Rn,Rn]\cap\mathbb Z$, $2\le R\le H_*^{a_4}$, arbitrary offsets, and some $a_4>0$. As before, independent data may be fixed.

Indeed use the proof of (CB8)–(CB9) in 204 with $D_*(e)$ in the covariance and $q_{k_*}(e)$ in the mass replacement. Restrict $L\le H_*^{\rho/8}$. There is no use of a length above the band since $2Ln+2\le H_*^{2+\rho}$ at large $H_*$. The short separations now include those below $H_*^{2-\rho}$ as well as those below $(2Ln+2)^{1/(1+\epsilon_0)}$. Their total cost is at most
$$
         P(L)\left(H_*^{-7\rho/8}+n^{-\epsilon_0/(1+\epsilon_0)}\right).
$$
Use (SR5) and (SR7) on the rest. Thus the proof gives (CB9) with error $M P(L)H_*^{-a}$ at some $a>0$, since the Taylor estimates use only (FM2). The Gaussian interpolation is unchanged, with the same covariance on every term of this comparison.

Use the reduction of [205 §1](../205-local-drift/proof.md) with blocks of length $\lceil n H_*^{-\gamma}\rceil$ and exponential parameter $H_*^\gamma$ for the smooth maximum. Its moment inputs again follow from (FM2) and the uniform bounds on $D_*$. It costs at most
$$
   C R^{1/4} H_*^{-\gamma/4}
       + C H_*^{-\gamma}\log(C R H_*^\gamma)
       + C H_*^{2\gamma} P(C R H_*^\gamma)H_*^{-a}.
$$
First choose $\gamma<\rho/32$ sufficiently small for a power gain in the last term when $R\le H_*^\gamma$, with $L=C R H_*^\gamma\le H_*^{\rho/8}$. Then choose $a_4>0$ sufficiently small compared to $\gamma$ and the resulting power. This proves (SR10).

## 4. One differentiation

Use integer $T$ at label $d$ with
$$
             H_*^{1-\rho/16}\le A=A_T(d)\le H_*^{1+\rho/16}.
$$
Use $W=A^2$ as $n$ in (SR10). Use $C_T,G_T$ from 205 §2 with $D_*(d)$ for the Brownian variance parameter. In (LD3) one needs the profile at $e=d+z/A$, so $|e-d|\le H_*^{-1+\rho/8}$ for all $|z|\le z_0$ at large $H_*$. The tail estimate for truncating the maxima to $R W$ there uses only (PP2),(CL1),(FM2) and bounded variance for the Brownian term. Use (SR10) on this restriction, then (SR9) at cost $C\sqrt R H_*^{-a_3}$. Taking $R=H_*^{a_5}$ with $0<a_5\le\min(a_3,a_4)$ proves
$$
      \sup_{|z|\le z_0}|C_T(z)-G_T(z)|\le C H_*^{-a_5}.
$$
The argument for (LD6) of 205 remains valid with precisely the same inputs, plus the two uniform bounds on $D_*(d)$, so $G_T''(0)\ge c>0$ and the third derivative is bounded uniformly. In particular $G_T$ here uses a fixed variance as $z$ varies.

Fix $0<\lambda<\min(\rho/32,a_5/4)$. Use $A_*=H_*^{1-\lambda}$ and
$$
          T=\left\lceil A_*^2/m(d,1/A_*)\right\rceil.
$$
By monotonicity as in 205 §4, $A/A_*\to1$ uniformly. Thus this integer is in the permitted range. For **all** $h/4\le u\le4h$, the argument $A u$ is of order $H_*^{-\lambda}$. Divide the centered second difference at this argument by $(A u)^2$. The approximation error costs $O(H_*^{2\lambda-a_5})$ and the Taylor error $O(H_*^{-\lambda})$. The resulting formula
$$
             \frac{T}{A^3}L(d,u)=G_T''(0)+O(H_*^{-\lambda})
$$
has the same positive main term throughout the range. This proves (SR2). $\square$
