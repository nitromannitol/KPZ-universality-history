
\subsection{Estimates for the four assignments}

Identify the two centers by translation. For fixed large $D$ use
the box
\[
             \C_r=\{-1\le u<1,\ |y|\le D\}.
\]
Assignment $(k,j)$ uses experiment $k$ with the payments in
$\C_r$ from experiment $j$. Include the corresponding portion
of the fresh row. Use the same identification on the stations
of each face, paying on departure. The assignment $(j,j)$ is
also called old sample $j$. The following estimates precede any
further change of the two samples.

\begin{lemma}\label{joinedest}
With small exception, for each sufficiently large fixed $D$
all of the following hold.
\begin{enumerate}
\item In each assignment the score in local units of any piece
with ends in $|u|\le 4,\ |y|\le 2D$, restricted to moving diameter
at least $L$ in these units, satisfies
\begin{equation}\label{joinupper}
                         K/r\le C\log D-c\min(L,D) .
\end{equation}
The enlarged choices may be used, including with the jump
location unrestricted. The constants are independent of $D$.
\item For fixed $D$, in a time interval of length at most $\alpha$
the upper bound can be replaced for small fixed $\alpha>0$ by
\[
                C_D \alpha^{1/3}\log(1/\alpha)
                               -c\alpha^{-1/3}\min(L,D).
\]
This holds at any fixed number of successive dyadic $\alpha$'s
with the same constants. On either estimate an empty family
has score $-\infty$.
\item On the old samples the ordinary kernels between bounded
ends with duration bounded below by a positive constant have
bounded absolute values in local units and a modulus tending to
zero in both ends. That is, for each error in value we can take
a positive distance, with arbitrarily small exceptional count,
uniformly as the experiment sizes increase and then $r\to\infty$.
The same bounds apply on any specified compact set.
\end{enumerate}
\end{lemma}
\begin{proof}
All score bounds here are on aggregates with prescribed ends,
simultaneously for those ends. By Corollary~\ref{bothfar} we can
use the indicated local times. First restrict paths to $|y|\le
6D$ and omit the enlarged choices. Test old pieces and, in the
central time interval, test pieces of the assignments confined
to one of
\[
                       D/2\le |y|\le 3D/2 .
\]
For old pieces we may take any subinterval of $|u|\le4$.
In either test the upper bound in local units is
\begin{equation}\label{sharppiece}
            C\log D-c L
\end{equation}
for all diameter restrictions $L$. For the old tests use
Proposition~\ref{testtransfer} at height $\sqrt D\,r$ so that
its enlargement is bounded independently of $D$. For a
unit box of possible centers at this height, one can test all
pieces contained in a deterministic enlargement, with any
prescribed ends there and times differing by at most $8r^3$.
Cover by a number polynomial in $D$ of overlapping time slabs
of length $20 r^3$ and moving intervals for the initial end of
width $r^2$. Apply \eqref{simplecharge} in the original product
law there, by extension to the unrestricted slab. The upper
limiting error is at most $C' D^{C'}\exp(-c'C\log D)$. This
suffices with $C$ large. For the two side tests take
$D/2\ge D_0$ for Lemma~\ref{lateral}, using outer radius $2D$
in that lemma. At fixed centers each such test reads just the
data of \eqref{sidebox}, and the assignments individually have
the product law there. The same estimate works by increasing
$C$, since the factor in Lemma~\ref{lateral} grows at most as
a fixed power of $D$.

We also get the short interval estimates on these pieces by using
slabs of length $2\alpha r^3$ with unit spatial intervals at
that scale. For fixed $D$ the number of tests is polynomial
in $1/\alpha$. Errors can be taken summable along the dyadic
list and arbitrarily small in total before using the two transfer
results. A piece on the central time interval of moving diameter
less than $D/4$ uses data either from a single old sample or
from one of the side tests. For a longer spatial excursion cut
successively at the first moving displacement of size $D/5$
from the last cut, leaving one unfinished piece. Every piece
still has diameter at most $2D/5+o(1)$. To apply a side test
when the piece crosses $|y|=D$ note that it then stays within
$2D/5+o(1)$ of that side. Each finished piece saves at least
$cD/5$ before the error in \eqref{sharppiece}, which absorbs
the logarithmic term for $D$ large. Keep a fixed fraction of
the penalty on every piece for total diameter. The logarithm
of the number of possibilities per cut is $O_D(\log r)$ in
physical units, so geometric summation costs $o(1)$ in local
units. In using the penalty one can group diameters by their
integer spatial sizes in physical units, paying the same entropy
and an error $O(r^{-2})$ per piece in the scaled diameter.
The short interval bound works identically with fixed $\alpha$.
Cutting also at $u=\pm1$ gives only a fixed extra factor in
the error. To allow the enlarged choices cut additionally at
the jump and specify its two stations, at the same entropy cost.
Both fresh rows on this fixed compact region are $o(r)$ in
absolute value with vanishing exceptional count by independence
and \eqref{weakfive}. The jump contributes at most $r^{-2}$
to the scaled diameter. This proves the two upper estimates
inside $|y|\le6D$.


\step{Excursions}
For a path that leaves this region, consider each excursion
outside $|y|\le3D$ which reaches $|y|>6D$. On this excursion
remove the segment from the first to the last crossing of
$|y|=5D$, using the stations just beyond this level. It uses
only the old sample $k$, and by Lemma~\ref{outerprice} the
removed piece scores at most $C\sqrt D$ even with an enlarged
choice anywhere on it. With $j\ge1$ removals there are $j+1$
retained pieces, each of diameter at least $D$, inside
$|y|\le 6D$. A change of one station due to rounding does not
affect this lower bound. The penalty on each retained piece
absorbs $C\sqrt D+C\log D$ for $D$ large. Sum over all lists
as before. For short durations this only increases the remaining
penalty. The resulting bound is enough with $\min(L,D)$.
Compare the treatment of exterior excursions by crossings just
outside a changed region in \citet[revision \texttt{77835e1},
\texttt{tails:projection}]{Unew}. Here the upper bound on a
removed segment uses the anchors of the selected point.

For the last assertion take the required compact set inside
$|y|\le D/4$, increasing $D$ if necessary. We give details on
restricting the test to local data. In a prescribed enlarged box
of centers on scale $r$, use Theorem~\ref{fifthcompact} and
\eqref{simplecharge} to get a bound on both sides and a modulus
on a fixed compact enlargement of the tested ends. By the
diameter penalty we may use the kernels restricted to a larger
fixed box in computing these tests, up to exponentially small
errors for sums, with arbitrarily small failure probability.
To transfer without having the size of the larger box depend
on the required failure probability in Proposition~\ref{testtransfer},
use \emph{one} application at height $\sqrt D\,r$ as above.
On its unit box of centers the boundedness and modulus tests
concern a polynomial number of translates, for fixed $D$.
For a lower bound use Lemma~\ref{fixedplane} with parameter
$L'=D^{1/8}$, translated to each compact set, and take $P$
large. The lower bound is $-C (L')^2$ in local units and the
required tubes fit inside radius $D$ of each such center.
The cost of all tests for this lower bound tends to zero as
$D\to\infty$ in the upper limit. The ordinary unrestricted
pieces leaving moving radius $D$ from a tested end score at
most $-cD$ with the same property by \eqref{simplecharge}.
Thus after fixing $D$ large we may take the modulus and absolute
bounds on kernels restricted to a deterministic box containing
all these translates with a margin of $2D$ in position. For
example in units at $\sqrt D\,r$ a fixed enlargement by ten
suffices. In the product law the comparison just made justifies
these restricted tests. For the actual selected point a path
leaving that deterministic box is negligible by the first
assertion of this lemma, using the transferred lower test.
Hence the modulus and bounds hold there for the unrestricted
kernels as well. Longer fixed durations than in the statement
of the first assertion use exactly the same argument with the
constants $4,10$ in the time ranges increased.
\end{proof}

