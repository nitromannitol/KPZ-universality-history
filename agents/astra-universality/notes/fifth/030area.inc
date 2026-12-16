
\section{The areas for a pair of moves}\label{fareas}

We extend the integral in M, Sections~55 and 57,
based on \citet[lemma \texttt{lem:r4-finitebudget}]{Y}.
Here both corrections can be written as integrals with
respect to the \emph{offered scores} at two stations.
This will allow us to compare their domains when
exterior prices change.

\subsection{One row}

Use two ordered starts $i<j$, a common terminal $a$
at time $T$, and the windows of
Proposition~\ref{fcount}. Also allow two ordered finite
groups of starts with fixed offers, the first group
strictly to the left of the second. Write $M_1,M_2$
for the centered scores, aggregating the offered
scores also over the starts in each group. Let
\[
             T_P(u,v')=(P_0+u)\oplus(P_1+v')
\]
for a pair $P=(P_0,P_1)$. Fix $0\le t<T$.
Write $y_x$ for the uncentered continuation from
station $x$ on row $t+1$ and $P_x$ for the pair at
$x$ on row $t$, using $P_{x,i}$ for its components.
Take a station $k$, set $u=y_k$, $v'=y_{k+1}$ and
$y_*=\max(u,v')$. Number the marked stations $k-1,k$
as $-,+$ respectively. Set both contributions below
to zero if $y_*=-\infty$.

For $y_*$ finite, let $M_1^*,M_2^*$ be the centered
outputs when using the following uncentered entries
on row $t$ and propagating by the original earlier
layers.
\begin{equation}\label{frow}
 \left(T_{P_x}(y_{x+1},y_{x+2})\right)_{x<k-1},
 \quad y_*+\xi,\quad y_*+\zeta,\quad
 \left(T_{P_x}(y_x,y_{x+1})\right)_{x>k}.
\end{equation}
Let $J$ be the determinant of their derivatives with
respect to $\xi,\zeta$ in order, zero where derivatives
do not exist. It is nonnegative almost everywhere,
by ordering of the prefixes in maxima and the
nonnegative minor of prefix masses in sums. It is
bounded by one. These statements hold after aggregating
the starts because the two groups are ordered.

Define two domains in the $(\xi,\zeta)$ plane.
\begin{enumerate}
\item $D^+$ is the square with diagonal from $(a_-,a_-)$
to $(a_+,a_+)$, where
\[
                 a_\pm=T_{P_\pm}(u,v')-y_* .
\]
\item $D^-$ is the image of the triangle with
vertices $(u,u),(v',u),(v',v')$ by
\begin{equation}\label{ftri}
       (r,s)\longmapsto
     \big(T_{P_-}(u,r)-y_*,\,T_{P_+}(s,v')-y_*\big).
\end{equation}
Use the limiting domain when just one input is
$-\infty$. Equivalently, in offsets $r-y_*,s-y_*$
use the indicated half of the square
$[-|u-v'|,0]^2$, exhausting it by finite squares
if needed.
\end{enumerate}
For a bounded function $g'$ set
\[
 X^\pm_{t,k}[g']=c_\pm\int_{D^\pm} J(\xi,\zeta)
              g'(M_1^*-M_2^*)\dd\xi\dd\zeta,
              \qquad c_+=1/2,\quad c_-=1 .
\]
Write $X^\pm_{t,k}=X^\pm_{t,k}[1]$.
We use nonnegative truncations $X^\pm_{t,k}(B)$,
$B\ge1$, by requiring $U_\pm=\max_i|P_{\pm,i}|\le B$
for both marked pairs and, for the triangle, using
only offsets in $[-B,0]^2$ \emph{before} taking
the image. The contributions increase with $B$.
All truncated domains lie in $[-2B-1,2B+1]^2$.

\begin{lemma}\label{fid}
\proved For smooth $g$ with bounded derivative let
$I_l$ be the expected integral of $g(M_1-M_2)\dd M_2$
on translating the uncentered values at time $l$
one station to the left, in increasing station order,
propagating to the starts. Then
\begin{equation}\label{fidentity}
          I_T-I_0=\sum_{t,k}\E
                  \big(X^+_{t,k}[g']-X^-_{t,k}[g']\big).
\end{equation}
\end{lemma}
\begin{proof}
Begin on finite cones, with a finite terminal value
$-N_0$ off the spike. During the translation of
$y_k$ from $u$ to $v'$, the affected entries on
row $t$ are $T_{P_-}(u,r)$ and $T_{P_+}(s,v')$
along the diagonal $r=s$. Move $r$ first and
then $s$. Relative to the diagonal the integral
increases by $X^-_{t,k}[g']$. Indeed following
the two sides and reversing the diagonal encloses
the triangle counterclockwise for either direction
of the change. The exterior derivative of the form
is $g'(M_1-M_2)\dd M_1\wedge\dd M_2$.
Apply Green's formula as in M, Section~55, and
the two separate monotone changes of variable
\eqref{ftri}. In maxima one can subdivide into
affine pieces and cancel the common boundaries.
Flat parts of the coordinate changes have zero
area and their images do as well. Off these parts
the change of variables is one-to-one. In particular
the triangle need not disappear for maxima. For
example take $u=0,v'=1$, $P_-=P_+=(0,-1/2)$.
Then both coordinates move with unit slope when
$1/2<s<r<1$.

At a single station $x$ the two consecutive changes
now combine to a movement between
$T_{P_x}(y_x,y_{x+1})$ and
$T_{P_x}(y_{x+1},y_{x+2})$. The integral is a
primitive in that one coordinate, so backtracking
does not matter. Direct translation on row $t$
uses $P_{x+1}$ at the final end. Split the
movement at each station into removal to the
old deterministic base $\max(y_x,y_{x+1})$,
change to the new base and addition to the final
value. Conditional on the next and earlier rows,
the middle integrals have the same expectation,
since all entries except this station have the
same independent laws. Pair the addition at
$k-1$ with the removal at $k$. The common base
for these is $y_*$. Write the form at
\eqref{frow} as $H_1\dd\xi+H_2\dd\zeta$ and
write $a_-=A$, $a_+=C$. The direct integral
minus the separated one has expected contribution
\[
       \E\left[\int_A^C H_1(\xi,C)\dd\xi+
                    \int_A^C H_2(A,\zeta)\dd\zeta\right].
\]
For the addition this uses duplication of $C$
in the direct translation. For the removal its
initial pair has law $(A,A)$ in place of $(A,C)$.
All other entries have the law of \eqref{frow},
unaffected by $P_\pm$. Conditional on those
entries and the other rows, $A,C$ are identically
distributed and independent. Interchange them
and average. Half of the clockwise integral
around their square gives $-\E X^+_{t,k}[g']$.
Summation proves \eqref{fidentity} with this
terminal convention.


For the limit, condition on the marked pairs.
The square area is at most $C(1+U_-+U_+)^2$.
The triangle area has the same bound. Indeed on
a rise $s\le r\le v'$ the derivative with respect
to $s$ is bounded by
$\exp(-(|s-y_*|-2U_+)^+)$, valid almost everywhere
also for maxima. On a fall use the derivative with
respect to $r$ and $r\le s\le u$. Integrate in
offsets, noting that the other derivative is at most
one. These bounds also control the tails outside
bounded offset squares at fixed marked pairs.
On bounded offsets or bounded offered scores the
two area integrals converge by direct evaluation
of \eqref{frow} and \eqref{ftri}. In maxima the
derivative patterns for finitely many alternatives
stabilize almost everywhere once the terms tending
to $-\infty$ are removed. In sums use the ratios
of exponential masses. Each start can use a
displacement-one step at this row to reach the
true spike, since the prescribed displacement is
in the interior. In the square and triangle the
bases always admit this successor up to a fixed
loss for bounded offsets and fixed marked pairs.
Thus if both $u,v'$ tend to $-\infty$ the marked
derivatives vanish. The outside translations use
just the two monotone parts at the spike and a
finite number of changes at the starts. Their
integrals converge as in M, Section~55, by
monotone parametrization of the moving mass.
They are bounded by a constant at fixed experiment
size times one plus the squared sum of $U$ in
the finite cones, since a full spike is always
available. This proves the assertion by domination.
\end{proof}

