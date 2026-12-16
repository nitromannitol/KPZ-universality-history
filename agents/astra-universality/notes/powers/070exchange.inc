
\section{Comparison and calibration}\label{acompare}

\begin{proposition}\label{acompprop}
\proved The assertions of M, Propositions~48.2 and 49.1,
hold in either orientation for the scales \eqref{aheight}
and cutoffs of Lemma~\ref{awork}. In particular
\eqref{aroom} up to a sufficiently large $H$ implies
\eqref{aroom} to infinity. On the resulting open set of
labels, locally with uniform constants,
\[
     P\in C^{2,\alpha},\qquad P''>0,\qquad
                   S_t\asymp t^{1/3},\quad W_t\asymp t^{2/3}.
\]
The constant $\Gamma(m)$ in the limit of
$\E(U_N(k)-U_N(0))^2/(2k)$ in M, (36.1), in the
range (48.8) is positive and locally H\"older.
\end{proposition}
\begin{proof}
The two proofs in M compare price differences, first to
bound $R_t=S_t^2/W_t$, then to identify the Brownian
coefficient $\sqrt{2\Gamma}$. We detail how to apply
them, including the shortening of the scale ranges in P.
Use the arrival rule for the first comparison and both
rules for the second. The original scales are identical
in the two rules by reversal of point scores.

\step{The first comparison}
Assume \eqref{aroom} up to $H\ge n$. At fixed $n$ make
the two cutoffs of Lemma~\ref{awork} and use retained
fine steps of length between $d$ and $4d$ with
$d\ge n^{1-\omega/2}$, $\omega<1/32$. The directed
order property of M, Lemma~17.1, is deterministic.
M, Proposition~17.2 and Corollary~17.3, now hold with
the modified scores in original units by Lemma~\ref{awork}.
For durations below $d$ use the upper bounds on pieces
in a whole $d$-box. The cost of a maximum over cut
positions in (17.3)--(17.4) uses just the station count
in a polynomial range. For sums (17.5) uses only
conditional probabilities given the two endpoints.
No bound on a single reward is needed here, and on
the exceptional sets the deterministic polynomial
bounds follow from the two cutoffs.

Apply P, Proposition~3.3, with these matrices for the
replacement of M, Sections~18--21. In particular
the disjoint sets of inputs use whole pairs and the
choice in P, Lemma~3.1, precedes the step. The motion
and redraw estimates for the tightened tests follow
from the preceding matrix estimates, so the two
integrated errors of P, (3.1), cost at most the bound
of P, Lemma~3.2. The proof needs the margins
$n^\sigma W_d$ for the data and $n^{2\sigma}S_d$
for scores, and the price rectangle of height $O(G)$
there. Use M, (22.9), as in M, Proposition~48.2,
starting with $\delta_0=\omega/4$ and taking the
remaining exponents in the indicated order. This
keeps all the required margins and $d\ge n^{1-\omega/2}$.

For M, Lemma~22.1, use the original free values. Use
\eqref{awvol} for uniform integrability and
Proposition~\ref{ascaleprop} for the confinement.
In (22.4) the $O(\epsilon^{-2})$ tests at the earlier
scale have the additional power error tending to zero
for each fixed $\epsilon>0$. Conditional on the chosen
cut, the hull connection has mean replaced loss
$O(S_a)$ by \eqref{alow}. The replacement costs
$O(a^{-5})$ in probability by \eqref{acheap}.
On the return to a fixed endpoint the reflected
hull failures and the exterior failure are on one
arrival profile, hence associated by P, Section~1.
The mean cost $O(S_a)$ here uses the capped loss of
the link at $a$. If that cap was used, or on failure
of the selected translate, apply Cauchy--Schwarz and
\eqref{alow} at the entire duration as in
Proposition~\ref{ascaleprop}. The maximizing $b_j$
in this argument satisfies $b_j\sim S_n$ by
\eqref{aroom}. This gives M, (22.3), and Lemma~22.2
uses just the estimates already checked.

The comparison of (22.3) with the matrix pair in M,
Proposition~22.3, costs
\[
            C n^{-c} S_h+C(n/d)\log^C(2+n)=o(S_n)
\]
by \eqref{acutfree} and (17.4), since the selected
$h\ge d$. Thus M, (21.3), implies the bound
$R_t\le C_\epsilon t^\epsilon$ for every $\epsilon>0$
up to $H$, exactly as in the first comparison of M,
Proposition~48.2. Use $R_t\ge c$ from \eqref{awvol}.
This proves M, (26.5), and Corollary~22.4 supplies
(22.10).

\step{The second comparison}
Keep both cutoffs fixed throughout the comparison at
$n$ and take $Q=n^\omega$. Use M, Proposition~48.2,
paragraph on quantitative exchange, with its shortening
of the relative powers, including $n^\sigma$ replaced
by $Q^\sigma$. The available interval for actual
durations contains $[nQ^{-1/2},100n]$. All earlier
choices at fixed ratios of the retained times still
lie in the allowed range. The following checks cover
the additional uses of the replacements in P.
\begin{enumerate}
\item M, Sections~23--24, apply by the preceding
matrix and chord estimates and independence of time
intervals. To obtain a high matrix crossing localized
to specified data use a larger fixed margin of one
in score units for a true modified crossing. M, (17.3),
costs $o(S_l)$ at each retained $l$ used. The diameter
bound from (4.8) gives the crossing within a larger
fixed tube with positive probability. Include the
extra $R_0+2=o(W_l)$ for the data and test existence
there. In (25.2)--(25.3) use the same time intervals
and step restrictions. P, Proposition~4.1, uses this
high crossing, the short links of M, Proposition~24.1,
and disjoint occurrence on independent pairs. Its
ratios, including $r/l$ in its two link estimates,
are fixed before passing to large $n$. The change of
law is conditioned on the actual localized test,
so its density bound is uniform.
\item In M, Lemma~27.1, the required upper bound for
the modified mean is $\E U_{2l}^*\le C n^{-c} S_{2l}$
by \eqref{acutfree}. This is $o(S_l)$ and suffices
for (27.2)--(27.3). P, Propositions~5.2--5.3,
replace M, Sections~28--30, in the required version
with separate offers. For P, (5.2), use the
exponential upper estimate of Lemma~\ref{awork}
on the lattice with the two cutoffs. M, Lemma~15.1,
and the high crossing just checked supply the two
lower inputs of P, Lemma~5.1. P uses the quantile
projection from one initial profile for this lemma,
reversing with separate terminal prices if required.
In P's tests involving powers of a parameter $H_1$
(called $H$ there), take $Q\ge H_1^L$ with $L$
sufficiently large. The earlier retained times
required within any fixed powers of $H_1$ now fit by
M, (23.2)--(24.1), with $\nu=\omega/2000$ as in
M, Proposition~48.2. They are above $d\ge nQ^{-1/48}$
with the prescribed margins. The error
$(n/d)\log^C n$ is absorbed in $H_1^{-L'} S_l$
for the earlier $l$ in the small interval test, by
increasing $L$ after $L'$ since $S_l\ge l^{1/5}$
and $d\ge n^{31/32}$. Thus the separation exponent
can be fixed before the choice of $h_0$ in M, (31.4).
\item For M, Sections~31--32, use the two coefficients
of P, Proposition~3.3. They have the same regularization
error and Lipschitz bound as in M. For the first
two moments of counts and meetings use the preceding
two items also in a restricted cylinder, as in P,
Section~7. For M, Sections~33--35, use P,
Proposition~6.1, and the remainder of P, Section~6.
Each changed tube uses a high test just checked.
The density for a link through at most three such
tubes is bounded by the inverse cube of the uniform
success probability. Hence the fixed powers of
$1+\log K$ in the link test there suffice. The
separations and spatial and score error estimates
in M, (31.3)--(35.8), now use powers of $Q$ and
the original rapid errors in $n$, as verified in M,
Proposition~48.2. Thus (35.1) has error $O(n^{-c})$
for some $c>0$.
\end{enumerate}


\step{Comparing two sizes}
Use the last paragraph of M, Proposition~48.2.
Here is why a common coefficient is obtained. Take
$\lambda'<\omega/10$ as there and use
\[
 t\in[\tfrac12 n^{1-\lambda'},2n^{1-\lambda'}],
       \quad n^{1-\lambda'/4}\le N\le n,\qquad
                  n^{-b_0}W_t\le k\le n^{b_0} W_t .
\]
The comparison with the modified two-start difference
uses M, (36.4), and the result of the second comparison.
For the square roots of the original and modified
second moments divided by $2k$, the additional error is
at most
\[
 C n^{-c}S_N/\sqrt k\le C n^{-c+\lambda'+b_0/2+o(1)}
\]
by \eqref{acutfree}, (26.5), and doubling. The power
$c>0$ is independent of sufficiently small $\omega$.
Take $\omega$ sufficiently small and $b_0<\omega$,
as in M. Both square roots are subpolynomial by the
comparison, so the squared estimates also have power
errors. At $n,n'$ with $n\le n'\le 2n$ up to $H$,
the ranges have a common $t,N,k$. The original
measurement is the same, which proves agreement to
a power error independently of the two cutoffs and
the selections. Dyadic summation to $H$ gives the
coefficient $\Gamma^H$. M, (48.9), for two close
prices uses only the original measurements. The
increments under a price change are bounded by the
duration times the price change for the uncentered
free scores, including sums. Thus the same estimate
holds. Applying M, Proposition~36.2, in the indicated
ranges gives (36.6) with $\sqrt{2\Gamma^H}$ also for
the modified scores. This is exactly M, Proposition~48.2.

\step{Continuing the range}
For the proof of M, Proposition~49.1, its neighborhood
estimate (48.3) applies. More explicitly the upper
comparison of $S'_l$ and $S_l$ there uses the same
deterministic affine change even at a replacement.
For $l\le c_D t$, $|m'-m|\le D a_t\le\epsilon a_l$,
the primed preferred displacements $y$ at $j\le l$
satisfy
\[
        j\psi_m(y/j)\le C S_l+\epsilon a_l |y-vj|
\]
by \eqref{afreemean}, except at the fixed short
durations where $|y-vj|=O(1)$. The latter bound
$O(W_l)$ follows in general by the sublevel argument
of M, (48.3). The change back in negative part costs
$C\epsilon S_l$. This gives the lower comparison,
using doubling up to $t$ and the original artificial
term at bounded durations. The constants include the
bounded price enlargement. The primed label therefore
has \eqref{aroom} with changed constants through
$t^{1+\epsilon_1}$ for some $\epsilon_1>0$.

Now take $\lambda'$ also satisfying M, (49.1).
For $t\le H^{1-2\lambda'}$ take
$n=\lceil t^{1/(1-\lambda')}\rceil$ and both cutoffs
equal to $n^{-3\tau/2}S_n$. They are admissible at
all the required prices since $S'_n/S_n$ is between
$c n^{-2\lambda'}$ and $C n^{2\lambda'}$. In
(37.3) the difference of the modified and original
means is bounded by $C n^{-c} S'_n$ by \eqref{acutfree},
with $c>2\lambda'$. The comparison of prices just
proved and the upper and lower bounds of
Lemma~\ref{awork} therefore give (37.2), by the proof
in M, Section~49. All scores at different prices in
this expectation identity use the same modified slab.
The strictly negative mean needed for (37.5)--(37.8)
uses item 2 above. The two lower trials in the
second derivative argument use \eqref{acutlow}.
Hence at retained times $R_t\asymp1$ and the
coefficient is bounded above and below by positive
constants as in M.

The iteration of M, (49.2), now applies unchanged.
It uses the supporting estimate of Proposition~\ref{amarks}
on the fixed annulus and uses M, (37.2), only below
the same horizon. Thus $S_l\asymp l^{1/3}$ on the
retained times $l\le H^{1-2\lambda'}$ considered there.
There is one such time in
$[H^{1-4\lambda'},H^{1-2\lambda'}]$ by M, (27.1).
Monotonicity and $1-4\lambda'>3(\beta+\epsilon_0)$
give \eqref{aroom} on $[H,2H]$ for large $H$ and so
to infinity by induction. At each fixed length $S_l$
is continuous in the price because the feasible set
for the minimum is fixed, the replacement is before
centering and all deterministic shifts are Lipschitz.
The finite criterion thus persists with $c_0/2$ on
a neighborhood. With $H=\infty$ the same iteration
and M, Theorem~38.2 and Corollary~38.3, give the
claimed estimates at every large length. For the
coefficient use M, (48.9), at
$n=\lfloor |m'-m|^{-1/4}\rfloor$.
\end{proof}

