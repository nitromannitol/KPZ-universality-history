
\section{Exchanging neighborhoods of meetings}\label{tresponse}

We give the reduction to the comparisons of M and P.
We specify both the output of those comparisons and the
checks needed to use their proofs. In particular we will not
assume the conclusion of a model universality theorem.

Take $n$ dyadic. Use time steps $d$ of Lemma~\ref{tlocal} up
to time $n$. Give two ordered finite groups $A<B$ of starts
separate deterministic offers and optimize to a free end.
Write $M_A,M_B$ for the best totals and $M_B^+$ for the
total when all starts in $B$ are moved right by $\rho$,
carrying their offers. Put $\Delta=M_A-M_B$,
$\Delta^+=M_A-M_B^+$. For a bounded test $\phi$ the change
integrated over a common lag on the second group is
\begin{equation}\label{tchange}
 \mathcal R(\phi)=\int_{\R}\phi(u)
       \E[\max(M_A,M_B^++u)-\max(M_A,M_B+u)]\dd u .
\end{equation}
Stationarity gives equal means for $M_B,M_B^+$, so one can
subtract their difference above lag zero to obtain absolute
integrability also inside the expectation.

\begin{proposition}\label{tresponseprop}
\proved There are $\mu,\theta>0$ and choices of $d,\sigma$
as above and $\rho$ on the grid such that with
$t=n^{1-\mu}$ and $w=W_t$,
\[
  \rho/w\to0,\qquad
  \mathcal R(\phi)=\rho\Gamma_n\,\E\phi(\Delta)
       +O\left(\rho n^{-c}(1+\sqrt w\,\Lip(\phi))\right)
            \qquad (|\phi|\le1)
\]
for a common $\Gamma_n\ge0$ for all the experiments with
starts in $[-n^\theta w,n^\theta w]$, separation between
groups at least $n^{-\theta}w$ and offers bounded by $n^3$
in magnitude. The constants are uniform for the given
family of laws. The coefficient is for one field law at
a time.
\end{proposition}

We prove the proposition in the next three subsections.
We use M, Theorem 35.1, with P, Sections 3--6. More
precisely we use their matrix proofs with the following
inputs. This matters since $V_{ij}$ in \eqref{trepair}
is neither an independent pair update nor necessarily
increasing in any of its inputs.

\subsection{Time intervals and the first meeting}

All dyadic times in the required ranges are retained, in
the terminology of M. Take the exponent $\eta$ in the
growth and ratio bounds of M to be $1/100$ or smaller.
The powers $1/3,2/3$ and $u_l=a_l=l^{-1/3}$ satisfy
M, (11.3), the growth bounds on ratios used in Sections
23--35, and (31.2). In particular, at fixed $l$, $F_l$
and its conjugate are locally uniformly Lipschitz, and
for each $p$ the chord inequality is
\[
        -\lambda x^2/j\le -p x+j p^2/(4\lambda).
\]
The moving velocity is zero. We use the time cutoffs of M,
(23.2) and (25.1), so $L_0/d,r/L_0,W_r/R_0$ are at least
a fixed positive power of $n$. When an earlier size is
needed between fixed powers of a parameter we may choose
any dyadic size between them, ensuring the smaller margins
specified there by taking $n$ larger. All comparisons
between grid positions by translation use multiples of $q$.
In particular integer translations and cell boundaries
of M are allowed. A polynomial list of sites remains
polynomial on this finer grid.

\step{The hypotheses of M, Lemma 23.1}
Here are details since the tests must be measurable on
their own time intervals, even though the comparison to
$K$ was on a larger probability space. Take an interval
of length $h$ in M, (23.3), test in units $l,W_l,S_l$,
and use $j$ for duration in these units, $x$ for
displacement, $y$ for either specified end position
relative to the moving origin. For $h\ge l$ and $j\ge1/32$
use dyadic durations $J/2\le j\le J$ and
\eqref{tbox}, giving error at most
\[
 C z J^{1/3}
  (1+\log(2+h/l+|y|+|x|))^C
\]
above or below $-\lambda x^2/j$ for the continuous
scores, with exception $C e^{-c z}$ for $z\ge1$.
Indeed at each such size cover the times and positions
by boxes in its units. The polynomial counts in $1+h/l$
and the distance of each position from the origin,
including the factor in \eqref{tbox}, are summable after
the indicated logarithmic enlargement. Transfer upper
bounds for every path by Proposition~\ref{tproducts}.
At $|x|\le D j$ transfer the lower bound too, since
$l\ge d$ and this is a permitted cone. In the upper bound
to remove $|x|$ inside the logarithm for large velocities
one may instead use \eqref{tcell} from the indicated end,
reserving half its quadratic penalty for summation.
The term $-c x^2/J$ absorbs $D|x|$ for $|x|>C_D J$.
This gives the two chord bounds in M, (23.5)--(23.6),
with room in the exponent $1-\eta/2$.

For $j\le1$ use boxes at duration $h'=\min(h,l)$,
with \eqref{tcell} for every shorter piece. In $l$ units
this gives an upper bound for the score plus $D|x|$
of order
\[
 C z (h'/l)^{1/4}(1+\log(2+h/l+|y|))^C .
\]
Indeed the point scale gives $(h'/l)^{1/3}$ and the
quadratic term absorbs $D|x|$ at cost $C_D h'/l$.
For $h<l$ use part of the difference of exponents
to pay the factor $O(1+W_l/W_h)$ in the number of
spatial cells. For a short trial with one end free
take the same station at both ends. Apply \eqref{tbox}
on all dyadic lengths from $h'$ down to $d$, using
the same slack in the exponent for the time and space
counts. Use Proposition~\ref{tproducts} in the zero
velocity cone. At $1/32\le j\le h/l<1$ the lower chord
comparison above applies with the bounded change in
scale. This verifies the short trial and all three
bounds for any sufficiently small $\kappa_1>0$ in M,
Lemma 23.1. The approximation errors are smaller than
the smallest error allowances since $d\ge n^{31/32}$.
As there, use as $Z_{I,l}$ the first integer threshold
passing these tests on the matrices themselves. This
uses no input outside $I$. The preceding estimates
prove its tail up to rapid error.

Consequently M, Lemma 23.2, Proposition 23.3 and
Proposition 24.1, apply. Their proofs use deterministic
joining, the dyadic scale ratios and independence between
the time intervals. In the version with multiple
transpositions a translated exchange preserves the array
law since the columns are independent copies. Each
arrangement within a time interval still depends just on
the two samples there. This gives both the frequency
estimate and its conditional refresh version in M, including
the modulus and short-connection conclusions on passing
tests.


M, Lemma 24.2, applies as well. In its use of M,
Lemma 16.1 the derivative is $F_l'(x)=2\lambda x$,
bounded on each fixed interval, and the local chord
bounds are just those verified above after joining.
All the constants in pressure comparisons here use the
quadratic cost $\lambda x^2$ directly. No information
about derivatives of a microscopic shape is used.

\step{Forcing and counting}
For each fixed $B'$ at every required size $r$ there is a
crossing with both positions zero and score at least
$B'S_r$ in a fixed tube in $r$ units with probability
bounded below. For this statement take $B'>0$ and use the
construction of \eqref{tforce} with a fixed number of
subintervals depending on $B'$. It applies also at each
of the earlier sizes used there, retaining a smaller fixed
margin above $d$. The trial at any translated station has
the same bound. In particular the lower bound required
for M, (25.7), follows by taking the product of fixed
positive probabilities across the indicated time bands.
For connections at bounded velocities and durations between
two fixed positive constants in $r$ units, with ends
in a fixed compact interval, the simultaneous lower bound
$-C z S_r$ and confinement in radius $C z W_r$ hold
except with probability $C e^{-c z}$ up to rapid error.
Use \eqref{tbox}, Proposition~\ref{tproducts} and its
diameter bound on crossing paths. These events may be
tested on the local matrices when the conclusion is
restricted to the existence of the indicated connections.

Now P, Proposition 4.1, applies. To make precise the
independence required in its proof, define a meeting as
distance at most $3R_0+10$ at a common cut, and designate
the full reading interval of radius $R_0$ about the
entrance for each step. With no meeting the sets of
columns for the two steps are disjoint. The upper tests
on such paths have disjoint witnesses on the finite arrays
of independent marks. Likewise a test on the failure
of the access link preceding a high crossing reads only
steps before the crossing, and the final link only steps
after it. Thus both uses of disjoint occurrence in P,
Section 4, hold on these product spaces. Its link estimates
follow from M, Proposition 24.1, already verified, since
$R_0/W_r$ is small by a power. In the replacement of a
short band all steps reading changed data have both ends
in the enlarged region there, since their displacements
are at most $J<R_0$. The construction of the two new
witnesses, and the reconstruction at earlier centers
in the second moment proof, use only substitution of
matrix paths and the link estimates. No part of those
operations needs values at times interior to a fine
step. The changes have bounded density also given the
exterior in P, Proposition 4.1, since the independent
columns resampled are internal. We have thereby the
first and second conditional moment bounds M, (25.5),
and M, Corollary 25.2, including its restoration
property by the same link argument.

\subsection{Closeness and meetings for separate prices}

Use the problem of M, Proposition 29.1, with separate
additive prices on the two faces. Recall its conclusion.
In $r$ units, with a fixed time range bounded above and
away from zero, test paths with positions on the faces of
magnitude at most $H$, score at least $-H$, and distance
at least $1/H$ from any imposed walls. For any $D>0$,
at sufficiently large $L,H$ and $n\ge H^L$, all such paths
within $H^{-L}$ of optimal total are pairwise within $1/H$
at all cuts of time distance at least $1/H$ from the faces,
except with probability $H^{-D}$. In any fixed closed
interval of positive length strictly between the faces
each such pair also has a meeting, with the same conclusion
after increasing $L$. The bounds are conditional given
the exterior determining the separate prices.

For the first assertion use P, Proposition 5.2, with
Proposition~\ref{tanti} replacing P, Lemma 5.1. The
reduction in that proof uses M, (25.2) and (29.1),
for the following choice. Failure of closeness gives
a time band and a box crossed inside half its radius
by one path while the other reads no data there.
Only polynomially many boxes in $H$ are used. One
can select a shorter interval within that band and
two ends of the first path there in a common bounded
window in the shorter units. Its distance from the
box walls is at least $2H$ in those units. Again
only polynomially many choices are used. All shorter
lengths have the margins for Proposition~\ref{tanti}
by increasing the final $L$ as in P.

In this application the comparison at the selected
interval is exact. Give the window its best prefix
and suffix prices, determined outside that time
interval. For $V$ use the matrix maximum restricted
to read only the data in the box during the interval.
The best offer avoiding the whole box is measurable
off these data. If the failure occurs, this last
offer and $V$ are both within $H^{-L}S_r$ of the
full maximum. Indeed the second path gives the
avoiding offer, and the first path within half the
radius reads inside the box by the margin for $R_0$.
Both are allowed in the original optimization.
Apply \eqref{tantiineq} as in P with error exponent
larger than the sum of the enumeration exponents
plus $D+2$, then enlarge $L$ so the last tolerance
fits that of the estimate. This proves the first
assertion without a comparison to a microscopic graph.

For the second assertion the proof of P, Proposition 5.3,
now applies, using the first moment just verified. Its
cell-list bound is M, (29.1). The local tests on each
list use M, (25.3), Proposition 24.1 and the internal
input event of P, Proposition 4.1. All are tested using
only their indicated times, conditionally on the
exterior. The sum over lists uses independent time
intervals in each residue class. The resulting
$C/m$ bound on absence of a meeting over $m$ short
intervals needs only the first moment over all
potential centers, counted once each. Thus one may
take $m$ a sufficiently large fixed power of $H$.
As in P no bound for compatible tuples of events
on independent samples is required.


\subsection{The displacement comparison}

\begin{proof}[Proof of Proposition~\ref{tresponseprop}]
Take the ranges in M, Section 31, with the above $\eta$,
$\delta_1\in(0,10^{-8}\eta)$, $\delta_2=\delta_1/100$,
and $\sigma\in(0,10^{-5})$. Take $d,b,r_*$ dyadic
as in M, (31.1), and $h_0$ as in (31.4) using the common
separation exponent at $\nu=1/2000$. In the notation of
this paper $\mu=h_0/1000$, $\theta=\mu/1000$.
These produce M, (31.5)--(31.8), with horizon $n$ and
a common initial duration in the range for $q$ there,
which is a time unrelated to our station spacing $q$.
In particular, take
\[
 \rho=\lceil W_{r_*}\rceil,\qquad
 \tau_*=n^{2\sigma}S_d,\qquad
 G=S_{r_*}\log^{C_5}(2+n),\qquad z=n^{-3\delta_1}.
\]
Then $G^2/\rho=O(\log^{2 C_5}(2+n))$ and
$\rho/w$ tends to zero by a power.
The inequalities M, (21.1), (31.2)--(31.3), hold by
the same powers there, with $S_l^2=W_l$ exactly.
The steps of duration $d$ are grouped into slabs of
duration $b$. We use $C_5$ sufficiently large for the
movement estimates in M, Sections 21 and 31.

\step{Comparing one slab}
M, Sections 18--20, compare the shift moved across a
single slab with two independent copies of that slab.
Use P, Proposition 3.3, for the signed covariance.
Here are the inputs to those comparisons.
Stationarity applies also after shifting all later
data. The matrices have finite deterministic ranges,
nonempty rows and exact order, preserved on composition.
The localization and redraw requirements are supplied
by Proposition~\ref{tproducts}. In detail, free totals
and continuations concentrate around their conditional
medians on a redraw to within $G/40$ with rapid error.
The unconditional changes have that bound with a spare
constant, so missing the median entails a redraw
discrepancy with conditional probability at least one
half. Use the exterior cutoff $n^8$ of M, (21.2).
In M, (19.2)--(19.3) the free totals have absolute
value at most $2n^3$ with rapid error by the comparison
to $K$ and the offer bounds. The deterministic polynomial
entry bounds absorb every fixed moment on the exception. For separation
of the two shifted entrance sets the movement bound
on a slab is at most $\Lambda S_{r_*}/a_b=o(W_{r_*})$
for the near winners by M, (21.1) and the argument
at M, (21.4). Thus one can use independent copies
there, since the reading radius $R_0$ is smaller still.

P, Lemmas 3.1--3.2, compare the union and the intersection
of the two tightened exit tests. At a fine cut, decide
the designation of each station before exposing the
next step. Opposite groups have prefix margin at least
$\tau_*$ at the untightened lag. For the relevant prefixes,
redirection through the last $\lceil n^\sigma\rceil$
steps to any station within $3R_0+10$ costs at most
$C n^\sigma S_d<\tau_*/2$. Indeed at positive slab
exit time their duration is at least $b$,
$G/S_d+\Lambda=o(b/d)$, and the bounded velocity and
movement comparisons of Proposition~\ref{tproducts}
apply, with \eqref{tall} for the new lower chord.
At the first few steps use separation of the initial
positions as in P. Thus one can require this ability
to redirect in the designation, or proximity to the
corresponding starts on the early cuts. The input
sets to use from the two independent arrays are disjoint.
The resulting union and intersection comparisons justify
the two nonnegative weights of P without a sign assumption.
The weight estimates of M, Lemma 18.2, Proposition 19.3,
Lemma 20.1 and its comparison on two windows, now hold
by P, Proposition 3.3. These include stability with
loss $C/z$ on integrating in lag and level. In particular
there is no requirement of a continuous distribution
at fixed prices.

\step{Where to exchange}
Use M, Proposition 31.1, with the closeness and meeting
assertions just proved. The meeting test there uses
terminal offers equal to continuations on later,
independent times. For a shift and a redraw the prefix
repair uses the free comparisons in
Proposition~\ref{tproducts}. The preceding redirection
applies to both strict labels up to the entrance of a
contributing slab. The assertions of that proposition
therefore give the two retained mass bounds M, (31.9),
and the simultaneous location assertions on the
retained list. There are at most $n^{3\delta_1}$ retained
slab and cell pairs since the cell width is
$\lfloor W_n n^{-6h_0}\rfloor$, independent of the
finer station spacing.

Use M, Proposition 32.1, on the intervening dyadic
radii $[n^{1-4h_0},n^{1-3h_0}]$, with the time cutoff
comparable to $n^{1-6h_0}$. Its regular occurrences use
M, Lemma 24.2 and Corollary 25.2. Its test inside a
cylinder has separate prefix and suffix prices determined
outside, exactly as required above. In the nested expectation
the smaller boxes are contained in the larger cylinder.
The second conditional moment is available by P,
Proposition 4.1. This supplies the two meeting conclusions
on the specified fraction of radii, including for the
selected sites.

\step{The four rows and the involution}
For M, Section 33, use P, Proposition 6.1. Its version of
the changes on prescribed lines uses just the confined
high crossing proved above, the tail M, (25.2), and
the link estimates at durations comparable to the
chosen scale. Those estimates were verified in the
first subsection. The internal existence tests used in
a row depend only on its indicated columns and times.
Replacing a tube by an independent draw conditional
on its test has bounded output density. For each link
through at most three such time intervals the density
bound is the cube of the reciprocal of a fixed success
probability. This gives the changed links even though
old connections can be lost. The comparison on data
untouched between the marked steps uses the deterministic
reading intervals in Lemma~\ref{tlocal}, including on a
conditioning failure. The original bounds on fast
motions and on summed scores used there are just M,
(25.2)--(25.3).

The application of the resulting operation in M,
Sections 34--35, is as in P, Section 6.1. In particular,
the lower bounds on the prescribed lines use the new
links, and the connectors through the middle are
unchanged. Matching exterior prices on meeting bands
uses \eqref{tall} at durations comparable to $n^\sigma d$
with the redirection above. At bounded velocities
in $d$ units its error is at most
$C(\log n)^2 n^{\sigma/3}S_d$, so the total cost
is at most $C n^\sigma S_d$ as required. All identified
inputs in the comparison are copies of the same array
under a translation by grid stations and whole time
steps. The product law and deterministic reading
intervals give exactly the conditional exterior and
interior measures in M, Section 35. In particular a
transposition is a measure-preserving involution, and
the augmented interval tests are those of M,
Proposition 23.3. The conditional density argument for
finding a successful exchange uses no monotonicity
by P, Section 6.1.

These verifications allow the proof of M, Theorem 35.1,
from its comparison of the retained weights, with no
use of M, Sections 22 or 26--28. Specifically the common
$\Gamma_n$ is the sum of expected displacement weights
of the reference experiment at the beginning of M,
Section 35, divided by $\rho$. It is nonnegative, at
most $4G^2/\rho$. The error in that theorem is
$O(G^2 n^{-c}(1+\sqrt w\Lip(\phi)))$. Absorb the
logarithmic power into the exponent to finish.
\end{proof}

