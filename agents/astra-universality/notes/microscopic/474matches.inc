
\subsection{One change for all four assignments}

Use windows $\W_\pm$ at $u=\pm a$, $|y|\le w$, with $0<a,w<1/16$
and symmetric rounding. Say a path \emph{passes} if it visits
the two windows and stays within $|y|<D/2$ between them, including
at both ends of a jump. Its prefix and continuation to and from
these windows are unrestricted.

For assignments with the same second index compare the ordinary
prefixes of each group on $\W_-$ and the ordinary continuations
on $\W_+$. We say they agree to tolerance $\tau$ if each of the
three lists consists of finite values and the corresponding
lists differ by additive constants up to oscillation $\tau$
in \emph{physical} units. Use a separate constant per list.
For maxima require exact agreement up to constants and
proportional numbers of maximizing paths in each list. For
example, on the earlier window the numbers for a given group
at all stations must have the same ratio in the two assignments.
Each path includes its initial choice. The same comparison is
used between an assignment and an old sample.

\begin{proposition}\label{rawmatch}
Given an arbitrarily small exceptional count, one can fix
$D,w,a,c>0$ and apply the operation $\Xi_r$ of Lemma~\ref{rawlines}
with the following properties. It has output density at most
$C_*$ in the two original product laws for every specified pair
of centers. With the stated small exception, its conditional
probability of achieving all the following is at least $p_*>0$.
In each assertion the constants are independent of $r$ and the
experiments.
\begin{enumerate}
\item In each resulting assignment $(k,j)$ both new ordinary
group values $M_J^{k,j}$ are within $r/2$ of $M_J^k+S_*r$,
where $S_*$ is deterministic and common. The score of nonpassing
paths even with the enlarged choices is at most
$M_J^{k,j}-c r$.
\item The new assignment $(k,j)$ and the old sample $j$ agree
on the windows to tolerance $e^{-c r}$.
\item In each old sample nonpassing paths visiting a station
within three physical steps of $z$ at time $t$, with the visit
allowed on either side of a jump, have score at most $M_J-c r$,
including the enlarged choices.
\end{enumerate}
The assertion holds also if small errors are measured for any
fixed finite union of the center selections above.
\end{proposition}
\begin{proof}
We use the lines in \eqref{offsets} of Section~\ref{sec:match},
from \citet[Section 30]{AP} and \citet[Section 29]{BD}, with
the anchors of Lemma~\ref{pinnedanchors}. In those formulas use
$y_+$ for the common positive-time anchor positions and put
\[
      x_J(u)=a_J(u,y_J(u)),\qquad z_A(u)=d(u,y_+(u)).
\]
Take $D_1$ large enough to bound positions, slopes and offsets.
Use the separation in \eqref{wrongprice}, decreasing $\delta$
if needed. We take $D$ sufficiently large after these bounds,
and $H$ large in terms of $D$ and the upper estimates below.
All failures in the estimates for old samples and pairs will
have arbitrarily small total exceptional count, as justified
in the preceding lemmas. We specify the remaining order of
choices below.

\step{Lower bounds}
Use any successful lists of Lemma~\ref{rawlines}. Concatenate
the old group prefix in sample $k$ up to $y_J^k(-2)$, the first
two line crossings for $J$, the middle connection in the old
sample $j$ between $Y_J^j$ and $Y_+^j$ through $O$, the last
two line crossings, and the old suffix in sample $k$ from
$y_+^k(2)$. The common intermediate ends at $-1,1$ are exactly
identified under translation. We can use the old middle
connection confined to $|y|<D/2$: both its pieces have lower
bounds independent of $D$ by \eqref{anchorcurves}, so that
\eqref{joinupper} makes the loss negligible for large $D$.
The offsets cancel the four prices, giving, with $S_*$ the
sum of the four levels,
\begin{equation}\label{joinlow}
                M_J^{k,j}\ge M_J^k+(S_*-4\xi-o(1))r .
\end{equation}
One can instead prescribe any one station on either window at
an additional cost at most $\omega(w+a) r+o(r)$, by the kernel
modulus on the two middle connections of lengths at least
$1/4$. Here and below $\omega$ denotes a common bound tending
to zero with its argument, enlarged by fixed factors or
compositions if necessary. In the old sample $j$ the same
one-station prescription costs at most $(\omega(w+a)+o(1))r$
relative to its ordinary group value by Lemma~\ref{nearprice}
and \eqref{commonroot}.


\step{Forcing a visit to every row}
Use any family of paths in the new assignment for group $J$,
allowing the enlarged choices. In each row with a marked step
specify its first and last marked steps. Also specify the first
and last steps that either are marked or read the data of
$\C_r$, including an extra row choice reading this region.
All specifications together have logarithmic cost $O_D(\log r)$:
their times and stations are in a fixed box in local units.
An unrestricted extra choice elsewhere can be left in the
corresponding piece. If no such step exists the score is at most
$M_J^k+O(1)$ by Lemma~\ref{outerprice}. Otherwise call the scores
of the portions from the first through the last mark within a
row $b_i$ in local units. Bound each by the aggregate with
those endpoint steps fixed. Outside the extreme specified steps
use the prefix and continuation bounds of Lemma~\ref{outerprice}
in the old sample $k$. In between, apart from the portions
scoring $b_i$, there are at most five unmarked pieces with
bounded ends. Use \eqref{joinupper} before the changes to bound
them. This gives the following necessary condition for a class
with the specifications to have score
$V\ge M_J^k+(S_*-1)r$:
\begin{equation}\label{hitall}
         \sum_{i\text{ missed}} S_i+
         \sum_{i\text{ hit}}(S_i-b_i)\le C_D .
\end{equation}
Here $S_i$ denotes a row level and $C_D$ is independent of $H$
and of the levels. Choose $H>C_D+4(D_1+1)+2$. Every term in
the second sum is at least $-D_1-1$ by Lemma~\ref{rawlines}.
Consequently every row is hit and every $b_i\ge S_i-H$.
The two endpoint steps in each row are within $\xi$ of the two
ends of the corresponding line. In particular the first and
last specified steps lie in the two outer rows.

Now both outside pieces can be bounded by the ordinary prices
at the actual ends of those pieces. The three intervening
unmarked pieces have endpoints in a fixed bounded window
independently of $D$. For the two at $u=-1,1$ use the short
interval estimate of Lemma~\ref{joinedest} at length at most
$2\xi+o(1)$, with $D$ already fixed. Both upper bounds tend to
zero in local units as $\xi\downarrow0$. The lines on the first
two rows must have the same label $l$, since otherwise the
piece at $-1$ loses a diverging amount, whereas the others
have upper bounds independent of $\xi$. By \eqref{wrongprice}
and the profile modulus the normalized outside prices are at
most
\[
       x_l^k(-2)-\theta\ind_{\{l\ne J\}}+\omega(3\xi),
                    \qquad z_A^k(2)+\omega(3\xi).
\]
Here normalization uses \eqref{priceprof} with group $J$.
On adding the four row estimates the middle piece, between
the last marked step of row two and the first marked step of
row three, must score at least $-C_{D_1}$ in local units.
Thus paths in it leaving $|y|<D/2$ can be discarded with loss
of a fixed positive multiple of $r$ relative to the threshold
in \eqref{hitall}, by \eqref{joinupper}, provided $D$ was
sufficiently large. In particular $D$ can be fixed before $H$
and the ensuing choice of $\xi$. This middle piece now reads
only the old data of sample $j$, since it avoids all intervening
marks. In upper bounds we may drop this avoidance after
returning to the old data.

\step{The central interval}
Specify the two stations of the middle piece at $-1/2,1/2$.
These specifications and a bounded number of further local
cuts cost $o(1)$ in local units. The parts outside these cuts
have time lengths at most $2\xi$ and hence upper scores
tending to zero. Their diameters tend to zero as well on contributions of score at least $M_J^k+(S_*-1)r$.
Indeed on the other pieces use the existing upper bounds, then
use the negative term in the short interval estimate. Thus
the new specified stations $Y'_-,Y'_+$ are within a vanishing
distance of $Y_l^j,Y_+^j$ respectively as $\xi\downarrow0$.
For these estimates one may group a given restriction violating
a diameter bound as a single event and use the bound on its
entire aggregate. Write $R$ for the central aggregate between
$Y'_-,Y'_+$ in local units with any restrictions still imposed.
The preceding calculation gives
\begin{equation}\label{middlebound}
  (V-M_J^k)/r-S_*
    \le -\theta\ind_{\{l\ne J\}}+
       a_l^j(Y'_-)+R+d^j(Y'_+)+\varepsilon_\xi+o(1),
\end{equation}
where $\varepsilon_\xi\to0$ as $\xi\downarrow0$. In writing
profiles of space-time points we evaluate them in the order
of \eqref{priceprof}. This is just the sum of the offsets,
using the profile modulus at the two middle ends.

For ordinary paths the last three score terms give at most zero
by composition in the old sample $j$. More precisely the central
portion with the very same restrictions can be completed there
by both ordinary outside pieces, of group $l$. In particular
it retains its visits on
\begin{equation}\label{holdband}
            [-3/8,-1/4]\qquad\text{and}\qquad[1/4,3/8] .
\end{equation}
For a family specified by restrictions on full paths we can
project to all possible central portions. Taking unrestricted
outer pieces only increases the upper bound. The same inequality
holds for a pair with a joint restriction on the central
portions, adding the two expressions and using the joint
aggregate rather than a sum of two separate $R$'s.


For the enlarged choices specify in addition the two positions
$z_-,z_+$ at $-a,a$ in local units. The intervening piece has
upper score tending to zero as $a\downarrow0$ and the two
positions are within a distance tending to zero on contributions
still qualifying in \eqref{hitall}. These assertions include
the jump, by Lemma~\ref{joinedest}. For the other two pieces
on this central interval we can use the ordinary kernels.
Change their adjoining ends to the \emph{same} station $z_0$
of moving position nearest $z_-$ at time zero. Their lengths
exceed $1/4$ and the kernel modulus gives
\begin{equation}\label{jumprestore}
       a_l^j(Y'_-)+R+d^j(Y'_+)
             \le a_l^j(0,z_0)+d^j(0,z_0)+\varepsilon_a+o(1)
             \le \varepsilon_a+o(1),
\end{equation}
where $\varepsilon_a\to0$ as $a\downarrow0$ for fixed $D$.
There is no multiplicity estimate for the map to the modified
paths in this inequality. The upper bound is on the original
aggregate for specified positions by comparison of the two
unrestricted kernels.

\step{Agreement on the windows}
First consider ordinary paths prescribed to go through a station
of a window. To compare prefixes use the earlier window and
the first band of \eqref{holdband}. Fix two stations there
on the window, one for the new prefix of group $J$ in
assignment $(k,j)$ and one for the old prefix of group $J$
in sample $j$. Complete both by their best continuation scores
using the full aggregates. By the lower bounds for a prescribed
station the product of the two complete families has score
at least
\begin{equation}\label{twolower}
        M_J^k+S_* r+M_J^j-
                    \big(4\xi+2\omega(w+a)+o(1)\big)r .
\end{equation}
For the old path we can omit visits outside $|y|<D/2$ on the
band through the window with loss of at least $r$ relative to
the unconditioned optimum, by the exclusion proved with
Lemma~\ref{nearprice} for visits near $O$. The analogous
exclusion for the new path has just been proved. By
\eqref{middlebound} for ordinary paths, taking $l\ne J$ on
the new path costs at least $(\theta-\varepsilon_\xi-o(1))r$.
If $l=J$ and the two prefixes are disjoint throughout the band,
use \eqref{middlebound} jointly with the unchanged old path,
retaining this disjointness. In the old sample $j$ we have a
pair of paths of group $J$ through a fixed bounded portion,
namely at the prescribed stations of the window. Hence by
item 3 of Lemma~\ref{nearprice} this costs at least
$(\theta_1-\varepsilon_\xi-o(1))r$ with $\theta_1>0$ independent
of $w,a,\xi$.

Take $w$ sufficiently small, then $a,\xi$ sufficiently small.
We conclude that the excluded score is below
\eqref{twolower} by $c_1 r$, uniformly in the two stations.
Indeed contributions not qualifying in \eqref{hitall} also have
a fixed gap, and all position specifications cost only
$O_D(\log r)$ in physical units for each fixed set of parameters.
Since the exclusions concern just the prefixes, the two
continuation scores can be subtracted. On the remaining prefix
pairs interchange the tails from their first common station
on the band up to the window. They use identical data there,
since they stay in $|y|<D/2$ from the band to the window.
The map is injective, with inverse given by the same first
intersection, and preserves total score. Its image has the
opposite pair of prescribed stations. Applying both orders
gives oscillation at most $4 e^{-c_1 r}$ in physical units
for sums. For maxima no maximizing pair was excluded. This
gives equality of the two sums of maxima, and by the injections
in both directions equality of the two products of their
multiplicities. This is precisely the required proportionality.
For continuations use the later window and second band, completing
with prefixes from group $A$ in both samples. Interchange up
to the last meeting on that band. This proves item 2.


\step{Confinement}
By \eqref{joinlow} and \eqref{middlebound} the ordinary values
are within $r/2$ of the indicated values for small $\xi$.
With $w$ now fixed, use item 2 of Lemma~\ref{nearprice} in
$|y|\le2D$ with tolerance $w/4$. Since $O$ has negligible
slack in both groups of sample $j$, \eqref{jumprestore} gives
a fixed positive loss in local units for $|z_0|>w/3$, by
taking $a$ sufficiently small. For $|z_0|\le w/3$ the two
positions at $\pm a$ are in the windows on all contributions
still qualifying, by the short interval estimate, decreasing
$a$ again if needed. The middle part is already confined to
$|y|<D/2$. Take $\xi$ small enough that the remaining errors
in \eqref{middlebound} and \eqref{joinlow} are smaller than
a tenth of the fixed losses. This proves item 1 for some
$c>0$. For item 3 use the short interval estimate from the
prescribed visit until a first exit from $|y|\le w$ in either
direction in $[-a,a]$. The two outside pieces have upper
bounds by Lemma~\ref{outerprice} with fixed $D$, so this gives
a loss exceeding $r$ if $a$ is small enough. The moving error
of three stations divided by $r^2$ tends to zero.

In summary the bounds on the old anchor positions and prices
and their gaps can be fixed first. Then take $D_1,\delta$,
the fixed upper estimates and $D$ large, as above. The
large $D$ bounds used to exclude excursions require only the
constants of the anchor estimates and the prescribed small
exceptions, since they compare $cD$ to $C\sqrt D+C\log D$.
Fix $H$, the moduli on the resulting compact sets, and the
two losses for the price comparison before choosing $w$.
Choose the separation loss for tolerance $w/4$ next, then
$a$ and $\xi$. All uses of the short interval bound are at
fixed scales. Lemma~\ref{rawlines} now supplies $\Xi_r$ and
$p_*,C_*$. The possibly sample-dependent anchor choices were
used only to prove success of at least one list, and are
irrelevant to the density bound. This proves the proposition.
\end{proof}

