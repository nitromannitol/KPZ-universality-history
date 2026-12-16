\section*{Products and the two tests}\label{sec:kernels}

Assume all the quantities used in the tests are measurable and
every product entry is below $+\infty$. At real spatial arguments
require the uniform conclusion over all points, using interpolation
only in discrete coordinates. On a grid interpolate affinely in
each physical coordinate, setting missing entries to zero for
interpolation only. For any fixed compact in the scaled open time
domain all its grid entries must be real with probability tending to one.
An interior velocity allows failure of any specified connection with
probability tending to zero. In (I), restrict \emph{both} indices of
a factor to each of finitely many intervals of length at most $C R$
separated by at least $R$. Require a coupling of these restrictions
to independent copies with uniform error at most $R^{-k}$ except
with probability at most $C_{k,l,C}R^{-k}$, for every $k,C\ge1$, where
$l$ is the number of intervals. Missing entries must match.
No independence of distant entire rows is imposed.

\begin{proposition}\label{prop:rate}
\proved The order in \textup{(S)} passes to every product.
With the convergence on page one, $f(v)$ exists and \textup{(N)}
holds. It suffices to have tight local oscillations with
continuous limits and a one-point limit of unbounded upper
support at the central point.
\end{proposition}

\begin{proof}
Our sign is the inverse Monge convention of
\citet[Section 2.1, (3)]{BKR}.
For maxima negate scores and use \citet[Definition 2.1 and Fact 2.4]{GGK}.
The argument also works for arbitrary suprema and missing entries.
Indeed choose two intermediate states approximating the crossed
scores. If the first state is smaller, uncross the second factor,
and if it is larger, uncross the first. Equality needs only
recombination. Infinite negative crossed sums need no proof.
For integrals apply the basic composition formula
\citep[Lemma 0.1, (0.4)]{Karlin} to $e^J,e^K$.
Each two by two minor is nonnegative, so its integral product
over ordered intermediate pairs is nonnegative. Exponentiating
the score inequality shows exactly why that sign is needed.

For the directed landscape the one-point upper support follows from
\citet[Definitions 1.2 and 10.1, Theorem 2.3]{DOV} and
\citet[Theorems 1.1 and 1.3, $\beta=2$]{RRV}.
The centered scores on both unit rectangles in the definition of
$b_m$ have oscillation $o_{\PP}(m^{1/3})$, including their union,
by the modulus. The centering differs there from $mb$ by $O(1)$.
With positive probability all those scores exceed $mb+m^{1/3}$
for each large enough $m$. Fix one such $m$. Then $b_m(v)>b$,
and $G_n/n\to b$ in probability proves (N).
\end{proof}

The formulation by products and the request for a fixed
observation of their law are due to A.~Bou-Rabee. There is no
dependence on the size of the experiment in the variable $X$.

\subsection*{An exact test for the effect of endpoints}

Since the two nonnegative terms in $X$ are independent, (T)
is precisely
\begin{equation}\label{ktests}
    u^{9/2}\PP(E(K)>u)\longrightarrow0\,,\qquad
                  \E[B(K)^{9/2}]<\infty\,.
\end{equation}
Indeed the clipped test asks that the positive part have finite
fifth moment and that the negative part have vanishing weak
fifth tail. For each lower bound restrict the subtracted term
to a fixed bounded interval of positive probability. The other
bounds follow by dropping that term. We get the same decision
by using a single factor and independently choosing the positive
term or the negative term with equal probabilities.

Call the first test in \eqref{ktests} the weak test.
We use scales only in the proof. Put $h_i=2^i$,
$L_i=\max(1,\lfloor\sqrt{h_i}/8\rfloor)$ and
\begin{align*}
 A_i^+(J,x)&=\bigoplus_{|y-x|\leq L_i} J(x,y)\,,
 &A_i^-(J,x)&=\bigoplus_{|y-x|\leq L_i} J(y,x)\,,\\
 M_i^K&=\sup_{|x|\leq L_i,\ \sigma=\pm}|A_i^\sigma(K,x)|\,.
\end{align*}
Use $|-\infty|=+\infty$. We prove that the weak test is
equivalent to
\begin{equation}\label{kwindow}
       \frac{h_i^5}{L_i}\PP(M_i^K>h_i)\longrightarrow0\,.
\end{equation}
The division by length counts a large score once even when
many starting points can use it. Unlike a fixed finite spatial
patch, the variable on page one uses the kernel on the line.

Use physical time $j$ and put $k=\lfloor(\log_2 n)/6\rfloor$.
Call a station $(x,j)$ \emph{ordinary for the product} at size $n$
if
\begin{equation}\label{ordinarykernel}
      |A_k^+(K_{j+1},x)|\vee |A_k^-(K_j,x)|\leq 2h_k\,.
\end{equation}
This depends on two factors near that station. We observe
the field on each compact in the open time domain of page one,
including all spatial positions on the line when using length.
The modulus in the next theorem counts nonreal scores at
the tested pairs as failures.

\begin{theorem}[Endpoints of a product]\label{thm:kend}
\proved Under \textup{(S,I)} at an interior velocity, tightness
with continuous limits in the units on page one forces the
weak test. In fact one may use just the two profiles to and
from fixed distant stations, with the same centering.
Conversely under the weak test any specified station is ordinary
with probability tending to one. For every fixed affine centering
the tight modulus on compact sets restricted to pairs of ordinary
stations is equivalent to the tight modulus on all pairs.
\end{theorem}

\begin{proof}
\step{Controlling long jumps by two nearby rows}
Write $L=L_i$ and $A=A_i^+$. In raw scores let
$J(x)=\bigoplus_y(K(x,y)+F(y))$. Suppose that at
$z_-\in[x-2L/3,x-L/3]$ and $z_+\in[x+L/3,x+2L/3]$ the
restricted row aggregates over $|w-z_\pm|\leq L/4$ are both
at least $-B$, $B\ge0$. Then
\begin{equation}\label{ktwo}
\begin{split}
 A(K,x)+\inf_{|y-x|\leq L} F(y)
 &\leq J(x)\\
 &\leq A(K,x)+\log 3+
 \max\Big\{\sup_{|y-x|\leq L} F(y),B+J(z_-),B+J(z_+)\Big\}.
\end{split}
\end{equation}
Use this when $F$ is bounded in the indicated interval and both
neighboring scores are real. For $y>x+L$ and $|w-z_+|\leq L/4$,
\[
 K(x,y)+K(z_+,w)\leq K(x,w)+K(z_+,y)\,.
\]
Aggregate in $w$ first, then add $F(y)$ and aggregate on this
right tail. It contributes at most $A(K,x)+B+J(z_+)$.
The left tail uses $z_-$. Combining three ranges gives the
upper bound, including in the log integral case. The lower
bound uses just the central interval. In particular $J(x)$
and $A(K,x)$ are real together if the product score is below
$+\infty$. Transposition proves the assertion for columns.
This comparison involves no propagation bound.

\step{A supply of finite neighboring scores}
For either orientation there are fixed $d,B<\infty$ for which
an aggregate on a row at zero over $|w|\leq d$ exceeds $-B$
with positive probability. Indeed a real product from a fixed
point with positive probability forces a nonempty row there,
of positive mass for an integral. Use monotone convergence
in $d$. Apply the same argument at the terminal point for
columns and use stationarity.

In any interval of length $R$ the probability of no such row
with threshold relaxed to $-B-1$ is $O_a(R^{-a})$ for every
$a>0$. To see this, use at the integer sites the test given by
the row aggregate plus $B+1/2$, clipped to $[0,1]$. Its mean is
positive, and the covariance between two such tests at distance
$l>4d+4$ is $O((1+l)^{-2})$ by (I). This uses the Lipschitz
bound one in uniform kernel distance, with missing entries
matched. On an interval of length $\sqrt R$ the probability
that all tests vanish is $O(R^{-1/2})$ by the variance bound
and Chebyshev's inequality. Place $\lceil 2a+2\rceil$ such
intervals in the large interval, separated by at least $3\sqrt R$.
Couple their restrictions enlarged by $d$ to independent copies
by (I) with parameter $2\sqrt R$. For all large $R$ a positive
test in a copy yields a row above $-B-1$ in the original on
the coupling event. Choose the error power larger than $2a+2$.
This proves the claim.

\step{A large row on a bounded interval}
Suppose first that the weak test holds. On the event of
suitable neighbors for \eqref{ktwo}, evaluate its upper
comparison with $F(y)=-(y-x)^2$. At the right tail,
$F(y)\leq -(y-z_+)^2$ and the corresponding inequality
holds on the left. Thus, for either $J=K,K^\top$,
\begin{equation}\label{paracomp}
 A_i^+(J,x)-L_i^2\le R_J(x)
 \le A_i^+(J,x)+B+\log3+\max(0,R_J(z_-),R_J(z_+))\,.
\end{equation}
The lower bound is by restriction. For all $|x|\le L_i$
we have the required neighbors except with probability
$O_a(L_i^{-a})$ for every $a$ by a fixed finite cover and
the preceding step. If $E(K)\le h_i/4$ then
$|R_J(z)|\le h_i/4+4L_i^2$ for $|z|\le 2L_i$. This proves
\eqref{kwindow} by \eqref{paracomp}.

\step{Recovering the parabola}
Assume \eqref{kwindow}. We first justify a change of constants.
For fixed $c,D>0$ and all large real $h$, except with probability
$o(h^{-9/2})$,
\begin{equation}\label{kbox}
      \left|\bigoplus_{|y-x|\le D\sqrt h}J(x,y)\right|
        \le ch\qquad(|x|\le D\sqrt h,\ J=K,K^\top).
\end{equation}
Take $i$ such that $\epsilon h/2<h_i\le\epsilon h$, with
$\epsilon$ small depending on $c,D$. On $|x|\le3D\sqrt h$
we may impose $|A_i^\pm|\le h_i$ and the two neighboring
bounds used in \eqref{ktwo}, by finitely many translates
and the preceding supply estimate. This gives the lower
bound by inclusion. For the right tail $x+L_i<y\le x+D\sqrt h$
use the right neighbor in \eqref{ktwo} to replace the row
by the row through $z_+$ at cost at most $h_i+B$. The interval
now lies to the right of $z_+$ and its far end is closer by
at least $L_i/3$. Aggregate its first $L_i$ using the bound
through $z_+$, and repeat for the remaining tail. The left
tail is treated using left neighbors. In total the upper bound
is at most
\[
       (4+6D\sqrt h/L_i)(h_i+B+\log3)\le ch
\]
for small enough fixed $\epsilon$ and large $h$. This proves
\eqref{kbox}, also for log integrals by partitioning the ranges.

For a fixed $D$, on $|x|\le D\sqrt h$ both $|R_J(x)|$ are at
most $h$, except with probability $o(h^{-9/2})$. For the lower
bound restrict to distance $\sqrt h/2$ using \eqref{kbox}
at $c=1/4$ and finitely many shifts. For the upper use the
central range of radius $\sqrt h$, then shells of radii
$2^j\sqrt h$ to $2^{j+1}\sqrt h$, $j\ge0$. At height $4^j h$
use \eqref{kbox} with radius twice its square root and $c=1/2$.
Each shell then contributes at most $-4^j h/2$.
The probabilities sum to $o(h^{-9/2})$, since the supremum
of the normalized error at all heights above $h$ tends to zero.
The log sum of the central term and these bounds is at most $h$
for large $h$. Finally use the same shells in $|x|$, with
$D=2$ and heights $4^j h$. The penalty $x^2$ absorbs all the
outer bounds. This proves the weak test.

\step{Necessity}
Use $n=h_i^3$ and a fixed space-time rectangle with interior
in the moving coordinates. Choose the common distant end later
than the whole rectangle and the common distant start earlier,
with positive scaled gaps. In all one-step recursions there
one may use \eqref{ktwo} in the two orientations at once, with
a fixed bound $B+1$, with probability tending to one. Indeed
cover by polynomially many intervals of length $L_i/30$ on
integer layers and use the preceding estimate. The raw scores
in each comparison of the same profile differ by $o_{\PP}(h_i)$
uniformly. This follows from the compact modulus since physical
spatial distances are $O(L_i)$, time differences are at most one
and the affine errors are $O(1+L_i)=o(h_i)$. Hence the maximum
of $|A_i^\pm|$ on the rectangle is $o_{\PP}(h_i)$.

Pack $N_i\asymp h_i^5/L_i$ translates of the trial in this
rectangle, spacing centers on the same layer by $10L_i$.
Their restrictions have radii $2L_i$. Test each by
\[
       Z=\min\{1,(2 M_i^K/h_i-1)^+\}\,.
\]
The maximum of these tests tends to zero in probability and,
in fact, they all vanish with probability tending to one.
For distinct trials the covariances are $O_a(L_i^{-a})$ for
every $a$, by independence across times and (I) within each
time, with the same Lipschitz argument. The sum has mean
$\mu_i=N_i\E Z$ and variance at most $\mu_i+o(1)$.
Cauchy--Schwarz bounds its probability of being positive below
by $\mu_i^2/(\mu_i^2+\mu_i+o(1))$ whenever $\mu_i>0$.
Consequently $\mu_i\to0$. This proves \eqref{kwindow}.

\step{Sufficiency for the modulus}
Fix $\epsilon>0$, set $i=\lfloor\log_2(\epsilon n^{1/3})\rfloor$
and $L=L_i$. In any fixed enlarged compact set of possible
endpoints all the following events hold together with probability
tending to one.
\begin{enumerate}
\item At every station the two aggregates at index $i$ lie
in $[-h_i,h_i]$. Use $O(n^{5/3}/L)$ translates of the trial
and the weak test.
\item In each interval $[x-2L/3,x-L/3]$ and
$[x+L/3,x+2L/3]$ there is an ordinary station at the time
of $x$. Use a mesh of spacing $\lfloor L/40\rfloor$. Every
such interval contains four consecutive mesh points. For
each group of four use (I) on the two relevant layers with
parameter $L/100$, since $L_k=O(n^{1/12})=o(L)$.
Failure at all four points costs at most
\[
   \big(2\PP(M_k^K>h_k)\big)^4+O(n^{-4})
          =o(n^{-4\cdot3/4})+O(n^{-4})\,.
\]
Indeed the independent copies must fail with the smaller
threshold $h_k$. There are $O(n^{5/3})$ groups to check.
The same single-point bound proves the assertion on a specified
station. At an ordinary neighbor the restricted aggregate
of radius $L/4$ is at least $-2h_k$ by monotonicity.
\item For each $(x,j)$ in each time direction, one of the
layers at distances $2,4,6,8$ consists entirely of ordinary
stations in $[x-9L,x+9L]$. Use all integer centers and radius
$10L$ to cover arbitrary centers. Failure at one layer costs
\[
 C(L/L_k)\PP(M_k^K>h_k)=o(Lh_k^{-5})=o(n^{-2/3})
\]
by covering the interval and using both orientations.
At the four candidate layers the pairs of factors are disjoint.
Their fourth power bound suffices over $O(n^{5/3})$ choices.
\end{enumerate}
Enlarge the compact slightly to allow all comparisons. Its
physical area is $O(n^{5/3})$ and all the indicated translations
shrink to zero in scaled coordinates.

First keep an ordinary initial station and compare an arbitrary
final station to ordinary ones by the column version of
\eqref{ktwo}. Begin on the entirely ordinary layer from item 3
before the final time. Proceed towards the final time one step
at a time, reducing the interval radius by $L$ at each step.
In \eqref{ktwo} the two neighboring values use ordinary stations
on the current layer and the same initial point. They are
therefore available without induction. The central term uses
the preceding layer. This proves reality and bounds the score
between the extrema of ordinary scores used, up to
$8(h_i+2h_k+\log 3)$ in raw units. Now the final station may
be arbitrary. Apply the row comparison starting from an entirely
ordinary layer after the initial time and working backwards.
We have trapped the centered scaled score between values at
ordinary pairs within $O((L+1)n^{-2/3})$ of its arguments, up
to error at most $16\epsilon+o(1)$ in units of $n^{1/3}$, including
the change in centering. This is simultaneous over the compact.
A tight modulus on ordinary pairs therefore gives a tight modulus
everywhere by first fixing $\epsilon$ and then decreasing it
to zero. Interpolation uses only additional grid neighbors.
The reverse implication is immediate.
\end{proof}

