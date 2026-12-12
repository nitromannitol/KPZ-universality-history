# A Brownian limit for the current after subtracting the linear response

Use [the independent uniform model and (DO1)](predictors.md) with $\beta=1/2$, $p\in J_0$. Thus $c_0\sqrt n\leq\mathbb E|S^u[0,n)|\leq C_0\sqrt n$ for every $u\in J$ and every $n\geq1$. Write $\rho=\rho(p)>0$ and $\mu=(p,\mu_2)$ for the contact ratio and support coefficients. Define
$$
 \begin{aligned}
 X_{i,t}&=B^p((i,t),(i+1,t))-p,\qquad
 J_{i,t}=B^p((i,t),(i,t+1))-\mu_2,\\
 X_i&=X_{i,0},\qquad J_i=J_{i,0},\qquad
 Y_i=J_i+\rho X_i .
 \end{aligned}
$$
Here $J$ as an interval is distinct from the centered vertical increments $J_i$. The sign of the linear term in $Y$ comes from $d\mu_2/dp=-\rho$ by uniqueness of the contact in [Theorem 21](balanced.md). Denote by $P_n(Z)$ the path linearly interpolating $n^{-1/2}\sum_{i=0}^{k-1}Z_i$ at $k/n$, $0\leq k\leq n$.

**Theorem 32. Conditional on (DO1) with $\beta=1/2$, author proof pending check.** There are constants $\delta>0$, $C<\infty$ such that for all $p\in J_0$, integers $T\geq1$, $j\in\mathbb Z$, with $W=w_T(p)$ and $\mathcal F_T$ the weights at and above row $T$,
$$
 \begin{aligned}
 \|\mathbb E[Y_0\mid\mathcal F_T]\|_4&\leq C W^{-1/2-\delta},\\
 |\mathbb E Y_0Y_j|+|\mathbb E Y_0 X_j|
        &\leq C(1+|j|)^{-1-\delta},\\
 \sum_j\mathbb E Y_0 X_j&=0,\qquad
 0<c\leq \tau_p^2:=\sum_j\mathbb E Y_0Y_j\leq C .
 \end{aligned}
 \tag{DU1}
$$
For each fixed such $p$ the path $P_n(Y)$ converges in law in $C[0,1]$ to $\tau_p B$ for standard Brownian motion $B$. More precisely along every sequence for which $P_n(X)$ converges in law to $Z$,
$$
 (P_n(X),P_n(Y))\ \Longrightarrow\ (Z,\tau_p B)
 \quad\text{with $B$ independent of $Z$}.
 \tag{DU2}
$$
Such sequences exist by [(MV38)](../moments/linear.md) or [(DR1)](linear.md). At the law and means considered here, $P_n(J)$ thus has subsequential limit $\tau_p B-\rho Z$ on the same sequence. The process $P_n(J)$ uses vertical increments indexed by horizontal position on a single row.

The cancellation in the first line of (DU1) is central. Horizontal prediction has size $W^{-1/2}$ in second norm [by (DQ1)](spectral.md). The predictors at bounded offsets from the characteristic line change little under translation through a moderate number of rows. We average along that line, using the cocycle identity to replace the average by one characteristic height. The upper-row influence on this height has an extra small factor given by the width divided by the number of rows. For the joint limit, each fixed range of lower rows contributes asymptotically independent Gaussian noise to $P_n(Y)$. The same rows contribute only endpoint differences to $P_n(X)$, hence no term in its limit.

## Proof of the prediction bound

**Step 1. Two elementary approximations, conditional on (DO1) with $\beta=1/2$.** Write $U_T Z=\mathbb E[Z\mid\mathcal F_T]$, $b_t=\lfloor\rho t\rfloor$, $H_t(i)=B^p((i,0),(i+b_t,t))-\mu\cdot(b_t,t)$. By [(DQ1)](spectral.md),
$$
 \|H_t(i)\|_q\leq C_q w_t(p)^{1/2}\qquad(t\geq1,\quad 1\leq q<\infty).
 \tag{DU3}
$$
Set $H_0=0$, $w_0(p)=1$. Use the constant $0<\eta<1/2$ in [(DL5)](balanced.md), reducing it if needed. In particular
$$
 w_m(p)\leq C m^{1-\eta},\qquad
 w_m(p)/W\leq C(m/T)^\eta\qquad(1\leq m\leq T).
 \tag{DU4}
$$

For integer $K\geq1$, let $J_{i,t}^{[K]}$ be the maximum for first entrance to row $t+1$ from $(i,t)$ with at most $K$ right steps, subtracting the same terminal reference as in $J_{i,t}$. Explicitly
$$
 J_{i,t}^{[K]}=\max_{0\leq k\leq K}
 \left\{\sum_{l=0}^k\omega_{(i+l,t)}
       -\sum_{l=0}^{k-1}(p+X_{i+l,t+1})\right\}-\mu_2 .
 \tag{DU5}
$$
It agrees with $J_{i,t}$ unless its recovering path uses more than $K$ right steps on that row. By [01, (M1)](../../results/01-moments/proof.md) uniformly for the compact interval of labels and by Hölder,
$$
 \|J_{i,t}-J_{i,t}^{[K]}\|_q\leq C_{q,N} K^{-N}
 \qquad(q\geq1,\ N>0).
 \tag{DU6}
$$
Indeed the truncated value is between $-\mu_2$ and the original. With the row-$t$ weights fixed, (DU5) is Lipschitz in the indicated $K$ increments with each coefficient one.

For $T$ large, $0\leq t\leq T/2$, and any $i$,
$$
 \|U_T X_{i,t}\|_q\leq C_q W^{-1/2},\qquad
 \|U_T J_{i,t}\|_q\leq C_q K W^{-1/2}+ C_{q,N} K^{-N}.
 \tag{DU7}
$$
This follows from [(DO3)](predictors.md), averaging the row-$t$ weights in (DU5) first. The relevant heights are $T-t,T-t-1$ and the widths are comparable to $W$ by (DL5). In using (DO3) for the truncated variable, its expectation differs from zero by at most the error in (DU6).

**Step 2. Translations along the characteristic line, conditional on (DO1) with $\beta=1/2$.** Let $R=\lfloor\sqrt T\rfloor$. For each fixed integer $a_0\geq1$ there are $c_1>0,C<\infty$ with
$$
 \begin{split}
 &\|U_T (X_{b_t+a,t}-X_0)\|_4+
  \|U_T (J_{b_t+a,t}-J_0)\|_4\\
 &\hspace{25mm}\leq C W^{-1/2} T^{-c_1}
 \qquad(0\leq t\leq R,\ |a|\leq a_0).
 \end{split}
 \tag{DU8}
$$

To prove this, take $L=T-t$ and couple the two conditional integrations as follows. For the observable at the origin, integrate using fresh rows $L,\ldots,T-1$ together with the given rows at and above $T$ to produce the boundary profile on row $L$. For the translated observable use the profile on row $T$ shifted by $b_t+a$ columns. Below the two profiles use identical fresh slabs of height $L$, translating the second slab to align the two starts. All fresh weights are independent of the given field and the two fresh slabs shared below the profiles are independent of the boundary integrations. The law of each individual field is the original product law. At the lower edge of the coupled slabs denote corresponding centered horizontal increments by $X_i,\widetilde X_i$, with the coordinates aligned as described. The joint law of the two profiles and slabs after averaging the given field is invariant under horizontal translation.

The difference of the two upper profiles, normalized by their values at any one site, has oscillation on any interval of $m$ columns bounded in $r$th norm by
$$
 C_r (1+m)^{1/r} w_t(p)^{1/2}
 \qquad(1\leq r<\infty).
 \tag{DU9}
$$
Indeed the spatial differences of the two upper profiles differ by the corresponding differences of the characteristic heights between rows $L,T$ with displacement $b_t+a$, up to a choice of sign by additivity. At each fixed site these heights have the bound (DU3) plus the norm of a centered horizontal increment of bounded length $|a|$ by [01, (M1)](../../results/01-moments/proof.md). Use a maximum over that interval. This also covers $t=0$.

Apply [07, (O7)](../../results/07-variation/proof.md) on the shared slab. Exactly as in [Step 1 for (DP12)](decay.md), the number of distinct entrances in the two fields from $0,\ldots,W$ has bounded moments of all orders by [Theorem 25](counts.md), and their maximal distance from $\lfloor\rho L\rfloor$ divided by $W$ has the same property by [(DO4)](predictors.md). Here $w_L(p)\asymp W$. Hence, using (DU9) on the successive dyadic ranges of this distance and Hölder, for arbitrarily large fixed $r$,
$$
 \mathbb E|X_0-\widetilde X_0|
 = W^{-1}\mathbb E\sum_{i=0}^{W-1}|X_i-\widetilde X_i|
 \leq C_r W^{-1+1/r} w_t(p)^{1/2}.
 \tag{DU10}
$$
The same holds at the next row of the shared slab, since the remaining height $L-1$ has comparable width and the upper profiles have not changed.

For $J$ in the coupled fields, apply (DU5) to their common first row and use (DU10) on the next row at each of $K$ sites. Thus the first norms of both tested conditional differences in (DU8) are bounded by
$$
 C_r K W^{-1+1/r} w_t(p)^{1/2}+ C_N K^{-N}
$$
by Jensen and (DU6). By (DU7) their eighth norms are at most $C K W^{-1/2}+C_N K^{-N}$. The ratio $(w_t(p)/W)^{1/2}$ is at most $C T^{-\eta/4}$ by (DU4), including $t=0$ by (DL5). Choose $r$ with $1/r<\eta/16$ and $K=\lceil T^{\eta/128}\rceil$. Interpolation between the first and eighth norms to the fourth gives weight $1/7$ on the first. Since $\eta/128< (1/7)(\eta/4-\eta/16)$, taking $N$ sufficiently large yields (DU8).

**Step 3. The averaged predictor, conditional on (DO1) with $\beta=1/2$.** At large $T$,
$$
 \|U_T H_R(0)\|_4
 \leq C\,T^{\eta/8} w_R(p) W^{-1/2}+C_N T^{-N}
 \qquad(N>0).
 \tag{DU11}
$$
In fact, in the maximum representing $H_R(0)$ restrict the first entrance to row $R$ to columns within $\lceil T^{\eta/8}w_R(p)\rceil$ of $b_R$. The restriction contains the deterministic entrance $b_R$ and by (DO4) changes the value with probability at most $C_N T^{-N}$ for any $N$. The absolute difference is bounded by $|H_R(0)|+C R$ since all weights are nonnegative and the deterministic path has centered score at least $-C R$. By (DU3) this costs the indicated error in fourth norm after adjusting $N$. Average the restricted maximum over rows below $R$ first. It is a function of the centered horizontal increments on row $R$ in that interval with each Lipschitz coefficient at most one, by summation along the boundary to $b_R$. Apply (DO3) at height $T-R$ and use $\mathbb E H_R(0)=0$ to prove (DU11).

The exact identity
$$
 H_R(0)=\sum_{t=0}^{R-1}
 \left(J_{b_t,t}+\sum_{i=b_t}^{b_{t+1}-1} X_{i,t+1}\right)
$$
follows by taking vertical steps and then the indicated horizontal steps. The offsets from $b_{t+1}$ in the inner sum are bounded by a fixed integer since $\rho$ is bounded. Apply $U_T$ and (DU8), then divide by $R$. By (DU11) and (DU4),
$$
 \|U_T (J_0+(b_R/R) X_0)\|_4
 \leq C W^{-1/2}\big(T^{-c_1}+T^{-3\eta/8}\big).
$$
Replace $b_R/R$ by $\rho$ using (DU7), at cost $C R^{-1} W^{-1/2}$. Since $W\leq C T$ by (DU4), this proves the first inequality of (DU1) for some $\delta_0>0$ in place of $\delta$. Bounded $T$ are covered by increasing $C$. The exponent may be reduced in the rest of the proof.


## Proof of the covariance and moment bounds

**Step 4. Localization by row ranges, conditional on (DO1) with $\beta=1/2$.** Use $V_T=U_T-U_{T'}$ for $T$ positive dyadic with $T'=2T$, and also $T=0,T'=1$, taking $U_0$ to be the identity on the variables considered here. Put $W=w_T(p)$ as before, with $w_0(p)=1$. For integer $i$ and $L\geq1$, let $\mathcal G_{T,i,L}$ be generated by $\mathcal F_{T'}$ and by the weights in
$$
 T\leq r<T',\qquad |x-\rho r-i|\leq LW.
$$
Write
$$
 D_{T,i}=V_T Y_i,\qquad
 D_{T,i,L}=\mathbb E[D_{T,i}\mid\mathcal G_{T,i,L}].
$$
These variables have conditional mean zero given $\mathcal F_{T'}$. For some $\epsilon>0$ and all $s>0$,
$$
 \begin{split}
 \|D_{T,i}\|_4&\leq C W^{-1/2-\epsilon},\\
 \|D_{T,i}-D_{T,i,L}\|_4&\leq C_s W^{-1/2-\epsilon} L^{-s}.
 \end{split}
 \tag{DU12}
$$
For the corresponding variables from $X_i$ the same estimates hold with exponent $\epsilon=0$.

Here are details of localization. For $X_i$ the fourth-norm error follows from [(DP15)](decay.md) as in [the proof of (DR3)](linear.md), taking $L$ sufficiently large, distance parameter $\lfloor 3LW\rfloor$ and one site. The randomly shifted retained region of (DP14) is contained in the region defining $\mathcal G_{T,i,L}$. The conditional predictor given the smaller region and averaged in the shift has first-norm error at most $C_s W^{-1/2}L^{-s}$ for any $s$ by the first-norm proof of (DP15). Conditioning instead on $\mathcal G_{T,i,L}$ at most doubles this bound by contraction. Interpolate with the eighth-norm bound from (DO3), choosing the initial decay power sufficiently large. For bounded $L$ use (DO3) directly. At $T=0$ the same conclusion follows from [Step 3 in the covariance proof](decay.md), with Hölder and higher moments.

For $J_i$ we first show, at any fixed $0<\zeta<1/2$ and $s>0$,
$$
 \|V_T J_i-\mathbb E[V_T J_i\mid\mathcal G_{T,i,L}]\|_4
 \leq C_{s,\zeta} W^{-1/2+\zeta} L^{-s}.
 \tag{DU13}
$$
It suffices to take $L$ large. For $T\geq2$ use $K=\lceil(LW)^\zeta\rceil$ in (DU5). By (DU6) all truncation errors are at most $C_N (LW)^{-N}$ for every fixed $N$. After averaging row zero, the truncated variable uses only $K$ horizontal increments on row one with individual Lipschitz bounds one. The calculation of (DP15) applies to the lower height $T-1$ and terminal height $2T-1$ relative to row one. To see the minor change in the two heights, repeat (DP14)–(DP16) in rows $[T,2T)$ with centers $j+\rho(r-1)$ for $i\leq j<i+K$, radius $LW/2$, and shift uniform on $\{0,\ldots,w_{T-1}(p)-1\}$. All retained sites are inside the region defining $\mathcal G_{T,i,L}$ since $K\leq 2(LW)^\zeta$, $\rho$ is bounded, and $w_{T-1}(p)\asymp W$. The shift changes the tested site $j$ to $j-k$ when recentering the pair by $-k$. Each average over $w_{T-1}(p)$ starts is bounded by (DP12) at height $T-1$, times the square root of the probability of leaving the retained set through first entrance at relative height $2T-1$, divided by the number of starts. That probability is at most $C_N L^{-N}$ for every $N$ by (DO4), using comparability of both widths to $W$ and radius at least $LW/4$ about the tested starts. The upper profiles on row $2T$ are unchanged. Thus the first-norm predictor error is at most $C_s K W^{-1/2} L^{-s}$ for every $s$ by the same conditional expectation comparison as for $X_i$. Interpolation with (DO3) for the truncated observable at the eighth norm gives the same bound at the fourth norm after increasing the initial decay power. Absorb $K$ to get (DU13).

For $T=1$ the averaged truncated variable uses row-one increments. After resampling that row outside the displayed region defining $\mathcal G_{T,i,L}$, they are unchanged if the horizontal runs from $i,\ldots,i+K$ stay inside in both versions through first entrance at row two. The probability of failure has arbitrary polynomial decay in $L$ by (M1), so Hölder gives (DU13). For $T=0$ the truncated expression is measurable in the retained region and $\mathcal F_1$, giving the assertion directly by (DU6). For bounded $L$ and all $T$ use (DU7) with $K=\lceil W^\zeta\rceil$ or the unit moments at bounded $T$.

The first bound for $D_{T,i}$ in (DU12) holds with $\delta_0$ from Step 3, by contraction. The error there is bounded by twice this and by (DU13) plus the corresponding bound for $X_i$. Taking their geometric mean with $\zeta<\min(\delta_0/2,1/2)$ and initial decay power $2s$ proves (DU12) with $\epsilon=\delta_0/4$, reducing $\delta_0$ if necessary.

**Step 5. Summing covariances, conditional on (DO1) with $\beta=1/2$.** For each $T$, variables $D_{T,i,L}$ separated by more than $2LW$ in their spatial indices are conditionally independent given $\mathcal F_{T'}$, because their retained weights below $T'$ are disjoint. The same is true for the versions with $X$ in place of $Y$. For $|j|\geq 4W$ take $L=|j|/(4W)$ and use the conditional centering, Cauchy–Schwarz and (DU12). For $|j|<4W$ just use the norm bounds. We get for every $s>0$
$$
 |\mathbb E[D_{T,0} D_{T,j}]|
 +|\mathbb E[D_{T,0} V_T X_j]|
 \leq C_s W^{-1-\epsilon}(1+|j|/W)^{-s}.
 \tag{DU14}
$$
Summing over $T$ by (DL5) as in [the proof of (DP11)](decay.md) gives the covariance bound in (DU1) with $\delta=\epsilon$, by orthogonality of the $V_T$ and convergence of both predictors to zero in second norm. All the sums over $T$ and $j$ are absolutely convergent.

For fixed $T$, $\sum_{j=-m}^m V_T X_j$ is the difference of two endpoint heights with bounded second norms independently of $m$, as in [Step 3 of the spectral proof](spectral.md). The covariance with $D_{T,0}$ tends to zero as both endpoints go to infinity in absolute value. Indeed horizontal translates of any two fixed square-integrable functions of a product field have covariance tending to zero, by approximation by functions of finitely many sites. This proves $\sum_j\mathbb E Y_0 X_j=0$.

For each $T$, $\tau_T^2=\sum_j\mathbb E[D_{T,0}D_{T,j}]$ is nonnegative as the limit of variances of sums over $n$ sites divided by $n$. The sum of these numbers equals $\tau_p^2$ by orthogonality and (DU14). At $T=0$ one has
$$
 D_{0,i}=(J_i-U_1 J_i)+\rho\big((J_i-U_1J_i)-(J_{i+1}-U_1J_{i+1})\big).
$$
The last difference contributes endpoints only in a spatial sum. By [Step 5 of the spectral proof](spectral.md), the variance of a sum over $n$ consecutive sites of $J_i-U_1J_i$ is at least $cn$ uniformly in $p$, by the orthogonal tests on two consecutive resets. Thus $\tau_0^2\geq c>0$, proving (DU1).

**Step 6. Tightness and truncating the row ranges, conditional on (DO1) with $\beta=1/2$.** For any finitely supported real coefficients $a$,
$$
 \left\|\sum_i a_i D_{T,i}\right\|_4
 \leq C W^{-\epsilon}\left(\sum_i a_i^2\right)^{1/2}.
 \tag{DU15}
$$
Use the expansion in $D_{T,i,1}$ and the differences $D_{T,i,L}-D_{T,i,L/2}$ at dyadic $L\geq2$. Within each residue class modulo $\lceil 1+2LW\rceil$ these variables at a fixed $L$ are conditionally independent centered given $\mathcal F_{T'}$. Use [the elementary martingale bound (DR4)](linear.md) within each class, then Cauchy–Schwarz over classes. By (DU12) each $L$ costs at most
$$
 C(LW)^{1/2} W^{-1/2-\epsilon} L^{-2}\left(\sum_i a_i^2\right)^{1/2}.
$$
Sum over $L$. This also shows that the error on replacing $D_{T,i}$ by $D_{T,i,L_0}$ for dyadic $L_0$ costs at most $C L_0^{-1} W^{-\epsilon}\|a\|_2$ in fourth norm.

The bound in (DU15) is summable over $T$ by (DL5), and the sum of the variables $D_{T,i}$ is $Y_i$ by Step 3. Thus $\|\sum_i a_iY_i\|_4\leq C\|a\|_2$. For $P_n(Y)$ the fourth power of the norm of an increment over a time interval of length $h$ is bounded by $C h^2$ since the sum of the squares of its interpolation coefficients is at most $h$. This gives tightness, for instance by the fourth-moment tightness criterion. It also shows that for finite-dimensional convergence we can use a finite number of row ranges and dyadic $L_0$ in each, with fourth-norm errors tending uniformly to zero as both cutoffs go to infinity. Tightness of $P_n(X)$ follows in the same manner from (DR1).


## Proof of the joint limit

**Step 7. One row range, conditional on (DO1) with $\beta=1/2$.** Fix $T$ and dyadic $L$. For this step write $A_i=D_{T,i,L}$ and $m=\lceil 2LW\rceil$. Given $\mathcal F_{T'}$ the $A_i$ are centered and families separated by more than $m$ sites are independent. Their joint law, with the upper field, is stationary under horizontal shifts. Set
$$
 \sigma_{T,L}^2=\sum_{|j|\leq m}\mathbb E[A_0 A_j].
$$
For every bounded step function $f$ on $[0,1]$ with finitely many jumps, put $B_n=n^{-1/2}\sum_{i=0}^{n-1} f(i/n) A_i$. We claim
$$
 \mathbb E[e^{\mathrm i B_n}\mid\mathcal F_{T'}]
 \longrightarrow
 \exp\left(-\tfrac12 \sigma_{T,L}^2\int_0^1 f(u)^2\,du\right)
 \quad\text{in }L^1 .
 \tag{DU16}
$$

Indeed the conditional variance tends in $L^1$ to $\sigma_{T,L}^2\int_0^1 f(u)^2\,du$. For each $|j|\leq m$, the terms $\mathbb E[A_i A_{i+j}\mid\mathcal F_{T'}]$ are translates of a fixed $L^2$ function of the upper product field by the fourth moments. Their averages over any growing interval tend in second norm to their expectation, by vanishing covariance of distant translates as in Step 5. In each constant piece of $f$ use this fact and discard the $O(m)$ boundary terms. Sum over the finitely many $j$.

For completeness split the weighted sum into successive blocks of length $\lfloor\sqrt n\rfloor$ separated by gaps of length $m$, discarding a final incomplete block. The gaps and remainder have second norm tending to zero by finite dependence, so the sum of conditional variances of the retained blocks also has the same $L^1$ limit by Cauchy–Schwarz. The retained block sums, including the factor $n^{-1/2}$, are conditionally independent with conditional mean zero. Each has fourth norm $O(n^{-1/4})$ by (DR4) over the fixed residue classes modulo $m+1$. For a retained block sum $U$ write $v=\mathbb E[U^2\mid\mathcal F_{T'}]$. Taylor's bound gives
$$
 \left|\mathbb E[e^{\mathrm i U}\mid\mathcal F_{T'}]-e^{-v/2}\right|
 \leq \tfrac16\mathbb E[|U|^3\mid\mathcal F_{T'}]+v^2/8 .
$$
The sum of these errors tends to zero in first norm by the fourth-norm bound and $O(\sqrt n)$ blocks. All factors have modulus at most one, proving (DU16).

**Step 8. Removing the cutoffs, conditional on (DO1) with $\beta=1/2$.** At a fixed $T$, replace $A_i$ in (DU16) by $D_{T,i}$. The conditional characteristic functions differ by $O_f(L^{-1}W^{-\epsilon})$ in first norm by Step 6 and contraction. Also $\sigma_{T,L}^2\to\tau_T^2$ as $L\to\infty$. To see this take $f=1$ and use the same norm bound for the normalized sums, then send $n\to\infty$ in the corresponding variance comparison using Step 5. Consequently (DU16) holds with $D_{T,i}$ and $\tau_T^2$.

For the finite collection of row ranges $0,1,2,4,\ldots,2^{l-1}$ put $M=2^l$. Each finite linear combination of coordinates of $P_n(X)$ differs in second norm by $O_{M}(n^{-1/2})$ from its conditional expectation given $\mathcal F_M$ by [(DQ4)](spectral.md), since the number of endpoints is fixed and (DQ1) bounds the corresponding heights. Thus in joint characteristic functions of the $X$ process and the retained rows for $Y$, replace the $X$ linear combination by its $\mathcal F_M$-measurable approximation. The interpolation errors from changing finitely many time coordinates to grid points also have norm $O(n^{-1/2})$ for the processes used here.

Use (DU16) for $D_{T,i}$ in turn in increasing order of $T$. At each step the remaining factors are measurable in $\mathcal F_{T'}$ and bounded by one in modulus. The total error tends to zero for fixed $l$. Along a sequence $P_n(X)\Rightarrow Z$ the resulting joint characteristic functions therefore factor into those of $Z$ and an independent Brownian motion with variance parameter $\sum_{T<M}\tau_T^2$. The sums here and below include $T=0$ and the positive dyadic indices. By Step 6 the tail of row ranges in any fixed linear combination of $P_n(Y)$ coordinates is bounded in fourth norm by a constant times $\sum_{T\geq M} w_T(p)^{-\epsilon}$, tending to zero as $l\to\infty$. By Step 5 the variances sum to $\tau_p^2$. This proves finite-dimensional convergence in (DU2). Tightness from Step 6 finishes (DU2) and the marginal convergence for $Y$. $\square$

## Scope

The process in the target is $P_n(X)$. This proof makes no identification of its subsequential limit $Z$. In particular the first line of (DU1) uses cancellation between the two orientations of the edges and does not give that estimate for either orientation separately. The hypothesis (DO1) remains conditional.

