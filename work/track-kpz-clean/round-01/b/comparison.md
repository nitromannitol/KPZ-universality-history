# Round 1 comparison

**Conditional route.** Use the scale estimates of [the synthesis](../../synthesis/01-scales.md), [A](../a/proposal.md) through (MA5) and its application, released §11 from the paragraph “Recovering the profile from the first report” through (11.4), [B](proposal.md) §4 with the replacements below, and [C](../c/proposal.md) through Step 11. All released references here are to the LPP sections at da25e8f. This route still uses the earlier LPP estimates listed below, including (5.1), (6.14) and §7. The history insertion input and the three landscape inputs retain the status stated in the brief. The following checks are mathematical implications. No referee status is claimed.

## The projection and the tangents

**Proved under the synthesis inputs.** In (S4) use $U_0^T$ with the final upward step omitted from the counted vertices, exactly as in (3.3). An entrance at the start of a nonempty suffix is counted there. An empty suffix needs no entrance constraint. The low-score tests thus use disjoint sets of rows despite optimizing over unbounded sets of terminal columns. The supremum variables in (3.17) increase in all weights. The countable product inequality in the proof of (3.8), then truncation, gives the stated conditional means, without dividing the error probability by the small probability of a test. Writing $p_i=\mathbb P(E_i)$, the absolute covariance is at least $p_i$ since the means differ by at least one. The summand in Bessel's inequality is at least $p_i/(1-p_i)$, with $p_i<1$ by the same difference. In the iteration beyond (S4), cite $w_T/w_h\ge c$ from (3.7) and $A^2\asymp w$ for the final incomplete factor. The upper bound in (S2) by itself would not give that inequality.

**Proved under the same inputs.** For the first tangent argument write $u=\psi_p'(z_b)$ so that $\psi_p'(x)=2u$ and $|u|=\delta$. The exact identity
$$
 \psi_b(z)=\psi_p(z)-\psi_p(z_b)-u(z-z_b)
$$
gives the lower bound in (S5) using $\psi_p\ge0$ where $u(z-z_b)\le0$ and the tangent at $x$ elsewhere. At $z=j_H(b)/H$, $H\delta|z-z_b|\le V+3DA$. Also $\mathbb E|R^H_0(j_H(b);b)|\le V$ since $2\mathbb E(U_0^H)^+\le d_H$ by (3.4). This last detail improves the displayed upper estimate after (3.7) and justifies the constant one. The event in (S3) at label $p$ forces the same score at $b$ to be at most $-2A+V$, impossible when $V=o(A)$.

For the second tangent argument take $\epsilon_D$ small enough that $\epsilon_D C_{D+1}<1$ and $x-\epsilon_DW/H>0$ using compactness and $W\le CH$. Integration up to the first boundary of the larger sublevel proves the claimed inclusion. The tilted secant extends past $y$ by discrete convexity with no rounding of $y$. The two sides together give the claimed count $1+4VW/(LA)$. The exterior estimate also has the correct sign since
$$
 \psi_p(x)-\psi_b(x)=\psi_p(z_b)+u(x-z_b)\ge \psi_p(x)/2
$$
by the tangent at $x$ and $\psi_p(z_b)\ge0$.

## A replacement for released §6.5

**Proved under (S1), (3.15), (3.16) and the synthesis derivative bound.** Put $W=w_H$, $A=A_H$, $R=W/H$, $\Delta=A/W$ and $s=A/H$. For $|b-p|\le\gamma\Delta$ we have
$$
 0\le q(b)-q(p)+(b-p)\rho(p)
 =\sup_{x\ge0}\{-\psi_p(x)-(b-p)(x-\rho(p))\}\le C\gamma s.
$$
Indeed $|x-\rho(p)|\le CR(1+\psi_p(x)/s)$ by (3.15) and (3.16). For fixed sufficiently small $\gamma>0$, $|\psi_b-\psi_p|\le C\gamma(s+\psi_p)$ and hence $\ell_b(s)\asymp\ell_p(s)$ by convexity. If $t=A_H(b)/A$, then
$$
 t^2\asymp\ell_b(ts)/\ell_b(s),\qquad
 \min(1,t)\le\ell_b(ts)/\ell_b(s)\le\max(1,t).
$$
This proves $t\asymp1$ and $w_H(b)\asymp W$.

Fix $\sigma\in\{-1,1\}$ and take $b=p-\sigma\gamma\Delta$. On $\{\psi_p\le A_U/U\}$ at $U=KH$ with $K$ a large fixed integer, the derivative deviation is bounded by $CA_U/w_U\le CK^{-\kappa/2}\Delta<\gamma\Delta$. Thus $\rho(b)$ lies outside this interval. Each endpoint lies at least $cw_U/U\ge c_K R$ from $\rho(p)$ by the derivative bound and (S1). The contacts are interior and singletons since $w_h/h\to0$. Their velocities vary continuously by compactness and uniqueness. The map $\rho\mapsto\rho/(1+\rho)$ has derivative bounded below on this compact set. It follows that $\sigma(v_b-v_p)\ge c'R$. Choose $0<\varepsilon<\min(\kappa/4,1/10)$ and intermediate labels $b_l$ with
$$
 q_l=\sigma(v_{b_l}-v_p)=c'(1+2^{-\varepsilon l})R/3 .
$$
This gives (6.27). By (S1) at $b_l$, $w_{2^lH}(b_l)\le C2^{(1-\kappa)l}W$, giving (6.28). This avoids (6.26), the measure selection and any use of the first inequality of (6.15). In (6.24) one may take any dyadic height comparable to $H/(C_1L)^{1/\kappa}$ below that number, with $C_1$ sufficiently large. Then retain the concatenation proving (6.25).

## Check of A through (MA5)

**Proved under A's stated inputs.** At the two cuts in Lemma 1 each pair of distinct representatives is disjoint on at least one side, because two meetings would force agreement. The two ranks therefore separate all representatives. In Lemma 2 the arrival weight on the first cut belongs to the preceding piece and enters neither the increasing test nor the resampled coordinates. In applying (MA2), drop the restriction of disjointness only after the product inequality. In Proposition 2 one can choose $M$ comparable to $r^b$ with $b>4a+6$ using (S1) and any integer height $H$ comparable to $Tr^{-b}$. Then $r^aA/A_H\le Cr^a\sqrt M=o(Mr^{-a})$. This removes the need to select this height by (6.24). This check uses exact geodesics in §10.4. It gives no extension of (MA2) to paths with a positive deficit.

At the last principal report the discarded measure is the positive part of $\nu-L\mathbb P$. Its projection may charge singular refinements of an ordinary parent. The integral of the discarded child density over *all* child reports is $a_j^0 e_j$ at almost every such parent. That is the required error when using (MA4). On passing pairs the absolute value must be taken before discarding the bad visible data and thinning the threshold law. After thinning one may move it outside the integral and sum. This order keeps a lower bound and uses the same scalar $B_*/A_*$ in both experiments. The common reference paths must work for all hidden fillings as required in A, with the visible threshold of §§10.5–10.6. The martingale increment cross term vanishes by conditional independence of the two ordinary refinements. Counting visited indices in jumps of length $l$ gives at least $m/l$ visits to passing pairs. The stated rate then leaves the polynomial margin needed in (11.1). This check does not use the optional density supplement.

## The only part of B needed after A

**Proved under the following imports.** Keep Proposition 4.1, (4.7), (5.1), (S1), §7.2 and Proposition 11.1 as obtained after A. Keep “Hölder continuity in the slope” in §11.2 and Proposition 11.2, (11.4). The lower bound in (5.1) gives $\delta(d)>0$ uniformly on compact intervals by fixing $k$ large in $q_k=\delta(d)+O(k^{-\rho})$. This yields $D=d^2+2\delta(d)>d^2$. Insertion alone only supplies a positive lower bound for $D$. The directional comparisons in §11.2 are for two fixed labels at a time. They require no simultaneous event over the label interval.

For the layer kernel $K^d$ put $W=w_T(p(d))$, $A=\sqrt W$ and $j$ the nearest station to $v(d)T$. All constants below are uniform on compact slope intervals. For each fixed $B_0$, every pair of stations $i,j$ and large $T$,
$$
 \mathbb P\{|K^d_{0,T}(i,j)|>zA\}\le Ce^{-cz}
 \quad (|j-i-v(d)T|\le B_0W,\ z\ge1).
 \tag{BC1}
$$
The pair communicates by $W=o(T)$. With $y=j-i$, $m=T-y+1\asymp T$, the row displacement satisfies $|y-\rho m|\le CW$. By (6.25) with $H=2T$ and (S1), $a_m(y)\le CA$. Thus $\mathbb E|R_0^m(y)|\le a_m(y)+2d_m\le CA$. The lower tail follows from (3.5) and the bounded correction $R=K^d+W_i(0)-b(d)$ of §7.1. The upper tail follows from (7.3). This is the proof in §7.2, paragraph “A prescribed pair of sites”, retaining the exponential tail. It supplies all uses of (11.9) here and in C. For the terminal $j$ above, (7.3) also gives
$$
 \mathbb P\{\sup_i[K^d_{0,T}(i,j)/A+c|i|/W]>z\}\le Ce^{-cz},
$$
since the diameter dominates $(|i|-1)/W$.

Use (B6) verbatim by stationarity with an independent future as in §12 after (12.1). In (B7) use $i=0,W$ as the two tested starts of (BC1). For every sufficiently small $|z|$, the linear tilt uses at most half the penalty. For the centered stationary row at $e=d+z/A$, on $rW\le |i|\le 2rW$ the probability that $|Z^e_i|/A$ ever exceeds $u+c_0r$ is at most $C\exp[-c(u+r)/\sqrt r]$ by (4.3), for each fixed $c_0>0$ and $r\ge1$. The same holds for the comparison Brownian motion. Using (4.3) also on $|i|\le W$ and summing over dyadic $r$ gives bounded fourth moments of the maxima and localization outside $LW$ with error $Ce^{-c\sqrt L}$ by the zero trial. Cauchy–Schwarz gives this error also in second norm with a smaller $c$. Apply (11.4) to the restricted maximum conditionally on the slab with $n=\lfloor LA^2\rfloor$ and $L=\log^4(2+A)$. After division by $A$ the error is $CA^{-2\gamma'}(1+L)^{1/2}$. The change of Brownian coefficient costs $CA^{-\nu}\sqrt L$ for a local Hölder exponent $\nu$ of $\sqrt D$.

In B §4b the clipped interval can now be $[-2,2]$ since the trials are at $0,1$ in units $A^2$. In §4c use $\sqrt{w_{2T}/w_T}\le C$ and $\sqrt{w_T}\to\infty$ from (S1) for the first dyadic crossing. The remainder of (B7), (B8) and the distributional argument apply verbatim. The last sentence locating $c_T$ is redundant here. These changes use no part of B §§1–3, released §11.4 or §11.5. They give $b''>0$, local Hölder continuity, $-f''(v)=1/b''(d)$, $A_T^d\asymp T^{1/3}$ and $W_T\asymp T^{2/3}$. The test at nearby slopes in (B6) remains essential to this proof. C Step 5 alone uses the test at one slope.

## Inputs and checks for C

**Conditional on the preceding route and C's three reference inputs.**

* Step 1 uses §3.1, Lemma 3.1, Proposition 4.1, the variance calculation above, B §4 and (7.1)–(7.2) at fixed radius. No further record argument is needed. The dyadic short-connection bound uses the simultaneous, fixed-radius stretched exponential estimate in Proposition 7.1, including variable time cuts.
* Steps 2–4 use (BC1) uniformly near the chord slope and $\lambda\beta^2=2\alpha$, $\beta D=2\alpha^2$ in C, with DOV22 and the exponential approximation from DV26 in C's conventions. In (C2) all five durations stay positive. Take the threshold in Step 3 to be a small constant times $a$ to absorb the duration-two scale and all fixed multipliers. For the lattice couplings round the two times consistently and interpolate only in space on these cuts. Compact convergence and the vanishing mesh justify the resulting sections. This avoids asking the coupling to localize paths at different cut times. Reflected reversal for the reference field can also be obtained by reversing exponential LPP, using finitely many endpoints at a time and the negligible endpoint corrections. Composition simultaneously over spatial arguments for each fixed triple of times suffices in the subsequent steps.
* Step 5 uses (4.3), (11.4) and the row recursion at the fixed $d$, plus the elementary exponential update. The crossings proving (C3) ensure feasibility of both switched pairs, even for a maximizing start on the boundary. The order of limits is first lattice size, then $R$. Step 6 needs only (C1), unit-box estimates, composition, stationary increments, reversal and independent slabs. The two tilted laws agree asymptotically on empirical averages because the expected absolute log ratio under the input tilt is bounded independently of the number of blocks.
* Steps 7–8 use T4, independent input increments and Step 6. The cut at $p-g$ separates the previous data from a run at $p$ because the last observed changes are through $p-2g$. The outgoing increment is not used to choose the end of a run. Thus the replacement can sum unconditioned errors over all possible starts and ends. In Step 9 the outward increments on opposite sides of $x$ are independent even when zero lies on one side. Conditional negative correlation and the two independent barriers give joint cost $C\eta^4$. The exponent $(3/10)(2+18/5)-3/5=27/25$ leaves a summable error over $T/h$ steps.
* In Step 10 the two suprema decrease, hence the positive lengths increase. The negative right derivative includes equality at $\max_i(l_i-B(x_i))=0$ and excludes equality at $\max_j(v_j+S_TB(y_j))=0$, as written. Step 11 still requires DZ25 Theorem 1.3 and (6) in C's conventions to identify joint laws. The diagonal specialization still uses DV26 Theorem 6.8. The preceding checks do not independently verify those references.

**Scope.** The comparison gives a shorter conditional joint route and precise additional estimates for the insertion of B §4. No failure of (S4), (S5), (MA1)–(MA5) or C Steps 1–11 was found under the stated imports. The checks above concern the main proposals only.
