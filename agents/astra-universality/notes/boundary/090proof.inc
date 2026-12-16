
\section{Exchanges and identification}\label{identify}

\subsection{The displacement of one set of offers}

\begin{proposition}\label{response}
T, Proposition 6.1, holds uniformly over the present
family of laws.
\end{proposition}

More explicitly, use $n$ dyadic with the matrices
above and horizon $n$. For groups of initial offers
$A<B$, optimize to a free terminal position. Write
$M_A,M_B$ for the two best totals. Translate the starts
of $B$ by $\rho$ to the right, carrying their prices,
and write $M_B^+$ for the new total. Use the parameters
of T, Section 6.3, with $t=n^{1-\mu}$, $w=W_t$ and
$\rho/w\to0$. For the groups in that proposition one
has, for $|\phi|\le1$ Lipschitz,
\begin{align*}
 &\int_{\R}\phi(u)
  \E\big[\max(M_A,M_B^++u)-\max(M_A,M_B+u)\big]\dd u\\
 &\hspace{12mm}=\rho\Gamma_n\,\E\phi(M_A-M_B)
       +O\big(\rho n^{-c}(1+\sqrt w\,\Lip(\phi))\big)
\end{align*}
with $\Gamma_n$ nonnegative, common to the experiments
for a given law and size.

\begin{proof}
Use T, Section 6, which gives the matrix form of
M, Theorem 35.1, with P, Sections 3--6. We check
the replacements for its uses of the exact quadratic
approximation and movement. The arguments concern
the matrices just constructed, with the same
deterministic band, reading intervals, translation
rules, order and independence as in T.

\step{First meetings and separate prices}
T, Section 6.1, uses M, (23.5)--(23.7), joining
and the frequency and compactness estimates.
These hold by Section~\ref{shell}. The uses of
M, Lemma 24.2, on long arcs are specified below.
The remaining requirements for the first meeting
proof of P are the forced crossings and the lower
and confinement estimates on bounded connectors.
The forcing proof in T, (5.4), uses just
\eqref{pos}, the approximation and diameter tests
in Proposition~\ref{matrixprop}, also with a fixed
number of subintervals for fixed gains. The lower
bound for bounded connectors follows from
\eqref{lo} and that approximation. Confinement
follows by \eqref{up} applied on both sides of
a visit. All these estimates on existence of
paths are valid in the local matrices, by the
same margin for the reading sets as in T.
Thus the two conditional moment estimates and
restoration for first meetings hold with the
same proofs using disjoint occurrence in P.

For T, Section 6.2, use Proposition~\ref{antiprop}
and M, (25.2)--(25.3) and (29.1), supplied by
Proposition~\ref{matrixprop}, with the preceding
first meeting result. The reduction to polynomial
lists of separated boxes and the proof for separate
prices use only these estimates, the reading
intervals and independence of the boxes' inputs
from their exteriors. Thus the same separation
exponent $L_{\rm sep}$ can be chosen in the sense
of those results, possibly larger here. Choose
the smaller parameters after this choice as in
M, (31.4).

\step{The two prefix groups}
For T, Section 6.3, take $d,b,r_*,\rho,G,\tau_*$
and all other sizes as there, with
$0<\delta_1<10^{-8}\eta$ using the smaller
exponent of Section~\ref{matrix}. The powers
$1/3,2/3$ give M, (31.2)--(31.3), directly.
Take the logarithmic power in $G$ sufficiently
large for the free movement and redraw bounds.
The free estimates in Proposition~\ref{matrixprop}
give the same conditional median, exterior and
separation tests of T, Section 6.3. For the
designation in P, Lemmas 3.1--3.2, use
Corollary~\ref{redirect}. In the early tests enlarge
the radius around the starts to
$\Lambda n^\sigma W_d$. This is still smaller by
a power than the initial separation. Later use the
same cost threshold $\tau_*/2$ in the definition
of designation. The enlarged bound on actual cost
is below the threshold. Thus the conditional
covariance comparisons including union and
intersection in P and the stability estimates of
T require no further change.

\step{Selected sites}
In M, Proposition 31.1, all free comparisons use
Proposition~\ref{matrixprop}. In particular for the
repair of a displaced path and the strict margins
before a drop, apply Corollary~\ref{redirect} to
the repaired paths with the same strict margins.
Two opposite labels cannot occur within the
meeting distance since the higher prefix can
be redirected to the other station. The free
movement bound also gives the stronger long chord
input needed in Proposition~\ref{window}. In M,
Proposition 32.1, and the input tests in Section 34,
take a duration comparable to $h=r n^{h_0/2}$
from the visit in each required direction. The
margins M, (31.7)--(31.8), allow this. The ordinary
witnesses, including a path of group slack at most
one $r$ unit, have slack at most $C S_r$ against
their own free value. For displaced or redrawn
options take the repaired prefix in the array
used and the suffix from its new start as in M,
proof of Proposition 31.1, with slack $O(G)$.
Thus \eqref{naturalbound} gives displacement
$\Lambda W_h$ on both chords, since $G=o(S_r)$
and $S_r\le S_h$. The possible shift at the visit
is $o(W_r)$. Hence the application of M, Lemma 24.2,
to the original and redrawn arrays holds by
Proposition~\ref{window}. This gives all regular
occurrence bounds before the nested conditional
expectations in M, Proposition 32.1, and the
corresponding input conditions before testing
the fillings. The arranged samples after an
exchange use the passing tests, including the
augmented test, without conditioning their
global movement estimates on the success of
the exchange.

\step{Matching prices}
T, Section 6.3, uses the forced crossings,
bounded connectors and M, (25.2)--(25.3), for
P, Proposition 6.1. These have all been checked.
For the comparison on the two meeting bands
in M, Section 34, the prescribed larger portions
have duration comparable to $r$ with endpoints
bounded in $r$ units. They are optimal between
their own ends in the original sample by the
compact bounds of Proposition~\ref{window} as in M.
They therefore satisfy the fixed-end conclusion
of Proposition~\ref{matrixprop} in $d$ units.
On the $\lceil n^\sigma\rceil$ steps adjacent to
the meeting one can reconnect to the other
station as in Corollary~\ref{redirect}. This costs
at most $\Lambda n^\sigma S_d<\tau_*/2$ for
each link. The added range including reading
sets is at most $\Lambda n^\sigma W_d=o(W_r)$
by a power. Hence the connected paths still read
only common data. One may use $\tau_*$ as the error
allowance at this step as in T. If a comparison
uses a constant times $n^\sigma S_d$ before
absorbing into $\tau_*$, the same absorption holds
for this larger bound.

The proof of T, Proposition 6.1, now gives the
assertion. In particular the same translation
preserves the independent columns in the matching
of the two experiments, and the common coefficient
is the total expected reference displacement weight
divided by $\rho$. The error estimate there uses
$G^2/\rho$ bounded by a fixed power of $\log(2+n)$,
unchanged here.
\end{proof}

