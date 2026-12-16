
\subsection*{Checking the kernel tests}

\begin{proposition}\label{prop:kpair}
\proved For two directed steps of displacements zero and one,
with an arbitrary i.i.d.\ real pair at each departure or at
each arrival, \textup{(S,I)} hold for maxima and sums.
Test \textup{($\mathrm T_0$)} is precisely \eqref{pairtail} below. Subject
to this test, \textup{(N)} is precisely the finite test
\eqref{oneblock}, with the reduction for the two temperatures
in Theorem~\ref{thm:allpairs}. This includes the exclusions
at the critical atom and at a conserved mean velocity.
\end{proposition}
\begin{proof}
Use the two bands $K(x,x+j)$, $j=0,1$, one factor per
step-count layer. Two finite strictly crossed entries are
impossible. The rows at departure are independent. With payment
at arrival only adjacent rows share an input. The multiplication
is exactly the recursion. No sign of the dependence within a
pair is used. In particular both the order and independence
conditions include beta.

More generally for bounded propagation on $\Z$ and finite
spatial dependence of the rows, take a fair choice of the
aggregate over the row or column at zero, say $Z$. Then
\textup{($\mathrm T_0$)} is exactly
\begin{equation}\label{zbounded}
        \E (Z^+)^5<\infty,\qquad u^5\PP(Z<-u)\longrightarrow0\,.
\end{equation}
Indeed for all large $i$ the aggregates at $L_i$ include the
whole support. For either a positive exceedance or an absolute
exceedance at threshold $h_i$ of probability $p_i$ in the coin
experiment, the probability somewhere in the interval, using
both orientations, is between $c\min(L_i p_i,1)$ and $C L_i p_i$.
Use the more likely orientation on a fixed spaced sublattice
for the lower bound. For the positive bulk test
the full aggregate on the square dominates the row aggregates
in the middle half and is at most the largest row aggregate
plus $\log(2L_i+1)$. The analogous bounds hold for columns.
Apply \eqref{kwindow}, Lemma~\ref{lem:positivebulk} and dyadic
summation.
For the pair, the two aggregates are within $\log 2$ of the
maxima of the two outgoing and two incoming rewards. The latter
use an independently resampled coordinate at the unpaid end,
giving \eqref{pairtail}.

Under this test the linear upper bound follows from the first
step of the proof of Theorem~\ref{thm:allpairs}. A lower bound
in probability at each interior speed follows from the
bounded-cost connections of Lemma~\ref{lem:cones}, making
both endpoints anchors with probability arbitrarily close to
one by choosing the cost bound. Thus Theorem~\ref{thm:kshape}
applies. The best rate $s(v)$ of that theorem equals
\eqref{ceiling} by Lemma~\ref{support}, also valid with either
rounding and without moment assumptions by its proof. That
theorem on pairs proves the asserted strict gap test. For the
beta weights $(\log B,\log(1-B))$ the tilted mass
$B+e^m(1-B)$ is constant only for $m=0$ if $B$ is nonconstant.
The excluded velocity for logarithmic sums is therefore
$\E(1-B)$ even when the shape has strictly negative second
derivative there.
\end{proof}

\begin{proposition}[A whole row as one factor]\label{prop:horiz}
\proved Let $\eta_{j,t}$ be i.i.d.\ real vertex rewards. On $\Z$
take
\begin{equation}\label{rowread}
       K_t(x,y)=\sum_{j=x}^y\eta_{j,t}\quad(y\ge x),
       \qquad K_t(x,y)=-\infty\quad(y<x).
\end{equation}
For either product \textup{(S,I)} hold and \textup{($\mathrm T_0$)} is exactly
\begin{equation}\label{horiztests}
    \E(\eta^+)^5<\infty,\qquad u^5\PP(\eta<-u)\longrightarrow0\,.
\end{equation}
At $v>0$ subject to these tests, \textup{(N)} has the same
decision as in the two-band representation at speed $v/(1+v)$.
For nonconstant rewards the field conclusion is equivalent to
\textup{(N,$\mathrm T_0$)} and finite strictly negative second derivative
of the step-count shape at this speed, with the derivative
condition automatic under $\PP(\eta>u)=O(u^{-6})$.
\end{proposition}
\begin{proof}
The two finite crossed row sums have the same total as the
uncrossed sums. Restrictions to disjoint intervals are independent.
Put $h=h_i$, $L=L_i$. Since a path can stay put, the positive
test \eqref{kpositive} includes each $\eta_{j,t}$, $|j|\le L$. Independence gives
the positive moment by the proof of \eqref{zbounded}. Conversely
both
the bulk score in \eqref{kpositive} and each row or column
aggregate in \eqref{kwindow} are at most
$2\log(2L+1)+\sum_{|j|\le2L}\eta_{j,t}^+$. For already finite
first moment the probability of exceeding $h$ is at most
\begin{equation}\label{horbound}
        (4L+1)\PP(\eta>h/64)+O(h^{-10})\,.
\end{equation}
Indeed truncate each summand to zero above $h/64$ and use
exponential Markov with $\theta=12\log h/h$. The log moment
of the sum is at most
$(4L+1)\theta h^{12/64}\E\eta^+=o(1)$ by the mean value
theorem. This proves sufficiency for the positive series and
also the equivalence of the weak positive tests, since a weak
fifth tail already implies a finite first moment.

Each row and column contains its diagonal payment, so the
negative test follows from the second part of \eqref{horiztests}.
Conversely under just the weak test we now have finite positive
first moment. For $|j|\le L$ count $\eta_{j,t}<-2h$ when the
sum of all other positive parts on $[-2L,2L]$ is below $h/2$.
This gives a row below $-h$ for large $i$. The expected count
is at least $L\PP(\eta<-2h)$ by independence and Markov's
inequality. Its second moment is bounded above by that of
the count without the sum restriction. Cauchy--Schwarz yields
a probability at least $c\min(1,L\PP(\eta<-2h))$ and hence
the necessary weak negative test.

A product from $(x,s)$ to $(y,t)$ counts each up-right path
between $(x,s+1)$ and $(y,t)$ exactly once, paying both ends.
In step-count coordinates the time indices become $x+s+1$
and $y+t$. At a typical prescribed displacement the duration
is $(1+v)n+O(1)$ and only the extra initial payment has to
be removed. The first-order proof of Theorem~\ref{thm:kshape}
is unchanged for any bounded rounding error, both in the
crossing argument and in constructing the upper trial.
The finite-endpoint support bound is also the same after
multiplying rates by $1+v$. Indeed with upper endpoint $c_0$
the best score on $m$ rows with displacement $j$ is
$(m+j)c_0$ plus, for sums, $\log\binom{j+m-1}{m-1}$, by
requiring every involved vertex near its upper endpoint.
An unbounded upper endpoint gives infinity. This proves the
assertion on (N).

For field convergence in either direction the weak tests
already make all extra endpoint payments negligible by a union
bound over $O(n^{5/3})$ sites. From convergence for \eqref{rowread}
they follow by Theorem~\ref{thm:kend} and the weak calculations
above. The linear change of coordinates, using size $(1+v)n$
in step-count time, changes the scaled times by $O(n^{-1/3})$
and divides the unnormalized transverse coordinate in scaled
units by $(1+v)^{5/3}$. Pull back the plane and multiply the
step-count height unit by $(1+v)^{1/3}$. The inverse change
uses the same grid, up to the specified unit shift. The compact
modulus in the converging coordinate system takes care of all
rounding. The characterization now follows from
\citet[Theorems 51.1 and 66.2 and the homogeneous theorem]{M},
with saturation excluded by Proposition~\ref{prop:rate}.
\end{proof}

\begin{remark}[Why the unrestricted free score fails]
For rate-one exponentials the unrestricted best row score in
\eqref{rowread} is infinite almost surely. Compact convergence
for maxima already follows from \citet[Theorem 13.8(2)]{DV}.
Even subtracting $d(y-x)$ for any fixed real $d$ cannot always
give a necessary test. Take a positive reward with tail $u^{-6}$
for $u\ge1$. A payment above $2u$ in the first
$\lfloor u/(1+|d|)\rfloor$ positions gives a free score above
$u$ after the subtraction. Its probability is at least
$c_d u^{-5}$ for all large $u$ by independence. This defeats
even the weak fifth tail, although the field converges by
Proposition~\ref{prop:horiz}. Staying on the other rows gives
the same obstruction for every fixed positive power.
\end{remark}
