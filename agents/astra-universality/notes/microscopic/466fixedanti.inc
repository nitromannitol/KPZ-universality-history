
\subsection{Separation for prescribed exterior offers}

We prove the first assertion of Proposition~\ref{fixedcommon}.
Allow a different tolerance in space from the distance to the
time faces, by decreasing $\epsilon$. Use an arbitrarily small
fixed error throughout. We may assume $M$ finite.
For every tested pair of endpoints with finite offer we have
\begin{equation}\label{offlim}
                       \chi(x,y)\le M+C h
\end{equation}
except with the indicated error, for some fixed $C$. Indeed the
straight chord has distance at least $w/D$ from the walls.
Use the lower test of Lemma~\ref{fixedplane} at the scale of
each of $m_0$ equal intervals with rounded straight interpolants,
where $m_0$ is sufficiently large and fixed. Use the parameter
$L=m_0^{1/4}$ there. The displacement in each interval in its own
spatial units is bounded in terms of $D$. The tube radius is
$O_D(Lm_0^{-2/3} w)<w/(2D)$, and one can sum the failure bounds
over all interval and spatial boxes, numbering at most a fixed
power of $m_0$. This gives a lower bound $-C h$ for each such
connection in the allowed region. This argument also applies
with a fixed time interval of different scaled length.

By \eqref{simplecharge}, on the whole tested window each crossing
score of a piece is at most $C h$ outside another small exception,
increasing $C$. Hence for a tested class scoring at least $M-h$
and any given subinterval, we may discard the portions of the sum
which have aggregate on that subinterval below $-(4C+4)h$ between
fixed cut positions. More precisely, any such contribution after
fixing all four outer and inner positions is at most $M-3h$
by \eqref{offlim} and the two complementary upper bounds. This
applies to any further restriction on the piece. The polynomial
number of position choices costs $o(h)$. For a sum over pairs the
same assertion applies to each member by using $M$ on the other.

Divide the whole slab into equal short bands with fixed small
length $\alpha$ in scaled time, rounded to rows. The short
duration estimate of the preceding subsection allows us to discard
all crossings in any such band of moving diameter above
$\epsilon w/(200 D)$, by first choosing $\alpha$ sufficiently
small. These estimates use just the allowed region, or the
independent extension. If the first assertion fails with
$\theta<1/4$, we have in one of finitely many deterministic boxes
$Q$ occupying such a band a contribution at least $M-2\theta h$
crossing within half its spatial radius, and another of value
at least $M-2\theta h$ avoiding it. Use radius $\epsilon w/(10 D)$
with centers on a grid of spacing $\epsilon w/(100 D)$, nearest
to one of the two separated positions. Then $Q$ lies within the
allowed region. Use the box payments on its half-open time band.
The inside crossing can use specified endpoints on both sides
of the band, at cost $o(h)$ already allowed above. Its centered
crossing score in the band is at least $-(4C+5)h$.


Fix $Q$ and condition on its complement. Let $Z$ be the best
aggregate using no payment of $Q$, fixed by that complement.
We need $Z$ finite and $Z\le M\le Z+2\theta h$. Divide the band
into $m$ further equal parts of lengths $l$ up to rounding. A
contribution as above gives a list of stations in half the radius
with full score at least $M-3\theta h$ after using the best
permitted outside pieces, and sum of crossing scores on the
$m$ parts at least $-(4C+6)h$. Indeed fix also the two outside
ends and then maximize over the cut stations \emph{at this fixed}
$m$, paying $o(h)$. In these $m$ crossings use paths restricted
to half the radius. For $m$ large the sum is at least $-m s$,
where $s=l^{1/3}$. The estimate \eqref{roughvar} applies to
these restricted scores by domination by unrestricted ones in
an independent extension. Its conditional upper limiting error
is bounded by $C_\alpha(1+m)e^{-c m}$.

As in Proposition~\ref{separate}, take boxes in each part on
the $b=l^{2/3}$ grid, of radius $C_* b$ and contained in $Q$.
Require gain at least $(B_*+1)s$ simultaneously between all
stations within $(B_*+2)b$ of their center line, with confinement
to the box, using $B_*=10(C_1+1)$ in \eqref{roughvar}.
The increasing event has probability at least $p_*>0$ for
$C_*$ large enough by Lemma~\ref{fivereg}. The constants are
independent of $m,\alpha$. At least $m/2$ of the indicated changes
on the given list, one per suitable part, raise
$\ind_{\{M>Z+2\theta h\}}$ from zero to one. Indeed both positions
fit, the old crossing score is at most $B_*s$ and the increase
is at least $s$ by substitution. Use $6\theta h<s$ for large
$n$ after fixing $m$. The boxes have bounded overlap and number
at most $C_\alpha m^{5/3}$. Apply \eqref{project} conditionally
inside $Q$ using the increasing changes. The conditional upper
limiting probability of this event with the indicated list
is bounded by
\[
                 C_\alpha(1+m)e^{-c m}+C_\alpha m^{-1/6}.
\]
In this application the original list of cut positions need not
be fixed in the probability estimate. Its existence yields the
required number of increases. Taking $m$ large for the finite
number of boxes $Q$ and then $\theta$ small proves the claim.


\subsection{Midpoints in independent samples}

For the unrestricted interval let $Y_n(D,\theta)$ consist of
all stations $z$ at the middle row for which
\[
       K(x,0;z,\lfloor n/2\rfloor)
          +K(z,\lfloor n/2\rfloor;y,n)
                           \ge K(x,0;y,n)-\theta h
\]
for some pair of ends of moving positions in $[-Dw,Dw]$.
Translate the time origin for other intervals. As in
Lemma~\ref{nets}, the following hold.
\begin{enumerate}
\item For any $p>0$ there is a finite $k$ independent of $a>0$
such that for every $a>0$ this set can be covered by $k$ intervals
of radius $aw$ except with probability at most $p$, for small
enough $\theta$ and large enough $n$.
\item In two independent samples, with probability tending to one
as $a,\theta\to0$, $n\to\infty$, no pair in the two sets has
separation at most $aw$.
\end{enumerate}

For the first assertion choose the refining mesh above to include
the rounded eighths. Through every station in the definition take
a cut list scoring within $\theta h+o(h)$ of the true score for its
ends, by exact composition. On events of probability arbitrarily
near one, uniformly for $\theta\le1$, the scores for all these
ends are bounded below in units $h$, and the lists have bounded
positions and absolute scores on their sublists. Moreover each
contribution on a sublist of fixed positive length can be confined
to a large fixed window, at cost $o(h)$ by the diameter penalty.
These bounds follow from Theorem~\ref{fifthcompact} and
\eqref{simplecharge}. Take the two covers for the outer lists
on $[1/8,1/4]$ and $[3/4,7/8]$ as in Lemma~\ref{nets}. Their
product mass can be bounded by $K$ with arbitrarily high probability,
independently of the interval radius $\alpha$ used in scaled units.
Use zero mass if the indicated covers are unavailable.

For each pair of covering intervals, consider just the optimization
between them, with both ends allowed to vary within them. The
unrestricted pieces between these ends and the faces of
$[3/8,5/8]$ give offers at those faces fixed by the exterior.
For any of the chosen lists visiting both intervals, the middle
position is attainable there by a class scoring within
$(\theta+o(1)+\omega(2\alpha))h$ of the optimum. Here $\omega$ is
a common modulus for the normalized endpoint scores on the indicated
compact window of lengths bounded below, using
Theorem~\ref{fifthcompact} with arbitrarily small exceptional
probability. Indeed the sublist has slack at most $\theta h+o(h)$
between its own ends by substitution. Moving those two ends
in the intervals changes their optimum by at most
$\omega(2\alpha)h$. Use confinement on the middle slab as above
to obtain a class of tested paths in the first part of
Proposition~\ref{fixedcommon} with $D$ enlarged by a fixed amount.
In doing so one can keep the specified cut positions and discard
all paths in the sublist leaving the large window at cost $o(h)$,
since their aggregate is bounded above by the whole unrestricted
crossing with the diameter penalty.


Apply that part with separation at most $a w$ and failure
probability less than $p/(20(K+1))$ to each pair, then choose
$\alpha,\theta$ sufficiently small and $n$ large. In this estimate
the positions of the covering intervals and their weights are
fixed by the exterior. Do not condition on any event about scores
or confinement in the middle slab. The expected product mass of
failing pairs is at most $p/20$. When this mass is below $1/2$,
lists at mutually separated middle positions use disjoint successful
mass at least $1/2$ per list. This gives the first assertion by
taking a maximal separated set. For the second assertion use the
same translation average as in Lemma~\ref{nets}: a prescribed
interval of length $3aw$ hits the set with probability at most
$p+k(D+1,p)(4a+2/w)$, averaging over integer translations from
zero to $\lfloor w\rfloor$. Apply the first assertion to one
sample with arbitrarily small fixed error, condition on its cover,
and take $p$ arbitrarily small in this last bound for the other
sample. This proves the second assertion.

