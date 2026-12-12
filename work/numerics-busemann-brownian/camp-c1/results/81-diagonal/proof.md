# The Brownian limit in every interior direction for uniform weights

Take independent uniform $[0,1]$ vertex weights in directed last-passage percolation on $\mathbb Z^2$. Each step is $e_1$ or $e_2$. Let $L(x,z)$ omit the terminal weight and let $g$ be the shape, $f(v)=g(v,1-v)$. For $d\in\mathbb R$ put
$$
 b(d)=\max_{0\leq v\leq1}\{f(v)-dv\},\qquad a(d)=b(d)+d .
$$
A maximizer is called a contact. For fixed $0<v<1$ take $B$ to be the point-to-point limit of $L(x,z)-L(y,z)$ in direction $(v,1-v)$, $\mu=\nabla g(v,1-v)$ and $S_i(k)=B(0,k e_i)-k\mu_i$, $V_i(k)=\operatorname{Var}S_i(k)$. The stationary layer is $H_j(t)=B((-j,j-t),0)$. Write $V(k)=\operatorname{Var}(H_k(0)-H_0(0))$.

**Theorem 1. Proved at author level.** The shape $f$ is strictly concave with locally $1/2$-Hölder derivative on $(0,1)$. Every $d\in\mathbb R$ has a unique contact $v(d)\in(0,1)$, and $\mu=(a(d),b(d))$ there. For each fixed $d$ the limit defining $B$ exists almost surely simultaneously for all $x,y$ and all sequences of endpoints tending to infinity in this direction. There is a finite $D(d)\geq d^2$, strictly positive also at $d=0$, such that with
$$
 \sigma_1^2=(1-v(d))D(d),\qquad \sigma_2^2=v(d)D(d)
 \tag{Z1}
$$
one has in $D([0,1],\mathbb R^2)$ with the $J_1$ topology
$$
 \left(\frac{S_1(\lfloor nt\rfloor)}{\sqrt n},
       \frac{S_2(\lfloor nt\rfloor)}{\sqrt n}\right)_{0\leq t\leq1}
 \ \Longrightarrow\ (\sigma_1 W_1(t),\sigma_2 W_2(t))_{0\leq t\leq1}
 \tag{Z2}
$$
for independent standard Brownian motions $W_1,W_2$. Both $D$ and $v$ are locally Hölder on $\mathbb R$. On each compact interval of $d$ there are $c,C,\eta>0$ such that $c\leq D(d)\leq C$ and, for all integers $k,m,n\geq1$ and $i=1,2$,
$$
 \begin{split}
 |V(k)-V(k-1)-D(d)|&\leq C k^{-\eta},\\
 |V_i(k)-k\sigma_i^2|&\leq C k^{1-\eta},\\
 |\operatorname{Cov}(S_i(m),S_i(m+n)-S_i(m))|
     &\leq C(m+n)^{1-\eta}.
 \end{split}\tag{Z3}
$$

For $d=0$ the contact is $1/2$ by symmetry, so both variance rates equal $D(0)/2$. The conclusion applies to each fixed interior direction since $d=f'(v)$ is finite there.

Existence, the means and the regularity of the derivative are in [78, Sections 1–5](../78-uniform/uniform.pdf) at every interior direction. Away from zero, [76](../76-directions/proof.md) and [78](../78-uniform/uniform.pdf) give the remaining conclusions. We extend the proof of [76, Sections 1–2](../76-directions/proof.md), including the record argument in [65](../65-records/scales.md) and the comparison of [73](../73-martingale/proof.md). We specify below the changes that make it uniform on compact intervals containing zero. For the tests and projections we use [78, Section 9](../78-uniform/tex/criterion.tex).

The lower estimate of [80, (LC1)](../80-contraction/proof.md) allows a logarithmic loss. Between dyadic exponents a fixed fraction apart, this loss is smaller than the increase that supplies the records. On each record the earlier argument uses estimates in the cost units of that record. Thus it gives power convergence. The same lower estimate then excludes a zero limit.

## 1. Records and directions

Fix a compact interval of $d$, enlarged if necessary to contain its reflection and zero. Throughout this proof constants are uniform on the interval, with the additional dependence on fixed test parameters in the estimates cited. The means and all contacts are in compact subintervals of $(1/2,\infty)$ and $(0,1)$ respectively by [78, Sections 2 and 5](../78-uniform/uniform.pdf). For the moment take any contact $v$, and write $\rho=v/(1-v)$ for the ratio and $a=a(d)$ for the horizontal label. Let $A_h,w_h$ be the cost and width at $a$ of [19, (TU1)](../19-tilts/basic.md), as in 80. At $h_j=2^j$ write $F_j=A_{h_j}$, $W_j=w_{h_j}$, $\bar W_j=\max_{i\leq j} W_i$ for $j\geq0$, using nonnegative indices. By (LC1) and the upper estimate in [78, Section 5](../78-uniform/tex/match.tex),
$$
 c(1+j)^{-4}\sqrt{W_j}\leq F_j\leq C\sqrt{W_j},\qquad
 W_j\geq c\,2^{j/2}.
 \tag{Z4}
$$

Use the record condition (E2) in [65](../65-records/scales.md). In particular indices of the running maximum of $F_j/\bar W_j^\lambda$ for $0<\lambda<1/3$ give such records, by (E3) there. The relative estimates (E1),(E4)–(E8),(E13) and [the comparison with nearby velocities (E15)](../65-records/tilts.md) hold on the full compact label range. They do not use (E9). For fixed $\lambda$, let $u$ be the last such index at or before $m$. Apply (E8) at $u$, with its exponent $\eta_0>0$. Since $\bar W_j\asymp W_j$ by (E1), we have
$$
 c2^{\eta_0(m-u)}\leq W_m/W_u,\qquad
 c(1+m)^{-4}(W_m/W_u)^{1/2}
 \leq F_m/F_u\leq C(W_m/W_u)^\lambda.
$$
Thus $m-u\leq C\log(2+m)$. For $p\geq m$, applying (E8) from $u$ to $p$ and (E1) from $u$ to $m$ gives
$$
 \log_2(\bar W_p/\bar W_m)\geq\eta_0(p-m)-C\log(2+m).
$$
The running maximum of $\log_2(F_j/\bar W_j^\lambda)$ through $m$ is at most $(1/2-\lambda)\log_2\bar W_m+C$. At $p$ its value is at least $(1/2-\lambda)\log_2\bar W_p-C\log(2+p)$. Each increase is bounded by (E1). Therefore every fixed band $[\lambda_1 N,\lambda_2 N]$ with $0<\lambda_1<\lambda_2$ contains at least $c(\lambda,\lambda_1,\lambda_2) N$ records for large enough $N$.

Apply (E5) at $h_u$, with earlier height one, to obtain $W_u/2^u\leq C2^{-\kappa u}$. Since $u\geq m/2$ for large $m$, (E1) and dyadic rounding give some $0<\omega<1/4$ with
$$
 w_h\leq C h^{1-\omega},\qquad A_h\leq C h^{(1-\omega)/2}\qquad(h\geq1).
 \tag{Z5}
$$
Write $G(x)=g(x,1)$ and let $\ell_a(s)$ be the length of the sublevel interval $ax+b(d)-G(x)\leq s$, $x\geq0$. By (E1) its length at $s=A_h/h$ is at most $C h^{-\omega}$. This interval contains every contact ratio, proving uniqueness and thus strict concavity.

Also $\ell_a(s)\leq C s^\omega$ for small $s>0$. Take the first dyadic $h$ with $A_h/h\leq s$, so that $A_h/h\asymp s$ by (E1) and $h\geq c/s$. Use convexity of the deficit toward a contact to enlarge the sublevel by this bounded factor. For two labels $d,d'$ the deficit of $\rho(d')$ at $a(d)$ is at most $C|d-d'|$ by boundedness of the contact ratios and the Lipschitz bounds on $a,b$ in their defining formulas. This gives the stated Hölder continuity of $v$.

## 2. The measure comparison at records

Let $\mathcal D_{ij}$ be the measure of [63, (S1)–(S2)](../63-shift/proof.md) at the current label. We show that there are $0<\eta_0'<1/2$ and $C$ uniform on the compact interval and a number $\delta(d)\geq0$ for each $d$ such that, for $i<j$ and $k=j-i$,
$$
 \left|\mathcal D_{ij}\left(F\left(b_0+\sum_l c_l Q_l\right)\right)
      -\delta(d)\,\mathbb E F\left(b_0+\sum_l c_l H_l(0)\right)\right|
      \leq C k^{-\eta_0'} .
 \tag{Z6}
$$
Here $Q$ is the terminal profile in the displaced experiment, $F$ is bounded by one with Lipschitz constant at most one, $b_0\in\mathbb R$ and $c_l$ is any finitely supported real sequence with $\sum_l c_l=0$ and $\sum_l|c_l|\leq k^{-1/2}$. We extend the proof of [76, Section 2](../76-directions/proof.md), using (Z4) in place of (A2) and (Z5) in place of (A3).

**Arm estimates.** Let $n\leq k\leq n^2$, $N=\lfloor\log_2 n\rfloor$, and fix $0<\gamma<\omega/8$. Use the annulus test of [66, (G1)–(G7)](../66-bands/proof.md) with distant relative error $n^{-\gamma}$, $m_c=\lfloor\gamma N\rfloor$ and $r\leq\gamma N/2$. The velocity offsets in (G4) come from (E15) at a record for the smaller exponent $\lambda$ there. The comparison rays have the required tail by [20, (PF16)](../20-profile/exits.md) at the auxiliary labels. The distant relative slope at the end of propagation in (G5) is at most $32 n^{-\gamma}$. This contradicts the slope lower bound from (G4), since by (Z4) for $j\leq m_c$ one has $W_j/2^j\geq c n^{-\gamma/2}$. In (G6)–(G7) every $p>m_c$ has $p\geq2r$ and the deterministic loss from the gaps of the weaker records is at most $4\lambda(m_c+1)/\xi$ as in Section 5 of 66. The independent annulus tests have the same stretched exponential bounds (G3). Thus the conclusion (G2) holds with the exceptional count and probability there on this range.

For [66, Corollary 2](../66-bands/application.md) consider the same paths, including the two displaced winners and the earlier ordinary paths. Altering one predecessor layer costs at most a fixed power of $\log n$ outside an event smaller than any prescribed inverse polynomial after the union over the prescribed box, by the unit tails. Use $n^{\gamma/2}$ in (G9) in place of $n^{1/100}$ by the maximum bounds of 78, Section 5, on both axes. For $\tau\geq n/4$ within the stated polynomial range, suppose the excursion $Y$ relative to the line through the terminal exceeds $\tau^{1-2\gamma}$. Then $Y/w_\tau\geq c\tau^{\omega-2\gamma}$. With $y\leq Y$ the endpoint excursion, (LC1) gives
$$
 \frac{n^{\gamma/2}\sqrt{1+y}}{A_\tau Y/w_\tau}
 \leq C n^{\gamma/2}\log^4(2+\tau)\sqrt{w_\tau/Y}
 \leq C\log^4(2+n)n^{-(\omega-3\gamma)/2}=o(1).
 \tag{Z7}
$$
This contradicts (G8)–(G9). The line through the starting point costs at most twice the excursion. Since $2\tau^{-2\gamma}<n^{-\gamma}$ for large $n$, the revised distant test holds. The estimates survive the polynomial union over the source positions and times by increasing the prescribed inverse power in the ordinary probability bounds.

**Scores at a record.** In [67](../67-kernels/regularity.md) the scale ratios are (E1),(E5) and the earlier record choice is (E13). The spatial bound (K7) uses the stationary moment and exit bounds in 20 on compact sets of labels, and $|d'-d|\leq C|a'-a|$ for nearby labels by the contact ratio bounds. There is no lower bound on $|d|$ in these steps. The [density estimates](../67-kernels/whole-proof-check.md) use the same negative score estimates at records and work in units of $A_T$. All the velocities are bounded away from the endpoints. This gives (K1)–(K16) with the same uniformity.

In [68, (C1)–(C5)](../68-counts/proof.md), use the count of records in Section 1 and $W_j\geq c2^{j/2}$ for (C4). At a record $T$, with $W=w_T,A=A_T$, the proof of the strict deficit (C6) compares two starts at a shift $l=\lfloor(1-v)r\rfloor$ with $r\leq\epsilon W$, for fixed small $\epsilon>0$. The choice of $r$ maximizing the normalized expected horizontal maximum up to that cutoff gives $r\geq c_\epsilon W$ and a first norm at least $c (r/W)^\beta A$ with $c$ independent of $\epsilon$, by [26, (NL1)](../26-records/tails.md) and (E2) as in (C7). Here $\beta<1$ is the relative power of (E1). In passing to the antidiagonal the error in first norm is at most $C(1+A_l)$ by (PF16) at the rounded contact. By $W\geq c\sqrt T$, (Z5) and (LC1),
$$
 \frac{1+A_l}{A}\leq C W^{-\omega/2}\log^4(2+W)=o(1).
 \tag{Z8}
$$
Thus (C7) gives the strict deficit by choosing $\epsilon$ first and then $T$ large, as required for (C6). The shorter-record count (C8) uses just the earlier relative powers.

The separation proof [69](../69-separation/proof.md) and the construction of prescribed scores [70](../70-routing/STATUS.md) use the preceding uniform estimates at the record and the earlier records, including (C6). In particular the subsequence argument for separation uses two independent arrays with the same deterministic slope at each size. A failure of uniformity produces such a sequence with a fixed positive failure threshold. The compactness, the bound on deterministic paths from the strict deficit, and the disjoint occurrence comparison still give the contradiction in [69, Sections 3–5](../69-separation/proof.md). The parameter choices for the prescribed scores use $W/T\to0$ and fixed relative powers. They apply uniformly.

**Reports and density ratios.** Use exactly the two bands (A4) in [76](../76-directions/proof.md),
$$
 [\gamma N/4,9\gamma N/20],\qquad
 [\zeta N,9\zeta N/5],\qquad 0<\zeta<\gamma/16 .
$$
The first contains at least $cN$ records after the fixed thinning of [71, Section 2](../71-history/setup.md), by the record count and (E5). The second has the corresponding bound with a constant allowed to depend on $\zeta$. On both bands $T_i/W_i\leq C\sqrt{T_i}$ by (Z4). The velocity rounding error in (H2) is thus at most $C2^{(9\gamma/40-\gamma/4)N}=o(1)$. All grids and the exact translation of the principal grids apply. For each fixed $\zeta$ the smallest cost in these bands is at least $c n^{\zeta/4}/\log^4(2+n)$ by (Z4). Thus the unit errors in (H18) are negligible. The full-exterior bound (H22) uses the upper relative power $\beta<1$ of (E1), and the probability estimates for the reports use the revised arm bound and the preceding separation and score estimates. The loss counts are still an arbitrarily small fixed fraction of the levels. The meeting and source age cutoffs in (H4) are available from (C4) and [64, (L5)](../64-lift/proof.md).

The comparisons (O19),(O21) of [72](../72-overlap/whole-proof-check.md) now use those bounds and the same rules on the two arrays. In applying [70, Proposition 4](../70-routing/meeting.md) inside a larger common region use the enlargement in [78, Section 22.1](../78-uniform/tex/hidden.tex). The lower-score competitors stay within the original region, and the bounds on all other competitors hold in the product realization. Hence the test also works for winning paths known to stay within the larger common region when the data agree there. All overlap parameters for the principal band are fixed independently of $\zeta$. The estimates for large radii when the levels have variable gaps are those of [71](../71-history/whole-proof-check.md) and [72](../72-overlap/whole-proof-check.md), with truncation as in those proofs.

In [73, (M10)–(M11)](../73-martingale/proof.md) the two independent ordinary experiments compare lengths at the same slope. The positive lower bound on the number of principal levels divided by $\log n$ and the overlap constant are uniform, so the exponent $\eta_1>0$ can be taken uniform before choosing $\zeta$. Fix $\zeta<\min(\gamma/16,\eta_1/48)$. The stop on the finer band costs at most $C n^{27\zeta/5}$ for $T_i^2 A_i$ by $A_i\leq C T_i$. The bound $n^{6\zeta}$ absorbs this. The two ratios and their martingale estimate therefore give (M1) with a positive power. In removing the unobserved weights in (M13)–(M14), take $n=k$ and use $4T_0/\sqrt k\leq C k^{9\gamma/20-1/2}$. This and the unit increment bounds for the changed layer give (M2), which is (Z6). This proves the comparison without using a positive limiting variance.

## 3. The limiting rate and the functional limit

Apply (Z6) with the constant one. By (LC2) this gives the first line of (Z3) with $D(d)=d^2+2\delta(d)$ and exponent $\eta_0'$. Boundedness above follows by the unit bound at $k=1$. Choose one $k_*$ sufficiently large that
$$
 C k_*^{-\eta_0'}\leq \tfrac12 c\log^{-8}(2+k_*),
$$
where the right-hand constant is from (LC1) on the full compact interval. The first line of (Z3) then gives $D(d)\geq c\log^{-8}(2+k_*)/2$ throughout the interval. In particular the variance first differences on the antidiagonal are uniformly bounded below by a positive constant, using (LC1) also at the remaining bounded lengths.

The lower bound now improves (LC1) to $A_m\geq c\sqrt{w_m}$ by the last paragraph of [80](../80-contraction/proof.md), since $V(k)\geq c k$. Thus the hypotheses used for the characteristic-leg estimate of [78, Section 9](../78-uniform/tex/criterion.tex) hold also at zero slope. Specifically, the normalized path and height estimate in [78, Proposition 5.1](../78-uniform/tex/match.tex) applies by the improved lower bound, and (Z5) gives the upper power on width. With $Z_j=H_j(0)-H_0(0)-dj$, for every fixed $l\geq1$ this yields
$$
 \|S_1(k)+Z_{-\lfloor(1-v)k\rfloor}\|_l
  +\|S_2(k)+Z_{\lfloor v k\rfloor}\|_l
       \leq C_l k^{(1-\omega)/2}.
 \tag{Z9}
$$
Indeed the two centered differences on the left are increments with displacement $k(v,1-v)+O(1)$ by additivity. Summing the first differences gives $V(k)=D(d)k+O(k^{1-\eta_0'})$. By Cauchy–Schwarz and (Z9) the variance cost in projection is $O(k^{1-\omega/2})$. The second and third bounds of (Z3) follow with $\eta=\min(\eta_0',\omega/2)$ by stationarity and the adjacent variance identity.

The smooth test proof of [78, Section 9](../78-uniform/tex/criterion.tex) uses the transport identity (6.4), the estimate (Z6) and the uniform axis moments of Sections 2 and 5 there. These are all available here. In the characteristic function equation the term coming from the mean has coefficient $d^2$ and the term from the two orientations of the pair has coefficient $2\delta(d)$. The argument never divides by $d$. Thus the normalized two-sided process $Z_{\lfloor nt\rfloor}/\sqrt n$ on $[-1,1]$ converges to a two-sided Brownian motion with independent sides, each with rate $D(d)$. Taking $l>2/\omega$ in (Z9) makes the maximum of the projection errors through $n$ divided by $\sqrt n$ converge to zero in probability by the union bound. The left side of the two-sided limit at speed $1-v$ and the right side at speed $v$, both negated, give (Z1)–(Z2).

Finally for two deterministic labels $d<d'$ use their point-to-point limits on the same weights. The unit antidiagonal increments are nondecreasing in $d$ by the crossing comparisons of [78, Section 5](../78-uniform/tex/match.tex). Their first norm difference is $d'-d$ and their fourth norms are bounded. As in Section 9 there, compare the two $V(k)/k$ using the second norm after interpolation. The sum of the centered unit differences has second norm at most $C k |d'-d|^{1/3}$ when $|d'-d|\leq1$. Hence
$$
 |D(d')-D(d)|\leq C k^{-\eta_0'}+C\sqrt{k}\,|d'-d|^{1/3}.
$$
Taking $k=\lceil|d'-d|^{-1/3}\rceil$ proves the asserted Hölder bound. $\square$

**Further consequences.** The positive lower bound on $A_m/\sqrt{w_m}$ on compact sets allows the arguments of Sections 7–8 of 78 on those full sets, including the two uniform relative powers for $w_h/w_m$ and local doubling of the image of Lebesgue measure under $G'$. The log loss is no longer needed there. In [79](../79-endpoints/proof.md) the local endpoint limit holds also at $v=1/2$ under the same small-window restriction, with $R_T\asymp w_T$. This does not put the measured spacings of the [Suna profiles](../../checks/suna-profile/analysis.md) within that restriction. At the original $t_*$ the one-sided bound (B4) with exponent below $1/4$ is stronger in that direction than the estimate of (Z3).
