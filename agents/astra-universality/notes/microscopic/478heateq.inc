
\section{The heat equation in the distance between groups}
\label{sec:heatprice}

In a limit of the stationary profiles of
Lemma~\ref{stat5} the distance between two groups can now be
replaced exactly by a Gaussian variation of the prices of one
group. We derive the heat equation giving this replacement.
Compare the finite-sample price change in
\citet[Theorem 22.1 and Proposition 22.4]{AP}.

Use the row $X_0$ in Lemma~\ref{stat5}. At any subsequential
limit $X$ of the interpolations of
\[
              X_0(i)/s\quad\text{at }i/s^2,\qquad s=n^{1/3},
\]
we have stationary increments, mean zero and $X(0)=0$. These
limits exist by Theorem~\ref{fifthcompact} with the reflection
removed, and the increments on bounded intervals are bounded
in second moment by \eqref{sta2}. Write
\begin{equation}\label{heatcoefficient}
                  D=m^2+2(q^+-q^-) .
\end{equation}

\begin{theorem}\label{heateq}
Take two nonempty finite lists of real positions with every
position in the first at most every position in the second.
Use arbitrary real offers $p_i$ and write
\[
    L=\max_{i\in A}(p_i+X(x_i)),\qquad
    R_d=\max_{i\in B}(p_i+X(x_i+d)),\qquad d\ge0.
\]
For an independent standard normal $Z$ and $h>0$ set
\[
                   F(d,h)=\E\max(L,R_d+\sqrt h\,Z).
\]
Then $D\ge0$ and
\begin{equation}\label{heatlag}
                \partial_d F=D\partial_h F,\qquad
                 F(d,h)=F(0,h+Dd).
\end{equation}
Every limit $X$ has the law of two-sided Brownian motion of
variance rate $D$, allowing the zero process for $D=0$.
\end{theorem}

\subsection{One station before rescaling}

We give the translation identity for several starting offers.
Use a finite ordinary problem of duration $N$ with terminal $a$
as in the proof of Lemma~\ref{stat5}. Temporarily write
$\Delta_a$ for the difference of the two centered group outputs
and $\Delta_a^-$ for the same difference with the second group
moved one station to the left, keeping the initial offers.
Take the initial gap at least two. Use
\[
      f_h(x)=\E(x-\sqrt h\, Z)^+,\qquad
      \Psi(x)=s^2 f_h(x/s),\qquad
      g=\Psi',\qquad \phi=\Psi'' .
\]
In particular $g$ is bounded by $s$, $\phi(x)$ is the
$N(0,h)$ density at $x/s$, and $\Lip(\phi)\le C_h/s$.

Apply the translation proof of \eqref{transport} on the full
problem to the form $g(M_A-M_B)\dd M_B$, using the centered
group values. Its area derivative is $\phi(M_A-M_B)$ times
the output Jacobian. The proof there applies unchanged: the
coordinates being moved are in the same order, each output
is obtained by the same propagation with a finite aggregation
at its initial stations, and the mixed and triangle calculations
are integrable by Lemma~\ref{rootmass}. At the initial row the
whole first group has moved before any of the second group
moves. Its new value is the old value for the group moved one
station to the right plus $m$. During the subsequent moves
integrate with that value held fixed. Translating both groups
back one station in the law gives exactly
\begin{equation}\label{initialI}
        I_0=\E[\Psi(\Delta_{a-1}^-+m)-\Psi(\Delta_{a-1})] .
\end{equation}
In particular the centering term applies to every member of
the moving group, even with unequal offers.


At the terminal row average over the interval of terminals in
\eqref{pinmean} and over $N$. We get, for every fixed finite
configuration and fixed $s,h$,
\begin{equation}\label{terminalI}
                  I_N=m\,\E g(\Delta_{a-1})+o_T(1)
\end{equation}
in the average, as the lower duration $T$ of that interval
tends to infinity. Indeed the two groups are ordered, so by
path exchange the gap lies between $\Delta_a$ and
$\Delta_{a-1}$ throughout the movement of the spike.
For sums the ordered two-by-two minor persists on adding the
weighted rows in each group, and for maxima use the same
crossing argument with the maximizing starts. Freeze the
integrand at $g(\Delta_{a-1})$ as in \eqref{endbound}.
The gap is nonincreasing in $a$. Its total variation over the
averaging interval with one extra station is bounded in second
norm for these fixed starts and prices, by \eqref{actualgap}
at the two extreme terminals. Indeed subtract a common
single-start value at each terminal before aggregating over
the finite list. The supremum of the absolute centered second
output has second norm $O(T^{1/3})$ by Lemma~\ref{fivereg}.
The total variation of this output on a single spike move is
at most the absolute difference of the two neighboring outputs
plus $|m|+2\log2$. Hence the average freezing error is
$O_{s,h}(T^{1/3}/w(T))$ with constants depending also on the
fixed configuration. For the frozen contribution use summation
by parts as in \eqref{endbound}, with the endpoint terms using
$|g|\le s$. This proves \eqref{terminalI}.

Pass to the subsequence giving the row of Lemma~\ref{stat5}.
For any fixed list and prices write now $\Delta,\Delta^-$ for
the group differences in that row with the original aggregation
and the indicated positions. The averages in
\eqref{initialI}--\eqref{terminalI} have the corresponding
limits by \eqref{pinmean}, since $\Psi$ has at most linear
growth for fixed $s$, and shifting the terminal interval by
one does not change the limiting law. The right side for the
two area terms uses the shorter experiment of duration $N-1$
and terminal $a-1$, as in Section~\ref{sec:rawexchange}.
Its ordinary gap tends in law to the same $\Delta$, since
the change of the averaging set has vanishing relative size.

Now let $s\to\infty$ and use lattice positions in a fixed
multiple of $[-s^2,s^2]$, with the separation between groups
at least $\delta s^2$ for fixed $\delta>0$. Their offers may
be arbitrary, and their number is bounded. Theorem~\ref{exchangeactual}
shows that the limit of $I_N-I_0$ from the two area integrals is
\[
                    (q^+-q^-)\E\phi(\Delta)+o_s(1).
\]
Here this notation refers to the limiting average for each $s$,
with error tending to zero uniformly under the stated restrictions.
Indeed if uniformity failed one could choose the finite problems
arbitrarily far out for each fixed $s$ on the violating sequence,
with windows enlarged by a fixed factor and with
\eqref{startaspect} bounded in terms of $\delta$. This would
violate \eqref{exchformula}, applied to the modified gaps
and the bounded tests divided by $1+\|\phi\|_\infty$.
The sign is the one in \eqref{transport}: the triangle area
is subtracted from the square area.

Use Taylor's formula for the shift by $m$ in \eqref{initialI}.
The remainder costs at most $C_{m,h}/s$. In its quadratic term
we can replace $\phi(\Delta^-)$ by $\phi(\Delta)$ in expectation
up to $O(1/s)$ by \eqref{sta2}, since the change of the second
aggregate is bounded by the largest of a fixed number of
single-step increments. We obtain
\begin{equation}\label{stationform}
  \E[\Psi(\Delta)-\Psi(\Delta^-)]
      =\frac D2\E\phi(\Delta)
           +m\,\E[g(\Delta^-)-g(\Delta)]+o_s(1).
\end{equation}
The first derivative term need not be estimated one step at
a time.


\subsection{Replacing a distance by a price}

\begin{proof}[Proof of Theorem~\ref{heateq}]
Use nearest stations to $s^2 x_i$ and offers $s p_i$.
For $0<d_0<d_1$ move the second group by every integer
from $\lfloor s^2 d_0\rfloor+1$ to $\lfloor s^2 d_1\rfloor$.
These problems have separation at least $d_0 s^2/2$.
Sum \eqref{stationform} and divide by $s^2$. The term with
$g$ telescopes and costs at most $2|m|/s$. Along the given
subsequence we get
\begin{equation}\label{heatint}
 \E[f_h(L-R_{d_1})-f_h(L-R_{d_0})]
              =\tfrac D2\int_{d_0}^{d_1}
                            \E f_h''(L-R_d)\dd d .
\end{equation}
Indeed aggregating a fixed group by a logarithmic sum instead
of a maximum changes the normalized gap by $O(1/s)$. At both
ends the expectations pass by the second moment bound on
increments. In the Riemann sums the integrands are bounded,
and convergence holds on every converging sequence of
displacements by tightness in the continuous topology.
Continuity and the same moment bound extend \eqref{heatint}
to $d_0=0$.

With one position at zero in each group and zero prices the
left side from zero is nonnegative by Jensen's inequality.
The integral of the Gaussian density is strictly positive.
Thus $D\ge0$. By stationarity of increments and centering,
$\E R_d$ is independent of $d$, and
\[
             F(d,h)=\E R_d+\E f_h(L-R_d).
\]
Differentiating the Gaussian integral gives
$\partial_h f_h=f_h''/2$, bounded uniformly for $h$ on compact
subintervals of $(0,\infty)$. This and \eqref{heatint} give the
first equality of \eqref{heatlag}, with continuous derivatives
for $d>0$. Integrate on the line from $(0,h+Dd)$ to $(d,h)$.
Taking $h\downarrow0$ by the first moment of the Gaussian
proves the exact replacement also without initial smoothing.

Apply the replacement to the gap between two successive
positions, using the list in which that gap has been set to
zero. It gives the same expected maximum if the gap is closed
and an independent normal price of variance $D$ times its
length is added to every offer on its right. Condition on
previous prices and repeat until all positions coincide.
The common remaining process value has mean zero. Thus for
every list the expected maximum equals that for two-sided
Brownian motion of variance rate $D$, since these are its
independent increments after subtracting its value at the
first position. To recover the law add the position zero with
variable price $c$. The right derivative of the expected
maximum in $c$ is the probability that all the other offers
are at most $c$, by the difference quotient bounded by one.
Arbitrary prices give all the joint distribution functions.
This proves the theorem.
\end{proof}

