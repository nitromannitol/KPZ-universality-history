
\section{Separation and disjoint pairs for the same offers}\label{fmeet}

In this section we prove exactly the two assertions
of M, Proposition~61.1, needed in M, Section~64.
We use only separate initial and terminal offers.
The restriction to a spatial interval means removing
all paths outside that moving interval. In particular
a visited vertex on a face at an unpaid time can be
constrained even if there is no payment there.

\begin{proposition}\label{fcommon}
\proved On an interval of $n$ steps put $h=n^{1/3}$,
$w=n^{2/3}$. Fix $D\ge1$, $0<\delta<1/3$ and $p>0$.
Use arbitrary separate prices on the two faces,
allowing $-\infty$, with finite support for the
finite prices. Let $M$ be the centered full value
including prices, with an optional moving interval
restriction. Test paths in moving positions $[-Dw,Dw]$
with distance at least $w/D$ from any wall throughout.
For some $\theta>0$, with probability at least $1-p$
at large $n$, the following hold on the rows between
fractions $\delta,1-\delta$.
\begin{enumerate}
\item On each such row the stations whose tested
through-aggregate is finite and at least $M-\theta h$
have diameter at most $\delta w$.
\item The aggregate of pairs of tested paths disjoint
on all these rows is $-\infty$ or less than
$2M-\theta h$.
\end{enumerate}
These bounds hold conditional on the exterior
specifying the offers and walls for each deterministic
permitted interval with that exterior fixed.
\end{proposition}

\subsection{Concentration in a conditional experiment}

The proof requires no comparison of compatible
pairs of witnesses in different environments.
We first give a projection argument, closely
related to P, Lemma~1.1. In an interval of
$m$ parts consider one fixed moving box $Q$
and condition on all data outside it. Denote
by $V$ the aggregate between its two faces with
arbitrary separate offers, restricted to stay
in the box. The offers, which include all desired
prefixes and suffixes outside the time interval,
are fixed by the conditioning. Take crossing
boxes $B$ in the individual parts, contained in
$Q$, with a total of $N$ choices and bounded
overlap degree. Each has prescribed windows
at the two faces. Suppose with probability at
least $p_0>0$ every crossing between its windows
has score at least $b_B+s$, using just that box.
Here $s>0$ is common and the criterion is simultaneous
for all endpoint pairs.

\begin{lemma}\label{fproject}
\proved Fix a finite target $Z$ determined on the
exterior and $0<4e<s$. The conditional probability
of the following event is at most $C\sqrt N/m$,
with $C$ depending only on $p_0$ and the overlap
bound.
\begin{enumerate}
\item $V\le Z+e$ and a list of stations at the
cuts has score at least $Z-e$, using the two offers
and scores inside $Q$ or further restricted.
\item On at least $m/2$ parts there is an indicated
box whose windows contain the corresponding two
stations and whose threshold $b_B$ bounds from
above the score used for that part of the list.
\end{enumerate}
\end{lemma}
\begin{proof}
Read the graph from the terminal face backwards.
Use the conditional uniforms and $Y_B$ from the
proof of P, Lemma~1.1, on the graph restricted to
$Q$. In particular $Y_B$ is defined from the
actual profile at the first face of this part
in this order and the uniforms of the small box,
by demanding the simultaneous improved exit
profile in that construction. The variance of
$\sum_B Y_B$ is at most $C N$. This uses conditional
independence of the uniforms in disjoint boxes
at a common part, and conditional mean zero in
later parts. With $\phi=\ind_{\{V>Z+e\}}$,
$\E[\phi Y_B]$ is the expected gain of the
indicator on coupling to this improvement, always
nonnegative. In a witnessing part the new exit
price dominates the list entrance price including
the earlier portion in this order plus $b_B+s$.
Indeed the actual entrance profile dominates that
portion of the list, and the restricted quantile
update was required to improve from the aggregate
over all allowed entrances. One may retain the
actual pairs on the remaining parts. Consequently
for \emph{each} qualifying box the output exceeds
$Z+e$ in the improvement coupling, since the old
list achieves $Z-e$ and gains at least $s$.
The witnessing list need not be selected in
advance. Summing the expectations and applying
Cauchy--Schwarz proves the bound.
\end{proof}


\begin{proof}[Proof of item 1 of Proposition~\ref{fcommon}]
Use M, Section~61.1. The tail (61.1) follows
from Section~1 and Proposition~\ref{fsize}.
The variation estimate (61.2) for fixed $m$
uses just this upper tail and independence of the
successive slabs, so it holds for both conventions
of a pair. The short-interval estimate used at
the start of M, Section~61.4, follows by covering
with overlapping intervals of length $2\alpha n$
and $O_D(\alpha^{-2/3})$ spatial cells on each.
By the diameter penalty the cost of movement by
$\delta w/(200 D)$ dominates any fixed multiple
of $h$ as $\alpha\downarrow0$, uniformly with
arbitrarily small upper limiting error.

Follow Section~61.4 of M through its list of cuts.
For precision the offer bound (61.4) applies by
M, Lemma~59.2, verified above, on a fixed fine
subdivision of the straight chord within the
walls. The other estimates there use (61.1)
and the short-interval bound. Thus outside an
arbitrarily small probability the failure gives
one of a fixed finite number of boxes $Q$ with
a near crossing inside half its radius and a
second contribution avoiding its payments. For
each such box let $Z$ be the avoiding value
and use $V$ in Lemma~\ref{fproject} with the
exterior prefix and suffix offers at its two
time faces. Then $V\le M\le Z+2\theta h$,
and for any fixed sufficiently large $m$ the
inside crossing supplies a list at value
at least $M-3\theta h\ge Z-3\theta h$.
Its sum before the exterior prices is at least
$-m s$, $s=(\lfloor\alpha n/m\rfloor)^{1/3}$,
by the uniform complementary upper bounds as
in M. Rounding to adjacent lengths is harmless.

Use the variation estimate in a fresh extension
of $Q$. Restricted scores satisfying the lower
bound have the same variation bound, since increasing
each score only increases its positive part.
This costs upper limiting probability at most
$C_\alpha(1+m)e^{-cm}$. At least half the parts
have cell change and positive score in units $s$
at most a fixed $C_4$. Take boxes and thresholds
$C_4 s$ as in Section~61.4, with both windows
of radius $(C_4+2)s^2$ on the moving grid of
spacing $s^2$. The confined simultaneous gains
have probability bounded below by
Proposition~\ref{fscale}, and these candidate boxes
fit for large $m$. There are at most
$C_\alpha m^{5/3}$ candidates. Take $e=3\theta h$
with $4e<s$. Lemma~\ref{fproject} gives the remaining
bound $C_\alpha m^{-1/6}$. Take $m$ large after
fixing the boxes $Q$, then $\theta$ small. This
proves item 1.
\end{proof}

