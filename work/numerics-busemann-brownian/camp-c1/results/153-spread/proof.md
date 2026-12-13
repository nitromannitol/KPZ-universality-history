# Uniform contact spread, old input, and prediction in the full moment range

Use i.i.d. real weights of absolute moment order $r>5$ with top atom below $p_c$, including also their two-sided integer clips at all sufficiently large cutoffs. Write $f(v)=g(v,1-v)$, $b(d)=\max_{v\in[0,1]}(f(v)-dv)$ and $v(d)$ for the unique maximizing fraction by [149](../149-strict/proof.md). Set $m(d,h)=v(d-h)-v(d+h)$. Uniformity in $d$ below is on each compact interval and over the specified family of weights.

**Theorem.** For every $\nu>106$ and $0<h\le1$,
$$
 \begin{split}
       m(d,h)&\ge c_\nu h^\nu ,\\
       b(d\pm2h)-2b(d\pm h)+b(d)&\ge c_\nu h^{1+\nu}.
 \end{split} \tag{SP1}
$$
The derivative $f'$ is uniformly Hölder of every order in $(0,1/106)$ on compact subintervals of $(0,1)$. Moreover all of (SQ3), (OI2)–(OI4) and (OI12)–(OI13) of [134](../134-ordinary/proof.md) and [135](../135-old-input/proof.md) hold, using this $\nu$, with no additional slope or moment hypothesis. In particular for some $\kappa>0$, all $k,T\ge1$,
$$
                  q_k^{\ge T}\le C k T^{-\kappa},
       \qquad |\operatorname{Cov}(J_0,J_k)|\le C k^{-\kappa}.
\tag{SP2}
$$
Here $J_j=H_{j+1}-H_j$ is the stationary spatial gradient of label $d$, and $q_k^{\ge T}$ is the mass in (U2) of [117](../117-limits/proof.md) with age at least $T$. For any fixed $1\le l<r-1$ the spatial and the two axis increments admit approximations depending on the last $T$ layers of the single-edge cone with error at most $C_l T^{-\kappa_l}$ in $l$-norm, for some $\kappa_l>0$. For an axis increment take the output weight and the appropriate positive part of an affine gradient from the preceding $T-1$ layers.

**Proof.** By (FV1) of [152](../152-affine-variance/proof.md) the general version of [133, Theorem 1](../133-affine/proof.md) applies with $a=13/40$. At $a$ the exponent $2(1+a)/(1-3a)$ equals $106$. Choose $a<\alpha<1/3$ so that $2(1+\alpha)/(1-3\alpha)<\nu$. Thus (AF13) gives the first estimate in (SP1), including the compact uniformity. Inverting the estimate between two supporting slopes gives the derivative assertion as in Corollary 2 of 133. Equivalently, the contact fractions of intermediate slopes lie between the two given points. Slopes on compact interior intervals are uniformly bounded by [115 §2](../115-tail/proof.md).

The contact map is continuous by compactness and uniqueness. The difference of secants of $b$ on the two adjacent intervals of length $h$ starting from $d$ in increasing order is
$$
    \frac1h\int_0^h
                 (v(d+u)-v(d+h+u))\,du
         \ \ge\ \tfrac12\big(v(d+h/2)-v(d+3h/2)\big).
$$
Here $b'=-v$ by the two one-sided bounds from the optimizing fractions. Bound the integrand below separately on the two halves using the central value $v(d+h)$. The first estimate of (SP1) centered at $d+h$ and radius $h/2$ gives the desired positive second difference. Shift $d$ to $d-2h$ for the other sign. Use an enlarged compact for these comparisons.

Consequently (OI1) holds. The conclusions on stationary growth, old input and prediction are exactly the implications of (SQ3) and 135 with that hypothesis. For clarity, on taking the stationary and affine inputs with label $d$ and common last $T$ layers, the argument for (OI11) brackets both output gradients between the affine outputs at $d\pm2T^{-\eta}$ except on an event of probability at most $C T^{-c}$. The choices of $c,\eta>0$ there are now uniform. The expected gap of the ordered extremes is $4T^{-\eta}$. On the exception use (AE1) of [151](../151-affine-edges/proof.md) and the stationary edge bounds from 117 with Cauchy–Schwarz. Hence the first norm of the difference has a power bound. Interpolate with any fixed norm of order strictly between $l$ and $r-1$. For the two other edges the positive-part maps are 1-Lipschitz and one changes $T$ to $T-1$, treating $T\le2$ directly. This proves the approximation assertion. $\square$

These powers do not by themselves imply summability of the covariances or a diffusive upper bound. In particular the $k$ in (SP2) remains.
