# A proof in time layers

Let $[i,t]=(i,t-i)$ for integers $i,t$. A path uses steps $0,1$ in the station coordinate $i$ as the layer $t$ increases by one. Write $L_{s,t}(i,j)$ for the maximum arrival sum, $f(v)$ for the limiting mean per step at velocity $v$, and set
$$
 b(d)=\max_{0\leq v\leq1}\{f(v)-dv\},\qquad
 K_{s,t}^d(i,j)=L_{s,t}(i,j)-d(j-i)-b(d)(t-s).
$$

**Theorem, conditional.** For i.i.d. weights satisfying Condition B of [the released LPP paper](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec01.tex#L13-L20), assume the manuscript estimates identified below and the three reference inputs in [the identification argument](01-identification.md). Then all conclusions of [Theorem 1.1](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec01.tex#L91-L127) follow. The weight normalization is closed support $[0,1]$, log-concave distribution function and density in $L^{1+\eta}$ for some $\eta>0$, up to an increasing affine change.

There are two distinct lower bounds. For the scales it suffices that the stationary variance over $k$ sites grows at least linearly. For the theorem it must have rate strictly greater than the squared mean slope. We obtain the first bound by insertion. We prove the second after estimating the two-site measures, using the very same comparison for one additional pair of marks. In that comparison the difference of two exterior continuation prices determines the length of the interval on which the two terminals can choose different paths. This length need not be bounded below.

## 1. Scales, paths and densities

**Conditional on the affine launch moment bound in released Lemma 3.1 and [the variance increment by insertion](../../../unified/kpz-unified-short.tex#L3874-L4129).** Use [the layer proof](02-layers.md), §§1–6. It gives the stationary field, the directional limits, the bound (4.3) and the following estimates. The width $W_T$ is the number of displacements whose mean loss is at most a fixed multiple of $A_T$, where $A_T$ is one plus the largest, over durations up to $T$, of the least expected negative part. On every compact interval of slopes,
$$
 A_T^2\asymp W_T,\qquad W_T\geq c\sqrt T,\qquad
 c(T/h)^\kappa\leq W_T/W_h\leq C(T/h)^{1-\kappa}\quad(1\leq h\leq T).
$$
The lower power follows from projection onto independent events on successive slabs. The upper power follows by comparing the two tangents of the shape. The deviation bound (LC5), simultaneous spatial estimate of §5 and (LC11) give (7.1)–(7.3) in these units. The low event (LC9) and the finite Gaussian calculation in §6 give both sides of the support estimate for a prescribed pair.

**Conditional on released Lemmas 7.4–7.5 and their path-counting inputs.** Substitute Lemma 1 of [the comparison](02-comparison.md) for the singleton prescriptions there. Use the original proof of (7.11)–(7.12) and the fixed-accuracy proof for exact geodesics in [the first part of the separation argument](01-separation.md). At the scale $T$ of a box, a required smaller height with width per unit time at least $L W_T/T$ can be any dyadic $H$ between $T/(2C_1L^{P_0})$ and $T/(C_1 L^{P_0})$ with $P_0=\lceil2/\kappa\rceil$ and $C_1$ sufficiently large, whenever $T\geq C L^{P_0}$. This follows directly from the upper power above. In particular the shorter intervals in released Lemma 8.1 exist, with $\tau/T\leq C F_0 M^{-\kappa/3}$ in its notation.

## 2. The two-site comparison

**Conditional on Proposition 4.2 and the specified parts of §§8–11.** Use (4.5)–(4.9) of the release. In particular let $q_k=D_{0k}(1)$ be the total mass of the displaced two-site measure at distance $k$ and let $V(k)$ denote the variance of the corresponding stationary increment. These satisfy $V(k)-V(k-1)=d^2+2q_k$. Contributions from ages at least $m\geq8k$ have mass at most $Ckm^{-\gamma_4}$ with $\gamma_4>0$.

Use Lemma 9.1 and §9.2 for the nested observations. Omit the bin of the terminal difference and the deterministic exclusion of scales in §9.1. For clarity, take $\kappa_0=\kappa/3$ and retain the random exclusion $U_p\leq M+\xi|p-r|$ with $\xi=\kappa_0/20$. Use the velocities prescribed at the end of §4 of [the layer proof](02-layers.md) and the localization in its §5. In the notation of the proof of (9.1), take $J>4/\xi$ and $j=(\min(m,r)-z)_+$. With $R_j=W_j/T_j$ at the dyadic heights, (LC1) gives
$$
 T_m R_j\leq C W_r\,2^{m-j-\kappa_0(r-j)}
 \leq C'W_r B^{1/J}
     2^{(m-r)_+-(\kappa_0-2\xi)(r-m)_+}.
$$
The same summation closes $B\leq CB^{1/J}$. In each band (9.3) use every $L$th dyadic index backwards for fixed $L$ large enough for a decrease in width by a factor of at least eight, with the band exponent $\gamma_9=\kappa/16$ or smaller. Only the frequency estimates at the retained indices are used. For the age truncation choose $K_0>\max(26,12/\gamma_4+4)$ sufficiently large for (7.11).

Apply [the comparison using the two continuation prices](02-comparison.md). It uses Lemma 8.1 and retains the regularity tests, comparison at the boundary, central meeting, exit estimates and common prefix in §§10.1–10.5 and §10.7 as specified there. An upper density on a bounded range suffices on the event that the required tube is used. Alternating additive rectangles isolate independent random variables whose sum has a density lower bound on the range needed to change the two terminal choices. The length from the exterior cancels after comparing masses. Lemma 3 of [the martingale argument](01-separation.md) now applies with $s_j=g_j$. Its application with the original bins is superseded. The reconstruction at the end of Proposition 11.1 gives (11.1), in particular $|q_k-\delta(d)|\leq Ck^{-\rho}$ for some $\rho>0$.

**Proved under the preceding estimates.** Thus $D(d)=\lim_k V(k)/k=d^2+2\delta(d)$. Apply [the strict inequality argument](02-excess.md), using the additional shifted weights in (4.9) only on the fine levels. It yields $D(d)\geq d^2+c$ uniformly on compact intervals without (5.1). Next use [the last-endpoint identity](02-endpoint.md) with (4.8), (11.1) and the ordering from directional comparisons. This gives local Hölder continuity of $D$ and a coupling of the stationary profile with Brownian motion of rate $D$, with expected supremum error $O(n^{1/2-3\rho/32})$ on $[-n,n]$. In particular (11.4) holds for every list of deterministic offsets. The application to FPP and the continuum computation in the same note have their own hypotheses.

## 3. From stationary motion to the limit field

**Conditional on the preceding estimates and the three reference inputs.** Use [the two tilts at a common height](01-curvature.md), reading (S1) there as (LC1) and taking $W=W_T$, $A=A_T$ from the layer proof. Equation (12.1) is the centered plane mean of the stationary field, and (7.3) is (LC5) in the contact frame. This gives $f\in C^{2,\epsilon}_{\rm loc}(0,1)$ with $-f''$ bounded away from zero on compact intervals, $A_T\asymp T^{1/3}$ and $W_T\asymp T^{2/3}$.

Apply [the proof from one stationary profile](01-identification.md) with its first two input groups furnished by §§1–2 here and the curvature estimate. In particular the use of (5.1) in its first input list is replaced by the strict inequality just proved. Its third group consists of the reference landscape, the exponential LPP limit and the joint operator characterization. At fixed $v$ set $d=f'(v)$, $\lambda=-f''(v)$,
$$
 \alpha=(D(d)^2/(2\lambda))^{1/3},\qquad \beta=(2D(d)/\lambda^2)^{1/3}.
$$
The arrival kernel $K^d/(\alpha N^{1/3})$ with time $t/N$ and space $(i-vt)/(\beta N^{2/3})$, interpolated in the four original indices, converges in law uniformly on compact subsets of distinct ordered times to the directed landscape in the stated normalization. For $v=1/2$ the choice $N=2n$ gives the GUE Tracy–Widom limit. The Busemann statement uses departure sums and holds almost surely simultaneously for all lattice pairs and all target sequences at the chosen direction. The event may depend on that direction.

## A possible relaxation of Condition B

**Conditional observation.** The bounded part of a single density in [the excess estimate](02-excess.md) suffices there for any absolutely continuous law. The restricted density estimate in [the comparison](02-comparison.md) uses log-concavity on a bounded range. There is no estimate of a bin endpoint. These changes remove the explicit stronger density uses in §§5.1, 7.3 and 9.3. An extension of the theorem still requires checking every retained input for the larger class. For example $F(x)=(1-\log x)^{-1}$ on $(0,1]$, extended by $0$ to the left and $1$ to the right, has $(\log F)''=\log x/(x^2(1-\log x)^2)\leq0$ there and a downward jump of the derivative of $\log F$ at $1$. Its density $1/[x(1-\log x)^2]$ belongs to no $L^{1+\eta}$ with $\eta>0$, by $x=e^{-t}$.
