# C1 attempt log

2026-12-11 20:24 UTC. Read BRIEF.md and LESSONS.md. Initialized checkpoint.

## 2026-12-11 20:25 UTC · starting point

Read the project instructions, registry, controls, progress, Dec 7 addendum, R37 report and handoff, T1 partial check, R38 handoff and main arguments. Using only the recorded status. R37's logarithmic evidence at the diagonal depends on a finite-ring correction and R38 Section 4 quotes incompatible values. Neither is a bound. The first hypothesis before NC is square integrability. R29's upper-tail result is conditional as confirmed by inputs/checks/2026-12-06-busemann-upper-part-1-referee.md item 7 and its delta. The row sums here are directed horizontally.
 
Checked arXiv:2611.33433v1 Sections 1.5, 2.2 and 2.3, arXiv:1404.7786v4 Theorem 2.10 and arXiv:1510.00859v2 Theorems 3.1 and 5.2. The top-level exclusion in Theorem 2.2(a) leaves lower flats open. For Unif[0,1] choose the leftmost maximizer of f(t)+(t-1/2)^2. The infinite boundary slopes from R19, Theorem 1 Step 1, put it inside, differentiability uses the Nov 24 preprint, maximality gives quadratic contact of coefficient one. The monotonicity and mean from GRS hold. Avoid using the unverified diagonal. Local source copies in sources/.

Failed inference, same-environment gradients. For unique paths from starts A, B, C in that order on the horizontal row to z, all common vertices of the outer paths lie on the middle path by planar order of their positions on each common level and uniqueness of suffixes. Thus the dot product of the gradients of G(A,z)-G(B,z) and G(B,z)-G(C,z) in weights equals minus the number of vertices exclusive to the middle path. This sign is opposite to a lower bound and gives no size control. For a linear Gaussian example with Var(S_n)=n^β at 1/4≤β<1, the equal-block product is exactly (2^(β-1)-1)n^β at every configuration, by writing the finite Gaussian vector in independent normal coordinates. Alternatively use the unbounded stationary spectral example of R37 Proposition 4(3). This obstructs a sign-only argument. The number of exclusive vertices and correlations of paths in different environments may carry extra information.

## 2026-12-11 20:27 UTC · finite horizon and terminal comparison

Candidate proof for the missing moment condition. An infinite chain of small turns was the obstruction in R29. Stop instead after a large finite number J of doublings, and use monotonicity to bound the terminal vertical sum from below by one at a different, typical slope. At that slope two terminal points and (PV16) give L1 error O(N^(2/3) sqrt(log N)). Near the axis the leading square root bounds the relative increase of the direction at each doubling by an arbitrarily small constant, enough for every polynomial horizon. A quantitative KMT block comparison allows J=K^a for a<1/5. For an increment of size u it suffices to take the initial run length K of order u^(5/3), by comparing to the next column. Preparing the proof. This only handles the integrability prerequisite for adjacent-block covariance. The covariance bound itself needs a new input.

## 2026-12-11 20:30 UTC · first audit candidate

Wrote results/01-moments/proof.md. Direct checks of the exponents give b0 in (4α,1−α), the two error exponents α−b0/4 and (α−1+b0)/4 negative, and β<5α'/3 for the increment bound. The all-moments variant avoids KMT. The result is an author claim only. A close look at R19/PV17 gives L1 control at an auxiliary direction by subtracting two passage values and bounding the two nonnegative cocycle excesses by their means. No upper contact at the selected direction is assumed. With (M1), center and take variances at the chosen direction.

## 2026-12-11 20:31 UTC · numerical prediction N1 before simulation

Test whether positive horizontal covariance for a sparse bounded law could follow from association of all down-right edge increments with the path signs, and whether instead one should target only linear functions. Use a ring of horizontal gaps with fixed mean and one-server service updates. Compare uniform on [0,1] at mean gap 0.8, Bernoulli 0.05 at gap 0.27, 1/20 atom at one plus a width 0.1 uniform perturbation at gap 0.31, and a truncated sparse exponential at gap 0.4, with an exponential control at gap 2. Include other drift choices as diagnostics. For each test estimate the signs of the horizontal lag-one covariance, the covariance of outgoing (I,−J), and quadrant inequalities at thresholds near zero and at the top, plus adjacent sum products for unequal and equal small scales. R37 §7 and R34 Theorem 4(2) suggest the uniform law gives negative lag-one and the perturbed two-point law positive lag-one. The truncated sparse exponential should give positive lag-one by overdispersion. Prediction, speculative for Bernoulli, is that its lag-one sign will be nonpositive because it is geometric truncated at one. For the sparse cases with positive first covariance I expect failure of at least one full quadrant inequality, since superposed large service induces opposite motion of the two signed outputs. I expect the exponential control to have near-zero signs up to fixed-sum errors. These tests concern finite rings and finite times only. I will use raw sums as well as a heuristic order 1/ring-size correction when indicated.


## 2026-12-11 20:34 UTC · N1 results, numerical

The code in checks/ring.c and checks/ring_signs.py, summary script checks/read_signs.py and raw estimates checks/ring_signs.jsonl use length 4096, 8 independent seeds per case, burn 24000, every 53 rows, 192 recorded rows. See script header to reproduce. For mean 0.8 uniform the lag-one estimate was −0.03154 (empirical SE 0.00017). Bernoulli(.05) at .27 gave −0.00272 (0.00009). Bernoulli(.05) + .1 U at .31 gave +0.00208 (0.00011) but the 8,8 sum product −0.0167 (0.0038). The truncated sparse exponential at .4 gave +0.0257 (0.00049) and 8,8 product +0.415 (0.017). It gave Cov(1{I>2},1{J≤2}) ≈ −0.00256 (0.000027) but positive horizontal lag-one quadrant comparisons at most tested thresholds. Exponential control at 2 gave lag one −0.00170 (0.00183). Values are uncorrected. The fixed-total ring introduces correlations, and neither equilibration nor convergence in volume is established. The results favor studying horizontal association or inequalities for linear sums only over full signed down-right association. The observed change of sign in the perturbed two-point law cautions against extrapolating lag one.

Failed sufficient condition, horizontal and vertical signed negative dependence across the corner for a bounded law. There is an exact obstruction at the upper endpoint. Recovery implies that I>b and J>b are disjoint, and both events have positive probability by the independent innovation and positive mean excesses of results/01-moments Corollary 2. Thus Cov(1{I>b},1{J≤b})>0, precluding negative association of (I,−J). Positive association of these signed increments fails whenever their linear covariance is negative. Neither fact decides the weaker horizontal bound.


## 2026-12-11 20:37 UTC · shift by the tested block

Candidate analytic advance on nondegeneracy. The spectral resonance model of R19 Theorem 4(4) obstructs a black-box all-length inference from (PV13). Instead suppose the selected stationary row has small v(N). At heights m of order T=N^(4/3)(log N)^(−1/3), compare any possible exit k far from ρm with a column closer to ρm on the same side and in its own residue class modulo N. Convexity of the deficit gives a fixed-fraction gain of the far deficit despite lacking an upper contact. Layer concentration handles ordinary passages and the row correction has L² norm ≤p sqrt(v(N)) for p whole blocks. A union over N residues and distances p costs O(T² v(N)/N³) in the quadratic regime. Hopf or just using the first m+O(N) columns handles the rest. For each r near T this traps the antidiagonal position inside a window of width O(N) with high probability, separately for each r. Test B(0,Ne₁) against a ramp of independent centered scores in the slab. By stationarity the two gradient contributions after translation differ by the ramp moving (1−t_*)N and two edge effects of O(N). With uniform weights the derivative carries the factor ω(1−ω) by integration by parts. A path count keeps it positive on average. This predicts v(N)≥ c (N/log N)^(1/3) for every large N, still below linear. Writing and checking the proof.


## 2026-12-11 20:40 UTC · second audit candidate

Prepared results/02-variance/proof.md. For Unif[0,1] at every direction satisfying (V1) including our t_*, the author bound is c(N/log(2N))^(1/3) at every integer length. The two levels of centering in the calculation are (V6) and (V11). An initial formulation of the independence of boundary values in the proof of (V9) suggested uniqueness of the full finite path. Only uniqueness below the terminal level follows immediately from independent continuous interior weights, so I stated exactly that. The proof needs no far-tail rate from the ergodic theorem. For v(N)≤T/N the errors (V7) and the far maximal bound are O(1/log N) and O(T/N²). This is enough since we use means separately at each level. Corollary 2 permits γ<1/3 assuming NC and strengthens the conditional R37 exponent. No conclusion of linear variance without the covariance bound.


## 2026-12-11 20:41 UTC · two stronger routes that need more than a one-step coupling

For a bounded height correction U_x∈[0,1) to integer geometric LPP, try B'(x,y)=B(x,y)+U_x−U_y. Recovery forces the new service to equal W_x+U_x−A_x where A_x is the largest U among recovering successors, determined by the future. Under the stronger adaptation requirement that W'_x have a fixed law independent of that entire coupled future, floor(W'_x+A_x) has the same geometric law for almost every A_x. For a pair of possible shifts a<b, monotonicity of the floor implies floor(W'+a)=floor(W'+b) almost surely. Thus this requires a gap in the fractional support across each carry threshold. In particular a range of shifts dense in [0,1) forces integer-valued W' with the original law. The argument does not exclude a coupling adapted only to the new future or a different bounded correction.

For the comparison in (V5) a straightforward increase of T to order N² leaves the deterministic gain at distance N only of order one. The available ordinary passage bound grows as sqrt(T log T). Even diffusive-size noise cancellation in the passage difference would not meet this requirement. The linear lower bound needs a different estimate or test.

The next route examines exact down-right distributions represented by matrices, to exploit a law with controlled horizontal covariances. The absence of the ordinary scalar Burke product is not an obstruction to that larger class.


## 2026-12-11 20:42 UTC · obstruction to a finite matrix representation

For a uniform law, the joint down-right cut containing a vertical edge J₀ followed by the horizontal ray I₀,I₁,… cannot have finite matrix rank across that cut. After translation to [0,M], set K=min{k≥0:I_k>M}. This is finite by ergodicity and the positive excess probability, and J₀≤(K+1)M. Indeed J_K≤M by recovery, and J_i≤I_i+J_{i+1} by additivity and nonnegativity. But J₀ is unbounded. For a direct argument fix n, force all weights in columns 0,…,n−1 in R rows above the horizontal input to be at most ε, and those in column n to exceed M/2. Choose R a large constant times n and require the independent top-row horizontal sum at most twice its mean. If the recovering path from (0,1) reached the top before column n, its weight to the top plus the whole top horizontal sum would be less than the weight available on column n to the same top-right vertex, contradicting domination. Thus the horizontal sum from (0,1) to (n,1) is ≤(R+n)ε by stopping at column n. Forcing the n lower row weights above M/2 then makes J₀≥n M/2−(R+n)ε. The event has positive probability. If J₀ were indexed by finitely many possible hidden states for the cut, the functions u↦P(J₀>u,K≤k) would span a finite-dimensional space. Each has bounded support and their supports extend arbitrarily far, a contradiction. This rules out finite-rank joint cut laws, including finite matrices for corner flips. The horizontal row alone and infinite-dimensional representations remain candidates.


## 2026-12-11 20:46 UTC · failure of periodic height rounding

For the stationary exponential model, add a common uniform phase and apply the floor function to all heights. This commutes with the maximum and changes Busemann differences by less than one. It does not give i.i.d. new vertex weights. On an antidiagonal the original signed differences D_i are independent differences of independent exponentials of rates α,β with α+β=1 by the Burke property. Write heights h_i so that D_i=h_{i+1}−h_i. Neighboring parent maxima M_i=max(h_i,h_{i+1}) satisfy M_{i+1}−M_i=−(−D_i)^+ + D_{i+1}^+, with characteristic function αβ(1+s²)/((α−is)(β+is)) having strictly positive real part. Conditional on the maxima and the common independent uniform phase U, the indicators that the new service exceeds zero are independent with success probabilities exp({M_i+U}−1). Their covariance, by Fourier expansion and uniform phase averaging, is the sum over nonzero integer k of |c_k|² times that real part at 2πk, where c_k are Fourier coefficients of exp({u}−1). It is strictly positive. This rules out that choice of bounded correction as a way to transfer the exact Brownian law. The same test rules out dependence-free monotone periodic deformations with a nonconstant conditional exceedance probability. It leaves general couplings open.


## 2026-12-11 20:50 UTC · a spatial derivative and its evolution

New route for the full target. On an antidiagonal the slope dynamics has the form D'_i=D_i^+−(−D_{i+1})^+ + w_i−w_{i+1} for a suitable index orientation. The sum over a block has gradient the block indicator. For the conditional mean u_r of the block after r transitions, the derivative G_r(j)=∂_j u_r is the quenched probability that a marked discrepancy initially at j ends in the block. The mark chooses one of j,j−1 according to the sign of D_j. Thus 0≤G_r≤1, and the variance of the block in the invariant law is a sum of one-step conditional variances of u_r. For uniform weights the Poincaré upper bound for the latter involves the spatial difference of G_r. Investigate whether one can sum these terms via the loss of squared gradient norm under the Markov evolution seen from the mark. The issue is that the natural invariant distribution seen from a mark differs from the law on a fixed site, and a mark has deterministic drift conditional on the present profile. No estimate is claimed yet.


## 2026-12-11 20:52 UTC · prediction N2 before simulation

On an antidiagonal let D_i=h_i−h_{i+1}. From a common approximately stationary D, sample two independent evolutions h'_i=max(h_i,h_{i+1})+w_i, tracking the trajectory of every discrepancy and the selected ancestor of every site for r≤512. In a ring of length 8192 measure A_r(n), the mean clipped separation min(n,|X_r−X'_r|) of the paths of one discrepancy in the two evolutions. Also measure the same statistic weighted by the number C_i=1+1{D^old_{i+1}<0}−1{D^old_i<0} of arrivals from the preceding layer. Compare to H_r(n), the squared spatial gradient energy of the conditional block predictor. In two histories H_r(n) is estimated by twice the same-start endpoint coincidence minus the two shifted-by-n coincidences. Predict A_r(∞) of order r^(2/3), H_r(∞) of order r^(−1/3) and A_r^weighted smaller than A_r because high arrival count selects a shock. Thus the useful differential loss of unweighted norm A_{2r}−A_r may be much smaller than the sum of martingale losses A_{j+1}−A_j^weighted over j from r to 2r−1. If the ratio grows as a power, this would push against summing the dissipation estimate directly. Use the exponential control with mean-zero slopes of the exact product law, and uniform weights at mean-zero slopes. The quantities will also test an alternative comparison of the sum of H_j with A_{2r}−A_r. These are finite-size diagnostics.


## 2026-12-11 20:53 UTC · N2 results, numerical

Code checks/marks.c with checks/run_marks.py, raw checks/marks.tsv, checks/read_marks.py. Length 8192, six seeds, 96 pairs each, through 512 steps. Uniform uses a 32768-step burn and successive initial states separated by 513 transitions, so its approach to equilibrium and any ring bias are uncontrolled. The exponential sample begins each pair with independent signed differences distributed as differences of two mean-2 exponentials. This is a finite-range control. For n=1024 and r=256 the net growth A_{512}−A_{256} was 9.73 (0.02) uniform and 11.76 (0.06) exponential. The integral of H over that dyadic interval was 62.8 (0.73) and 59.1 (0.86) respectively. The extra sum of A_j−A_j^weighted was positive, 16.20 (0.21) and 19.82 (0.35). At n=8 the corresponding three numbers were 0.476, 1.689 and 0.486 for uniform. Thus the signed correction is material. Data to this scale are compatible with a uniform bound of the spatial integral by a constant times growth for the large n cases. They cannot resolve mild divergence, and do not predict equality. A uniform one-step estimate H_r≤C(A_{r+1}−A_r) fails at r=0 exactly, since H_0=2 and both A_0,A_1 vanish. In the deterministic sign update the two copies of a mark make the identical first step. A comparison over longer intervals is open.


## 2026-12-11 20:56 UTC · level sets of integer passage times

For weights W with P(W=0)=q and conditional positive part geometric on {1,2,…} of success r, observe the growth front just after completion of each integer level. Old eligible corners attempt with success r, newly eligible corners with success q within the same level. Bernoulli has r=1 and geometric r=q. For a transition between nested front paths x and y on a cylinder, let c(x) count 10 corners and let d_i be the nonnegative gap of their cumulative particle counts, d_i−d_{i−1}=x_i−y_i. The number of new cells is sum d_i. An old eligible 10 persists exactly when its d_i is zero. Counting trials gives the weight q^(sum d_i)(1−q)^c(y)(r/q)^c(x) λ^s for s such persistent corners and λ=q(1−r)/(r(1−q)). The connection with the planar cocycle and the front stationary law both require proof. For r=q ordinary reversal and equality of the cyclic counts 01 and 10 give the product of (1−q) per corner. For r≠q a persistent inner corner need not remain an inner corner in the reversed growth. Investigating invariant measures via this formula. The predicted simplest mismatch is between shared inner and shared outer corner counts. This is a different cut from the down-right deterministic path in the finite-rank obstruction.


## 2026-12-11 20:57 UTC · N3 plan before finite calculations

Check the integer-sweep cylinder transition exactly over rational q,r. Sum over possible full windings by adding q^L/(1−q^L) to λ^s at the least-area lift with some d_i=0. Prediction on cyclic half-filled lengths up to 10: each row sum is one. For r=q the stationary weights are proportional to (1−q) per 10 corner. For r=1, q=3/5 or r=1/5, q=1/2 they will depend on more than the count of 10. Test one- and two-step Markov descriptions via equal multiset of cyclic words of length 2 or 3, and check for exceptional parameter solutions symbolically on the smallest failing sizes. These finite statements concern only the stationary cylinder.


## 2026-12-11 20:58 UTC · N3 exact calculation, obstruction

In checks/sweep.py and checks/sweep6.py the kernel uses the formula in the preceding entry, grouped by rotations. Outputs checks/sweep_exact.out and checks/sweep6.out. The first attempt used an unavailable SymPy option, then a slow full matrix inverse. Replaced by rational elimination, with the stationary equation checked explicitly. All tested rows sum to one. At length six, three ones, use the order 000111, 001101, 001011, 010101. For L=(1−q^6)(Id−P), the difference of principal cofactors 2 minus 3 in one-based numbering equals
3 q r³ (q−1)^5 (q+1)^3 (q−r) (q²−q+1)^3 (q²+q+1)^2 .
Each entry of P is strictly positive for 0<q<1, 0<r≤1 by the lift with an extra winding. Its row sums are identically one as checked by polynomial expansion. The stationary weights are proportional to the cofactors since L has nullity one and right kernel the constant vectors. The second and third orbits have the same size and the same cyclic word counts up to length three, so for every r≠q this no longer permits a product of factors depending only on consecutive triples on all cylinders. For r=1 the ratio third to second is q/(q²−q+1), in particular 15/19 at q=3/5. At length 10 both tested nongeometric kernels also fail the four-letter test. This rules out only such cyclic prescriptions, not a planar Gibbs law or a Brownian limit. No assertion on the infinite stationary Busemann front uses the finite check.


## 2026-12-11 21:05 UTC · separated near-optima via positive association

Candidate advance. In a height-T slab, draw an independent stationary horizontal boundary F from the selected tilt. A maximizing exit K has mean centered ordinary reward ≥ minus E|F(K)−F(k*)| by the stationary identity. Suppose this error and the typical fluctuation of the stationary height are small compared to W²/T. If K places fixed mass in two separated ranges at distance W, each range offers an ordinary path of high reward with positive probability. Those two events are increasing in the slab weights, so Harris's inequality gives simultaneous offers with positive probability. Pick two strategies that on the simultaneous event use the low and high offer respectively and otherwise both revert to K. For independent fresh slabs the deterministic shape bounds the mean reward by minus the deficit at the mean chosen displacement. The two means differ by order W, giving a contradiction by lower curvature. A one-sided tail can be handled by bracketing either with a central event or with the opposite tail. Investigate uniformity in the offset, removal of rare event costs, and use of the N-periodic comparison from 02. The initial goal is to raise the exponent toward linear.


## 2026-12-11 21:08 UTC · quantified outline

For Unif at t_* let v(n)≤C n^β for every n with β<2−sqrt(2). Dyadic chaining and all finite unit moments give L² of the maximum centered row sum up to L bounded by C L^a for 1/(3−β)<a<min(1/2,1−β). For height T, let Y be one plus the weak L¹ norm of K−ρT, and Z=E|F_K| for the centered stationary profile anchored at floor(ρT). Dyadic Cauchy gives Z≤C Y^a. Write U for the centered unconstrained ordinary slab maximum and H for its stationary counterpart with boundary −F. The independent-slab inequality gives EU≤0; EH=0 and H+F_K is the reward at K. Thus E|U−H|≤2Z. Ordinary U localizes in a deterministic tube of width O(T^(3/4) (log T)^(1/4)) via (V1). Compare two independent restricted copies using parallel shifts d twice this width. Since H_d−H_0 is a difference of row sums, E|U|≤C(1+Z+sqrt(v(d)))=:D. This controls the ordinary offer at K in L¹ as well. Harris's inequality and thinning give weak L¹ of K about a median ≤C sqrt(TD), by comparing two policies whose means differ by at least pw/8 if a tail at distance w has probability p. The mean about ρT obeys the same bound, costing a logarithm to move from the median. Thus Y≤C sqrt(TD) log T, hence Y≤T^(1/(2−a)+o(1)). At T a little smaller than N^(2−a), Step 3 of 02 forces v(N)≥N^(1−a−o(1)), a contradiction. Writing as a third audit candidate. This would permit a one-sided bound with any exponent below 2−sqrt(2), including 1/2.


## 2026-12-11 21:13 UTC · stationary response in the backward cone, numerical plan N4

Aim at removing the resonance obstruction to scale estimates by showing that the spatial covariance kernel of each martingale contribution decreases in distance. One sufficient property is unimodality of the quenched probability p_j(x) that a path from x exits at j, conditional on the upper profile and with the intermediate slab resampled. If p_j as a function of x is nonnegative and unimodal, then translates have decreasing self-overlap by nesting of superlevel intervals. The two-threshold martingale kernel involves cross-overlaps, so unimodality alone may still need a common mode or nesting across thresholds. I will test short antidiagonal slabs with various deterministic terminal data, first on discrete two-point noise with tie preference and then on uniform noise. I expect log concavity to fail for some deterministic boundary, and I am uncertain about unimodality or the autocorrelation. Check an exact finite example before claiming an obstruction.


## 2026-12-11 21:15 UTC · N4 responses

In checks/response.py the small Bernoulli slabs at heights 2–7 were enumerated exactly, with thresholds for terminal data sampled from a fixed seed. In the height-four example with rewards in tenths ordered by sites 0,1,2,3,4,−4,−3,−2,−1 equal to (0,−23,−22,−19,−15,−7,−8,−13,12), the probabilities from starts 0,−1,…,−4 to use terminal 0 are (410,64,10,0,0)/512. Since 64²<410·10 this vector fails log concavity. This is a deterministic boundary, with no tie for zero, in a Bernoulli interior. No sampled profile broke unimodality or decreasing autocorrelation on this test. For the uniform law the separate search and recheck with 1,048,576 fresh samples per profile are in checks/continuous_response.py and its .out. At height four the first recheck had probabilities (0.99483,0.26941,0.07532,0.01282,0) suggesting the same failure of log concavity. Apparent small unimodality violations in the initial search did not persist on rechecking.

N4c prediction before simulation. Look at total positivity of order two for the probability matrix of a single discrepancy routed through the slab in its initial position and final position. If the two bounding competition interfaces have likelihood-ratio ordered laws, the single-endpoint response is unimodal. I expect this stronger condition may fail for a nonhomogeneous terminal profile and will use exact Bernoulli slabs to seek a counterexample.


N4c exact failure at height 3. In checks/ordered_response.py with upper heights (0,−8,8,−8,−13,−23,12)/10 in order 0,1,2,3,−3,−2,−1, the laws of the first start number k with optimal terminal ≤0 and <0 respectively, with start indexed by −k and k=0,…,4, have numerators (4,19,9,0,0) and (0,22,10,0,0) over 32. The likelihood ratio determinant 19·10−9·22=−8 is negative. The two cumulative rows remain ordered and their difference (4,1,0,0,0)/32 unimodal. Thus the obstruction is to this stronger order for arbitrary deterministic boundary data and fair Bernoulli interiors. Neither averaged order nor the uniform continuous case is refuted.


## 2026-12-11 21:19 UTC · N5 before simulation

For the sparse bounded exponential from N1 at mean horizontal gap 0.4, and uniform at 0.8 and the exponential control at 2, test linear predictions against threshold and convex hinge functions of the vertical sum. At one site define U(t)=Cov(I,1{J≤t}) and C(t)=Cov(I,(t−J)^+)=integral of U. A left horizontal block is conditionally a maximum of strip rewards minus vertical prefix sums. A lower bound would follow from a size tilt by a right horizontal sum increasing the expectation of all decreasing convex functions of vertical prefixes. I predict C(t)≥0 for all tested t in the sparse case even if U changes sign, and C(t)≤0 for most t for uniform except possibly very small thresholds. Include two-site and longer vertical prefixes and right horizontal sums to check if this stronger route should be ruled out. Finite ring only.


## 2026-12-11 21:20 UTC · N5 results and a flip identity

Checks/hinges.py with checks/ring.c and checks/read_hinges.py, outputs checks/hinges.jsonl. At each setting length 4096 and burn 20000, 1536 consecutive sampled rows plus 16 for the vertical prefixes, 8 independent seeds. Empirical standard errors refer to seed means. For the sparse law at horizontal mean 0.4, U(0) was 0.04305 (0.00027) and U(3) −0.002535 (0.000062). The hinge C(t) stayed nonnegative on the tested grid, peaking at 0.02262 (0.00033) at t=1.5; it also stayed nonnegative for the tested vertical prefix and horizontal block pairs up to length 16. For uniform at mean gap 0.8, C(0.9) was −0.02911 (0.000044) at one site. Exponential at 2 had one-site linear signed covariance −0.00085 (0.00147). These finite checks support looking at integrated threshold tests. Finite-time equilibrium and size effects remain uncontrolled.

For a cut separated at a vertex use left maxima of suffix sums and right minima of prefix sums, with arbitrary constants including a zero-length alternative. A flip inside a side preserves this form given the fresh service, since each expression comes from maximizing the height at a possible terminal. At the central vertex let U and V be exterior thresholds, A,B the incoming horizontal and vertical increments, and W the service. The two positive losses are F=(U−W−(B−A)^+)^+, L=(V−W−(A−B)^+)^+, with f=(U−W)^+, l=(V−W)^+. Since (f−F)(l−L)=0 one has Cov(F,L)=Cov(f,L)+Cov(l,F)−Cov(f,l)−E(f−F)E(l−L). Seeking control of the subtraction plus the service term after conditioning on W.


## 2026-12-11 21:22 UTC · a possible compensation for the service covariance

For one linear edge I and U depending on exterior vertical-ray data, write I=W+D^+, J=W+(−D)^+ with W independent of (D,U). Then Cov(I,(U−J)^+) is the integral over t>0 of E[1{U>t} χ_t(D)] where χ_t(d)=E_W[(W+d^+−μ₁)1{W+(−d)^+≤t}]. This function has a single change of sign, from nonpositive to nonnegative at d(t)=μ₁−E[W|W≤t]>0. The threshold d(t) is nonincreasing. If U is stochastically nondecreasing in D, the integral is at least the integral of P(U>t|D=d(t)) times Eχ_t(D). That multiplier decreases in t, so nonnegativity of all unconditional integrated hinges C(t) suffices, even when the unsigned threshold comparison changes sign. Need to check the regression and the extension to right horizontal sums, and prove the hinge signs.

N6 prediction in advance. For the sparse bounded law in N5, condition on ranges of D=I−J and look at P(J_above≤s|D) and P(H_right>u|D), where H_right is the immediate horizontal neighbor. Since large D can result from a large common service at the corner above, I expect global monotonicity to fail at large positive D. Test whether a threshold near d(t)≈0.35 still separates conditional probabilities. Also check equivalent averaged inequalities at the jump of D. Test uniform as a contrast within this numerical experiment.


## 2026-12-11 21:22 UTC · N6 results

The code in checks/regress.py and checks/read_regress.py uses 4096 sites, 1024 consecutive pairs after burn 20000, six seeds. See checks/regress.jsonl. For the sparse distribution at gap .4, the fraction with J_above≤0.35 was 0.935 in the bin 0.33<D≤0.35 and 0.843 at 0.35<D≤0.37, each with more than 72000 observations. In contrast at D=0 the fraction was about 0.768. This is a substantial drop at a positive D inside a region with a large overall gain relative to D=0. It suggests failure of full monotone regression. The one-sided inequality using the sign of χ_t is still possible with an averaged comparison rather than pointwise regression. Larger blocks are a further unresolved restriction.


## 2026-12-11 21:28 UTC · widening the exit argument

Under a hypothetical global upper bound $v(n)\leq C n^\beta$, try for $\beta<2/3$. The losses in 03-exits are the exponent $a>1/(3-\beta)$ for maxima in (E13), and the $T^{3/4}$ spatial separation used in (E9). The latter can potentially be reduced by disjoint occurrence. A pair of ordinary maximizing paths with distinct terminal columns cannot meet. For joint high values use the product bound on disjoint occurrence, paying only for large deviations of exit columns. For the maximal bound, a high site of a stationary profile gains a region of influence through an independent slab. To produce a large region, use the row version of the score test in 02-variance, centered at each median. Small $v(N)$ forces the distribution of stationary exits to have positive mass in two intervals separated by $N$ at some slab height of order $N^{1+\beta}$. Use a forward high ordinary path to the farther interval and a reversed high path to the nearer one, with their ends out of order. Crossing gives ordinary passage estimates to all intermediate columns. Propagation of a high profile site can then be tested by a sum of squared increments. The task is to control exceptional events and iterate the gain for maximal moments. No conclusion yet.


## 2026-12-11 21:29 UTC · ordinary quantiles

For $Y=1+\mathbb E|J-\rho T|$ with J an ordinary maximizing exit, vary the separation $d=\lceil C Y/p\rceil$ at each dyadic quantile $p$ of U, for both tails. The probability that the two ordinary maxima exceed the same threshold is at most the product plus $2Y/d$ by disjoint occurrence and Markov. Thus there is a disagreement of order $p$ on a quantile interval of mass a small multiple of $p$. On this event the mean difference is bounded by $C Z+C \sqrt{p}d^{\beta/2}$ by (E8) and row sums. Summing over quantiles loses at most a logarithm on Z, and the second term is summable since $\beta<1$. This should give $D\leq C\log(T) (1+Z+Y^{\beta/2})$. This removes the second loss above.


## 2026-12-11 21:29 UTC · apparent match of exponents

Plan for the first loss. Control $M_l=\max_{|k|\leq l}(-S_k)$ in $L^p$ for $p=4/3$. For Z use the top-conditioned mean absolute exit $s$, controlled by $Y+C(\sqrt{Tz}+z)$ with $z=\mathbb E[U-R(K)|F]$, using (E5) for fixed F and replacing one tail by J. The conditional probability of distance above $l\leq C T$ then has $L^2$ norm bounded by $C(Y+\sqrt{TD})/l$, which by interpolation to $L^4$ lets us sum against $M_l$ with exponent $h<1/2$. Above $CT$ use the initial $L^2$ estimate of 03 and the probability bound $CD/l$ from expected $|R(K)|$ and ordinary linear cost. For propagation at height $u=L^\alpha$ test a slab at variable height $T=L^{r(1+\beta)+h}/u$. Then $\sqrt{Tu}$ stays small compared to $L$ when $r<(2-h)/(1+\beta)$. The reference height upper tail should depend only on the initial maximal bound up to radius $\sqrt{Tu}$ and weighted sums above it via (E5) for fixed profile. The squared-increment test for propagated peaks costs $CL^{1+\beta}/(T^{1/(1+\beta)}u^2)$ which is integrable in $L^{4/3}$ when $\beta>1/2$. Need strict $r>1+\beta-2h$. At $h=\beta/2$ these inequalities meet only for $\beta=2/3$. Checking details.


## 2026-12-11 21:35 UTC · fourth audit candidate

Wrote results/04-spread/proof.md, STATUS.md and crossing.svg. The maximal moment method works at p=4/3. For l up to a constant times T, fix the profile, and use (E5) with K selected on the positive displacement tail and J elsewhere, then on the negative tail and J elsewhere. Conditioned probabilities have L² norm at most C W/l, so L⁴ costs its square root. Above that scale the linear ordinary deficit bounds the unconditional probability by C D/l and the initial L² maximal estimate suffices. For spreading choose the reference height conditionally. If the top maximum grows at most δul/R beyond R=max(√(mu),u), a high conditional reference would let us use one exit annulus with too large a mean displacement per cost. This is made quantitative in Step 6, and the dyadic losses are summable. The exponent inequality in Step 7 gives the subsequence bound for every β<2/3. Its numerical boundary is precise for this scheme since d>1/2+3β/4 and d<1 are required to reach β/2. The proof currently gives no bound on individual troughs beyond 02, and no upper bound on adjacent covariance. No review assumed.


## 2026-12-11 21:39 UTC · a queue distinction

I checked [Martin, Sections 2.2, 2.3 and Theorem 4.1](https://arxiv.org/pdf/0902.2026), local copy sources/batch.pdf. The Bernoulli-geometric batch queue has independent used services under the balance condition (4.1). In our vertex recursion the interdeparture gap is the quantity $I_n=U_n+A_{n+1}$, not the used batch service $D_n$ in that theorem. Even for binary service with probability p and input Bernoulli gaps of probability q>p, the start-of-service interval $T_n=U_n+A_n$ is Bernoulli by (2.5), while $I_n$ can be two with positive probability. Although the output differs by the telescoping term $A_{n+1}-A_n$, after one row the input to the next is no longer Bernoulli, so that using the same theorem layer by layer is invalid. The existence of a correction uniform over many rows is open.

Another structural issue for a continuous density f. In an antidiagonal height recursion $h'_i=\max(h_i,h_{i+1})+\omega_i$, writing $f(v)=e^{-c v}\phi(v)$ with $\phi$ log-concave nondecreasing allows a log-concave kernel after cancellation of $\exp(c\sum_i\max(h_i,h_{i+1}))$ by the input density. For a smooth noise such as a gamma density of shape at least three the output on a finite ring, before recentering, has a continuously differentiable positive density in the interior of its support by convolution, under a probability input. Dividing that density by $\exp(-c\sum_i\max(h'_i,h'_{i+1}))$ introduces an upward derivative jump across a tie, so the same relative log-concavity cannot be iterated as stated. This does not preclude other regularity of the limiting spatial distribution.


## 2026-12-11 21:40 UTC · resumed task

Ahmed authorized temporary subagents for this session until the quota transition and focused the task on the all-length one-sided covariance estimate at the selected uniform law and direction. Began three temporary author-side assignments, time-boxed to finish by 22:05 UTC or earlier on a transition, on slab comparison, queue flux and supplementary proof checking. They have no formal audit role. I am checking the full four proofs and their cited inputs personally before relying on them in this stage. No launch or account actions.


## 2026-12-11 21:43 UTC · own whole-proof check

Checked each of 01 to 04, the cited theorem statements in sources/ and the (PV16) bias argument, writing checks/whole-proofs-01-04.md and the checked .sha256. I find the results supported as author claims at the stated scopes, including all finite moments, (V2) at every length and (P2) only along subsequences. The merging corollaries require a covariance hypothesis. The supplementary author checker suggested explaining (V9) by splitting each passage at the deterministic level before taking the point-to-point limit, which also gives a version for all resampled values simultaneously. Under the continuous law distinct slab prefixes have nonzero differences in slab weight coefficients including the final slab vertex, so the optimal exit in (E6) is unique conditional on almost every profile.


## 2026-12-11 21:44 UTC · an exact uniform phase representation

For uniform weights take the additive height $h_x=B(x,0)$ and a common independent uniform $\theta$ in $[0,1)$. Write $h_x+\theta=l_x+u_x$ in integer and fractional parts. Conditional on the differences of future heights on the next antidiagonal and the reference phase at one future vertex, all current phases are independent uniform. Indeed the future reference phase remains uniform independent of the entire original environment by the common randomization. The original site noises on the current antidiagonal are fresh uniform variables and the future height differences use only later levels. Induction gives i.i.d. $u_x$ on the plane. Recovery becomes
$$
l_x=\max_{y=x+e_i}(l_y+\mathbf1_{\{u_x<u_y\}})\,.
$$
Thus horizontal rounded height differences have exactly the same means, variances $v(n)+1/6$ for $n>0$, and adjacent covariance $C(m,n)-1/12$ at every pair of positive lengths, since each individual phase is independent of the original field. This is a reformulation of the target with correlated edge costs given by comparisons of i.i.d. labels. It does not assert that $l$ is a factor of $u$ alone. Investigating how a shared phase affects two intervals and whether conditioning on the whole top profile can be replaced by local comparisons. Unlike the earlier rounding of exponential heights this uses the exact uniform law.


## 2026-12-11 21:46 UTC · sandbox resumption

Read checkpoint.md and checks/whole-proofs-01-04.md, and verified all four proof hashes. The earlier temporary team was no longer running after the migration. The latest user direction explicitly calls for parallel helpers. Started three sandbox research tasks on the down-right corner, two-sided adjacent decorrelation and Gordin or projective bound. Working on the exact all-length lower bound at the selected uniform law. No helper conclusion will be marked proved without my own check.


## 2026-12-11 21:48 UTC · replica exchange

Test two independent height fields pinned to agree at the common endpoint of adjacent horizontal blocks. The target is an upper bound on the expectation of the product of signed differences at their two outer ends. For uniform weights the finite-domain heights conditional on their future boundary have constant density on $\max(h_{x+e_1},h_{x+e_2})\leq h_x\leq1+\max(h_{x+e_1},h_{x+e_2})$. Given the two unordered heights at each vertex, exchanging the two labels on a region preserves weight when those inequalities hold at the boundary for both fields. Studying whether positive correlations across the pin can be bounded by configurations where this exchange fails. The issue is the upper constraint, which asks for one child near the parent and can require opposite labels on the children.


## 2026-12-11 21:49 UTC · failure of a free replica flip at a matched vertex

An explicit local obstruction holds even with uniform noise. If both parents at a fixed vertex have height 1, the unordered heights at each of the two children are $(-0.1,0.8)$. Both fields satisfy the uniform support condition exactly when their assignments of the two high labels to the children are opposite. Thus exchanging one child subtree while keeping the other fixed can violate the upper constraint at the matched vertex. This remains so in a small open neighborhood of the three height pairs, including when one field is pinned to the other at the parent. Both children can be given common children of heights near −0.15 on the next level so the configuration satisfies the inequalities farther on. Other assignments, such as children with both heights in $(0,1)$, allow free exchange. A signed cancellation after integrating over the unmatched-child events is not excluded.


## 2026-12-11 21:51 UTC · first-row innovations

At the split $0$, let $X=B(-me_1,0)-m\mu_1$ and decompose $Y=B(0,ne_1)-n\mu_1$ into the sum of centered site weights in the right block and the centered positive parts $(B(x+e_2,x+e_1))^+$. By (V10) applied after translation, the covariance with the site-weight sum is between $-C$ and $0$ uniformly in $m,n$. Indeed the path from the left starts to visit the right block on row zero only if it passes through the split, in which case it follows the same path thereafter, and the expected number of sites visited from zero is bounded by (M1). More generally a bounded function of a right edge's fractional part, with zero integral, is independent of the future except for its own site's conditional uniform translation. Resampling that weight can affect a left block only by an initial horizontal run reaching the site. This suggests controlling the entire right sequence of fractional parts separately. The centered positive parts still carry conserved fluctuations.


## 2026-12-11 21:52 UTC · an integer decomposition and a necessary identity

For each edge put $f=\{B\}$ and subtract it from the increment. On any finite forest of lattice edges the $f$ are i.i.d. uniform by the independent height phases and deletion of leaves. At a vertex let $a,b$ be incoming horizontal and vertical phases, $c,d$ outgoing. The difference of integer parts out equals the difference in plus $\zeta=a-b-c+d\in\{-1,0,1\}$. The outgoing integer parts are disjoint by recovery. Conditioned on both full incoming edges, $\zeta$ has mean $a-b$ and can take only zero and the sign of $a-b$, since the fresh service is uniform. The covariance field of $\zeta$ is the lattice Laplacian with diagonal $4/12$ and neighboring values $-1/12$, by pairwise independence of the edge phases. These facts do not give independence of the integer parts from the adjacent fractional data.

Also if $A_i$ are centered upper row increments and $J_i$ centered vertical edges from row zero to row one, stationarity gives
$$
\sum_{j=0}^{n-1}\big(\operatorname{Cov}(A_j,J_0)-\operatorname{Cov}(A_{-j-1},J_0)\big)
=-\operatorname{Var}(J_0)+\operatorname{Cov}(J_n,J_0).
$$
This follows by expanding the lower sum as $\sum A_j+J_0-J_n$. Thus the antisymmetric cross terms are bounded in partial sums. Symmetric cross terms, and the horizontal autocovariance, are not estimated by this identity.


## 2026-12-11 21:54 UTC · signed perturbation of the vertical ray

The corner representation in notes/corner/REPORT.md gives a scalar response viewpoint. For a function $G$ of the vertical ray $J=(J_0,J_1,\ldots)$ write $\nu(G)=\mathbb E[(I_0-\mu_1)G(J)]$. The westward one-column transfer $P$ on this ray is the queue map with a fresh independent column. For $g$ the expected centered first horizontal output given its input ray, $\operatorname{Cov}(I_0,I_{-k})=\nu P^{k-1}g$ for $k\geq1$. It would suffice that the negative part after summing over $k$ have a finite fractional moment of order greater than $3/4$. Investigate transporting a positive and negative part of this signed perturbation through a common environment. Simple conditioning on a full right quadrant still has the R34 obstruction.


## 2026-12-11 21:55 UTC · commuting operators

Write $S$ for the vertical shift on functions of the upward ray $J$ from zero and $P$ for the transfer with an independent column to its west. They commute, $S$ is an isometry, and $P$ is contractive on $L^2$ of the stationary ray law. Set $f=J_0-\mu_2$, $g(J)=\mathbb E[I_{-1}-\mu_1\mid J]$ and $\nu(G)=\mathbb E[(I_0-\mu_1)G(J)]$. The identities to exploit are
$$
(I-S)g=(P-I)f,\qquad \nu((I-S)G)=\langle f,(P-I)S G\rangle .
$$
The second follows from $I_0=I_0^\uparrow+J_0-J_0^{\rm right}$ and the fact that the upper tail of $J$ can be generated from the right column without using its bottom edge. Hence $C(m,n)$ formally equals $\langle f,S(I-P^m)(I-P^n)/(1-S)^2 f\rangle$. The quotient needs a limit. The natural $L^2$ representation of $S$ on centered functions is a unilateral shift, so $P$ is an analytic operator multiplier. Investigating how the queue structure restricts the behavior near frequency zero.


## 2026-12-11 21:55 UTC · corner intertwiners

Let $S_H,S_V$ be the unilateral shifts on centered $L^2$ functions of the horizontal and vertical outward rays, let $P$ be the westward transfer on vertical rays and $Q$ the southward transfer on horizontal rays. Let $U$ send horizontal functions to their conditional mean given the vertical ray at the common corner. Exactly
$$
S_V^* U=UQ,\qquad S_H^* U^*=U^*P\,.
$$
Indeed the vertical tail starting a step above zero is independent of the fresh bottom row given the upper horizontal ray, and likewise transposed. In particular
$$
(S_H^*)^m h=U^* P^{m-1}g
$$
for the centered first horizontal increment $h$ and $m\geq1$. The coupling operator obeys two Hankel-type relations on the full centered spaces. Exploring whether the two relations together force rapid decay of these particular matrix elements. In the deterministic delayed model $P=S_V$, $Q=S_H$, the relations are just the Hankel condition and allow rough kernels.


## 2026-12-11 21:57 UTC · a finite-height contribution to NC

To control the part through a slab of height $T$, it suffices for uniform weights to bound the expected total length before a path enters the top by $C T$. This follows without the hypothetical global variance bounds in 03–04. For $u\geq C T$, a path with $K_T\geq u$ reaches column $u$ while still below height $T$. The ordinary shape near the horizontal axis gives $L(0,(u,y))\leq (m+\eta)u$ simultaneously for $y<T$ outside exponentially small probability. Domination and the fixed auxiliary lower bound (M4) in 01 cost at most $C u^{-1/3}\sqrt{\log(2u)}$. For $u\geq T^{1+\epsilon}$ use the finite sequence of doublings in 01 starting at level $u$ with transverse fraction already at most $T/u$. Taking $b_0<\epsilon/(1+\epsilon)$ and $\alpha<b_0/4$ gives a stretched exponential there. Combining gives $\mathbb E K_T^p\leq C_p T^p$ for all fixed $p$. Variance in the slab conditional on the top profile is then at most $C T$ by a gradient bound. The covariance between the two blocks has a contribution of absolute value at most $C T$ from that conditional covariance for every $m,n$. The remaining covariance of the predictors is the main unresolved term.


## 2026-12-11 22:04 UTC · finite conditional covariance, whole-proof check

[05, Theorem 1](results/05-slab/proof.md) and [self-check](checks/whole-proof-05.md) record the identity and estimates. In the far tail, pigeonholing horizontal steps into $T$ rows and applying (M1) at deterministic starts already works. This shortens the proposed doubling argument at 21:57. There is a negative correction of at least logarithmic size when both separations exceed $T^{1+\epsilon}$. Thus a monotonicity argument dropping the fresh noise as a nonnegative contribution fails even on the selected model. At $T=\lceil (m+n)^\gamma\rceil$ the precise remaining gap is (B4) for the predictors $A_T$, with the same exponent. Subtraction of the shared upper profile is not available by independent resampling in the two slab rectangles.

The three active helpers have written checkpoint reports with conditional and partial claims. I am checking their proofs in the current workspace before using them.

## 2026-12-11 22:06 UTC · sandbox helpers, check 1

[First check](checks/helper-01/README.md) covers all three frozen notes. I checked the conditional NC comparison (DC5), transport at three labels (AD7) and (AD8), the mean exit bound (AD4) saving a logarithm in (P14), and both the projective criteria and spectral lower bound (J3). The three exact gaps are coupling the size-tilted vertical profile with small one-sided error (DC4), two-sided control of adjacent correlations (AD1) and bounding even one natural predictor as in (J1) or the reversed lower limit in Proposition 2. Lower spectral bounds alone do not control the prediction norms. The three-label transport estimate has the extra variance hypotheses on the neighboring labels.

## 2026-12-11 22:08 UTC · two transfer identities near frequency zero

For the commuting shifts and transfers of 21:55 write $G_m=\sum_{i<m}P^i g$, $B_n=U\sum_{i<n}S_H^i h$ and $C(m,n)=\langle G_m,B_n\rangle$. Then $(I-S_V)G_m=(P^m-I)f$ and $(I-S_V^*)B_n=S_V^*(P^{*n}-I)f$. This gives the earlier formal formula rigorously as the limit of $\langle f,S_V(I-P^m)(I-P^n)(I-r S_V)^{-2} f\rangle$ as $r\uparrow1$. In fact $(I-S_V)(I-rS_V)^{-1}$ and its adjoint tend strongly to the identity on the centered space by the unilateral shift decomposition and bounded convergence, or by mean ergodicity.

For scalar multipliers equal to generating functions of critical reciprocal integer delays a branching argument would force zero cross correlations unless both delays were deterministic. Shifting a horizontal argument once replaces the vertical argument by $P$, and the reverse operation uses $Q$. Applying alternately $j$ times and then a random number of times with the probability generating function $P(z)^j$ iterates the composition of the two generating functions. With scalar nonnegative coefficients, mean product one, and positive chance of extinction, the critical Galton–Watson process dies. Thus the corner matrix entries for fixed innovations would be constant, hence zero by mixing. The genuine multipliers act on the full innovation spaces. A probability interpretation of all their coefficients is unavailable, so this is an obstruction to scalar closure, not a decorrelation proof.

## 2026-12-11 22:10 UTC · exact rounding of cumulative idle time

Use the upper row $A_i$, fresh weights $W_i$, outgoing horizontal $I_i$ and vertical $J_i$ as in (J7) of the checked projective note. Conditional on $A$ the sequence $e_i=\{I_i\}$ is i.i.d. uniform by triangular conditioning from the right. The fractional recursion is $b_i=\{b_{i+1}+e_i-A_i\}$ for $b_i=\{J_i\}$. For each fixed $j$, $b_j$ is uniform independently of the full $A,e$. Indeed at the end of each finite window $b_{n+1}$ is uniform given $A$ by the fresh weight, and the $e_i$ in the window are independent uniform even given all the later fresh weights.

The unrounded workload and idle time are
$$
R_j=\sup_{k\geq j}\sum_{i=j}^{k-1}(e_i-A_i),\qquad T_j=(A_j-e_j-R_{j+1})^+\,.
$$
Since the fresh service transformed to $e$ is a uniform translation at each site, $J_j=\max(b_j,J_{j+1}+e_j-A_j)$. Negative drift and integrability let this iterate to infinity. Each term of the resulting supremum is the least number with fractional part $b_j$ above the corresponding partial sum, so $J_j=R_j+u_j$ with $u_j=\{b_j-R_j\}$ a single uniform phase propagated by $u_j=\{u_{j+1}-T_j\}$. As a result
$$
I_j=e_j+T_j+u_j-u_{j+1}\,.
$$
The integer part counts the points of a uniformly shifted integer grid in consecutive intervals of lengths $T_j$. This representation has the same law even given the upper row as the familiar $I_j=e_{j-1}+T_j$ using the original independent uniform services shifted by one. The phase identity uses no independence between successive idle times. Investigating the remaining covariance of the real or integer idle times.

## 2026-12-11 22:14 UTC · N7 predictions before simulation

Test (I2) in finite rings. The proof is for the plane. Fixed row totals, finite burn and bias at rare unstable inputs are separate issues on a ring. Use independent repetitions at means 0.70, 0.80 and 0.62, without equating any of them to the unknown $\mu_1(t_*)$. Use equal and unequal lengths including $1,n$. I expect the observed changes from $C$ to $C_D$ and $C_N$ to agree within sampling error with the finite sums of $b_j$ in 06 for all tested pairs. With $C$ becoming more negative as in R37 §7, I predict both $C_D$ and $C_N$ will be negative already at some equal lengths at most 64 at mean 0.8, although $C_D(1,1)$ may be positive. A negative value on a finite ring only tests an approach to the planar problem, since the fixed total forces negative dependence somewhere. For comparison I will list a heuristic correction by the variance per site of a window of length 128 times $mn$ divided by the ring size, estimated from the original row. That correction is unproved.

## 2026-12-11 22:16 UTC · N7 and the sixth check

The formulas for both sequences are in [06-idle](results/06-idle/proof.md), with [whole-proof check](checks/whole-proof-06.md). The integer correction in (I2) starts at $b_1$ and the idle time correction at $b_0$. These are bounded for *all* block pairs. The independent fresh series in each case changes the Brownian variance by $1/12$ in (I4).

Numerical N7. Reproduce in checks/ with `python3 run_idle.py >idle.tsv` and `python3 read_idle.py >idle.out`. Ring length 8192, 32000 burn, 512 recorded rows spaced 39 apart per seed, six independent seeds per mean. At mean 0.80 the raw equal-length covariance of the idle time was $0.014108\pm0.000058$ at length one and $-0.026198\pm0.003321$ at 16. The integer result was $-0.015012\pm0.000083$ and $-0.112663\pm0.003657$, respectively. At 16 the unproved additive size correction of $0.004368$ would still leave both negative. Thus seeking positive association of either whole series is questionable. At mean 0.62 and length 16 they were both positive. The predictions of (I2) were within two empirical standard errors in 33/39 idle time and 36/39 integer comparisons. The largest discrepancies in units of this error were 3.29 and 4.19, both at 0.62. So the prediction of agreement within sampling errors for every test should be qualified. These are correlated comparisons with six seeds each, at finite sizes and times, without a proved conversion to the plane. No conclusion about the sign on the actual stationary infinite lattice or the direction $t_*$ follows.

## 2026-12-11 22:19 UTC · interpolation with stationary boundaries

Take two independent upper profiles and interpolate their heights in a common slab. At each fixed interpolation parameter the boundary law is translation invariant in its increments and independent of the slab. The terminal map $K(x)$ from a starting column to first entrance is nondecreasing, with $\mathbb E(K(x+1)-K(x))=1$ under integrability. The derivative of the output edge with respect to this interpolation is the sum of the differences of the two input increments over that gap. The gaps partition the top row. Their correlation with the input can be handled by charging each site its share of a gap average, bounded on long gaps by a centered maximal average of the input at that site. Short gaps are bounded by their count times their maximum length, with moment truncation. The two missing quantitative inputs are a noncoalescence rate uniform in the interpolation parameter, and a rate for the maximal average of the input at $t_*$. The first calls for extending the independent-boundary parts of R31. Using only its stationary cocycle conclusion for an interpolated boundary would be unjustified. Even polynomial approximation of a single site does not directly give the target block estimate.

## 2026-12-11 22:20 UTC · bypass of the interpolation gap count

A deterministic replacement avoids needing R31 for interpolated data. For two upper profiles $a,b$ in the same slab write $u_x=\max_j(G(x,j)+a_j)$, $v_x=\max_j(G(x,j)+b_j)$ and $z_x=u_x-v_x$. At successive strict extrema of $z$, use the optimizing column for $a$ at each high point and for $b$ at each low point. Planarity forces these selected columns to be strictly increasing. For example $x<y$ and $z_x>z_y$ imply $K_a(x)<K_b(y)$ since otherwise exchange of crossing tails gives $z_x\leq z_y$. At a high point $z_x\leq (a-b)_{K_a(x)}$ and at a low point the reverse estimate holds using $K_b$. Thus the total variation over initial points is bounded by a sum of absolute increments of $a-b$ over disjoint intervals on top. Moreover the number of terms is bounded by the sum of the numbers of distinct values taken by the two original exit maps. This last fact follows directly from the strict order, even without monotonicity on stretches with fixed optimizing columns. It pays only the noncoalescence rate of the original two profiles. The next step is to sum over arbitrary selected disjoint intervals and control their long and short costs simultaneously.

## 2026-12-11 22:30 UTC · raised concurrency and sign calculation

The user explicitly requested the larger parallel split. At the earlier limit the system refused a fourth helper. After the increase I resumed corner, diffusivity and projective and started sign, idle, moments and nondegeneracy. All seven showed running at 22:30:12. Their files are in the corresponding notes/ directories, with the older frozen checks kept separately. No claim from a new helper is taken as proved on receipt.

The uniform law permits a direct test of a stronger, conditional sign estimate. For fixed upper row $A$, use $J_i=W_i+(J_{i+1}-A_i)^+$. Put a very large $A_0$ and take $A_1,\ldots,A_{n-1}$ near zero with another very large $A_n$. In the reset limit $J_0=W_0$ and $J_1=\sum_{i=1}^n W_i$. The adjacent covariance at lengths $1,n$ then tends to $-n/12$. At fixed lengths $1,1$ choose instead $A_1=N/2$, small $A_2,\ldots,A_N$ and a large $A_{N+1}$. Then the limit covariance is $-1/12+\mathbb E[(Z-N/2)^+]\mathbb E[(N/2-Z)^+]$ with $Z$ the sum of $N$ uniforms. It grows unboundedly. The missing detail for this obstruction is support with right-tail control in the actual model.

For $t_*$, symmetry gives $t_*\leq1/2$ so $\mu_2=f(t_*)-t_* f'(t_*)\leq f(t_*)<1$ by a path count. Force weights in column $q$ and rows 1 through $R$ near $c\in(\mu_2,1)$. The total vertical cost in column $q+1$ is typically near $\mu_2 R$, hence $A_q$ becomes arbitrarily large. On the first fixed $L$ rows the vertical increments in column $q$ then coincide with those forced weights. Flush old horizontal mass in columns $0,\ldots,q-1$ with small weights above row $L$ using $J_q^r\geq c-\epsilon$ and an ordinary bounded top sum at row $R+1$. In the lower $L$ rows grow any desired input vector by small increments distributed over $L$ steps with total growth per step less than $1-c$. This should keep the conditional moments of $J_{q+1}$ under control by selecting the right cone before the forcing.

## 2026-12-11 22:36 UTC · checked prediction and conditional sign

[07](results/07-variation/proof.md), [check](checks/whole-proof-07.md). Under R31 as recorded, the $p$th moment of prediction of $I_0-I_k$ from all columns at distance $d$ is at most $C_p k d^{-1/4}\log^{4p+5/2}(2d)$ for $1\leq k\leq d/2$. If $v(n)\leq C n^\beta$ for one $1<\beta<2$, (O5) controls independent upper profile replacements by a power of the noncoalescence probability without requiring coalescence under interpolated data. The latter variance upper bound and the undifferenced predictor at the required rate remain open.

[08](results/08-sign/proof.md), [check](checks/whole-proof-08.md). The stronger pointwise sign estimate fails at the actual selected direction. Conditional on the upper row, adjacent block covariance at each fixed $m,n$ has essential infimum $-n/12$ and infinite essential supremum. Finite prescribed inputs have support with simultaneous control of the next boundary by Lemma 3. Idle time covariances are nevertheless nonnegative conditional on this same upper row, since all idle times decrease in all the fresh services. Subtraction of the exact site correction still leaves the covariance of the predictors in (B4) without a bound. This is a failure of uniform conditioning, not a negative answer to (B4).

## 2026-12-11 22:41 UTC · fixed apertures, tilted pairs and the sign

I checked the argument through (DC16) in notes/corner/REPORT.md. Many quadratic contacts in a fixed interval force an excursion to stay off the characteristic through a prescribed number of doublings. The terminal comparison works with the auxiliary upper contacts in 01. There is no uniform modulus in the aperture. This permits resampling outside fixed cones, including separation of two different, diverging directions. A single-step finite geodesic comparison bounds the effect of resampling a site by the event that an old or new recovering path visits it before coalescence. Infinite resampling still needs a limiting argument.

For the antidiagonal notation in the diffusivity report, use three quadratic contacts with labels $a_0<a_1<a_2$ in decreasing order of horizontal fractions. Expand $D^1_0=D^2_0-V_0$ and $D^1_k=D^0_k+U_k$ at $k>0$. Rearranging gives
$$
 \operatorname{Cov}(D^1_0,D^1_k)=
 \operatorname{Cov}(D^2_0,D^1_k)+\operatorname{Cov}(D^1_0,D^0_k)
 -\operatorname{Cov}(D^2_0,D^0_k)-\operatorname{Cov}(V_0,U_k)\,.
$$
The first three terms use diverging, separated fixed labels. The negative contribution is the excess density of a pair in the order forced to meet in (AD8). An estimate on the sum over such excesses would address the sign step. A naive use of (AD8) charges all meetings up to a late coalescence time of order $k^4$ up to logarithms. At fixed label separation this overcounts by a power even compared to the trivial product bound. The same decomposition applies to horizontal increments. Work on the sign of the deviation from the mean meeting count, with separate controls on very close labels.

The fresh-weight transport comparison at 22:39 uses the previous idle index $K(i)$ on the horizontal row. For a smooth function with derivative $G_i$ at the output, the input derivative is $H_i=G_{K(i)}$ and the service derivative is $G_i-H_{i-1}$. On an idle at $i$ the latter is $H_i-H_{i-1}$. An independent redraw of the services conditional on input $A$ that makes $i$ busy forces the two newly evaluated $H$'s equal. This compares the squared difference with conditional variances divided by the redraw probability. The denominator can vanish when all forward partial sums of $A-1$ at $i$ are nonnegative, as the diffusivity helper observes. Moreover the busy branch does not sample $G_i$ at all. This rules out using that local comparison alone.

## 2026-12-11 22:46 UTC · second helper check and fixed-aperture use

I checked the [fourteen frozen notes](checks/helper-02.md). The dyadic-only lower bound would suffice for positivity and an antidiagonal projective estimate suffices for the horizontal limit. Neither is known for the selected input. The fresh slab cost improves from $CT$ to $CT/\log(2T)$, with a lower bound larger than every fixed multiple of $\log T$ eventually. The unconditional sign of the remaining predictor has not been determined.

At (DC12) take recovering paths at a fixed large multiple of a tested block length. On the event both stay within a small fixed aperture, sandwich the Busemann difference by two ordinary passage differences to these deterministic-level random targets. The shape error for those differences is arbitrarily small relative to the block by continuity of the gradient. This gives all polynomial orders for deviations of fixed relative size. It also permits a disjoint-cone coupling with no appeal to a later coalescence tail. Shrinking the aperture needs a quantitative spacing of the many contacts in (DC14). The lower quadratic support only at the chosen direction supplies no such spacing on its own.


## 2026-12-11 22:47 UTC · crossing different labels in the covariance formula

For two distinct slope labels and even the converging order of the two initial sites, the expected number of common vertices of the two recovering rays is at most $C_\epsilon(1+d)^\epsilon$ at initial separation $d$, for every coupling with correct marginal environments. Both directions have the fixed-aperture estimate for disjoint angular intervals. A meeting after time much larger than $d$ would violate it, and two meetings at distance at least $d^\epsilon$ would violate it for a suffix from a common vertex. Union over the potential meeting sites. For covariance, use a product-space interpolation for resampling the weights, retaining full i.i.d. marginals for two fields conditional on the interpolation parameter. The two one-site gradients then contribute only on a common visit in a coupled environment. The one-site kernel needs a common coupling independent of the tested site, or at least a bounded density relative to one common coupling. Uniform resampling gives such a bound at a cost integrable or logarithmic in the interpolation parameter. Work on this for all block lengths with fixed distinct labels.


## 2026-12-11 22:52 UTC · two-slope covariance

[09](results/09-labels/proof.md) and [whole-proof check](checks/whole-proof-09.md). For a fixed pair of different slope labels, the covariance between two arbitrary Lipschitz functions, each of one Busemann difference, is bounded by $C_\epsilon (1+d)^\epsilon$ for every $\epsilon>0$, with $d$ the largest distance between endpoints of different differences. For horizontal intervals with the left direction more vertical the bound decays faster than every power of the gap, including a constant at zero gap. Gaussian interpolation of uniform weights and finite projections allow the ray-counting argument in every coupling. The exit statement now applies to the complement of the whole exposed face, and fixed relative errors of the two axis sums also have tails of all polynomial orders. In the expansion of the adjacent covariance only a centered product of the two nonnegative slope differences remains, exactly (L10). The Gaussian bound does not extend to the same-slope term, because meeting again places no constraint on the angle of the common segment. Even choosing both replacement directions on one side of $t_*$ and dropping a nonnegative raw product would cost a fixed positive multiple of $mn$. The constants of (L1) and (L2) are not uniform in that limit.


## 2026-12-11 22:54 UTC · first pair coalescence and covariance tensorization

[Krishnan, Rassoul-Agha and Seppäläinen](sources/2610.27433v1.pdf), Theorem 1.1, treats the first coalescence time for $a,a-e_1,a-e_2$ in compatible stationary directed families. No general three-start estimate for the classical uniform model follows from their Theorem 1.2. For adjacent blocks and a fixed coordinate of the environment, condition on all other sites. The three starting heights are maxima of a fixed quantity and a translate of that coordinate. The derivative supports of the two adjacent differences, if of opposite signs, are nested intervals sharing the central threshold. The one-coordinate covariance is then bounded below by minus the probability of a simultaneous opposite derivative, hence of a visit by the center path with both neighboring paths still distinct. This by itself does not telescope. Conditional predictors average many different inverse intervals. For a random monotone map on three starts with image triples $(0,0,1)$ and $(-1,0,0)$ equally likely, the marginal probability of hitting zero has values $(1/2,1,1/2)$ despite there being no simultaneous triple survival. The adjacent gradients of those probabilities have negative product. Investigate a change of coupling at two histories or a cancellation after summing over offsets, with the extra order coming from an actual last-passage boundary.


## 2026-12-11 23:01 UTC · strict endpoint and centered meeting counts

The [third author check](checks/helper-03.md) covers the two endpoint proofs and the improved positivity criterion. The [result](results/10-endpoint/critical.md) excludes $v(n)\leq C n^{2/3}$ at all $n$. The proof first removes logarithms from the record maximum argument in 04. Under the hypothetical upper bound, testing the sites of a path against indicators that omit their own row then gives two absolutely continuous marginal laws in the environment seen from a first entrance. The two normalized profiles must cancel by a stochastic order argument. A bounded-density change in a tube makes a positive density of far terminal sites inaccessible by a gap of the same order, contradicting that cancellation. This establishes the strict limit superior with no all-length strengthening. It raises the permissible exponent for positive linear variance at dyadic equal lengths to $2/3$ inclusive.

I checked the [rank counting](checks/r03-moments/meeting.md) and [stationary trajectory formula](checks/r03-moments/palm.md). Formula (L4) requires the sum of the centered trapezoid counts in (MC9) to be at most $C(m+n)^\gamma$. A bound on the absolute count alone scales like $mn$ and has the wrong precision. Formula (MC13) now holds at author level by (L2). A decomposition of its two opposing terms is being checked. The corner transport at (DC22) retains a positive linear contribution for a single fixed-label tilt. The sign needed for (L10) concerns its excess after subtraction.

A separate spatial test uses independent uniform phase labels from (IS2). Rotate a lower ideal separating two roots and project onto the nonzero total Fourier frequencies on that ideal. For one root this gives a uniform phase of variance $1/12$. Cauchy–Schwarz against the sum of these projections would give a linear lower bound if the mean of the sums of their pairwise overlaps were bounded. Ring measurements [idle P2](notes/idle/log.md) suggest slow decay for two cuts at comparable depths. These are finite-time observations and no summability claim follows. The next approach uses the middle geodesic and the two independent sides given its corridor.


## 2026-12-11 23:05 UTC · path state and two kernels

I checked the middle path factorization (DC23)–(DC28) in the corner report. At common finite targets, absence of a better excursion on either side is a product event conditional on the revealed paths and intervening weights. Monotone exhaustion followed by a reverse martingale limit preserves conditional independence. The cone lists yield a stationary Markov family $\mathcal P_x$ along down-right paths without identifying the residual tail as trivial. At the selected direction geodesics from all roots coalesce by [GRS, Theorem 2.2](sources/1510.00860v3.pdf). Write $P$ for the conditional right shift and $Q$ for the conditional downward shift on this state space. Then $P Q=Q P$. With the phase $\exp(\mathrm i\theta B)$ the analogous identity holds, and the ranges of $P^\theta$ and $(Q^\theta)^*$ have a common factor $\exp(\mathrm i\theta\omega_0)$ times functions of the other weights. The reversed variables average against this factor. Under (DC28) both next-state actions are explicit after the first step is known. One side is determined and the other has the law of the losing neighbor given the winner and the sign of the height difference. The common path and weights generally carry information shared by both predictors. Conditional independence by itself provides no sign. I am looking at the two kernels on the range orthogonal to the initial weight and simultaneous tilting in the uniform-label representation.


## 2026-12-11 23:09 UTC · selecting the numerical slope, prediction N8

For $a\in[0,1]$ write $M(a)=\max_{0\leq t\leq1}(f(t)-at)$. The selected slope $a_*=1-2t_*$ is the largest maximizer of $M(a)+a/2-a^2/4$ by the tangent representation of the square and symmetry. The horizontal mean is $M(a_*)+a_*$. To measure the direction independently of equilibrium on a ring, run ordinary point-to-line maxima from a single origin to levels $n=512,1024,2048,4096,8192$ on 96 independent seeds. For the direct parabolic maximum take the smallest maximizing fraction on the left half. Estimate the dual curves on a grid of mesh $.01$ and record the empirical maximizers. I predict that the mean-curve maximizer at the longest level is in $.75<a<.95$, its implied horizontal mean above $1.2$ and the corresponding fraction below $.125$. The sign data of N1 and N7 at mean $.8$ are therefore unlikely to be at the selected direction. Use the estimate to choose nearby parameters for an adjacent-block sign comparison with errors after the run. These are numerical forecasts for a finite-level proxy. No simulation without a deterministic error bound is an inference about $t_*$ itself.

A deterministic bracket is available. If $U_n(a)$ is the maximum over the $n+1$ endpoints of reward minus $a$ times the horizontal displacement, then $\mathbb E U_n(a)/n\leq M(a)\leq\mathbb E U_n(a)/n+\sqrt{\log(n+1)/(2n)}$. Concatenate fresh maximizing slabs for the first inequality. For the other one, split an optimal path of length $kn$ into $k$ parts, specifying at most $(n+1)^k$ displacement lists. The sum of the corresponding fixed-start slab maxima for one list has mean $k\mathbb E U_n$ and bounded differences one on the $kn$ independent levels. Apply the exponential moment bound and optimize, then send $k$ to infinity. The upper bracket and a simultaneous concentration interval will also be reported, separately from the numerical predictions.


## 2026-12-11 23:10 UTC · N8 and prediction N9

[N8](checks/n8_shape.out), numerical. Reproduce from checks/ by the commands in [n8_shape.c](checks/n8_shape.c), then run [read_n8.py](checks/read_n8.py). At level 8192 the left-half direct maximizing fraction averaged $0.06628$ with empirical SE $0.00086$ across 96 seeds. All five levels gave the same maximizing dual grid point $a=.87$. The implied mean pair at that level was $(1.44384,.57384)$. This agrees with the predictions. Under ideal independent uniforms, using the above bracket plus bounded differences on the $96n$ independent seed-level inputs gives a simultaneous $99.9\%$ upper and lower band for the grid over all five levels via the union bound. Convexity of $M$ costs at most $.01^2/16$ extra in the upper bound on each interval for the dual objective. The formal surviving interval at 8192 is $[.44,1]$. The pseudorandom sample is not a rigorous certificate, and no fixed ring mean is identified with the selected direction.

N9, before simulation. Use uniform rings of length 8192 and rows read right to left at horizontal means $1.25,1.445,1.65$ with controls $.8$ and exponential $2$. Also simulate a longer 16384 ring and two initializations near $1.445$ to assess bias. Predict $\mu_2$ around $.574$ for the central uniform case, negative lag-one covariance for all uniform means, and an adjacent equal-block covariance at mean $1.445$ of magnitude below $.5$ up to length 32 after a heuristic fixed-total correction. Estimate that correction by the covariance over two intervals of the same lengths at half a ring separation, also report the unadjusted numbers. A further predictor is that for the means above $1$ a positive density of sites $i$ will have all forward partial sums of $A_i-1$ positive. This would force the queue to reset at that site independently of all fresh services. No claim on the signs or equilibration in the plane follows from a ring experiment.


## 2026-12-11 23:15 UTC · N9 and failed finite-length sign inference

Numerical only. [Code and commands](checks/n9.c), [data](checks/n9.tsv), [summary](checks/n9.out). The variance and covariance use the known horizontal mean. For an interval starting at $i$ of length $m$, the other interval starts at $i+m$ or $i+N/2$ and has length $n$ in queue order. Reflection of order preserves the variance defect. Each run had 32768 burn-in updates then 256 observations separated by 53 updates. Each parenthesized number in the summary is one standard error between eight seeds. At mean $1.445$, the three uniform setups gave vertical means $.57463,.57470,.57447$, and fractions $.39703,.39678,.39809$ with strictly positive forward sums of $A_i-1$ at every cyclic length, computed by the recursion $R_i=A_i-1+\min(R_{i-1},0)$ in queue order. Positive drift makes two passes from zero sufficient. The four uniform means all had negative measured lag-one covariance, which was $-.05129\pm.00059$ in the short central ring. The adjusted length-32 estimate $+.693\pm.751$ at this mean missed the prediction in point value. On the long ring it was $+1.419\pm.558$ from the rescaled exponential initialization and $-1.863\pm.518$ from flat. Even the exponential control had adjusted length-32 estimate $+1.561\pm.437$. The shift in the uniform setup with the initialization is larger than sampling error, and this opposite-side correction is unreliable at long lengths. Neither adjusted sign gives evidence for (B4). No value of $t_*$ or of a planar variance is certified by these data.


## 2026-12-11 23:20 UTC · summed narrow intervals

Checked the [basin proof](checks/r04-diffusivity/basin.md) in full. For the interval of starting sites mapping into the origin after $r$ steps let $N_r$ be its width and $p_r=\mathbb P(N_r>0)$. The antidiagonal quantities called (B1) and (B2) there give $p_T=o(T^{-1/3})$ and a finite first-meeting moment of each order below $4/3$ for three fixed starts. They will be called (BA1) and (BA2) in 11. This does not remove the opposite signs of the two predictors in the main (B4).

A further route is to average the clipped height gaps over all starts in a basin of width at most $2l$, normalized by $2l$, and set the test to one above this range. Count visits to widths in $[l,2l)$ over $s\leq r<2s$ and write $x$ for their expected count divided by $s$. Smooth the indicator of a visit forward over $L=C\log s$ times in the score so each selected path collects a fixed fraction of good weights, as in the proposed extension to growing widths. With $G$ the sum of the tests over this time interval, a score of variance $O((l+L)s x)$ gives an upper bound $s\sqrt{p_s(l+L)s x}$. By mass transport the expected number of bad gaps at a time is at most $v_A(2l)/R^2$. Set $R^2=C v_A(2l)/(l x)$. Every earlier visit contributes $c/R$ to the derivative of every later test with sufficiently many good gaps, apart from the $L$ closest visits. Thus the lower bound is $c(sx)^2/(p_s R)$ or $x\le C L p_s/s$. This gives $x^4\le C p_s^3(1+L/l)v_A(2l)/s$. Summing and iterating should give $p_T\le C T^{-1/(1+\beta)}$ under an upper bound $v_A(K)\le C K^\beta$ for any $\beta>0$. A horizontal reference shifted by a larger distance $N$ also works after projecting it onto the current and later levels and restricting its entrance into the current level to sites at least $cN$ to the left. The projection avoids a derivative of the wrong sign in not-yet-exposed weights. The restriction costs an error smaller than every power by (L1). This will permit a bound at a single trough of the horizontal variance.


## 2026-12-11 23:24 UTC · path counts and a variance comparison

[11](results/11-basins/proof.md), [comparison](results/11-basins/occupancy.md), [author check](checks/whole-proof-11.md). The summed test succeeds at the stated scope. Given any one of the three variances $V$ on a horizontal, vertical or antidiagonal line, $p_T\leq C(1/N+V(N)\log^4(2T)/T)$ for every $N,T$. Under the additional assumption $V(n)\leq C n^\beta$ at all lengths, $\beta>0$, the same proof with a different reference length at each width gives $p_T\leq C_\beta T^{-1/(1+\beta)}$. This improves the coalescence input of (O1)–(O3) without the missing full R31 report. The three-start estimate concerns one environment with a single target. In covariance interpolation, the two gradient factors come from different fields, so a charge to the event of a single narrow preimage is still missing.


## 2026-12-11 23:32 UTC · variance at every length

[12](results/12-period/proof.md) gives $v(N)\geq c N^{5/11}/\log^{1/11}(2N)$ at every length, with the [whole-proof check](checks/whole-proof-12.md). I checked the original period calculation and sharpened the logarithms by using (L1) for two restrictions. Approximate equality after a shift by $N$ is measured by the largest centered discrepancy over a period divided by the number of whole periods translated. The maximum over starts in a period can be compared with the start chosen at largest conditional median. In the upper tail, conditioning on the winning path suppresses avoiding high paths from its translate. Intersecting paths require a large displacement. The resulting tail after optimization is proportional to $u^{-3/4}$ through $W=C\sqrt{h\log(2N)}$. This is why the cost in (PM4) still involves $W^{1/4}$.

Failed improvement. The common fluctuation of scores at all starts should cancel in the difference between the maximum and the value at the selected start. Bounding this by two separate centered scores loses that cancellation. Derivatives of height differences over disjoint intervals with respect to a single weight have nonpositive product, but the product of their conditional expectations after averaging two histories need not have that sign, as in the example at 22:54. Averaging a signed difference over $p$ translated periods gives a derivative bounded by $1/p$ by interlacing, since the preimage of each site is an interval. Its total squared cost can still be of order $h/p$. The simultaneous period error $pD$ then balances with $\sqrt{h/p}$ at cost $(hD)^{1/3}$, worse than (PM4) when $D\asymp h^{1/3}$.

I will test whether the conditional signs in the real and label couplings can be compared across many rows by correcting the two mixed terms exactly before trying to iterate.


## 2026-12-11 23:39 UTC · signs under conditioning

The [fourth](checks/helper-04.md) and [fifth](checks/helper-05.md) checks now include (DC33)–(DC38), the first visible-interval formulas (VC1)–(VC6), the phase interpolation and both queue resets, and (G1)–(G11). In the real coupling of fixed diverging labels, (MR5)–(MR6) bound the mean positive part of the conditional covariance of the two discrepancy sums by $C\exp(-cm^{1/6})$ given all but one row. For some fixed choices its expectation is uniformly negative at large $m$. Trying to apply this at successive rows fails. The conditional means are no longer the same discrepancies. In fact for $m,n\ge T^{1+\epsilon}$ the same conditional covariance averaged over all upper fields at height $T$ equals $k_T(0)+O_\epsilon(1)$ by (MR3)–(MR4), which divided by $\log(2T)$ tends to infinity by (SG1). This also holds for the common phase coupling. Thus the unresolved term is again the covariance of the two predictors. The reverse martingale approach gives simultaneous exact correctors under the bounded-subsequence condition in (G1). Weak limits of approximate corrected increments need not provide such correctors.


## 2026-12-11 23:41 UTC · returning to the pinned replicas

For the two height fields of 21:48–49, write $z_-\le z_+$ for the unordered heights at a vertex and similarly $a_\pm,b_\pm$ at the children. Let $s_z,s_a,s_b$ be the signs prescribing the copies with the larger height. Conditional on the unordered pairs and the pin, the feasible assignments in a finite volume have equal density by the triangular weight-to-height change of variables, with an independent constant available for the second field. One must check the treatment of this constant on taking a stationary limit. At $z$, if $a_+>z_-$ then $s_z=s_a$ is forced, and similarly for $b$. A gap $z_+-z_->1$ in particular forces a link to a qualifying child. The lower bounds on the two child maxima are more complicated. If the higher parent needs a high child of its own sign, with either child qualifying, and the lower parent is automatically covered, the rule is that $s_z$ must equal at least one of the two child signs. Its indicator is $(3+s_zs_a+s_zs_b-s_as_b)/4$. If both parents need some high sign and both children qualify for both, $s_a=-s_b$ is forced and $s_z$ is free. These can produce cancellation between the forced positive edges and the negative child bond. For the variables $d_j=h^{(1)}_j-h^{(2)}_j$ after pinning $d_0=0$, the desired upper bound is $\mathbb E[d_{-m}d_n]\le 2A(m+n)^\gamma$. The signed expansion would need a bound on connections across the pin, including possible detours through later levels. The absence of a free exchange shown at 21:49 does not by itself give this.


## 2026-12-11 23:56 UTC · goal and state of checks

The last goal turn advanced the proof record. [13](results/13-ranks/proof.md) and [its whole check](checks/whole-proof-13.md) give $v(N)\geq c\sqrt N/\log^{1/10}(2N)$ at every length. The adaptive high-rank comparison gave the power $1/6$ on the logarithm. Integrating its minimum with the single-winner period tail gives $1/10$. A further proposed power gain is frozen at [the next argument](checks/r06-nondegeneracy/beyond-half.md), still subject to my check. [Sixth author check](checks/helper-06.md) for the finite lens, the path-geometry sign (CE4) and the opposite sign (CE8), and the signed replica constraint representation. The latter uses the terminal as a free coordinate after pinning, and needs no extra integration over a global shift. The two path observations give different predictors. Estimating the signed part after the predictors are included is still missing.

The latest user goal requires a full proof or disproof and my own whole-proof check in results/. The user permits a direction of my choice. The open list still specifies i.i.d. vertex weights outside the classical integrable class, finite absolute moment above five, top mass below criticality, and an interior direction outside every flat edge. Keep the uniform-law direction in 01 as the primary estimate. Four additional temporary roles since 23:52 address an exact discrete queue law, a counterexample, direction averaging, and perturbation around exponential weights. All work is author-side. No independent verdict is claimed.

A separate calculation for (CE4) uses a deterministic tube of width $\epsilon r$ on levels $r$ between $\sqrt K$ and $K$, with a full cone earlier, to approximate the center path at a geometry observation at level $K\leq n$. At $m\gg K$ the left competitor up to that level essentially uses disjoint fresh sites by (L1). Thus the lost covariance includes the variance of the central weight sum given the path geometry and upper field. In the tube, condition on the choices at every vertex. In height coordinates this gives a uniform polytope with edge differences in $[0,1]$ and ordering constraints on children. For a test potential constant in space on each layer and logarithmic in the layer number, flatten the potential near tight inequalities by averaging over connected components of constraints within a threshold, averaging again over small thresholds. Those components should have uniform exponential diameter tails by sequential fresh uniforms. Integration by parts for the resulting tangent vector field $u$ gives $\mathbb E(\operatorname{div} u)^2=\mathbb E\operatorname{tr}((\nabla u)^2)$ if boundary terms vanish. A bound by $C\epsilon/\log K$ would yield a superlogarithmic variance lower bound even after observing the geometry. At the limiting observation in (CE3), a further covariance of predictors need not have the same sign. This is an obstacle to treating the conditional sign alone as the explanation of (B4).

Alternative route to the full theorem. For continuous waiting times, a service duration given by a mixture of one exponential clock and a sum of two exponential clocks can be represented on a moving exclusion contour. Write the particle and hole as $D,E$ and the activated pair after the first phase as a tile $F$. The reactions are $DE\to ED$ at rate $\alpha$, $DE\to F$ at rate $\lambda$, $F\to ED$ at rate $\mu$. A stationary matrix representation with separate left and right current terms at the tile would give algebraic equations for the contour law, and one could test a functional limit and its transfer to an interior direction. The ordinary independent activation law is exponential when $\lambda=0$ or $\mu=\alpha$. Neither case is admissible. The scalar and invertible-matrix approach currently loses the boundary currents at $F$. I will examine singular matrices and the invariant equations directly. A contour law still needs identification with the Busemann process.


## 2026-12-12 00:02 UTC · two scales and high ranks

I checked every step of the power improvement at [14](results/14-power/proof.md), including the scale change in applying [13](results/13-ranks/proof.md). [Whole check](checks/whole-proof-14.md). This excludes a sequence of lengths with $v(N)\leq N^{1/2+o(1)}$ and implies (PH2) with a fixed positive gain in the exponent. The failure of the direct (HA15) comparison with $V=N^{1/2+o(1)}$ was the loss of smallness in $h E_0/N^2$. At a smaller height $N^{1.005+o(1)}$, the translated path comparison now gives the needed fresh fluctuation bound and a wider interval of deterministic displacements than the short-height bound (HA9) at the original cost. This controls the difference between the highest and the rank $\lfloor N^{.504}\rfloor$ scores within a period. It reduces both the loss from choosing a start in advance and the loss from translating a large top score. The proof still uses one near-period at a time. It gives no sign for the variance defect in (B4).

I also read the [finite matrix obstruction](notes/queue_law/REPORT.md). The recurrence argument for all gap and sojourn words in a corner model is different from stationarity of a continuous-time exclusion contour. I will test the latter separately.

## 2026-12-12 00:09 UTC · clocks and inverse passage profiles

The phase-type exclusion trial gives the following local cancellation equations for matrices $D,E,F$, with $F$ a tile representing a particle-hole pair that has entered its second phase. Use $c=\alpha+\lambda$. A difference of the left and right matrix currents at each tile absorbs the one-tile source $L-R=\lambda DE-\mu F$. Telescoping products around a cycle would follow from
$$
 [A,D]=[B,E]=0,\quad AE-DB=-cDE,\quad BD-EA=\alpha DE+\mu F,\quad
 AF=DL,\quad BF=EL,\quad RD=FA,\quad RE=FB,\quad RF=FL.
$$
These equations are sufficient for the formal cancellation, which alone does not give a positive stationary law. If $D$ has a two-sided inverse, then $P=D^{-1}A$ commutes with $D$, $B=(P+c)E$ and $R=FP$, whence $cFE=0$. A positive cylinder law is impossible for this ansatz. The left-right reflection gives the same issue with an invertible $E$. In an age representation with $s_i$ the age of the last jump at bond $i$, an active bond is a local peak of $s$. Its instantaneous rate is the hazard at the smaller age of its two neighbors. Removing the survival factor for each peak in the stationary transport equation leaves a translation-invariant function of age differences. A scalar density factored over these differences, with positive factors $k_+,k_-$ on the two signs, would have to satisfy the incoming equation at the reset
$$
 k_-(a)k_+(b)=f(\min(a,b))
 \int_{\max(a,b)}^\infty k_+(x-a)k_-(x-b)\,dx,\qquad a,b>0.
$$
Here $f$ is the waiting density. For continuous positive factors, setting $a=b+d$ and dividing by the equation at $a=b$ forces $k_-(b+d)/k_-(b)$ to be independent of $b$. The other sign works the same way, forcing $f$ exponential. More general age factors and singular matrices remain open. The stationary family to Brownian limit argument in [the new report](notes/diffusivity/general.md) is still under author review.

I considered a combination of two exponential slope fields in [Fan and Seppäläinen](sources/FanSepp.pdf). At a site the added common waiting time would depend on the masses above the original service on opposite edges at two labels. The one-edge Poisson description in their §3.3 gives no independence from the whole combined future. Also the two labels generally fluctuate in different characteristic directions. No such coupling has been established.

A separate trial uses first-passage indices in ordinary integer LPP. Let $P(W=0)=q=1-p$ and conditional on positivity take $W$ geometric on $1,2,\ldots$ of success parameter $r$. At height $h$ let $Z_h^n$ be the first column at which row $n$ reaches $h$. In the increasing orientation, write $i=Z_h^{n-1}-Z_{h-1}^{n-1}$ and $j=Z_{h-1}^{n-1}-Z_{h-1}^n$. The output pair has sum $k=i+j$ and first coordinate $\min(k,S)$, where $P(S=0)=p$ if $j=0$ and $1-r$ otherwise. At positive values $S$ is geometric of parameter $p$. Indeed if $j=0$ the upper row has already reached $h-1$ at that column. If $j>0$ then a local positive service was needed to reach $h-1$ and its geometric surplus can give height $h$ at once. When it does not, each next fresh service up to the upper hit gives a trial. This is a local description, prior to an infinite-volume construction. For a stationary product of gap laws $x_i,y_j$ with full support it would force $x_i y_j=p q^{-j}x_{i+j}y_0$ when $i,j\ge1$. In particular $x_i$ is geometric after its first positive value and $y_j=p y_0(\theta/q)^j$ for $j>0$ with $\theta=x_2/x_1$. The output at zero for $k>0$ must satisfy
$$
 x_0 y_k=\frac{1-r}{r} q^{1-k}x_k y_0+\frac{r-q}{r}y_0 x_k.
$$
After division by $q^{1-k}x_k y_0$, constancy in $k$ forces $r=q$. A new possibility here is a representation by operators with a conserved total $k$ on the inverse profiles.

## 2026-12-12 00:16 UTC · conditional reconstruction

[Seventh author check](checks/helper-07.md) covers (TV1)–(TV13), (FL1)–(FL9) and (CR1)–(CR6) of the common-curl argument. The middle geometry and the upper field leave a contribution more negative than any fixed multiple of $\log K$ for $m,n\ge K$ as $K$ grows. The integer increments of all edges give an observation for which the expected conditional variance instead has exactly logarithmic order. The latter observation is the local curl field in the common-label coupling. It produces one common conditional error, with the opposite sign to the predictor covariance for fixed divergent directions up to a bounded additive term. The equal-direction predictor covariance remains unbounded by this approach.

The inverse gap trial coincides under reversal with [the count equations](notes/queue_law/log.md). For an input whose future regenerates at every positive gap, the [renewal obstruction](notes/inverse/renewal.md) rules out the Bernoulli case even without requiring a matrix lift. The law of the remaining arrivals above the current sojourn is identifiable by triangular inversion from the output. The positive size and preceding zero-run would have to be independent, with both laws geometric. The forced ratio (RN6) is then impossible. Later regeneration events, an infinite state, or mixing without regeneration remain candidates.

## 2026-12-12 00:25 UTC · successive slabs

[15](results/15-all-lengths/proof.md) and [my full check](checks/whole-proof-15.md) give $v(n)\ge c_\epsilon n^{2/3-\epsilon}$ at every length for the selected law and more generally (AT1). The argument chooses a height where the ordinary mean cost scale grows from earlier heights and still grows sublinearly to later heights. Near-periodicity at one bad length forces a typical decrease of the maximum of the centered stationary profile on a translated interval. Accumulating the drops contradicts an ordinary path through the full slab. The rank gap estimate (AT14) now uses the $2r$th best of $4r$ deterministic displacements to a top-dependent terminal. The power margins still require $\beta<2/3$. In particular the admissible interval for $d_*$ in Step 3 is empty at equality.

For the exact exponent, write $S=\sqrt{v(N)}=o(N^{1/3})$ on a supposed sequence. In the period case two scale ratios would suffice for the first comparison, namely $w_m A_m^2/(N S^2)\to\infty$ and $(w_m/A_m)S/N\to0$. Both hold at $m\asymp N^{5/3}$ by (AT4). But $A_m$ may be almost constant over a long range of dyadic heights. Then (AT14) need not have a small gap to a rank proportional to the width. Trying to move to an earlier record can lose an unbounded factor in the width. This obstruction is specific to the argument with fixed polynomial differences of exponents. The exact (B4) still needs a comparison across the three lengths.

## 2026-12-12 00:49 UTC · replacing a pair and a row

[16](results/16-corner/STATUS.md) and [my check](checks/whole-proof-16.md). The shifted maximum of two three-alternative scores gives (PC4), polarization gives (PC5), and the triangular boundary gives (PC7). Endpoint terms remain. In (PC5) the continuous $M$ takes both signs by (PR6) and its zero integral on each complete diagonal. The outgoing corner covariance is strictly positive for the uniform law by (SP3). I derived the reverse sign for exponential mixtures by a transform and a joint bridge for the unbounded penultimate row in (TR1)–(TR9). The mean-matched product input gives (SW4) for all lengths after one row. In (SW12) the singleton term has a positive limit, leaving the sign of the stationary sum open.

## 2026-12-12 01:08 UTC · ordinary score power gain

[17](results/17-variance-power/proof.md) and [my check](checks/whole-proof-17.md). The rank obstruction at exact power $2/3$ was removed by improving (AT29). At positive density of dyadic heights a future test has a negative mean gap compared to nearly optimal segments. My two exponential estimates for all cell lists and marked sublists give (ET2) simultaneously on paths with controlled prefixes. A terminal score multiplied by that mark saves $m^\gamma$ in (OT2), from which $v(n)\ge c_\beta n^\beta$ at every length for $2/3<\beta<4\chi/(1+\chi)$ and some fixed $\chi>1/5$. At the new endpoint the two margins for $d_*$ both vanish. The proof gives no sign comparison between lengths. The linear implication (PA6) remains conditional.

## 2026-12-12 01:16 UTC · extending the path test and rotation trials

The centered score $C_r$ on a stationary ray is at most the ordinary tilted maximum. One cheap lower bound uses its height difference $H_r$ at the deterministic characteristic displacement and the centered gradient sum out to its random entrance. For $H\le r\le6H$ a single length with $v(N)\le V$ gives $\|C_r\|_2\le C(\sqrt{H\log(2H)}+H\sqrt V/N+N)$ by blocks as in [the direction argument (DP9)](notes/direction/power.md). For $H\asymp N^{1-\eta}V$, $N^{3/5}\le V\le N^{13/10}$, this is $O(H^{0.85})$. It suffices to bound just $C_{6H}$ below since all suffixes up to it have a simultaneous ordinary upper bound. Reducing the maximum tested height in (ET2) to $H^{1/20}$ permits $\max|C_r|\le H^{9/10}$, also for a collection of starts selected with polynomially small probability. The angle of the terminal alone in (L1) supplies no power because the aperture there is fixed. Comparing the cost at displacement $k$ over heights $H,2H,\ldots$ bounds successive gains by $C\sqrt{2^jH\log(2^jH)}$. This comparison loses its gain before the remaining tangent cost can be bounded without a modulus at the contact.

The marked mass argument in (DP8) costs the reciprocal of the mean number of chosen starts per terminal. A rare narrow preimage can therefore still contribute to the adjacent nonmeeting probability. A score with a mark depending on already visited lower rows would no longer be orthogonal to earlier scores, since preimages selecting earlier marks depend on the later weights. At a single length, the bound (BA18) with the same reference length at every smaller width does not on its own improve the power for those widths. The power hypothesis at every length used for (DP3) allows the reference to vary.

I tried recovering the spatial covariance from the rotation spectra (IC1)–(IH1). Each separating cut gives energy $1/12$ and an exact harmonic law, but a single Fourier mode can be counted by arbitrarily many cuts. The pair sign for a single common rotation does not give a sign for their overlaps. In an alternative coupling, rounding an exponential height with an independent phase fails to produce independent new vertex weights. If the maximizing child has phase $u$, the probability of a recorded unit increase or larger is $e^{-\lambda(1-u)}$ at rate $\lambda$. Even two parents may share this phase. Simply shifting service by a large constant changes contour density but keeps the centered Busemann increments unchanged. An independence argument based just on a small fraction of occupied sites does not follow.

## 2026-12-12 01:24 UTC · delayed scoring window

[18](results/18-delayed/proof.md) and [my check](checks/whole-proof-18.md). In (BA18) score the layers $-r$ with $r-b$ between $2H$ and $KH$ after a narrow width is observed at layer $-b$. The covering interval is known before the local test is drawn. Its length is at most $2l+KH$. This allows a factor $H^{-\gamma}$ in (DW8) without dividing by the probability that the width is small. At most $C T H^{-1/12}$ of the windows of a path can fail by the total centered score for all but a controlled number of starts. The other widths use (BA18) with the trivial quadratic variance bound. Thus (DW1) requires an upper bound at just one length even for the adjacent pair. Passing to an unconditional exponent in (DW2) still needs an upper variance estimate.

## 2026-12-12 01:40 UTC · two-replica estimates

I checked [the conditional noise result](checks/helper-08.md) with (DW2). At fixed correlation below one it gives nearly independent profiles under the linear variance upper hypothesis, with no gain at one. In the [one-site martingale formula](notes/diffusivity/contact.md) the inner negative event gives a thin common preimage after normalizing at the terminal and maximizing both boundary profiles together. The outer negative event gives disjoint preimages. Then in the intervening gap both a score to the left in field two and a score to the right in field one can exceed the score to the terminal. The maximizing path to the terminal from the gap may leave the gap before the next scoring time. Also the differences at the two outer roots can straddle that at the middle. The middle need not have its own color for any threshold. The earlier thin-interval proof cannot be applied directly to this gap.

The Gumbel edge recursion I inspected ([arXiv:2306.17060](https://arxiv.org/abs/2306.17060)) suggests private marks for the two children. With a single shared vertex weight, the mark appears in both neighboring differences. A trial representation using independent left and right marks at each site assigns a one-sided excess depending on the two marks across the cut and one at the next site. Re-encoding after the sweep by a local split of each fresh weight and the pair of cut marks would require simultaneous representations of the two output excesses with independent halves. When the previous excess vanishes the neighbor-dependence disappears in one of them. I have no such splitting rule. The rank obstruction in [the earlier pair trial](notes/law_counter/pair.md) concerns a restricted class.

Further trial of the continuous-time equations of 00:09. Even allowing singular $D,E$, the scalar currents $A=dD,\ B=eE,\ e-d=c$ force $\mu F=cED-\alpha DE$. The four mixed equations give $DL=dDF,\ EL=eEF,\ RD=dFD,\ RE=eFE$. Taking the trace of $RF=FL$ yields $c\,\operatorname{tr}(F ED)+\alpha\,\operatorname{tr}(F DE)=0$ since $e-d\ne0$. This is impossible for strictly positive cycle weights and positive $c$ with $\alpha\ge0$. For general currents $A,B$ I cannot justify factoring them by the two possibly singular matrices, and a noncyclic stationary law would need another test.

## 2026-12-12 01:52 UTC · using the two slope scales

I tried deriving the new propagation tests of [linear.md](notes/moments/linear.md) at an isolated slope $a$ with $\mathbb E|S_n^a|\le C n^\beta$. Monotonicity only gives $C n^\beta+2|a-b|n$ at the comparison label $b$. With a fixed loss of slope at each propagation step a long interval does not follow. Zooming in along a putative range $w_m\asymp Q A_m$ might give an affine random stationary profile. The ordinary optimizing displacement under such a random upper profile need not be tight in units of $w_m$. In particular the random slope might cancel the deterministic transverse cost on one side. I dropped this localization attempt.

The [new deterministic argument](results/19-tilts/PLAN.md) uses the variation of the two sublevel lengths divided by the level. It invokes the [strategy in §3 of the JRS paper](https://arxiv.org/abs/2611.33433), with independent translates and an earlier ordinary cost threshold in place of an almost sure corner. I need to check the compact uniformity, the earlier-height parameter, the median argument, and the summation over groups. This approach could give a power rate for a single label even without a shape modulus. The [conditional contact calculation](notes/diffusivity/stop.md) also has a new candidate way to remove the disjoint negative term.

## 2026-12-12 02:05 UTC · power comparison in width

The resumed workspace had through (TU30), hence the preceding goal turn made progress. The previous helpers were absent from the active list after the move. I resumed ten distinct tasks from their saved reports under the user's express temporary authorization. The [author proof of 19](results/19-tilts/STATUS.md) now has (TU1)–(TU36) and [my check](results/19-tilts/whole-proof-check.md). The two-sided comparison of cost and width on a bounded ratio range allowed a nearby horizontal coefficient to reach arbitrarily many starts at a small fixed budget. When only one side has finite limiting cost, a pair of crossings gave a contradiction on the singular side by (TU4). The estimate gives $A_N/A_H\le C(w_N/w_H)^\beta$ with $\beta<1$ uniform on compact intervals of means. The exponent is existential. In the final iteration the factor two of growth in $Q$ only holds after a large increase in $A$ and gives no $\beta\le1/2$.

Next for the profile, use a small horizontal coefficient change of size $c A_h/w_h$ in (TU13). Both contact points then lie within $C w_h/h$, and the plane difference on all cheap displacements is at most a small multiple of $A_h$. Comparing costs in both directions should transfer between labels without a stationary hypothesis on an interval. The nondegeneracy helper proposed an alternate route using the Lipschitz property in the label of the expected maximum.

## 2026-12-12 02:14 UTC · stationary profile and exits

[20](results/20-profile/STATUS.md) and [my check](results/20-profile/whole-proof-check.md). The slope test uses a shorter length $\lceil n/u\rceil$ at a threshold $u$ as suggested in the nondegeneracy note, after the small slope comparison (PF5). The uniform result is unconditional. With $\Lambda_a(n)$ the cost at the first dyadic height of affordable width $n$, $\|S_n\|_p\le C_p\Lambda_a(n)$, the expected upper maximum $h_a(n)$ is comparable to $\Lambda_a(n)$, and $\Lambda_a(N)/\Lambda_a(n)\le C(N/n)^\beta$ for some $\beta<1$. This also yields local Hölder regularity of $G'$ via (PF15). For $t_*$, (DW2) now gives $p_T\le C T^{-1/(1+2\beta)-\zeta}$ after increasing $\beta$ to at least $1/2$ if needed. The one-sided maximum tail localizes whole paths at $w_m$ and gives (PF18) for adjacent horizontal intervals. Even at a height with $w_m\ll\min(r,s)$ one must compare the predictor covariance to $k_m(0)$. Conditional independence of the restricted fresh slabs alone loses this term.

The first sign in the propagation step keeps the right endpoint fixed, and the second the left. This controls the maximum of $H=-S$ toward either side from a fixed column. A direct argument for the opposite maximum at $\Lambda_a(n)$ would need many possible anchor columns. The dyadic estimate for the absolute maximum uses the weaker power scale, or a prescribed upper first moment at all lengths.

## 2026-12-12 02:25 UTC · signed threshold identity and a tilt test

[Helper check 9](checks/helper-09.md) verifies (ST1),(ST2),(ST4)–(ST7) using (AS1),(AS3)–(AS6). Summing absolute terms gives at most $C\Lambda_a(m)\Lambda_a(n)$, still of order $n$ at $m=n$ if $\Lambda_a(n)$ is diffusive. The negative contact of two paths from the shared start before the threshold is lost has no established smallness or matching lower bound on the favorable terms.

For the Gaussian case I first considered applying a Gaussian variance bound to a short slab on top of a putative Gaussian subsequential limit. The derivative of the smooth slope test under that update would use weighted indicators on random displacement intervals. This route needs a spectral bound for the initial slopes and a lower bound for the curvature of the expectation of a max. I switched to [the large tilt argument](results/22-gaussian/PLAN.md). It uses a first-order signed inequality with reflection, the horizontal first moments at a single slope, and decay of smooth covariances at wide separation via [the direction helper's counts](checks/r21/counts.md). The ordinary scales now come from 19,20. I will separate which parts really need a whole interval of stationary estimates.

## 2026-12-12 02:34 UTC · separation and Gaussian subsequences

[21](results/21-counts/STATUS.md) and [22](results/22-gaussian/STATUS.md) with my whole-proof checks. Under $c n^\alpha\le\mathbb E|S_n|\le C n^\alpha$ at a single mean, I get the growth and negative event (WC2)–(WC3), stationary path counts and a replacement cost (WC7), then power decay when separation exceeds the block length (WC8). This uses the direction helper's arguments and a direct negative-tail step from nondegeneracy. It is useful even if the mean has no neighborhood with similar estimates. For $\alpha=1/2$ the rare upper tilt argument gives (GT11) under Gaussianity of any one whole-line limit. Reflection converts the inequality to equality. Smoothing over constant shifts and then proving the spectral measure is absolutely continuous give Brownian limits for any such subsequence, with no curvature expansion needed.

The first attempt to smooth the signed identity used shifts by affine profiles without a justified probability cost. In [the actual proof](results/22-gaussian/spectral.md) I shift the *test* by a compact broad bump. The derivative term at its edges vanishes by (WC8) through (GT3). The division in (GS5) requires cancelling before taking a limit and excluding atoms. If every limit is Gaussian we obtain an $o(N)$ absolute covariance bound (GT12) uniformly and a standard Brownian limit after division by actual standard deviation. The rates may in principle vary too slowly to imply (AD1), convergence of the variance ratio, or (B4). Neither (GT1) nor Gaussianity is proved.

Next test whether the large tilts can control another statistic of the limiting law, and whether a stronger scale recursion can be obtained for the sign or shape under no accepted negative example. Look at sums of translated covariance errors and whether the leading power on a shell has a non-canceling sign.

## 2026-12-12 02:51 UTC · finite preceding tests and unresolved mechanisms

[23](results/23-tests/STATUS.md). I used the overlapping-window identity in the projective helper's [Theorem 44](checks/r23/entropy.md) directly on the scaling limit. The full entropy method would restore the whole predictor in second norm, which is stronger than needed here. A fixed-dimensional one-sided test, including only clipping of the sum plus or minus a small Fourier test (FT3), suffices with a dyadic variance limit. Independence at large distances after normalization uses (WC8), and a deterministic bracket follows by testing truncated squares. The main (B4) at equal dyadic lengths together with a finite dyadic liminf suffices for the scalar condition via 17. The sign for finite nonlinear tests remains unsupported.

Other attempts since 22. An independent-offset random walk on an antidiagonal fails as a stationary candidate. For heights $h_i=g_i+Z_i$ with independent two-sided independent-increment walk $g$ and independent i.i.d. jitter $Z$, after $h_i'=\max(h_i,h_{i+1})+\omega_i$, two new differences at sites zero and two depend in common only on $Z_2$ after cancelling the additive walk position. Conditional on $Z_2$ their means have opposite monotonicity, both strict when the step distribution has unbounded support of both signs and the jitter is nonconstant. They have strictly negative covariance, although the original differences at that lag are independent. This excludes only the stated trial with sufficient moments. The two-rate MTP2 route encounters the derivative jump at equality already noted in the corner helper's earlier log. Decay of the characteristic current in [the direction draft](notes/direction/current.md) concerns $J+\rho X$ and does not transfer to $X$ by the curl relation, whose spatial-time Fourier multiplier vanishes along the characteristic. Averaging over slope labels or over logarithmic length might control a typical covariance but discards the fixed-direction all-length quantifiers. A possible route under arbitrarily slow growth of the ordinary cost is to amplify upper tails of smaller convex scores via translated tests. Even deterministic ordinary scores at leading scale do not yet exclude significant endpoint bias. I will revisit this with the new transport inequalities.

## 2026-12-12 03:03 UTC · partial clock algebra

For the phase trial of 00:16, even without invertibility the ansatz $A=lD,\ B=(l+c)E$ is impossible at $\lambda>0$ with positive weights for all words. Subtract $l$ times each tile from its respective currents. Then $RD=0,\ RE=cFE,\ DL=0,\ EL=cEF,\ \mu F=cED-\alpha DE$. Thus $RF=FL$ gives $c^2 FED=-\alpha c DEF$. The genuine infinite-dimensional problem lacks this reduction. A product over runs $D^aE^b$ with a phase label also has a nonlocal constraint. For $b,c'\ge2$ the incoming flux at a joint $D^a E^bD^{c'}E^d$ divided by its weight would be the weighted success rate of a singleton pair times $r_s(a,b-1)r_t(c'-1,d)/(r_s(a,b)r_t(c',d))$, with $r_s$ the run weight at phase $s$. Summing over all joints requires that joint term to be additive in the two arguments on this subdomain. Thus one of the two ratios must be constant. The $b=c'=1$ case merges neighbors and involves a rate at $(a+1,d+1)$, so one cannot normalize each new phase in isolation. No general solution. For a zero atom plus exponential clock the single cascade with a prescribed first cell gives a different equation studied already in the [near exponential notes](notes/near_exp/ring.md). Going back to the spatial covariance bound.


## 2026-12-12 03:15 UTC · spatial covariance and weighted variance

[24](results/24-spectrum/STATUS.md) and [my check](results/24-spectrum/whole-proof-check.md). The marked path test now gives a uniform lower bound on the spectral density, controlling weighted sums with either sign. For arbitrary length the smooth test exponent $1/3+\eta_1$ is smaller than the exponent of [17](results/17-variance-power/STATUS.md) for one block. Also (AD1) at this direction is equivalent to a power-decaying tail $\sum_{j\ge D}|c(j)|$. I first missed the possibility of $\ell=0$ at a small power saving, in which the conditional translation estimate (ASp2) is unavailable at exponent $1/2$. In this case (VC1) and (PF14) give the absolute decay directly. See [my check of the variation and annular arguments](checks/helper-10b.md).

Other routes. Lower cost growth by concatenating rare positive scores as in [the corner note](notes/corner/amplify.md) yields at best a logarithmic comparison when the earlier width is a record. If a long range of widths has comparable costs, all fixed path maxima scaled by that cost might become deterministic by (IGQ2). The consequence of (TU17) only forces the maximum over *many* starts to approach zero or higher. The same conclusion does not follow at a prescribed start. Unusually high values at sparse sites can still raise every interval maximum. Their overlap with the maximizing sites in an independent slab is an unknown quantity. Trying to estimate the conditional entrance distribution by the event of three profiles ordered at one point runs into the sinusoidal example in [the nondegeneracy log](notes/nondegeneracy/log.md). Averaging many independent profiles before applying the high tilt of 22 fails to keep the random propagation error small compared with the tilted displacement in each replica. Direct one-row stationarity using [the characteristic current tests](notes/diffusivity/weighted.md) cancels the unknown horizontal law between the two endpoints. A new argument would need to determine a spatial response beyond this cancellation.


## 2026-12-12 03:24 UTC · the corner at one edge

[25](results/25-caps/STATUS.md) and [my check](results/25-caps/whole-proof-check.md). The test against any positive cap on $J$ gives a strictly positive covariance with $I$. Retaining just the first two exits therefore produces a negative contribution bounded away from zero for *every* length to the left. For any fixed height cutoff the rescaled covariance difference in (CSb) tends to zero by an ordinary finite-row Brownian comparison. The optimizer in the full formula moves to heights of order the length. No interchange of limits is justified here.

I considered the running minimum comparison used in [the sign log](notes/sign/log.md). Put $H_i=B(0,ie_1)$, with a common reference for the two rows. Up to the reference the new heights are $H'_i=\inf_{j\ge i}\{H_j-\sum_{k=i}^j W_k\}$. For $1\le\tau<a$ write $K_i=\inf_{j\ge i}(H_j-\tau j)$, $r_i=K_{i+1}-H_i+\tau i$, $Y_i=K_i-K'_i$. Then $K_i'=\inf_{j\ge i}(H_j-\tau j-W_j)$, $0\le Y_i\le1$, $Y_i=Y_{i+1}+(r_i')^+-r_i^+$ and
$$
 r_i'=W_i+\max\{r_i-Y_{i+1},-\tau-(r_{i+1}')^-\}.
$$
Stationarity of the positive gaps $r_i^+$ therefore uses a bounded transported amount, but also negative parts which cannot be read off from the positive gaps. The identity for $K'$ applies to every sequence of penalties increasing by at least one with subcritical limiting rate. It cannot simply be iterated because adding an independent uniform to a penalty sequence can lower its increments. I also considered approaching this law as a push exclusion process in the low density regime. Bernoulli waits allow a fresh extra step at every forced move, unlike the two push updates already compared in [the queue log](notes/queue_law/log.md). The independent phase correction of an integrable height has the earlier tie obstruction to conditional independence, and I have no coupling with a nonadapted correction.


## 2026-12-12 03:35 UTC · quota checkpoint requested

I saved [the transition handoff](HANDOFF.md) with exact checked scopes, the ten helper reports and the preliminary record calculation. All ten temporary helpers returned final messages and stopped. This is a user-requested preservation stop. The last result with a primary-author whole-proof check is [25](results/25-caps/whole-proof-check.md). Neither open-list item is complete.

* A growing west-strip truncation cannot yet use (CSb). Its Donsker comparison fixes the number of rows, and the untruncated optimizer leaves every fixed cutoff. Revealing middle active cells last to help the sign fails because the winning prefixes and hence the orientation of each derivative can depend on those very cells. The available ordinary passage bound does not give the required estimate uniformly over the adaptive exits.
* Inverting a geometric spatial averaging multiplier for a characteristic current leaves correlations between different times along the characteristic. A one-time spatial limit does not identify those correlations. See [the latest diffusivity note](notes/diffusivity/QUOTA.md). No inference of a horizontal limit. The exclusion-process literature check supplied no applicable stationary law.
* I considered selecting a mean with reverse power decay of the pushforward of length by the shape derivative. The proposed scale calculation using (NY17) is recorded in [the handoff](HANDOFF.md). The primary check at the original mean, removing the dependence on quadratic exposure at a new mean, and controlling concentrations when changing centers are separate unfinished steps. I did not infer (WC1), the covariance sign or Gaussianity. New helper proofs are pending my own review.


## 2026-12-12 03:41 UTC · active goal resumed after preservation

The preceding turn made progress in the durable records, preserving all helpers' final results. I checked the handoff and live goal and continued as the single prover. [26](results/26-records/STATUS.md) contains my extension of the arguments based on [the frozen copies](checks/helper-12.sha256), with the [whole-proof check](results/26-records/whole-proof-check.md). I found that quadratic strict contact could be dropped in (NY17). The compactness argument at (NY1) and the lower scale from the record hypothesis suffice. This gives a possible way to obtain regular power growth without (WC1).

An attempted proof for all labels uses (TU2) at a larger width and independent (NY11) events at the smaller width. At a record the latter do force strict growth once enough tubes fit. The spacing needed depends on the record exponent through the probability in (NY11). At intermediate nonrecords the free maximum and its translates could have different deterministic limits after division by the cost, so the scalar quantile lemma does not rule out a region with very slow growth. A binary nested-interval rule keeping the ratio of mass to length bounded also needs control on the fraction in the heavier child. A lower bound for the lighter child depending on a preassigned decay exponent gives no uniform continuation when that exponent is decreased. Try first a selection with only the upper bound on relative masses.

## 2026-12-12 03:54 UTC · selection and deterministic column comparisons

[27](results/27-selection/STATUS.md) and [check](results/27-selection/whole-proof-check.md). The first attempt with fixed subdivisions lost an exponent to the interior buffer. For the upper bound on relative mass, choose a center with uniformly bounded local density by the covering argument, then stop at the first drop by a factor two. This gives exponent one without an assumption on the derivative measure. I limited the upper estimate (SL5) to half the parent radius to account for the shift of the final center. Choosing a heavy point to keep density bounded below as well would require positive mass in an inner interval with constants uniform in the number of steps. Atoms just outside the chosen intervals and concentrations in their neighborhoods defeat that inference from the covering argument.

For prediction, one could use slopes at distance $2^j A/W$ and compare their entrance columns as in [the direction report](notes/direction/predictors.md), but the widths at those other slopes need not be small relative to the shift of contact. I used fixed terminal columns instead. The cost bound (SL15) comes from concatenating at the single mean. The signed-worst-case sum from (SL23) still permits order $n$ for adjacent blocks in the square-root case. It supplies no cancellation of its own. In looking at the mean response, an approximation by innovations for the natural filtration needs a nonzero response after subtracting the past predictor. An infinite one-sided sample already determines the mean, so differentiating after subtracting the infinite-past conditional mean is unjustified.

## 2026-12-12 04:00 UTC · quota handoff and spatial prediction

All ten helper branches are complete and their files are indexed in [HANDOFF.md](HANDOFF.md). [26](results/26-records/whole-proof-check.md) and [27](results/27-selection/whole-proof-check.md) supersede the earlier plans to check (NY17) and select a direction. I checked the scope in the status records and verified their hashes at the stop. No new independent verdict.

Considered using the [mean information estimates](notes/direction/information.md) to distinguish a nonzero limit of [approximate martingale increments](notes/projective/correctors.md). A total variation estimate for the finite-sample posterior does not imply the squared score estimate needed for that approach. Even a limit of bounded-energy vectors could lose its norm under weak convergence. The conditional mean given an infinite ray is defined only under its own mean and the ray identifies that mean. Differentiation through this conditional expectation remains unjustified. No result asserted. On restart, test the signed sum of orthogonal upper-row prediction differences in the handoff and the pre-cut covariance for growing exits. The absolute estimate of 27 loses order N on two equal blocks of length N even under (GT1).

## 2026-12-12 04:11 UTC · estimates for growing truncations and the full strip

[28](results/28-strip/STATUS.md) and [my check](results/28-strip/whole-proof-check.md). In attempting to extend the fixed truncation in 25 I first considered a reversed stationary comparison with an increasingly horizontal tilt. At a fixed tilt it handles long intervals, but it gives no quantitative divergence of the last gap as the aspect ratio grows without estimates uniform near the axis. Extending a finite rectangle by $O((1+u)^2)$ fresh columns instead gives (WE1) directly. Below any fixed fraction of the characteristic exit the correction is localized. The argument fails at the characteristic since it needs an intermediate tilt with a strictly larger vertical mean. I used the cocycle sum itself there and translated the two families to apply (VC3).

At a fixed stationary first moment upper bound of order square root, (WE18) has order $(m+n)^{2/3+\epsilon}$. This suffices for the new variance reduction by 17. The same error cannot give the exponent in (B4). Absolute summation before using the upper-row projections loses the gain from spatial separation. The common antidiagonal cut in [CS46](notes/corner/cells.md) controls another error, conditional on *lower* data. Even a negligible conditional error there leaves the covariance of the two lower-data predictors. No transfer of its sign to the upper-row projection. I have not finished auditing its marked-visit input. Next study the actual mixed response in (WE15)–(WE16) and possible complete-theorem routes.

## 2026-12-12 04:18 UTC · outgoing notes and choice of law

I read both supplied handoffs [extra 1](inputs/campaign-extras/extra-lpp-1/handoff.md) and [extra 2](inputs/campaign-extras/extra-lpp-2/handoff.md) before continuing. The Bernoulli finite-input score in [FS](inputs/campaign-extras/extra-lpp-1/results/counts/score.md) suggests a way to construct a martingale with known variance, but the simultaneous limit [FT](inputs/campaign-extras/extra-lpp-1/results/counts/score-limit.md) still carries the chosen input variance. Local stationarity cannot identify that limit with a stationary diffusive limit. The conditional block sign in [BL](inputs/campaign-extras/extra-lpp-1/results/counts/blocks.md) concerns an entire preceding block. The other handoff gives (S2)–(S3) for a single bit in a different dynamics.

I am taking the sum of two independent exponential phases as an explicit additional candidate under the user's choice of direction. The [source records](checks/c2-0411.sha256) freeze the clock proofs through the weighted comparison. The subsequent supplied [finite-range obstruction](inputs/campaign-extras/extra-lpp-2/results/clocks/expansion.md) further discourages the finite-range ansatz. The one-event order controls cumulative counts but does not automatically control a later difference of cumulative counts. In particular individual trapezoids in (I2) can fall after rising, so their nonnegative coefficients alone do not prove a limiting deficit. The type of a pair of consecutive increases must still be controlled in expectation against a test of the path. No inference from the clock argument to the uniform-law sign. I keep result 28 as the main uniform comparison.

## 2026-12-12 04:28 UTC · proof check and two stations

[29](results/29-clock/STATUS.md) and [my whole-proof check](results/29-clock/whole-proof-check.md). A single order of discrepancy intervals works for the earlier event observing a station farther upstream at a future time. For a mixed event array increment, the second time may be negative. Discarding that part loses the lower variance bound. A simple reversal of the stations does not preserve the order for all thresholds. But on the negative half of physical time the reversed count threshold is strictly negative. Truncation at the root height prohibits one of the two orientations, yielding the complementary comparison. Integration gives (MC1). The independent-convolution trick in (MC10) gives full scalar convex comparisons without a local density estimate. Using just these comparisons, subtraction loses a linear error in (MC8). The remaining issue is the asymptotic weight of the matched terms and its dependence on a scaled test. This is the next full-theorem route.

## 2026-12-12 04:34 UTC · block displacement of the spatial order

[Exact identity and obstruction, SF1](notes/front/commutator.md). I checked the temporal differentiation with a shift by $m$ whole sites, both clock types included. In the one-bit order two adjacent active sites cannot coexist, and the four-state normalization comparison has a fixed sign. At $m=2$ a local pattern and two opportunities already give the wrong sign after summing over all initial clock choices. The same obstruction applies at arbitrary positive rates. This only rules out the pointwise argument. To use the block criterion an averaged estimate is essential.

## 2026-12-12 04:49 UTC · simultaneous stations

[30, proof status](results/30-stations/STATUS.md) and [my whole check](results/30-stations/whole-proof-check.md). A direct time-to-space replacement in the weighted comparison needs to control whether a small motion of a later endpoint crosses an end of its discrepancy interval. The trapezoid mass alone does not bound contributions of a thin interval adjacent to a very long one. Using only the total clock bound on instantaneous current in the product with a changed test also loses the needed square root. Instead I compared the expectation at consecutive dyadic time averages. The loss on each doubling is summable by transport with a sub-square-root exponent. At fixed times the spatial mean ergodic theorem suffices because the smoothed increments have zero total height coefficient. I checked the weak identity and its converse implications at the one-time spatial pair. This removes both of the preceding replacements.

A limiting color along the two discrepancies is still required in (ST15)–(ST16). Merely observing that each backward term has at most $1/4$ of the total mass only recovers variance bounds. The next idea is to examine the flow of the relative lengths as the split moves to larger scales, and whether weights at very different sizes can be compared.

## 2026-12-12 04:56 UTC · upper scales in the new model

[31](results/31-width/STATUS.md) and [my check](results/31-width/whole-proof-check.md). A direct bootstrap with the original slope alone would have to control a different tilted cocycle near each possible exit. A supremum over all nearby exposed slopes with penalty $N|s-s_0|$ in the width closes via (KW7), which uses a separate strip for each tail threshold. A power of $K$ below one then suffices. This supplies upper scales. The absence of a quadratic upper gap prevents reversing the argument to assert a lower scale. The next task is to bound the number of distinct ancestors in the ordinary-time clock system via stationary paths and ordinary slab costs. One cannot simply quote estimates for bounded uniform weights at the new law.

## 2026-12-12 05:04 UTC · widths for the unbounded weight

[32](results/32-scale/STATUS.md) and [my check](results/32-scale/whole-proof-check.md). At exposed labels a two-endpoint comparison with the stationary axis **lower** bound gives $w_m\le C A_m^2$. A terminal test using one exponential component now gives $A_m\ge c m^{1/4}$. Direct splitting of a high-score path as in the bounded model fails because the overshoot at one vertex is unbounded. The new power suffices for a cap in a finite tube and uniform exponential control of every excess added together. The capped maximum can have atoms, handled by bounding the probability of any capping before choosing a quantile. In the other direction agreement of two translated ordinary scores on the putatively larger scale and the disjoint occurrence upper bound yield a centered deterministic limit of the free maximum. This forces only $D_m/A_m\to0$. A second crossing comparison with all translated ordinary optimizers ordered by their start controls $e_m$ as well. No assertion yet that $D_m$ and $A_m$ are comparable at the same height. Next prove the needed negative-event estimates from the matched scales.

## 2026-12-12 05:10 UTC · counting and contact

[33](results/33-growth/STATUS.md) and [my check](results/33-growth/whole-proof-check.md). (SG2) promotes the low event at a selected earlier height to every prescribed large height, giving $D_m\asymp A_m$. Treating the inverse slope as a function before strict concavity would have assumed a missing conclusion. I instead used the measure of all column ratios whose derivative is in a given closed interval. The lower width power and upper linear bound suffice to prove doubling of that measure and hence to rule out atoms. This permits the nested selection of a deterministic point of two-sided quadratic contact. The proof makes no such claim for the greatest maximizer in (T1). The number of recovering entrances from a window of width $w_m$ is bounded in every fixed norm. I will now estimate the set of initial clock sites that can still change an observation via its critical chain.

## 2026-12-12 05:16 UTC · survival and two lengths

[34](results/34-ages/STATUS.md), [my whole-proof check](results/34-ages/whole-proof-check.md). A direct identification of the altered service array with the same vertex weights would be false since the opportunities stay fixed in physical time. I instead traced the critical predecessors of an unfinished label in the unaltered sample, obtaining a necessary condition for an initial update to act. At ordinary time the event array is weighted by a gap length, handled by (AG4). Counting possible ancestors on a deterministic intermediate row controls survival without a conditional path theorem from random starting sites. The bounds in (AG7) at two different separations control the previously missing small-interval error. Conservation of the unweighted mass across separations matches the increasing and decreasing parts of the trapezoids and gives (AG11). A logarithmic Lipschitz estimate permits persistent oscillation and gives no convergence. The total counts are insufficient. Next study the Markov evolution and relative weights of the two orientations.

## 2026-12-12 05:30 UTC · A common order for the interval hierarchy

The (P2) flow does keep the order. Expand a transformed two-site edge into the two required single edges and retain the entire ordered sweep. This yields [35](results/35-order/STATUS.md) and (OR4) under one coupling. Replacing this by a scalar length recursion loses the information. A test of the length alone subtracts the two child values from the value on their union, which is symmetric in the two child lengths. Such identities control the age but do not distinguish the two possible orientations. Next identify the backward positions using the ordinary critical paths. The first potential obstruction is a tie of the clock cut at macroscopically separated inputs.

## 2026-12-12 05:37 UTC · Locating the ordered path

[36](results/36-separation/STATUS.md) resolves long ties in a prescribed region. One cannot conclude that the ordered ancestors meet at the first macroscopic merging of the ordinary paths. A tempting proof would apply (OR5) over another time window to two positions known to be within $d=o(n)$ when the width of the window is $n$. But their choice depends on the earlier state and order. Covering the likely region by $O(n/d)$ deterministic intervals cancels the $O(d/n)$ probability and gives no gain. Need an estimate excluding a close approach to an earlier boundary chosen from that history, or a different way to read the orientation.

## 2026-12-12 05:45 UTC · Earlier boundaries

The adaptive small-interval problem at a fixed time is resolved in [37](results/37-avoidance/STATUS.md) by using many earlier-profile distances simultaneously and the independent reversed stationary comparison. No direct union over the selected ancestor positions is needed. A remaining invalid shortcut would be to read the sign of the ordered merger from the last step of the ordinary merger. The clocks determining the former include blocked attempts. (AV16) controls the difference of ages only relative to the total scale, allowing many microscopic steps between them. The new task is to control the distribution of the inherited mark on a macroscopically located branch point.

## 2026-12-12 05:59 UTC · Survival and size

[38](results/38-cells/STATUS.md) gives sharp survival and excludes two nearby age boundaries. A direct small-tie bound at a fixed terminal would cost a factor of the whole width when looking for any triple crossing. Instead (CE9) picks the crossing of the outside regions without revealing the middle lower strip. The profile law for a surviving boundary is now tight. It would still be unjustified to use typical regularity at width $m$ unconditionally for the subpopulation selected at arbitrarily larger width $n$. The masses on the two windows differ by order $n/m$, so a bad set of size $o(1)$ can be disproportionately selected. Need to control that change of law or find an exact transport of the orientation.

## 2026-12-12 06:16 UTC · Exact agreement on small windows

[39](results/39-words/STATUS.md) resolves the previous word-dependence obstacle for ordinary inputs. It is invalid to apply the upper exponential bound (AV6) with arbitrary negative terminal-suffix weights using (N1). There is no ordering of those suffix increments. Use the opposite stationary tilt of the dual clock process and take increments to the left instead, as in (WO11). To bound disjoint paths with prescribed endpoints, controlling their total costs from arbitrary initial phases was an obstacle. (WO9) controls only the middle third and is enough. The remaining issue is the mark of a split biased by much longer survival. Plain separated-block mixing does not control such a conditional law.

## 2026-12-12 06:27 UTC · Quantitative agreement

[40](results/40-rates/STATUS.md) improves the per-scale losses and establishes whole-exterior mixing. Covering two rays by small boxes each initialized independently would not give a summable error, since their required number outruns the rate of (RA7). Instead replace only the clocks in the inner tube and use path confinement to keep the whole exterior unchanged. At any marked branch point the comparison is still under a potentially much stronger age bias than (RA10) can cover directly.

## 2026-12-12 06:35 UTC · Priority versus law of the state

[41](results/41-priority/priority.md) removes the explicit use of priority in the classification. The two-time argument falls short of decorrelation. The state at the intermediate time is itself sampled using both survival and the old priority, and the multiplier in (PR8) can still encode a macroscopic bias. Also (PR7) grows quadratically in the width ratio for a long subsequent word. Next test exact response to older changes along a common portion of two paths by rank additivity.

## 2026-12-12 06:38 UTC · Two selected sites

Union bounding (WO4) on all potentially hit tile pairs loses an inverse mesh factor in the plane, and using only one given conditioning direction ignores a dependence of the pair on that word. Fixed in [42](results/42-trunks/rectangle.md) by using disjoint paths to bound the longest increasing chain of marked tile pairs, and separating large and small possible output spans within each group. This controls a common path at two deterministic ages, not their limit as their ratio tends to one.

## 2026-12-12 06:52 UTC · Distinct paths in a common region

A direct estimate for near-simultaneous mergers by a time mesh loses the reciprocal of its step. A disjoint occurrence argument summing over possible common locations of two paths at each successive cut would instead lose an exponential factor. The paired comparison of [43](results/43-kernel/paired.md) avoids this loss. I considered using only vector path uniqueness in the independent copies. The comparison permits paths with small **total cost**, not necessarily optimizers in the two new samples. Need a separate argument with small excess cost on most short portions. A search for related landscape questions surfaced [Dauvergne and Pankratz](https://arxiv.org/abs/2602.09859) on a disjointness gap and networks. I use no result about a directed landscape as an input. The specific clock metric and all required compactness and non-tie statements need proofs for the current law.

## 2026-12-12 06:59 UTC · Low costs and common portions

Vector minimizers of the finite word cannot separate and meet again, but that statement does not pass directly to paths of small excess in the limit. [44](results/44-limits/meetings.md) instead excludes six separated choices at common endpoint cost by switching across arbitrary meeting times and requiring six independent values within one grid error. [Theorem 7](results/44-limits/independent.md) applies to a common minimizer, or a minimizer in one sample having finite cost in the other. For (KE10) both costs can have excess. The missing step is simultaneous approximation on enough short intervals, with selection of the spatial region under control.

## 2026-12-12 07:02 UTC · Two finite costs

[45](results/45-separation/cost.md) resolves the finite-cost obstruction via a bound on variation of lists of occupied bins. The estimates in (DS3) use independence only across deterministic time segments and enumeration of all possible large-intercept locations. The paired comparison can now be used in one word. A single separation somewhere for two paths in a deterministic region does not by itself exclude two mergers almost simultaneous at an adaptive point. Need examine the geometry around a selected surviving source at many smaller scales.

## 2026-12-12 07:11 UTC · A small difference between two continuations

At an interior cut after a split, distinct arms to $F,G$ can have a very small Monge difference in their costs to those two terminals. The integer difference is at least one for the selected ancestors, since a tie of both costs at both outputs would require each to precede the other on the input sweep. But (DS5) only bounds the positions. A small relative cost gap may remain over many scales because an alternative path to one terminal can follow the other arm for a long duration. Treating each scaled near tie as an independent small probability would count this alternative repeatedly. I have no lower bound in fluctuation units on the gap of a pair selected by much longer survival. 

Try to cover even a gap of one by matching upper and lower bounds for a **single mass** of the minimum (KE5). For an upper bound the argument of (KE8) loses control when the short rectangle has constant size. In the representation by independent service times compare hitting levels by deleting a uniformly chosen interior column. Need a second or higher moment for the cost lost along the selected maximizing path, since averaging only the first moment would give a harmonic sum. For the complementary lower bound one extra column delays the passage on at least one step. Need a nonvanishing upper tail for hitting times at each fixed level. Test forcing negative costs at prescribed endpoints by concatenation, using (KE5) and (DS3) to exclude a limiting supporting line at zero.

## 2026-12-12 07:13 UTC · Negative passage charges

[46](results/46-negative/negative.md) establishes the two-sided passage tail needed for a lower mass bound. Positive variance alone at one pair would still allow an upper endpoint for the reward in fluctuation units. Concatenating a favorable displacement without accounting for its drift would miss the target by order the number of steps times the small width. I instead ruled out any bounded supporting slope and used two displacements whose mean is the required one. No iid assumption within a single word.

## 2026-12-12 07:16 UTC · One unit

[47](results/47-lattice/mass.md) reaches single integers with no logarithmic loss. First moments over the deleted column do not suffice. Large runs in the maximizing route are charged to off-slope deviations of encompassing subsegments and the weighted sum of failures is controlled by counting possible visits on any increasing path. The marginal bound alone cannot be used after arbitrary conditioning on interior regularity or to translate the phase at a rare event without accounting for the change in probability. The next task is to retain a prescribed route when forcing a value.

## 2026-12-12 07:22 UTC · Uniform mass

[48](results/48-uniform/mass.md) supplies the unbounded-level upper estimate required when the offsets depend on the other time portion. The logarithmic secant with a bare lower cdf bound can lose a power of the level. Keeping the upper cdf factor in (UN5) and summing long positive excesses separately removes this loss. For two disjoint tubes, replacing clocks outside each tube with independent data in a single operation costs a fixed error which cannot be compared with a single mass. Next use multiple independent attempts inside the tube interval.

## 2026-12-12 07:25 UTC · Two tubes

[49](results/49-arms/gap.md) proves the restricted comparison. Taking the first successful replacement on a disjoint list of shorter and shorter intervals controls the localization loss required at a single mass. An unrestricted negative-cost path can still avoid both constrained regions or enter and then leave one before the specified exit. The upper bound survives this issue because the actual winners inside a region give the exact minimum there. The lower bound needs control of all competitors. Also, the half-open endpoint choice can depend on priority, and two comparable single masses need not agree to relative error tending to zero.

## 2026-12-12 07:37 UTC · A common adjustment, histories

A one-unit change of the priority need not produce the same lattice mass in (AR9). [50](results/50-conditional/adjust.md) absorbs that shift into a remembered integer at both ends of the comparison. The raw sign is still hidden. I considered exposing the terminal trajectories up to the boundary of the hidden box. Changing the collar to force separated exits would then have to preserve the exact exterior routes, even though applications only need the sign and a macroscopic height observation. I used only the cell label, exterior clocks and adjusted integer. The martingale estimate (CT11)–(CT13) needs a coupling of conditional means over a positive fraction of scales. It is necessary that the good-pair property be measurable at the coarser history. The constructions of those events and of (CT8) remain open.

## 2026-12-12 07:42 UTC · All times and slopes

[51](results/51-moduli/STATUS.md) gives uniform controls for the moving boxes. Taking separate union bounds for every possible pair of times within a given box would lose a growing factor at fixed normalized tolerances. A finite collection of tilted paths crossing the moving center at a coarse time mesh encloses the required gradients over all long subintervals. For short intervals only the lower bound is uniform so far. The secant estimate in (MO9) uses compact slopes and concerns vector minimizers. It needs a preliminary slope estimate before it can be applied around random small-scale endpoints.

## 2026-12-12 07:46 UTC · Slopes on both sides of the merger

Successive applications of the endpoint secant to intervals starting at the merger give (AN1) but the tests for those intervals overlap. [52](results/52-annuli/regular.md) instead controls changes of slope on annular time intervals and sums them back from the largest scale, with the small-scale location fixed by anchoring at the merger. Both width exponents in 33 matter to (AN6). The resulting certificates are not yet available in the current history. A separate predictable count estimate is needed.

## 2026-12-12 07:49 UTC · History probabilities

[53](results/53-history/upper.md) verifies the upper bound on many histories. Applying the bound directly to chosen tubes would condition on paths selected by their interior clocks. Instead test a bounded list of possible tubes and get the finer observable condition by a uniform path estimate. Transfer the count from the finer tests to their conditional means by a residue-class martingale argument. This does not prove a joint lower bound or a common conditional law at the fine level. The gap is now (CT8)–(CT9).

## 2026-12-12 08:02 UTC · Cost adjustment in (CT10)

A single application of (AR2) intended to tune arbitrary bounded differences can require a tube wider than the two-arm separation. Taking that duration smaller also increases the allowed deviation in its own cost units, so one cannot use the fixed-radius conclusion without another argument. Summing the individual lower bounds for many very favorable pieces gives a loss substantially larger than their total intended gain and cannot force each of them. New route in [notes/forcing.md](notes/forcing.md) uses free minima of matched pairs of whole pulses, separate bounds for paths avoiding their cores, and distributes the adjustment over many connectors while imposing a single lattice equation at the end. No new proof claimed yet.

## 2026-12-12 08:55 UTC · The spatial lower moment in the Jensen simplification

The sketch in [60, plan item 5](results/60-brownian/audit/plan.md) proposed using the **vertical** axis with direct inversion at time zero. At station $h$ the label is near $-\lambda h$, so the label displacement $(-\lambda h,h)$ has two nonzero components. An axis lower bound alone does not control its absolute centered moment. No claim in [43](results/43-kernel/excess.md) relies on that suggestion. After [60, (7.3)](results/60-brownian/tex/match.tex) the issue is resolved. Compare $D_0(t)-D_0(0)-rt$ at $t=h/v$ with $D_{-h}(0)-D_0(0)-\lambda h$ in first norm. The discrepancy is at most $C\sqrt{w(t)}=o(\sqrt h)$ by characteristic inversion. The temporal count has variance at least $(1-2a/b)rt$ by differentiating (2.5) with the sum of (4.2), and fourth moment at most $Ct^2$ by (2.6). This gives the required spatial lower bound for the slower-first system. Alternatively compare the mixed lattice displacement to the characteristic and use the horizontal lower bound on the remaining distance. No estimate at unknown mixed covariance is needed.

## 2026-12-12 09:12 UTC · Word estimates revisited

The lower label inversion at two steps has rounding loss up to $3/2$ of a label. Start the deterministic triangle comparison at three and cover the bounded range by the constant. Corrected the working paper and audit. For disjoint paths in the limit the argument will need disjoint witnesses for extended paths. Checked the absence certificates including dummy tests between actual steps, when the paths also separate throughout their voluntary walks. See [audit](results/60-brownian/audit/word.md).

## 2026-12-12 09:21 UTC · Exact integer estimates

The upper bound does not require (NG1). For the logarithmic secant the probability factor at the late endpoint absorbs high prescribed levels up to an excess time of one width in cost units. Beyond that time the deletion second moment suffices. Used (11.5) for simultaneous high events and variation at independent steps for negative support. The separated lower comparison in [49](results/49-arms/gap.md) is unnecessary for the full construction. The restricted upper bound requires an actual minimizer with strict margin as in (15.9). See [audit](results/60-brownian/audit/mass.md).

## 2026-12-12 09:27 UTC · Dyadic separation

Kept the countable-time kernel and removed the limiting stationary field. Cost coercivity on all time pairs comes from (11.5), variation in shorter cells from (11.6). Six separate localized alternatives use the offset estimate (14.4) at fixed spacings. Only after the endpoint grid argument do the lengths of those tests tend to zero. Independent-copy no-common-minimum excludes near minima and then bounded costs using (13.4). The remaining conditioning issue is selecting the merger and its cell in a random word. See the [audit](results/60-brownian/audit/limit.md).

## 2026-12-12 09:44 UTC · Conditions and adaptive exact prescription

Integrated §§18–21 of [60](results/60-brownian/STATUS.md). Conditioning additionally on a polynomial age cutoff in an admitted coarse cell would leave a success test that need not follow the partition by descendants. Using all descendants of a coarse cell intersecting the age and station range resolves this. The bound for the fine time interval is averaged over both the visible difference of the boxes and the hidden clocks. A uniform estimate after fixing all visible clocks is unsupported and is not used. Conditioning a restricted minimum at one integer directly would require a separate local lower bound. Section 21 obtains the mass in a full independent reference word and checks equality with the restriction by diameter bounds in the actual and reference words. See [my check](results/60-brownian/audit/exterior.md). Next integrate §§22 onward and audit the comparison on the full observations.

## 2026-12-12 09:55 UTC · Avoiding a choice that sees the hidden clocks

Completed integrated candidate in [60](results/60-brownian/brownian.pdf) through §25 with [the last local check](results/60-brownian/audit/comparison.md). Prescribing only the realized descendant and adjusted integer before filling the hidden box would violate the observation requirement. The visible data include the relative lists on each of the two windows separately. The agreement measure sums over *all* allowed integers on disjoint suffix carriers for each sample, compensating one factor of order $1/\sqrt{w_i}$. It also sums over the whole descendant coordinate. After changing order of integration for the lower bound only, a full prefix identifies the successful term. Next check the whole chain independently of the incremental drafting, keeping scope to the two-rate nonintegrable law.

## 2026-12-12 09:59 UTC · Direct shape and cocycle identification

The first end-to-end pass over [60](results/60-brownian/STATUS.md) §§1–4 confirmed the cited inputs and found a way to avoid both of them. It would be circular to assume differentiability in deriving uniform estimates at arbitrary supporting slopes if those estimates will prove differentiability. Instead use the horizontal gamma estimate to identify the invariant horizontal mean, then the supporting equality at one contact for the vertical mean. Only the horizontal moments and recovery are used in §§5–7. [Audit plan](results/60-brownian/audit/plan.md) has the exact alternate order. The [09:55 archive](preservation/C1-20261212-0955UTC.tar.gz) preserves 1,461 verified files including the prior proof.

## 2026-12-12 10:08 UTC · Shape and identification in a different order

Checked Sections 1–4 from the beginning and located JRS and GRS in the primary sources. The revised [60](results/60-brownian/brownian.pdf) now obtains both cited conclusions directly in this model. Assuming strict concavity at the identification step would be circular if identification were used for the scale estimates. Instead obtain deterministic means for a recovering field by equality of both unconditional bounds at a contact and the horizontal gamma comparison. Use only this horizontal field in the scale argument. In the image measure take the right derivative of the concave function until the lower length estimate excludes a jump, then use continuity and doubling. Identification by two neighboring fields and reflection now come last. See [my new check](results/60-brownian/whole-proof-check.md). Scope through Sections 1–4 and Section 8.3 assuming the prior shape estimates. No gap identified there. Next an adversarial reread of the proof of the width and height estimates at every slope.

## 2026-12-12 10:15 UTC · End-to-end review through Sections 1–9

I checked (5.1)–(8.10) and the conclusion of Proposition 8.3. The scale matching uses the ordinary free optimizers for the disjoint tests. Only horizontal fluctuations of the recovering field enter before identification. For the transfer, a temporal count with an inverse label at the characteristic has small fluctuations in the moving frame. Use the temporal variance at a fixed station to get the spatial lower bound. The time-averaged current can be replaced in smooth expectations with error tending to zero by dyadic summation. The order identity gives the exact factor $p^2(1-2\delta)$ provided (9.3) and (9.4) hold. No issue requiring a change to the paper. Next test the clock path proof of these hypotheses.

## 2026-12-12 10:20 UTC · End-to-end review through Sections 1–12

The raw order is read from the priority vector, including the initial-order coordinate. The phase-transposed identity is only for extended costs. Distinct ancestors give disjoint paths, and the count bound at scale $w(s)$ yields (12.7) by adjacent changes. The rectangular estimate (12.9) needs no raw-cost bound inside the rectangle. I checked the changes of scope in Sections 10–12 and the stationary Jensen estimate using the original phase order for the spatial lower bound. Next the probability of one integer at a specified charge.

## 2026-12-12 10:24 UTC · End-to-end review through Sections 1–15

I checked the column test on all optimal paths before a choice of column, the deletion and insertion couplings as comparisons of marginal laws, the convex support and concatenation proof, and the full powers and conditioning in (15.6)–(15.9). The no-linear-support contradiction chooses a fixed mesh and a failure probability to beat an exponential number of deterministic lists. It must take the number of intervals large but fixed after the positive threshold has been chosen. No change to the paper was needed. Next check the dyadic-limit argument in Sections 16–17.

## 2026-12-12 10:28 UTC · End-to-end review through Sections 1–17

Checked the countable product compactness, spatial regularity, switch across nondyadic meetings and finite grid probability bound. For the two independent limits use section probabilities with a fixed first sample. A finite list of its optimizing paths captures a positive-length piece of every one by the finite disjoint-path count and the repeated-meetings bound. The second independent sample assigns infinite cost to each prescribed piece. Measurable path events use projection along deterministic compact sets. No issue requiring changes found in this part. Next audit the histories that convert separation to the two order estimates.

## 2026-12-12 10:32 UTC · End-to-end review through Sections 1–19

In the conditioning argument first fix deterministic cells and use fresh product laws. The actual success law is restricted by the discrete meeting cell and adjusted integer. Checking the upper bound at the selected location requires multiplying back by the success probability in (19.15), then controlling conditional bad levels in residue classes. These steps and the nested grids pass the integrated check. Next test every constant choice and the scope of the hidden comparison errors in Sections 20–25.

## 2026-12-12 10:35 UTC · End-to-end review through Sections 1–21

Section 20 provides a simultaneous bound on the original and fresh words by decomposing around the finest deterministic time center and counting possible failures. The witness property is an existence condition. The conditional estimate in Lemma 20.3 is averaged over the entire coarse interior at a given descendant. The product law in the short-interval construction can be recovered by multiplying the normalized sequential prescriptions by their probability lower bounds. Conditioning on an exact integer uses (15.6) in each half rather than division of a rare-failure estimate by the point mass. The review through Section 21 found no change needed.

## 2026-12-12 10:40 UTC · End-to-end review through Sections 1–23

The middle meeting test uses distinct endpoints at the later cut and one common earlier ancestor. The spatial and time fractions put the meeting strictly in the cell. In the prefix the reference integer is common in the two experiments. It can depend on the hidden clocks. Only the relative lists inside each side and uniform bounds on the integer are used to assign future costs. The separate visible tests are implied by the same full event, and the error from each hidden piece is charged under the whole fresh prefix.

## 2026-12-12 10:42 UTC · End-to-end review through Sections 1–25

The routing lower bound and steep cost for a side switch force the selected raw paths into the restricted calculations. Each terminal comparison sees the same set of exits within each side. The two half-open inequalities follow at the actual minimizing exits. The exact integer prescription is admissible on the other tube's local event alone. The matching measure has both required marginal bounds before any hidden draw, and drawing the whole prefix only in the overlap calculation suffices for (18.14). All 25 sections have now been checked individually in the revised paper.

## 2026-12-12 10:45 UTC · Primary result ready for independent review

The [paper](results/60-brownian/brownian.pdf) and [end-to-end check](results/60-brownian/whole-proof-check.md) are complete. I repeated the dependency review focusing on shape regularity before identification, the lower spatial first moment before the Gaussian limit, exact integer masses, separation, observation laws, comparison and all scaling factors. I found no unsupported premise for Theorem 1.1. Both integrated source and PDF hashes are in the check. Independent review is pending. The direct implication to a power rate for covariance fails because the smooth current relation uses a qualitative spatial mean ergodic argument and (18.16) only gives a logarithmic estimate. Next try a multiplicative iteration and a direct space-time order comparison. No step of the two-rate theorem is claimed for the bounded test law.

## 2026-12-12 10:53 UTC · Fixed lag and the central box

Iterating (18.17) at separated good levels would only give $\exp(-c\log n/\log\log n)$ with the old lag. Charging the bad hidden tests to later martingale increments still requires conditional tail control under selection, which can cost $\sqrt{w_i}$ in the change of measure. Controlling entry exactly on a moving wall would require one-sided boundary comparisons down to small times. A buffer around all possible smaller boxes leaves a positive time or space margin for ordinary connectors. [61 plan](results/61-fixed/STATUS.md) describes a new route to exact agreement, the upper probability test at fixed lag and the variance derivative. The [10:45 paper package](results/60-brownian-20261212-1045UTC.zip) has 43 verified files and the [10:46 preservation archive](preservation/C1-20261212-1046UTC.tar.gz) has 1,507 verified files.

## 2026-12-12 10:58 UTC · Excursions outside the comparison box

A stationary bounding path in an auxiliary extension cannot compare by raw minimality with a path that has left the shared region. The outside opportunities may differ. In [61 §3.1](results/61-fixed/fixed.md) such an outward excursion avoids the changed part, so the lower bound in its own agreeing regular completion gives $c_*(D-2R)-C_A-2\gamma R$. This beats a fixed bound $L_*$ on the auxiliary path portion when $D$ is large. An excursion staying in the shared region still uses raw uniqueness. The fixed-lag result has a full draft and is under author review.

## 2026-12-12 11:00 UTC · Exact comparison at fixed depth

Checked [Theorem A](results/61-fixed/fixed.md) against [60](results/60-brownian/STATUS.md). The new estimate for large excursions outside the common box uses the other word's lower bound only on paths avoiding all changes. The upper and lower comparisons on the middle interval use the same scalar. It cancels from all relative heights, including in the exact prescription. The cost tests at selected locations pass by positive conditional probability at fixed depth, and iteration gives a power rate for the spatial order marks. [Own check](results/61-fixed/whole-proof-check.md). Next the time mark.

## 2026-12-12 11:05 UTC · Rate for all disjoint blocks at rates 1 and 4

Applying (A1) at a random upstream ancestor would require independence unavailable in the stationary process. Instead [62](results/62-adjacent/proof.md) uses the two fixed observation times in the comparison. Their adjusted difference is exactly $N^+(t)$. Conditioning directly in the final power tail would lose the power for one integer. The pre-concentration history tests have error $O(n^{-1})$, allowing conditioning before the fixed-lag martingale step. An interval of times of length $2m^{5/8}$ with probability cutoff $n^{-3/4}$ then gives (B7). [Own check](results/62-adjacent/whole-proof-check.md). This verifies the two-sided rate on disjoint and adjacent blocks in the unbounded explicit example, pending independent review. The bounded estimate remains distinct.

## 2026-12-12 11:20 UTC · Spatial translation at the uniform law

Replacing exponential opportunities by discrete service completions does not automatically preserve the Palm step law. A random staircase carrying whole vertex completions would bias the cut step by its incidence, with an uncontrolled random change of height at the edge. I switched to translating one antidiagonal and applying an ordinary fresh layer. The two repeated endpoint uniforms yield exactly the positive measure [63, (S1)–(S5)](results/63-shift/proof.md), after the pinning correction from (S9). The whole image path must be controlled in (S9), since two profiles coupled to the same future can give different differences even after paths in each coalesce. I used five stationary labels, (PF3) and the shape derivative in 20 to bracket the image path. The [whole check](results/63-shift/whole-proof-check.md) gives $V(k)-V(k-1)\ge d^2$ and $\Lambda_a(k)\ge c|d|\sqrt k$. The mass in (S2) involves a shift on the entire left part of one input layer. Its comparison with the ordinary event of a first meeting is open.

## 2026-12-12 11:27 UTC · Positive uniform variance lower limit

A direct comparison between the displaced input in (S1) and an ordinary peak is not pointwise. With a descending constant sweep the right child can be blocked when the two old parent values are almost equal. Instead I added a positive constant to the spatial translation. The two-output motion then has a nonnegative area correction while a repeated-weight pair can contribute only after a long straight segment. [64](results/64-lift/proof.md) uses (S12) to cut off the remote layers in polynomial time and to justify a logarithmic lift. This gives $V(k)-V(k-1)\le C\log^p(2+k)$ on the antidiagonal and $\|S_k\|_q\le C_q\sqrt{k}\log^p(2+k)$ on both axes. At $t_*$, the constant in the antidiagonal lower bound is positive by [25, (MS1)](results/25-caps/slope.md), and the characteristic error is $O(k^{1/3}\log^{p'}(2+k))$ in second norm. Thus the first-axis lower limit is at least $(1-t_*)(1-2t_*)^2>0$. [Whole-proof check](results/64-lift/whole-proof-check.md). No proof yet that (S2) converges, nor of (B4) or (AD1) at uniform weights.

## 2026-12-12 11:37 UTC · Record geometry at the original label

The square root with logarithmic loss does not supply power comparisons on every short interval of logarithmic scales. Assuming (SL10) from it would lose a factor depending on the base length. [65](results/65-records/STATUS.md) instead counts dyadic records of cost divided by a small power of the running maximum width. The uniform law at $t_*$ has linearly many such indices in $[m,2m]$. At any record, many weaker records into the past imply both relative powers down to height one. These allow a sequence of nearby tilts with separating speeds (E15), with an upper bound on the width at the larger duration specific to each tilt. [Whole-proof check](results/65-records/whole-proof-check.md). The intended application is a crossing argument with a path at a suitable tilt on consecutive annuli. I cannot use the secant estimate in §12 of 60 uniformly on nearby labels here, because no uniform doubling assumption is available.

## 2026-12-12 11:42 UTC · Selected arms at $t_*$

A test of a centered path with displacements bounded in advance at every time would need the very estimate sought. [66](results/66-bands/proof.md) uses the nearby labels of 65 at an earlier record to propagate an excessive interval slope into the final band. The test allows $2^{J l}$ locations in width units at a cost absorbed by using the separation for $l$ indices of scale difference. A second set of records with very small exponent pays for long gaps. [Corollary 2](results/66-bands/application.md) includes the displaced source, since comparison to ordinary passage loses at most two initial supremum changes on the polynomial box. [Whole check](results/66-bands/whole-proof-check.md). This controls the arm locations. I still need a comparison of masses at the observable histories.

## 2026-12-12 11:52 UTC · Stationary bounds and densities at the uniform records

[67](results/67-kernels/STATUS.md) proved and checked. A free union over all possible layers loses a power of the duration. Selecting the latest qualifying start in (K3), with the first weight omitted, leaves a uniformly affordable independent prefix. Restricting to a tube cannot simply inherit the density of a full score since the conditional arrays outside can change all maximizing values. In (K16) use fresh exterior weights on disjoint intervals and take the first interval where all smaller windows have the full scores. In the no-success case retaining only the small probability would lose the Lebesgue factor for arbitrary test sets. A single layer outside the last failure supplies it. No covariance conclusion from this step alone.

## 2026-12-12 11:55 UTC · Counting and deterministic paths

[68](results/68-counts/STATUS.md) checked. Using the square-root first-moment scale alone in a two-input comparison could lose a logarithm against the cost at a record. Take a spatial record $r$ before a small fraction of $W$, so (NL1) and the horizontal-to-antidiagonal leg give a lower bound $c(r/W)^\beta A$, while the mean cost loss is at most $C(r/W) A$. This yields the uniform strict mean in (C6). (C4) gives the age cutoff, and (C5) gives rectangles fixing relative heights.

## 2026-12-12 11:59 UTC · Separation of disjoint paths at the original direction

[69](results/69-separation/STATUS.md) proved and checked. The direct disjoint-occurrence test for the existence of two close *maximizers* would require a monotone test and a certificate on each path. That is unavailable. Use the increasing lower score tests for each list, transfer to independent copies, and divide the paths into many earlier-record intervals. Most of these must have small deficits from their own maxima. The fixed-path clipped deficit and disjoint count in 68 exclude common maximizing paths of independent limiting kernels. No rate in the proximity threshold is established. The finite list for a fixed allowable error is sufficient for the next use.

## 2026-12-12 12:08 UTC · Forcing a meeting

[70](results/70-routing/STATUS.md) proved and checked. Prescribing the entire difference on just one short link while choosing the number of links large would require central density constants for a growing target range. This makes the choice of excursion penalties and failure probabilities circular. Distribute the discrepancy among the preceding links and use a Borel target only on the last one. Add a final connector after both routes in the meeting construction to retain freedom of the last pulse endpoints. These are ordinary vertex-array results and do not yet compare the displaced experiment.

## 2026-12-12 12:17 UTC · Upper probabilities and selected centers

[71](results/71-history/STATUS.md) checked. Conditioning on exact differences would require matching null-set choices across many fillings. Bins of the same short length with a strict bracket from one fresh uniform suffice. A lower estimate for a prescribed near-characteristic displacement on every short nonrecord annulus was unavailable. (H15) lets one endpoint move by a small summable amount. It follows directly by comparing a stationary path with the score penalty before its first unit excursion. One reserved macroscopic piece absorbs the accumulated drift. To obtain the sublinear continuation bound (H22) without assuming bounded gaps, use radii given by the width a fixed number of retained levels earlier, capping them and losing few indices by telescoping. The ordinary upper probability follows from the visible finer observation and (K16).

## 2026-12-12 12:25 UTC · A common test for ordinary and displaced histories

[72](results/72-overlap/STATUS.md) proved and checked. An insertion is not a local change of weights at its two distinguished sites. A path leaving the observed box can use the new predecessor rule even on the exterior. Work with every option on the entire old array for the first and last contact estimates. Within the shared part keep barrier paths well away from the only two children that permit strict reversal without meeting. A separate nonnegative excursion score for each option cancels in the comparison thresholds. Equal real bins and the image measure bound (O18) avoid disintegrating any densities at a data-dependent point. The result still uses a clip of the full ratio, which need not itself be a martingale.

## 2026-12-12 12:30 UTC · The clipped ratio

Simply clipping the report likelihood ratio loses the martingale property, and modes singular for the ordinary observation are missed. In [73](results/73-martingale/proof.md) I stopped instead at the first fine-band lower bound for the ordinary density and retained those full outcomes. This gives an actual bounded martingale on the principal levels. The error of replacing the clipped ratio in (O21) by that martingale is controlled in ordinary second moment by the omitted mass times the clip. Power-rate convergence and the macroscopic comparison are now checked.

## 2026-12-12 12:35 UTC · Original bounded target

[74](results/74-uniform/proof.md) and [my check](results/74-uniform/whole-proof-check.md) give (U2) and (U3). Merely replacing the partially translated layer in (S3) by the original would miss a term $d^2$. Smooth spatial coefficients give a deterministic leading displacement and a smaller remainder in fourth norm. The characteristic function equation then yields the Brownian law. The direct projection of the variance gives (AD1), but its error $O(n^{5/6}\log^P n)$ even before considering the mass rate is too large for (B4).

## 2026-12-12 12:43 UTC · Lower source masses and the remaining exponent

Comparing a usual first split directly with a displaced one meets a global obstruction. The shifted predecessor rule moves every child maximum in a half-line. Even at a split whose two children share their maximizing parent in the ordinary experiment, the left competitors change. The lift by $B$ in 64 carries an additional polygon integral of the opposite sign. Its typical integrand boosts both candidate weights at once, beyond the common unboosted support, so pointwise domination by the kernel of 63 does not follow.

A route to a lower bound for the limit of the displacement mass is to reapply the ordinary split in 72 to smaller boxes inside the previous hidden region. The necessary old paths for the next iteration run only across the preceding reference prefix. Conditional on its ordinary meeting, small boxes chosen at power-separated heights can use a polynomial union in the parent height. At a final bounded scale prescribe a central Y-shaped collection of heavy vertices in $H^-$ with the two children at the altered transition. A positive probability per logarithmically shrinking stage would suffice by (M1). Two issues to address are the change of allowed steps outside the subbox, and uniform record supply. (E11) alone loses record exponent at successive stages and hence does not suffice for a uniform argument across the zero mean difference. This attempt concerns a stronger uniform lower estimate. It would not by itself give (B4).

## 2026-12-12 12:56 UTC · Nonzero slopes

The direct record count using $W_m\le C2^m$ and $W_p\ge c 2^{p/2}(1+p)^{-P}$ does not give enough records in a band ending before twice its first index. A band that wide can also lose the grid approximation in (H2). In [76](results/76-directions/proof.md), the lower growth from the last record and the square-root comparisons force the last record to be within $O(\log m)$ indices. This proves the count for every fixed band of positive relative length, and rules out a nontrivial flat at any nonzero slope. The proof and [my check](results/76-directions/whole-proof-check.md) establish the joint Brownian limit and (AD1) for all those slopes. The record argument loses its lower cost estimate at zero.

## 2026-12-12 13:05 UTC · Translating a whole row

For the horizontal row update $y_i=\max(h_i,y_{i-1})+W_i$ a reversed shift in decreasing index order gives a contribution of fixed sign but the initial term is $-(\Delta v+a^2)/2$. To get a positive lower bound in increasing order one might translate to $h_{i+1}-1$. At a changed coordinate let $c=y_i$, $h=h_{i+1}$, $q=\max(c,h)$ and $w,U$ independent fresh uniforms. The area for $x$ between $c$ and $q+w-1$ compares $z=q+w$ to $z=\max(h,x)+U$. Replacing $\max(h,x)$ by $q$ would give a sign but is invalid at $h<c$ and $x<c$. At $h\le c-1$ and $x=c-t$ with $0<t<1$, conditional on $w\le1-t$ the first height is uniform on $[c,c+1-t]$ and the second on $[c-t,c+1-t]$. With the reversed $x$ interval this yields a positive area. At $h\ge c$, a decreasing portion has the opposite sign. Thus this route to $\Delta v\ge(a-1)^2$ fails. The unshifted comparison has a single sign and the indicated endpoint correction survives. I am checking it also from deterministic linear input, where the translated heights differ by exactly a constant. A gamma comparison in that case would allow constructing the field with the necessary moment estimates directly.

## 2026-12-12 13:10 UTC · Row order and gamma bound

[77](results/77-row/proof.md) and [my check](results/77-row/whole-proof-check.md) give (R3) on the full vector of distances away from an event. The order applies to every finite evolution from a line. Its proof there uses only the row recursion. In particular it does not require knowledge of the limiting shape or the stationary process. At stationarity the earlier shape and profile estimates justify passage to infinite depth, giving the exact positive measure (R17). Merely bounding the mass in that identity will not close (B4), whose exact signed term is (R20). The gamma comparison gives a route to a self-contained proof for the original uniform law. Construct the recovering fields by Cesàro averages of these finite row profiles and deduce $A_m\le C\sqrt{w_m}$ before differentiability, by the contradiction in 60 §7 at $\sqrt{w_m}=o(A_m)$.

## 2026-12-12 13:21 UTC · First five sections integrated

The row estimate from 77 gives tight time averages, sublinearity gives both slopes by equality along a recovering ray, and the ordinary slab argument through the upper comparison needs no lower variance. The only place in that comparison requiring $\sqrt{w_m}\le C_0 A_m$ is part of the contradiction argument where this is automatic. (5.3) still has that condition. Thus $C^{1,1/2}$ and identification follow directly on compact interior intervals. See the 78 status and local checks. The 60 article and original modular proofs remain unchanged.

## 2026-12-12 13:25 UTC · Cost and first moment

The first draft of 78 §6.5 tried to bound the centered first norm by $2e_k$ from domination of an ordinary score of mean $-e_k$. Its positive part can be nonzero. The proof now uses $2(e_k+d_k)=2A_k$ since the positive part is dominated by the free score's positive part. This proves the desired bound using (3.3). The shorter proof in 78 is new and this correction does not affect the preceding modular results.

## 2026-12-12 13:36 UTC · Ordinary estimates in 78

Article through §12. The updated proof of §11 uses a single distribution with logarithmic derivative $1-\log(1+e^x)$ for the upper-support lemma. This works because the Hessian comparison only needs a lower bound on $B$, convexity and $0\le B'\le1$. The direct all-height comparison removes the record dependence in the mean, modulus, counting and clipping steps of 67–68. See the new local checks. Proposition 9.1 remains the integrating step in 78.

## 2026-12-12 13:56 UTC · Uniform-law integration to Section 20

The separation, prescribed scores, meeting, tilted paths, two observation bands, regularity and boundary estimates in [78](results/78-uniform/STATUS.md) have local checks [6](results/78-uniform/audit/06-separation.md), [7](results/78-uniform/audit/07-routes.md), [8](results/78-uniform/audit/08-arms.md), [9](results/78-uniform/audit/09-observations.md). The old radius truncation in 71 is unnecessary with the fixed dyadic stride, which bounds the ratio between levels at fixed lag. This supplies (20.7) with a constant independent of the lag. Conditioning on the observed cell does not preserve the fresh product law. We use unconditioned integrals in (18.6)–(18.9) instead. Proposition 9.1 is still the remaining estimate in the integrated proof, with 74/76 available in the modular version.

## 2026-12-12 14:09 UTC · Integrated uniform theorem drafted

The integrated argument in [78](results/78-uniform/uniform.pdf) ends at §26. Local checks [10](results/78-uniform/audit/10-upper.md), [11](results/78-uniform/audit/11-overlap.md) and [12](results/78-uniform/audit/12-martingale.md) include the enlargement of the meeting radius used in 72, as explained in [corrections](results/78-uniform/corrections-2026-12-12.txt). Reread this version as a whole. Provisional hashes and link check from checks/dep78.py are for the first complete draft only. No independent verdict. The earlier statements remain in 60, 74 and 76.

## 2026-12-12 14:12 UTC · Prediction for the Suna endpoint profiles before computing the local statistic

Ahmed has made the readable parts of inputs/suna-data/lpp-planar available and authorized reading raw files over ssh suna without modification. I read the scripts and the existing printed uniform-law diagnostics, including variance divided by $n^{2/3}$ near $|j|=n^{2/3}$ of about 0.13–0.14. This is a point-to-point profile, with both endpoints counted and near diagonal direction, so it cannot be read as the all-length Busemann covariance at $t_*$. My new check will use the profiles for uniform and exponential weights, adjacent increments centered separately at each location, comparisons at one, two, four, eight and sixteen grid spacings over central sites within $n^{2/3}/4$, counting an entire path sample as a cluster. Predictions are positive short-scale sample variance per unit distance of order 0.2–0.4 for uniform and near 8 for the exponential control. I expect finite-geometry negative adjacent covariance per unit distance for both as the spacing increases towards the correlation scale, and stronger relative negative covariance at the smallest uniform spacings than for the matched exponential control. If these last patterns are absent, it would cut against using such endpoint profiles to suggest negative stationary covariance. Either outcome has numerical status only. Raw files must remain on Suna without modification.

## 2026-12-12 14:15 UTC · Suna profile diagnostic and a new proof question

[Diagnostic](checks/suna-profile/analysis.md) and [estimates](checks/suna-profile/profiles.csv), numerical only. The available simulation records finite point-to-point endpoints on an antidiagonal about the symmetric direction. With minimum recorded spacing the uniform adjacent statistic $C/V$ fell in magnitude from about 0.15 to 0.10, while its matched exponential analog had magnitude 0.014–0.022. At spacing about $n^{2/3}/2$ both are more negative than at minimum spacing. The control shows that directly inferring a stationary sign or exponent from the negative corner measurement fails. The minimum spacing is itself about $0.03n^{2/3}$, so these are outside a fixed-window limit. No point-to-point comparison is used as a proof of (B4). SSH was read-only using only listing and cat within ~/lpp-planar, no raw data saved locally. Verified all 64 raw chunks used in the calculation against metadata and recomputed counts, passage time means and standard deviations and original pooled profile statistic. The older local NumPy could not import its BLAS library, so the reproducible check uses only the standard library.

Next after the integrated audit, turn the distinction into a rigorous finite endpoint comparison. Candidate at slope zero or any fixed slope in a compact set. In layer coordinates use the stationary rates $d\pm h$ and $d\pm 2h$ and secant (6.5) of 78 at separation $T$, testing the single initial station through the contacts' separation by $\gg h^2$. Height errors $O(\sqrt T\log T)$ give $h^3 T\gg\sqrt T\log T$, valid for $h=T^{-1/6+\epsilon}$. Then terminal increments in a window around the contact with drift $O(T^{2/3})$ are between those of the two slopes with arbitrarily small polynomial failure. By monotonicity and the means, on lengths $k$ the mean comparison costs $O(kh)$ and higher norm at most $C_l(\sqrt k+kh)$ by gamma bounds. Interpolate for second moments on $k\ll T^{1/3-2\epsilon}$, absorbing individual failures by bounded weights. Further improve using the tuned scale and the maximizing path estimates. This is a proposed route. The actual recorded Suna spacings need additional input.

## 2026-12-12 14:37 UTC · Integrated uniform theorem and check

I completed the [whole-proof check](results/78-uniform/whole-proof-check.md) of the [integrated proof](results/78-uniform/uniform.pdf) section by section through §26. No unsupported step identified in this version. The 75-page self-contained proof works at every nonzero slope and needs no external shape claim. The original $t_*$ is included using the separate direction calculation in 25, and the maximizer at $d=1$ uses no numerical certificate. (1.6) gives the all-length two-sided covariance estimate. The one-sided (B4) and nonlinear (J1) are separate. Independent review pending. A link to (23.2) in its explanatory sentence was the only change to the PDF text in this check. I inspected the final ten pages again. [Reproducible package check](checks/package78.py) verified all 45 files and compiled the [package](results/78-uniform-20261212-1437UTC.zip) from scratch with no warnings, 75 pages and the identical extracted text. SHA-256 is 4ec66a3e6914c92844ed9119b2fc9f1a216727db17b14d2d53ac531485e7e9da.

## 2026-12-12 14:40 UTC · Improved comparison candidate

The direct five-label estimate at 14:15 would spend the full $\sqrt T$ variation of a pinned stationary field and lose the range between $T^{1/3}$ and $\sqrt T$. Use instead the first entrance to row $m$ of a backward stationary path from an output $i$, with $m=T-i$. In that row the interval of low-cost endpoints at $p+h$ ends at most $2 A_m(p+h)/h$ beyond the contact line of $p$. Its left endpoint can be chosen far to the left of $i$ either because its length $w_m$ is large or because it contains the minimizing displacement near the new contact. On a stationary path at $p+2h$ the drift gain over all wrong columns is then of order $h$ times the distance. The random costs use only $A_m$ of the intermediate slope and the horizontal stationary fluctuations from a deterministic pin. Use the reversed inequalities on the other side. This should give a uniform window scale at least $\sqrt T$ even at slope zero. Check the two-sided geometry and the use of increasing tilts when bounding the moments. The 14:37 [snapshot](preservation/C1-20261212-1437UTC.tar.gz) verified all 1,702 files.

## 2026-12-12 14:48 UTC · Finite endpoint comparison

The candidate from 14:40 works. [79](results/79-endpoints/proof.md) and [my check](results/79-endpoints/whole-proof-check.md) give (EP4)–(EP6) and the local process assertion (EP11) at nonzero slope. At every slope including zero the comparison scale is at least of order $\sqrt T$, by the two ways of bounding the distance to the low-cost endpoint. The upper estimate before zero slope is excluded in 78 is enough. At the original Suna center window the uniform estimate for deterministic centers gives convergence on $k=o(T^{1/3})$, or $o(\sqrt T)$ at the midpoint alone. The raw recorded spacing grows faster, and the stationary limit at slope zero is not asserted. The [diagnostic](checks/suna-profile/analysis.md) remains numerical. No (B4) exponent follows from a covariance comparison of relative error without a sign or a much stronger absolute rate.

## 2026-12-12 14:55 UTC · A local contraction at a repeated maximum

For (B4) the stationarity identity (AD2) of the diffusivity notes controls only the odd part of a mixed covariance. It does not control the same-sign terms. The row kernel of 77 is nonnegative but there is no sign for its mass difference in (R20). In checking whether the opposed signs of 64 can help I found a different opportunity.

At the positive lift $B$ and nonnegative $d$ the triangular area of 64 is at least $(d+B)^2/2-\Delta V/2$ up to the remote initial term. At each point of its triangle, lower all the left competitors by $B$, keeping the two marks. This preserves both winners and leaves a displaced graph with only the two marked uniforms extended past 1 by at most $B$. Contract heights locally to a constant-in-space profile of slope $1/2$ in time, surrounding the pair with a cluster of nearly tight constraints. A short cluster has bounded change-of-variables cost, makes the marked kernel at least $cB^2$ and preserves the order in all choices. At $B=k^{-\epsilon}$ the error for long clusters should survive summing the sources through the polynomial final depth by taking the cluster cutoff large depending on $\epsilon$. Check the area formula and this candidate for a nearly linear lower bound through $d=0$. The [14:52 snapshot](preservation/C1-20261212-1452UTC.tar.gz) verifies 1,713 files through 79.

## 2026-12-12 15:01 UTC · Near-linear lower bound at all slopes

The local contraction works. [80](results/80-contraction/proof.md) and [my check](results/80-contraction/whole-proof-check.md) give $\Delta V(k)\geq c\log^{-8}(2+k)$ and $A_m\geq c\sqrt{w_m}/\log^4(2+m)$ through $d=0$. This improves the 14:55 candidate by using a Lipschitz cutoff in the heights on the whole finite graph, with at most $C R^2$ changed entries and determinant bounded below at $\theta=b_0 R^{-4}$. A union over possible clusters would lose that uniformity. The proof concerns a first difference in the antidiagonal direction. (B4) asks about a sum of differences on the horizontal axis and does not follow. No assumption of strict shape or of positive limiting variance.

Next, use (LC1) in (E9) of 65 with logarithmic losses. This should give a positive proportion of records in every band $[m,4m]$ of exponents, uniformly including zero. Check the use of arbitrary initial durations in 66, the actual band selection in 71, and every subsequent use of nonzero slope in 67–74. A power rate for $\mathcal D_{0k}(1)$ would then exclude a zero limiting variance by (LC1).

## 2026-12-12 15:08 UTC · Uniform theorem through the diagonal

[81](results/81-diagonal/proof.md) and [my end-to-end check](results/81-diagonal/whole-proof-check.md) extend 78 to every fixed interior direction. The weaker scale lower bound of 80 gives the positive fraction of records in every fixed band as in 76, with a logarithmic loss at the later endpoint. Only (Z7),(Z8) and the minimum cost estimate on the bands still pay for that loss. The mass comparison (Z6) follows before assuming a positive limiting rate. Its power then beats the lower bound of 80 at a common large finite length. This gives positivity also at $v=1/2$, with strict concavity and no remaining flat segment. The comparison of 79 now gives (EP11) through zero slope under its stated small-window hypothesis. No claim at the measured Suna spacings, no numerical input. Independent review pending. (B4) at $t_*$ remains open.

Next try to integrate 80–81 economically into 78 without importing the entire record proof. A possible simplification is to run the integrated argument under an arbitrary lower bound on $A_m/\sqrt{w_m}$ on a backward interval after normalizing by its late value. Check which early-scale estimates need to be relative, and whether a finite-scale continuation by a contradiction at a running minimum of a normalized variance can avoid a second proof layer. In parallel in the research plan, use the full-direction uniform estimates to return to (B4).

## 2026-12-12 15:20 UTC · Full-vector prediction, a proposed smoothing argument

The linear projection bound of 75 does not bound (J1) for arbitrary tests. A synchronous coupling from two independent remote layers as in the moments report only gives a small disagreement probability for a much shorter output interval. For comparable lengths, first try to convert the power rate in the displaced measure of 78 into a power coupling in uniform norm with Brownian motion. Then use a fresh strip to absorb a small perturbation in uniform norm even for the exact unscaled vector of all observed increments.

I am testing a way around the moving constraints of the projective report, [45–47](notes/projective/hidden.md) and [49](notes/projective/logarithm.md). Within a strip use a short list of output anchors. Choose a random short interior band on which none of their winning trajectories meet for the first time, except on a small error. For one consecutive group with common trajectory, freeze the other winners. For a common site $c$ before the hidden slab require candidate paths through $c$ to be ordinary optimal on an entire interval around $c$ determined independently of the hidden slab. The other competitors have moving upper bounds as a function of this score. Round those bounds up to a bin edge. Except on near ties, any enlarged event with a candidate near the true value forces that candidate to hit the true path before and after $c$. Ordinary optimality forces the same $c$ by uniqueness. Thus the loss for a merger in the band will not be multiplied by the size of the list of $c$ sites. Near ties of paths disjoint for a subslab are tested using Lemma 45 after freezing the true winner. A fixed-bin conditional CDF would have a bounded-variation density at the cost scale by log concavity. This is a candidate, with the choice of events, the power cost and the eventual consequence for predictions to be checked.

## 2026-12-12 15:26 UTC · Strong approximation

[82](results/82-approximation/proof.md) and [my whole-proof check](results/82-approximation/whole-proof-check.md) give a simultaneous Brownian coupling with power saving in the uniform norm on both axes and the antidiagonal, in expectation and almost surely. I used the level-zero comparison in 73,78,81 before applying the scalar test, charged the displacement one station at a time and separated the smallest smoothed block from all larger blocks. This avoids taking a dimension-dependent characteristic function inversion. It does not estimate predictions given exact increments. To get exact observations I will check the fixed-bin argument above on layer strips. The 15:08 [archive](preservation/C1-20261212-1508UTC.tar.gz) verifies 1,726 files through 81.

## 2026-12-12 15:33 UTC · Exact output smoothing

[83](results/83-smoothing/proof.md) and [my check](results/83-smoothing/whole-proof-check.md) give (TS1) at every fixed slope. In particular for deterministic centered inputs of size $R A$ differing by $A R^{-P}$ in supremum over a window of radius $R W$, the total variation of the exact output laws at all sites of a late window is $O(1/R)$, including the late weights. The moving bound in the direct density attempt gives only a density supremum. I used a fixed bin, an ordinary optimum from the cut $t_1$ to each member of a group, and tests for disjoint near paths. The common station in the enlarged events is unique even in the presence of a change of the partition, so the random band error is paid without the later list size. This resolves the obstruction at 15:20.

Next combine independent Brownian increments in (SA1) and (TS1) with disjoint windows of fresh weights at a width just smaller than the separating distance, then extend to a half-line by a check of the entropy bounds in the projective report.

## 2026-12-12 15:40 UTC · Prediction from exact observations

[84](results/84-prediction/proof.md) and [my check](results/84-prediction/whole-proof-check.md) give (PR4) for all the exact differences in two separated windows. (PR1) compares a finite block and a whole ray at a polynomial gap power below one. (PR2)–(PR3) give the maximal nonlinear predictor bound with a power improvement on $\sqrt n$ and the summable projective series. I used the actual uniform maximal, ray and count estimates to verify the entropy construction of the projective reports on horizontal, vertical and antidiagonal lines, in either order. This uses the positive Brownian approximation and gives no independent proof of positivity. The exponent below $1/3$ in (J1) is still stronger. The 15:34 [archive](preservation/C1-20261212-1534UTC.tar.gz) verifies 1,737 files through 83.

Trying to replace both intervals by infinite rays in (PR1) immediately loses control of the term $(n+g)\log^P(r)/r$ as the finite block grows beyond every available gap power. Ordinary pairwise comparisons over dyadic intervals do not control dependencies created by the adjacent intervals on the observed side. I will seek a comparison that controls conditioning by the exterior, and return to the exponent in (B4) at the original direction.

## 2026-12-12 15:45 UTC · Why a direct iteration of (PR1) loses the joint law

I tested extending (PR1) to two infinite rays by enlarging the gap at an earlier layer and smoothing at the next scale. For this one needs to couple the profile in a central interval closely in uniform norm *given both exterior rays*. A buffer of width $n^{1-\delta}$ could be discarded from the end of the interval at a height error $o(\sqrt n)$, but (PR1) gives the coupling condition only against one exterior ray at a time. The two marginal comparisons leave open dependence visible only when both exteriors are known. For example the sum modulo two of two independent fair bits is independent of either and measurable given both. The same issue arises when conditioning the next interval of one ray on the intervals already revealed. The entropy bound for a single added block has an error of order one or worse at the comparable sizes needed to extend by doubling. No conclusion for the infinite-ray pair. Return to (B4) and the path statistic controlling the sign in (R20).

## 2026-12-12 15:51 UTC · Deterministic terminal comparison and characteristic current

Directly using (R20) and the displacement bound (Z6) only gives a tiny power. For the (DC25) moment splitting each one-sided predictor given the common geodesic could be as large as the full scale under the existing path tube estimates. The fresh-row filtration allows the second cancellation in [the diffusivity report](notes/diffusivity/double.md). I aim to make it pointwise.

Proposed new bound in layer coordinates. For arbitrary deterministic earlier rewards bounded by $R A$ on a window of radius $R W$, the probability that two outputs $r$ stations apart have disjoint winners on the early half is at most $C R^P r/W$ plus stretched exponential error. Freeze the winner for the right output in the early half. The left value under avoidance has density at most $C R^P/A$ by Section 1 of 83. The difference of the two values is bracketed by the kernel differences to the two outputs from the extreme possible stations at the midpoint cut. Those differences depend only on the late half. Their expected gap is at most $C R^P A r/W$ by crossing and convexity of the expected score. Integrate over constant relative shifts of two inputs to turn this into a predictor bound, then use the doubled characteristic times as in (DCu3). Combine with (PR4) to bound the correlation of two characteristic legs at distance $D$ and durations $O(D)$ by $O(D^{-\eta})$. Check whether this closes the corner comparison with one less sign problem.

## 2026-12-12 15:56 UTC · A summable first moment for the characteristic current

[85](results/85-current/proof.md) and [my check](results/85-current/whole-proof-check.md) give (CY6) for deterministic input. The integrated threshold argument and a time doubling yield the pointwise (CY3). Combining with (PR4) at $t_*$ gives (CY4), with decay $O(D^{-2-\theta})$ for the current $Y$ against itself and $O(D^{-3/2-\theta})$ in a mixed term with the transverse unit increment. This proves bounded absolute adjacent covariance on the sequence of characteristic currents. For the horizontal increments, the predictor includes the transverse term and this still gives (P1) only. 

Next take $F(x,t)=\operatorname{Var}(Z(j,t)-Z(0,0))$ at $x=j-vt$, interpolated in $x$. For $x$ of order $D$ and $|t|\le C D$ compare to $F(x,0)+t B(x)$ with $B(x)=F(x,1)-F(x,0)$. The error should be $O(D^{-\theta})$ after accounting for rounding by the second spatial difference (CY4). The time slope should be $O(D^{-1/2-\theta})$ from the mixed term and a zero limit by the shape of the limiting variance. This would isolate the error in transporting a corner to a horizontal line at the accuracy of (B4).

## 2026-12-12 15:59 UTC · Corner correction

[86](results/86-corner/proof.md) and [my check](results/86-corner/whole-proof-check.md) give (CV1) with absolute error $O(|x|^{-\theta})$ and an explicit leading term for the comparison of the full horizontal covariance with the corner at every pair of lengths. The bound on the correction improves from the width bound in 28 to (CV4), which is within the required exponent when $n\le m^{3/4}$. In (CV10) the sign of the mixed covariance and, for comparable lengths, that of its correction are still required. The two characteristic currents have a summable first covariance moment, but the mixed transverse term of (CV8) could still be of size $|j|^{-3/2-\theta}$ and its contribution in (CV10) of size $m^{1/2-\theta}$. Try to identify a parity or a second cancellation for this mixed term.

## 2026-12-12 16:05 UTC · The covariance estimates leave the spatial sign free

Testing a second cancellation in (CV8) against fields with stationary increments shows that even an arbitrarily small mixed term need not settle (B4). Take $Z(j,t)=G(j-vt)+G_{1/4}(j-vt)$ with independent two-sided Brownian and fractional Brownian motions normalized to have variance one at unit distance. This test field has variance function $|x|+|x|^{1/2}$ in the transverse coordinate. At large separation $D$, (CV5) gives $O(D^{-3/2})$ for two transverse edges, $O(D^{-5/2})$ for one transverse edge and one averaged characteristic displacement, and $O(D^{-7/2})$ for two averaged displacements. Each averaged difference annihilates affine functions and has range one in the argument, so these follow from second through fourth derivatives regardless of the times. Thus (CY4) and (CV1)–(CV2) hold, even with $B_1=O(D^{-3/2})$. The equal-length horizontal covariance is $(\sqrt2-2)\sqrt{(1-v)m}/2$. This is only a test of the deductions from those second moment estimates. The field does not satisfy the last-passage recursion. Return to the signs using that recursion.

In the parallel task of integrating the uniform result through $d=0$, look for a bounded-cost replacement of the lifted triangle in 80. The long active constraint cluster bound there is absolute for each source, hence loses a logarithm in summation.

## 2026-12-12 16:08 UTC · Prediction for a finite-size test of (B4)

In [the earlier horizontal cylinder experiment](notes/sign/read_split.py) at mean $1.35$ the equal-length adjacent covariance is negative up to width eight within the reported errors. The errors grow rapidly. The Suna endpoint covariances include a macroscopic curvature contribution. To isolate the stationary question numerically try uniform updates on a spatially periodic antidiagonal with prescribed mean $d$, using $0,.4,.8,.9$ as test values. For the variance $V(n)$ compute $C(n)=V(2n)/2-V(n)$, and $A(n)=C(n)-C(2n)/4$ which cancels a term proportional to $n^2$ from conservation of the sum. Look at $A(2n)-A(n)$ to distinguish a plateau from growth. Prediction before trying this test, $A$ is negative at the shortest lengths and at $.8,.9$ it flattens by width $16$, within the available errors. Estimate the maximizer of $b(d)+d/2-d^2/4$ as a check on which slopes are pertinent. A finite cylinder has its own bias and these predictions concern only empirical diagnostics.

## 2026-12-12 16:11 UTC · First finite ring result

At slopes $d=.8,.9$ the adjusted antidiagonal covariances at widths 8 and 16 agree within two standard errors across 64 independent seeds on length 2048. They are near $-.10$. The large-width error is substantial, and the data at larger width could be affected by the initial condition. At the diagonal the changes in this statistic on doubling from $4$ through $32$ are about $-.034$, consistent with logarithmic growth. These observations in [checks/static-cov](checks/static-cov) are numerical only.

Prediction for a follow-up. By estimating the velocity $b(d)$ and $b(d)+d/2-d^2/4$ at neighboring points I expect its maximum over the grid $0,.05,\ldots,1$ to occur at $.85$ or $.9$. Test these with paired seeds. For width 2048 and warm start at $.875$ with initial variance near the stationary variance rate, I expect the same qualitative behavior of the adjusted covariance. I will use exact arithmetic checks of the ring statistic on small samples to verify the code.

## 2026-12-12 16:17 UTC · Tests and three possible shortcuts through zero slope

[Periodic test](checks/static-cov/analysis.md) complete including [code and seeds](checks/static-cov/run.sh), [direct rational check](checks/static-cov/verify.py) and joint batch errors. The auxiliary objective was highest at $.85$ on the coarse grid. At $.875$ in the longer run $A(8)$ and $A(16)$ were each within .001 of $-.10$. This is evidence only. These finite antidiagonal tests do not check (B4).

Applying the ordered spatial translation to two consecutive layers on the oblique cut $t=x+2y$ gives mean $a-2b$ on a whole stationary spatial step. One might hope for the sign of 63 at the diagonal. In the state with retained layers $h_i=H_i(t-1),g_i=H_i(t)$ the new coordinate is $W_i+\max(g_i,h_{i-1})$. While moving $g_i$ to $g_{i+1}$ on the input, the new coordinate moves simultaneously with the retained $g_i$ whenever the moving value exceeds $h_i$. Replacing these by consecutive edges charges positive area in the variance integral, the opposite sign from the repeated endpoint contribution in 63. So this alone supplies no lower bound.

Using local contraction at fixed radius to eliminate the logarithm of 80 leaves the chance of a long path of near constraints under the displaced pair of winners. A common increase of both marked heights can pay for perturbing the past, but their relative difference must also stay in the random interval in which the future paths separate. The total expected number of near splits at enlarged boosts over all possible ages and positions has no uniform bound from (LC3).

One might choose record scales directly from $c\sqrt{w_m}/\log^P m\le A_m\le C\sqrt{w_m}$. This fails to ensure sublinear growth relative to width over the entire preceding range with fixed constants. In dyadic width, an abstract sequence with alternating slopes 0 and 1 for the logarithm of the cost over intervals of length of order $\log j$ can stay between these envelopes at width $2^j$. It has few scales from which both a fixed upper power below one and a positive lower power hold backward. Consider the cost comparison of 19 and a shorter route to its use in the record proof, while pursuing (B4).

## 2026-12-12 16:31 UTC · Comparing lifts and a return to exact exterior data

For the lifted translation choose $q>p$ in (LC4), set $s=B-\alpha$, $h=\alpha-\beta$. The relative height difference of the marked pair is $h+u-v$. The earlier and later competitors restrict $u\ge L+s$ and $v\ge R-\beta$ for cutoffs $L,R$ independent of $B$. Integrating over the lift with an exponential weight separates the three variables $s,h,\beta$. For $R\ge1$ the triangle still has a contribution while the repeated term $D_B$ has none. Conversely when the difference needed by the future is just above $1-R$ with $0<R<1$, an interval of width $O(B)$ near $u=1$ contributes to $D_B$ with one small kernel factor, compared with two small integrations in the triangle. Thus the total triangle at a larger lift cannot just be bounded by $O(B^2+\Delta V)$ by the lifted identity. I have no uniform summation of these marked masses in the proof before 81.

For (PR1) I tried peeling the outermost finite block instead of conditioning from the small gap outwards. Adding one right block $B$ beyond the intervening observations $M$ on the right costs an error governed by its dependence on the entire left $L$ *given* $M$. Marginal near-independence of $B$ and $L$ from (PR1) and independence of the two distant ends in the finite-strip approximation do not imply this conditional estimate. Local differences of independent fair bits can transmit parity if all the intervening differences are observed. Erasing an interval of the upper input with a short strip (TS1) only costs a small error when its length is smaller than the strip width, and does not erase the intervening *output* observations.

There is a useful regime where the joint conditioning problem disappears. For a finite block at distance $g$ from both exteriors, evolve from a common cut of width just below $g$. Recent weights used by the block and by *both* exteriors can be disjoint. The block dependence on earlier weights is controlled by 85 for a mean, or by coupling two copies with common fresh weights and 83 for exact observations when the block is shorter by a power than $g$. I will establish these statements with the dependence on the two lengths explicit.

## 2026-12-12 16:40 UTC · Two exterior regions

[87](results/87-exterior/proof.md) proved with [whole check](results/87-exterior/whole-proof-check.md). With a difference between exterior endpoints the central sum at comparable gap has normalized dependence bounded away from zero, by the strictly positive variance first differences. This precludes extending the strong linked version of (EX1) to comparable scales with vanishing error. Observing exterior increments separately still leaves the parity obstruction of 16:31 in an attempted proof.

The term $M^3/L$ in (TS9) prevents a sharp use of (EX4). Try selecting a band where the partitions at two separated cuts coincide, recording the stations at both cuts. Earlier stations are then available to compute common shifts under an input change. For translation of the group law try bounding only upward variation of a density by log concavity of the cumulative distribution inside each bin. At the jumps between bins, randomize the origin and charge the positive jumps to the near-competitor event of (TS4).

## 2026-12-12 16:46 UTC · A linear input error for the whole strip

[88](results/88-variation/proof.md) and [own check](results/88-variation/whole-proof-check.md). Randomizing the origin of the score bins turned out unnecessary. At distance $s$, the positive variation of the density of the equality part $Q=Z$ is bounded by comparing the two ends against the distribution restricted by a common threshold on $Q$. The missing mass is a strict near tie. The latest band with no partition change between two cuts supports the translation estimate and the earlier station gives the height shift. Theorem 1 gives (VT1) and with 87 gives the sharp power for linked data, (VT9). This obviates use of the nonlinear power in (TS1) in that application. It does not improve (B4) by simply changing that exponent in the earlier argument, since the stationary input coupling itself has an unspecified power saving.

## 2026-12-12 17:05 UTC · Excess variance and the imbalance of two lengths

[89](results/89-split/proof.md) and [whole check](results/89-split/whole-proof-check.md) give $D(d)-d^2\ge c$ uniformly on compact sets, by keeping $d^2$ on both sides in the lift. The measures of paired interval lengths give opposite signs in (SP2) and (SP4). In (SP3) both competing antidiagonal counts are of order $1/k$. [Scalar test](results/89-split/scalar-test.md) simultaneously satisfies the two abstract positive interval formulas with a Brownian limit and violates the desired covariance power. It is a Gaussian variogram test only. A sign proof must use more of the actual marked law.

I tried avoiding the angle estimates of 65 by selecting records relative to height alone. They imply width records, but do not give the power lower width comparison (E8) at all larger times needed for (E18). A long gap in such records also no longer pays the small multiple of the gap in (G5) of 66. Iterating the low slab event starting at a single record would require a doubling factor for cost uniform as the record exponent decreases, which the single-event bound does not give.

Next compare the horizontal insertion to a half-layer update. In coordinates $H(i,h)=B((-i,-h),0)$ at a marked pair $r,r+1$ on row $t$, the layer through $(r,t)$ sees $H(i+1,r+t-i)$ on the left through $r$ and $H(i,r+t-i)$ to its right. At $r$ this uses the first marked uniform. The second at $(r+1,t)$ automatically uses the left parent because the inserted height is above the other candidate. Check this in the full integral and compare to the antidiagonal displaced pair with the same later kernels.

## 2026-12-12 17:10 UTC · Transfer check

The preceding interrupted turn verified the transferred files. Both 60 and 78 zip SHA-256 values match their local records, and the 16:46 archive digest verifies. Author papers, checks and the log through 89 are present. I made the figure inspection helper resolve the workspace at runtime. The primary goal and the single-prover rule in the brief carry over. There are no frozen Lean declarations for this proof. I am checking the arguments from the actual mathematical sources.

## 2026-12-12 17:17 UTC · A common meeting law and strict variance deficits

[90](results/90-insertion/proof.md) and [my whole-proof check](results/90-insertion/whole-proof-check.md) give (IN1)–(IN4). The latest-point translation proposed at 17:05 can be checked on the row itself. Shift the previous row to the right one column, then supply the ordinary weights through the split with the corresponding shift. The changed heights agree with the ordinary ones through the parent and can only decrease to its right. The split paths both survive. The kernel is evaluated at two weights at the first ordinary meeting. To control their bias I proved total variation convergence of the environment at the meeting on growing windows, using the ordinary overlap on the principal band with a bounded observable in the hidden box. The variance increments on both axes are strictly below the squares of their means, by a uniform constant on compacts. Both horizontal counts are of order $1/k$. Their imbalance in (SP5) is still unresolved.

The [17:10 archive](preservation/C1-20261212-1710UTC.tar.gz) verifies 1,796 files before 90.

## 2026-12-12 17:24 UTC · Prelimit shortcuts tested after 90

I tried changing just the marked paths to legalize the boosted weights of (LC4). Absorbing the excess into a later slack weight leaves a segment of the winner lower. A third start can join on that segment with an arbitrarily small loss and win after the lowering. Raising the common parent can also help paths that never touch either marked site. Contraction in 80 protects *all* comparisons, at a cost depending on the connected region near tight constraints. A fixed cutoff there gives an additive error per insertion, with too many possible insertions to sum it before proving a bound on the unweighted insertion mass.

I also tried replacing record estimates by a selection of simultaneous forward and backward height records. A large number of records does not give the relative growth needed from each member toward the earlier and later heights, nor a bound for the width at an intervening nonrecord compared to the height at its ends. In particular the guards in (E15) and the small multiple needed in (E4) of 65 use more than this selection. Retain the comparison of 81 unless a separate way to get a fixed lower bound appears. Next test bounded local observables of the displaced insertion, with particular care about which paths are pinned in the paired test.

## 2026-12-12 17:34 UTC · Extending the support and the first unresolved part of a stronger local claim

For total variation of all local heights it suffices to force paths through the first rectangle on the way to their *first* entry in $H^+$. Section 21 of 78 gives a connection from the first two rewards to any such first entry avoiding $H^-$. The upper bound on the piece reaching first entry needs no hidden gain. This supplies the comparison even for a malicious common draw. Removing $K$ costs a power of a logarithm at each age by (LC5) with zero boosts, hence a power decay for the tail by §6.

I also considered uniqueness of the two outgoing infinite branches. Bounding an additive rectangle for a small input against an entire long interval by (12.3) does not give a small error because it uses the maximum side length. Forcing every *bounded* output through two stations works by using the first suffix reward followed by the first connection. A high probability broad lower test on that connection is affordable before its prescription. Taking an arbitrarily large position bound to ensure a third path visits this interval on most levels has the wrong order of constants. The probability of the forcing event itself then varies with the bound. Need a barrier depending on the old exterior so that no path from the inner region to the far characteristic cone can leave laterally at this cut, uniformly for the new draws. Candidate for a separate result after 91 is an old geodesic starting at time $-T$ at a large transverse shift $Lw_T$ and ending outside the tested direction cone. Use §17 slope propagation only on later annuli. To bound the unknown excursion $Bw_T$ through the first times, compare at the first later scale of width $B w_T$. The linear score loss $-cB A_T$ beats the sum of later upper scores and the cost of a competitor there if these are $O(B^{1/2+\epsilon}A_T)$. The crossing and regularity tests above the initial band can be counted at each shifted center because they use strips at distance comparable to their scale. The power cost in the last link can absorb a small power of $B$ in the annular oscillations. This is still a proposal. Write and check the local law first.

## 2026-12-12 17:41 UTC · Conditional measure coupling and the two views

[91](results/91-view/proof.md) and [my check](results/91-view/whole-proof-check.md) are complete at author level. The first entry forces all incoming paths through the common additive rectangle. The age cost of removing $K$ is logarithmic from 80 at zero boosts, absorbed by the power from 78 §6. Conditional measures of the *whole* local output agree on the shared positive part at a pair of good refinements. Coupling to that common part and stopping with the fine-band retained martingale gives (VW3), including the joint report, and coalescence by considering the failure-marked law. All backward paths coalesce in both laws. Two disjoint forward arms after the split have the same prescribed direction, making each infinite weight law singular with respect to product uniforms despite local absolute continuity.

For a possible proof of just two infinite branches, the barrier plan in the 17:34 entry now has a concrete choice of shifted starting points. Use an ordinary geodesic starting at the actual old center time minus $T$ and station shifted by $\pm L W$ from its characteristic. Its endpoint at $n$ is near the line with an outward displacement $n^{1-2\gamma}$, enclosing all positions of interest for paths of duration $n$ from the small local window. Near and far costs and crossing tests may be taken relative to this same spatial shift. For each later annulus $p$ and reference scale $r$ these independent tests use time strips centered on the actual old vertex time, so the cost of allowing all shifts with $r\le p$ can be paid by thresholds increasing with $p-r$ and exponential Markov as in 78 §19. No union over possible $L$ is needed. If displacement in units of $W$ is $B$ up to time $2T$, control the later oscillations by 78 §17 with the initial contribution $\log(1+B)$ in the bound for $b_p$. Pay the first loss by a competitor from the same start to the path at the first scale $w_H\ge B W$. Details still to check. A proper outer barrier could be used before coupling refinements of any later history, since a crossing and return outside the box sees identical weights. Keep separate from the two proved scope statements in 91.

## 2026-12-12 17:48 UTC · Tests for a shorter matching proof

I tried selecting two-sided times of rapid growth of $A_m$ and the width, using a minimal interval cover of all intervals with slow growth. This does give many good times for a monotone envelope of *one* scale. It supplies no uniform estimate on the masses of small intervals about nearby slope labels needed for changing the comparison direction in successive annuli. In (E18) the bound from below at neighboring labels uses (E8) at every record, including ones away from the original label. Selecting rapid growth at the original label alone does not replace this.

A different test for a possible plateau $A_N\le C A_h$ with $N/h$ large is a Bessel sum on successive time annuli of the stationary maximizing path, using the high-score event in 26 on slabs of height $h$. At record $h$ this suggests a gain of order $A_h^2\log(N/h)$ since the range of the random station at distance $j h$ is $O(jw_h)$. The uniform lower probability of the high-score event, however, uses a fixed record condition. One cannot iterate this to get a power law at *all* heights by taking a small exponent after choosing that probability. The latter itself depends on the exponent. A proposed disjoint-tube test on many spatial translates would give growth if some normalized maximum on a width block had a nonconstant limit. At an arbitrary nonrecord height there is no such lower fluctuation estimate in hand. The cost includes a mean shortfall, and the quantile inequality alone would allow a constant negative limit.

I will integrate the all-direction proof with its actual record estimates. Preserve 78, and check whether portions of the record proofs can be shortened without changing their scope.

## 2026-12-12 17:58 UTC · Standalone integration in progress

Created [92](results/92-full/STATUS.md) separately beside the frozen packages. Reworked §§1,4,6 and wrote §§7–8. The lower estimate retains both $d^2$ and a positive excess through the diagonal. The two power comparisons of costs include the asymmetric contact case with a one-sided limiting cone, the added crossing tests, and the deterministic terminal case. These are staged sections pending full review. Next integrate the upper bound for the stationary profile at scale $A$, where the positive maximum alone suffices for the exit estimate, then the record estimates. No change to the earlier proof status.

## 2026-12-12 18:07 UTC · Uniform paper is the priority

Ahmed's 18:04 instruction makes finishing [92](results/92-full/STATUS.md) and a fresh whole-proof check the current priority. Mark the current goal complete when finished and verified. The next goal is the general class in that message. Defer the optional branch count and sharper covariance exponents.

The paper compiles through §10. The height tuning around (10.7) uses the earlier record in width, so it needs no lower power in height beforehand. The quantile argument at (10.16) allows atoms in the weak limit by choosing a continuity point strictly below the upper endpoint. The gain uses a single event per tube for *all* relevant pairs, including the random pair from the old path. Summation of conditional covariance has upper bound (9.15) and lower bound (10.18), hence (10.6). These and the new drawings are staged for the full check.

## 2026-12-12 18:15 UTC · Through the meeting construction in the standalone proof

[92](results/92-full/STATUS.md) staged through §20, with the proof through the conditional reduction in §13 and control of score and path estimates at records only. See (11.13) for the loss at the most recent weak record, (11.14) for density of record levels, (11.15) for the two relative powers into each record and (11.16) for the absolute sublinear width. The stationary test for (14.6) uses (9.4) and the inserted ordinary endpoint comparison on the antidiagonal at the changed label. It does not assume the strengthened lower bound (13.3). The bounds on shifted labels in (12.1)–(12.2) allow the tilted crossings of all endpoint windows.

Simplification for (16.8) since 81. At a record, suppose the expected one-sided horizontal maximum in a width interval is little-oh of the cost. Compare free to stationary as in (5.4) and use just (9.4) and this one-sided expected maximum to show the stationary minus free positive part is small in first norm. The mean of this difference is nonnegative. Hence the full difference is small. Two starts $L W$ apart would have asymptotically identical free maxima in cost units, and disjoint occurrence forces a deterministic zero limit contradicted by (10.5). Use the resulting lower bound at the earlier width maximizing $\Lambda(r)/r^{\alpha/2}$. Then test *all* shifts through $r$ in the stationary maximum, using conditional Jensen on that maximum. The errors of projection to the antidiagonal are $o(A)$ in expected supremum over $k\le W$ by (11.16),(9.4),(7.2). This avoids assuming a first-norm lower bound for a single shift without a logarithm.

For (18.1) the number of dyadic steps testing a deterministic path is fixed on a further subsequence at each prescribed $L$. Use a record for their duration, within fixed comparison factors independent of $L$. Similarly choose the short reward length, number of connections and final rectangles at records. At fixed choice parameters there are uniformly bounded ranges for the connection counts. Continue into the path tests around a selected vertex with the variable-scale estimate (11.13).

## 2026-12-12 18:21 UTC · 92 first complete draft

Sections 21–30 now in the staged integrated article. In §21 the path estimate uses the cost scale at arbitrary cut times, the tube estimate, and the one-layer estimate in §9. The fixed number of levels at each band is replaced by a positive density of thinned record levels. Their consecutive width ratios need not be bounded above. Thus in §§24–25 cap the radii after fixing the earlier index distance and charge a small deterministic fraction by telescoping the logarithms of width ratios. At surviving levels use the strict power in (8.1). For final rectangles and the number of connections choose records by (11.14) with the constants uniform over a finite range. The compiled draft has 95 pages and no warnings. The first integrated source and draft are saved in checks/build92/first before the fresh end-to-end check.

## 2026-12-12 18:29 UTC · §§21–30 checked as implications in 92

Traced the shift of terminal reports under deterministic translation, the exact equality of hidden integrals after passing to the real threshold, the costs of truncating levels and the independent exponents in the stopped martingale. The product conditioning in §25 uses the upper tube estimate before imposing the reported event. The finer actual success and its weighted sum must use the whole hidden law. An overlap argument that merely forced the controlled routes with high probability conditional on an arbitrary hidden restriction would not identify the full ratios. The retained density martingale in §30 uses the full ratio for comparison only after a separate error bound. Checked §21 directly using the one-layer estimate for the terminal comparison at arbitrary heights. No unsupported use in §§21–30 found relative to §§1–20. Audit records in results/92-full/audit/.

## 2026-12-12 18:36 UTC · scope of the half-interval inequality in 92

An interpretation of (15.3) for all $T,R$ would be false. With one counted layer, holding one half may reveal the entire score. For one feasible pair, an event testing membership in a tiny interior interval of length $e$ could itself be $G$. The left side has order $e$, the proposed right side order $e^{3/2}$. The intended fixed-$R,D$, sufficiently large $T$ regime of (15.2) is repeated explicitly for (15.3) in the integration. All uses concern records tending to infinity after the displacement bound has been fixed. The global polynomial upper density bound (15.1) uses the one-layer argument for small scales and is unaffected.

## 2026-12-12 18:39 UTC · 92 checked down to §13 against the earlier inputs

Checked the disjoint count and new strict expected deficit in §16, the independence, countable-time compactness, real meeting swap and disjoint path arguments in §§17–18, and the adaptive prescription and shared prefix route inputs §§19–20. Checked §§14–15 and the process implication §13 from the integrated sources. Clarified the compact label correspondence in §13, cited (13.3) as a consequence only, cited (14.4),(14.7) in their uses, clarified conditional data and the large-scale scope in §15. Recompiled and viewed changed pages. Ten files now in results/92-full/audit/ covering §§13–30. No gaps identified there under the stated earlier results. Continue §§1–12 and the full proof check.

## 2026-12-12 18:49 UTC · Integrated check through identification
Rechecked [§§1–2](results/92-full/audit/01-02-field.md), [§3](results/92-full/audit/03-slabs.md) and [§§4–5](results/92-full/audit/04-05-tube.md) from the integrated 92 sources. The two original external locators are consistent with the shape and existence context. (4.9) now quantifies the enlarged budget, (5.7) is stated before the contradiction that uses it, and the measurability argument treats the entire contact interval at one fixed label. No new gap found here. Compiled and inspected pages 14–20. §§6–12 and the synthesis of all steps remain under check.

## 2026-12-12 18:55 UTC · Translation and cost checks
The integrated [§6](results/92-full/audit/06-translation.md), [§7](results/92-full/audit/07-lift.md), [§8](results/92-full/audit/08-cost.md) and [§9](results/92-full/audit/09-profile.md) passed my fresh local check. The mass lower bound from the lift has power eight on the logarithm and gives exponent twelve for the first norm. The two cost exponents do not assume a positive limiting mass. In (9.3) the maximum uses one sign. Conditional positive covariance in (9.15) is for slab residuals, not the (B4) estimate. Remaining integrated checks are §§10–12, the composition and presentation.

## 2026-12-12 19:02 UTC · Record arguments of 92

I rechecked [§10](results/92-full/audit/10-records.md) and [§§11–12](results/92-full/audit/11-12-selection.md). Quantifier clarification in Proposition 10.1. For a fixed height the vertical path gives $U_0^H\ge -q(p)H$, so the loss test (10.5) cannot hold at that height for all arbitrarily large $F$. Choose $H\ge H_1(R,F)$, as in the proof. The sublevel conclusions also take the large-height threshold after the fixed $D$. Every later use is in this order. Compiled and inspected the revised pages. The earlier provisional locators from 18:15 are superseded by the actual integrated equation numbers. The gap, density, relative bounds, absolute sublinear bound and earlier wide scale are (11.3), (11.4), (11.5), (11.6) and (11.14), respectively. All 30 sections now have local check records in the integration, 19 files in total. Preliminary source check 321 labels, 1069 uses and no missing references. Next check the composition from end to end, with particular attention to the later sections using the new earlier estimates, and finish the article and package.

## 2026-12-12 19:12 UTC · Complete chain in the uniform paper

I challenged the combined §§14–30 against §§1–12 and the process criterion, including the use of arbitrary heights in the arm test, the uniform windows needed for old and new kernels, the sublinear price of (8.1), the treatment of singular mass and the exponent of the last martingale. I found no outstanding hypothesis of (13.1). The strict lower bound before (13.1) loses logarithms throughout. No step proving the comparison uses its own positive limit. The integrated proof reaches all of Theorem 1.1 in my check. Fresh independent review is pending.

I added the section guide to the outline and a figure for the projections in (13.4), distinguished the weight hypotheses in the two citations, and rebalanced the introduction. The statement, sources and guide, and first shape proof now occupy pages 1, 2 and 3 respectively. The next work is a consolidated written check, additional stress tests of the highest risk interfaces, and verification of the complete source package.

## 2026-12-12 19:18 UTC · Author proof and whole-proof check for 92

The [standalone paper](results/92-full/complete.pdf), [whole-proof record](results/92-full/whole-proof-check.md), 19 [supporting checks](results/92-full/audit/), [corrections](results/92-full/corrections-2026-12-12.txt) and [rebuild](results/92-full/rebuild.py) are written. I challenged the conditioning proof against the full densities, the exponent choices, passage through the diagonal before positivity, scale and direction comparisons, and the signed formulas anew. I found no unsupported step for Theorem 1.1 at the stated quantifiers. Fresh independent review remains pending. Two independent clean builds in checks/build92/{canonical,replica} produced identical PDF SHA-256 5024b469c7670ac1d978865086d3a2b2a1f5d051c82fb98d50172305da4370bf in three passes. The final text and aux file agree with the staged PDF. [Verification](checks/verify92.py) checks all 322 unique labels, 1,105 TeX references counting page links, 1,111 internal PDF link annotations, 31 bookmarks, 14 figures and 66 local Markdown links in the standalone directory. All links resolve and the bibliography uses the two checked locators. Next inspect all 95 final rendered pages, verify the package and preserve.

## 2026-12-12 19:22 UTC · Final standalone uniform paper and author check

All 95 rendered pages inspected, including the 14 figures. The [distribution archive](results/92-full-20261212-1922UTC.zip) has 57 entries including the [manifest](results/92-full/SHA256SUMS). ZIP SHA-256 c7404f61baf723af084442712497bb99f623a5c5c1b428fc30d4a191d1ef134f. [Packaging and verification](checks/package92.py) compared every member, extracted into a new directory, validated the PDF and internal links there, rebuilt with the packaged script, checked equality of PDF bytes and verified the input manifest again. Three passes, no diagnostics. The [paper](results/92-full/complete.pdf) and [my whole-proof check](results/92-full/whole-proof-check.md) satisfy the current goal. Independent review pending. The general case named by Ahmed is open and distinct from this verdict.

## 2026-12-12 19:30 UTC · Bounded laws after completion of the uniform paper

Marked the original native goal complete at 19:22 UTC and reported the paper and author check. Snapshot [19:22](preservation/C1-20261212-1922UTC.tar.gz) contains 2,083 verified files. I am treating the general class named by Ahmed separately.

[93](results/93-bounded/proof.md) and [my check](results/93-bounded/whole-proof-check.md) establish (BL1)–(BL2). The shift from $[a,b]$ to $[b-a,2(b-a)]$ gives the row sign even with atoms. A two-point law with upper mass $r\in(0,\min(p_c,1))$ obstructs the direct distribution-function proof in [92, §3](results/92-full/tex/slabs.tex). Even the score at $m=1,y=0$ is a translate of that weight. For its cdf on $[0,1]$ after normalizing the law to $\{0,1\}$, the value at $1/2$ is $1-r<\sqrt{1-r}$, violating log concavity. I used the displacement estimate at two nearby slopes, then two disjoint tests with upper and lower tails both compared to the median. The contraction in (BL8) closes at shrinking slope distances. The spread bound uses the terminal mark and an increase of the current weight. I used the plus vertex in the split graph for the percolation iteration. Starting at a minus vertex instead would leave a factor two for the next successor after a crossing, which $\phi<1$ would not absorb. The shift alone does not cover arbitrary unbounded weights. For a nonnegative weight with polynomial upper tail $\mathbb P(W\ge u)=(1+u)^{-6}$ every finite shift has $B(u)^2<B(2u)$ for large $u$ in the §2 multiplicity.

## 2026-12-12 19:34 UTC · The arbitrary bounded antidiagonal identity

[94](results/94-rectangles/proof.md) and [my check](results/94-rectangles/whole-proof-check.md) give (AR1)–(AR7). Average the two orders of the endpoint weights to integrate over the square with its two diagonal corners at the two weights. Applying integration by parts against an assumed weight density would exclude atoms. The square yields a Lebesgue kernel even in that case, with total mass exactly the variance of one weight. Its two marked derivative classes are well-defined almost everywhere despite path ties. The interval count gives a uniform upper bound for the correction, and (BL2) plus tightness gives a vanishing normalized projection error at each singleton contact. Thus for every bounded law below criticality, tightness and positive limiting inferior variance hold at uncountably many interior directions. The Brownian limit for this full class is open.

## 2026-12-12 19:41 UTC · Failure of a distribution-free support argument

One cannot replace the uniform input in [92, §10](results/92-full/tex/records.tex) by arbitrary independent bounded inputs in a claim about affine maxima with vanishing largest coefficient. Take even $n$ and independent fair Bernoulli $X_i$. Then $n^{-1/2}(\max_{|S|=n/2}\sum_{i\in S}X_i-n/2)=n^{-1/2}\min(\sum X_i-n/2,0)$ tends in law to $\min(N(0,1/4),0)$. It is nonconstant and bounded above, with an atom at the upper endpoint. This obstructs the general shortcut and says nothing against an argument using path structure. I will test a path-specific alternative with a strict loss in an entire slab.

## 2026-12-12 19:47 UTC · Doubling away from zero

[95](results/95-doubling/proof.md) and [my check](results/95-doubling/whole-proof-check.md) prove (D1)–(D3) for bounded laws below criticality, on compact sets of slopes away from zero. The shortcut of directly choosing a tilted slope just beyond an interval of large mass would need a bound on contact variation in an even wider interval. Without such a bound (BL2) can be arbitrarily too large for that choice. Instead, (D7) follows from an expectation at the tilted slope, extension to fixed times in two searches, and disjoint occurrence for transverse crossings. Stationarity controls the starting error for a random launch point only after proving (D13) for the conditional means on an entire interval. A mean-zero assertion at a selected launch point would have been unjustified. The positive coefficient in §1 vanishes at zero slope. Next seek estimates on the ordinary layer kernel and scale regularity that remove the density requirements from the Brownian proof.

## 2026-12-12 19:55 UTC · New active goal, every law and every fixed interior direction

The previous turn made progress through [95](results/95-doubling/proof.md), with a [verified snapshot](preservation/C1-20261212-1947UTC.tar.gz) containing 2,098 files. The new goal is distinct from the completed one-law target. The Bernoulli obstruction above means a density-free proof is needed for the whole class. A possible deterministic upper bound of zero for rescaled ordinary scores is not ruled out by just knowing a negative event on each window. In particular a path at a random starting location of its own choice can avoid a loss event at a prescribed starting location. A finite bound on disjoint paths does not bound the number of possible sites at a cut through paths that may meet earlier and later. I will first prove the usable kernel estimates without a positive-event hypothesis.

## 2026-12-12 19:59 UTC · Geometry from the contact measure

[96](results/96-geometry/proof.md) and [check](results/96-geometry/whole-proof-check.md) give the kernel, confinement, loss and count estimates (G1)–(G11) for bounded laws off zero slope. Disjoint occurrence after successive first score excesses supplies a genuine exponential upper tail using only third moments of the first bound and bounded individual weights. No use of log concavity. Two shifted slopes give a simultaneous endpoint modulus by crossing. (D3) gives the strict expected deficit via conditional comparison of two displaced starts. The proof uses a strict threshold between the count threshold and the full loss to permit atoms.

## 2026-12-12 20:04 UTC · Positive events from the sign of a spatial maximum test

[97](results/97-peaks/proof.md) and [check](results/97-peaks/whole-proof-check.md) prove (P1) and (P5) with independent offsets. The localized sign test requires summing $j$ over both consecutive marked classes. Looking at individual terms loses the sign. I also tested both formulas on [266,200 finite configurations](checks/97-sign.py). The earlier attempt to infer positive scores from finite disjoint path counts alone left open many possible transverse locations for a path. [98](results/98-gains/proof.md) and [check](results/98-gains/whole-proof-check.md) instead use (P1) to cover every competitive input of a spatial maximum by an interval of length $8\eta W\log R$. The loss probability then exceeds the expected cost of expanding the initial interval. This gives arbitrarily high fixed gains, with the bounded and off-zero restrictions still in force.

## 2026-12-12 20:13 UTC · Interval estimates and the unresolved exterior gap

[99](results/99-intervals/proof.md) and [check](results/99-intervals/whole-proof-check.md) give two-sided powers in (S1) with width fixed in scale units before $T\to\infty$. The covariance lower bound uses simultaneous gains, and the lower interval estimate uses a replacement at the same speed and an adjusted longer link. Reconnecting the two old stations in a short interval would require a uniform bound on their displacement in short units, which the diameter bound does not give.

For bounded laws with atoms the ordinary terminal difference and the displaced one need not even have the same support. For a two-point law on $\{0,1\}$ with subcritical upper mass, the directional limits of integer differences are integers. The marked difference on success in (AR2) uses $u-v$ plus an integer and has no atoms. The bin argument of [92, §22](results/92-full/tex/reports.tex) cannot be read literally. Removing the terminal bin would require a comparison when the gap between the two continuation differences is small. A single near equality of two disjoint competing paths to one output can in principle persist across many intermediate cuts. Multiplying the small probabilities in (S1) at those cuts without further conditioning would be unjustified. I will first prove the usable separation properties.

## 2026-12-12 20:16 UTC · Separation for bounded laws off the horizontal slope

[100](results/100-separation/proof.md) and [check](results/100-separation/whole-proof-check.md) prove (Q1) and the finite tube list. The grid in (Q5) has two free variables, so with the exponent $\alpha$ from 99 and spatial Hölder exponent $\theta$ take the number of intervals $p$ with $p\alpha\theta>2$. Tube equalities use existence of an enclosed optimizer after exchange, which suffices even when paths tie. The next obstacle is a comparison through a narrow gap in the continuation differences in the terminal experiment.

## 2026-12-12 20:25 UTC · A separated pair of lists at a time cut

[101](results/101-cut/proof.md) and [check](results/101-cut/whole-proof-check.md) give (C1)–(C5) for the displaced and ordinary maxima. Summing the signed integral over stations strictly between the lists gives a full copy of their contribution for every intervening station because the marked classes are consecutive. At $d=0$ this gives an exact linear concentration bound for the displaced mass alone. This is a fixed-cut test with independent continuation data. It does not justify selecting the cut using the earlier weights, and a union bound over all possible cuts can be much larger than one.

## 2026-12-12 20:41 UTC · Average over initial seeds

[102](results/102-seeds/proof.md) and [check](results/102-seeds/whole-proof-check.md) prove (A1)–(A2) with fixed independent continuations for the finite slab. For arbitrary input there is an initial line integral in (A3). Estimating the absolute change of the tested coordinate separately for every input misses its cancellation against the ordinary output edge. For a single seed averaged over an interval, the left and right maxima differ monotonically as the seed moves. This controls the integral and the sum by parts. This still leaves the selection of a seed. It would also be unsafe to discard failures of a typical long-slab coalescence test at most levels unless its error pays for the ratio of its time scales and the union over possible centers. The next approach tests several departures from the actual common incoming path in one annulus.

## 2026-12-12 20:49 UTC · Admissible seeds and conditional estimates

[103](results/103-starts/proof.md) and [check](results/103-starts/whole-proof-check.md) show that at one of finitely many cuts every maximizing competitor from a short interval meets the old common arm. If this fails, there are many competitors on disjoint intervals of time, and a common initial station can be gridded just once. Each test uses later competing tubes but avoids the earlier ones. Thus the conditional estimates multiply in order of departure, without conditioning on kernel equalities. The initial station may be selected arbitrarily.

[104](results/104-reports/proof.md) and [check](results/104-reports/whole-proof-check.md) use this to show (E2)–(E3) for the passing parts of the ordinary and displaced report densities. The leftmost choice of paths replaces the contradiction from uniqueness in the crossing argument. For ties it is essential to transfer success for every maximizing continuation in the displaced estimate. The ordinary transfer uses only equality of differences. A crucial second requirement is (E7) conditioning on the chosen interior and resampling **outside** to apply 102. The offsets from original later weights stay fixed. The resulting small-gap bound still needs a summation principle where ordinary density can itself be very small.

## 2026-12-12 21:03 UTC · Nearly linear interval probabilities

[105](results/105-probabilities/proof.md) and [check](results/105-probabilities/whole-proof-check.md) prove (L1) from $T^{-\lambda}$ to 1 in cost units for arbitrary fixed independent offsets, with a path upper test (L2) in the lower bound. The local changes at the shorter scale use only middle pieces in the availability argument. The highest value can fall only on regions visited by one maximizing path. Use the same fact at the cutoff (L5), in the correct orientation and interchanging the copies on the other orientation. This gives a bound on the **change** of the covariance sum localized to the probability of the whole neighborhood. In (L16) the lower comparison would fail by a crude bound of one on $P(4u)$. Compare again at successive wider radii and the same short scale, earning arbitrarily small polynomial errors, and use the preliminary polynomial lower bound only after this substitution. No microscopic density is claimed.

## 2026-12-12 21:12 UTC · Prescribing the two connections

[106](results/106-connections/proof.md) and [check](results/106-connections/whole-proof-check.md) give (T1)–(T4) and the variants for high rewards and two routes. A loss in upper and lower interval exponents prevents deducing the uniform conditional half-slab estimate in 92 merely by division. Instead use the cutoff proof of 105 with regular outer thirds and a moving interface confined to the middle third. Compute the prescription in a core and apply positive association between the decreasing upper tests on the two regions overlapping outside the core. Integrate the second tube first if its prescription depends on the actual first tube. For upper probabilities use a conditional agreement test on a finite list of tubes, so approximately attaining paths suffice. Next implement the scale-counting plan in [notes](notes/comparison-bounded.md).

## 2026-12-12 21:18 UTC · Natural scales and strict changes

[107](results/107-age/proof.md) and [check](results/107-age/whole-proof-check.md) localize the ages of both experiments within arbitrary fixed powers of the natural time $W^{-1}(k)$ with power error. For the displaced upper tail, use simultaneous geometry on a logarithmic set of deterministic earlier strips and the continuation oscillation at fixed cuts with 101. This extends the test levels almost to the natural time. [108](results/108-slacks/proof.md) and [check](results/108-slacks/whole-proof-check.md) establish (S10), the sum of capped logarithmic depths at strict changes on arbitrary good subsequences. Only genuine changes permit a distinct alternative avoiding the original path on a strip. A single near tie carried unchanged across many cuts is not charged repeatedly.

## 2026-12-12 21:23 UTC · Bracket test in the presence of ties

[109](results/109-brackets/proof.md) and [check](results/109-brackets/whole-proof-check.md) give (R1) for any passing old outcome with (S9) gap at least $A_iT_i^{-\lambda_0}$. Additivity supplies the common set of earlier maximizing inputs. Its smallest element is used for ordinary paths. The entire set is needed for all-winner mark success, including when both terminals admit maxima on a common side. Steering strictly into the side of the price bracket with the larger slack avoids assuming that an old terminal value has any ordinary probability. The conditional lower estimate supplies the denominator in the jump argument.

## 2026-12-12 21:30 UTC · Frequency of usable brackets

[110](results/110-tests/proof.md) and [check](results/110-tests/whole-proof-check.md) supply the visible upper test and the single displaced upper bound. [111](results/111-frequency/proof.md) and [check](results/111-frequency/whole-proof-check.md) prove the power cutoff for both experiments and (F1) for the ordinary law. A direct product with realized upper tests would lose the conditions after resampling. Instead use a visible test and retain only the most recent terminal interval at each step. To handle the dependence of the budget constant on the allowable failures charge the skipped levels once over the entire high ascent or collection, before selecting a single costly jump or summing over colors. Next compare aligned reports without terminal bins.

## 2026-12-12 21:35 UTC · Full-density overlap and comparison off zero

[112](results/112-overlap/proof.md), [check](results/112-overlap/whole-proof-check.md), [113](results/113-comparison/proof.md) and [check](results/113-comparison/whole-proof-check.md) give (O1) and (C4). For the unbinned comparison, the suffix score can be selected using the exposed continuation difference at a common cut just above each smaller box. Only reference tests that succeed need an approximation there. Conversely terminal success requires those same reference tests even at all other fillings. A direct square-martingale estimate gives an error with the density cutoff multiplying a fine exception whose power need not beat that cutoff. Use (O1) in first absolute moment, a power $p>1$ close to one, and choose the fine band before $p$.

## 2026-12-12 21:40 UTC · Brownian theorem for bounded laws at every nonzero slope

[114](results/114-oblique/proof.md) and [whole-proof check](results/114-oblique/whole-proof-check.md) complete (B5)–(B6) using 93–113. In particular this gives the two-sided covariance power and Brownian law at each nonzero slope for all bounded laws below critical top mass. The lower rate $D(d)\ge d^2$ is sufficient there. No conclusion for $D(0)$ or exclusion of a horizontal piece follows by this continuity argument because the constants in 95, 97, 104, 111 may diverge near zero. [Hashes](checks/whole-proof-114.sha256) for the series.

## 2026-12-12 21:47 UTC · Diagnosing simple extensions through the diagonal

The local contraction of 92 §7 requires a change of weights absolutely continuous on its support. Arbitrarily small changes at ordinary sites can have singular law for purely atomic weights. The repeated rectangle (AR1) does supply Lebesgue measure at the two marks but does not by itself allow changes at neighboring sites. In the lifted translation by $B>0$ with $q'=h_{x+1}>p'=h_x$, right competitors can be unaffected by the lift and the right mark can require a weight above the essential supremum. Deleting the lift on strictly left sites leaves this obstruction unchanged.

I also tried directly translating from one layer $h$ to its next $g$ minus a constant $c$, with $g_i=\max(h_{i-1},h_i)+W_i$. On input segment $r$, $z:h_r\to g_r-c$, the two changing child coordinates before adding their independent weights are $\max(g_{r-1}-c,z)$ and $\max(z,h_{r+1})$. Ordering them left first charges a nonnegative area in the form $Q_i\,dQ_j$ for $i<j$ whether both increase or both decrease. Thus the direct sign available for the *spatial* translation by one site in 94 fails. This orientation issue is local and gives no general impossibility statement. Next investigate comparisons that can charge area across several layers, or a change of the scale argument that avoids using a positive Gaussian coefficient at zero as an input.

## 2026-12-12 21:56 UTC · Two further zero-slope obstructions

Replacing $\sqrt W$ by an observed fluctuation norm requires control on scales where that norm has little growth. A terminal mark gives only a constant lower bound at width comparable to elapsed time. The power lower bound in [the outgoing report](inputs/campaign-extras/extra-lpp-1/results/orthogonal/obstruction.md) requires quadratic support in a selected direction. I have no such support at zero.

I tested inserting the two marks at an ordinary split $x$ on layer 0, with its children $x,x+1$ used by the two paths. Skipping layer 0 with displaced incoming profile $h'_\ell=H_{\ell-1}(-1)$ makes the duplicate common input $H_x(0)-W_x(0)$. But inputs at $\ell<x$ are $H_\ell(0)-W_\ell(0)$ and at $\ell>x+1$ are $H_{\ell-1}(0)-W_{\ell-1}(0)$. Competitors can lose less than $W_x(0)$, and the two marks have limited headroom for bounded atomic weights. This does not yet transfer ordinary splits to positive mass in (AR3).

For unbounded positive weights the shifted row sign fails already for a Pareto law. For fixed $v$ with shifted survival $S(v)<1$, the ratio $S(u+v)/S(u)$ tends to one for every fixed shift. Thus the integrand in 93 §1 is negative for all sufficiently large $u$. I first seek moments by a geometric argument uniform in truncations.

## 2026-12-12 22:02 UTC · Edge moment bound across cutoffs

[115](results/115-tail/proof.md) with [check](results/115-tail/whole-proof-check.md) gives (T1). Balancing the run bound alone with a union over all observed weights costs more than one power and misses moments above four when $r$ is close to five. The resampling in (T10) charges a large value at height $H$ jointly with the ordinary failure forced by a long vertical run. A terminal field error is charged separately just once per scale. No estimate on its conditional probability given the large weight is needed.

## 2026-12-12 22:09 UTC · Drift and curvature

[116](results/116-drift/proof.md) with [my check](results/116-drift/whole-proof-check.md) proves (F1) and strictly signed, locally Hölder continuous curvature for bounded weights off zero. Just weak convergence permits fixed-scale changes of drift. It gives no summable relative estimate for nested second differences. Instead extend the final test in (C4), interpolate Gaussian averages with polynomial losses and use a larger scale for the replacement than for the differentiation. Projecting a Gaussian drift using the full growing window would cost a possibly vanishing lower density on fixed nonzero slopes. Project on a fixed interval, using monotonicity of the remaining change of drift outside, to obtain the lower bound in (F9) independent of the window.

The exponents of (F1) put $O(A^5)$ sites in a characteristic box, giving a positive margin for a moment above five at a *fixed* pair of curvature and diffusion constants. Uniformity of those constants as the support grows is still required.

## 2026-12-12 22:15 UTC · What a local change of the marks must accomplish

For the positive lift of 92 §7, take $p'=h_x<q'=h_{x+1}$, and mark weights $u+\alpha,v+\beta$ with $0<\beta<\alpha<B$. Suppress the lifted competing sites strictly to the left. If the original singleton scores downstream from the marked layer to the left and right terminals are respectively $a_l,b_l$, the remaining constraints include
$$
 b_x-b_{x+1}<v-u+\beta-\alpha<a_x-a_{x+1}.
$$
Simply lowering the two marks by the same amount to restore support preserves these two strict inequalities, but another right competitor may then win. Raising their common parent can raise the competitor at $x+2$ by just as much because that competitor also has $h_{x+1}$ as an option. Moreover for weights in $\{0,1\}$ the relative interval alone can be problematic. At $u=1,v=0$, differences $b_x-b_{x+1}=-2$, $a_x-a_{x+1}=-1$ admit the lifted difference for $B<1$ and no difference of two interior weights. This is an obstruction to the deduction from the displayed constraints alone, without asserting any frequency of that configuration.

I also tested the profile interpolation $z_i(s)=\max(h_i,g_i+s)$ from a profile to its translate $g$ modulo a scalar. This commutes with updating the layer at common weights. For $g_l=h_{l+1}+B$ the parameter change $s\mapsto s+B$ removes $B$ from the path on profiles modulo a constant. For a centered translation-invariant linear test the end correction proportional to $B$ has zero expectation. Thus it loses the quadratic lower term available with the ordered translation. The scalar freedom is insufficient by itself.

## 2026-12-12 22:20 UTC · Passing the signed identity to unbounded laws

[117](results/117-limits/proof.md) and [my check](results/117-limits/whole-proof-check.md) give (U1)–(U3). I use [JRS, Theorem 2.1](sources/2611.33433v1.pdf) for the two-sided differentiability input. Fixed-age convergence only gives the lower inequality for the total nonnegative mass. To rule out mass escaping to infinite age at a fixed lag use the interval count for two long intervals, a cubic test in (AR4) for the profile around a surviving pair and a forced extinction event for a short interval. This gives the uniform tail (U10). The forced pattern is rare for very long intervals, and the control of two long intervals still uses the qualitative limit $V(k)/k^2\to0$.

## 2026-12-12 22:36 UTC · Reverse comparison and support uniformity

[118](results/118-convex/proof.md) with [check](results/118-convex/whole-proof-check.md) gives (Q1)–(Q4) at all labels including for unbounded weights. The sign is the reverse of the row sign in 93. Without an upper moment bound the lower probability from (Q4) has factor $k/V(k)$, with no positive uniform lower bound at present. 

[119](results/119-cutoffs/proof.md) with [check](results/119-cutoffs/whole-proof-check.md) proves the Brownian and curvature results away from slope zero under (H1), in particular under the shifted survival condition (H4). A direct cutoff limit of the final theorem of 114 fails since its quantitative constants could depend on support. For example convergence of the array $a_{k,M}={\bf1}_{k\le e^M}$ in $k$ at every finite cutoff says nothing about the same rate, or even the same limit in $k$, after passing to $M=\infty$. Use uniform preliminary estimates and bound the support by a power of the logarithm only at the last comparison. The assumption (H1) forces exponential tails already on single edges by recovery. Hence this approach with unchanged hypotheses cannot cover arbitrary finite power moments.

A further clock comparison fails for long positive tails. A nondecreasing opportunity map $D(t)\ge t$ with stationary delay law $W$ and fresh delay of that same law at $t+u$ conditional on $D(t)\le t+u$ has that law also conditional on $D(t)>t+u$ when the conditioning is nontrivial. Then $\{D(t)>t+u+v\}$ requires $D(t)>t+u$ and $D(t+u)>t+u+v$, giving the survival sign by multiplication. Pareto delays are therefore an obstruction even to this coupling. This only rules out that particular fresh-delay hypothesis.

## 2026-12-12 22:46 UTC · Fluctuations in fresh cones

[120](results/120-cones/proof.md) and [check](results/120-cones/whole-proof-check.md) give the small-set and variance statements (Y1)–(Y5), with unbounded weights and slope zero allowed. The direct deterministic cone test with weight depending only on age cannot yield a power at the zero label. Even one terminal has $s+1$ possible sites at age $s$. By Cauchy–Schwarz the square of the sum of its age coefficients divided by the square sum over the cone is at most $\sum_{s<k}(s+1)^{-1}$. Intersecting many independent disjoint cones upgrades the expected maximum to order at least $\log n$. For sets of diameter comparable to separation these cone tests give no diverging scale.

## 2026-12-12 23:01 UTC · Cancellation in the lifted translation

[121](results/121-lift/proof.md) and [check](results/121-lift/whole-proof-check.md) resolve the large relative difference from 22:15. Keep the negative of the repeated square against the boosted triangle in the sign convention for the old lift. Its kernel dominates the full triangle density whenever $U\ge V$ before the left lift. In the other half, comparison to unboosted area is possible if the survival satisfies (L1) for a fixed step. This gives the new positive linear variance lower bound and convex order (L2) even at zero in this class. In the deep limit, bounding an error in the integral by the maximum input increment would need a qualitative bracket with a quantitative rate. Varying the lift on an interpolated surface instead bounds the error by the variation of a bounded monotone function of the **output difference**. The two winners switch from suffix to prefix in order, so five monotone pieces suffice.

Remaining obstruction under a finite upper endpoint $b$ is the common mark comparison near $V=b$. For Bernoulli data one can have a tie with a strictly right competitor when the right mark is at one, giving no strict margin when the marks are restricted to the original support. Under (L1) the two-mark proof also cannot be substituted directly in [97](results/97-peaks/proof.md). Lowering all competitors strictly on the left may extend the left interval of marked descendants and remove a nonnegative coefficient in the summed sign test. A possible repair at unbounded upper support is to restore one competing weight at the last station just before that interval, with a bounded probability cost if $W+B$ is dominated in law as a measure by $C W$ in the sense of a bounded density ratio (not multiplying the value of $W$).

## 2026-12-12 23:07 UTC · Keeping the left boundary and the seed estimate

[122](results/122-boundary/proof.md) and [check](results/122-boundary/whole-proof-check.md) justify restoring the left boundary by paying for just one ordinary weight, recoverable from the new output. This gives (P8) under (P6)–(P7). [123](results/123-seedlift/proof.md) and [check](results/123-seedlift/whole-proof-check.md) give strict concavity under (P6) and (L1), (A7)–(A12), including the single-seed comparison needed for an ordinary interval estimate at label zero. A single seed selected by the already revealed slab cannot be inserted for the averaged claim. Imposing (P7) on all cutoffs to transfer the final comparison of 119 would fail at their finite upper endpoints. Use support restriction just in the finite boxes after proving all required bounds at the original law.

## 2026-12-12 23:13 UTC · All directions under (W1)

[124](results/124-increase/proof.md) and [check](results/124-increase/whole-proof-check.md) prove the peak estimate with random bounded increases. A random overshoot on the last competitor can change the right boundary. Use a one-sided test and separate its four nonzero types of coefficients, keeping the left boundary exactly for the first two and the right for the last two. [125](results/125-all-slopes/proof.md) with [whole-proof check](results/125-all-slopes/whole-proof-check.md) proves strict concavity, curvature and the joint Brownian theorem for every slope under (P6) and (P14), in particular (W1). The finite experiments restrict a deterministic polynomial box after the original estimates. This avoids the earlier problem of demanding a positive upward shift at a clipped top endpoint. All 99 local Markdown records for 93–125 had no unresolved relative paths and [hashes](checks/whole-proof-125.sha256) verified.

Remaining issues. Even a moment bound on all blocks at order above two is weaker than (P6) for high powers, and (P6) at one edge already excludes polynomial tails. (P14) requires unbounded upper support and (L7) still gives no uniform lower estimate under a finite upper endpoint. The explicit class does not include all the laws from 119. The comparison at zero and the long-block upper estimate remain separate items.

## 2026-12-12 23:31 UTC · Ordered motion to the next layer

[126](results/126-time/proof.md) with [check](results/126-time/whole-proof-check.md) corrects the failed direct motion of 21:47 by retaining both updated weights and adding a correction with a fresh endpoint. The two-order test gives (T15a) for two-point laws with $1/2\le\theta<p_c$, and (T16), strict concavity and geometry through zero if $1/2<\theta<p_c$. The raw polygon [ray test](results/126-time/ray.py) passed 89,100 cases independently of the proof.

Obstructions. At $\theta=1/2$ the two triangles have equal absolute density. Preserving the two favorable indicators of (T17) need not preserve a nonlinear derivative when only one endpoint is marked. For $\theta<1/2$ the local positive triangle is heavier. For the one-sided test of 124, enlargement of $J$ to the right can consume a site $t>J$ that used to contribute the last row of (P15), zeroing that coefficient when both points end up in $J$. Thus a per-pair comparison of (P15) under this change has no uniform constant.

## 2026-12-12 23:36 UTC · Accumulation of losses

[127](results/127-accumulation/proof.md) with [check](results/127-accumulation/whole-proof-check.md) gives the positive-score result of 98 at every label for two-point weights with $1/2<\theta<p_c$. The full-span sign loses $\sqrt R$ in (P17), too costly for one step since the expansion of the initial interval already costs order $1/\sqrt R$. Accumulate losses at a high interior station over $\lfloor R^{1/4}\rfloor$ steps, paying only for one enlarged interval at the long width. Independence is used before imposing the events of boundary control at other times. This bypasses the lost last row of (P15) for this use without proving (P1).

## 2026-12-12 23:41 UTC · Single-seed estimates for the time ordering

[128](results/128-double/proof.md) with [check](results/128-double/whole-proof-check.md) gives (A13) and (A1)–(A2) with 1 at all labels for two-point weights with $1/2<\theta<p_c$. The two orderings at a seed have endpoints at the two adjacent pairs with one additional independent layer. Relabeling that layer separately gives a telescoping sum after averaging. For the simultaneous velocity estimates use affine outer profiles with slightly separated slopes over a short depth. Their independent averages bracket the stationary average, with enough tail for the polynomial union. I have started [FAILED.md](FAILED.md) per Ahmed and will keep it current for each failed approach.

## 2026-12-12 23:44 UTC · Two-point theorem above one half

[129](results/129-two-point/proof.md) and [my whole-proof check](results/129-two-point/whole-proof-check.md) give (BT1)–(BT2) and strictly signed Hölder curvature on all interior directions for $1/2<\theta<p_c$. Section 1 also isolates three sufficient estimates for arbitrary bounded laws. The [manifest](checks/whole-proof-129.sha256) covers 114 source and check files from 93 to 129. [Local link check](checks/check-general.py) passed. The active general-law goal remains open.

## 2026-12-12 23:48 UTC · Limits of the three shifts

The exact three-shift calculation [130](results/130-three-shifts/proof.md) produces the sufficient condition (T21). The attempted automatic implication from subcriticality fails for $\theta\le1/50$ by the 35-site example recorded in [FAILED.md](FAILED.md). Checking the proof at and below one half in its actual range.

## 2026-12-12 23:49 UTC · Through equal probabilities

[130](results/130-three-shifts/proof.md) and [my whole-proof check](results/130-three-shifts/whole-proof-check.md) now give the joint Brownian limit, positive diffusivity and strict curvature for the two-point law with upper probability in (T23), and more generally under (T21). The signed combination of three time shifts keeps a strictly positive coefficient for every nonempty success pattern including the adverse triangle. [Local winding check](results/130-three-shifts/cells.py) passed 315 cases. The three ordinary estimates in 129 apply. [Manifest](checks/whole-proof-130.sha256).

## 2026-12-12 23:55 UTC · First comparison at a time triangle

In the low cell of 130, [the direct comparison](FAILED.md) with a spatial rectangle works at bottom $U_x$ and breaks on a left obstruction at top $U_x$. Simply moving the comparison to the next layer can give children two stations apart. Investigate a global comparison using order of weights, or other translated experiments.

## 2026-12-13 00:08 UTC · Counting at a cut

[131](results/131-large-marks/proof.md) counts successful gap ranges, using the weights left unused in each experiment. At mark size $R$ the resulting one-age bound $CR^{2-r}$ permits $R^{3+\beta}$ ages, $0\le\beta<r-5$. Extending disjointness to multiple ages fails on the all-zero input and environment with marks $1<a<v<2$ at stations $0,1$ and outputs there. The common gaps persist as long as that region lasts. See [FAILED.md](FAILED.md).

## 2026-12-13 00:12 UTC · Finite-depth sign

The loop of [132](results/132-finite-depth/proof.md) has either sign before clipping the first-layer motions. At zero depth with flat input $W_{i+1}<-s<W_{i+2}$ gives a positive loop at separation two. [2,800 finite checks](results/132-finite-depth/loops.py) included 363 positive raw loops. The clipped sign and variation estimates passed. The expected clipping cost is controlled by the independent first layer and opposite monotonicity.

## 2026-12-13 00:12 UTC · Finite estimates checked

[131](results/131-large-marks/proof.md) and [132](results/132-finite-depth/proof.md), with [checks 131](results/131-large-marks/whole-proof-check.md) and [132](results/132-finite-depth/whole-proof-check.md). The ordered range of gaps at fixed age bounds large marks through $R^{3+\beta}$ ages. Using $s=t^{1/r}$ in the loop gives (FD1) uniformly in the separation and the variance bound (FD2) from affine data. [Manifest](checks/whole-proof-132.sha256). The dependence on depth remains.

## 2026-12-13 00:16 UTC · Restriction on spatial lifts

For the two-point law on $-1,0$, consider in 121 the numerical threshold tests $U>-1$, $V>j$, $-1<V-U-B<0$ where $j=0,1,\ldots$ and $q-p=1$. In this region $K=0$ and only the two top samples can contribute to $T_B$. With $t=B-\alpha$ and $\delta=\alpha-\gamma$, the region has $0<t,\delta<1$ and $t+\delta<B-j$. Its area is $[b(B-j)-2b(B-j-1)+b(B-j-2)]/2$ for $b(z)=(z^+)^2$. The sum of these areas with weights $j+1$ is $B^2/2$. Thus a finite linear combination of nonnegative lifts with a nonnegative signed density integral on every one of these threshold tests would give $\sum_B c_B B^2\le0$. This prevents a positive zero-label coefficient by the proposed pointwise test. The test was stronger than the original statement, which averages random exterior data.

## 2026-12-13 00:19 UTC · Extended time thresholds

I allowed arbitrary integer thresholds on the two exterior comparisons and any unit interval for the relative mark, averaging $U_x$. [The numerical test](checks/shift-lp.py) found no positive margin for the hypothetical $a_*=1-2\theta-.04$ at $\theta=.05,.10,.20,.30,.45$ for the half steps in $[-2,3]$, even exempting cases $L\le-2,R\le-1$ and relative bin $-1$ or zero. At $\theta=.05,.25,.4$ the weak sign test maximizing just the coefficient on half steps in $[-4,4]$ also returned zero to numerical precision. No impossibility theorem follows. The tests lose information about the joint distribution of the thresholds.

## 2026-12-13 00:25 UTC · Moment loss in the spread estimate

In [133](results/133-affine/proof.md) the terminal test gives $c(th)^{1/3}\le t^\alpha/h+t h m(d,h)$. With $a=2/r$ from (FD2) one needs $\alpha>a$. For $5<r\le6$ the ratio of the first error to $(th)^{1/3}$ is $t^{\alpha-1/3}h^{-4/3}$, which cannot be made small for $t\ge1$ as $h\downarrow0$. The calculation gives the stated spread bound for $r>6$ only.

## 2026-12-13 00:26 UTC · Affine start

[133](results/133-affine/proof.md) with [check](results/133-affine/whole-proof-check.md) and [manifest](checks/whole-proof-133.sha256). I separated the affine bias at a time doubling and the centered fluctuation at two spaced stations. This gives the first-norm and terminal estimates (AF2) and, for $r>6$, the uniform derivative result (AF4). The old-age sum and zero label remain open.

## 2026-12-13 00:27 UTC · Handoff writer

The handoff passed the execution wrapper's size limit for the command carrying an entire update. The first attempt and a retry with the threshold still too high stopped before writing the handoff. I switched the local writing helper to short chunks and an atomic replacement, completed the 00:26 handoff, checked the updated headers and reran the link check. The mathematical record was unaffected.

## 2026-12-13 00:34 UTC · Uniform ordinary error

[134](results/134-ordinary/proof.md) with [check](results/134-ordinary/whole-proof-check.md). Symmetrization of independent weight copies and a conditional binary convex distance bound give (SQ1). The stationary first norms use a common target and exact centered means. I am trying to use the resulting power for the variation on a very old translated cut without having to pay the maximum of all unit increments in the cone. The verified archive at 00:27 contains the work through 133.

## 2026-12-13 00:38 UTC · The old cut

[135](results/135-old-input/proof.md) and [check](results/135-old-input/whole-proof-check.md), [manifest](checks/whole-proof-135.sha256). Adding one stationary layer before the old motion gives a lower bound using only a weight selected independently of that layer. For the upper bound each endpoint displacement can be averaged in its own chain for $T$ steps with the same operator. The chain sums telescope, while the affine bracket holds for all the inputs at once. This gives (OI2), a power at all labels for $r>6$, and (OI12)–(OI13) on prediction and point covariances. The moment and spread scope is in the proof.

## 2026-12-13 00:50 UTC · Reversing both time orders

[136](results/136-reversed-time/proof.md) and [my check](results/136-reversed-time/whole-proof-check.md) with [manifest](checks/whole-proof-136.sha256). The increasing order for the vertical displacement pairs the two consecutive one-coordinate moves through a conditional primitive. This gives the positive planar area (R4) for either direction of a height change. Splitting into squares of the height and relative mark values gives (R11), with area independent of the other integer thresholds within each square. The three shifted inequalities give a positive coefficient whenever the lattice brackets the maximum shape strictly. This gives the full conclusion for two points at every subcritical upper probability. I checked all three ordinary inputs of 129, the dependence on the remaining argument and the finite calculation in 136. This is progress on the full goal. General zero slope and the unbounded upper estimate remain open.

## 2026-12-13 00:57 UTC · A backward selection of independent weights

Draft [137](results/137-insertion/proof.md). At a fixed price for the right terminal list, (I2) scans independent weights according to which list an optimal continuation prefers. The cut maximum loses exactly one candidate between times. Mapping a path from a right-preferring seed to the left list inserts a new independent weight. I predict that in an exact finite check the assignments never conflict, every observed change in (I3) matches (I4), and every right-preferring seed has the insertion lower bound. The single-seed integral inequality should hold in direct finite sums, including a zero gap with ties. I am also checking the analytic passage to stationarity, including its shape error and averaging.

## 2026-12-13 00:59 UTC · Insertion lower bound

[137](results/137-insertion/proof.md) with [my check](results/137-insertion/whole-proof-check.md) and [manifest](checks/whole-proof-137.sha256). In the finite check 16000 selected arrays, 7170 insertions and all seven direct finite sums passed. Analytically the price coordinate has unit Jacobian, and the range of common heights is the decrease in a scalar maximum at the selected cut. A single-seed competitor supplies an independent weight. Averaging over shrinking linear neighborhoods of a seed direction, exchange with two separated supporting labels and truncation give (I6) for all laws. I am applying this to replace (R15) at the zero slope.

## 2026-12-13 01:03 UTC · All bounded weights

[138](results/138-bounded-theorem/proof.md) with [my whole-proof check](results/138-bounded-theorem/whole-proof-check.md) and [manifest](checks/whole-proof-138.sha256). For real bounded laws the shifted velocities at zero have both means zero. The independent insertion in 137 contributes a strictly positive coefficient to the limiting derivative term. I checked all three hypotheses of 129, including smoothing the actual list maxima and the uniform exponent for the fresh slab, and the remaining implications through 114 and 116. For the full moment class the bounded-test calculation still works, giving (B11) by uniform integrability of just the hypothesized small sign. The verified archive through 137 is preservation/C1-20261213-0059UTC.tar.gz, 2247 files, SHA-256 f1ecd59ef186e6dbb0ff83ff8911970b6470f2c628104b3a1a0f71583f5548ed.

## 2026-12-13 01:04 UTC · Upper time comparison

The finite shift averaging attempt fails for real Pareto weights. At $a=w=R$ in (LM10), $w=v-a-s$, any fixed signed combination summing to one leaves $(1+o(1))S(2R)>0$, the wrong sign. I am trying to use the dual description to control the rare positive region over many successive ages.

## 2026-12-13 01:16 UTC · Low crossing moments

The direct summation of (D9) from (UM7) fails for $1<q<2$, including the dyadic version with $n\,n^{-q(\gamma-1/2)}$. I am separating the spatial $p$-moment from the height $q$-moment and truncating the disjoint crossing tests.

## 2026-12-13 01:18 UTC · One moment above two

[139](results/139-one-moment/proof.md) and [whole-proof check](results/139-one-moment/whole-proof-check.md), [manifest](checks/whole-proof-139.sha256). Theorem 1 gives contact doubling, strict concavity and scales from a locally uniform upper bound at one antidiagonal moment above two. (UM6) integrates at $1<q<p/2$. Clipping in the terminal test suffices for spread. (UM9) repairs the count summation with two reference heights and a spatial maximum, followed by the capped disjoint tests. The group argument needs two decreasing bounds on the same slab. This is conditional only. I will try to upgrade the geometry and get stronger spatial bounds under a weight tail assumption.

## 2026-12-13 01:22 UTC · Amplification

[140](results/140-amplification/proof.md), [whole-proof check](results/140-amplification/whole-proof-check.md), [manifest](checks/whole-proof-140.sha256). With exponential tails, the spatial norm at one exponent above two suffices to get polynomial growth in every norm and all of the geometry in 96. I checked (AM6) from a simultaneous lower comparison in independent time intervals and the two-age ray recursion using all geodesics from the prescribed displaced input. Both proofs allow atoms. I am checking how this combines with the all-slope insertion estimate to extend the Brownian theorem.

## 2026-12-13 01:27 UTC · Single-moment comparison

[141](results/141-one-moment-theorem/proof.md), [my whole-proof check](results/141-one-moment-theorem/whole-proof-check.md) and [manifest](checks/whole-proof-141.sha256). Under an exponential weight moment and (UM1), all the requested conclusions hold locally. No (P14) needed. In particular all labels for (P6) and all shifted nonnegative (OM3) laws, including Weibull with shape above one. The finite comparison uses (OM5) proved by the two alternating proofs, with one-velocity truncation on the independent affine classes and original input at the earlier pin. The full goal remains open.

## 2026-12-13 01:34 UTC · Low threshold occupation

The spatial comparison under a fixed terminal price has a decreasing sequence of scores, but even the common coupling admits $D_t<1$ at every age for all $0<\lambda<1$ on a finite all-zero sample, with flat input and endpoints $0,1$. A probability estimate remains necessary.

## 2026-12-13 01:36 UTC · Telescoping gains

[142](results/142-price-gains/proof.md), [whole-proof check](results/142-price-gains/whole-proof-check.md) and [manifest](checks/whole-proof-142.sha256). At each price on two lists, compress one site at the boundary of preferred continuations. The common weight goes to the higher continuation and the other receives an independent extra weight. The gains (PG1) are nonnegative, telescope, and integrate to the exact spatial area. The count $N_k(w)$ of thresholds below $w$ satisfies (PG5) and (PG7), with all-age bound (PG8) open. The archive through 141 has 2263 files, preservation/C1-20261213-0127UTC.tar.gz, SHA-256 95d431c83945eb26e098e26322f2087e565cfadeb9e05ce525a3954066633e8d.

## 2026-12-13 01:44 UTC · Price length

In the fixed-cut bound of 143 the first $R$ claim fails at $k=1$ and the final cut, where the price set is $[-R,R]$. Both signs are necessary. I corrected the proof to $2R$.

## 2026-12-13 01:45 UTC · One ordinary array

[143](results/143-ordinary-contacts/proof.md), [whole-proof check](results/143-ordinary-contacts/whole-proof-check.md), [manifest](checks/whole-proof-143.sha256). In a single ordinary array at all cuts use the preferred terminal boundary and promote the better of the two input heights onto both boundary candidates. The cost $D_t^0$ to make both competitive in (OC1) dominates the price integral as (OC3) with a weight-difference tail. Hence fourth-power expected occupation suffices for an upper variance bound. A later opportunity gives a near-optimal continuation from one of the two stations at every earlier accessible boundary by planar exchange (OC5). The fact that its starting side can vary remains to be addressed.

## 2026-12-13 01:50 UTC · Relative occupation

[144](results/144-relative-occupation/proof.md), [whole-proof check](results/144-relative-occupation/whole-proof-check.md), [manifest](checks/whole-proof-144.sha256). For any original law the bounded-test loop tends to zero by two separate stationary chains and a fixed-tilt bracket. A relative occupation estimate (RO2) of fourth-power growth with factor $1+q_k$ for the mass suffices for diffusive variance. The positive-exponent version uses the normalized price weight and the corresponding weighted mass, and supplies a diffusive moment above two. (RO8) uses the large-mark sign to absorb the unknown weighted mass in the upper estimate. Hypothesis (RO2) remains open.

## 2026-12-13 01:53 UTC · Moving bonus

The bonus $(B-D_t^0)^+$ can grow or shrink across a step already for flat input, price near one and adjacent terminals, since the earlier deficit is $|w_0-w_1-\lambda|$ and the last one $|\lambda|$. For the minimum of the actual two neighboring values $h_t(i)+g_t(i)$ there is also no deterministic sign. At price $-1$, terminal weights zero, input $0,2,0$ at $-1,0,1$ one step earlier, the earlier minimum is $-1$ and the later one is $1$. With two steps from flat input, weights $2,0,2$ at $-1,0,1$ on the middle layer, again final weights zero and price $-1$, the initial boundary is $-1$ with values $2,1$ and the middle one is $0$ with values $0,1$. This rules out the simple pathwise monotonicity argument.

## 2026-12-13 02:00 UTC · Averaging the moving bonus

At adjacent terminals and at the last cut $(B-D^0_0)^+=(B-|\lambda|)^+$. One step earlier put $a=W_0,b=W_1+\lambda$. The continued values at $-1,0,1$ are $a,\max(a,b),b$, and the earlier deficit is at least $|a-b|$, with equality if the input at 0 dominates its two neighbors. For a Pareto law of exponent above $r$, that event has positive probability at every stationary slope by raising just the fresh weight of the central input, independently of the terminal weights. For each $B>0$ the earlier expected bonus is strictly smaller for prices close to zero by the bound using $|a-b|$. It is strictly larger for prices in $(B,2B)$ by the equality event. This rules out a sign for the fresh average at fixed price even with a stationary input.

## 2026-12-13 02:07 UTC · Lower tails at a finite moment

In extending (AM6) to algebraic tails an unconfined lower estimate in probability plus the diameter estimate only supplies an unspecified $o_B(1)$ escape error at fixed strip radius $B$. At cost threshold $z\to\infty$ the bound on escape of a path with score below $-zA$ has no force. At threshold $-cBA$ the lower error remains. I need a power strictly above one in $B$. I will use two tilted crossing paths and a sharper two-window inequality.

In (AM6) with threshold ratio $L\asymp A_T/A_{T/n}$ the single-link coefficient can cost at least $n$ before comparing tail bounds. The available powers allow $L$ as small as order $n^{\xi/2}$, and $n L^{-r}$ need not contract. For a bounded number of small times a stretched exponential bound as in (AM7) also fails, since one large negative arriving weight at a prescribed endpoint can force an algebraic tail. I will use several spatially disjoint routes over the interior links.

## 2026-12-13 02:10 UTC · Power passage estimates

[145](results/145-power-passage/proof.md), [whole-proof check](results/145-power-passage/whole-proof-check.md), [manifest](checks/whole-proof-145.sha256). Under (UM1) without exponential tails, the upper weight bound (PP1) has inverse volume $1/(T W)$, and the score plus diameter penalty over arbitrary subpieces has tail power above three. The two-window refinement (PP7) and two tilted crossing paths give the lower estimate (PP3) for every pair of endpoints in prescribed cut windows, and the confinement error (PP4) has power $p/2>1$.

## 2026-12-13 02:13 UTC · Finite-moment lower tails

[146](results/146-confined-lower/proof.md), [whole-proof check](results/146-confined-lower/whole-proof-check.md), [manifest](checks/whole-proof-146.sha256). Under (UM1) alone in the original moment class the lower passage cost for all endpoint pairs in two prescribed windows has bounded $r$th moment even in a fixed strip. Its tail in that moment is bounded by a stretched exponential plus $C A_T^{-\tau}$ for any $\tau<r-2$. The outer links use one transverse covering, and the separated interior strips are independent before any union. [Archive through 145](preservation/C1-20261213-0210UTC.tar.gz) verified with 2279 files, SHA-256 f11187229904c4bdb4812f94527ab836f4d884a66ac430b6bf6ac627d0fc7a6a.

## 2026-12-13 02:20 UTC · Ordered label increments

[147](results/147-label-crossings/proof.md), [whole-proof check](results/147-label-crossings/whole-proof-check.md), [manifest](checks/whole-proof-147.sha256). Unconditionally, increments between labels are nonnegative conserved masses moving by zero or one. Their first meeting rate for two consecutive bands of length $h$ is $h[b(d-h)+b(d+h)-2b(d)]$ by stationarity of the mixed products. Every ordered pair in a gap of the middle label's stationary ancestors has met. This gives (LC5) and the neighboring weighted means (LC8)–(LC9), without (UM1).

## 2026-12-13 02:28 UTC · Translation and bit changes

[148](results/148-variance-log/proof.md), [whole-proof check](results/148-variance-log/whole-proof-check.md), [manifest](checks/whole-proof-148.sha256). $\operatorname{Var}L_n(j)\le Cn/\log(2n)$ through fractions at distance $n^{-\gamma}$ or more from the axes. The initial run argument applies to all such finite targets by one additional comparison from the last dyadic level. Summing powers of the bit oscillations of the quantile along paths allows arbitrary two-sided tails of finite moment above five. The small degree estimate uses only the elementary fourth moment inequality on the cube. Next use two short inserted slabs at the middle of a path for a finite grid bound on mean bias if the shape is nearly flat.

## 2026-12-13 02:31 UTC · Strict concavity for the general-law goal

[149](results/149-strict/proof.md), [whole-proof check](results/149-strict/whole-proof-check.md), [manifest](checks/whole-proof-149.sha256). Strict concavity is proved in the full class, including all high integer two-sided truncations with a common inverse logarithmic modulus for the contact velocity. Jensen on two stationary inputs and (B11) give the deficit floor (SC3). Inserting two independent short connections restricts the new midpoint to a grid of size $O(W/\rho)$, where $W=m(d,h^{1/8})$ and $\rho$ is the distance to the ends at width $w=m(d,h)$. The mean recursion (SC6), (SL1) and (SC3) force $w^2\le CW/\log(1/h)$ when $w\ge 1/\log(1/h)$. No upper diffusive bound is used.

## 2026-12-13 02:44 UTC · A missing class of competitors

The separate terminal maximizers in the distant-cut argument for 150 cannot by themselves rule out a near winner on the other side after mixing two input profiles. The common cone localization also holds for the actual mixed maxima, even for an adaptively chosen boundary. I use that stronger localization in (EL8).

## 2026-12-13 02:46 UTC · Extra layers

[150](results/150-extra-layers/proof.md), [whole-proof check](results/150-extra-layers/whole-proof-check.md), [manifest](checks/whole-proof-150.sha256). At each price in a common ordinary slab, using $n$ extra layers for stations left of the preference boundary gives two nonnegative gains telescoping through all ages. Their integrated sum is $\frac12(V_n^*(k)-V(k)+(n\mu_2+s)^2)$. The negative orientation is bounded by the pure shift with a fresh vertical path. For $n=1$ the positive contribution from local increases at most $B$ costs $C(1+B)$ uniformly in $k$ under the full weight assumptions. The two surviving orientations at shift $-B$ sum to $q_k+O(1+B)$ for fixed $B$.

Archive through 149 verified with 2295 files, SHA-256 76a61c87727d691de2a911a4ab86311b26c9e910c8f8cafe7d30d2ed06ec4860.

## 2026-12-13 02:52 UTC · Affine edges

[151](results/151-affine-edges/proof.md), [whole-proof check](results/151-affine-edges/whole-proof-check.md), [manifest](checks/whole-proof-151.sha256). The one-edge tail $Cu^{1-r+\eta}$ holds uniformly at every affine age as well as in stationarity. For very old input use outer slopes at a single tolerance with large horizontal or vertical mean. For polynomial age use (T7), the affine gap near the axes and the resampled two-column estimate.

## 2026-12-13 02:56 UTC · Price-tail correction

The proposed $L^{-4}$ direct estimate in the draft of 152 would require a sixth degree product. At duration $T$ the first layer maximum instead saves a strict power using the given $r$th moment. At duration zero use the fourth moment with $L^{-2}$. See FAILED.md.

## 2026-12-13 02:58 UTC · Finite-depth spatial exponent

[152](results/152-affine-variance/proof.md), [whole-proof check](results/152-affine-variance/whole-proof-check.md), [manifest](checks/whole-proof-152.sha256). For the full class at compact slopes the affine spatial variance satisfies $|V_t(k)-V_t(k-1)|\le C(1+t)^{13/40}$. The proof cancels the quadratic cutoff cost at the old input, uses a single price boundary in (FV7), controls distant prices by the telescoped gains and compares the two orientations by four maxima. This crosses the $1/3$ threshold of 133.

## 2026-12-13 02:59 UTC · Shape regularity and old input

[153](results/153-spread/proof.md), [whole-proof check](results/153-spread/whole-proof-check.md), [manifest](checks/whole-proof-153.sha256). For the general class $f'$ is locally Hölder of every order below $1/106$, $m(d,h)\ge c_\nu h^\nu$ for each $\nu>106$, and the two one-sided second differences in (OI1) have the corresponding powers. All conclusions of 135 about old input, prediction and covariance are now unconditional. The powers need not give summable errors.

## 2026-12-13 03:04 UTC · Moving column

I tried to use a copy of the stationary profile recomputed with the entire current boundary column refreshed. When $a<b$ the boundary decreases from $x$ to $x-1$. The retained left inputs at $x-1$ still use the original column, while the proposed next cut refreshes that column. The new maximum can be strictly larger. For example, after two arriving layers from a zero affine line with Bernoulli weights of parameter $0<p<p_c$, take two adjacent outputs $0,1$ and refresh just column zero on the left. Before refreshing, the probability that both heights are zero is $(1-p)^5$. Afterwards it is $(1-p)^6$. Conditional on the common weight at station zero of the first layer, the two original outputs are independent and both increase with that weight. Thus the other threshold probabilities for a common upper bound on the two heights also cannot increase on refresh. The expected maximum increases strictly, also at a small nonzero relative price by continuity. Retaining the old column does not give the desired marginal at the next cut and the missing term has the costly sign.

Archive through 153 verified with 2311 files, SHA-256 7fdca513b10a2a2bc39808ecded1192a1d06acdd08349fc27043eb9cadf9aa50.

## 2026-12-13 03:10 UTC · Slope of an optimal prefix

[154](results/154-slope-control/proof.md), [whole-proof check](results/154-slope-control/whole-proof-check.md), [manifest](checks/whole-proof-154.sha256). Using (SP1), a dyadic prefix Jensen gap controls differences of supporting slopes clipped on a compact. The power is summable across doublings. Thus a straight run of length $K$ in a stationary or affine optimizer forces an ordinary error at a dyadic scale at least $K$, with no distant stationary-height exception.

## 2026-12-13 03:13 UTC · Price selection

[155](results/155-selected-edges/proof.md), [whole-proof check](results/155-selected-edges/whole-proof-check.md), [manifest](checks/whole-proof-155.sha256). Integrated over prices within $L$ of any ordinary two-list gap, a selected edge exceeding $u$ costs at most $C_\eta(L+u)u^{1-r+\eta}$ uniformly at all affine ages and in stationarity. The station may depend arbitrarily on price and independent continuation data. This follows by resampling the local certificates of 154, with an explicit charge for the change of the gap.

## 2026-12-13 03:15 UTC · Extreme input in 156

I initially stated (Y11) for all $u$. The simultaneous continuation-gradient test works at the interior input stations only. At the extreme station there is no alternative predecessor in the cone, leaving the term $C_\eta u^{1-r+\eta}$, absorbable into the displayed single power only up to $T$. I restricted (Y11) and retained this integrable term in (Y12) for the whole range.

## 2026-12-13 03:16 UTC · Young area

[156](results/156-young/proof.md), [whole-proof check](results/156-young/whole-proof-check.md), [manifest](checks/whole-proof-156.sha256). For every $\alpha>1/(r-1)$, $q_k^{<T}\le C_\alpha T^\alpha$ and $|V_T^{\rm aff}(k)-V_T^{\rm aff}(k-1)|\le C_\alpha T^\alpha$. The integrated positive gain above the cutoff $B$ costs $C_\eta B^{2-r+\eta}$ at one age via (SE1). The three mixed maxima in (Y7) leave endpoint products. At the stationary older endpoint average the ordinary gradients over the duration and retain the separate extreme input cost.

## 2026-12-13 03:19 UTC · Sign in the stationary comparison

I first tried to make the term $t(b(a)-b(e))+(e-a)u_e$ negative by choosing a different tilt $a$ in the upper bound on the score at the second station. For $u_e\simeq-t v(e)$ this term is nonnegative by convexity of $b$. The useful extra separation is instead obtained by requiring the stationary optimizer to the right of the far-tilt optimizer, then testing both output values with the same nearer tilt, whose optimizing origin is farther left.

## 2026-12-13 03:21 UTC · Affine deviations

[157](results/157-affine-concentration/proof.md), [whole-proof check](results/157-affine-concentration/whole-proof-check.md), [manifest](checks/whole-proof-157.sha256). The slope exponent is now every order below $(r-4)/(2r)$ for $f'$ and the spread exponent any $\nu>2r/(r-4)$. At $D\ge 1+t m(d,h)$, (AC3) bounds the probability of an affine deviation from the plane above $cDh$ by $C(t^\alpha/(Dh^2))^{p/2}$ with $\alpha>1/(r-1)$ and $p>2$.

## 2026-12-13 03:23 UTC · Stationary power

[158](results/158-stationary-power/proof.md), [whole-proof check](results/158-stationary-power/whole-proof-check.md), [manifest](checks/whole-proof-158.sha256). For each $\beta>r/(2(r-2))$ some $p_1>2$ gives $\|Z_k\|_{p_1}\le C k^\beta$, $q_k\le C k^{2\beta-1}$ uniformly on slope compacts and large clips. Use two affine origins separated beyond the tested length, with the upper one for crossing and the lower one for an independent stationary anchor. The fixed-cutoff weak norm is absorbed uniformly.

## 2026-12-13 03:33 UTC · Linear deviations

[159](results/159-linear-tail/proof.md), [whole-proof check](results/159-linear-tail/whole-proof-check.md), [manifest](checks/whole-proof-159.sha256). For every pair at distance at most $k$ and $u\ge\max(1,c k)$, the centered Busemann difference exceeds $u$ in absolute value with probability at most $C_{c,\eta}k u^{1-r+\eta}$ uniformly in the target family. Follow a recovering path to its $k$-th horizontal step, use a thin rectangle and resample exceptionally large weights on distant rows.

## 2026-12-13 03:36 UTC · Conditional higher moments

[160](results/160-four-plus/proof.md), [whole-proof check](results/160-four-plus/whole-proof-check.md), [manifest](checks/whole-proof-160.sha256). Conditional on (UM1) of 139 and only the given weight assumptions, the stationary spatial maximum has a diffusive bound at some order above four. At time of order $k/m(d,z/\sqrt k)$ a positive affine deviation of order $z\sqrt k$ costs $C z^{-4-2\alpha}$ by changing the tilt on excursions and keeping the single large weight term at its own scale. The two affine origins of 158 and an absorption with truncated powers give (FM2).

## 2026-12-13 03:44 UTC · Fixed-cut geometry

[161](results/161-conditional-motion/proof.md), [whole-proof check](results/161-conditional-motion/whole-proof-check.md), [manifest](checks/whole-proof-161.sha256). Under (UM1), finite moments now suffice for characteristic and path bounds above order two, a spatial modulus of the kernel at fixed cuts, strict losses, a moment above one of the three disjoint counts and (CM3)–(CM4). For displacements of order $B W$ and scores above $-BD A$ the count costs $BD^2=z^2$ by adding the positive parts of the scores at subdivision scale $A/D$. The failure bound $Cz^{-p}$ with $p>4$ makes the count summable. (CM13)–(CM14) control simultaneous increments for all seeds in a fixed window.

Two failures in [FAILED.md](FAILED.md). The one-piece count and one-scale translation bound both lose too many powers.

## 2026-12-13 03:49 UTC · Power-tail two-list bounds

[162](results/162-translated-lists/proof.md), [whole-proof check](results/162-translated-lists/whole-proof-check.md), [manifest](checks/whole-proof-162.sha256). Under (UM1), the two-list mass and interval estimates now hold in the fixed windows of 102 and 107, with coefficient one at all slopes including zero. Divide the seed interval into blocks of translates, expand the product on a dyadic tree and use simultaneous velocity averages from 153 on long blocks. The gap mean remains inside the multiplier until after the list term is replaced.

See [FAILED.md](FAILED.md) for the early gap-mean substitution and seed-boundary errors.

## 2026-12-13 03:51 UTC · Confined gains

[163](results/163-positive-scores/proof.md), [whole-proof check](results/163-positive-scores/whole-proof-check.md), [manifest](checks/whole-proof-163.sha256). Under (UM1) and finite moments, the confined positive score event of 98 holds. (PG3) compares every excursion outside a moving interval and back with an initial boundary value uniformly over all prefixes. This makes $R$ steps of accumulation at spatial length $RW$ possible, with $A_{RT}=o_R(\sqrt R A)$, using only fixed-cut comparisons for (PG6).

Failed union over all intermediate times logged in [FAILED.md](FAILED.md).

## 2026-12-13 04:02 UTC · Travel in shorter intervals

[164](results/164-grid-travel/proof.md), [whole-proof check](results/164-grid-travel/whole-proof-check.md), [manifest](checks/whole-proof-164.sha256). Under (UM1), (GT1)–(GT2) bound variation and positive scores across $M$ pieces with failure $O(M^{-2-c})$. After removing large weights the count of strict crossings is exponential. For the rest, the sums of excesses in cells have a moment above four by (PP1) and admit a connected-set estimate by a tree traversal. Together with 163 this gives (GT3), a power upper bound on concentration.

The zero-extra-layer charging attempt fails with the random shift in [FAILED.md](FAILED.md) at 03:56.

## 2026-12-13 04:06 UTC · Short-link estimates and one-sided limits

[165](results/165-short-links/proof.md), [whole-proof check](results/165-short-links/whole-proof-check.md), [manifest](checks/whole-proof-165.sha256). Conditional on (UM1), (SL2) bounds every short score with a growing diameter penalty and a separately paid largest positive weight. (SL4) gives vanishing maxima on limiting intervals approaching any time strictly from one side. (SL5) is the resulting spatial comparison from the inner side of arbitrary meeting times. It uses short links at tilted velocities and confined nominal paths with costs summed along standard dyadic subdivisions. No joint time continuity of kernel scores is asserted.

## 2026-12-13 04:09 UTC · Conditional path separation

[166](results/166-separation/proof.md), [whole-proof check](results/166-separation/whole-proof-check.md), [manifest](checks/whole-proof-166.sha256). Under (UM1), the disjoint and independent separation assertions of 100 and the alternative-start assertion of 103 hold. The one-sided exchange in limiting kernels uses (SL5) and the simultaneous tube restrictions use equal-transverse-endpoint outer geodesics with (CL1) and (SL2). (GT2) supplies the variation bound and (GT3) the concentration exponent.

## 2026-12-13 04:12 UTC · Time-interface sweep fails for the seed

(S7) allows no directly justified small steps here since (SL2) retains large individual weights. See FAILED.md. Use common spatial shifts within the middle third instead.

## 2026-12-13 04:15 UTC · Polynomial seed by translating the middle weights

[167](results/167-sideways/proof.md), [whole-proof check](results/167-sideways/whole-proof-check.md), [manifest](checks/whole-proof-167.sha256). Under (UM1), a spatial translation of the entire central third through a deterministic grid gives the interval seed (SW2), with cutoff on all pieces and side test (SW4). The upper envelope (SW3) uses a power $a\in(1/3,1/2)$ of the starting position. The attempt with a time interface failed at (S7) and is in FAILED.md.

## 2026-12-13 04:17 UTC · Unweighted range issue

The unweighted (L13) argument cannot ignore optimizer escape at the tail power guaranteed by (PP2). See FAILED.md. Only (T1) is needed, permitting an acceptance test on a completion with the cutoff bounded.

## 2026-12-13 04:22 UTC · Local replacement

[168](results/168-replacement/proof.md), [whole-proof check](results/168-replacement/whole-proof-check.md), [manifest](checks/whole-proof-168.sha256). Conditional on (UM1), (RP2) controls the change after resampling the moderate weights in one local tube. The upper part uses a secant velocity and a sparse set of retained positive marks. The lower part uses dyadic links and disjoint routes for the short ends. Very short pairs use symmetric swaps. Paths must satisfy (RP1) on subpieces inside the slab.

## 2026-12-13 04:25 UTC · Available tests

[169](results/169-available/proof.md), [whole-proof check](results/169-available/whole-proof-check.md), [manifest](checks/whole-proof-169.sha256). Under (UM1), (AV2) gives travel control with arbitrary polynomial error on the cutoff event, (AV5) ensures the conditional probability of a positive test after retaining the two tails is bounded below on most retained data, and (AV6)–(AV7) give the counts and centered sum.

## 2026-12-13 04:28 UTC · Interval test with controlled completions

[170](results/170-intervals/proof.md), [whole-proof check](results/170-intervals/whole-proof-check.md), [manifest](checks/whole-proof-170.sha256). Assuming (UM1), (IB1) gives almost linear lower and upper interval bounds with a global cutoff, including (SW4) for the lower test. (IB9) gives the upper estimate for accepted tubes with exterior fixed, and a bounded deterministic list of pairs passing for every disjoint pair except on arbitrarily small error. The upper bound without a cutoff is not claimed.

## 2026-12-13 04:31 UTC · High rewards under finite moments

[171](results/171-rewards/proof.md), [whole-proof check](results/171-rewards/whole-proof-check.md), [manifest](checks/whole-proof-171.sha256). Conditional on (UM1), the high-reward construction of 92 §19 works for one or two tubes including two passing exteriors with a shared draw. (HR4) uses a moment above one uniform in the slice count by paying separately for the part containing the visits in each slice and for the remainders at their dyadic lengths.

## 2026-12-13 04:31 UTC · Separate logarithmic connection estimates

The direct (T3) and a sum of errors as in 106 are unsupported under (PP2). Logged in FAILED.md. The later forcing inequalities allow a general upper constant depending on $N$ since the large reward is chosen subsequently.

## 2026-12-13 04:34 UTC · Conditional connections and routes

[172](results/172-routes/proof.md), [whole-proof check](results/172-routes/whole-proof-check.md), [manifest](checks/whole-proof-172.sha256). Under (UM1), Lemma 1 gives conditional connections on a fresh region for an entire family of disjoint intervals and Theorem 2 gives the two prescribed routes with almost linear interval lower probability. The general constant $K_N$ in (CR1) may depend on $N$. The loss for a switch is obtained separately. The choices in 109 allow this since $F_0$ is fixed afterwards.

## 2026-12-13 04:38 UTC · Verification and the annular gap

[Preservation delta](preservation/C1-20261213-0435UTC-from-20261213-0259UTC.tar.gz) and base at 02:59 together verified 2,388 files, 82 new or changed, by checks/save-increment.py. The direct substitution of the polynomial tails in 104 fails at the union over random center locations. See FAILED.md.

## 2026-12-13 04:47 UTC · Deleting an internal layer

The proposed single run count had the wrong orientation and can repeat one extreme weight, recorded in FAILED.md. I will compare the two possible detours and count the occurrence of two large weights in the same narrow strip. The target is a uniform averaged moment of the change at the old end of (Y8).

## 2026-12-13 04:49 UTC · An averaged layer cost

[173](results/173-deletion/proof.md), [whole-proof check](results/173-deletion/whole-proof-check.md), [manifest](checks/whole-proof-173.sha256). In the full class (DL1) bounds the cost of deleting a single layer in every moment below $r/2$, averaged over the depth, both in stationarity and from an affine line at a fixed total duration. Two detours use disjoint parts of a horizontal run. This removes the growing old-end cost in stationary (Y8) of 156 at some duration in each dyadic range. It leaves (Y5) open for all ages.

## 2026-12-13 05:00 UTC · Two price comparisons

I recorded the saturation problem for a monotone common-station minimum and the sign problem when centering by the last left weight in FAILED.md. I will instead use the pure loss measure at all shifts to keep track of the selected layer of a deletion.

## 2026-12-13 05:03 UTC · Selecting the cost at a price level

[174](results/174-loss-levels/proof.md), [whole-proof check](results/174-loss-levels/whole-proof-check.md), [manifest](checks/whole-proof-174.sha256). The exact all-age representation (PL3) charges the positive gain at the single layer selected by (PL1). For nonnegative weights the event at zero shift is exactly a one-terminal deletion exceeding the level. For signed weights there is a one-terminal upper bound in (PL4). The power tail (PL6) in the two orientations would give $V(k)\le Ck$. (DL1) gives (PL5) only. The finite checks include cases showing the need for a correction for signed weights.

## 2026-12-13 05:10 UTC · Conditional sign and the deletion thresholds

After converting (PL7) to a clipped profile that pays a chosen maximum to one terminal, summation by parts leaves an oriented integral between two deletion scores. A Bernoulli perturbation with a common high site gives the wrong conditional sign. See FAILED.md. I will record the exact formula and account for common continuations.

## 2026-12-13 05:13 UTC · A clipped terminal and exchange of adjacent layers

[175](results/175-caps/proof.md), [whole-proof check](results/175-caps/whole-proof-check.md), [manifest](checks/whole-proof-175.sha256). Capping the second output gives (CP5) in one ordinary array. The signed sum (CP8) is equivalent to the second-moment bound for nonnegative weights, with necessary and sufficient versions for signed weights. The old endpoint has a bounded cost along a sequence by 173. One positive conditional example shows that the two-layer exchange has no general nonpositive sign, as recorded in FAILED.md.

## 2026-12-13 05:21 UTC · Spatial shifts of an input through a future slab

For the conditional problem 104,107 try to estimate the density of all earlier successful sources given deterministic later layers by integrating a pair of terminal values along translated stationary inputs. A one-sided large-error test at the selected ancestor has insufficient power, recorded in FAILED.md. I am writing the two-sided replacement with a comparison horizon bounded by $u^{4/3}$, then will handle moderate errors under (UM1) by local barrier tests.

## 2026-12-13 05:23 UTC · Large shift errors

[176](results/176-shift-large/proof.md), [whole-proof check](results/176-shift-large/whole-proof-check.md), [manifest](checks/whole-proof-176.sha256). An input shift of $l$ sites through the remaining ordinary layers has centered error with averaged tail at most $C u^{-2-\delta}$ at thresholds $Cu$, $u\ge l$. The two alternatives at distance $\lceil u^{4/3}\rceil$ require errors on disjoint sets of counted layers. No (UM1) for this part.

## 2026-12-13 05:27 UTC · Moderate shift errors and local tests

[177](results/177-shift-moderate/proof.md), [whole-proof check](results/177-shift-moderate/whole-proof-check.md), [manifest](checks/whole-proof-177.sha256). Assuming (UM1), (MS1) gives a diffusive moment above two for an arbitrary spatial shift of the inputs through ordinary future layers, averaged over depth. (MS2) counts local failed tests along a stationary path with cost a square root in probability. At the last crossing of either transverse threshold, the actual segment lies inside the test strip, so a leftmost strip comparison suffices.

## 2026-12-13 05:29 UTC · Short rectangles at old cuts

The direct union using (CM4) with one known small output window and variable initial bin has order one. See FAILED.md. Try to get terminal equality on a whole starting window using tilted stationary paths, a separated-cut test with (TL1), and the finite moment version of location on many deterministic annuli.

## 2026-12-13 05:30 UTC · Plan for the early side of (N2)

For $W_m\ll k$, replace the later layers leading to the two outputs in the area formula with independent copies on disjoint strips. The entire dyadic expansion should compare at a power by (MS1) and confinement in each of the constantly many translated inputs per expectation. With independent copies the cross integral is the one for the conditional mean profiles, which are spatially equivariant. On disjoint strips the left motion finishes before the right one. Thus the integral should give the variance increment of the conditional means up to a small error. Since the conditional variance removed is $O(W_m)$ by (CM1), averaging over separations in $[k/2,k]$ and (U5) should give the desired power for early displaced ages.

## 2026-12-13 05:31 UTC · Comparing the successful mass through an ordinary cut

[178](results/178-future-density/proof.md), [whole-proof check](results/178-future-density/whole-proof-check.md), [manifest](checks/whole-proof-178.sha256). (FDen3) gives the earlier-success density on later layers as a stationary input line integral. Assuming (UM1), its moment at order above one over layers and depths costs $C\log(2+k)$ by (FDen4) and 177. (FDen6) and (FDen7) compare the mass directly via rare events under ordinary inputs.

## 2026-12-13 05:33 UTC · Early exception at the natural age

[179](results/179-young-age/proof.md), [whole-proof check](results/179-young-age/whole-proof-check.md), [manifest](checks/whole-proof-179.sha256). Assuming (UM1), (YA1) proves the early exception in (N2), including at zero. Two disjoint strips permit independent continuations in (FDen7). The expected integral then gives a conditional mean variance increment up to a power error. Summing in separation and (U5) convert this to the recent mass bound.

## 2026-12-13 05:34 UTC · Preservation base

The 0435 delta is not a full archive. I am using the 0259 base for the new increment, as recorded in FAILED.md.

## 2026-12-13 05:34 UTC · Archive verified

The [0534 delta](preservation/C1-20261213-0534UTC-from-20261213-0259UTC.tar.gz) and complete 0259 base verified all 2,417 files through stage 179, including 111 updated records.

## 2026-12-13 05:36 UTC · Deterministic origins

[180](results/180-annuli/proof.md), [whole-proof check](results/180-annuli/whole-proof-check.md), [manifest](checks/whole-proof-180.sha256). Under (UM1), (An1) controls the locations at all but a small fraction of levels starting at a deterministic vertex in either time direction. The annulus tests have an exponential tail in their level gap by (CM6), and $J=3/2$ suffices to absorb the displacement. This supplies a power for logarithmic bands.

## 2026-12-13 05:40 UTC · Late age and equality of terminal increments

[181](results/181-old-age/proof.md), [whole-proof check](results/181-old-age/whole-proof-check.md), [manifest](checks/whole-proof-181.sha256). Assuming (UM1), a single terminal increment holds on a whole interval of distant starts off a power error (OA1). The tilted paths meet by 180, 166 and a two-list short interval test. (FDen6) gives the old mass power (OA2). Thus both age bounds in (N2) of 107 are now proved conditionally.

## 2026-12-13 05:41 UTC · A way to control the spatial position without testing the source layer

For a positive peak at station $i$ of age $s<\tau$ use $b_{s+1}$ under that conditioned layer. Couple to the ordinary weight there conditioned below a fixed threshold. The increasing replacement adds one candidate maximum from two adjacent inputs. Its shifts and variation still satisfy (FDen5). In (FDen4) center at the deterministic affine outputs for the fixed lists and take $M\asymp N+k$ to pay no dependence on peak size. Sum over $s$ and over $O(W_T)$ stations at each age. This should restore the original upper peak order times a logarithm under the successful measure in all later layers. For a left source much farther left than $-L W_T$ in the moving frame, compare its continuation to terminal zero with one to $a=-\lfloor L W_T\rfloor$ by crossing from a station near the line of $a$. This forces a large centered $Q_a-Q_0$ unless the continuation upper bound fails or a lower route fails. Use several disjoint routes from the cut to age $T/2$ plus (FDen2) at that fixed later cut. Bound the terminal event via (U2) at station 0 with a product of increasing functions of $Q_a-Q_0$ and $Q_k-Q_0$, the second nonpositive. Both displaced terms have good sign. Use the dyadic expansion of 178 to exploit the low probability of the first test on ordinary profiles.

## 2026-12-13 05:43 UTC · Positive peaks in the later layers

[182](results/182-later-peaks/proof.md), [whole-proof check](results/182-later-peaks/whole-proof-check.md), [manifest](checks/whole-proof-182.sha256). Under (UM1), (LP2) transfers the upper peak bound to the successful measure for weights strictly later than the source, with just a logarithm. Conditioning the first arriving layer upward adds the larger of two fixed input heights to each list, and centering by the affine output removes the size of the new offset.

## 2026-12-13 05:44 UTC · Three terminal sites

[183](results/183-terminal-tail/proof.md), [whole-proof check](results/183-terminal-tail/whole-proof-check.md), [manifest](checks/whole-proof-183.sha256). Under (UM1) the successful measure of a terminal difference above $u$ times the square root of the full span of three sites is at most $C\log(2+\mathrm{span})u^{-(p-2)}$ for $p>4$. The product test in (U2) chooses a primitive so both displaced terms have the same sign.

## 2026-12-13 05:46 UTC · Natural age and position

[184](results/184-natural-position/proof.md), [whole-proof check](results/184-natural-position/whole-proof-check.md), [manifest](checks/whole-proof-184.sha256). Under (UM1), (NP2) now gives all of (N2) in 107, including both ages and spatial location, in both measures. (NP1) also controls every terminal arm. Upper scores use 182 strictly after the source, lower trials use disjoint strips and (FDen2), and a remote station forces a large gap at a deterministic terminal by crossing, handled by 183.

## 2026-12-13 05:58 UTC · Counting middle stations does not by itself count altered sources

Distinct middle stations of ordinary leftmost geodesics can be counted by two ordinary disjoint counts. If the source is changed, a path before it and a path after it are ordinary on their own intervals, but two changes can involve different times, parents and rewards. Meeting on both sides does not then force equality between the meetings. Even a bounded list of possible incoming stations from a buffer would depend on part of the very slab tested in (TL1) of 162. One cannot insert such a station as an independent deterministic seed in that estimate. I will use many alternative starts on disjoint earlier intervals instead.

## 2026-12-13 05:58 UTC · Suppressing all extreme endpoints by a volume bound before curvature is known

The estimate $m(d,h)\ge c h^2$ in (UM2) allows $TW$ of order $A^6$. The moment assumption alone then gives no vanishing union bound for negative costs above order $A$ at all possible end sites of the lower test in (E6) of 104 when $5<r<6$. If trying to bootstrap $m(d,h)\ge c_1 h^{1+\epsilon}$ by the same method, the old estimate reaches only $A\lesssim c_1^{-1/(1-\epsilon)}$. To make $c_1^{-1}A^{5+\epsilon-r}$ small requires $A\gg c_1^{-1/(r-5-\epsilon)}$ for $0<\epsilon<r-5$. The required start can lie well beyond the range already controlled. This argument does not establish failure of (UM1) or rule out other estimates of the actual volume.

## 2026-12-13 05:59 UTC · Counting middle stations

[185](results/185-middle-stations/proof.md), [whole-proof check](results/185-middle-stations/whole-proof-check.md), [manifest](checks/whole-proof-185.sha256). The number of distinct stations at a middle cut used by any family of ordinary leftmost geodesics is bounded by the product of the two disjoint counts (MC1), deterministically. For all paths confined to a fixed slab window the count and the number of restrictions between interior cuts have all finite moments under (UM1), by subdivision of each buffer.

## 2026-12-13 06:02 UTC · Alternative starts with arbitrary rewards

[186](results/186-free-continuations/proof.md), [whole-proof check](results/186-free-continuations/whole-proof-check.md), [manifest](checks/whole-proof-186.sha256). Under (UM1), (FS1) supplies a cut among $O_K(M)$ deterministic choices with all nearby seeds within $c_K W/M$ meeting any confined common optimizer, except for $O_K(M^{-K})$. Competitors and terminal data can be arbitrarily far away. The reward lists are fixed independently of the tested slab. (FS2) uses the reversed stationary tilt, then (GT2) and subdivision amplify 166.

## 2026-12-13 06:05 UTC · An arbitrary incoming path

[187](results/187-incoming-path/proof.md), [whole-proof check](results/187-incoming-path/whole-proof-check.md), [manifest](checks/whole-proof-187.sha256). Under (UM1), (IP1) bounds the ordinary probability and displaced mass with **any** seed having a common confined prefix to two separated lists. This includes the linear small-interval estimate, arbitrary incoming profiles and all maximizing paths at ties. The total bound has polynomial dependence on the width and inverse buffer fraction. (IP3) puts a geometric cost on preceding failed attempts using 186 before the independent seed averages in 162.

## 2026-12-13 06:07 UTC · Exterior upper estimates

[188](results/188-exterior-upper/proof.md), [whole-proof check](results/188-exterior-upper/whole-proof-check.md), [manifest](checks/whole-proof-188.sha256). Under (UM1) the fixed-exterior (E2)–(E3) are now proved for confined arms (EU1), including at zero. The losses from all additional tests have arbitrary inverse power. Side-restricted barriers in the completed array preserve even a wrong mark, so original confined witnesses and 187 suffice. No all-times lower regularity is used for these upper estimates.

## 2026-12-13 06:15 UTC · Charging a large mark at the source by small-window coalescence

For an ordinary designated site the additivity test (OA1) can make a branch from two neighboring inputs unlikely. The displaced marks are paid by the width of a price interval at each interface change. Summing the adjacent differences can give the whole oscillation, of order $A$, even if only a small fraction of adjacent pairs have nonzero difference. In (LM8) this allows total area of order $A^2$ at one depth. In a natural band the positive tail estimate (PP1) only gives $T A^2\mathbb P(W>cA)=O(1)$, with no power saving. Ignoring this weighting or multiplying (LM8) by a fixed-site coalescence probability is unjustified.

## 2026-12-13 06:15 UTC · Independent row lifts in the multiplicity test for heavy tails

For nonnegative weights the row comparison conditioned on a fixed nonnegative lift $S$ gives $B(u-S)B(v)-B(u+v)$ at positive $u,v$, with $B$ the survival probability. At $u=v\to\infty$ for a Pareto tail the ratio $B(2u)/B(u)$ stays away from zero. Averaging $B(u-S)$ over any independent finite lift gives a limit of zero by dominated convergence. Even if the test factor were unchanged by this lift, the averaged multiplicity would have the wrong sign. Earlier competitors in fact also change.

## 2026-12-13 06:15 UTC · Using the simultaneous spatial modulus at one fixed station pair

For the shifted location of a high weight, (CM14) alone loses $(W/l)^{1/p}$ on an increment of length $l$. In the bracket proof with a prescribed pair the stationary part loses no such factor. But using just the third norm of the maximum kernel at the last failure still costs $A T^{-p/12}$ at second norm, which need not be bounded under (G2) for small $\xi$ and $p$ near four. Use an absolute cost bound of order $T$ plus the separate large-deviation tail on the last event.

## 2026-12-13 06:18 UTC · One exceptional weight before the source

[189](results/189-one-peak/proof.md), [whole-proof check](results/189-one-peak/whole-proof-check.md), [manifest](checks/whole-proof-189.sha256). Under (UM1), at deterministic ages and positions in a moving window with $k\le L W_T$, (EP1) sums over weights strictly earlier than the source. The mass for any one-site condition costs the product-law union bound times $C L^P\log T$. Two ordered translations move the distinguished site. (EP2) gives a fixed-pair kernel increment moment above two at the square root of the endpoint shift.

## 2026-12-13 06:22 UTC · Both tails through the moving window

[190](results/190-both-tails/proof.md), [whole-proof check](results/190-both-tails/whole-proof-check.md), [manifest](checks/whole-proof-190.sha256). Under (UM1), (BT1) covers both tails before, on and after the source. With the additional (VS1), (BT3) excludes all weights and marks larger in magnitude than $k^{1/2-\chi}$ in the deterministic window of width $k^{1+\chi}$ and duration $t_* k^\chi$ with polynomially small loss under both experiments. (VS1) follows under (UM1) for $r>6$.

## 2026-12-13 06:22 UTC · Manifest order

I linked the new stage 190 checksum file from the checkpoint before running checks/check-general.py. The script checks all links before creating a new manifest, so the first run refused the missing file. I temporarily omitted just that new link for the creation pass, restored the checkpoint, and verified all links and checksums. Create new manifests before linking them.

## 2026-12-13 06:24 UTC · Tracing the common ancestry through the marked source

[191](results/191-through-source/proof.md), [whole-proof check](results/191-through-source/whole-proof-check.md), [manifest](checks/whole-proof-191.sha256). Under (UM1) and (VS1), (CS1) extends the $k^{1+\eta}$ position control to the common ancestry past the source. At a first exit exchange with a trial to an auxiliary terminal on the appropriate side of the alteration. (TT1) rules out the resulting difference in displaced terminal heights.

## 2026-12-13 06:28 UTC · Confinement frequency on a logarithmic band of near-natural ages

[192](results/192-near-age-arms/proof.md), [whole-proof check](results/192-near-age-arms/whole-proof-check.md), [manifest](checks/whole-proof-192.sha256). (NA1) gives (EU1) frequency under (UM1) and (VS1) for $t_* k^{-g}\le T\le t_* k^{-b}$ with $0<b<g/2$ small. Thus (EU2) applies there. The extra loss after (CS1) and (BT3) can have arbitrary power. Use tilted comparisons with independent lower trials, a restricted strip and two initial annuli extended to time zero.

## 2026-12-13 06:34 UTC · Changing the source transition at terminal cost below the band scales

[193](results/193-change-layer/proof.md), [whole-proof check](results/193-change-layer/whole-proof-check.md), [manifest](checks/whole-proof-193.sha256). (CH1) compares a modified layer with the actual base graph at a fixed terminal for the ordinary law (all tested ages) or the displaced measure (its own age). The cost $k^{1/2-\chi/4}$ is below the height scale in (NA1). The proof uses a common parent and a short continuation from its alternate child. (CH6) excludes gains from remote candidates.

## 2026-12-13 06:36 UTC · Deleting paths outside the large strip in the area comparison

(CS1) confines the terminal ancestries with polynomial loss under the successful-source measure. This does not justify defining all experiments by deleting paths outside the same strip. A pair that was unsuccessful can become successful when competing paths are deleted. No bound on the added mass follows from a high-probability statement under the original measure. For the fixed-exterior resampling comparison I need a pathwise reason that the removed excursions cannot compete, even with a different filling. I will use maximizers to remote auxiliary terminals.

[Attempt record](results/191-through-source/proof.md)

## 2026-12-13 06:36 UTC · Using the fine-band density bound without changing its numerator

The crude bound $b(h)\le C T^2$ of 113 gives a large power of $k$ on every level of (NA1), where $T$ is still close in power to $t_*$. With this power in (C9) the gain in (C14) need not dominate even as $p$ decreases to one, since both exponents contain $p-1$. Instead use only the mass on realizations passing (EU2) at a suitable finer level. This bounds the numerator by a constant. A sum over the finer levels costs just a logarithm.

[Attempt record](results/113-comparison/proof.md)

## 2026-12-13 06:39 UTC · Remote optimal paths as barriers against arbitrary new fillings

[194](results/194-ordinary-barriers/proof.md), [whole-proof check](results/194-ordinary-barriers/whole-proof-check.md), [manifest](checks/whole-proof-194.sha256). (BA2) gives remote exterior paths that strictly beat every excursion past $7M$ between inner contacts, even after arbitrary new box fillings and both new marks. This uses (CH1) and all optimizers at auxiliary terminals. Placeholder options for displaced replacements are required only under the ordinary old law. The working plan is [here](checks/near-band-plan.md).

## 2026-12-13 06:42 UTC · Joint cutoff and confined lower deviation

[195](results/195-cutoff-lower/proof.md), [whole-proof check](results/195-cutoff-lower/whole-proof-check.md), [manifest](checks/whole-proof-195.sha256). For an absolute cutoff $U$ the probability of a confined lower deviation above $z A_T$ together with all strip weights of magnitude at most $U$ is bounded by $C\exp(-c\min(z,z A_T/(U T^\epsilon))^\theta)$ under (UM1). This follows from the two alternatives of the 146 recursion.

## 2026-12-13 06:45 UTC · Simultaneous slab estimates with interior resampling

[196](results/196-slab-tests/proof.md), [whole-proof check](results/196-slab-tests/whole-proof-check.md), [manifest](checks/whole-proof-196.sha256). (LT1) and (LT2) give the local upper bound with a diameter penalty and confined lower connections between arbitrary cuts separated by a fixed fraction of $T$. They hold frequently on (NA1), on actual arrays and with high probability on new interior draws. The proof groups dyadic links by time annuli and treats the shortest endpoints by extension.

## 2026-12-13 06:46 UTC · Multiline formula in 196 passed a delimiter count after replacement

The notation cleanup at (LT3) used a JavaScript replacement string, which converted both double-dollar delimiters to single dollars. The check for an even display count missed a pair. I preserved the original text and checksum file in checks/versions/196-display, corrected just those two delimiters, and rechecked the updated stage 196 checksum file before generating 197. The inequality and proof are unchanged.

[Attempt record](results/196-slab-tests/proof.md)

## 2026-12-13 06:47 UTC · Changes of slack and intervals at fixed finer exteriors

[197](results/197-slack-band/proof.md), [whole-proof check](results/197-slack-band/whole-proof-check.md), [manifest](checks/whole-proof-197.sha256). (SB3) transfers the sum over changes in continuation slacks to the band (NA1), using (IB9). (SB4) supplies (U2),(U3) of 110 for the two measures including at zero slope. The formula delimiters of (LT3) were corrected in 196 with the initial version saved.

## 2026-12-13 06:49 UTC · Old input and continuation prices and a forced meeting

[198](results/198-price-meeting/proof.md), [whole-proof check](results/198-price-meeting/whole-proof-check.md), [manifest](checks/whole-proof-198.sha256). (PM1) bounds both prices by lower connections to the two common time cuts and the terminal estimates of 194. (PM2) confines optimizing contact portions under arbitrary new fillings. (PM3) forces a central meeting in a common region with positive probability, including ties, using 161, 171 and 172.

## 2026-12-13 06:54 UTC · A lower probability at the old bracket and a common prefix for aligned histories

[199](results/199-fresh-bracket/proof.md), [whole-proof check](results/199-fresh-bracket/whole-proof-check.md), [manifest](checks/whole-proof-199.sha256). (FB1) proves the ordinary fresh lower probability in the old continuation bracket. (FB3)–(FB8) give the shared prefix and terminal comparison including arbitrary hidden fillings and marks for aligned ordinary-witness histories. Tested intervals use ordinary disjoint layers and the inside comparison uses 194.

## 2026-12-13 06:56 UTC · Ordinary visibility and positive continuation gaps on the near-age progression

[200](results/200-positive-gap/proof.md), [whole-proof check](results/200-positive-gap/whole-proof-check.md), [manifest](checks/whole-proof-200.sha256). Ordinary upper events are visible after a fixed number of refinements by (VG2). (VG1) gives a positive normalized continuation gap on most ordinary levels in the shorter band. Both experiments avoid the cap on passing levels. This gives the gap inputs of 111, including zero slope.

## 2026-12-13 06:59 UTC · Full hidden integrals in the overlap of two ordinary qualifying histories

[201](results/201-aligned-overlap/proof.md), [whole-proof check](results/201-aligned-overlap/whole-proof-check.md), [manifest](checks/whole-proof-201.sha256). (AO1) gives the first-absolute-moment overlap estimate of 112 for two aligned histories with ordinary passing witnesses. (AO2) works for arbitrary hidden data on each reference test via (SL8) on a fixed finite collection of cuts. (AO3) then identifies the full densities on a shared part of the refinement.

## 2026-12-13 07:03 UTC · Comparison on the principal reports by growth with exponent close to one

[202](results/202-principal-reports/proof.md), [whole-proof check](results/202-principal-reports/whole-proof-check.md), [manifest](checks/whole-proof-202.sha256). (PR1) proves power convergence of $q_k$ and comparison on common bounded first report tests under (UM1),(VS1). The fine levels control the restricted displaced density.

## 2026-12-13 07:06 UTC · A terminal window at the first principal report

[203](results/203-terminal-window/proof.md), [whole-proof check](results/203-terminal-window/whole-proof-check.md), [manifest](checks/whole-proof-203.sha256). (TW1) extends (PR1) to terminal tests supported in a window of radius $k^{1+\epsilon_0}$. Order at two extreme terminals and a segment replacement on two fixed cuts avoid a loss from summing over all the intermediate terminals.

## 2026-12-13 07:08 UTC · Brownian theorem under (UM1),(VS1), including slope zero

[204](results/204-conditional-brownian/proof.md), [whole-proof check](results/204-conditional-brownian/whole-proof-check.md), [manifest](checks/whole-proof-204.sha256). (CB1) now implies the full joint Brownian conclusion, including positivity at zero and variance estimates, with only a finite weight moment $r>5$. For $r>6$ only the first hypothesis (UM1) is needed. (CB9) gives a power error on several smooth averages.

## 2026-12-13 07:09 UTC · Direct choice of drift cutoff in 116 with finite moments

In (F8) the stationary profile tail now bounds the loss of restricting starting sites to $R W$ by $C R^{1-p/2}$ with $p$ only slightly above four. Using (F9) as stated with the bound of order $R^2$ for the third derivative, an increment $u=Ah$ requires $R^2 u\ll1$ and $R^{1-p/2}/u^2\ll1$ simultaneously. This does not follow in the available range of $p$. The old step of choosing an arbitrarily large tail exponent after $R=A^\beta$ is unjustified. I will use localization of changes of the maximizing location in computing derivative differences instead.

[Attempt record](results/116-drift/proof.md)

## 2026-12-13 07:10 UTC · Uniform derivative bounds from changes of the Brownian optimizer

[205](results/205-local-drift/proof.md), [whole-proof check](results/205-local-drift/whole-proof-check.md), [manifest](checks/whole-proof-205.sha256). (LD1) gives positive Hölder curvature of $b$ and $m(d,h)\asymp h$ locally under (CB1). The derivative bound sums changes of the Brownian optimizer over doubling windows. This works with the finite-order tails.

## 2026-12-13 07:23 UTC · Centering the seam by the full preceding vertical increment and imposing a one-step convex order

Subtracting $N_x=H_x(1)-H_x(0)$ in the advanced half when expanding one more layer cancels the central branch discrepancy in (EL7). For the comparison at the next seam this exposes a comparison between $X=P_i(t)-N_i(t)$ and $Y=P_i(t-1)-N_i(t)$ at a single neighbor, where $P_i(t)=H_{i+1}(t+1)-H_i(t)$ and $N_i(t)=H_i(t+1)-H_i(t)$. They need not be ordered by the local algebra. In fact $P_i(t)=P_i(t-1)-\min(P_i(t-1),N_i(t-1))+W_{i+1}(t+1)$, so even the difference of stationary second moments is twice a covariance with the removed minimum. Fresh noise alone does not determine this covariance. The finite-ring [diagnostic](checks/seam-gauge.py) at slope zero gives negative differences for uniform weights and positive ones for a Pareto exponent of 5.1, also for the call at 0.5 in [the output](checks/seam-gauge.txt). These numerical results do not disprove the infinite-volume order. I have no valid uniform sign to justify the proposed step.

## 2026-12-13 07:27 UTC · Second difference comparison from one spread estimate

[206](results/206-single-radius/proof.md), [whole-proof check](results/206-single-radius/whole-proof-check.md), [manifest](checks/whole-proof-206.sha256). Under (UM1), a single instance of $m(d,h)\ge h^{r-4-\delta}$ gives a power comparison of the symmetric second differences over $[h/4,4h]$. This uses no limiting diffusivity as input.

## 2026-12-13 07:28 UTC · Propagation from one radius and the exceptional directions under (UM1)

[207](results/207-regular-labels/proof.md), [whole-proof check](results/207-regular-labels/whole-proof-check.md), [manifest](checks/whole-proof-207.sha256). Under (UM1) alone, $b$ is locally $C^{2,\eta}$ and the full Brownian theorem holds off the labels where $b''=0$. Their image in direction coordinates has dimension at most $1/(r-4)$ and is empty when $r>6$. A single sufficiently small passing radius in (SR1) excludes its label from the exceptional set.

## 2026-12-13 07:39 UTC · Stationary flux and the ordered pair of slope intervals

[208](results/208-slope-collisions/proof.md), [whole-proof check](results/208-slope-collisions/whole-proof-check.md), [manifest](checks/whole-proof-208.sha256). The expected product of incoming masses of two ordered slope intervals is exactly their length product times the difference of their average velocities. For adjacent equal intervals it is $h$ times the second difference of $b$. The same rate counts meetings of transported levels and gives (SC7)–(SC9).

## 2026-12-13 07:43 UTC · Selected heights and uniform local Palm moments

[209](results/209-selected-level/proof.md), [whole-proof check](results/209-selected-level/whole-proof-check.md), [manifest](checks/whole-proof-209.sha256). Under the level sampling of 208 both selected height changes have their plane means on the indicated side of the slope. The two selected arrivals are independent fresh weights at each step. The stationarity of the selected field transfers simultaneous ordinary estimates to the level, giving (SL3)–(SL8) uniformly even for arbitrarily short sampling intervals.

## 2026-12-13 07:46 UTC · Independence of the right profile after selecting a lower slope

Even in a product example one cannot discard the effect of the move selection. For $I\le e$ in the sense $\sup I\le e$, (SC4) gives $\mathbb E[D_0(I)p_1^e]/\mathbb E D_0(I)=P(e)+(1-v_I)N(e)/v_I>P(e)$. Thus the profile just to the right of a moving lower level is biased. The two fresh weights in (SL1) are independent of that selection, but the profile entering the step need not be. I also checked right block sums on finite rings by [this diagnostic](checks/level-cov.cpp), with [outputs](checks/level-cov.txt) for arguments 8192 7200 0 5. Columns after JZ are the products of the centered right sum with $S_0(I)/|I|$, then with $M_0(I)/|I|$ (the original heading 'conditional' is a shorthand, the $S$ columns are unnormalized by the probability of a stay). Bias grows at short separations near the tested slope, with both signs seen for wider slope separations. This is finite-time evidence only. The first combined invocation was blocked because it included forced binary cleanup. Recompiling and running without that clause succeeded.

[Attempt record](results/209-selected-level/proof.md)

## 2026-12-13 07:51 UTC · Ordered mixed-slope covariance with a power of the spatial gap

[210](results/210-diverging-blocks/proof.md), [whole-proof check](results/210-diverging-blocks/whole-proof-check.md), [manifest](checks/whole-proof-210.sha256). For two blocks whose labels are strictly increasing in spatial order, the covariance of Lipschitz functions is $O_\epsilon((1+g)^{5-r+\epsilon})$ uniformly in the block lengths at gap $g$. At one label (DB8) identifies $q_{k+1}$ up to bounded error with the deficit from the mean product of two masses of adjacent slope intervals in 208.

## 2026-12-13 07:55 UTC · Two occupation formulas for the shared endpoint

[211](results/211-pair-occupation/proof.md), [whole-proof check](results/211-pair-occupation/whole-proof-check.md), [manifest](checks/whole-proof-211.sha256). The product in (DB8) is exactly a past occupation of the two levels at a first meeting. It is also the expected loss $c\,\mathbb E_{I\cup L}(F_0-F_k)$ under sampling of one level of the two outer slopes. Both count representations have the correct leading order. A bounded error from below is still missing.

## 2026-12-13 08:02 UTC · A strict power improvement of the contact spread under (UM1)

[212](results/212-orthogonal-strips/proof.md), [whole-proof check](results/212-orthogonal-strips/whole-proof-check.md), [manifest](checks/whole-proof-212.sha256). Orthogonal tests on separated time scales give $R_h/R_T\le C(h/T)^\eta$ for $R_T=A_T^4/T$ under (UM1). Hence $m(d,u)\ge c u^{2-\delta}$ with some locally uniform $\delta>0$. This removes the volume hypothesis even at a finite sixth moment under (UM1), and below six where $r>6-\delta$.

## 2026-12-13 08:05 UTC · Identifying a transported level with the boundary of terminal preferences

For $I=(a,b]$ use the level measure of 209. At time zero let $G=H_1^b-u-H_0^a$. On a stay at station zero we have $G>0$ up to null sets. At the next cut give terminal 1 price $\lambda=H_0^a(1)-(H_1^b(1)-u)$. The predecessor at zero then compares the two fresh scores $W_0(1)$ and $W_1(1)+\lambda$. Their difference is $G-n_{-1}^a(0)$, which can be negative. Indeed the stay has positive probability $1-v_I$. With input profiles pinned one layer earlier the stay levels and their $G$ values are independent of $W_{-1}(0)$. For an unbounded upper tail this weight can make $n_{-1}^a(0)>G$ with positive conditional probability. Thus the terminal preference boundary moves to $-1$ going back a step although the level was at zero. A direct use of the level stationarity to sample the price boundary in 150 or 174 is invalid.

[Attempt record](results/209-selected-level/proof.md)

## 2026-12-13 08:15 UTC · Using just the second moment in the two-window proof

At exponent two the dyadic maximum estimate (UM3) costs $O(\sqrt k)$ at each depth, hence this proof loses a logarithm. Even if the maximal estimate held, the location error of (UM6) at $R\asymp u/h$ yields only the bound $C/(hu)$, whose integral diverges at infinity. The centering and first moment step for (UM4) does not follow.

[Attempt record](results/139-one-moment/proof.md)

## 2026-12-13 08:16 UTC · Bounding a running maximum by summing the shift formula

In (U2) test the increment at $i$ against the maximum of the centered profile before $i$, relative to the initial pin. The derivative selects a maximizing station $l<i$ under the displaced measure. On a left winner interval of length $a$ and a right one of length $b$, the count of pairs at any fixed lag is at most $\min(a,b)$. A running maximum may select the same $l$ throughout the right interval, charging $b$ positions even for $a=1$. Thus a bound on each fixed-lag $q_k$ does not directly control the sum at selected lags by this counting argument.

[Attempt record](results/94-rectangles/proof.md)

## 2026-12-13 08:16 UTC · Increment verified

`preservation/C1-20261213-0816UTC-from-20261213-0259UTC.tar.gz` through 212 and first 08:05 failure. Checked full reconstruction of 2557 files from source, 252 new/changed.

## 2026-12-13 08:19 UTC · Passage bounds from a spatial moment of variable power

[213](results/213-enlarged-scales/proof.md), [whole-proof check](results/213-enlarged-scales/whole-proof-check.md), [manifest](checks/whole-proof-213.sha256). Under doubling (ES1) and $\|Z_k\|_p\le B k^\beta$ locally, $p(1-\beta)>1$, the enlarged scales $A=B W^\beta$, $T=W/m(d,A/W)$ have a uniform upper tail of exponent $8/3$ and lower confinement error with exponent above one. This includes the dependence on shrinking label margins and growing $B$.

## 2026-12-13 08:20 UTC · Affine height estimates independent of the spatial moment constant

[214](results/214-affine-scales/proof.md), [whole-proof check](results/214-affine-scales/whole-proof-check.md), [manifest](checks/whole-proof-214.sha256). The confined lower costs and centered affine heights cost $C s^{-\nu-1} A_T$ in $L^{5/2}$ under 213. The induction has a base uniform over both the label margin $s$ and the input constant $B$.

## 2026-12-13 08:22 UTC · A purely second-moment and spread criterion for (UM1)

[215](results/215-variance-doubling/proof.md), [whole-proof check](results/215-variance-doubling/whole-proof-check.md), [manifest](checks/whole-proof-215.sha256). (UM1) is equivalent to (VD1), namely $V_d(k)\le C k$ and $m(d,2h)\le C m(d,h)$ locally uniformly. The sublinear-threshold estimate (VD2) holds unconditionally. The converse in this criterion uses 213–214 and a repeated exponent improvement with summable losses of label margin.

## 2026-12-13 08:30 UTC · Dropping doubling in (VD5) while keeping the four fixed tilts

The lower time check $T\ge T_0$ uses only inclusion of the middle interval. The upper width check needs $m(\ell,h)/m_1=O(1)$ when the natural radius at width $k$ is near $h$. A lower power for every interval does not give that. For instance a decreasing continuous velocity with speed density $|x|^2$ on the negative side of zero and $1$ on the positive side has a cubic lower mass bound on a small compact but the ratio diverges at $d=-2h,\ell=d+3h$. This is a test of the implications for measures, not an asserted LPP velocity. Increasing the comparison time alone makes the affine height bound larger.

[Attempt record](results/215-variance-doubling/proof.md)

## 2026-12-13 08:30 UTC · Forcing a near contact to win by a steeper stationary left profile

The best left-restricted score at the cut of age $m$ in the price experiment is nonincreasing with age if evaluated from any stationary profile at label $e>d$, pinned at the left terminal. Forcing a win near the right end of the left interval by this tilt has a cost. At a station $i=-v(d)m+O(1)$, the expectation of the difference of the two profiles pinned at the terminal is $-m[b(e)-b(d)+(e-d)v(d)]+O(1)$, strictly decreasing to $-\infty$ for each fixed $e>d$. A fixed bonus does not uniformly restore the contact. Repinning at the moving boundary does not keep the comparison monotone. The relative height $H^e-H^d$ there changes from one step to the next by minus the moving mass or by the staying mass of (SC5) in the forward orientation, with the choice depending on boundary motion.

[Attempt record](results/208-slope-collisions/proof.md)

## 2026-12-13 08:39 UTC · Extending the row sweep below the lower support

The zero-area strip of the shifted row proof fails for weights unbounded below. Write $c=y_r,\ H=h_{r+1},\ b=\max(c,H)$ and $w,U$ for fresh weights. At $c<x<b=H$ the oriented sweep includes
$E[1_{w\ge x-b}(1_{z\le b+U}-1_{z\le b+w})]$.
For $z\ge x$ this is $-P(w<x-b)P(U\ge z-b)$, strictly negative with both tails present. Shifting by a fixed constant cannot remove that term. This precludes the proposed direct reuse of the bounded row proof for two unbounded tails.

## 2026-12-13 08:43 UTC · Variance contraction by alternating new rows and columns

Even granting an order $n$ conditional variance bound after exposing a strip, the conditional mean over $n$ new columns still sees a vertical input over a length about $n(1-v)/v$. Reflecting to treat this input multiplies the required length by $v/(1-v)$ again. The lengths do not contract. No strict contraction of the fluctuations of the conditional mean was proved either.

## 2026-12-13 08:53 UTC · Tilted comparisons in outer half-spaces

[216](results/216-side-comparisons/proof.md), [whole-proof check](results/216-side-comparisons/whole-proof-check.md), [manifest](checks/whole-proof-216.sha256). Under (UM1) alone (SX2) uses a half-space disjoint from the starting vertex instead of a mesh over later intercepts. A failure needs one large weight (SX3) away from the center or a local event of stretched exponentially small probability. (SX6) confines the path from a single origin by these tests.

## 2026-12-13 08:56 UTC · Weight tail versus the number of possible fine cells

[217](results/217-volume-count/proof.md), [whole-proof check](results/217-volume-count/whole-proof-check.md), [manifest](checks/whole-proof-217.sha256). In the product law the large-weight cost for lost scales beats the ratio of volumes of possible center cells. This gives a positive proportion of confined scales uniformly in the origin, via (VC2)–(VC4), under (UM1) alone.

## 2026-12-13 08:58 UTC · Transfer of positive confinement frequency to successful sources

[218](results/218-positive-frequency/proof.md), [whole-proof check](results/218-positive-frequency/whole-proof-check.md), [manifest](checks/whole-proof-218.sha256). Under (UM1) alone, at a positive proportion of near-age levels in a full band, both experiments satisfy the three-path confinement (EU1) and the report tests (EU2). The count uses (VC3) in a finer cell, where the full displaced integral over passing outcomes is bounded.

## 2026-12-13 08:56 UTC · Arbitrary small loss by a single union over the fine cells

The product of weight bounds in (VC8) decays as $2^{-(1+\gamma)u}$ for a lost log volume $u$, with a small error in the exponent. At the finest cells the union costs $2^{\mathcal H(m,n)}$. If only a small proportion of the levels failed, $u$ may be below $\mathcal H(m,n)/(1+\gamma)$ and this union gives no saving. The proved replacement is a positive proportion of passing levels.

[Attempt record](results/217-volume-count/proof.md)

## 2026-12-13 09:00 UTC · Using a rare pair of disjoint paths to discard large integrating marks

For a prescribed ordinary weight the cost of two disjoint continuations from a small cell can multiply its tail probability, since the event can use only later layers. For the integrating marks the per-age bound (LM4) already sums all source locations. Splitting into small cells to test the two paths loses the number of possible cells. In the price representation, the length of the allowed price interval at a source is a neighboring difference of continuations, so the sum across source positions can stay of order the full oscillation even if only a small fraction of positions allow two disjoint paths. The fork probability alone gives no gain on (LM4).

[Attempt record](results/131-large-marks/proof.md)

## 2026-12-13 09:03 UTC · Disjoint outgoing paths from a prescribed small window

[219](results/219-two-continuations/proof.md), [whole-proof check](results/219-two-continuations/whole-proof-check.md), [manifest](checks/whole-proof-219.sha256). (TC1) gives a common vertex for all leftmost geodesics from a small deterministic window to a large final window with high probability. (TC3) uses only the later product layers at a prescribed cut.

## 2026-12-13 09:05 UTC · Positive background peaks near an actual center

[220](results/220-central-peaks/proof.md), [whole-proof check](results/220-central-peaks/whole-proof-check.md), [manifest](checks/whole-proof-220.sha256). Under (UM1), for every fixed exponent loss in the size of a box about the actual center a smaller positive power is saved on the largest positive background weight relative to $\sqrt k$. For earlier sites visited by the common path, (TL1) applies after averaging over the positions of a single seed. This does not show a cutoff below the height scale of that box.

## 2026-12-13 09:10 UTC · A weighted upper-tail sum from ordinary gaps

[221](results/221-gap-pressure/proof.md), [whole-proof check](results/221-gap-pressure/whole-proof-check.md), [manifest](checks/whole-proof-221.sha256). The single-age price representation, the averaged input shift and tests strictly after an ordinary meeting give the weighted sum (GP1) under (UM1). A lower bound on the frequency of positive normalized gaps would now control the large-weight intensities across scales.

## 2026-12-13 09:12 UTC · Charging the two directions of lost scales separately to the same weight

In log width, take a site at radius $R$ with height of order $\sqrt{R D}$. It can obstruct a small-tilt comparison below this radius at width $R/D$, since the required height there has order $D\sqrt{R/D}$. The same site is above the nominal height all the way up to width $RD$. The cost from the tail and the smaller time window in (VC6) is not the product of costs for the two intervals. Treating both effects as independent would count the large value twice. This blocks a direct extension of (VC2) to center-crossing upper-score tests.

[Attempt record](results/217-volume-count/proof.md)

## 2026-12-13 09:16 UTC · Preservation

Verified preservation/C1-20261213-0915UTC-from-20261213-0259UTC.tar.gz through 221 against the base archive, 2593 files including 288 new or changed. SHA-256 d00bd5043b1ae3778b36c72887c6071992f4fb3de535ea4dd5141a670c486e9d.

## 2026-12-13 09:24 UTC · Requiring two later high weights for a simultaneous score error

The proposed counting bound still loses on overlapping far and central ranges even with two witnesses in the central range. For example measure scales by $\log_2 W$ in large units $L$. Take $m$ proportional to $h$ in the exponent calculation. The log volume has slope $5/2$. In the single-site upper bound a peak at spatial log radius $r$, height scale $r+f$ and time up to $2^{fL}T_{r-f}$ costs $3f$ in these units, with $5f/2$ for height and $f/2$ for time. The far range is $[r-f,r)$ and the central range $[r,r+f)$. Sites $(r,f)=(2,2),(3,1)$ cover $[0,3)$ by far ranges and $[3,4)$ doubly by central ranges. The summed cost 9 is below the volume demand 10. The strict loss persists with a small improvement to the height exponent. This refutes the summation of those bounds, without asserting that such peaks actually force failures.

[Attempt record](results/217-volume-count/proof.md)

## 2026-12-13 09:39 UTC · Arbitrary-time lower links with both endpoint weights omitted

[222](results/222-paired-lower/proof.md), [whole-proof check](results/222-paired-lower/whole-proof-check.md), [manifest](checks/whole-proof-222.sha256). Under (UM1), (PL9) and (PL11) control lower links on arbitrary cuts for most near-age levels, with both endpoint weights omitted. The only negative-tail exclusion is a pair of nearby extreme sites.

## 2026-12-13 09:41 UTC · Ordinary pressure plan

I saved the [new plan](checks/ordinary-pressure-plan.md). It uses separate witnesses **on** the two disjoint arms, to avoid the overlapping-span failure at 09:24. A single earlier central peak may obstruct a test, but in that case disjoint continuations in later layers can supply a further probability factor. The file separates this plan from the proved records.

## 2026-12-13 09:44 UTC · Two path witnesses with overlapping ranges

[223](results/223-path-witnesses/proof.md), [whole-proof check](results/223-path-witnesses/whole-proof-check.md), [manifest](checks/whole-proof-223.sha256). Lowering unused weights in tilted comparisons forces a witness on a path making a large excursion. A later site pays strictly more than half the log volume of its entire affected range. Thus (PW5) gives a surplus when both disjoint outgoing arms need witnesses, including overlap of the ranges that defeated the previous count. An earlier central peak by itself still costs only one volume factor.

## 2026-12-13 09:47 UTC · Using the stationary path part of (CM1) to localize the disjoint pair test

In checking the restricted-path test of 224 I found the tentative citation of (CM1) too broad. Its diameter supremum is over recovering paths of a stationary profile. The paths selected between prescribed endpoints in (AC2) can be ordinary geodesics outside this family. I used (PP2) for the diameter penalty and the separate third-moment bound for the values of all the endpoint pairs.

[Attempt record](results/224-two-arm-count/proof.md)

## 2026-12-13 09:48 UTC · The earlier central peak and two later paths

[224](results/224-two-arm-count/proof.md), [whole-proof check](results/224-two-arm-count/whole-proof-check.md), [manifest](checks/whole-proof-224.sha256). At a positive proportion of the near-age levels there is no earlier central peak and one outgoing path has no later witness. When earlier peaks dominate the count, a disjoint path test in later layers supplies the extra probability factor. The same cost applies between prescribed reports under the endpoint and fine-box bounds in §3.

## 2026-12-13 09:52 UTC · A capped upper estimate on all subpieces at most levels

[225](results/225-capped-pieces/proof.md), [whole-proof check](results/225-capped-pieces/whole-proof-check.md), [manifest](checks/whole-proof-225.sha256). The score bound (TU2) gives a strict loss at transverse diameter of order $D W_j$ in tilted coordinates on all but a prescribed small fraction of levels. It applies to paths after capping at $H_0 D^{1-\epsilon} A_j$. The proof counts the full range of levels affected by each large site in the central time interval.

## 2026-12-13 09:57 UTC · One free arm controls all three paths

[226](results/226-free-geometry/proof.md), [whole-proof check](results/226-free-geometry/whole-proof-check.md), [manifest](checks/whole-proof-226.sha256). At a free ordinary level, two tilted comparisons and the internal lower connections give (FG1)–(FG3) outside a prescribed small loss. In particular the fine-box weights needed for the localized estimate of 224 are bounded. A positive fraction of the near-age band now has all three paths and the old prices controlled under (UM1) alone.

## 2026-12-13 10:05 UTC · Exterior crossing for arbitrary ordinary redraws

[227](results/227-exterior-crossing/proof.md), [whole-proof check](results/227-exterior-crossing/whole-proof-check.md), [manifest](checks/whole-proof-227.sha256). At the free scales, after arbitrary ordinary changes in a box, both geodesics between inner endpoints and those continuing to either terminal stay in a fixed enlargement through the top time. The enlargement factor is independent of the required frequency error. The proof compares rapid exterior crossings to longer tilted links and includes the last departure.

## 2026-12-13 10:09 UTC · Lower and visible upper report bounds using ordinary weights

[228](results/228-ordinary-reports/proof.md), [whole-proof check](results/228-ordinary-reports/whole-proof-check.md), [manifest](checks/whole-proof-228.sha256). At a free level the ordinary lower and visible upper estimates (OR2)–(OR3) and the depth sum for strict changes now follow from (UM1). The upper uses a later strip to locate the price interval and an earlier strip to measure its probability in the same fresh draw.

## 2026-12-13 10:11 UTC · Using absence of full freedom between consecutive reports

A path can have a witness after the stopping cut of 224 §3. A level where the full arm has such a witness can still be free for the stopped segment. Thus absence of full freedom cannot by itself force the local annulus event (NG5). The needed geometric and density tests use freedom only to obtain confinement up to a fixed local time. I select by these consequences and allow any sufficiently long qualifying stopped segment for the path comparison.

[Attempt record](results/229-nearby-gaps/proof.md)

## 2026-12-13 10:13 UTC · Nearby levels with a normalized positive gap

[229](results/229-nearby-gaps/proof.md), [whole-proof check](results/229-nearby-gaps/whole-proof-check.md), [manifest](checks/whole-proof-229.sha256). Except for an arbitrarily small fraction of a near-age band, each level has a nearby finer level with a positive normalized gap and the ordinary geometric tests. This uses eligibility by stopped path segments, a volume saving on long intervals and the ordinary visible report bound.

## 2026-12-13 10:14 UTC · The mean intensity vanishes

[230](results/230-mean-intensity/proof.md), [whole-proof check](results/230-mean-intensity/whole-proof-check.md), [manifest](checks/whole-proof-230.sha256). The average of $T_j W_j\mathbb P(\omega>c A_j)$ over dyadic levels tends to zero for every fixed $c>0$, uniformly on compact label intervals under (UM1). The same holds for the moment-weighted version and the comparable height and label tests (MI3). This uses the price sum of 221 and the nearby-level result of 229.

## 2026-12-13 10:15 UTC · Preservation

Verified preservation/C1-20261213-1015UTC-from-20261213-0259UTC.tar.gz through 230 against the base archive, 2630 files including 325 new or changed. SHA-256 f0a11ba700e388899216af0f25a7392f42ed426fe08b67cf77120e1b546bd8ab.

## 2026-12-13 10:21 UTC · Window of prescribed weights without a logarithm

[231](results/231-one-layer-tilt/proof.md), [whole-proof check](results/231-one-layer-tilt/whole-proof-check.md), [manifest](checks/whole-proof-231.sha256). The sum of the successful-source masses testing a weight in $E$ over any length-$k$ interval on a prescribed layer at age $s\le k^2$ is at most $C\mathbb E[(k+|\omega|^2)\mathbf1_E]$ under (UM1). The proof changes the law on an interval, controls two boundary switches and telescopes over terminal pairs.

## 2026-12-13 10:24 UTC · A quantitative one-sided cutoff on most scales

[232](results/232-separate-tails/proof.md), [whole-proof check](results/232-separate-tails/whole-proof-check.md), [manifest](checks/whole-proof-232.sha256). On all but $o(n)$ log heights $l\in[n/2,n]$ the positive cutoff in a widening region and both integrating marks are controlled with power error in $M=\log_2 k$, uniformly at label and height changes (ST3). Large negative marks and close pairs of negative weights have a power bound in $k$ at every scale under (UM1).

## 2026-12-13 10:25 UTC · Logarithm-free testing between the terminals

[233](results/233-terminal-sum/proof.md), [whole-proof check](results/233-terminal-sum/whole-proof-check.md), [manifest](checks/whole-proof-233.sha256). For the displaced output the centered terminal difference at scale $\sqrt k$ has tail $C u^{2-p}$, and a difference at two arbitrary stations at distance at most $n\ge k$ has tail $C u^{-(p-2)/(p-1)}$ at scale $\sqrt n$. Both bounds are independent of the absolute scale under (UM1).

## 2026-12-13 10:26 UTC · The all-site lower cutoff does not follow from the positive intensity

Trying to repeat (BT3) of 190 using the small intensities of 230 fails on the negative side. The product union bound there has size $t_* k^{1-r/2}$ before any widening. The spatial estimate and the available lower spread give no negative power for all $5<r<6$, and the bound of 230 tests only the positive tail. No counterexample to the theorem follows. In 232 I retained very low single background weights, paid for pairs using the one-age bound and treated a low winning mark by a separate comparison with a neighbor.

[Attempt record](results/232-separate-tails/proof.md)

## 2026-12-13 10:27 UTC · A side test covering all layer options

[234](results/234-uniform-sides/proof.md), [whole-proof check](results/234-uniform-sides/whole-proof-check.md), [manifest](checks/whole-proof-234.sha256). The fixed-exterior bounds of 188 can use two product tests with arbitrarily small failure at one cell, common to every source in the cell. Their supports are a transverse annulus and a later time slab. Uniform lower connections with the endpoint penalty hold in product probability at arbitrary macroscopic cut times.

## 2026-12-13 10:30 UTC · An exterior bound at arbitrary band lengths

[235](results/235-outside-cells/proof.md), [whole-proof check](results/235-outside-cells/whole-proof-check.md), [manifest](checks/whole-proof-235.sha256). At a deterministic set of centers satisfying (XC1), (XC2) controls arbitrary band lengths by summing over the last finer passing cell. The exterior bound (XC3) transfers small product errors without a factor counting all individual source locations.

## 2026-12-13 10:32 UTC · The width factor in a direct use of (LT1) for old sources

For an age $T$ with $W_T\gg k$, applying 231 on a window of width $L W_T$ to a threshold $L^a A_T$ gives a second-moment term of order $(W_T/k)L^{1-a(2+\alpha)}$ using (PP1). It need not be small at the small power $L=(W_T/k)^\delta$ allowed by (OA1). The loss comes from treating the responses at all replacement positions as large. The ordered response estimate in 236 removes this factor.

[Attempt record](results/231-one-layer-tilt/proof.md)

## 2026-12-13 10:33 UTC · Wide spatial windows at every age

[236](results/236-ordered-response/proof.md), [whole-proof check](results/236-ordered-response/whole-proof-check.md), [manifest](checks/whole-proof-236.sha256). The cost for a whole interval of tested weights is now additive in its length and the replacement second moment. A one-site change has a response with interval superlevel sets and bounded spatial variation. Thus the large-weight bound (WR2) on a characteristic slab is uniform even for widths much larger than $k$.

## 2026-12-13 10:35 UTC · Displaced paths on a specified age slab

[237](results/237-shorter-localization/proof.md), [whole-proof check](results/237-shorter-localization/whole-proof-check.md), [manifest](checks/whole-proof-237.sha256). At ages in $[T,2T)$ with center in a window $C_0 L W_T$ and $k\le C_0 L W_T$, the mass of selected paths leaving radius $L W_T$ is at most $C L^{-c}$ for $2\le L\le T^{\epsilon_0}$. Only layers strictly after a finer passing cell are used for the score tests.

## 2026-12-13 10:36 UTC · Relative age and position tails

[238](results/238-relative-age/proof.md), [whole-proof check](results/238-relative-age/whole-proof-check.md), [manifest](checks/whole-proof-238.sha256). The center age relative to $t_*=k/m(d,1/\sqrt k)$ has both power tails, and the maximum transverse displacement of the selected paths divided by $k$ has a power tail. These statements now hold without a logarithmic factor in either experiment.

## 2026-12-13 10:40 UTC · Large weights inside short time intervals

[239](results/239-tiny-windows/proof.md), [whole-proof check](results/239-tiny-windows/whole-proof-check.md), [manifest](checks/whole-proof-239.sha256). For $M=\log_2 k$ and every fixed $K$, on every time interval of length at most $t_* M^{-P}$ in the enlarged characteristic region there are at most $C(1+\log M)$ weights above $\sqrt k M^{-K}$, for sufficiently large fixed $P$ with power error in $M$. This holds in both experiments including for the background in the fresh box.

## 2026-12-13 10:42 UTC · Uniform short connections and scores, including redraws

[240](results/240-short-pieces/proof.md), [whole-proof check](results/240-short-pieces/whole-proof-check.md), [manifest](checks/whole-proof-240.sha256). On the selected scales, all pieces of length up to $8 h_0$ have small upper scores with a diameter penalty, even with one layer option, and ordinary links at length comparable to $h_0$ have small lower costs with the endpoint penalty. Here $h_0$ is a fixed sufficiently large logarithmic factor below $t_*$. The checks include simultaneous use for the redraws.

## 2026-12-13 10:45 UTC · Larger durations through an unrevealed time interval

[241](results/241-slab-baseline/proof.md), [whole-proof check](results/241-slab-baseline/whole-proof-check.md), [manifest](checks/whole-proof-241.sha256). Uniform upper estimates with a diameter penalty and lower ordinary links extend to every duration in (BL1) with a loss $M^\delta$ for each fixed $\delta>0$. They hold for polynomially many in $M$ prescribed redraws and allow the time interval of the hidden box.

## 2026-12-13 10:47 UTC · An arbitrary displaced pair can spoil strict order of two comparing steps

For the universal side comparison in 242 I initially used meeting at every order exchange. At the changed layer the two marked children share the same two predecessors. The two crossing assignments can therefore reverse order without sharing a vertex. I now choose the trial farther from the marks out of two separated trial lines on each side, so every possible crossing near it has the ordinary or translated step rule.

[Attempt record](results/242-global-locality/proof.md)

## 2026-12-13 10:47 UTC · Confinement including arbitrary changes

[242](results/242-global-locality/proof.md), [whole-proof check](results/242-global-locality/whole-proof-check.md), [manifest](checks/whole-proof-242.sha256). For every bounded layer option in the relevant age range, all maximizing paths into the terminal window stay in the prescribed larger window. After arbitrary further changes in the interior, maximizing paths between contacts still cannot travel outside the larger strip. The barrier chooses a trial avoiding the doubled parent transition.

## 2026-12-13 10:51 UTC · Frequent confinement and control from arbitrary origins

[243](results/243-local-comparisons/proof.md), [whole-proof check](results/243-local-comparisons/whole-proof-check.md), [manifest](checks/whole-proof-243.sha256). The three arms at the actual center satisfy the needed fixed-width confinement and upper report tests except on any small fraction of the shorter band. At all candidate origins a factor $M^\epsilon$ suffices at every level for each fixed $\epsilon>0$. Both conclusions use $M=\log_2 k$ under the hypotheses of 241.

## 2026-12-13 10:53 UTC · Comparing a changed layer and different box fillings

[244](results/244-window-bridge/proof.md), [whole-proof check](results/244-window-bridge/whole-proof-check.md), [manifest](checks/whole-proof-244.sha256). Changing a layer of the allowed age and with bounded marks costs at most $\sqrt k M^{-\beta_*}$ simultaneously on $|j|\le k M^{\eta/2}$. Two admissible ordinary fillings of the same report also give terminal heights within $\sqrt k M^{-\xi b/4}$. These comparisons omit common endpoint weights and then restore them unchanged.

## 2026-12-13 10:55 UTC · Fixed-cost report tests with negative single sites retained

[245](results/245-report-slabs/proof.md), [whole-proof check](results/245-report-slabs/whole-proof-check.md), [manifest](checks/whole-proof-245.sha256). The fixed score tests of 196 are available on the shorter band, using the endpoint convention of 222. Upper estimates and lower links hold for every option and at arbitrary cut times, except on a small fraction of levels, also with high conditional probability on redraw. Single large negative weights are retained.

## 2026-12-13 10:55 UTC · Preservation through 245

Verified preservation/C1-20261213-1055UTC-from-20261213-0259UTC.tar.gz against the full base with 2690 files including 385 new or changed. SHA-256 67514ca48a44a5a21396edc577a66dc67c56d9184404755fc9bc79d49fcdb581.

## 2026-12-13 10:57 UTC · Old prices with an explicit endpoint payment

[246](results/246-new-prices/proof.md), [whole-proof check](results/246-new-prices/whole-proof-check.md), [manifest](checks/whole-proof-246.sha256). On the shorter bands, prices obey (NP6) for ordinary and placeholder comparisons. The entrance price pays an explicit negative part at arbitrary sites, while both continuation bounds are fixed constants. The contact bound (NP7) remains valid for arbitrary hidden fillings with the appropriate exterior graph.

## 2026-12-13 10:59 UTC · Charging a lateral entry from the avoiding link

The middle maximum in 199 uses an uncharged initial station. Its old lower comparison attaches a path including that arrival. Under (ST4) the new connection (RS2) omits the arrival at an arbitrary time, and an isolated negative can be much larger than the unit $A$. Thus this attachment gives no fixed lower bound. Include the entering weight in the middle maximum and cut the upper comparison one step earlier.

[Attempt record](results/199-brackets/proof.md)

The attempt above refers to [199](results/199-fresh-bracket/proof.md), with the corrected directory name.

## 2026-12-13 11:02 UTC · Shared prefix with the full entrance cost

[247](results/247-inclusive-entrance/proof.md), [whole-proof check](results/247-inclusive-entrance/whole-proof-check.md), [manifest](checks/whole-proof-247.sha256). For selected radii under (UM1), the lower fresh probability (IE1) and the common reference comparisons hold for all hidden fillings with unrestricted real marks. The middle score includes its entry even on a zero-step visit.

## 2026-12-13 11:04 UTC · Aligned refinement with unrestricted area variables

[248](results/248-selected-overlap/proof.md), [whole-proof check](results/248-selected-overlap/whole-proof-check.md), [manifest](checks/whole-proof-248.sha256). The comparison (SO1) controls the difference of two constants by the ordinary mean errors for the full capped ratios at aligned refinements. An auxiliary long optimizer to the actual fixed cut gives the trial even for an arbitrary last exit.

## 2026-12-13 11:05 UTC · Paying for individual sources on a band of order log log k

The union in 197 for (SB3) fixed an actual meeting vertex or a displaced child. The price can grow like a power of $k$, while the depth-count bound now gives only arbitrary inverse powers of $M=\log_2 k$. Even a union restricted to a polynomial number of cells in $M$ leaves this price inside one cell. I will start both constrained candidates at a rounded station on a later deterministic cut and use a short path through it with a cost below every retained tolerance.

[Attempt record](results/197-slack-band/proof.md)

## 2026-12-13 11:07 UTC · Rounding the common start of the slack comparisons

[249](results/249-rounded-start/proof.md), [whole-proof check](results/249-rounded-start/whole-proof-check.md), [manifest](checks/whole-proof-249.sha256). (RC3) counts the depths at all changes on all passing subsequences and (RC4) controls short intervals at the next report. A replacement through a later grid station is cheaper than the smallest threshold. Thus the product comparison has no individual source count and is visible outside a finer cell.

## 2026-12-13 11:09 UTC · Visible upper tests and ordinary gap frequency

[250](results/250-short-band-gaps/proof.md), [whole-proof check](results/250-short-band-gaps/whole-proof-check.md), [manifest](checks/whole-proof-250.sha256). The upper interval test (SG2) is visible after a fixed refinement even with low negative arrivals. Both experiments avoid the cap at passing levels and ordinary gaps are at least a fixed multiple of their scale at all but an arbitrary fixed fraction of levels.

## 2026-12-13 11:11 UTC · Comparison at two selected lengths

[251](results/251-selected-reports/proof.md), [whole-proof check](results/251-selected-reports/whole-proof-check.md), [manifest](checks/whole-proof-251.sha256). (SRa) compares the displaced masses at two comparable tested lengths and (SRb) gives a terminal test comparison on a window enlarged by a power of log length. There is no summation over untested lengths.

## 2026-12-13 11:12 UTC · Gaussian replacement for maxima on the retained heights

[252](results/252-selected-maxima/proof.md), [whole-proof check](results/252-selected-maxima/whole-proof-check.md), [manifest](checks/whole-proof-252.sha256). For retained log heights the variance parameter (SM1) is positive and comparable at neighboring labels. The expected maximum can be replaced by the Brownian one with inverse-power error in the log height on a growing window.

## 2026-12-13 11:14 UTC · Removal of the volume hypothesis at every slope

[253](results/253-one-condition/proof.md), [whole-proof check](results/253-one-condition/whole-proof-check.md), [manifest](checks/whole-proof-253.sha256). Under (UM1) alone, the Brownian theorem and positive Hölder curvature hold everywhere in the open slope set. The logarithm of the symmetric second difference changes by o(n) between the dyadic height indices n/2 and n. This forces the volume bound including for every r just above five.

## 2026-12-13 11:27 UTC · Using monotonicity of two profiles for the entire two-window comparison

At a distant winning origin, monotonicity of the height difference of two ordered labels does replace the random station by one fixed station in the tilt inequality. In the disjoint-occurrence step the initial height correction is instead the centered profile at just one label. It is not monotone in the station. The fixed-station estimate alone leaves the spatial maximum there uncontrolled. I will retain the logarithmic maximal estimate for this step and check exactly what it gives.

[Attempt record](results/139-one-moment/proof.md)

## 2026-12-13 11:29 UTC · Two-window estimate using only finite-range variance

[254](results/254-variance-windows/proof.md), [whole-proof check](results/254-variance-windows/whole-proof-check.md), [manifest](checks/whole-proof-254.sha256). A deterministic-station tilt works for location. With the logarithmic loss retained in the height comparison this gives (VW1)–(VW3) at actual finite-range variance and, given its uniform bound, spread at least h squared divided by a sixth power of the logarithm.

## 2026-12-13 11:33 UTC · Subtracting the entire cap of the second output before the interchange

In (CP9) of [175](results/175-caps/proof.md) the term obtained by replacing $K_s(z)$ by $(G-z)^+$ sums to an endpoint difference of half-squares of deletion costs. This eliminates the example of §3 there. But the corrected conditional sign is still false. With fair binary weights, $s=k=1$, take the input on stations $-3,\ldots,1$ equal to $(1,1,1,0,0)$ and continuation weights $(1,0)$ at the two terminals. The parent maxima are $(1,1,1,0)$. Enumerating all $2^8$ assignments of the two intervening layers gives $32/512$ for the expected oriented integral of $K_s-(G-z)^+$, with the subtracted term contributing zero. The two deletion endpoints when unequal differ by one, so midpoint quadrature is exact for these integer data. Such an input is possible after a fresh binary layer from flat input, also using the finite plateau construction in 175. See [enumeration](checks/cap-swap-reference.py) and [output](checks/cap-swap-reference.txt).

## 2026-12-13 11:40 UTC · Carrying the deficit rectangle just on the two heights in the row update

In the proof in [92](results/92-full/tex/rows.tex), a jump to $y_{r+1}=b+w$ supplies area in the triangle $b<x<z<b+w$. I tried to pay for this area by lowering the right height at that one station while changing the left mark. In the row calculation $z$ is an input to the recursion for every subsequent station. If $h_{r+2}<z$, the output at $r+2$ is $z+W_{r+2}$, with derivative one in $z$. A correction changing only $y_{r+1}$ leaves this coordinate constant. With the identity continuation and the pair $r,r+2$ it gives zero for an area test that counts the whole triangle when $h_{r+2}\le b$. Allowing the entire affected interval to vary restores the one-layer term, but its next image can use two different columns strictly to the right of $r$, so I have no closed recursion on one pair.

## 2026-12-13 11:46 UTC · A coalescence inequality without a characteristic height estimate

[255](results/255-crossed-origins/proof.md), [whole-proof check](results/255-crossed-origins/whole-proof-check.md), [manifest](checks/whole-proof-255.sha256). If two stationary paths ending across a fixed gap meet with small loss, a rectangle of adjacent slope levels must have crossed. The collision rate bounds its expected area by $R t\Lambda$ for a gap $2R$. This controls meetings at all intervening cuts without a spatial maximum or any characteristic height estimate.

## 2026-12-13 11:49 UTC · Conditional medians and common-input comparison

[256](results/256-fresh-profiles/proof.md), [whole-proof check](results/256-fresh-profiles/whole-proof-check.md), [manifest](checks/whole-proof-256.sha256). The conditional product bound controls height around the input-dependent median. The same collision count and a transported good level then localize all the origins in two independent slabs relative to one another, when the input is common.

## 2026-12-13 11:51 UTC · A log-free spread bound at the actual spatial quantile

[257](results/257-spread-quantiles/proof.md), [whole-proof check](results/257-spread-quantiles/whole-proof-check.md), [manifest](checks/whole-proof-257.sha256). One large fixed spatial quantile at four labels and one length suffices for (SQ6). In particular local square-root quantiles alone imply $m(d,h)\ge c h^2$ and local $1/2$-Hölder continuity of the derivative, with no logarithm. The proof predicts predecessors separately from each earlier profile using fresh continuations.

## 2026-12-13 11:54 UTC · Preservation

Verified the [increment through 257](preservation/C1-20261213-1154UTC-from-20261213-0259UTC.tar.gz) relative to the 0259 full copy, including 435 new or changed files and 2740 checked reconstruction files.

## 2026-12-13 11:57 UTC · Centering the two-slab origin estimate at the deterministic velocity

The independent continuations in (FP2) share their initial profiles. For an origin $I$ and its independent continuation copy $I'$, bounds on $I-I'$ can measure concentration given the initial field while leaving the random conditional center uncontrolled. Even for a known mean this deduction fails for the simple variables $I=I'=\pm n$ measurable on the shared data with fair sign. In the proof of 256 the corresponding unknown is the absolute location of the input cell reached by a level near the final station. The good-cell test controls a length next to it only. The marking argument of 257 avoids any deterministic centering.

[Attempt record](results/256-fresh-profiles/proof.md)

## 2026-12-13 12:04 UTC · Deducing the decrease of the mass divided by distance for a clipped triangular pulse

Clipping at a height gives the correct sign in the ordered integral, but consecutive masses of a pulse of half-width $L$ have ratio $(3L-3)/L$ by the overlap of its discrete gradients. This exceeds two for $L>3$. The mass divided by distance increases from one to two. A product Laplace component below will supply the missing mass at short distances.

## 2026-12-13 12:06 UTC · Using only finite-window signed integrals and interval masses for the moment upgrade

The mixture in 258 meets the positive integral formula at zero slope and the interval-count representation for the masses, with all constants uniform up to the window size, $V(k)\asymp k$, and single-step moments of every order. A pulse whose height is of order $\sqrt{n\log n}$ has sufficient probability to violate both tightness of the maximum and any uniform terminal moment above two at scale $\sqrt n$. This rules out that local inference. The altered-layer dynamics and the joint slope coupling remain available for LPP.

[Attempt record](results/258-spatial-tests/proof.md)

## 2026-12-13 12:06 UTC · Testing the scope of signed spatial identities

[258](results/258-spatial-tests/proof.md), [whole-proof check](results/258-spatial-tests/whole-proof-check.md), [manifest](checks/whole-proof-258.sha256). A finite-window mixture satisfies the spatial integral formula at slope zero, even with the interval representation for its masses, and linear variance. Its normalized maximum fails tightness and its normalized endpoint moments above two diverge. This tests only the stated spatial data and gives no LPP counterexample.

## 2026-12-13 12:20 UTC · First moment of a one-sided spatial maximum before doubling

[259](results/259-one-sided-maximum/proof.md), [whole-proof check](results/259-one-sided-maximum/whole-proof-check.md), [manifest](checks/whole-proof-259.sha256). From (MX1), the bound $C/s$ for one expected upper spatial maximum with linear penalty $s$, I get (MX2) and the positive ordinary passage bound (MX3) without assuming doubling. Wide bins make the first-moment estimate sufficient for the sum of crossing tests.

## 2026-12-13 12:22 UTC · Discarding rare negative conditional height errors in the first-moment strict-loss argument

A bound on the first absolute moment in (MX2) does not imply that the negative part has vanishing expectation on failure of a near-zero path test of probability tending to one. For example a value $-n$ with probability $1/n$ keeps unit cost. In the proof of 260 I will repeat the height test at deterministic centers and sum only bounded gains on the event of simultaneous success for a fixed number of slabs, before increasing that number.

## 2026-12-13 12:23 UTC · Doubling from the one-sided first moment

[260](results/260-doubling-maximum/proof.md), [whole-proof check](results/260-doubling-maximum/whole-proof-check.md), [manifest](checks/whole-proof-260.sha256). The first-moment upper maximum (MX1) implies doubling. Exchanging a crossing with a path from a fixed grid puts both path comparisons at the same start. Summing the bounded count of positive gains over a fixed number of slabs handles rare negative errors without higher moments.

## 2026-12-13 12:24 UTC · A first-moment problem equivalent to the spatial moment hypothesis

[261](results/261-maximum-criterion/proof.md), [whole-proof check](results/261-maximum-criterion/whole-proof-check.md), [manifest](checks/whole-proof-261.sha256). The first-moment assertions (MX1) and (MX16) are each equivalent to (UM1). In (MX16) take $U=H^d+G^{d+h}$, the independent past and future at one cut with mean gradient $-h$. It suffices to bound $h\mathbb E\sup_{j\ge0}(U_j-U_0)$ locally. The implication uses 259–260 and an upgrade of weak second moments in 215.

## 2026-12-13 12:27 UTC · Putting the next arrival outside the record recursion's positive part

In the proof of 262, $R'_{i+1}$ tests $H_i+C'_{i+1}$, whereas $R_{i+1}$ already tests $H_{i+1}+\max(C'_{i+1},C'_{i+2})$. Their difference therefore includes the deduction $(C'_{i+2}-C'_{i+1})^+$. The draft formula $D_i=(n_i-Q_{i+1})^+$ dropped that deduction. The exact recursion puts the arrival inside the positive part. I corrected both formulas at the source.

[Attempt record](results/262-record-levels/proof.md)

## 2026-12-13 12:29 UTC · Delimiter failure in the box-count simplification of 262

A JavaScript replacement string converted both display delimiters around the selected gradient tail to single dollar signs. The manifest check stopped before writing the stage. I restored the display with a replacement callback, which leaves the dollar signs literal.

[Attempt record](results/262-record-levels/proof.md)

## 2026-12-13 12:29 UTC · Transport and a remaining covariance for the independent-future maximum

[262](results/262-record-levels/proof.md), [whole-proof check](results/262-record-levels/whole-proof-check.md), [manifest](checks/whole-proof-262.sha256). The half-line record levels form a stationary transport with mean speed $(b(d)-b(e))/(e-d)$. Their selected law has uniform local moments without a fresh half-plane. (MX16) is equivalent to an upper bound on the covariance of $U_1-U_0$ with $Q_1$, where $Q_1$ is the excess of the right maximum over $U_1$.

## 2026-12-13 12:40 UTC · A deterministic center for the origins using independent inputs

[263](results/263-median-origin/proof.md), [whole-proof check](results/263-median-origin/whole-proof-check.md), [manifest](checks/whole-proof-263.sha256). With independent inputs and one common slab, reversal of the order of two tilted origins would contradict the strict order of two measured output increments. The collision bound controls the change of origins within one input. Combining this with 256 gives (MC1)–(MC3) around a deterministic median, removing the random input center.

## 2026-12-13 12:42 UTC · Adding median displacement errors indefinitely at the original slope

The direct time doubling argument from 263 gives a term $\sum_{l\ge0}m(d,h 2^{-l/4})$ after division by duration. Continuity and the current inverse-logarithmic upper bound do not make that series finite. A finite nonatomic measure with mass $1/\log(1/h)$ on the small symmetric intervals at a chosen point has a divergent series there. The repair in 264 will average on each side of $d$ before using the order in the label.

## 2026-12-13 12:43 UTC · Absolute localization at the characteristic from quantiles

[264](results/264-characteristic-center/proof.md), [whole-proof check](results/264-characteristic-center/whole-proof-check.md), [manifest](checks/whole-proof-264.sha256). The median gap in 263 is closed. Compose two slabs using only deterministic endpoints. Average the telescoping median errors over a slope interval on each side before applying monotonicity. One fixed square-root quantile now gives absolute localization at width $h^{-2}+tm(d,h)$, and a weak second moment gives a first-power tail there. No doubling or logarithms are needed.

## 2026-12-13 12:50 UTC · One-sided velocity barriers without doubling

[265](results/265-one-sided-origins/proof.md), [whole-proof check](results/265-one-sided-origins/whole-proof-check.md), [manifest](checks/whole-proof-265.sha256). A one-sided velocity barrier holds with the endpoint velocity itself. Testing successively shorter slope intervals, in proportion to the increasing velocity difference raised to a negative power, avoids assuming doubling. In (OB5) two stationary inputs with any dependence on a common slab give ordered output increments throughout a window, at a controlled error.

## 2026-12-13 12:56 UTC · Upper passage estimates from one fixed spatial maximum quantile

[266](results/266-maximum-quantile/proof.md), [whole-proof check](results/266-maximum-quantile/whole-proof-check.md), [manifest](checks/whole-proof-266.sha256). A single high quantile of the upper spatial maximum (MQ1) gives characteristic quantiles and the ordinary upper passage estimates before doubling. At threshold proportional to the width of the containing box, successive bisections at strict score crossings use the disjoint occurrence inequality in that same box.

## 2026-12-13 12:58 UTC · Tight upper maxima and nonvanishing tails suffice for doubling

[267](results/267-tight-doubling/proof.md), [whole-proof check](results/267-tight-doubling/whole-proof-check.md), [manifest](checks/whole-proof-267.sha256). Tightness of the upper spatial maxima and two nonvanishing single-increment tails imply doubling, without a moment assumption on those maxima. The proof uses the shrinking slope intervals of 265, the ordinary bounds of 266 and a full-duration test constrained to a fixed strip. Weak second moments together with tight upper maxima now suffice for the Brownian theorem.

## 2026-12-13 13:02 UTC · Lower passage moments via two short tilted connections

[268](results/268-tilted-routes/proof.md), [whole-proof check](results/268-tilted-routes/whole-proof-check.md), [manifest](checks/whole-proof-268.sha256). Under (TD1) alone, tightness gives the affine height moment of order $5/2$. Each of two routes uses short tilted outer links to reach disjoint long middle strips. The natural width of those short links tends to zero relative to the main width, giving a squaring inequality for the limiting lower-tail errors at prescribed endpoints.

## 2026-12-13 13:04 UTC · The Brownian criterion from spatial tightness and two nonvanishing tails

[269](results/269-tight-criterion/proof.md), [whole-proof check](results/269-tight-criterion/whole-proof-check.md), [manifest](checks/whole-proof-269.sha256). A purely probabilistic criterion now suffices for the Brownian theorem. Require tightness of the upper spatial maxima in square-root units and nonvanishing tails at every fixed threshold on both sides for single increments. This is equivalent to (UM1), also to uniform integrability of just the normalized upper maxima. After 268, absorption in length needs only 158's initial sublinear power.

## 2026-12-13 13:07 UTC · Localizing the one-sided Stein inequality with a compactly supported vector test

I tried to avoid uniform integrability of $Z_k/\sqrt k$ in 138 by choosing tests $F_i$ of a finite list of heights in (U2) with compact support in all height gaps. The sufficient pointwise sign for arbitrary positive displaced measures is $\partial_j F_i-\partial_i F_j\ge0$ for $i<j$. Summing across each cut gives the derivative of $\sum_i F_i$ in that gap, by invariance under common shifts. Compact support forces every such derivative to vanish, hence every signed coefficient to vanish. In the scalar version a nonconstant nondecreasing compactly supported test is already impossible. This cannot by itself eliminate the large-increment contribution.

[Attempt record](results/138-bounded-theorem/proof.md)

## 2026-12-13 13:08 UTC · Affine height moments without doubling

[270](results/270-affine-stop/proof.md), [whole-proof check](results/270-affine-stop/whole-proof-check.md), [manifest](checks/whole-proof-270.sha256). A first crossing of a large deficit leaves an independent shorter affine problem at the selected station. This gives the affine negative tail of order $r$ and two-sided moments below three, from one fixed upper maximum quantile alone. There is no doubling assumption.

## 2026-12-13 13:12 UTC · Separated cheap origins at a single prescribed output

[271](results/271-separated-inputs/proof.md), [whole-proof check](results/271-separated-inputs/whole-proof-check.md), [manifest](checks/whole-proof-271.sha256). If the small-radius velocity variation permits a long enough slab, two paths from starting stations at least $Lk$ apart reach the same prescribed output at cost $C_L s k$, with probability bounded below uniformly in $s\sqrt k$. A stationary maximal inequality extracts the crossing, and positive association places it at the prescribed output.

## 2026-12-13 13:14 UTC · Reduction from moments to one fixed quantile of the upper maximum

[272](results/272-one-quantile/proof.md), [whole-proof check](results/272-one-quantile/whole-proof-check.md), [manifest](checks/whole-proof-272.sha256). One fixed upper spatial maximum quantile with sufficiently small error suffices. Rapid growth of velocity variation allows repeated independent trials for two separated cheap inputs. Otherwise affine secants work at a logarithmically enlarged width. The same spatial tail absorption then proves (UM1), so no lower probability test remains.

## 2026-12-13 13:17 UTC · Using only the base tilt when the height scale grows faster than the square root

For a height scale increasing at power $\beta$, the volume comparison in 266 gives a single-step exponent $2/\beta$. Summing over excursions with diameter comparable to the score threshold loses one power in the box count. With $\beta$ near $5/6$ the resulting $2/\beta-1$ is below two, too small to integrate in the input absorption in 272. The repair uses the additional tilt permitted at each threshold by the actual slab duration. It charges large diameters at that larger rate.

[Attempt record](results/272-one-quantile/proof.md)

## 2026-12-13 13:19 UTC · Excursion control using the larger tilt at the tested threshold

[273](results/273-variable-quantile/proof.md), [whole-proof check](results/273-variable-quantile/whole-proof-check.md), [manifest](checks/whole-proof-273.sha256). A height scale between growth powers $1/2$ and $\beta<1$ still gives an upper probability exponent above two at the tilt permitted by the duration. Use the base tilt on a slowly growing box and a larger one on excursions. This permits a length cutoff starting from the unconditional bound in 158.

## 2026-12-13 13:21 UTC · Linear moment estimate at a variable quantile

[274](results/274-quantile-moments/proof.md), [whole-proof check](results/274-quantile-moments/whole-proof-check.md), [manifest](checks/whole-proof-274.sha256). The spatial moment of some order above two is bounded linearly by a variable upper maximum quantile scale with powers between $1/2$ and any fixed $\beta\in(r/(2(r-2)),1)$. The cost of shrinking the slope interval is additive and has square root growth.

## 2026-12-13 13:22 UTC · One one-sided quantile of a single increment suffices

[275](results/275-one-tail/proof.md), [whole-proof check](results/275-one-tail/whole-proof-check.md), [manifest](checks/whole-proof-275.sha256). It suffices to bound one fixed one-sided quantile of a single centered increment in square root units. The sign can vary with length and label. No maximum, moment, or geometric condition remains in this test. The general estimate (OT2) is linear in a scale with growth powers between $1/2$ and $5/6$.

## 2026-12-13 13:28 UTC · Subtracting the two queue square identities to remove the workload covariance

In the column convention let $h_j$ and $c_j$ be the independent arriving and reverse profiles on the two sides of one fresh column, and set $y_j=W_j+\max(h_j,y_{j-1})$, $z_j=W_j+\max(c_j,z_{j+1})$. For the excess of a past supremum over the current value, let $Q^+$ use $y+c$ and $Q^-$ use $h+z$. Expanding paths in that column gives $Q^-=I+(Q^+-J)^+$ with $I=(y_{j-1}-h_j)^+$ and $J=(z_{j+1}-c_j)^+$. The two excesses have the same law and $I,J$ are independent of each other. The difference of the squares still contains $2\mathbb E[(I-J)Q^+]$. The selected workload uses the history of $y$ and the history of $c$, which see the same data as $I$ and $J$ respectively. Independence between the two services does not eliminate this term or bound it uniformly at small slope separation.

[Attempt record](results/262-record-levels/proof.md)

## 2026-12-13 13:28 UTC · Using the negative insertion bound to cancel the full linear price cost

In (EL3) at shift $-B$ one would need the bound on the negative mass to have the linear coefficient $-n\mu_2 B$ after subtracting $B^2/2$. The independent vertical candidate in (EL4) gives only $-n m_0 B$, leaving $n(\mu_2-m_0)B$ which is positive at interior directions. Using the optimizer of an inserted layer instead produces an insertion at the cut selected by a price loss. Its mean is not given by the unconditioned plane mean, so this does not yield a uniform bound as $B$ grows.

[Attempt record](results/150-extra-layers/proof.md)

## 2026-12-13 13:36 UTC · Applying the extra-layer identity after advancing along the characteristic

For $n$ extra layers, translating the advanced profile forward by $l\approx nv(d)$ would give a better candidate than a vertical path. The independence in (EL7) of 150 uses the first layer strictly right of the price boundary $x$ for the old side. The new left profile through station $x+l$ already uses some of those same weights on the first layer. For $n=l=1$ the new terminal at $x$ even uses $W_{x+1}$ itself. The two mixed profiles cannot be updated by the claimed fresh independent layer.

[Attempt record](results/150-extra-layers/proof.md)

## 2026-12-13 13:36 UTC · Two near contacts at different depths and a disjoint occurrence bound

I tried to use the disjoint arms from the older price interface and a common near-winning path at the younger interface to gain a power of the score tolerance in (OC4). Even for two disjoint witnesses to one objective, the direct BK bound gives $p(u)^2$ at a fixed threshold $u$. If the full maximum lies in a short bin about $u$, this is not small relative to the bin probability, even when the maximum has a bounded density. Using a threshold selected by the observed maximum is not a BK estimate. In the price test there is additionally a moving station at each depth. I did not obtain a bound on the time spent near the two optima this way.

[Attempt record](results/143-ordinary-contacts/proof.md)

## 2026-12-13 13:46 UTC · Preservation

Verified 2,812 files through 275 against the 02:59 full source and 507 new or changed files in `preservation/C1-20261213-1346UTC-from-20261213-0259UTC.tar.gz`, SHA-256 `92a8421bb2041bca749c2f1895cbc91b28a44843347d61f59134b48e2b820722`.

## 2026-12-13 13:48 UTC · Separation without a bound on the shape derivative

[276](results/276-affine-separation/proof.md), [whole-proof check](results/276-affine-separation/whole-proof-check.md), [manifest](checks/whole-proof-276.sha256). A single length of spatial quantiles for deterministic affine starts forces the maximizing inputs at two nearby slopes to separate by that length with high probability by time $C k(1+hk)^2$. The proof uses disjoint witnesses to pin three heights on a close-pair event, then predictable level crossings and fresh weights.

## 2026-12-13 13:51 UTC · An averaged affine criterion at parabolic duration

[277](results/277-averaged-affine/proof.md), [whole-proof check](results/277-averaged-affine/whole-proof-check.md), [manifest](checks/whole-proof-277.sha256). An averaged affine test implies the stationary moments with a linear dependence on the scale. At square root scale only one fixed quantile averaged over slopes of width $w^{-1/2}$, lengths in $[w,2w)$ and times $1$ to $w^2$ is needed.

## 2026-12-13 13:53 UTC · Summability at the exact selected-edge exponent

[278](results/278-summable-edge/proof.md), [whole-proof check](results/278-summable-edge/whole-proof-check.md), [manifest](checks/whole-proof-278.sha256). The price-selected edge has a summable coefficient at order $r-1$. The recent mass and affine variance increments are at most $CB+a_j T B^{2-r}$ for every $B=2^j$ with $\sum a_j<\infty$, hence uniformly $o(T^{1/(r-1)})$.

## 2026-12-13 13:54 UTC · Endpoint powers and summable dyadic errors

[279](results/279-stationary-endpoint/proof.md), [whole-proof check](results/279-stationary-endpoint/whole-proof-check.md), [manifest](checks/whole-proof-279.sha256). The stationary spatial estimate at exponent $r/(2(r-2))$ now has summable dyadic normalized errors to power $2(r-2)$, and the shape derivative at exponent $(r-4)/(2r)$ to power $r$. Both normalized rates tend to zero.

## 2026-12-13 14:02 UTC · Using the centered spacetime determinant alone to bound the mean workload

Write $a=dH$, $b=-dG$, $A=\mathbb E a$, $B=\mathbb E b$ in the notation of 262. I tried to bound $(A\wedge B)\mathbb E Q$ by estimating the mixed centered term $\mathbb E[Q(a-A)\wedge(b-B)]$ under dyadic coarsening. Even granting bounded errors in $\mathbb E[Q a\wedge b]$ and $\mathbb E[Q(a-b)]$ from the record relation, the centered expression is then $-(\mathbb E[Q a]-A\mathbb E Q)\wedge(B-A)$ up to those errors. The term with $\mathbb E Q$ cancels exactly against the linear terms. A norm estimate on this determinant would control a component of the covariance multiplied by the small tilt, leaving (RL5) open.

[Attempt record](results/262-record-levels/proof.md)

## 2026-12-13 14:08 UTC · Supremum along a moving slope level

[280](results/280-moving-record/proof.md), [whole-proof check](results/280-moving-record/whole-proof-check.md), [manifest](checks/whole-proof-280.sha256). The excess of the independent past and future equals a time supremum on the right of a transported lower level. At a fixed gap below the tested slope, the mean differs from the ordinary one by a bounded amount independent of the small upper tilt. The ordered separation estimate of 210 now allows arbitrary Lipschitz functions of a right half-line.

## 2026-12-13 14:15 UTC · Integrating the row multiplicity on upper rays before testing its sign

At fixed relative mark $v$ I tried to use only the sign of upper integrals in the other mark $u$, since increasing the two marked heights together preserves success. With $S$ the survival of a nonnegative weight and $L(x)=\int_x^\infty S(t)\,dt$, the resulting requirement after a fixed shift is $L(u+v+s)\le S(v)L(u)$ for $u,v\ge0$. This still implies the shifted survival inequality. Choose $v_0$ with $S(v_0)<1$. Then $(1-S(v_0)) L(u)\le L(u)-L(u+v_0+s)\le(v_0+s) S(u)$, taking $s\ge0$. With $C=(v_0+s)/(1-S(v_0))$ we obtain $S(u+v+s+C)\le L(u+v+s)/C\le S(u)S(v)$. Thus this relaxation cannot go beyond the shifted class already covered in 141.

[Attempt record](results/141-one-moment-theorem/proof.md)

## 2026-12-13 14:22 UTC · Assigning the shorter comparison variance to the earlier time

In the first draft of the block deletion lemma I assigned the subtracted variance in (BD1) to time $T$. The call expansion subtracts $M_0(h)$ and $M_0(y)$ together. The term from time $T$ cancels with the mixed square cross terms, leaving the variance for the shorter spatial length at time $T+n$. I corrected the statement and the iteration to keep the final time fixed. The time-changing bound has not been proved.

[Attempt record](results/281-block-deletion/proof.md)

## 2026-12-13 14:23 UTC · A block comparison with no sum over duration

[281](results/281-block-deletion/proof.md), [whole-proof check](results/281-block-deletion/whole-proof-check.md), [manifest](checks/whole-proof-281.sha256). A block of $n$ extra layers gives $V_t(k)\le C(1+k/n)\mathbb E(C_n+C'_n)^2$ for affine input. The two costs are maxima of short increments and of $n$-step free scores. There is no multiplicative cost in the duration.

## 2026-12-13 14:23 UTC · Plan for the new block comparison

Let (Eβ) mean locally uniformly on the real label line $\|Z_l^d\|_p\le C l^\beta$ with some $p>2$, so 273 applies at $A(w)=C_0 w^\beta$. Start with 279 or 158. Suppose $1/2<\beta<5/6$ and $r\beta>2+2\beta$. Choose a small loss $a>0$, $n\sim k^{1-a}$, small $b\ll a(\beta-1/2)$, and much smaller $\delta>0$. Clip the law at both signs at $U=n^\beta$ for the analysis of an affine slab. Only (Eβ) for the original law is needed. At a scale $w\in[n,k^{1+O(a)}]$ and duration at most $T_{\max}=k^{1+2\beta+O(a)}$ with $t m(f,A(w)/w)\le w$, use **original** slope $f$, speed, width, plane. In a bounded-width box, joint coupling to the original law costs $O(tw U^{-r})=o(1)$. Thus (VQ8) with $q=1$ gives a uniform quantile on such boxes for the clipped law, too. Split upper strict witnesses at first crossing as in (VQ9). No large single step above a sufficiently large constant times $A(w)$ is possible. Extend to all diameters via adding the unit-box tests over consecutive first exits at fixed large radius $L$, since $C L^\beta$ is smaller than the displacement penalty $L/4$. Can also compare on radii up to $k^{O(a)}$ and use a union over all polynomially many cut pairs and station centers to exclude larger diameters. Use a fixed larger box and the original simultaneous quantile for existence of a good path to one endpoint at all shorter durations, by 273 and the displacement test. Then the first-deficit stop of 270 gives arbitrary inverse powers at threshold $k^b A(w)$, with the bounded single-step cost. For original and clipped at one endpoint, recover that the affine optimum is inside a tube of width $k^{O(b)} w$ with high probability to couple outputs.

At each $l\in[n,k^{1+O(a)}]$ use positive threshold $u=k^b l^\beta$ for affine spatial difference at $d$ and compare to affine slopes near $d+u/(8l)$. Choose a halfwidth $h$ between $(u/l)k^{-b/4}$ and $u/(64l)$ where the velocity variation in the twice enlarged band is at most a fixed multiple of its central variation $m_*$, by dyadic growth and 257. Put $T'=\lceil C_L l/m_*\rceil$. For $s<T'$ use affine monotonicity to pass to a test at the band center, with (VQ3) at $w=C l$. For $s\ge T'$ use the last $T'$ only and compare at the two endpoints of a slightly wider band, bracketing their affine inputs at zero by secants. Original plane approximations at error $o(lh)$ for those labels suffice to put their inputs at separation $L l$. Thus by the deterministic comparison of 158 a violation gives an earlier one with length $j\ge L l$ and threshold $u j/(16l)$, exceeding $k^b j^\beta$ by choosing $L$ large. Stop above $k^{1+O(a)}$ using the original coarse $w$ ordinary height estimate at $f=d$ for all durations. The negative side uses reflection. Obtain both costs of 281 bounded by $C k^b n^\beta$ except at arbitrary polynomial error. The clipped affine variance at length $k$ is then at most $C k^{2\beta-2a(\beta-1/2)+2b}$. The proof for $T<n$ uses the full ordinary quantile at $w=n$ instead.

To transfer to stationary (Eβ') with $\beta'=\beta-\delta$, use 275 at the new scale through an absorption as in 277. For $u\ge k^{\beta-\delta}$, $u\le s k$ at a small slope margin $s$, use the same good band near $d+u/(8k)$, now of radius at least $(u/k) k^{-\delta}$ up to constants. Choose width $W=k^{1+O(\delta/(1-\beta))}$ so that $hW\gg A(W)$, and duration $T\sim W/m_*$ with the same large fixed separation factor. Original affine inputs are separated with high probability via the two secants; the two terminal differences at length $k$ are $o_{\mathbb P}(u)$ by 281 on the clipped law and the tube coupling. This gives (AA4) for the smaller power. This program would improve every power strictly above $\max(1/2,2/(r-2))$, with all choices of polynomial parameters depending only on $\beta,r$. It would leave exact (UM1) open.

## 2026-12-13 14:25 UTC · Amplification after clipping on a single width scale

[282](results/282-clipped-scores/proof.md), [whole-proof check](results/282-clipped-scores/whole-proof-check.md), [manifest](checks/whole-proof-282.sha256). Clipping where the change probability is small on one tube gives arbitrary inverse powers for affine height tests at large threshold. The coupling of the two outputs at a fixed time needs only that same tube volume.

## 2026-12-13 14:29 UTC · The volume inequality alone need not give a small comparison slope

In drafting 283 I used $k^\gamma l^{\beta-1}=o(1)$ uniformly for $l\ge n$ from the condition $(2+2\beta)(1+4\tau)+\tau<r\beta(1-\tau)$ alone. For $\beta$ very close to one, $\tau(\beta-1/2)/10$ can exceed $(1-\tau)(1-\beta)$ while meeting that condition. I also impose $\tau<1-\beta$. This leaves all the desired starting powers available.

[Attempt record](results/283-affine-power-step/proof.md)

## 2026-12-13 14:29 UTC · A strict spatial power gain on affine slabs

[283](results/283-affine-power-step/proof.md), [whole-proof check](results/283-affine-power-step/whole-proof-check.md), [manifest](checks/whole-proof-283.sha256). The clipped affine spatial second moment has a strict power gain under $(E_\beta)$ when $r\beta>2+2\beta$ and $\beta>1/2$. This transfers to a probability estimate at the two required outputs for the original law.

## 2026-12-13 14:30 UTC · Improved spatial and shape powers for the full class

[284](results/284-stationary-power-gain/proof.md), [whole-proof check](results/284-stationary-power-gain/whole-proof-check.md), [manifest](checks/whole-proof-284.sha256). On every compact of labels, the stationary moment above two and $\sqrt{kq_k}$ are now bounded by $C_\beta k^\beta$ for each $\beta>\max(1/2,2/(r-2))$. The shape derivative is locally Hölder below $\min(1/2,(r-4)/4)$.

## 2026-12-13 14:32 UTC · Testing the direct spatial deletion

For two affine profiles at the same age, one can use $h_i$ on the left, $h_{i+n}-nd$ on the right. This is the shift comparison in §1 of 152 for arbitrary $n$. The mixed boundary update still relabels disjoint independent portions of a weight layer. With affine initial data there are no endpoint corrections and the price integral gives exactly $(V_t(k+n)-V_t(k))/2$. In the positive drop calculation of 281 the left score uses the unshifted profile. Each loss at a price $\lambda$ lives in a disjoint gap interval $[r_1,r_2]$ below the full maximum $M$ of the two unmodified ordinary outputs. At a participating gap $r$ the unshifted right winner exceeds the shifted right profile by at least $r$ at its station. In addition, the price lies between the equalizing price and that price plus $r$. This suggests averaging that requirement at an age selected by the loss. The age depends on the profiles. I am looking for a way to use the ordinary continuation alone or the loss process to select that age with controllable bias.

## 2026-12-13 14:35 UTC · Half-line test of the displaced identity

In (RL7) of 262, $\operatorname{Cov}(J_0^d,Q_1)$ uses a functional of the right profile only. The formula (U2) gives a positive mass for terminals zero and the right half-line with offsets $G^e$, minus $q_1^d$. At fixed source and marks, sum over possible translates $i$ of terminal zero by mass transport. Every successful $i$ belongs to the left mark's descendant interval $A$, and the right-side supremum strictly to its right is reached via the right mark's interval $B$. The two intervals, when nonempty, are consecutive by planarity. Therefore the right mark beats all strictly farther right starts against the full continuation field on its own layer, since any path from there going through a station $\le i$ can cross the left optimum to $i$. This relates the success measure to a right record. Next inspect the exact counting formula, including the case where the left mark's continuation beats the right one globally.

## 2026-12-13 14:36 UTC · Updating the record-adjusted height as a stationary arriving profile

The field $H_i^d-R_i=-G_i^e-Q_i$ of 262 has the means for label $e$ and its differences are ordered above those of $H^d$. In an update at $i+1$, the record amount transferred to the right is $D_i=(n_i-Q_{i+1}-\bar n'_{i+1})^+$. To recover the same weights one needs $D_i=\min(n_i,K_i)$. For example $H_i-H_{i+1}=3$, $C'_i-C'_{i+1}=2$, $G_{i+1}=C'_{i+1}$ and $Q_{i+1}=1$ give $D_i=2$ and $K_i=4$. The recursions alone only give an inequality, and matching the two plane means does not prove an independent-past property. The numbers illustrate the algebra, without asserting those values occur for a specified law.

[Attempt record](results/262-record-levels/proof.md)

## 2026-12-13 14:39 UTC · One spatial shift at fixed depth and the loss measure

[285](results/285-spatial-deletion/proof.md), [whole-proof check](results/285-spatial-deletion/whole-proof-check.md), [manifest](checks/whole-proof-285.sha256). The affine variance at fixed depth is nondecreasing in length. Its increments admit a bound involving only length-$n$ differences along ordinary maximizing paths at ages selected by losses, with no auxiliary time correction.

## 2026-12-13 14:43 UTC · Toward a near-square-root bound at more than six moments

Replace (AP4) by a band selection with logarithmic loss. Split an interval contained between $d+s/16$ and $d+s/4$ into $C\log k$ small equal bins. If the fourfold neighbor enlargement of every inner bin has much larger mass, each admits a neighbor a bounded distance away with at least twice its mass. Start centrally and iterate to contradict the lower polynomial bound (AP1). Thus one can change the center slightly and use $h\gtrsim s/\log k$. For (CA2) use stretched exponential in $L^{1-\bar\beta}$ visible directly in the proof, allowing $L$ a power of $\log k$ rather than a power of $k$. The gains of 283 and 284 now apply to variable scales $A$ with an upper power near $1/2$ (a larger controlling exponent $5/6$ for ratios). At $r>6$ one can take $n=k^{1-\tau}$, $t\le k^{2+\epsilon}$ uniformly by (PG1) at a small $\epsilon$, with a volume saving for clipping at $\sqrt n$. The early estimates cost only a logarithmic power times $A(n)$ in the clipped variance estimate, so (SD1) at the final length costs $C(k/n) A(n)^2\log^P k$.

Plan an absorption with $A_*(k)=\sqrt k\exp[C_*(\log\log(C+k))^2]$. Normalize by $G_N=\max(A_*,k^{5/6}/N)$ and denote the associated moment supremum by $B$. Use the known ordinary estimates at $A=C\min((1+B)G_N,\,k^{1/2+\epsilon})$ on the enlarged interval. This meets (VQ1) with upper ratio exponent $5/6$. The attempted stationary quantile threshold is $(1+\lambda B)G_N(k)$, with an additional polynomial cost in the slope margin for bounded lengths. Use (PG2) via width $W=k\log^D k$ large enough to fit the logarithmic band and planes. Then $\sqrt{k/n}G_N(n)/G_N(k)\le\log^{-P'}k$ for $C_*$ sufficiently large, giving the desired saving. A dyadic iteration of enlargements absorbs the longer stationary test. This should also work at any $r>5$ with a stronger lower spread assumption ensuring a volume saving at diffusive width.

## 2026-12-13 14:45 UTC · An improvement criterion with logarithmic losses

[286](results/286-logarithmic-width/proof.md), [whole-proof check](results/286-logarithmic-width/whole-proof-check.md), [manifest](checks/whole-proof-286.sha256). A movable slope band needs only a logarithmic loss, and the clipped upper and lower score tests allow inverse-polynomial exceptional probabilities with a logarithmic threshold. The resulting stationary estimate is uniform in the scale function.

## 2026-12-13 14:45 UTC · Preservation through 286

Verified all 2856 files from the 02:59 full archive and 551 new or changed files in [the incremental archive](preservation/C1-20261213-1445UTC-from-20261213-0259UTC.tar.gz), with [digest](preservation/C1-20261213-1445UTC-from-20261213-0259UTC.tar.gz.sha256) and [catalog](preservation/C1-20261213-1445UTC-from-20261213-0259UTC.files.sha256). Both the proofs and FAILED.md are included in the verified records.

## 2026-12-13 14:47 UTC · Explicit rates at the three moment ranges

[287](results/287-stationary-width-rates/proof.md), [whole-proof check](results/287-stationary-width-rates/whole-proof-check.md), [manifest](checks/whole-proof-287.sha256). The new spatial and shape estimates have explicit corrections. The spatial moment is bounded at scale $k^{2/(r-2)}\log^B k$ below six moments, $\sqrt k\exp(B\sqrt{\log k\log\log k})$ at six and $\sqrt k\exp(B(\log\log k)^2)$ above six.

## 2026-12-13 14:50 UTC · A detour next to a winning path under (SD4)

In a positive loss term, take the full ordinary winning path to $k$ and at the selected age $s$ let its station be $y$. If $H_y-H_{y+1}>r$ at this cut, a straight segment of right moves into $y$ allows a local resampling. Trace that path a distance $l$ back while straight. At each of these steps $j$ the station immediately to the right of the path has height lower than the path by at least $r$ minus the partial sum of the differences on the two parallel strings from this station to the cut. Thus up to a first large difference the competing heights have a margin. If a very negative off-path weight drives the partial sum, raising it within the margin cannot affect any height to the left up to and including $y$ at the cut. A modified path to the left would have to cross the selected path, but a new best prefix reaching the path from the right must first use a right neighbor with improved height. Changing those weights affects no continuation in the definition of the loss. I will check this as a way to bound large negative weights under the actual selection of the loss gap.

## 2026-12-13 14:53 UTC · Converting positive time area to an ordinary loss by sampling a shared weight

Work with upper support zero. In 131, (LM2)–(LM3), at a tie price $\lambda$ write $\Delta=U_x+g_x-g_{x+1}$ so $v=a+s+\Delta$, with $g$ the priced ordinary continuation and $x$ its boundary. A positive density requires $a,v\le0$. In particular if $a\ge-s/2$ then $\Delta\le-s/2$ and (LM10) is bounded above by $S(a)F(-s/2)$. Realize $S(a)$ by drawing the unused $W_{x+1}>a$. In the ordinary chain at this price take $y_{i+1}$ for all input sites before the extra layer $U$, including $y_{x+1}$ at site $x$. If the fresh $U_{x+1}>\Delta$, there is an ordinary left loss at this age covering the level $A+a+U_x+g_x$. The earlier left competitors in (LM2) are exactly those of this loss, and the right exterior is bounded by that level plus $s$ with $y_i$ at indices $>x+1$. Need to control the untested right boundary and the change from $y_i$ to $\max(y_i,y_{i+1})+U_i$. The latter is the one-step advance along the other axis. A large loss cost could be charged to a second variance comparison instead of requiring a uniform bound a priori.

## 2026-12-13 14:54 UTC · Compare compressed time advances with several large shifts

For $C_m(P+t,h)$ with $P_i=y_{i+1}$ advanced right by one, couple through $x$ using $U_i$ and to its right by $W_i$ as in EL1. The dependence preventing this comparison from being one-sided is only at $y_{x+1}$ from $W_{x+1}$. If the boundary goes left after the update, the older mixed maximum uses the advanced profile only through $x-1$, so the correlation at that site disappears in it. At a fixed tie level in (LM3), try using a larger positive shift $t$ than $s$ to secure a *positive* gain of this comparison. Negative terms arise when the boundary instead stays. They have the small lower-tail factor in (LM10) if the upper support is zero, $s$ large and the height variable $a$ moderate. Tests with a much larger relative mark gap can use a corresponding larger shift. Need control by an iteration over the shifts, retaining the positive part of the signed comparison.

## 2026-12-13 14:58 UTC · Pointwise nonnegative comparison by mixing positive shifts for an upper bounded law

I tested the compressed maximum using $P_i=y_{i+1}$ on the left plus a shift $s$, and $h_i$ on the right in the notation of 156. For an example set $h_i=0$, $k=1$, zero later layers, terminal price $-1$, and take an upper bounded law with top atom at zero of subcritical positive mass and unbounded negative tail. Write $c=W_0$, $W=W_1$ in the update of $h$ and condition on $c$ and the next left weight $U_0=0$. With one step left to expand, the new mixed maximum equals $\max(c+s,W+s,W-1)$, while the older one in expectation equals $\max(c+s,W'+s,W-1)$ with an independent $W'$. The older boundary stays since $U_0>W-1$. For $s\ge0$ the expectation difference is $-\mathbb E(W-1-\max(c+s,W'+s))^+$, strictly negative for $c<-s-1$, and otherwise nonpositive. Any probability mixture of these shifts with finite first moment retains a strict loss at some such $c$, even after averaging the two fresh weights $W,W'$. The argument cannot discard these terms at each conditional update. The example does not rule out a bound by summation, or averaging also over continuation and exterior data.

[Attempt record](results/156-young/proof.md)

## 2026-12-13 14:59 UTC · Reconstructing the off-path replacement

For a positive loss interval of 285 at shift one and an absolute level $z$ with $M-z\in[R,2R]$, take the first $y\ge x$ whose ordinary score exceeds $z+R/2$. The shifted test in the actual gain forces $H_y-H_{y+1}>R/2-d$. Along a selected maximizing history to $y$, consider any site strictly to its right at $j$ steps back, for instance the immediate neighbor. Restore a very negative weight there to a bounded value. Even if this increases the height at $y$, the changes $\delta_i$ at the cut are nondecreasing for $i\le y$, by crossing with the original path to $y$ (and paths to intermediate sites). Use $z'=z+\delta_x$. Then the loss at $x$ persists at this new absolute level. The first station $y'$ exceeding $z'+R/2$ is at most $y$. If $y'<y$ or if $\delta_y>0$, every new maximizing history to $y'$ uses the replaced site. Otherwise $y'=y$ and the path to $y$ on the left is unchanged. Using leftmost winners recovers the old neighbor. Thus for fixed age offset and distance there are only two possibilities for the changed station in the new array. The larger allowance $M'-z'\le 2R+O(|W_{\rm old}|)$ still yields a disjoint triangle bound. This avoids any assumption of independence under the selected cut.

## 2026-12-13 15:01 UTC · A negative-weight estimate at the selected cut

[288](results/288-loss-resampling/proof.md), [whole-proof check](results/288-loss-resampling/whole-proof-check.md), [manifest](checks/whole-proof-288.sha256). At a cut selected by the price and loss level, a low weight at any prescribed offset to the right of the selected past history obeys (LR3), with no time factor. Restoration still gives at most two possible sites after changing the level. The reflected version controls the other side.

## 2026-12-13 15:05 UTC · Selected lower deviations on a detour

[289](results/289-off-path-block/proof.md), [whole-proof check](results/289-off-path-block/whole-proof-check.md), [manifest](checks/whole-proof-289.sha256). Restoration extends to decreasing events on deterministic blocks strictly beside the selected history. In particular the negative detour error along a straight run of length at most $R^\gamma$, any $\gamma<2$, has summable mass on dyadic loss shells.

## 2026-12-13 15:09 UTC · Using the one-site compression in 142 over an overlap of two stations

I tried to replace the left heights in (PG3) by $H_t(i+2)$ while retaining the right heights $H_t(i)$. The lost predecessor can have no substitute. With the last two scores at $0,1$ equal to $0,1$ and all available weights zero on the layer, take preceding heights zero except $H_{t-1}(2)=10$. The mixed maximum at the last cut is 10. The older boundary is $-1$ and its maximum is 1, with station 2 unavailable to either group. This algebraic test uses overlapping compressed outputs. The same issue is possible for ordered compressed outputs by taking a longer continuation with a preference change and large weights at the two middle sites on the continuation. The one-step argument cannot use the preferred child to cover all the overlap. I am using a gap between the inputs as in 285, which permits fresh weights at all gap stations.

[Attempt record](results/142-price-gains/proof.md)

## 2026-12-13 15:10 UTC · Ordered-output check of the previous failed comparison

For ordered compressed outputs take terminals $0,3$, right price $-1$ and two remaining all-zero layers. The continuations at $-2,-1,0$ equal zero and at $1,2,3$ equal $-1$. Use the same preceding heights and zero ordinary update. Give the ordinary weights at overlap stations $1,2$ to $-1,0$ by their higher continuations, and let the two fresh samples at $1,2$ be $2,0$. The boundary moves to $-1$ and the mixed value goes from $10$ to $9$ because the height at 2 now sees continuation $-1$.

## 2026-12-13 15:12 UTC · Telescoping two different translations in one time average

In drafting (FS6) I first averaged both the advanced and translated profiles over a time parameter $u$. Translating the chain spatially by $u$ for the translated comparison preserves each summand's law but changes the joint law of the summands, so this does not prove convergence of that average in second norm. I use the joint average over a square of starting stations and times instead. Both translation vectors then leave only a boundary of order the side length.

[Attempt record](results/290-fresh-strip/proof.md)

## 2026-12-13 15:13 UTC · A strip insertion and an all-age bound on improvable contacts

[290](results/290-fresh-strip/proof.md), [whole-proof check](results/290-fresh-strip/whole-proof-check.md), [manifest](checks/whole-proof-290.sha256). An independent strip along the price boundary gives an exact price integral (FS2) for all widths and lifts. (FS5) pays the relative fourth-power bound of 144 for contacts that a strip of width $O(R^2)$ can improve by $R$ within $O(R^3)$ steps with fixed positive probability.

## 2026-12-13 15:24 UTC · Three-path domination and the forward detour

[291](results/291-loss-paths/proof.md), [whole-proof check](results/291-loss-paths/whole-proof-check.md), [manifest](checks/whole-proof-291.sha256). Three chosen paths at a loss give upper-deviation bounds everywhere off those paths. Increasing weights to the right of the future arm preserves the crossing within the changed layers. (LP8) excludes right winners at distances $1$ to $R^\rho$ with initial run at most $R^\gamma$ for $\gamma<2,\ \gamma+\rho<r-2$, apart from summable errors.

## 2026-12-13 15:34 UTC · Using path length for the upper clipping event as well

In (AC3) the use indicator is increasing in the site's weight. This pays for a lower-tail test, but for an upper-tail test the product inequality goes in the opposite direction. For two one-site paths with weights taking $0,2$ independently, each equal to 2 with probability $p\in(0,p_c)$, clipping above at 1 changes the maximum with probability $2p-p^2>p$ even though the path length is one. The upper volume term remains in (AC4).

[Attempt record](results/292-separate-clip/proof.md)

## 2026-12-13 15:35 UTC · Path length suffices for the lower clipping error

[292](results/292-separate-clip/proof.md), [whole-proof check](results/292-separate-clip/whole-proof-check.md), [manifest](checks/whole-proof-292.sha256). Raising low weights in an optimized score costs only path length. (AC4) separates the two tail costs, so the rates of 287 now use any polynomial exponent of the positive tail alone, keeping some absolute moment above five.

## 2026-12-13 15:38 UTC · Centering both clipped arrays by the original shape at all lengths

The crude error from changing the shape over length $s$ at cutoff $U$ is $O(sU^{1-r/2})$. This is not bounded by $s^{1-\epsilon}$ up to exponential lengths in $U$. I keep each clipped shape throughout the long-path direction tests, using the uniform constants of 153 and 154. The comparison between the two environments in the short detour only needs an exact score loss at a low vertex.

[Attempt record](results/293-negative-interior/proof.md)

## 2026-12-13 15:40 UTC · A route avoiding all very low interior sites in a long slab

[293](results/293-negative-interior/proof.md), [whole-proof check](results/293-negative-interior/whole-proof-check.md), [manifest](checks/whole-proof-293.sha256). Two cutoff environments and $N+1$ possible routes around sparse defects give (NI1)–(NI2). Away from the terminal window a weight below $-U$ is avoided on every affine optimizer, except for a stretched exponential error times a polynomial in the duration and a separate upper-tail event.

## 2026-12-13 15:44 UTC · Coupling up to stretched exponential lengths and polylogarithmic loss

[294](results/294-lower-tail-coupling/proof.md), [whole-proof check](results/294-lower-tail-coupling/whole-proof-check.md), [manifest](checks/whole-proof-294.sha256). Under a stretched exponential upper tail, clipping at $\pm U$ gives stationary differences within $O(U^{1-r/p})$ in $p$-norm through distances $\exp(c U^\eta)$ for every $2<p<r-1$. The terminal proof uses the actual number of defects. (TC3) gives a polylogarithmic correction to $\sqrt k$ and the matching logarithmic modulus for $f'$.

## 2026-12-13 15:45 UTC · Increment saved

Verified 2888 files through 294 including 583 new or changed relative to 02:59. Archive `preservation/C1-20261213-1545UTC-from-20261213-0259UTC.tar.gz`, SHA-256 `2dce9db7bdc94358e44eaac35f5873b767a7ecb4e75e1cf36ae184ac209b983c`.

## 2026-12-13 15:54 UTC · Cancelling the upper bounded time density at every fixed relative mark

I fixed $w=v-a-s>0$ in (LM2)–(LM3), normalized the upper endpoint to zero and tried to dominate the positive terms by negative ones at other shifts with this same $w$. When $q=A$, $a+s<0$ gives the nonnegative spatial density with its cutoff. When $a+s>0$, $v>w>0$ so both survivals in (LM10) vanish. With an unbounded negative tail, $y_x$ sufficiently low and a nontrivial upper part of the law the first case gives positive mass on a set of marks. Mixing positive shifts at this fixed relative mark and fixed $U_x$ cannot cancel that contribution. This leaves comparisons that change $U_x$ or use the continuation.

[Attempt record](results/131-large-marks/proof.md)

## 2026-12-13 15:54 UTC · Using a one-site overlap as a second ordinary loss to constrain the omitted right competitor

For the event in the 14:53 note I tested (SD3) with left input $H_{i+1}$ and right input $H_i$ without recentering. Even after duplicating the repeated layer weight independently, the positive gains in the expansion are identically zero. At $a<b$, the competitor $H_{x+1}+z_{x+1}$ beats the omitted $H_{x+1}+a$. At $a>b$, $H_x+z_{x-1}$ beats $H_x+b$. The change in the comparison with the original shared sample is the spatial area itself. Introducing a lift recovers the signed correction in 121, whose sign is uncontrolled here. Also the actual later ordinary comparison on the right includes a new incoming option from the shifted neighbor. It can exceed a bound on $y_i+g_i$ despite every $U_i\le0$. For example at $i>x+1$ one can take $y_{i+1}=0$, $y_i=-M$, $g_i=0$, $g_{i+1}=-M$ and $U_i=0$ in this algebraic comparison.

[Attempt record](results/285-spatial-deletion/proof.md)

## 2026-12-13 15:57 UTC · A selected-cut estimate using the preference region on both sides of the cut

[295](results/295-preference-resampling/proof.md), [whole-proof check](results/295-preference-resampling/whole-proof-check.md), [manifest](checks/whole-proof-295.sha256). Raising any collection of weights on the right-preference side before and after a selected cut leaves a nearby strict loss. By counting resampled sites in absolute coordinates, (AR1) pays only the box area. (AR5) gives a simultaneous pair of ordinary score tests around that cut, with the specified side and path restrictions.

## 2026-12-13 16:05 UTC · Propagating an arbitrary winning direction from (AR5) at the selected loss

I tried to run the successive slope comparisons in 154 along the full maximizing path for the priced right terminal. (AR5) pays for an upper score only on a segment avoiding the three paths of 291. The right winner may go through the selected station $x$ and follow the chosen right suffix, or merge into it at a later step. The segment then need not satisfy the upper test. On the lower side, preference of the endpoints does not put every route joining them in the right region. Thus the ordinary two-sided premise of (SLP4) has not been established for the successive doublings.

[Attempt record](results/295-preference-resampling/proof.md)

## 2026-12-13 16:05 UTC · Replacing the square root constant by a growing normalization in the conditional theorem

I considered using $A=C_k\sqrt w$ on a band of widths with a growing constant from 287 or 294. In the strict loss proof of 139 §4 the lower bound for the expected positive part of a spatial increment over a cost $MA$ needs a fixed positive multiple of $A$ uniformly along the sequence. The lower bounds of 138 are for fixed multiples of $\sqrt w$ with constants depending on the multiple. A large second moment at a single record width would not provide those lower tails at all the other widths. I did not obtain the uniform strict loss, hence cannot invoke the conditional proof with that normalization.

[Attempt record](results/139-one-moment/proof.md)

## 2026-12-13 16:05 UTC · Inferring bounded pair deficit from the inverse level representation and its first-order limit

The attempted last step from (PO2)–(PO3) of 211 to a uniform upper bound in (PO4) fails already for the spatial counting argument. Here is a check on that implication alone. For each $n\ge1$ independently, make a stationary sign process $\xi_i^n$ by replacing its sign with a fair independent sign at each integer site with probability $2^{-n}$ and otherwise retaining it. Use the last replacement in the infinite past, so all processes together are a factor of spatial i.i.d. data. Set $Y_i=c_0\sum_{n\ge1}2^{-n/4}\xi_i^n$, with $c_0>0$ small enough that $|Y_i|\le1/2$. Use stationary masses $1+Y_i,1-Y_i$ for the two level partitions, pinning their sums at zero. Both have mean one and their sum is identically two. Thus the spatial change of variables in 211 §3 applies, and ergodicity gives the first-order inverse limits there. But the count $P_k$ has deficit
$$
                    k-P_k=c_0^2\sum_{j=1}^k\sum_{n\ge1}
                              2^{-n/2}(1-2^{-n})^j .
$$
This follows by independence and the probability of no replacement over $j$ steps. The deficit is $o(k)$ by dominated convergence and Cesàro averaging, yet at least $c\sqrt k$ by taking $n=\lceil\log_2(2k)\rceil$, since $(1-2^{-n})^j\ge1/2$ for $j\le k$. The two partitions satisfy the spatial inverse calculation and have bounded increments. They have no asserted LPP dynamics or meeting law. In the actual problem the unresolved error comes from optimizing the crossing index using the same two random partitions.

[Attempt record](results/211-pair-occupation/proof.md)

## 2026-12-13 16:07 UTC · Pause at Ahmed's request

Finished checking the obstruction in 211 and recorded the example in FAILED.md. The general goal is paused and open. Strict concavity has its author proof in 149. The general linear spatial variance bound and the Brownian conclusion are unresolved. Result 295 is the last checked proof. [HANDOFF.md](HANDOFF.md) and [checkpoint.md](checkpoint.md) give the first unsupported step, precise proof scopes, failed approaches and the next test if resumed. The preservation increment for this pause is `preservation/C1-20261213-1607UTC-from-20261213-0259UTC.tar.gz` with its catalog and digest.
