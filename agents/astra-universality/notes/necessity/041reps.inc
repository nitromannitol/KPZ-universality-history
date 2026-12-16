
\subsection{Representatives and conditional independence}

On each row in the finite search take the three
types of values in decreasing order of size, using
deterministic tie breaking. Keep a value if its
support misses all previously kept supports. Include
a margin of at least two sites beyond each tested
region in making the list and make it once for the
whole finite experiment. Thus kept supports are
disjoint, and a value missed by this rule has a
kept neighbor of at least its size, with position
within one, on the \emph{same} row. Count only kept
large values as representatives. A test is good
when there is at most one large representative and
the required estimates hold, including the conditional
requirement when used and there is no large
representative. If there is one large representative
the estimates need only hold on chords avoiding
its row.

This selection rule is used solely to give witnesses
to failures. No conditional product assertion is
made about the selected values. When summing over
specified values at disjoint supports, fix their
positions, types and values and drop the test that
they were selected. Their threshold events are
independent, and the joint bound on link failures
applies with the corresponding individual pairs
fixed, at most two per value. If an additional
representative is required it has support disjoint
from those fixed. We can therefore sum over all
disjoint supports with an ordinary one-value
union bound. Dropping the selection rule is also
valid with an arbitrary exterior fixed, provided
the counted supports and the data for link failures
are interior. Indeed the tests for links were
defined on their actual regions without reference
to the selection. At most one large representative
in the search radius guarantees that all large
values in the inner test radius are on its row.
This explains the three-station margin above.

\section{Forcing a meeting}\label{nforce}

We need an exterior probability estimate which also
works for anti-correlated coordinates. This argument
specifies the changes to M, Lemma~53.3. Consider two
starts, with the free ends above or with two specified
ends instead. Write $F_1,F_2$ for the full scores with
these ends and $D_s$ for the corresponding disjoint
score. For a local scale $h$ write $t'=h^3$, $w'=h^2$.
Take one of the small regions $E$ just described
with parameter $L$ in a fixed finite set of large
values and denote by $e$ the row just after its
last payment row. Use deterministic cuts $a',f'$
at time distances between $.12t'$ and $.8t'$ on
the two sides of its center. Assume the tests
\eqref{nupp}--\eqref{nlow} hold without exception
with this $h,L$, on a region containing the cuts
and moving distances up to $5Lw'$ throughout.
Suppose also that they hold after independent
replacement of $E$ with conditional probability
at least $.9$. Fixed exterior data are allowed.

For each start $q$ take one station on each cut
within moving distance $3L w'$ of the center.
Write $L_q,U_q$ for the ordinary prefix and suffix
through those stations, respectively, $L_{12}$ for
the prefix pair score disjoint through the first
cut, without normalization. All scores are centered,
and a segment pays from its starting time up to
but excluding the end time. Suppose
\begin{equation}\label{nanchors}
       L_{12}+U_1+U_2\ge F_1+F_2-C_0' B',
                            \qquad B'=L^2 h .
\end{equation}

\begin{lemma}\label{nforcelemma}
\proved For $D_3$ sufficiently large and then
$\tau$ sufficiently small, on every exterior
admitting the indicated conditions, with conditional
probability at least $p'>0$ a fresh filling has
\begin{equation}\label{ndrop}
          D_{a'}\ge-C' B',\qquad D_e\le-4C' B',
\end{equation}
and at least half the first path mass within moving
distance $4Lw'$ of the center at $e$. In a maximum
use a fixed maximizing path. The constant $C'$ is
independent of $L$ and $h$. The probability can
depend on $L$.
\end{lemma}
