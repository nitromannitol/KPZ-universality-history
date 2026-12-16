
\section{Approximation by local matrices}\label{matrix}

We now check the inputs to the displacement comparison
of T. In the terminology of M the velocity is zero,
all sizes are retained, $a_l=u_l=l^{-1/3}$,
and the cost at each size is $F_l$ of Section~\ref{cost}.
We use any sufficiently small value, at most $\beta$
and $1/100$, for the exponent $\eta$ of M.
In particular M, (11.3), and the growth and ratio
bounds used in T, Section 6, hold for these powers.
Use T, Section 4, with integers $n$, station spacing
$q=n^{-100}$ and a dyadic step duration $d$ with
$n^{31/32}\le d\le n^{1-1/64}$. For $0<\sigma<10^{-5}$
set
\[
      R_0=n^\sigma W_d,\qquad R_*=R_0/10,\qquad
                          J_0=n^{\sigma/2}W_d.
\]
The symbol $J_0$ denotes the band radius denoted
by $J$ in T. Allow a final duration in $[d,2d]$.

\begin{proposition}\label{matrixprop}
With these choices, T, Lemma 4.1 and Remark 4.2,
hold. In T, Proposition 4.3, items 1 and 3 hold,
and in item 2 the free estimates, including movement
and redraw, hold. For a matrix optimizer between
fixed ends with bounded whole velocity in $d$ units,
each step has displacement at most $\Lambda W_d$
and absolute score at most $\Lambda S_d$, with rapid
error. The comparison in item 1 holds also for
every fixed power of the logarithm in place of
the bounded whole velocity in $d$ units.
\end{proposition}

\begin{proof}
\step{Construction}
The construction of T, Lemma 4.1, uses the upper
estimate for exiting through either side at distance
$R_*$ and the lower bound in the band of width $J_0$.
These follow from \eqref{up}--\eqref{lo}. The former
is at most $-cR_*^2/d$ by the two pieces of the exit,
and the latter at least
$-C J_0^2/d-\Lambda S_d$ with rapid error. One may
use \eqref{up} directly for the partial pieces,
including when their durations tend to zero.
The same estimates give T, Remark 4.2, the spatial
independence bound for separated sections with
error $C e^{-c r^3}$ per terminal in the notation
there. Apply the clipping and repair T, (4.4), to
the local entries given by \eqref{strip}. The
repair uses the ordered inequality only. We obtain
stationary matrices with exact order, deterministic
band $J_0$, absolute entry bound $n^{250}$ in
the band, and each row computed from the i.i.d.\
columns of its step within $R_0$ of the entrance.
In a coupling, uniformly for polynomially many
steps and all allowed pairs with starting position
of magnitude at most $n^6$, each entry differs
from the corresponding $K$ by at most $n^{-1000}$
up to rapid error. All these assertions follow
by the same deterministic sums and independent
step couplings in T.

\step{Comparison of optima}
For total duration at most $100n$ and specified
starting positions of magnitude below $n^4$, all
possible matrix positions have magnitude below
$n^5$ by range. Every matrix list scores at most
the full $K$ between its ends plus $n^{-900}$
by summation. To approximate $K$ with whole velocity
bounded by $\Lambda u_d$, apply Lemma~\ref{fixed}
to an optimal path with $a_0=d/\Lambda^3$.
Each step then has displacement at most a fixed
power of the logarithm times $W_d$, inside the band.
Round its positions to the grid by the endpoint
estimate after Lemma~\ref{fixed}. This costs at
most $2n^{-20}$ per step. The total error is
less than $n^{-15}$. Compare also with one end
free by the same argument, since
\eqref{global} and the trial with zero displacement
bound the whole optimizing velocity by
$\Lambda u_d$. Existence of a free maximizer follows
by continuity and \eqref{up} with summation at
infinity. The estimate is simultaneous since one
may exclude all remote positions as in
Section~\ref{motion}. These comparisons apply in
either orientation.

Thus a matrix optimizer in the stated velocity cone,
regarded as a list in $K$, has slack at most $n^{-10}$.
Apply Lemma~\ref{fixed} again and \eqref{global}
to bound the step displacements and scores. Indeed
one can insert optimal paths of $K$ on each step.
The global confinement estimate covers this choice
by the total slack.

\step{Free estimates and counting}
For a matrix list of slack $E S_r$ against a free
optimum, $d\le r\le n$ and $E S_r\le n^3$, its
slack for the free $K$ is at most $E S_r+n^{-10}$.
Use Lemma~\ref{natural}, allowing a constant increase
of the slack range at its upper end. In $r$ units
a piece of duration $j$ has displacement and absolute
score bounded respectively by
\[
    \Lambda j^{2/3}+C\sqrt{(E+n^{-10})j},
        \qquad \Lambda j^{1/3}+C(E+n^{-10}).
\]
This gives M, (17.6), by absorbing powers of the
logarithm using $j$. On a change of prescribed
position by at most $W_r\log^{C_0}(2+n)$ or
a redraw of at most $4r$ consecutive time units,
use the proof of T, Proposition 4.3, item 2.
At total duration below $3Lr$ use
\eqref{global} and the zero displacement trial,
where $L$ is a sufficiently large fixed power of
the logarithm. Otherwise the optimizer gives a
piece of duration between $Lr$ and $3Lr$ covering
the change, with bounded velocity in $r$ units
also after the change. Use the new chord and
the just proved matrix comparison. This gives
the cost $\Lambda S_r$ in either direction.
For M, (17.7), and T, Proposition 4.3, item 3,
the proof there uses the upper on arbitrary
pieces and a sum over cells, now given by
\eqref{up}. In particular the estimates M, (25.2),
(25.3) and (29.1), hold with the same convention
of summing the probabilities of coupling failures.
\end{proof}

\begin{corollary}\label{redirect}
Suppose a matrix prefix is optimal to its own
exit, its duration is at least $b$ and it belongs
to a path within $100G$ of free optimality from
its own start. Take the choices in T, Section 6.3,
so $G/S_d+\Lambda=o(b/d)$, $\tau_*=n^{2\sigma}S_d$.
At a cut at least $2n^\sigma d$ from its start the
prefix can be redirected by at most $3R_0+10$
at cost at most $\Lambda n^\sigma S_d<\tau_*/2$.
At earlier cuts its distance from the initial
station is at most $\Lambda n^\sigma W_d$.
The statements hold uniformly with rapid error,
also on time reversal.
\end{corollary}

\begin{proof}
The whole prefix velocity in $d$ units is bounded
by the free movement estimate at $r=d$.
Use Proposition~\ref{matrixprop} on the prefix.
For the later cuts replace its last $\lceil n^\sigma\rceil$
steps up to the cut by a connection to the new station.
The new velocity in $d$ units is bounded by a
logarithmic power, so the matrix comparison and
\eqref{global} give the stated loss. At early cuts
sum the step bounds. The same proof permits
$4n^\sigma d$ as the division between early
and late cuts.
\end{proof}

