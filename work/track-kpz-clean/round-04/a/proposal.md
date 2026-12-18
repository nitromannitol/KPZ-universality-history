# Brownian last passage as the reference kernel

Let $W_1,W_2,\ldots$ be independent standard two-sided Brownian motions. For $n\geq 1$ and $a\leq b$ let
$$
 D_n(a,b):=\max_{a=t_0\leq \cdots\leq t_n=b}
 \sum_{j=1}^n[W_j(t_j)-W_j(t_{j-1})],\qquad
 S_n(x,y):=n^{1/6}\left[D_n(2xn^{-1/3},1+2yn^{-1/3})-2\sqrt n-2(y-x)n^{1/6}\right].
$$
Use $S_n$ only where the arguments of $D_n$ are ordered. Write $Q(s,x;t,y):=\mathcal L(x,s;y,t)$ and $Q_h f(y):=\sup_x[f(x)+Q(0,x;h,y)]$. Transpose interchanges the two spatial arguments of this kernel. Let $B$ be independent of $Q$, two-sided Brownian motion of variance rate two pinned at zero. Let $B_m(x):=B(x)+mx$.

**Proposition, conditional on DOV.** Assume the compact convergence in law of $S_n$ to the Airy sheet $S$ and existence of the corresponding continuous landscape in [Dauvergne, Ortmann and Virág, Theorem 1.3, Definition 10.1 and Theorem 10.9](https://arxiv.org/pdf/1812.00309v7) in the normalization of [the released §§1.2–1.3](https://github.com/nitromannitol/KPZ-universality/blob/da25e8f9c4893f5211330b84a2c29365deeadd5c/lpp/sections/sec01.tex#L46-L127). Then the following hold.

1. The field $Q$ has translation and reflected time reversal symmetries, independent restrictions to slabs with disjoint interiors and simultaneous metric composition. The variable $h^{-1/3}[Q(s,x;s+h,y)+(y-x)^2/h]$ has the matrix edge law specified in §1.3 for every $s,x,y\in\mathbb R$ and $h>0$. Its absolute value has tail at most $Ce^{-ca}$ at $a\geq1$ for universal $C,c>0$.
2. For each $m\in\mathbb R$ and $h>0$, for $K_h=Q_h$ or $Q_h^\top$, the output is almost surely finite and continuous, with
$$
 K_h B_m-(K_h B_m)(0)\ \overset{\rm law}=B_m,\qquad
 \mathbb E(K_h B_m)(0)=hm^2/4.
$$
3. For $k_h(x,y):=h^{-1/3}Q(0,h^{2/3}x;h,h^{2/3}y)$, every $h>0$, $r\geq1$ and finite set $F\subset\mathbb R$, couple $k_h$ to copies of $k_h(y+\cdot,y)$ on $[-r/2,r/2]$ for $y\in F$. The probability of a discrepancy anywhere on this interval is at most $Ce^{-cr^2}$ per center, with universal constants. Families indexed by groups $G\subset F$ are mutually independent when their sets $G+[-r,r]$ are pairwise disjoint.

The [construction from the sheet](sheet-only.md) reduces the stated inputs further to convergence of $S_n$ on finite lists of rational pairs. The shortest proof of part 3 also uses [DOV, Theorem 11.1](https://arxiv.org/pdf/1812.00309v7#page=61). Section 4 gives a proof with just the stated inputs. Part 2 uses an elementary reflection calculation and the second terminal test in [the third draft, Step 5](../../manuscript/round-03/candidate.md#2-a-test-at-a-second-terminal). Neither a convergence theorem for exponential last passage nor a joint stationary process in the drift parameter is required.

## 1. The one-point law and the symmetries

**Step 1, proved.** We check the matrix normalization directly. The finite-dimensional identity is classical, attributed to Baryshnikov and to Gravner, Tracy and Widom on [DOV, p. 10](https://arxiv.org/pdf/1812.00309v7#page=10). The calculation below proves it with the prescribed matrix density.

For $t\geq0$ set $X_1(t):=W_1(t)$ and inductively
$$
 X_i(t):=W_i(t)+\max_{0\leq s\leq t}[X_{i-1}(s)-W_i(s)]\qquad(2\leq i\leq n).
$$
Then $X_i(t)=D_i(0,t)$ and $X_{i-1}\leq X_i$. Each nondecreasing correction to $W_i$ grows only on the face $X_i=X_{i-1}$. For $u>0$ let $\Phi_u$ be the distribution function of $N(0,u)$, using negative derivative orders for repeated integrals from $-\infty$. For $b\in\mathbb R$ put
$$
 F(u,x):=\det\big[\Phi_u^{(j-i)}(b-x_i)\big]_{i,j=1}^n.
$$
Differentiating by rows gives $\partial_u F=\tfrac12\Delta_x F$. On $x_i=x_{i-1}$, $\partial_{x_i}F=0$ since the differentiated row is minus the preceding row.

On $x_1\leq\cdots\leq x_n$ this determinant is bounded solely in terms of $n$. Indeed put $z_i=(b-x_i)/\sqrt u$. Powers of $u$ cancel in each permutation term. Factor $i$ has order $\sigma(i)-i$. Positive orders decay as a Gaussian times a polynomial, and negative orders grow at most polynomially in $(z_i)_+$. For each $i$ of negative order some $k<i$ has positive order, by counting the images of $1,\ldots,i-1$. Since $z_k\geq z_i$, that Gaussian absorbs the polynomial, including all factors assigned to the same $k$. As $u\downarrow0$ with $x$ converging to an ordered vector $x^*$, the determinant tends to one if $x_n^*< b$ and zero if $x_n^*>b$. In the first case all nonidentity terms vanish by the same Gaussian bound. In the second case the last row vanishes exponentially fast and the other entries grow at most polynomially in $1/u$.

Thus $F(1-t,X(t))$ is a bounded martingale for $0\leq t<1$ by Itô's formula. The common average of the $W_i$ separates as an independent Gaussian summand of $X_n(1)$ by subtracting it from each path, excluding an atom at $b$. Consequently $\mathbb P(D_n(0,1)\leq b)=F(1,0)$. With $\varphi=\Phi_1'$ its entries are
$$
 \int_{-\infty}^b \frac{(b-v)^{i-1}}{(i-1)!}\varphi^{(j-1)}(v)\,dv.
$$
Expanding the determinant and symmetrizing the $n$ integration variables gives the integral on $v_1<\cdots<v_n\leq b$ of the product of the two evaluation determinants. The polynomial degrees in each determinant run from zero to $n-1$ with leading coefficients $(-1)^{i-1}/(i-1)!$ and $(-1)^{j-1}$ after removing the Gaussian densities. Thus the integrand is proportional to
$$
 e^{-\sum_i v_i^2/2}\prod_{i<j}(v_j-v_i)^2.
$$
This is the ordered eigenvalue density for the Hermitian matrix $G$ of density proportional to $e^{-\operatorname{Tr}(G^2)/2}$. Indeed repeated eigenvalues are a discriminant null set. In spectral coordinates, conjugating the differential back to diagonal form gives $d\operatorname{diag}(v)+[U^*dU,\operatorname{diag}(v)]$. Modulo column phases each complex off-diagonal coordinate contributes Jacobian $(v_j-v_i)^2$, with the angular volume independent of $v$ by unitary invariance. Both laws normalize at $b=+\infty$. Hence, for $H_n:=G/\sqrt n$,
$$
 S_n(0,0)\ \overset{\rm law}=n^{2/3}(\lambda_{\max}(H_n)-2).
$$

**Step 2, conditional on the proposition's inputs.** Compact convergence at the origin proves existence of the edge limit and identifies it as $S(0,0)$. The ordered density just obtained is log-concave on its convex support. By Prékopa's theorem the two tails of $S_n(0,0)$ are log-concave functions of the threshold. Tightness gives $A\geq1$ with both outer tails at $\pm A$ at most $1/4$ uniformly in $n$. Each log tail falls by at least $\log 3$ across $[-A,A]$ toward its outer endpoint. Extending the secant gives $Ce^{-ca}$ for the two-sided tail at $a\geq1$, with $c=\log(3)/(2A)$ and $C=2e^{cA}$. The estimate passes to the limit for strict tails.

For each fixed $x,y$, let $d_n:=1+2(y-x)n^{-1/3}$. Brownian scaling gives
$$
 S_n(x,y)\ \overset{\rm law}=\sqrt{d_n}\,S_n(0,0)+2n^{2/3}(\sqrt{d_n}-1-(y-x)n^{-1/3}).
$$
The last term tends to $-(y-x)^2$. This proves the one-point assertion by the slab law of Definition 10.1. Translation of Brownian increments gives common spatial translation invariance of $S_n$. Reversing the rows and replacing each $W(a)$ by $W(1)-W(1-a)$ gives invariance under $(x,y)\mapsto(-y,-x)$. These pass to $S$. Definition 10.1 gives independent slabs and composition. For finite evaluations subdivide at their endpoint times and compose the independent kernels, taking suprema over rational positions by continuity. This proves the full symmetries, uniqueness and independence of restrictions since countably many evaluations suffice.

**Step 3, proved under part 1.** The dyadic lower bound and exterior upper bound in [Step 3 of the third draft](../../manuscript/round-03/candidate.md#1-the-two-fields) apply directly. For clarity, in normalized coordinates the shear $(s,x)\mapsto(s,x+bs)$ adds $2b(y-x)+b^2(t-s)$ to the evaluated score, preserving superadditivity and the one-point bound. This reduces arbitrary unit endpoint intervals at times zero and one to the unit square. In bounded boxes separated in time by at least one, round starting times up and terminal times down by meshes $d_j=2^{-j-4}$, moving one further mesh inward, and round positions down. Adjacent levels are connected by links of durations in $[d_j/2,d_j]$ with displacements at most $d_j$. There are at most $C4^j$ such links per level, with $C$ depending on the boxes. Except on an event of probability $Ce^{-ca}$ all exceed $-C[d_j+(a+j)d_j^{1/3}]$ by part 1, choosing the coefficient to dominate $4^j$. Summing, adding the coarse pairs and using continuity proves the uniform lower bound $-Ca$. For the upper bound subtract the exterior segments from $Q(-1,0;2,0)$. This proves the same tail bound for the absolute supremum of the corrected kernel on unit squares. Summation over integer squares bounds its growth by a random multiple of $\log(2+|x|+|y|)$ at each fixed duration. Thus maxima for continuous inputs with a linear upper envelope and a lower bound at one point are attained in a common compact set on each compact terminal window. In particular the output is continuous.

## 2. One Brownian row and the stationary profile

**One-row lemma, proved.** Let $A$ have standard Brownian increments with positive drift $\mu$, and let $W$ be an independent standard two-sided Brownian motion. Then
$$
 H(v):=W(v)+\max_{u\leq v}\{A(u)-W(u)\}
$$
has standard Brownian increments with drift $\mu$.

The maximum is attained since $D:=A-W$ tends to $-\infty$ at $-\infty$. Write $M$ for its past maximum. At the start of a prescribed interval of length $t>0$, the gap $r:=M-D$ has exponential law of rate $\mu$, independent of future increments. Indeed the backward increments of $D$ from this point have variance rate two and drift $-\mu$. Stopping their exponential martingale of parameter $\mu$ at an upper level gives the stated tail, by bounded convergence.

Let $s$ be the maximum of the increments from the left endpoint over the interval and $s-b$ the increment at its right endpoint. The reflected increment and the new gap are
$$
 y:=\Delta(2M-D)=2(s-r)_+-s+b,\qquad r':=b+(r-s)_+.
$$
The joint density on $r,s,b>0$ is proportional to
$$
 (s+b)\exp\left[-\frac{(s+b)^2}{4t}+\frac\mu2(s+b)-\mu(r+b)\right].
$$
Indeed at zero drift reflection gives the endpoint density $p_t(x)-p_t(2s-x)$ below maximum $s$ for $x<s$, where $p_t$ is the $N(0,2t)$ density. Differentiate in $s$, set $x=s-b$, tilt by $e^{\mu x/2-\mu^2t/4}$ and include the independent initial gap. Given $c:=s+b$ and $d:=r+b$, the variable $b$ is therefore uniform on $[0,\min(c,d)]$. Replacing it by $b':=\min(c,d)-b$ preserves this law and gives
$$
 d-b'=r',\qquad c-2b'=y.
$$
Consequently $(r',y)$ has the law of $(r,\Delta D)$. Iterating on consecutive intervals shows that $2M-D$ has the increments of $D$. Its increments are independent of those of $A+W$ by Gaussian independence, since the transformation uses only differences of $D$. Now $2H=A+W+(2M-D)$.

**Convergence, conditional on the stated DOV inputs.** Fix $m\in\mathbb R$. Use the lemma on $n$ successive independent rows, starting from $A$ pinned at zero and independent of the rows, with $\mu=\sqrt n+mn^{1/6}/2>0$ for all large $n$. Let $A^{(n)}$ be the last output profile. In the coordinates of $S_n$ the initial and final profiles are
$$
 \begin{aligned}
 f_n(x)&:=n^{1/6}\big[A(2xn^{-1/3})-2xn^{1/6}\big],\\
 g_n(y)&:=n^{1/6}\big[A^{(n)}(1+2yn^{-1/3})-2\sqrt n-2yn^{1/6}\big]
       =\max_x\{f_n(x)+S_n(x,y)\}.
 \end{aligned}
$$
Restrict to feasible $x$. The equality follows by successive maximization and the intermediate maxima are attained. The profiles $f_n$ and $g_n-g_n(0)$ each have law $B_m$ since $n^{1/3}\cdot 2n^{-1/3}=2$. In particular $(f_n,S_n)$ converges jointly to the independent pair $(B_m,S)$.

To include the unpinned output, use the two-terminal test. If an optimizer at $y$ starts at $i\geq R$, then for fixed $y,R$ and large $n$,
$$
 g_n(y+1)-g_n(y)\ \geq\ S_n(i,y+1)-S_n(i,y)
 \ \geq\ S_n(R,y+1)-S_n(R,y).
$$
Paths from $R$ to $y+1$ and from $i$ to $y$ meet, since their horizontal intervals in successive rows connect the starts to oppositely ordered ends. Exchange their tails at a meeting. The left side has law $N(m,2)$. For fixed $R$ the right side converges in law and its limit is $2(R-y)-1+O_{\mathbb P}(1)$ as $R\to\infty$ by part 1. The test with $-R,y-1$ bounds left exits. On each finite list of terminals the probability of truncating a maximizer thus vanishes in the iterated upper limit. Compact convergence and Step 3 give joint convergence of the input, kernel and unpinned output on finite lists. The outputs are tight locally uniformly since their increments have fixed Brownian law and the values at zero are tight. This proves the joint convergence locally uniformly, extending $S_n$ continuously outside its domain by projection to the boundary if needed. Repinning proves stationarity for $Q_1$. Scaling replaces $m$ by $mh^{1/3}$ at unit duration for the $h$-step claim. The transpose has the reflected law and reflection changes $m$ to $-m$.

**Mean, proved from stationarity and part 1.** The function $a(h):=\mathbb E(Q_hB_m)(0)$ is finite and satisfies $|a(h)-hm^2/4|\leq Ch^{1/3}$ uniformly in $m,h$. Indeed complete the square, subtract $B(mh/2)$ and set $x=mh/2+h^{2/3}z$. After division by $h^{1/3}$ the penalty is $z^2$ and the Brownian motion has variance rate two. Test $z=0$ for a lower bound. For an upper tail at $u\geq1$, Step 3 and Brownian reflection cost at most $Ce^{-c(u+j^2)}$ on $j\leq z\leq j+1$ since $(u+j^2)^2/(1+|j|)\geq (u+j^2)/2$, enlarging constants for $|j|\leq2$. This sums to an exponential tail. By independent composition and repinning, $a(h+k)=a(h)+a(k)$. Apply the bound at $nh$ and divide by $n$. Reflection gives the transpose assertion.

**Optional adjoint, proved under the same hypotheses.** The comparison in [Steps 8–9](../../manuscript/round-03/candidate.md#4-comparison-between-two-barriers) only uses interchange of the two suprema, $\sup(Q_hf+g)=\sup(f+Q_h^\top g)$. If a stationary adjoint is desired, the same proof gives, for each $h>0$, $m\in\mathbb R$ and every nonnegative measurable joint test $J$,
$$
 \int_{\mathbb R}\mathbb E J(B_m+z,Q_hB_m+z)\,dz
 =\int_{\mathbb R}\mathbb E J(-Q_h^\top(-B_m)+z,B_m+z)\,dz.
$$
Indeed the reflection of $b$ above interchanges $r,r'$ and $\Delta D,y$. Keeping the independent increment of $A+W$ therefore interchanges $\Delta A,\Delta H$. Reversing a finite string of these gap transitions and swapping inputs with outputs preserves its law with the interval lengths reversed. The endpoint gaps are precisely $H-A$. Integrating the initial height against Lebesgue measure makes the final height at every fixed abscissa a free Lebesgue variable independent of the gaps and increments, by translation. This proves invariance of the one-row pair under $(A,H)\mapsto(-H(1-\cdot),-A(1-\cdot))$ with the height integrated. Compose the identity row by row by Tonelli. In scaled coordinates, adding $2\sqrt n$ to both reversed raw profiles, an allowed common translation, yields $(f_n,g_n)\mapsto(-g_n(-\cdot),-f_n(-\cdot))$. To pass to the limit test with bounded continuous functions times a continuous cutoff of compact support in the first height at zero. On either side translate the integration variable to that first height. The resulting functional of the pinned pair is continuous and bounded by the cutoff integral times the test bound. Joint convergence applies and these cutoffs determine the measures. The flip of part 1 identifies the reflected kernel with the transpose, and scaling gives general $h$. This does not use a symmetry under spatial reflection alone.

## 3. Independent copies in separated strips

**Short proof, conditional on DOV, Theorem 11.1.** Use [equation (112) and Theorem 11.1](https://arxiv.org/pdf/1812.00309v7#page=60) in [the exterior connection test (C2)](../../manuscript/round-03/candidate.md#1-the-two-fields). Work at unit duration by scaling. On row $-j$ give raw abscissa $a$ coordinates
$$
 (s,x)=\big(j/n,\ n^{1/3}(a-j/n)/2\big).
$$
For two grid times $s<t$ let $Q_n(s,x;t,y)$ be the raw Brownian maximum, using both endpoint rows and all rows in between, centered by $2(t-s)\sqrt n+2(y-x)n^{1/6}$ and multiplied by $n^{1/6}$. The cited convergence is uniform on compact subsets of $s<t$ in probability in a coupling. It is enough to use this at grid times only. A horizontal segment is continuous in the new coordinate, and a row change decreases that coordinate by $\delta_n:=1/(2n^{2/3})$.

Translate a given center to zero. If a maximizing path from $(0,x)$ to $(1,0)$ with $|x|\leq r/2$ exits $[-r,r]$, cut the path when it first reaches a boundary or jumps across it. At a jump take the new row. The cut $(u,z_n)$ has $0\leq u\leq1$ and $|z_n-z|\leq\delta_n$ for $z\in\{-r,r\}$. Splitting a horizontal increment at the cut is exact. Extend the two pieces to the exterior times $-1,2$ to obtain
$$
 Q_n(0,x;1,0)+Q_n(-1,z_n;u,z_n)+Q_n(u,z_n;2,z_n)
 \leq Q_n(0,x;2,z_n)+Q_n(-1,z_n;1,0).
 \tag{BR1}
$$

```text
time      -1             0             u            1            2
z_n        o---------------------------*-------------------------o
                                      / \
x                        o-----------/   \
0                                         ----------o
```
The two horizontal lines in time represent the extensions. The vertical coordinate is the centered spatial coordinate.

All five durations are at least one. If only the kernels are coupled, test the existence of a triple $(x,u,z_n)$ satisfying the displayed conditions and (BR1). This measurable test contains the exit event. Compact convergence bounds the upper limit of its probability by the probability of the limiting test with $z_n=z$. Indeed pass to an almost surely convergent further subsequence and take a convergent subsequence of witnesses in a compact set. For $a\geq1$, outside probability $C(1+r)e^{-ca}$ the left side in the limit is at least $-r^2/4-3a$, while the right side is at most $-r^2/2+2a$. Use Step 3 on the $O(1+r)$ unit intervals of starts and on the two vertical segments, translating each fixed $z$ to zero for the latter. Thus $a=r^2/40$ gives upper limit $Ce^{-cr^2}$, enlarging constants for bounded $r$.

For center $y$ keep only the Brownian increments in the intervals
$$
 [j/n+2(y-r)n^{-1/3},\ j/n+2(y+r)n^{-1/3}]
$$
on rows $-j$, $0\leq j\leq n$. Replace the complementary increments by fresh independent Brownian increments, separately for every row and center, and pin each reconstructed motion at zero. The new arrays have the required product laws for groups of disjoint strips since the kept increments are independent across groups. The two sections coincide on the whole interval of starts unless there is an exit in one of the two arrays. The joint laws of the sheet and the copies are tight by marginal convergence, using a continuous extension by projection wherever the endpoint order fails. In a joint subsequential limit equality of sections is closed and independence of the indicated groups persists. This gives part 3, absorbing the factor two into $C$.

## 4. Version using only convergence of the sheets

**Alternative proof of part 3, conditional on the proposition's inputs.** Keep the same $Q_n$ and take $n$ a power of two. We can prove the exit estimate from separate fixed-duration limits and vertical bounds before taking the limit. No convergence with a moving time argument is needed.

For grid times with $h=t-s$ and $m=nh\geq1$, put $x'=h^{-2/3}(1+1/m)^{1/3}x$ and likewise $y'$. Brownian scaling in the $m+1$ rows gives the following equality in law as functions of the spatial variables,
$$
 \begin{aligned}
 Q_n(s,x;t,y)\ \overset{\rm law}={}&h^{1/3}(m/(m+1))^{1/6}S_{m+1}(x',y')\\
 &+2h^{1/3}m^{1/6}(\sqrt{m+1}-\sqrt m)
   +2(y-x)n^{1/3}(\sqrt{1+1/m}-1).
 \end{aligned}
$$
At each duration one or two this converges on compact sets to the corresponding slab law. At $y=x$ the deterministic error is between zero and $h^{1/3}m^{-1/3}$. Thus Step 2 gives uniform lower tails at scale $h^{1/3}$ for all such vertical links, including one row change.

In (BR1) replace the external points $(-1,z_n),(2,z_n)$ by $(-1,z-\delta_n),(2,z+\delta_n)$, respectively. The inequality remains valid by concatenation. For each of the two fixed abscissae $z\pm\delta_n$ and each level $j=0,\ldots,\log_2 n$, all dyadic vertical links of length $2^{-j}$ in $[-1,2]$ exceed $-C(a+j)2^{-j/3}$ outside total probability $Ce^{-ca}$, summing the tails over at most $3\cdot 2^j$ links at each level. Decompose $[-1,u]$ and $[u,2]$ into at most two such links per level, allowing zero links of a given length. The lower bounds sum to $-Ca$ for each segment after changing $C$. This controls the vertical pieces simultaneously for every grid cut $u$.

Connect to the actual cut by moving horizontally on row $-nu$ from $z-\delta_n$ to $z_n$ for one extension and from $z_n$ to $z+\delta_n$ for the other. The raw abscissa interval has length $2/n$. The largest Brownian oscillation there over $n+1$ rows, multiplied by $n^{1/6}$, is $o_{\mathbb P}(1)$ by reflection, with tail at threshold $b>0$ bounded by $C(n+1)e^{-cb^2n^{2/3}}$. The horizontal centerings together cost $2n^{-1/3}$. The other three scores involve fixed slabs. Their separate compact limits and Step 3 bound the probabilities of violations of the same three estimates as in Section 3, allowing an error $o(1)$ in the deterministic penalties. More explicitly use closed inequalities for deviations at least $a$ and the limiting tail at $a/2$. Applying the vertical bounds with threshold adjusted by a fixed factor now gives the same contradiction at $a=r^2/40$ for all sufficiently large $r$. Refresh increments and take the joint limit as in Section 3.

## 5. Dependencies and handoff

**Proved reduction, conditional on the stated reference inputs.** In [the third draft](../../manuscript/round-03/candidate.md) make the following replacements.

- Lines 20 and 1504–1510 can use [DOV, Theorem 1.3](https://arxiv.org/pdf/1812.00309v7#page=3) for compact sheet convergence and [Definition 10.1 and Theorem 10.9](https://arxiv.org/pdf/1812.00309v7#page=53) for existence with the prescribed independent slab laws and composition. Section 1 gives all other symmetries and tails used. A shorter source-based choice takes the tail and the name of the distribution from DOV, Definition 1.2 and Theorem 2.3. The determinant argument here checks the precise matrix convention without a further citation.
- In lines 1521–1541 retain the lattice argument for $P$. For $Q$ the shortest insertion is the Brownian coordinates, row jump and increment refresh in Section 3, invoking Theorem 11.1 in the shared exterior test. For fewer imported statements use Section 4 in place of that invocation. In the latter version the sole Brownian convergence theorem is the one already specifying the target sheet. For the smallest specialized input, [the construction from finite lists](sheet-only.md) also proves the existence and uniqueness of the landscape directly. Its fixed-cut test applies equally to the lattice and separates composition from the proof of strip confinement.
- In lines 1547–1572 allow a continuous horizontal coordinate and replace the exponential check by Section 2 through the repinning step at $m=0$. Step 6 can then stay unchanged for both kernels. In this use the arbitrary drift calculation and the optional adjoint may both be omitted. The transposed kernel is treated by the reflected time reversal, with no extra symmetry assumption.
- At line 1703 retain [DZ, Theorem 1.3 and equation (6)](https://arxiv.org/pdf/2412.13032v3#page=5) for the passage from separate output laws to a common landscape if using the draft's Step 11. For the last sentence apply Section 1 at $s=x=y=0$, $h=1$, since the centered diagonal at $N=2n$ is exactly evaluation there. No DV statement remains. In particular the one-point result concerns the specified matrix limit, and the field result still needs the joint identification step.

The one-row identity, reflection test, matrix calculation and fixed-time version of the strip estimate use only Brownian motion, finite-dimensional analysis and standard probability, including Itô's formula, Prékopa's marginalization theorem and weak convergence. None of these arguments uses a property of the nonintegrable weight density. The DOV input here differs from the predicate named `DOV22` in [the Lean interface](../../../../Lean/LPP/Paper.lean). The short version uses more of the published Brownian convergence theorem, and no change to the formalization is claimed.
