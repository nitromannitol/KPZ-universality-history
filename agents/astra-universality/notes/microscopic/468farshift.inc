
\section{Competitors far from a meeting}\label{sec:farshift}

Changing a single layer can change the competition far from a
selected station. In particular, if the winning paths in one
sample are charged with an extra move and those in another are
not, we will need control of the extra options in the latter
sample too. We prove a location bound before making a change.

Take two ordered groups $A,B$ of initial stations at time zero
and one terminal at station $a$ at time $T$. Allow fixed real
offers on the initial stations and aggregate over the choice
of station too. Keep the window assumption with constant $D$ in
Section~\ref{sec:twoarms}. The following results are uniform for
at most $j_0$ initial stations and arbitrary offers, provided
\begin{equation}\label{startaspect}
       \diam(A\cup B)\le C_0(\min B-\max A),\qquad
                                \max A<\min B ,
\end{equation}
for a fixed $C_0$. Use centered departure scores with the terminal
row unpaid. Let $M_J$ be the score in group $J$, for $J=A,B$.
For $0\le t\le T$ write $L_J(t,x)$ for its prefix up to station
$x$ excluding the reward there, $U(t,x)$ for the continuation
including that reward if $t<T$. Take zero-duration kernels equal
to zero between identical stations and $-\infty$ otherwise.
For any integer $e$ put
\[
              F_J(t,x,e)=L_J(t,x)+U(t,x+e).
\]
In particular $F_J(t,x,0)$ is the score through $(x,t)$.
A free jump of size $e$ changes the centering relative to the
whole chord by $-me$, immaterial below for $|e|\le1$.

Fix $b_0\ge1$. Consider any point $o=(z,t)$ satisfying both
requirements:
\begin{enumerate}
\item At distance at most one from $z$ on row $t$ there is a
position counted in $N_{b_0}$ of an initial pair $i\in A,j\in B$,
with the common end $a$ and without offers.
\item For each $J$ we have $F_J(t,z,0)\ge M_J-b_0$.
\end{enumerate}
Call such points eligible. The number of eligible points is
uniformly integrable by Proposition~\ref{nearUI}.

\begin{proposition}\label{remoteoption}
With probability tending to one as $R_0\to\infty$, uniformly for
large $T$, every eligible point satisfies
\begin{equation}\label{faroption}
    F_J(t,x,e)\le M_J-|x-z|^{.46}
       \quad\text{for both $J$, all $|x-z|\ge R_0$ and $|e|\le1$.}
\end{equation}
Thus the expected number of eligible points with any failure
tends to zero as well.
\end{proposition}


\subsection{Limits on outside prices at a growing location}

Use $\gamma_0=10^{-6}$ and write $g=\gamma_0$ within the proof.
Take a dyadic $h$ between a large constant and
$h_{\rm end}=T^{1/(3+6g)}$, and in addition take $h=h_{\rm end}$.
We will sum errors bounded by $C h^{-c}$ with a fixed $c>0$,
possibly quite small. Set
\[
           Q=h^{1+10g},\qquad d_h=\lfloor h^{3-.002}\rfloor .
\]
About $o=(z,t)$ use the moving box of time radius $10d_h$
and moving spatial radius $20h^2$, intersected with the experiment.
At the last scale $h=h_{\rm end}$ we will allow spatial radius
$h^{2+10g}$ instead.

\begin{lemma}\label{outercaps}
Outside probability $C h^{-c}$, for every eligible point there is
a number $c_o$ such that throughout the indicated box, for
$J=A,B$,
\begin{equation}\label{endcaps}
          L_J(u,y)\le M_J-c_o+Q,\qquad U(u,y)\le c_o+Q .
\end{equation}
Here $u,y$ are a row and a physical station. Also, except with
probability $C h^{-c}$, one may require at all these points
a fixed list of local tests of the following kind. About each
point, use a deterministic grid of mesh $d_h$ in time, $h^2/1000$
in moving position. In any grid rectangle within distance
$10d_h,20h^2$ of the point, with the enlarged spatial range at
the last scale, require a test with failure probability at most
$C h^{-.0025}$ conditional on its exterior. The rectangle may be
enlarged to radii $10d_h,20h^2$ for the test. One may also test
on a larger deterministic box containing the points as specified
below.
\end{lemma}

\begin{proof}
At the last scale use \eqref{fifthcharge} from every start
and to the terminal for all pieces, and Lemma~\ref{fivereg}
for each full pair. These imply \eqref{endcaps} with $c_o=0$:
the maximum offer in each group is at most $M_J+Q/3$, since
the full value from each single start is at least $-Q/3$,
and the same upper allowance works for all prefix and suffix
scores before offers. Keep also the linear diameter penalty
$c T^{-1/3}$ per unit moving diameter in the upper estimates.
All these claims fail with probability at most $C h^{-c}$
as $T^{1/3}=h^{1+2g}$. We can use the smaller allowance
$h^{1+4g}$ for these estimates. Thus eligible positions are
within moving distance $C h^{2+6g}$ of the origin. Moreover
\eqref{faroption} already holds for $|x-z|\ge h^{2+10g}/10$:
the diameter penalty dominates both the allowances and
$|x-z|^{.46}$ there. The grid tests apply by a union over
$O(h^{.002+16g})$ rectangles, including fixed enlargements.


At the earlier scales apply Proposition~\ref{nearcount} to each
initial pair in the first eligibility condition. Stop with the
last $N$ at which $h_N\ge h^{1+g}$, and take
$l=\lfloor g\log_R h/5\rfloor$. By \eqref{stepbounds} and
\eqref{fifthsizecon}, $N>l$ for large $h$, and on
$N-l\le i<N$ we have
\[
          h^{1+g}\le h_i\le h^{1+2g},\qquad
          w_i\asymp h_i^2,\qquad t_i\asymp h_i^3 .
\]
Except with probability $C h^{-c}$ we have an ordinary or
boundary comparison on this list at every required point.
Indeed the bound $C e^{-cl}$ of that proposition is already
on the existence of a cell, and there are boundedly many choices
of the starts.

At an ordinary comparison use Corollary~\ref{ordinarytransfer}
at its index. All indicated rectangles fit in the refill region
$E$, even with the stated enlargements, by the rounding margins,
$h^2=o(w_i)$ and $d_h=o(t_i)$. There are $O(h^{.002+10g})$
rectangles per grid element. Multiply by the necessary exterior
event for the comparison and sum over elements and $O(\log h)$
indices. We can also include a test directly on each $E$ with
conditional failure probability $C h^{-.01}$. The exterior
probability multiplier is used only on tests entirely inside $E$.
In particular the conditional probabilities for the smaller
rectangles can keep all other data fixed, including off $E$.

Use the anchor estimates before \eqref{smallpiece} at the two
cuts in Corollary~\ref{ordinarytransfer}. Write $c_o$ for the
first suffix value there with its anchor payment. By the lower
link to this anchor followed by that suffix, every group prefix
satisfies the first bound of \eqref{endcaps} with error $C h_i$.
For the second bound use the first initial anchor of the pair,
without an offer. Its prefix and $c_o$ sum to within $C h_i$
of the corresponding single-start optimum. Attaching from it
to the indicated station gives the upper bound with this error.
The endpoint payment conventions are covered by the absolute
bound at the comparison. We have $C h_i\le Q$ for large $h$.


\step{A comparison near a boundary}
For a boundary comparison the moving center is within $C w_i$
of one of the prescribed outside ends and the time within
$2t_i$ of that outside time. This gives deterministic boxes of
the same orders as above. The grid tests again follow, together
with any test on a fixed enlargement of these deterministic
boxes having failure probability $C h^{-.01}$. For an initial
boundary comparison both selected starts must fit. Hence by
\eqref{startaspect} all the starts lie in a single deterministically
specified window of radius $C w_i$. We need only check this case
when that deterministic condition holds.

We give the estimate near time zero. Put $d=\lceil 8 t_i\rceil$
and let $y_0$ be the rounded station on row $d$ on the moving line
from the first start. We have $d=o(T)$ uniformly, since
$h_i\le C h^{1+1.4g}$ by the step bounds used above. Take
$c_o=U(d,y_0)$. At all starts the initial link to this pin scores
at least $-C h^g h_i$ by Lemma~\ref{fivereg}, outside probability
$C h^{-c}$. Use \eqref{fifthcharge} for paths with initial end
in the enlarged moving window up to time $d$, with the diameter
penalty. These paths from any such station have score at most
$C h^g h_i$ with the same exception bound. This gives the group
prefix assertion since the maximum offer is at most
$M_J-c_o+C h^g h_i$.

For the second assertion split at row $d$. On the preceding events
the first piece ending at $y$ there has score at most
\[
                   C h^g h_i-c |y-y_0|/h_i .
\]
We show that the excess of the continuation at $y$ over $c_o$
is at most $C h^{3g}h_i+c|y-y_0|/(2h_i)$ except with probability
$C h^{-c'}$, simultaneously for reachable $y$. Up to distance
$\lceil w(T)\rceil$ the increments of the continuation have
second moments at most $C$ times distance by \eqref{actualgap}.
For integer $r\le\lceil w(T)\rceil$ this gives
\[
   \left\|\max_{|y-y_0|\le r}|U(d,y)-c_o|\right\|_2
                              \le C\sqrt r\log(2+r).
\]
Indeed bisect the window to singletons, using $O(2^k)$ increments
at level $k$ with lengths $O(r/2^k)$, and bound the squared maximum
by the sum of squares. Apply Markov at radii doubling from
$\lceil h_i^2\rceil$, ending with the last radius if shorter.
The sum of the failure bounds is at most
\[
       C\sum_{k\ge0}\frac{2^k(\log h+k)^2}{(h^{3g}+c'2^k)^2}
                         \le C h^{-2g},
\]
using the first term also for the inner interval.


Beyond $w(T)$ use \eqref{fifthcharge} from the terminal and
Lemma~\ref{fivereg} to bound the excess by $C h^g T^{1/3}$,
again with exception $C h^{-c'}$. This suffices since
\[
    C h^g T^{1/3}\le C' h^{2g} h_i+c w(T)/(2h_i)
\]
by completing a square. Combining and summing at the cut costs
only $O(\log h)$ since the short piece reaches at most $d+1$
stations. This gives the desired upper bound. For a terminal
boundary comparison apply the same argument with the two ends
reversed separately to every single start, taking the pin
a distance $d$ before the terminal on its moving line.
The resulting short suffixes are at most $C h^g h_i$. The long
prefixes are at most the full single-start scores plus
$C h^{3g}h_i$, by the estimate from the pin and the short
connection from it to the terminal. Add the respective offers,
giving \eqref{endcaps} with $c_o=0$. All probability estimates
allow the sum over the boundary indices. This completes the proof.
\end{proof}

