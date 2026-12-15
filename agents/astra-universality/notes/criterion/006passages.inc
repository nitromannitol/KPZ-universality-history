
\section*{Two local passage experiments}\label{sec:experiments}

\step{A finite test of (N)}
Use generating coordinates, constructed below. Each cell supplies
the rewards of one local update. On an edge model the cells may
equally be single edges, grouped by their incident station when
testing an update. Index the elementary choices by $i$, the
displacement of a choice by $d_i$, its score by $g_i$. Use costs
with a minus sign. In a rule paid at arrivals read the choices
backwards, keeping the displacements in their original orientation.
For any nonzero direction $d$ put
\begin{equation}\label{onelimit}
 b(d)=\inf\{q(d): q\text{ linear},\
          \bigoplus_i[g_i-q(d_i)]\le0\ \text{almost surely}\},
 \qquad \inf\varnothing=+\infty.
\end{equation}
Thus the planes being minimized are the ones which no single update
can raise. In continuous time include all local updates, with
waiting and free running between events. A positive gain at zero
displacement already leaves no such plane.

On the lattice stop at the first station at graph distance $h$
from the origin. Use distance on the underlying unoriented lattice.
Write $D_h$ for the set of possible stops, $K_h(y)$ for the score
to $y$ with this stopping rule. For directed paths take the origin
at the paying end, with $y$ recording net forward displacement
in either convention. The following test uses one finite product of
the law whenever a witness exists:
\begin{equation}\label{oneblock}
 b(d)=+\infty\quad\text{or}\quad
 \exists\,h\in\N_{\ge1},\ 0<\lambda\le1,\ p\text{ linear},\
 p(d)=b(d),\quad
 \sum_{y\in D_h}\E e^{\lambda(K_h(y)-p(y))}<1 .
\end{equation}
Only the value of $p$ along $d$ is prescribed. Requiring $p$
itself to be an upper plane in \eqref{onelimit} can spoil the
test away from a saturated cone.

\begin{proposition}\label{prop:oneblock}
For the elementary rules above under (T), test \eqref{oneblock}
is equivalent to (N) in the range of directions requested.
For reversible edges one can test just the diagonal in either
formulation. The statement about reversible edges also holds
without (T) in the plane. For directed pairs with an absolute
exponential moment this equivalence needs no association or
balance. For a common reward it needs no sixth-power bound.
\end{proposition}

Here are the precise conventions for (N). Use a fixed bounded
neighborhood of radius $l$ in maximum norm in generating coordinates
around each end. Keep all cell inputs there, including cells incident
on its boundary. Write $G^{[l]}$ for the essential supremum of the
original score conditional on these inputs. The condition is
\[
 \exists\,\epsilon>0\quad\forall\text{ sufficiently large fixed } l,
 \qquad \lim_{n\to\infty}\PP\{G^{[l]}-G>\epsilon n\}=1.
\]
Test at displacement $nd$ rounded to the lattice. Require a feasible
original connection in this event. Changing the norm or making bounded
adjustments to the neighborhoods makes no difference by inclusion.
Only the conditional supremum and the ordinary experiment enter,
both determined by the input law. No limiting shape need be given.

\begin{proof}
For the directed lattice set $d=(v,1)$ in generating coordinates.
In \eqref{onelimit}, writing $q(x,t)=ct-mx$ gives $c\ge C(m)$
in \eqref{ceiling}, hence $b(d)=s(v)$. Stopping uses exactly $h$
steps, so \eqref{oneblock} is \eqref{law} with $p(x,t)=s(v)t-m(x-tv)$.
For fixed $l$ the conditional best score divided by $n$ still tends
to $s(v)$ in probability. Indeed for finite upper endpoints use the
deterministic upper bound of Lemma~\ref{support} and take fixed
initial and final words of length $2l+4$ going into the free part.
Their payments are bounded in probability, and on the middle block
apply the construction of that lemma. A bounded change in displacement
there is absorbed by rounding. An unbounded upper endpoint gives
infinite conditional supremum by prescribing one path using that step
away from both ends. These statements hold for either aggregation.
Theorem~\ref{faces} proves the assertion for the pair law.

For a common reward subtract the two linear bonuses. The unbounded
upper case is already covered. Under (T) the negative part has
finite second moment by the escape test below. When the upper
endpoint $b_*$ is finite, the proof of \eqref{mgflayer} uses
just this second moment. For maxima, the first-order limit in the
interior and the cone test follow from
\citet[Theorem 2.10 and Remark 2.11]{GRS} as in
\citet[Section 41.3]{M}. The expectation at every rational
direction is bounded above by the limiting value times the length
by concatenation, including the axes with their single-path means.
Thus the support-line proof of \eqref{law} works unchanged. For
sums take $p$ tangent to the best entropy value
$b_* -v\log v-(1-v)\log(1-v)$, as a homogeneous function of the two
coordinates. At $h=1,\lambda=1$ the sum in \eqref{oneblock}
is $\E e^{\eta-b_*}$, strictly below one for every nonconstant law.
Iteration gives a linear gap in probability by Markov's inequality.
For a constant law neither test passes, by the binomial calculation
in Lemma~\ref{support} and the iteration of \eqref{law}.
The continuous event rules have infinite conditional supremum
by taking the repeated profitable visits in the proof below in
the middle of the time interval, clear of both collars. On the
lanes one can wait at each end. On the line the straight trial
can ignore all other marks. This proves the assertion for them.
