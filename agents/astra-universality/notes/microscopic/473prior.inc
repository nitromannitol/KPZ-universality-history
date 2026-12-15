
\section{Matching in the original path problem}\label{sec:rawmatch}

We keep the conventions of Section~\ref{sec:sidetest}, including
the groups and the order of limits. We first state precisely how
positions will be selected. For fixed $b$ sum over centers $o$
within one station on the same row of a position counted in $N_b$
for some $i\in A,j\in B$ such that the two separate values
\emph{including} offers are within $b$ of their respective group
values. Again use $\mu$ for the expected count, or for the product
in two independent samples. All small exceptions refer to this
measure.

With small exception these centers are eligible in the sense
of Section~\ref{sec:farshift}, with a possibly larger constant.
More precisely, for a fixed $C$ the aggregate over pairs of
ordinary group paths which are disjoint up through row $t-C$
and both pass through $o$ has score at least
\begin{equation}\label{commonroot}
                         M_A+M_B-C .
\end{equation}
Indeed repeat the fixed-scale comparison in the proof of
Lemma~\ref{outerprice} for the indicated initial pair, retaining
the disjoint prefix at its earlier anchors. Join both earlier
anchors to $o$ and $o$ to both later anchors using the lower
links. Apply \eqref{anchorzero} and include the two offers. The
time distance and the losses are bounded by constants since the
last comparison is on a fixed finite list at bounded scales.
Increasing $C$ gives the assertion. In particular the two group
values through $o$ are individually near. We can apply all
estimates of Section~\ref{sec:sidetest} after this preliminary
selection, reducing their exceptions as necessary.

\subsection{The exterior prices before a change}

Use the old sample. Define the normalized profiles
\begin{equation}\label{priceprof}
        a_J(u,y)=(L_J(s,x)-M_J+c_o)/r,\qquad
        d(u,y)=(U(s,x)-c_o)/r ,
\end{equation}
in the coordinates of Section~\ref{sec:sidetest}. These profiles
use no enlarged choices. Write $K_0$ for the old centered kernel
in local units. We have $a_J+d\le0$. For concision all the
following inequalities involving these quantities use grid
points, rounding fixed times and moving positions to nearest
ones with the same rule under translation.

\begin{lemma}\label{nearprice}
Fix a compact portion $|y|\le B$, $|u|\le 5/2$.
With small exception the following hold.
\begin{enumerate}
\item The profiles in \eqref{priceprof} are bounded and have a
common modulus as in Lemma~\ref{joinedest}, item 3.
\item For each group and each fixed $0<q<1/8$ there is $\theta>0$
such that at any one time two stations in this portion
with $a_J+d\ge-\theta$ are within $q$ of one another.
\item For two paths of one group, each visiting the portion,
imposing disjointness on any interval of length at least $1/16$
in $[-2,2]$ gives total score at most $2M_J-\theta r$, for
some $\theta>0$. We can impose the visits anywhere on the paths
in the indicated time range, independently for the two paths.
\end{enumerate}
In item 3 the interval of disjointness may vary between pairs.
\end{lemma}
\begin{proof}
A lower bound in item 1 follows by joining earlier group anchors
to each station, and each station to a later anchor. Use the
same comparison at height $C_B r$ as in Lemma~\ref{outerprice},
this time with the specified near starts and their offers.
The pin difference is bounded as in that proof. The upper bound
is already given there.

We record a consequence of Lemmas~\ref{outerprice} and
\ref{joinedest}. For any fixed $F$, one can omit group paths
visiting the portion and going outside $|y|<D$ somewhere in
$|u|\le 7/2$, with excluded score at most $M_J-F r$, by taking
$D$ sufficiently large. Indeed between the visit and the first
exit in that direction, \eqref{joinupper} saves $cD-C\log D$
in local units. The two remaining portions cost at most
$M_J+2C\sqrt D\,r$ together. Counting the choices of cuts and
positions in the bounded window costs $O_D(\log r)$.
This argument also holds with the enlarged choices and with
a specified visit just before or just after a jump. It gives
the corresponding exclusions for prefixes to the portion and
suffixes from it using the same two scales of prices, either
directly or by adjoining the opposite part at its bounded price.

To compare prefixes to nearby points, cut a fixed positive
distance earlier, say near one quarter of a time unit before
the first point. Use the preceding exclusion at the cut with
$F$ large. The remaining prefixes are the aggregate of the
earlier offers plus the ordinary kernels to the tested points,
up to an exponentially small error for sums. Apply the endpoint
modulus on this fixed enlargement. The identical argument with
a later cut gives the suffix assertion. In particular, when a
distance tends to zero after the estimates are fixed the errors
can be made arbitrarily small. Formally one may prescribe any
summable sequence of exceptional counts for oscillations
$2^{-l}$, choosing the distances successively, and require the
resulting finite lists with length increasing sufficiently
slowly in the two limits. This is the modulus convention we
use below.


For the last two assertions apply Proposition~\ref{fixedcommon}
on a fixed finite mesh of short bands in the indicated time
range. More precisely, for centers in a unit box in the scaled
coordinates choose bands on a deterministic grid, of length
$1/100$ up to rounding, with spacing $1/500$. They cover the
times in question by their middle thirds and every interval
of length $1/16$ contains one of them. Take enough bands for the
whole unit box, using on each individual center only bands
within $|u|\le 7/2$. Use a deterministic permitted spatial
interval in each band containing the indicated $D$-windows
with a fixed margin. Condition on the exterior, using as offers
the group prefixes and ordinary continuations on the two faces.
The optimum of this problem with walls is at most $M_J$.
Require the assertions of Proposition~\ref{fixedcommon} for
paths tested throughout the indicated $D$-windows, using one
fixed enlargement of these windows in the tests. The constants
there can be chosen for the required tolerance in the present
units. The finite union and Proposition~\ref{testtransfer}
apply by Remark~\ref{conditioning}. In particular we have
not conditioned on the exclusion proved in the preceding
paragraph. Outside its own exception that exclusion with
$F$ large loses a negligible contribution for both assertions,
using $M_J$ for the second member of a pair when needed.
A near through score then gives a near tested class relative
to the optimum with walls, and a pair disjoint on the middle
of a whole band pays the indicated loss relative even to twice
that optimum. The finite union over choices of bands absorbs
variation of the interval. Decreasing $\theta$ proves the
lemma.
\end{proof}

\subsection{Choosing the anchor positions}

\begin{lemma}\label{pinnedanchors}
With small exception one can choose positions $y_J(u)$ in
each old sample at $u=-2,-1/2$ and common positions $y_+(u)$
at $u=1/2,2$, all bounded along with their prices by a fixed
constant. Use $Y_J=(y_J(-1/2),-1/2)$, $Y_+=(y_+(1/2),1/2)$
and $O=(0,0)$, with the spatial coordinate written first in
kernel arguments. Then
\begin{align}
 a_J(-1/2,y_J(-1/2))+K_0(Y_J;O)&\ge-o(1),\nonumber\\
 K_0(O;Y_+)+d(1/2,y_+(1/2))&\ge-o(1).\label{anchorcurves}
\end{align}
At either of the two negative times $u$ we have, for $l\ne J$,
\begin{equation}\label{wrongprice}
     y_B(u)-y_A(u)\ge\delta,\qquad
     a_J(u,y_l(u))\le a_l(u,y_l(u))-\theta
\end{equation}
with fixed positive $\delta,\theta$.
\end{lemma}
\begin{proof}
Use \eqref{commonroot} with the disjointness requirement relaxed
to row $u=-1/8$. After restricting to fixed bounded windows at
the indicated negative times the pair score still has this
lower bound with a bounded extra loss, by the exclusion in
Lemma~\ref{nearprice} applied to visits to $O$. Fix positions on
both cuts for both members at cost $O(\log r)$ in physical
units, maximizing the joint contribution. They are strictly
ordered, since the groups are ordered and the paths disjoint
to $-1/8$. Both separate contributions must be near their
own group optima, giving the first inequality by splitting at
$-1/2$ and $O$ and using $d(0,0)=0$. Take common positions at
the two positive cuts from the shared continuation problem at
$O$, by restriction and fixing as above. The lower bound on a
group prefix at $O$ lets us apply the same exclusion to this
continuation. This proves the other inequality.

To prove the strict price loss take either negative cut.
In the indicated pair contribution replace both prefixes up
to that cut by group $J$ prefixes to the same two stations,
retaining the joint disjoint restriction from that cut to
$-1/8$. The resulting pairs are from one group. Their aggregate
is at least
\[
             2M_J+r\big(a_J(u,y_l(u))-a_l(u,y_l(u))\big)
                                              -O(\log r)-C .
\]
Indeed before this change an upper bound uses the two original
unrestricted prefixes and the joint pair aggregate after the
cut. After the change this same factorization gives the claimed
lower bound. The last assertion of Lemma~\ref{nearprice} at
the visit to $O$ gives the second bound in \eqref{wrongprice}
with fixed $\theta>0$. Applying it in both orders and using
the profile modulus at the bounded cuts proves the separation.
\end{proof}

