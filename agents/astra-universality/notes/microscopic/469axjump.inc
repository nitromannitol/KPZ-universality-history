
\subsection{Erasing the extra move}

Use \eqref{endcaps}. At scale $h$ look for a violation of
\eqref{faroption} with
$h^2\le |x-z|\le4h^2$, and at the last scale use
$h^2\le|x-z|\le h^{2+10g}/10$. These ranges cover the required
distances up to the part already checked in Lemma~\ref{outercaps},
starting with the largest power of two below $\sqrt{R_0}$.
Write $\ell=\lceil h^{1.1}\rceil$.

\begin{lemma}\label{erasejump}
Except with probability $C h^{-c}$, any such violation gives a
station $x'$ with $|x'-x|\le1$ and
\[
                     F_J(t,x',0)\ge M_J-h^{.95}.
\]
\end{lemma}
\begin{proof}
Work on the larger testing boxes in Lemma~\ref{outercaps}.
Their volume in sites is $O(h^{5+30g})$, including at the last
scale. In each require that no two sites of absolute reward
above $h^{.9}$ be within $5\ell$ of each other in both physical
coordinates. This has failure probability at most
$C h^{5+30g}\ell^2 h^{-9}$ by \eqref{weakfive}. Clip at
$\pm h^{.9}$ just for a second test. Require that every path
of length at most $\ell$ using at most one step different from
one of the two axial steps has payment sum for the clipped
rewards within $h^{.92}$ of its length times $\E\eta$.
Include segments with payments on departure. The mean error
from clipping is $O(\ell h^{-3.6})$. Use the bounded exponential
estimate as in Lemma~\ref{axcount}, with parameter $c h^{-.9}$,
so the error per segment is at most $C\exp(-c h^{.02})$.
There are only polynomially many segments in a testing box.
These two tests satisfy the probability requirement there, and
all segments used below fit with room to spare.

For $e\ne0$ and a violation, both $t$ and $T-t$ exceed $\ell$
at large $h$. Indeed the last duration allows both $z$ and
$x+e$ to reach the terminal. For the first duration the selected
initial pair has separation at most $t+1$ by the definition
of $N_{b_0}$. Since $z,x$ are reached from the same initial
group, \eqref{startaspect} gives
$|x-z|\le C_0(t+1)+t$. At least one of the two neighborhoods
of all possible final $\ell$ paid rows of prefixes ending at $x$
and first $\ell$ paid rows of suffixes from $x+e$, with a
one-station margin, has no reward of absolute value above
$h^{.9}$. These neighborhoods use disjoint rows and their union
has physical diameter at most $5\ell$.


If it is the prefix side, change the last zero step there to one
for $e=1$, or the last one to zero for $e=-1$. If the required
step is absent the final segment is axial and scores at most
$-c\ell$ since the centered mean per step of either axis is
strictly negative. Thus its contribution to the full score
through the jump is at most $M_J+2Q-c\ell+O(1)$ by
\eqref{endcaps}, using the pin for both outer pieces.
The exponential sum has no entropy at this segment since its
end and word are specified. Otherwise the part changed is axial
except for at most one step, both before and after. The second
test gives cost at most $2h^{.92}+O(1)$. The corrected paths
now join at $x+e$ and for a given corrected path there are at most
$\ell$ preimages, specifying the step changed.
If instead the clear neighborhood is on the suffix side, start
the suffix at $x$ and change the first suitable step in the
same manner, keeping the rest after it fixed. An entirely axial
initial word is again excluded by \eqref{endcaps}. Since
$|x-z|^{.46}\le h^{.93}$ and $Q=o(\ell)$, deleting the axial
contribution and paying also $\log\ell$ for multiplicity gives
the claim. For $e=0$ no correction is needed.
\end{proof}


\subsection{An interval estimate with a power error}

We need two elementary estimates on the band of length $d_h$.
They apply with all sites outside a fixed rectangle held fixed
provided the crossings in the tests use only the interior. We
use the first also on bands of length up to $8d_h$ by embedding
in a deterministic interval of that length.

\step{Motion in the band}
Over all pieces starting or ending in any fixed moving interval
of width $C h^2$, a moving diameter of $h^2/1000$ or more costs
at least $10Q$ in centered score, except with probability
$C h^{-.0025}$. This bounds the whole restricted aggregate for
specified endpoints. Indeed in \eqref{simplecharge} the ratio
$h^2/d_h^{2/3}\asymp h^{.004/3}$ dominates $Q/d_h^{1/3}$.
We have $O(h^{.004/3})$ cells at that scale, and the tail of order
minus three there gives $O(h^{-.008/3})$ after this union.
Use a fixed mesh of time origins spaced by $d_h$ for intervals
containing the desired pieces, and positions on the grid in
Lemma~\ref{outercaps}.

\step{Variation in the band}
Divide $d_h$ into $m_0=\lfloor h^{.118}\rfloor$ nearly equal
parts of lengths $l$ up to rounding. In the corresponding units
\[
           s=l^{1/3}\asymp h^{.96},\qquad
           w_*=l^{2/3}\asymp h^{1.92}
\]
we have \eqref{roughvar} with a constant independent of $h$,
with $m_0$ in place of $m$, for all lists of score at least
$-m_0s$ starting in a given interval of width $C h^2$,
except with probability $C h^{-.1}$. This needs a proof since
the number of parts is now growing.

Clip from above at $\epsilon_0 s$ with a sufficiently small
fixed $\epsilon_0$. The strip estimate \eqref{charge} at length
$l$ is exponential at this ceiling, with constants uniform as
$\epsilon_0$ decreases, by the clipped estimate in the proof of
Proposition~\ref{powerstrip} and the comparison
\eqref{fifthsizecon}. On one part let $K_i(j)$ denote the
clipped centered score with specified ends and moving diameter
between $j w_*$ and $(j+1)w_*$. For a fixed starting cell of
width $w_*$ this score in units $s$ plus $c j$ is bounded above,
simultaneously for all ends, by a variable with positive part
of uniformly bounded small exponential moment. Thus with
exception $C h^{.08}e^{-c m_0}$, for all lists and diameter
choices,
\begin{equation}\label{multivar}
          \sum_i\big(K_i(j_i)+K_i(j_i)^+\big)
                        \le C m_0 s-c' s\sum_i j_i .
\end{equation}
Indeed apply exponential Markov on each list of starting
\emph{cells}, using independence of parts and at most
$2j_i+5$ choices of the next cell. Reserve half the penalty for
summing over $j_i$ and take $C$ sufficiently large. There are
$O(h^{.08})$ initial cells.


Restore the upper excesses by the walk estimate
\eqref{pathpower}, in cells of lengths $l$ and widths $w_*$.
The argument there permits the two adjacent row counts. Here
$l w_* \PP(\eta>\epsilon_0 s)=o(1)$ and at all larger levels
the same estimate holds with the inverse fifth power of the
level ratio, uniformly, by \eqref{weakfive}. Thus at
$u=m_0$ the exception after summing over initial cells is
$O(h^{.08} m_0^{-3})$. On every realization of the specified
diameters the additional total is bounded by
$C'\epsilon_0 s(m_0+\sum_i j_i)$. In \eqref{multivar} charge
twice this amount. For logarithmic sums, the same estimate holds
by multiplying the separate aggregates first. Indeed the left
sum uses each factor once or twice, choosing multiplicities to
maximize it. For a product of such families split the factors
into the first and second copies. The second uses only some parts,
but can be completed to a whole crossing with the same endpoints
and diameters by choices from the first in the remaining parts.
Use the excess estimate in each resulting list. Empty factors
can be omitted from consideration. Take $\epsilon_0$ small enough
to retain half the penalty.

For the unclipped scores without diameter restrictions choose
a largest class at each link, costing $O(m_0\log h)=o(m_0s)$
on both sums. This is possible since the number of diameter
classes is polynomial in $h$ by speed. The index steps are
at most $j_i+2$, so the condition on the sum of the scores
gives \eqref{roughvar} with a changed constant.


\begin{proof}[Proof of Proposition~\ref{remoteoption}]
Assume a violation and use Lemmas~\ref{outercaps}
and \ref{erasejump}. We have two stations $z,x'$ on the
same row with through scores for the same group within
$2h^{.95}$ of $M_J$, at distance at least $h^2-1$.
Take a whole grid band of length $d_h$ either just before or
just after $t$, with all its rows at distance at most $3d_h$
from $t$. This is possible even near an end since
$T\ge h^{3+6g}$.

Each of the two contributions can be restricted, at additional
cost $o(1)$, to paths staying within $h^2/500$ of its own
moving position between $t$ and the farther face of the band.
To see this, take the first exit going away from $t$.
Up to this exit the path uses only a testing rectangle of
Lemma~\ref{outercaps} and the motion estimate gives an upper
score $-10Q$. The other two pieces are bounded by
\eqref{endcaps} since their adjoining stations are still in
the stated windows. Thus the excluded score is at most
$M_J-8Q+O(\log h)$, counting all exit times and positions.
The grid tests for the motion estimate cost only the indicated
power error by Lemma~\ref{outercaps}. This reasoning in particular
does not require an estimate for a path chosen independently
of the data.

Use the nearest grid center in moving position to $z$ and in
this band take the box of moving radius $h^2/20$ there. The
second contribution avoids it. The first crosses it inside
half its radius, and there is a list of stations on the
$m_0$-part subdivision in that half with the following properties.
Through this list, restricting the band crossings to the half
box, the group score is at least $M_J-3h^{.95}$. The sum of
the band crossing scores before adding the exterior terms
is at least $-3Q$. Indeed the entropy of listing the stations
is at most $C m_0\log h=o(h^{.95})$, and the exterior terms are
bounded using \eqref{endcaps} at the two faces. In particular
$3Q<m_0s$ for large $h$.

Now test for this possibility using only that grid box and
conditioning on its complement. As in the proof of
Proposition~\ref{fixedcommon}, write $Z$ for the group score
avoiding the box. We require $M_J\le Z+3h^{.95}$ and a list
as above. The choice of $z,t,x'$ and all other events about
the scores or the selected location are no longer required.
Use the variation estimate on the $m_0$ parts, with conditional
failure probability $O(h^{-.1})$. It applies also to the
restricted scores by domination. Exactly as in the separation
proof, at least $m_0/2$ changes on crossing boxes of radius
$C_* w_*$ raise $\ind_{\{M_J>Z+3h^{.95}\}}$ from zero to one,
because $s>6h^{.95}$. There are $O(m_0 h^{.08})$ candidates,
with bounded overlap. Thus \eqref{project} gives conditional
failure probability at most
\[
               C h^{-.1}+C\sqrt{h^{.08}/m_0}
                              \le C h^{-.019}
\]
for this last test. Here failure means existence of the
indicated list and avoiding contribution. This is within the
conditional testing allowance of Lemma~\ref{outercaps}.
Consequently the violation costs at most $C h^{-c}$ at each
scale. Sum over the scales and use Proposition~\ref{nearUI}.
\end{proof}


\begin{corollary}\label{extrafresh}
Attach to an eligible position an independent row of copies
$P_x$ of the reward. At each station $x$ one may use the ordinary
link or one free move of size at most one and add $P_x$.
For $|x-z|\ge R_0$, the aggregate of all these offers is at most
$M_J-R_0^{.46}/4$ except on a set whose expected number of
eligible positions tends to zero with $R_0$, uniformly for large
$T$. The bound holds simultaneously for any subsets of the offers.
\end{corollary}
\begin{proof}
For completeness, a failure in Proposition~\ref{remoteoption}
requires $T\ge R_0-1$ by reach from both stations to the
terminal. Thus even the last scale in that proof tends to
infinity on any potentially nonempty range. Given the old array
and an eligible position,
\[
 \PP\{\exists x,\ |x-z|\ge R_0,\ P_x>|x-z|^{.46}/2\}
                 \le C\sum_{k\ge R_0} k^{-2.3}\to0
\]
by \eqref{weakfive}. This costs a vanishing amount multiplied
by the expected count. Apply \eqref{faroption} and sum the
exponentials of the remaining bounds, using
$\sum_{k\ge1}e^{-k^{.46}/4}<\infty$.
\end{proof}

