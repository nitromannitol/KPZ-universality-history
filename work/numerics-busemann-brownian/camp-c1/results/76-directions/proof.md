# Uniform weights away from the zero antidiagonal mean

## Statement

Let the weights be independent uniforms on $[0,1]$, with the conventions of [74](../74-uniform/proof.md). Write $f(t)=g(t,1-t)$ for the shape on the unit simplex. Parameterize by
$$
 b(d)=\max_{0\le v\le1}\{f(v)-dv\},\qquad
 a(d)=b(d)+d .
$$
A contact of $d$ is a maximizing $v$. At a contact the means are $a(d),b(d)$ and $f'(v)=d$. We use the existence and differentiability inputs at the scope of [01](../01-moments/proof.md). A compact range of $d$ gives a compact interior range for contacts and for the two means in $(1/2,\infty)$, by the near-axis estimates. The contact ratio of the horizontal plane in [19](../19-tilts/basic.md) is $\rho=v/(1-v)$.

**Theorem 1.** Every $d\ne0$ has exactly one contact. For every such fixed $d$ the conclusions (U1)–(U3) of 74 hold at its contact $v$, with
$$
 D(d)=d^2+2\lim_{k\to\infty}\mathcal D^{\,d}_{0k}(1)
 \quad\text{and}\quad
 \sigma_1^2=(1-v)D(d),\qquad \sigma_2^2=vD(d).
 \tag{A1}
$$
Here $\mathcal D^{\,d}$ is (S2) of [63](../63-shift/proof.md) for this slope. The convergence of the mass has a power rate. The quantitative estimates are uniform on compact subsets of $\mathbb R\setminus\{0\}$, and $D(d)$ is locally Hölder there. In particular these conclusions hold for the uniform model in every direction of nonzero derivative of $f$, with no quadratic gap hypothesis.

There are also the following regularity conclusions.

* On compact subsets of $\{v\in(0,1):f'(v)\ne0\}$ the derivative $f'$ is Hölder with exponent $1/2$.
* On compact subsets of $\mathbb R\setminus\{0\}$ the contact $v(d)$ is Hölder with some strictly positive exponent.

Thus at most one maximal nontrivial flat segment is left possible, with slope zero. No assumption about a zero-slope flat is made below. The unique maximizer of $f(v)-v$ specifies one admissible direction for the main target without numerical estimates. For this example (A1) gives $D(1)\ge1$.

We extend the chain of [the whole-proof check of 74](../74-uniform/whole-proof-check.md). We detail the changes in the record count, the tests on selected arms, the cost comparison and the two bands of histories. In this argument constants can depend on $d_0,d_1$ for $0<d_0\le |d|\le d_1<\infty$ and all scale estimates below are uniform on this set. Ordinary estimates at auxiliary labels can use a larger compact range including zero.

## 1. A width bound without prescribed curvature

Retain the ordinary scales $A_h,w_h$ at the horizontal label $a=a(d)$, the running maximum $\bar W_j$ and records $\mathcal R_\lambda$ of [65, (E1)–(E3)](../65-records/scales.md). Put $h_j=2^j,W_j=w_{h_j},F_j=A_{h_j}$. The estimates (S4)–(S6) of 63 and (L1) and the age bound of [64](../64-lift/proof.md) apply before any curvature restriction. In particular
$$
 c\sqrt{W_j}\le F_j\le C(1+j)^P\sqrt{W_j},
 \qquad W_j\ge c 2^{j/2}(1+j)^{-P}.
 \tag{A2}
$$
This is (E9), using $|d|\ge d_0$ in its lower cost estimate.

Every fixed band of indices $[\lambda_1 N,\lambda_2 N]$ with $0<\lambda_1<\lambda_2<\infty$ contains at least $c N$ indices of $\mathcal R_\lambda$ for all sufficiently large $N$, for each fixed $0<\lambda<1/3$. To see this, let $u$ be the last record through $m$. From (E8) applied at $h_u$, (E1), and the lack of an increase of the running maximum through $m$,
$$
 c 2^{\eta_0(m-u)}\le W_m/W_u,\qquad
 c(1+u)^{-P}(W_m/W_u)^{1/2}
       \le F_m/F_u\le C(W_m/W_u)^\lambda .
$$
Thus $m-u\le C\log(2+m)$. For $p\ge m$ another use of (E8) at $u$, and (E1) between $u,m$, gives
$$
 \log_2(\bar W_p/\bar W_m)
       \ge \eta_0(p-m)-C\log(2+m).
$$
By (A2) and $\bar W_m\asymp W_m$, the increase between $m,p$ of the running maximum of $\log_2(F_j/\bar W_j^\lambda)$ is at least
$$
 (1/2-\lambda)\eta_0(p-m)-C\log(2+m).
$$
Its one-step increase is bounded above by (E1), so there are at least the asserted number of records for the endpoints of the band.

By (E5) at the last record through $m$, with $h=1$, and $w_{h_m}/h_m\le C w_{h_u}/h_u$ from (E1), we obtain some $0<\omega<1/4$ with
$$
 w_H\le C H^{1-\omega},\qquad
 A_H\le C H^{(1-\omega)/2}\log^P(2+H)
       \qquad(H\ge1).
 \tag{A3}
$$
Here $u\ge m/2$ for large $m$. Dyadic rounding costs bounded factors by (E1), and the second estimate is (L1) with (PF4). Both estimates also hold in the reflected orientation. By (E1), the length of the shape sublevel at cost $A_H/H$ is at most $C H^{-\omega}$. The set of all contact ratios lies in every one of these intervals. Its diameter is zero, proving uniqueness.

## 2. Geometry and observations

Fix $0<\gamma<\omega/8$. The following changes give (M1),(M2) of [73](../73-martingale/proof.md) with uniform constants for the indicated $d$.

**Arms.** In [66](../66-bands/proof.md) replace $n^{-1/4}$ in (G1) by $n^{-\gamma}$, set $m_c=\lfloor\gamma N\rfloor$ and take $r\le\gamma N/2$ with $N=\lfloor\log_2 n\rfloor$. In (G4)–(G5) the far interval has absolute slope at most $32 n^{-\gamma}$ whereas $R_j\ge c n^{-\gamma/2}(1+N)^{-P}$ for $j\le m_c$ by (A2). Thus the contradiction still applies. For $p>m_c$ we still have $p\ge2r$, as needed in (G6)–(G7). The tilted comparison and counting use (E1)–(E8),(E15) on the compact mean range, with no change to (G2) or the power in its error probability. The count for each desired band is from Section 1.

In [the application in 66](../66-bands/application.md), replace $n^{1/100}$ in (G9) by $n^{\gamma/2}$ by using a sufficiently high fixed moment in (L1), for the specified polynomial union. For a segment of length $\tau\ge n/4$ the estimate (G8) is the ordinary path bound as before. If $Y>\tau^{1-2\gamma}$ then $Y/w_\tau\ge c \tau^{\omega-2\gamma}$ tends to infinity faster than any power of a logarithm, and
$$
 \frac{n^{\gamma/2}\sqrt{1+y}}{A_\tau Y/w_\tau}
   \le C n^{\gamma/2}\sqrt{w_\tau/Y}=o(1).
$$
Here $A_\tau\ge c\sqrt{w_\tau}$ by $|d|\ge d_0$. This contradicts (G8)–(G9). The change from the line through the terminal to the line through the other endpoint thus costs at most a factor two, and $2\tau^{-2\gamma}<n^{-\gamma}$ for all large $n$. This proves the revised (G1) for the paths of Corollary 2 of 66, with all the exceptional powers there.

**Kernels and disjoint paths.** At each record, [67](../67-kernels/whole-proof-check.md) uses the powers and earlier heights of (E5)–(E6),(E13), the labels of [65, (E15)](../65-records/tilts.md) and the compact stationary estimates of 20 at the needed labels. In particular in (K6)–(K7) the drift difference uses $|d'-d|\le C|a'-a|$ by the compact contact bounds for the intercept. The compact ranges give uniform positive distances of velocities from zero and one. The density proof there concerns ordinary centered maxima with deterministic offsets. The negative score events, Gaussian quantile comparison and coordinate Lipschitz estimates do not change. These arguments give (K1)–(K16) at records for the present labels.

In [68](../68-counts/proof.md) the count argument through (C3) uses (E1),(E5),(E13) and those kernels. The age bound (C4) uses the record count in Section 1 and the second bound on width in (A2), in particular $W_j\ge c 2^{j/3}$. For the strict mean deficit (C6), at the shift $l=\lfloor(1-v)r\rfloor$ in (C7) we have the same error $O(1+A_l)$ by (PF16) at the rounded contact. Instead of (L7), use (A3) for $l\le W$ and $A\ge c\sqrt W$ from (A2) to see that $1+A_l=o(A)$ uniformly. The comparison by [26, (NL1)](../26-records/tails.md) at the maximizing $r$ uses the same fixed parameters $(\alpha/2,1)$ in the record assumption on $h$. All other steps including (C8) use the preceding record powers alone.

For [69](../69-separation/whole-proof-check.md), any sequence of labels in the prescribed range and of records tending to infinity has the stated subsequence compactness on bounded windows. All the mesh approximations are in the corresponding moving coordinates, and both copies use the same label at each index of the sequence. The limit argument uses the uniform estimates (K1),(K2),(K9),(K16),(C1),(C2),(C6),(C8), including their versions at the chosen earlier records. In particular the centered score law itself need not be independent of the label, and no deterministic choice of the limiting kernel law was made. The disjoint count and the almost sure conclusion for any prescribed path hold on every such subsequence. Thus (D1) and the finite list of separated tubes are uniform. The positive events and route densities of [70](../70-routing/whole-proof-check.md) use the fixed record powers, interval estimates and gains, including $W/T\to0$, together with compact velocity bounds. They apply with the same choices uniformly.

**Bands and conditional laws.** In (H1) of [71](../71-history/setup.md) take instead the bands
$$
 [\gamma N/4,9\gamma N/20],\qquad
 [\zeta N,9\zeta N/5],\qquad 0<\zeta<\gamma/16 .
 \tag{A4}
$$
The principal band ends below $\gamma N/2$. Both counts follow from Section 1, and the geometric thinning uses (E5) at later record heights. For the velocity grid, $T_i/W_i\le C(1+N)^P T_i^{1/2}$ by (A2) throughout both bands and $T_J\ge 2^{\gamma N/4}$ for the finest principal level. The exponent in (H2) becomes $9\gamma/40-\gamma/4=-\gamma/40<0$. This is the only grid precision needed. In particular the argument about translated principal descendant boxes still uses exact lattice translations. The cutoff on positions and times can use a common $K_0$ by (C4) and (L5).

In [the remaining statements of 71](../71-history/whole-proof-check.md), the fraction of levels charged to failures can be taken relative to the new linear-in-$N$ counts. The constants of the smaller band are still selected separately. The updated arm estimates through $5T$ and the log-power unit bounds yield (H18) because the smallest $A_i$ in each fixed band grows at least as a positive power of $n$. The exponent $\beta<1$ in (H22) comes from (E1), independently of $\gamma$. The argument for (H25) uses separation on a deterministic finite list **after** fixing the radii, and hence (H23) still has some uniform positive error exponent on the principal band.

The [comparison of 72](../72-overlap/whole-proof-check.md) now uses only these estimates, the same altered transitions with uniform weights, and the geometry of the cells. In particular both (O19) and (O21) hold, the latter with a uniform constant independent of $\zeta$. In [73](../73-martingale/whole-proof-check.md) choose $\zeta<\min(\gamma/16,\eta_1/48)$ after (M11). The cost $T_r^2 A_r\le C n^{27\zeta/5}$ is unchanged on the smaller band. In (M13)–(M14) replace the factor $k^{3/20-1/2}$ by $k^{9\gamma/20-1/2}$. The union for each desired terminal station is still polynomial. These changes verify (M1),(M2) with a uniform power on the current range of $d$. All comparisons across lengths use the same $d$ on both sides.

## 3. Projection, moments and regularity in the direction

**Projection.** For a fixed $d$ in the indicated set, write $\delta(d)$ for the limit from (M1) just obtained. Its upper bound is uniform, by (L1) at $k=1$ and the uniform rate, and it is nonnegative by (S2). Thus $d_0^2\le D(d)\le C$. With $V_d$ the antidiagonal variance, summing (M1) gives
$$
 V_d(k)=kD(d)+O(k^{1-\eta})
 \tag{A5}
$$
for $0<\eta<1/2$ sufficiently small. Use $p_1(k)=\lfloor(1-v)k\rfloor$, $p_2(k)=\lfloor v k\rfloor$ at $v=v(d)$ in (U5) of [74](../74-uniform/proof.md). In each of the two legs along the contact the discrepancy is at most a bounded number of sites. In (PF16) at the contact use (A3), giving
$$
 \|S^{(1)}_k+Z_{-p_1(k)}\|_q+\|S^{(2)}_k+Z_{p_2(k)}\|_q
 \le C_q k^{(1-\omega)/2}\log^P(2+k)
 \qquad(1\le q<\infty).
 \tag{A6}
$$
Here $Z_j=H_j-H_0-dj$. In particular the difference of the variances compared in either projection is $O(k^{1-\omega/2}\log^P(2+k))$. We have (U3) with $\eta'=\min(\eta,\omega/4)$ by stationarity as in 74. This includes the unconditional two-sided bound on adjacent covariance for every pair of lengths.

The bounds on the two axis second moments and (PF14),(PF2) in [20](../20-profile/proof.md) give the maximal estimates of 74 at all fixed orders. They also give
$$
 \Lambda_a(k)\asymp\sqrt k,\qquad A_h\asymp\sqrt{w_h}
 \tag{A7}
$$
by (S6) and (PF4). The constants apply also in the reflected orientation. From the two axes we have (U6). The smooth tests in §2 of 74 use (S5),(U4),(U6) and (M2), each now available with uniform estimates. No sign restriction on $d$ is used in (U9)–(U11). In particular $-d\psi_{j-1}/\sqrt n$ gives the same $d^2$ term for either sign. The approximation and tightness arguments in §3 there now apply, taking $q>2/\omega$ in (A6) for the last maximum. Its probability bound has factor $n^{1-q\omega/2}\log^{Pq}(2+n)$, which tends to zero. This proves (U2) with the two rates in (A1).

**Shape.** Write $\rho(d)=v(d)/(1-v(d))$. In the variables of (E1) we have
$$
 G'(\rho(d))=a(d),\qquad \mathfrak b(a(d))=b(d),\qquad
 f'(v(d))=a(d)-\mathfrak b(a(d)).
$$
The map $d\mapsto a(d)=\max_v(f(v)+(1-v)d)$ is increasing and Lipschitz with constant one, and strictly increasing on every compact interval since its contacts stay away from one. The map $\mathfrak b(a)=\max_x(G(x)-a x)$ is Lipschitz on compact horizontal mean intervals since the contacts $x$ are bounded. These statements hold also on intervals containing $d=0$, before using uniqueness.

On each of the two signed compact intervals in the theorem, for $s>0$ small and $a=a(d)$, take the first dyadic $h$ with $s_h=A_h/h\le s$. We have $c s\le s_h\le s$ by (E1) including one-step comparison, and $h\ge1/(4s)$ since $A_h\ge1/4$. Thus (A3) gives an upper bound on $\ell_a(s)$ and (A7) gives the lower one,
$$
 c s^{2/3}\le \ell_a(s)\le C s^\omega .
 \tag{A8}
$$
Indeed $\ell_a(s)\asymp w_h/h$ by (E1) and convexity of the deficit towards a contact. We have $s_h^{-1}\le C A_h w_h\le C w_h^{3/2}$ from (E1) and (A7), so $\ell_a(s_h)/s_h\ge c w_h^{1/2}\ge c s^{-1/3}$. This yields the first inequality. For $d,d'$ in the same interval, the cost $\psi_{a(d)}(\rho(d'))$ is at most $C|d-d'|$ by the bounded contact ratios and the Lipschitz estimates. Thus $|\rho(d)-\rho(d')|\le C|d-d'|^\omega$ by (A8), with large differences absorbed by boundedness. Passing to $v$ costs only a constant.

For $x<y$ in a compact contact range with the two slopes of the same sign in the $d$ variable, put $u=G'(x)-G'(y)$. If $u>0$, the midpoint $a$ of the two horizontal slopes also corresponds to a $d$ in that signed interval. The supporting inequalities for $G$ at $x$ and $y$ show $\ell_a(s)\le y-x+4s/u$. For small $y-x$ take $cs^{2/3}=2(y-x)$ in (A8), which gives $u\le C\sqrt{y-x}$. The bound also holds for $u=0$ and for larger separations. Passing to $f'$ uses $x=v/(1-v)$ and $a\mapsto a-\mathfrak b(a)$ with uniform Lipschitz constants on the compact ranges. On any given compact subset in the statement these arguments apply on the two signed parts separately, using the minimum and maximum of $|d|$ there. By continuity of $f'$ the two compact parts are at a positive distance if both are nonempty. This proves both shape assertions.

**Diffusivity.** Couple the two deterministic labels $d,d'$ on the same weights as in [01](../01-moments/proof.md). For $d<d'$ the direction $v(d)$ is larger. In $J_j$ one adds a horizontal increment and subtracts a vertical increment based at possibly different vertices. They move monotonically in opposite senses, so $J_j(d')\ge J_j(d)$ almost surely. The first absolute moment of the difference equals $d'-d$. Interpolating with the uniform fourth norm in 01 gives
$$
 \|J_j(d')-J_j(d)\|_2\le C |d'-d|^{1/3}.
$$
For $0<|d'-d|\le1$ the same bound holds after centering. Summing in second norm and using (A5) to bound both centered sums by $C\sqrt k$, we obtain
$$
 |D(d')-D(d)|\le C k^{-\eta}+C\sqrt k |d'-d|^{1/3}.
$$
Choosing $k=\lceil |d'-d|^{-1/(3(\eta+1/2))}\rceil$ gives the claimed positive exponent. Boundedness covers larger differences. This completes the proof.

**Scope.** These estimates concern one fixed deterministic slope at a time with common bounds on compact ranges separated from zero. In particular they imply Hölder continuity of the two axis rates there. They make no assertion about a common almost sure event over all slopes. The sharper exponent below $1/4$ in (B4) does not follow from (A5)–(A6).
