# A sufficient hypothesis on two-sided weights

**Theorem, conditional on the indicated lattice and limit arguments.** Take a nonconstant, continuous distribution function $F$ on the line, with $\log F$ concave where finite. Write $S=1-F$. After subtracting an interior point of the support below the mean, assume
$$
 S(u+v+a)\leq C S(u)S(v),\qquad u,v\geq0,\quad a\geq0\ \text{fixed}.
 \tag{U1}
$$
Then the changes below extend the arguments of rounds 3 and 4 to this law. They require no bound on a density. In particular they give a route to the same statement for Gaussian LPP and for exponential LPP with an independent Gaussian or uniform perturbation of arbitrary fixed size. The present note proves the changes to the proof. The underlying results of the earlier rounds are still working proofs. Necessity of these sufficient hypotheses is not claimed.

## The distribution

**Proved.** The support is an interval. On its interior below the upper endpoint $\log F$ is strictly increasing by concavity and its limiting value at the upper endpoint. It is locally Lipschitz there. Continuity at finite endpoints therefore implies absolute continuity of the whole law. Secant slopes of $\log F$ from zero to a fixed positive point give the second inequality of (HR1), and iterating (U1) as in (HR1) gives the upper exponential tail. Thus (HR2) applies. Adding a constant to the weights adds it to the shape on the simplex, leaves all centered quantities unchanged and preserves maximizers.

For a finite upper endpoint $b$ one of $u,v$ is at most $b/2$ whenever the left side of (U1) is positive. Monotonicity gives (U1) with $a=0$ and $C=1/S(b/2)$. For a log-concave survival function the ratio $S(u+v)/S(u)$ is bounded by $S(v)/S(0)$ and the extra shift gives an exponential factor by the same secant argument. A Gaussian or uniform density has log-concave integrals over both half-lines. More generally a sum of independent variables with log-concave distribution functions has a log-concave distribution function. Indeed its sublevel event is convex in the threshold and the independent coordinates $z<0$ with densities $e^z$ after using the increasing convex inverses $F^{-1}(e^z)$. The same argument proves the assertion for every maximum of finitely many sums of such variables with deterministic prices. Marginalization of a log-concave function used here follows by integrating one variable at a time. For two positive finite slices with integrals $A,B$, let $x(p),y(p)$ be their quantiles after normalization. At fraction $t\in(0,1)$ integrate the third slice along $(1-t)x(p)+ty(p)$ for $0<p<1$. Its value is at least $(A/x'(p))^{1-t}(B/y'(p))^t$ almost everywhere, and the derivative of the argument is at least $x'(p)^{1-t}y'(p)^t$. The change of variables on closed interior probability intervals and exhaustion give the bound $A^{1-t}B^t$. The quantiles there are absolutely continuous since positive log-concave densities are continuous in the interiors of their interval supports. Zero integrals need no argument.

If $E$ is exponential of rate one, independent of $Z$ with $\mathbb E e^Z<\infty$, then $\mathbb P(E+Z>x)$ is comparable to $e^{-x}$ for $x\geq0$. For the upper bound condition on $Z$. For the lower bound use its positive mass in a fixed bounded interval. This comparison persists under any fixed translation and gives (U1). Thus $E+Z$ works here if $Z$ has a continuous log-concave distribution function. For an arbitrary bounded noise the tail estimate remains true but concavity need not hold. For example let $Z$ be uniform on the two points $0,1$. At one the derivative of the distribution function of $E+Z$ jumps upwards while its value is positive. The logarithm has the same upward jump in derivative.

Even on $[0,1]$ the class is larger than that in the released statement. For $F(x)=(1-\log x)^{-1}$ on $(0,1]$, extended by zero and one, the second derivative of $\log F$ in $(0,1)$ is $\log x/[x^2(1-\log x)^2]\leq0$, and the derivative drops at one. Its density $1/[x(1-\log x)^2]$ belongs to no $L^{1+\eta}$ for $\eta>0$ by substituting $x=e^{-s}$.

## Height differences and shape

**One layer, proved.** If $X=\max_j(Y_j+a_j)$ for a nonempty finite list of independent weights with deterministic prices, then for a median $m$ and $t>0$,
$$
 \mathbb P(|X-m|>t)\leq Ce^{-ct}
 \tag{U2}
$$
uniformly in the list. For $b_j=m-a_j$ one has $F(b_j)\geq1/2$, $\sum_j S(b_j)\leq\log 2$ and $\sum_j\mathbb P(Y\geq b_j)\geq1/2$ by the two median inequalities and the product formula. The upper residual bound $S(x+t)\leq Ce^{-ct}S(x)$ from (U1) extends down to the median of the weight by changing constants. A union bound gives the upper estimate. If some $b_j\leq t/2$ the lower probability is bounded by $F(-t/2)$. Otherwise $\sum_j S(b_j-t/2)\geq c e^{ct/2}$ by the same residual bound applied to $S(b_j-\epsilon)$ and then letting $\epsilon\downarrow0$, and the product formula gives the result. The estimate holds also for a maximum with an extra deterministic alternative by clipping at this alternative. In this proof of (U2), the upper residual and two absolute exponential tails alone suffice. The two median inequalities allow atoms.

A maximum of paths in $n$ independent time layers, using at most one weight of each, hence has centered exponential moment at most $e^{Cn\theta^2}$ for $|\theta|\leq c$. Expose the layers in order. Freeze the past and future at a given step. Subtracting the expectation in the current layer gives a centered variable with (U2) up to constants. Its exponential moment is at most $e^{C\theta^2}$ by Taylor's formula. Average over the future and apply Jensen to get the same conditional bound on the martingale increment. Iteration proves the claim and gives centered $L^p$ norms at most $Cp\sqrt n$ for $p\geq1$.

**Shape and vertical bound, proved.** For the argument in §1 of the layer proof use this estimate along rational rays. For the endpoint directions a fixed path has centered exponential moment at most $e^{Cn\theta^2}$. Optimizing over small $\theta$ after the binomial count bounds the excess mean per step near the axes by $C\sqrt{-v\log v-(1-v)\log(1-v)}$. Uniform integrability on the whole simplex follows from the exponential bound for sums of absolute weights over $2^n$ paths. In rounding displacements to multiples of $\lfloor n/K\rfloor$ above and below, each extension uses at most $2n/K$ steps. For each fixed $K$ all such path costs have modulus at most $C n/K$ eventually almost surely, by exponential moments, the path count and a polynomial number of initial sites. Concatenating in both directions gives the uniform shape limit. For a half-turn the arrival and departure difference is bounded by two endpoint magnitudes whose maximum over the relevant polynomial set has mean $O(\log(2+n))$.

In the vertical formula take $a=(p-\mathbb EY)/8$ with $p$ now the horizontal slope. For $l>Dk$ let $L$ denote the value for displacement $(l,k)$ and $V$ the vertical trial. For $D$ sufficiently large,
$$
 \mathbb P(B_l+L-pl-V>z)\leq Ce^{-c(l+z)}\qquad(z\geq0).
$$
Indeed use the three exceptions $B_l>al+z/3$, $L-pl>-2al+z/3$, $-V>al+z/3$. For the first use (HR2), for the second the path moment and $\binom{l+k}k\leq e^{o_D(1)l}$, for the last the positive mean and exponential moment. Sum over $l$. The truncated maximum with affine prices uses at most $(D+1)k+1$ layers, so the preceding centered moment applies. This proves the same vertical estimate, tightness and stationary bounds (LC3).

## Bounds on paths and the two scales

**Proved under the layer argument.** Throughout the proof of (LC1)–(LC11) replace the definition of $A_T$ by
$$
 A_T=\max\{C_0\log(2+T),\,1+\max_{h\leq T}\mathbb E K_h(c_h)^-\}.
$$
It is nondecreasing and subadditive. For (LC5) the union of the cones of all considered paths from or to one moving window has at most $C(T+1)^2$ sites. With $B$ a uniform bound for the deterministic plane increments, put
$$
 U=\sum_z (|\omega_z|+B-A_T)_+
$$
on this union including both ends. For $C_0$ sufficiently large $\mathbb E e^{cU}\leq C$ by independence, since the factor at a site is at most $1+C e^{-c'A_T}$. In the path decomposition each completed piece costs at most $2HA_T$ plus the excess at its last step. The sum of these excesses is bounded by $U$. A half-turn costs at most $2(A_T+U)$. The proof of (LC5) therefore loses only an extra exponential tail.

Before using the low event (LC7), prove $T\leq CA_T^2W_T$ as in §3 of the layer proof. Choose fixed $b_1<b_2$ with $\mathbb P(Y>b_1)<1/16$, $\mathbb P(Y>b_2)>0$. This is possible by continuity. The union argument gives $T/2$ sites of weight at most $b_1$ on every path to the terminal with exponentially small error, and replacing one by a draw above $b_2$ gives the covariance lower bound. It uses only (LC4) for the preferred trial and (LC5) for the free value and its path. Now $A_T^2/W_T\leq C A_T^4/T$. The logarithm in the definition cannot achieve the maximum along a sequence with diverging ratio. Thus the low-event argument at a maximizing time still uses an actual maximizing negative mean. The resulting upper bound on $A_T^2/W_T$ yields $W_T\geq c\sqrt T$. For the insertion estimate the same path count, with uniform integrability, bounds $f$ strictly below the essential supremum if finite. If it is infinite use the finite upper bound on $f$ from the path moment. This suffices for a uniform positive lower bound in (INS1). In the proof of first mean convergence subtract the common integrable lower bound $\omega_U$ from $D_i(Z)$ before applying the nonnegative argument. After the reverse bound $W_T\leq CA_T^2$ we have $A_T\geq cT^{1/4}$, so the logarithm is inactive for all large $T$.

In the spatial comparison a half-turn on any fixed polynomial set costs $O(\log(2+T)+z)$ outside probability $Ce^{-cz}$. On the range $T\geq CR^P$ take $z=\sqrt R$ and absorb this cost in $CR^P A_T W_T^{-\kappa/4}$ for a nonzero spatial step. For $T<C(R+z)^P$ bound the relevant maximum absolute single weight by $C_R(\log(2+T)+z)$ with the same tail. The crude multiplier $CT W_T^{\kappa/4}$ times this bound is at most $C_R(1+z)^{2P}$ for $P=\lceil10/\kappa\rceil$. For bounded dyadic lengths in (LC11) and the frequency argument use the exponential bound for the finitely many feasible paths per window. These estimates preserve the stated stretched exponential powers.
## The two-site measure

**Proved.** Use (TR1) with $e=0$ and oriented edges for either sign of each variable. Its coefficient at $(u,v)\in\mathbb R^2$ is
$$
 \mathbb E[(\mathbf1_{\{u<w\}}-\mathbf1_{\{u<0\}})
 (\mathbf1_{\{v<U\}}-\mathbf1_{\{v<w\}})]
 =-K_F(u,v),\quad
 K_F(u,v)=F(\min(u,v))S(\max(u,v)).
$$
The closing vertical integral still cancels by exchangeability. The area is at most $(|w|+|U|)^2$, so integration is justified. For (TR4)–(TR7) integrate over $\mathbb R^2$. All comparisons of the two maxima, including the triangle for the shifted pair, are unchanged. In particular their proof orders heights, with no positivity restriction.

For an independent copy $Y'$ use the identity
$$
 \int_{\mathbb R^2} f(u,v)K_F(u,v)\,du\,dv
 =\tfrac12\mathbb E\int_{Y\wedge Y'}^{Y\vee Y'}\int_{Y\wedge Y'}^{Y\vee Y'} f(u,v)\,du\,dv
$$
for nonnegative $f$, by Fubini. The mass is $\operatorname{Var}Y$. Include an independent pair of this normalized law at each possible source, stored at the first marked site. Its absolute maximum has an exponential moment by the last identity. At this source replace the two ordinary arrivals by the pair and give the success event constant weight $\operatorname{Var}Y$ in (R1). This gives exactly the required measure. This construction also works for bounded laws, including vanishing densities. The ordinary and shifted experiments keep their original arrays. Include the auxiliary pairs in the exterior and the concealed product law according to their storage sites. Their independence preserves (R2) and all disintegrations. Both marked sites lie inside the hidden set in the comparison of the two interiors.

**Proved under the frequency and comparison arguments.** All candidate and source counts before the cutoff are polynomial in $P$. Over any such list the maximum absolute ordinary weight, mark, and neighboring stationary increment is $O_E(\log P)$ outside probability $O(P^{-E})$ for any prescribed $E$ by the exponential tails and (LC3). Take $E$ larger by the exponents of all lists and the raw source count when summing exceptional masses. The extra constant $\operatorname{Var}Y$ has no effect on the powers. For tests on the infinite line use the bound $C_E(\log P+\log(2+|X|))$ on a step at location $X$. The sum of $(2+|X|)^{-2}$ over any cut is $O(1+W_T)$, so the same union bound works. Apply conditional Markov to the failure of each required fresh test before imposing any event.

Specifically the difference of the old ordinary profile from any old option after the changed layer is bounded by the sum of the relevant neighboring stationary increment and the absolute old and new weights. Its propagation is a contraction in supremum norm. For (PX2) apply the one-step bound at its actual position between the two ordinary pieces. Its extra cost in the normalized score is at most
$$
 \frac{C_E}{A_T}\big(\log P+\log(2+|X_{\rm start}|+\operatorname{diam}X)\big).
$$
Since $T\geq cP^\zeta$, the first term tends to zero. The logarithmic growth in the second fits inside the spare fractions of the two spatial coefficients in (PX2), starting if necessary with one quarter of the desired positive coefficient. Apply this argument for old options and for visible paths avoiding the hidden set in the fresh experiment. For a stay on a wall outside that set its cost is $o(1)$. No bound is imposed on a hidden weight or mark. The proof of (PX4) uses the maximum of zero and the free central crossing value, and a wall as a trial. It therefore holds for arbitrary real fillings. The lower and upper exterior prices, the selection of one side and the cancellation of that common crossing use exactly the same bounds. The unbounded density argument in (EX1) uses only absolute continuity of a single original arrival and independence. 

Finally, in (R3) changing the weights of the missing initial box to zero costs at most $4T_0$ times their maximum absolute value. After integration this is $O(T_0\log(2+n))$ under either of the two measures. Indeed the tail for the maximum at $u$ is bounded by $\min(C,C n^C e^{-cu})$ using the mass bound for the first term and the polynomial list of sources and sites for the second. The single changed layer adds $O(\log(2+n))$ by the same argument. Since $T_0\leq n^{9\gamma/20}$ and $9\gamma/20<1/16$, division by $\sqrt n$ still gives the error $O(n^{-7/16})$. For reversal in the continuum argument the maximum endpoint cost in a fixed compact set after scaling is $O_{\mathbb P}(N^{-1/3}\log(2+N))$. All subsequent probability bounds use the stationary and path estimates already discussed.
