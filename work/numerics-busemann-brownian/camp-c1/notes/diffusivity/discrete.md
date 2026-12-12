# Countdown delays for the stationary exclusion construction

## Positive integer waiting times

Assume the hypotheses of [Theorems 1 and 2](general.md), with the following changes.

* The law $F$ is supported on $\{1,2,\ldots\}$. If its essential supremum is finite, require the atom there to be below the oriented percolation threshold.
* The process runs in integer time, with possible simultaneous swaps at different bonds. At each tick the successful swaps act on pairs active just before the tick. A pair activated at tick $s$ first jumps at $s+W$ where $W$ has law $F$. The ergodicity and stationarity assumptions refer to integer translations in space and time, the Palm law to conditioning on a jump at bond zero at time zero. The intensity $J$ is the probability of that event.
* The configuration used in the spatial moment and limit assumptions is the stationary occupation string immediately after a tick. Independent lists of unused waiting times after the tick may be read in the order of future activations, conditionally on the trajectory through that tick.

**Proposition 1.** The conclusions of Theorems 1 and 2 hold under these modified assumptions, with the same separate hypotheses on contacts, flux and spatial sums as in those theorems.

**Proof.** Add a common independent phase uniform on $(0,1)$ to all tick times and hold the configuration constant between ticks. This is a stationary process under real time translations. Its invariant events are constant at almost every phase by the discrete space-time ergodicity, and then constant across phases by translation on the circle. The Palm construction in (T5) returns precisely conditioning on a jump at the prescribed bond and tick. Neighboring bonds cannot jump simultaneously since their preceding active pairs would overlap. Thus the indices in Step 1 of Theorem 1 may use the configuration before all the jumps of the anchor tick. The two activators of a pair may jump simultaneously with each other, which is allowed by the maximum in (T4). The Palm bijection in Step 2 does not require any strict order between jumps at different bonds. For Step 3, use the integer list property immediately after the anchor tick, including any simultaneous activations and their assignments. The vertices $x\le-e$ still have strictly later activations. The remaining arguments use moments, stationarity, ergodicity, positivity, the shape theorem and the differentiable unique-contact case of [GRS, Theorem 3.1(i)](../../sources/1510.00859v2.pdf), all valid under the stated assumptions. No step requires a unique maximizer. This proves the assertions.

The Palm gap moment condition follows if the constant word probabilities are superpolynomially small and the residual law after any positive-probability age has all moments uniformly in age. Indeed the after-tick string conditioned on a jump at zero has density at most $1/J$ relative to the unconditioned after-tick string. The next jump requires two nearest external holes and particles to move to the central sites as in Lemma 3 of [the general construction](general.md), then a fresh waiting time. The external active residuals retain their residual laws given ages and successes at the tick, because the original services were assigned independently at activation. More explicitly a service active over the most recent tick survived the increment in its age. All observations through that tick only require that it survive to that age, and its value beyond that age has no effect on any observations. This is justified by exposing services successively by their conditional hazard coins at each tick. Sum conditional bounds and use the constant-word tails.

## Modified geometric law and a ring identity

For the remaining calculations reflect space, so particles move to the right and the active pairs are $10$. Take
$$
 \mathbb P(W=1)=r,\qquad
 \mathbb P(W=j)=(1-r)(1-p)^{j-2}p,\qquad j\ge2,
 \quad 0<r<1,\quad 0<p\le1. \tag{N1}
$$
The case $p=r$ is the geometric control. In a ring of length at least four, a state just after a tick can be represented by an occupation string $\eta$ and a mark $z_i=1$ at each pair $01$ formed by the swap at bond $i$ in this tick. Every other $z_i$ is zero. Write $A(\eta)$ for its $10$ positions and $I(\eta)$ for its $01$ positions. At $i\in A(\eta)$ the success probability at the next tick is $r$ if $z_{i-1}\vee z_{i+1}=1$, otherwise $p$, independently given the state. Indeed the mark condition means that at least one of the two sites changed, precisely the condition for a new activation.

For a subset $y\subset A(\eta)$ write $\eta^y$ for the result of these disjoint swaps. Write $w_0(1)=p$, $w_1(1)=r$ and $w_l(0)=1-w_l(1)$. An unnormalized stationary weight $\pi$ obeys
$$
 \pi(\eta^y,y)
  =\sum_{z\subset I(\eta)}\pi(\eta,z)
       \prod_{i\in A(\eta)}w_{z_{i-1}\vee z_{i+1}}(y_i). \tag{N2}
$$
This is necessary and sufficient since $(\eta^y,y)$ uniquely determines $\eta$.

A candidate weight uses the matrix product trace of the word with $1,0$ replaced by $D,E$ and each marked $01$ by one tile $F$. With scalar weights, given $\eta$, the marks are independent with common probability $a=F/(DE+F)$. For all such weights positive, on an isolated peak with at least two ones and two zeros, (N2) requires $p=a$. At a peak with exactly one adjacent eligible mark it requires $(1-a)p+ar=a$. Thus only $r=p$ works, as is checked by $F=pDE/(1-p)$ at these parameters.

## Alternating words

Let $D,E,F$ be finite square matrices of the same size with real or complex entries. For strings formed by cyclic repetition of $10$ the identities (N2) for an arbitrary binary success word $y_1,\ldots,y_m$ require
$$
 \operatorname{tr}\biggl(\prod_{j=1}^m A_{y_j}\biggr)
 =\operatorname{tr}\biggl(\prod_{j=1}^m B_{y_j}\biggr),\quad
 A_0=DE,\quad A_1=F,\quad
 B_y=\begin{pmatrix} w_0(y) ED&w_1(y) F\\ w_1(y) ED&w_1(y) F\end{pmatrix}. \tag{N3}
$$
Indeed an incoming unmarked valley contributes $ED$ and a marked one contributes $F$. The row of $B$ records the previous mark and the column the current one.

**Proposition 2.** Suppose $p\ne r$. There are no such matrices with both $DE,ED$ rank one and $\operatorname{tr}(DE)\ne0$ satisfying (N3) for all $m\ge2$.

**Proof.** Set $X,Z$ formal variables, $P=(1-p)X+pZ$, $R=(1-r)X+rZ$. Taking powers of the two matrix pencils in (N3) gives equal power traces for all orders $m\ge2$, hence all $m\ge1$. In fact their nonzero eigenvalues agree with multiplicities by the Vandermonde system from these powers at any fixed $X,Z$. Their characteristic determinants therefore agree. Taking the Schur complement in the right side gives
$$
 \det(I-X DE-ZF)=
 \det(I-RF)\det\big(I-P ED-R^2 F(I-RF)^{-1}ED\big). \tag{N4}
$$
Write $c=\operatorname{tr}(DE)$, $f=\operatorname{tr}(F)$. Equality of the order-one traces gives $(1-r)f=pc$. The left side of (N4) is $\det(I-ZF)-X Q(Z)$ with $Q(0)=c$ by rank one. The right side, at fixed $R$, is affine in $P$ with coefficient $-c\det(I-RF)$ by rank one of $ED$. Comparing coefficients of $Z$ after $X=(R-rZ)/(1-r)$ and $P=((1-p)R+(p-r)Z)/(1-r)$ shows $\det(I-RF)$ has degree at most one, since the left side at fixed $Z$ is affine in $R$. Thus $\det(I-ZF)=1-fZ$. With $X=(R-rZ)/(1-r)$ and $r>0$, the left side can be affine in $Z$ at fixed $R$ only if $Q$ is constant. But now its $Z$ coefficient is constant in $R$, whereas the right side has coefficient $-c(p-r)(1-fR)/(1-r)$ with $cf\ne0$. This contradiction proves the claim.

Proposition 2 is an obstruction for this subclass of finite matrix product laws on all rings. It does not exclude higher rank, other state spaces or an invariant infinite-volume law.

## A failed gauge with invertible matrices

The sum over $y$ in (N2) compares tilings by $D,E$ and $F$ at $10$ versus $D,E$ and $F$ at $01$. A sufficient condition for the sum is
$$
 N=DE+F=AB,\quad M=ED+F=BA,\quad [A,D]=[B,E]=0.
$$
Indeed for cyclic runs $1^{d+1}0^{e+1}$ the products of $D^d N E^e=A D^d E^e B$ have traces equal to those of $D^d E^e M$. Suppose $A,B$ are invertible. Define $S=A^{-1}D$, $R=B^{-1}E$, $H=SR=D M^{-1}E$, $t=1-p$, $h=1-r$. Inverting the success and failure weights gives an extra symbol for an old peak, one with neither adjacent valley marked. Its output tile is
$$
 \frac{DE-hN}{t-h}=A C B,\qquad C=\frac{H-hI}{t-h}.
$$
On the input side either adjacent valley factor $M$ is restricted to $ED$ if it lies next to this peak. Thus a sufficient local test for an isolated old symbol is
$$
 D C E=D E,\quad D C M=D E D,\quad
 M C E=E D E,\quad M C M=(ED)^2. \tag{N5}
$$
These equalities permit changing the symbol in arbitrary surroundings of ordinary peaks by substituting the restricted valley factors. There would be extra tests for neighboring old symbols.

**Proposition 3.** In positive finite dimension with $p\ne r$, $0<r<1$, $p>0$, the displayed gauge conditions with invertible $A,B$ preclude (N5).

**Proof.** The last condition gives $C=M^{-1}(ED)^2 M^{-1}$. Substituting into the second gives $H D E D=D E D$. Therefore $C D E D=r D E D/(r-p)$. It follows that the image of $DED$ lies in that of $C$, and the last formula for $C$ bounds its rank above by the rank of $DED$. Hence the images agree and $H C=C$. The equation $(H-I)(H-hI)=0$ and $h>0$ now imply that $H$ and consequently both $D,E$ are invertible. Thus $H=I$ and the first condition reads $r D E/(r-p)=D E$, a contradiction. This tests only the stated local equalities.

## A second description with phases at active pairs

A positive integer service law of finite phase type starts an active pair in a phase sampled from the row $\alpha$, uses a substochastic transition matrix $P$ for failures, and succeeds with probabilities $b=(I-P)\mathbf1$. Success vacates the pair and any new active pair starts independently from $\alpha$. A matrix candidate for the stationary weight uses $D,E$ for unpaired sites and a tile $F_t$ for a current $10$ in phase $t$, using all such active pairs. This is a different convention for $F_t$ from (N2). Write
$$
 H_t=\sum_s P_{st} F_s,\qquad G=\sum_s b_s F_s.
$$
For each cyclic run $1^{d+1}0^{e+1}$ give the adjacent valleys flags $l,h\in\{0,1\}$ indicating success of their previous reverse-oriented pairs. The incoming block matrix has entries
$$
 K_{det}(l,h)=
 \begin{cases}
 D^{d-l} H_t E^{e-h}G^h,&d\ge l,\quad e\ge h,\\
 \alpha_t D^{d+1-l} E^{e+1-h}G^h,&\text{otherwise}.
 \end{cases} \tag{N6}
$$
This enumerates the marked valleys consuming their outer sites, the old active pair if it survives on the two central sites, and the new activation with phase probability $\alpha_t$ otherwise. Stationarity requires equality of cyclic product traces with the blocks $D^d F_t E^e$.

For a right intertwiner from the latter to (N6), sufficient identities are
$$
 [U_0,D]=0,\quad U_1 D=U_0,\quad [L,E]=0,\quad
 L=E U_0+G U_1,\quad
 U_1 F_t=\alpha_t L,\quad
 U_0 F_t=H_t U_0+\alpha_t D G U_1,\quad H_t L=U_0 F_t E. \tag{N7}
$$
To check them, the two rows at $d=e=0$ give precisely the two equations with $F_t$ after $U_0,U_1$. With $e>0$, use $H_t E^{e-1} L=U_0 F_t E^e$ and $\alpha_t E^e L=U_1 F_t E^e$. For $d>0$ left multiplication by $D^{d-l}$ gives $U_l D^d F_t E^e$. An intertwiner alone need not give equality of traces. Additional control of the complement or the infinite-volume boundary vectors would be required.

Put $\beta=\alpha P$. Multiplication of the last equation of (N7) by $U_1$ gives
$$
 \beta_t(L^2-L U_0 E)=\alpha_t U_0 G U_1 E.
$$
If $\beta$ is proportional to $\alpha$, the waiting law is geometric. Otherwise $U_0 G U_1 E=0$ and $L^2=L U_0 E$. In particular $U_1$ cannot be invertible in a stationary solution assigning positive probability to $1100$ for nongeometric service, since $U_1 F_t=\alpha_t L$ would force i.i.d. phases $\alpha$ given the string. In an after-tick occurrence of $1100$, the central peak must already have existed before the tick and failed, since a newly active peak has a neighboring $01$. Its phase then has law $\beta/(\beta\mathbf1)$, conditionally on this after-tick occupation event. Indeed the other pre-tick peaks use independent phases and transitions, so all that the occurrence requires of the central peak is failure. This contradicts the asserted independence when $\beta$ is not proportional to $\alpha$. A direct matrix contradiction when $U_1,D,E$ are invertible and $\beta$ is not proportional to $\alpha$ also follows from $U_0 G U_1 E=0$ and positive success probability.
