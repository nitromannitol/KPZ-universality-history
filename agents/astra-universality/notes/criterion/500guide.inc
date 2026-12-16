
\clearpage
\section{Which local rules pass?}\label{sec:guide}

\begingroup\small
Use M for \citet{M}, A for \citet{Apps}, B for \citet{Best},
D for \citet{BD}, S for \citet{SP} and UAll for
\citet[Theorem \texttt{tails:allfive}]{UAll}.
For the landscape conclusion, P means proved here or in a companion,
C conditional on an unverified draft, O open. No P entry denotes
independent verification.
Use velocities in generating coordinates. Write $T(B)$ for
$u^5\PP(B>u)\to0$ and $E_r$ for $\PP(\eta>u)=O(u^{-r})$,
using the larger reward for a pair.
All directed vertex entries concern paid arrivals or departures.
Use the exclusion \textup{M (41.5)} only for maxima. In that
exclusion $p$ is the top atom, $p_c$ the oriented site threshold
and $\beta_p$ the limiting right edge speed from a half-line. Exclude
nothing if $p<p_c$, $\{1/2\}$ if $p=p_c$ and $[1-\beta_p,\beta_p]$
if $p>p_c$. For sums a common reward need only be nonconstant.

\medskip
\setlength{\tabcolsep}{3pt}
\renewcommand{\arraystretch}{1.15}
\newcommand{\cell}[1]{\raggedright\arraybackslash #1}
\noindent
\begin{tabular}{@{}p{.212\linewidth}p{.247\linewidth}p{.269\linewidth}p{.210\linewidth}@{}}
\toprule
\cell{Rule and noise}&\cell{Gain and exit}&\cell{Direction or local identity}&\cell{Status and proof}\\
\midrule
\cell{Gaussian or perturbed exponential at vertices, i.i.d.}
&\cell{Exponential tails on both sides}
&\cell{No top atom, all $0<v<1$}
&\cell{P, M 40.2, 41.3}\\
\cell{Bernoulli at vertices, i.i.d., $0<p<1$}
&\cell{Bounded}
&\cell{M (41.5) for maxima}
&\cell{P, M 41.3}\\
\cell{General nonconstant i.i.d.\ vertices}
&\cell{$E_6$ and $T(\eta^-)$}
&\cell{M (41.5) for maxima}
&\cell{P, M 50.3--4}\\
\cell{Same}
&\cell{$E_r$, $5<r<6$, and $T(\eta^-)$}
&\cell{Same and $0<-f''(v)<\infty$}
&\cell{P, M 50.4. Removing curvature C for both, UAll}\\
\cell{Same}
&\cell{$\E[(\eta^+)^5]<\infty$, $T(\eta^-)$}
&\cell{$0<-f''(v)<\infty$}
&\cell{P, exact by M 51.1, 66.2. Removing curvature O}\\
\cell{Pairs, independent by site}
&\cell{$E_6$, $T(D)$ in \eqref{pairtail}}
&\cell{Theorem~\ref{thm:allpairs}, arbitrary dependence}
&\cell{P, Corollary~\ref{assoc}}\\
\cell{Same}
&\cell{\textup{(T)} on the two best moves}
&\cell{Same and $0<-f''(v)<\infty$}
&\cell{P, B 1. Removing curvature O}\\
\cell{All twelve solvable pairs}
&\cell{Exponential both sides}
&\cell{Section~\ref{sec:twelve}, two tables}
&\cell{P, Corollary~\ref{twelve}, A 6.1}\\
\cell{Unoriented i.i.d.\ edge costs}
&\cell{Bounded above scores, $T(\min_{i\le j}\tau_i)$}
&\cell{Usefulness, all directions. $j=4,3,1$}
&\cell{P, Theorem~\ref{allfpp}, M 41.1}\\
\cell{Local changes at endpoints}
&\cell{\eqref{cobtest} and weak fifth cost for the entrance}
&\cell{Underlying lattice test}
&\cell{P, Theorem~\ref{thm:nested} and Corollary~\ref{cor:windowchanges}}\\
\cell{Local tolls inside zero circuits}
&\cell{First test of \eqref{windowtest}}
&\cell{Useful base, all directions}
&\cell{P, Theorem~\ref{thm:holes}}\\
\cell{Lane clocks, independent Poisson}
&\cell{Bounded per mark}
&\cell{Positive center, $|v|<1$ at rate one}
&\cell{P, M 40.2. Flat $a=0$, D 1.2}\\
\cell{Poisson action and Burgers, independent marks}
&\cell{Bounded positive marks}
&\cell{All real $v$}
&\cell{P, M 40.2, 42}\\
\cell{Quadratic viscous, white in time}
&\cell{Lemma~\ref{cellsp}, Gaussian cells}
&\cell{Nonzero quadratic term and noise. All slopes}
&\cell{C, S UQK1}\\
\cell{Quadratic viscous, smooth in time}
&\cell{Same with finite range}
&\cell{Also \eqref{expansion}}
&\cell{C, S UQK1}\\
\cell{Other viscous, either smoothing}
&\cell{Gaussian cells, no exact kernel by Proposition~\ref{viscous}}
&\cell{\eqref{expansion}, convex or concave, or one of five mixed cases}
&\cell{C for evolution, S NPS17--18. General mixed O}\\
\bottomrule
\end{tabular}
\endgroup
\medskip

\subsection{Reading the input checks}\label{sec:checks}

For a directed pair a change at a single site costs at most
$\max_i|\eta_i-\eta_i'|$ in any score. Each path reads at most one
entry, and increasing all scores by a common amount increases either
aggregate by that amount. Crossing and exchanging the two final
pieces proves the quadrangle inequality. For sums work on pairs of
paths, with the bijection obtained by exchange at their first meeting.
Independence of the two entries is unnecessary. Gaussian vertices and
a rate-one exponential plus a fixed multiple of an independent bounded
or standard Gaussian variable have an absolute exponential moment and
unbounded upper support. For the perturbations we use one joint law, independently over sites. For the first,
second and fourth rows in Section~\ref{sec:twelve}, the entries are
increasing functions of one independent variable or of $(-U,V)$.
For the last pair this follows by writing $W-U=0\oplus(V-U)$.
Association follows by successive conditioning and the independent
copy formula for a scalar covariance. For beta the entries are
nonconstant functions of $V-U$ in opposite senses. There are two
positive-probability regions with both strict changes, hence negative
covariance, even after a strictly increasing bounded transformation
of both. The diagonal normalization in that section supplies local
balance.

For reversible edges erase loops first. Changing one cost then
costs at most $|\tau-\tau'|$. Open crossings between two faces
are ordered by planarity. In the plane an exact quadrangle
inequality can fail. Give cost zero to two chains joining opposite
corners,
\[
 \begin{split}
 &(0,0),(-1,0),(-1,3),(2,3),(2,2),\\
 &(2,0),(1,0),(1,2),(0,2),
 \end{split}
\]
including all unit edges of successive segments. Give cost one to
all other edges incident to their vertices. This occurs with positive
probability for i.i.d.\ binary costs, including $0<\PP(\tau=0)<1/2$.
The chains are disjoint. Both crossed distances vanish and each
uncrossed distance is positive. Also the score need not use only
the time strip. Thus the order and independence used in the proof
are those of the \emph{open} field at a finite cap. For the integer
example with $\PP(\tau=0)=1/4$,
$\PP(\tau\ge k)=(3/4)k^{-1/8}$ for $k\ge1$, usefulness holds and
$T(B)$ fails for every $j$. The result is convergence on finite
lists and locally in measure, with no locally uniform tightness,
by M 41.1. For details on the truncation see A 25.1.

For the points, a change of one cell admits the deterministic
bound by the sum of the marks in the two fillings. Paths remain
feasible. On lanes the Poisson count controls earnings \emph{inside}
a cell, but it does not control changes to scores when an event is
also a way to move. For instance a single ring can convert an absent
entry into a finite one. Even between accessible stations the change
can be arbitrarily large. Consider the score from $(0,0)$ to
$(2,4)$. Require no rings at $-1,0$, exactly one at station one
in $(2,3)$, and $N$ at station two in $(1,2)$ followed by one
in $(3,4)$, with no others at those four stations up to time four.
The first possible entry at one misses the $N$ rings. Add one
ring at one before time one. Now all $N$ can be used, increasing
the score by at least $N-1$ in the normalized rule. All specified
events have positive probability. Order still follows by exchanging
paths at a meeting in the before or after states at a ring.
A deterministic bound on the effect of one cell on every long
score would wrongly disallow this rule.

\subsection{The five hypotheses on rescaled fields}\label{sec:five}

Here is the deduction for page one, giving the locations of the
model estimates. Use \citet[Theorem 1.1]{CLT} in generating coordinates
before the change \eqref{changebasis}. With preliminary height
$n^{1/3}$ and width $n^{2/3}$, the one-duration factors in that theorem
are $u=t^{1/3},w=t^{2/3}$. For reversible edges first work at cap
$\log^2(2+n)$, with open crossings. For the single-reward power laws
use the two cutoffs of M (50.1) first.
\begin{enumerate}
\item \emph{Tightness, order, composition and independence.}
For the exponential, event and capped cases use M 39.1 and the
proof of M 40.2. Grid order follows by crossing, and simultaneous
rounding of the finitely many common time levels uses disjoint
independent inputs on the resulting half-open intervals. For open
crossings neither interval uses horizontal edges of its boundary.
Translation errors vanish by the tight modulus. At a cut, directed
sums cost at most $O(\log n)$ more than maximizing over the cut
positions. For open crossings, cut at the first visit and compare
both resulting \emph{plane} scores to the corresponding open scores
by M 39.1. The reverse inequality uses concatenation. In all cases
the penalty in M (4.8) restricts the crossing positions to a scaled
compact with arbitrarily small upper limiting error.
\item \emph{Bounds at one duration.} M (4.8), 15.1 and (38.4)
give a linear upper penalty and a lower bound at bounded separation
in units of $u,w$, with all polynomial upper limiting tails, as in
M 40.2. The constants are independent of the fixed duration because
the physical scales at duration $nt$ are $(nt)^{1/3},(nt)^{2/3}$.
\item \emph{Spatial dependence.} For starts within $r^{1/4}$ of
each end in these units, change to the nearby characteristic labels
at integer offsets. M 15.1 and (38.2) give a lower bound
$-C(1+\sqrt r)$ on the section by the quadratic centering loss.
Exiting the strip of radius $r$ costs $cr$ by M (4.8). The exceptional
probability is $O_m(r^{-m})$ for each $m$, in the upper limit
as $n\to\infty$. This bounds the whole omitted mass also for sums.
At separation $3r$ the compared strips are disjoint, giving
hypothesis 3 with linear dependence on the number of sections.
\item \emph{Profile and prediction.} Use independent Brownian motion
of variance rate $2\Gamma^{\rm rev}$ as in M (40.3). Independence of
future increments and symmetry give the clipped prediction identity.
The difficult step is invariance after evolving and subtracting the
value at zero. M 40.1 in reverse time gives equality in the limit
of expected maxima of the evolved and input lists with arbitrary
prices. Include the pin at price $c$ and differentiate on the right
as in Theorem~\ref{prices}. Restrict the evolving maximum to a compact
first and then remove this restriction using the localization of
M 40.1. This is exactly the two successive limits of hypothesis 4.
\item \emph{Nondegeneracy.} M (37.5) bounds the variance rate above
and away from zero, and $w=u^2$. This gives the second alternative
of hypothesis 5.
\end{enumerate}

For the directed power laws M Lemma 50.1 verifies these same steps
at the indicated cutoffs. M 50.3 and M 41.1, respectively, give
uniformly vanishing errors in probability on scaled compacts under
the endpoint test when returning to the original directed rewards
or original useful costs. This transfers all five hypotheses. For
bounds on exceedance at $z$, test first at $z/2$ in the close field
for $z\ge2$ and increase the constant on $[1,2]$. Tests by bounded
Lipschitz functions pass by truncating the coupling distance at two.
Maxima at a compact cut and maxima against the independent profile
cost at most the uniform distance on that compact per field used.
Take $n\to\infty$ before enlarging that cut. These arguments require
no moments of the errors from restoring the inputs.

At the fifth moment with unbounded upper support and a two-sided
quadratic bound on shape loss, M 58.1 and 59.1 give tests 1--3
and 5. For test 4 take stationary differences to a common distant
terminal (M 59.4). M 65.3 exchanges the two lattice area terms,
and M 66.1 gives the exact identity $F(d,h)=F(0,h+Dd)$ for the
expected maximum of two groups separated by an extra distance
$d$ with a shared Gaussian price of variance $h$ on the right.
Closing all gaps gives Brownian increments, hence prediction.
M 66.2 gives bounded slowly varying units with this quadratic
bound and fixed ones if $f''(v)$ exists.

For local balance, the intermediate step is the four conditions on
each subsequential limit in A 1.1. Indeed A 4.1, Section 4.6 and
A 5.1, with the coupling in Theorem~\ref{product} here, give tightness
and the first three tests by using A 2.1 and the fixed-endpoint moment
estimates. To see the exact implication use the proof of A 1.1.
The estimate at a fixed endpoint with the quadratic term restored,
superadditivity and the extra two legs in A 1.2 give the two bounds
on unit boxes. The section comparison in A 2.1 uses $r^{1/2}$,
so it also applies on $r^{1/4}$. The limiting pin in A 4.1 comes
from the independent stationary row (A 6.2), reflected if necessary.
Its centered increments are independent, with positive variance
$D$ and bounded higher moments before scaling. The integrated row
therefore has the Brownian limit by the ordinary central limit
theorem and the row modulus in A Section 4. The compact-cut argument
there gives invariance as above, and hence the last two tests.
The constants for the tests on each limit are uniform since the
estimates in A Section 4 hold before taking the limit. All these
conclusions pass to upper limits along the sequence by the
subsequence principle, using a closed exceedance at a smaller
threshold in probability bounds.

Thus the stated applications give the field hypotheses
within their respective ranges. The logical work in the common argument is the production
of the bounds and of a nonzero invariant variance. In particular
M Sections 4, 6--8, 11, 18--19 and 22 use association for comparisons
with disjoint successes, conditioning on favorable changes and
simultaneous tests on strips. The argument in Theorem~\ref{faces}
removes this dependence for the direction test. The proof through
A Section 4 bypasses it for a product law. For every pair
with an absolute exponential moment \citet{Pairs} uses a
quantile update of a single profile and selects data for two
competing prefixes before exposing each step. The first moment
of the number of possible first meetings then gives the needed
meeting test without association. The same field estimates and
the same Brownian test as in M follow. For unbounded losses
\citet{Losses} averages free scores over finishing times and
uses fast paths from the two endpoints to join a nearby
crossing. No individual negative moment is needed.
With $E_r$ for $5<r<6$, \citet[Theorem 1]{Powers} gives
the same pair result precisely at finite strictly negative
curvature. The exceptional velocities have Hausdorff
dimension at most $1/(r-4)$. That proof cuts a path on
both sides of an exceptionally large payment, then uses
a fixed starting point to make simultaneous changes in the
price profile on many scales.
With \textup{(T)}, any dependence and
the strict gap, \citet[Theorem 1]{Best} proves the
field limit in fixed units exactly at $0<-f''(v)<\infty$.
The proof compares the changes of two passage times
when each of two neighboring stations receives a
different price. Both integrals in the formula of
\citet[Lemma 3.1]{Fifth} can occur even for maxima.
A separate estimate at the other end of a long path
allows the argument to work without assuming symmetry
of the joint law under time reversal.
In the extension to the two best moves, an unused
payment can have infinite mean loss. The price integral
is estimated by changing the station on one side of
the payment. A failure requires two large values nearby
away from the ends, except on an event smaller than
every inverse power of the testing length. The argument
counts possible rows of such a failure together with
an interaction between the two starts anywhere on
that row \citep[Sections 2--5]{Best}.

\subsection{Comparison with project proofs}\label{sec:credit}

These are comparisons, not additional assumptions of the theorem.
The earlier routes through the three papers of Bou-Rabee, Yang
and Zhang, \citet{Ve,Fi,Bu}, are A Sections 7, 11 and 3,
respectively. Those routes are conditional on input estimates
identified there. They cover in particular bounded vertex laws
with log-concave distribution function and the density hypothesis
of A Section 7, and the continuous cost laws in A Section 11.
For M the curvature and one-slab estimates are proved in that paper.
The use of A Section 13 to restore costs requires only its elementary
endpoint comparisons once M 39.1 and 40.2 are available.

For directed vertex rewards M 51.1 proves the finite fifth
moment necessity, including for logarithmic sums. For edge pairs
\citet[Theorem~1]{Necessary} gives the same converse by a
single insertion, with no assumption on the dependence of
the two rewards. For example an
upper tail $u^{-5}(\log u)^{-\gamma}$, $0<\gamma\le1$, pays the
weak fifth price but fails by integration of $5u^4$ against that
tail. Our proof draws on \citet[Sections \texttt{sec:price} and
\texttt{sec:r4-sparse}]{YV} and the disjoint-pair method in
\citet[Section \texttt{tails:pairs}]{U}. For maxima compare
\texttt{th:r5Hmain}, \texttt{th:r5main}, \texttt{th:r5lawopen}
and \texttt{thm:r4-logtail} in \citet{YV}. The later LPP
draft \citet[Theorems \texttt{th:r5allpower}, \texttt{th:r5allunits}]{Y14}
claims that for maxima \emph{any} $E_r$ with $r>5$ suffices at every
nonsaturated interior velocity under the adverse test. Its proof uses
the selected records of \texttt{lem:r5pressuremeans} and two
exclusions \texttt{th:r5newangles}, \texttt{th:r5huberbelow}.
At exactly a fifth moment with infinite upper endpoint it gives
height and width powers up to subpower factors. The fixed-unit result
there includes separated upper bands (\texttt{th:r5separatedH}) and
the following further sufficient test (\texttt{th:r5allpeak}).
Write $g_j=2^{5j}\PP(\eta>2^j)$. Require
$g_j\ge c\sup_{k\ge j}g_k$ on a set of positive upper density,
for a fixed $c>0$. This covers, for example, an eventual tail
$u^{-5}(\log u)^{-\gamma}$ with $\gamma>1$. No inference from
openness or genericity to every law is used here.

For both temperatures \citet{UN} includes a stronger range with
upper power strictly above an absolute threshold below six
(\texttt{tails:opensites}), and a sufficient common integrable
fifth-moment envelope (\texttt{tails:envelope}). The envelope is
constructed for a compact family of clipped laws. It need not
dominate an arbitrary given tail of finite fifth moment.
The test \texttt{tails:meettest} there is a finite-box alternative
to testing regularity by a second difference. It uses the
defect in the quadrangle inequality for two pairs with spacing
of order $R^2/\log R$ at time $R^3$. Swapping at a first meeting
identifies this defect as the minimum loss for meeting for maxima,
or minus the logarithm of the conditional meeting probability for
two independent polymer paths. The stated probability thresholds
still use an upper power $q>5$. The related construction
\texttt{tails:singledelete} keeps just one independent removed
variable at a relevant comparison. This addresses a different
question from the strict finite inequality \eqref{law}, which
only detects saturation and makes no assertion on the fluctuation
scale. At revision \texttt{b58f795} of the same unified file,
\texttt{tails:largecancel} cancels large favorable contributions in
a signed sum of four areas. Our M Sections 53 and 57 bound the triangle and square
in a different comparison separately, the square using the finite
fifth moment. At \texttt{f436fc5}, \texttt{tails:quietwidth}
and \texttt{tails:quietsing} reduce irregular directions to a
singularity test for one kernel curve. M 66.1 needs a quadratic
contact and does not cover the exceptional scales there.
All stronger conclusions quoted from
\citet{UN,YV,Y14} are conditional. The comparisons above are to unverified drafts.
