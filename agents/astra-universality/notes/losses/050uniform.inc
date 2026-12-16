
\section{Uniform estimates at growing floors}\label{luniform}

Fix $v$ with $f(v)<s(v)$. By Proposition~\ref{lstrict}
all prices supporting $v$ have just this contact. By
compactness, choose a compact interval of prices containing
these supports in its interior, and successive fixed
enlargements, so that all contacts stay in a compact
subset of the interior with uniform strict gap. This
holds at $B=\infty$ and at all sufficiently large finite
floors by closedness and convergence of both rates.
Work on these intervals with the usual allowance of a
fixed margin. For finite floors we may already use P,
Theorem~1, separately for each law.

\begin{proposition}\label{lgradient}
\proved There are $C,\alpha>0$ such that for all large
$B$ including infinity and contacts $v_i$ at prices $m_i$
in the indicated interval,
\[
                   |m_1-m_2|\le C|v_1-v_2|^\alpha .
\]
\end{proposition}
\begin{proof}
First work with $B\le t^{\xi/2}$. In addition to
Lemma~\ref{learly} we need the uniform estimate
\begin{equation}\label{lvol}
                       t\le C W_t S_t^2 .
\end{equation}

\step{The variance estimate}
We give the required changes to P, Proposition~1.2.
Use the same moving tube for the free value, since its
confinement follows from M, Sections~4--5. Choose a compact
neighborhood $J\subset(0,1)$ of the limiting contacts,
with $s\ge f_\infty+8\delta$ there for some $\delta>0$.
For all $j/L\in J$ at a sufficiently large fixed $L$,
the probability of
\[
       G_{B,L}(j)>L(f_B(j/L)+2\delta)
\]
is bounded below uniformly at large $B$, where
$G_{B,L}(j)$ denotes the point score. Indeed use the
original law for the success event with $f_\infty+3\delta$
on the right. Use the original upper rate at a limiting
velocity and a final short extension in which both step
types are affordable, exactly as in P, proof of
Proposition~1.2. There are then only finitely many tests.
Increase the minimum floor using uniform convergence on $J$.

In the list estimate replace the full shape by
$g_B(y)=\inf_{|u|\le M}(P_B(u)-uy)$ with $M$ fixed large
enough to include the prices of $J$ and a neighborhood
of all the prices used. This agrees with $f_B$ on $J$.
The deficit $P_B(m)-m y-g_B(y)$ is bounded below by a
positive constant off $J$, since equality in the limit
at an interior price of $[-M,M]$ would force a contact.
In place of the absolute errors in P use only
\[
                     D_i=(G_i/L-g_B(j_i/L))^+ .
\]
At a fixed list these are independent and, by
\eqref{lmgf} at minimizing prices for $g_B$, for
$\lambda=(\log L)^{3/2}$,
\[
       \log\E e^{\lambda D_i}
          \le\log 2+C\lambda L^{-1/4}+C\lambda^2 L^{-1/2}.
\]
This proves the same $o_L(1)$ bound per block on the
expected maximum of the sum over lists. Only an upper
bound on the short final score is needed, supplied by
\eqref{ltop} with a union over starting stations. The
mean lower bound on the free score is \eqref{lrate}.
Thus the proof of P, (1.5), applies, with $g_B$ for
the deficit and the original $f_B$ on $J$ for the
excess test. The singleton windows, multiplicity bound
and conditional projections of P, Section~1, now give
\eqref{lvol}. Every probability used for raising a
crossing here is at the single length $L$.

\step{Transfer to all floors}
The estimates of Lemma~\ref{learly} and \eqref{lvol}
give M, (13.1), for $B\le T^{\xi/40}$. Specifically
use lengths from $T^{1/10}$ to $T$ in that proof.
M, Proposition~11.1, on this interval uses just the
preceding height, width and tail estimates, including
\eqref{lslow} at perturbed prices, and the order argument
on one free profile as in P, Section~2. The estimates
at fixed multiples of all these lengths still have
$B=o(t^\xi)$. In particular the arbitrarily small
fixed factor in the window test of M, Lemma~9.1,
is allowed. The proof of (13.1) now gives
$S_T/W_T\le C T^{-\alpha}$ with a common $\alpha>0$.

At the midpoint price of $m_1<m_2$ use these scales
at floor $\min(B,T^{\xi/40})$. By Proposition~\ref{lpower}
the change of the deficit on the sublevel defining the
width is $O(T^{-3})$. This sublevel stays in the interior
uniformly by the contact margin and compactness.
The midpoint deficit at the original floor is at least
$(m_2-m_1)\dist(y,[v_1,v_2])/2$ by the two supporting
lines. Thus $W_T\le T|v_1-v_2|+8 S_T/(m_2-m_1)$.
Take $T=\lfloor1/|v_1-v_2|\rfloor$ for small positive
separation and let $T\to\infty$ for zero separation.
Since $W_T\ge c S_T$ and \eqref{lvol} give
$W_T\ge c T^{1/3}$, this proves the result.
\end{proof}

\begin{lemma}\label{llong}
\proved For some $\zeta>0$, at a large finite floor $B$
consider a box of diameter $\exp(B^\zeta)$ and all chords
of duration at least $B^8$ with a supporting price in
the indicated interval. Except with probability at most
$C e^{-c B^\zeta}$ the following hold for all maximizing
paths, or on a family of mass fraction at least
$1-C e^{-c B^\zeta}$ for each sum.
\begin{enumerate}
\item All subarcs of length at least $B^8$ have velocities
in a common compact interior interval and supporting
prices in a fixed enlargement.
\item No step at time distance at least $2B^8$ from
the ends uses a reward at most $-B$.
\end{enumerate}
Moreover $0\le P_B-P_\infty\le C e^{-c B^\zeta}$.
\end{lemma}
\begin{proof}
In Proposition~\ref{lpower} take the box of this lemma
and halve the parent length at every reduction, allowing
child lengths at least a quarter of the parent length.
The probability bounds still hold after all unions by
taking $\zeta$ sufficiently small, since the minimum
tested scale is $B^{1/3}$. In \eqref{lchild} the deficit
of the child at the parent price is now at most
$C d^{-\nu}$, by using item 1 of Lemma~\ref{lsim} at a
support of the child, which is in a compact interior
velocity interval by \eqref{lcontact}. If a support at
the child exceeds the parent label $m$ by $r>0$, take
contacts $u,u'$ at $m+r/2,m+3r/4$. First truncate $r$
to the remaining fixed price margin. By
Proposition~\ref{lgradient} and the order of contacts,
$y-u\ge u'-u\ge c r^{1/\alpha}$. Thus
$\psi_{B,m}(y)\ge r(y-u)/2\ge c r^{1+1/\alpha}$ by
the support at $u$. Use the reflected argument for
a smaller label. Each change is therefore at most
$C d^{-\nu\alpha/(1+\alpha)}$ and the sum through
all reductions is $o(1)$. This justifies staying in
the enlargement by induction.

For an arbitrary subarc of length at least $B^8$ use
nested intervals containing it, stopping exactly there.
For the step test use the final descent of
Proposition~\ref{lpower}, adjusting both ends at each
halving and stopping at duration comparable to $B^{1/2}$.
These are the two assertions. To compare pressures take
$n=\lfloor \exp(B^\zeta)/2\rfloor$ and round a contact
at the lower floor. By Proposition~\ref{lgradient}
and the same intermediate contact argument all its
supports stay in the enlargement for large $B$.
Use the comparison of the two floors $B,2B$ in the
last paragraph of Proposition~\ref{lpower}, now testing
the same displacement for the pressure at $2B$.
Rounding costs $O(1/n)$ per step by \eqref{lcompact}.
The error is $O(e^{-c B^\zeta})$. Summing proves
the pressure assertion, decreasing $\zeta$ if necessary.
\end{proof}

\begin{proposition}\label{lapply}
\proved For every fixed $C_0,D_0<\infty$, the convergence
in P, Theorem~1, holds uniformly with
$B_0\le B\le C_0\log^{D_0}(2+n)$ at the velocities and
prices under consideration, using the centering and
units of that floor. The pressures have uniformly
positive and locally H\"older second derivatives, with
a common bound and exponent, also at infinity. For some
$\omega>0$, on compact subintervals and in both orientations,
\begin{equation}\label{lclose}
   \|P_B-P_\infty\|_{C^2}+
   \|\Gamma_B-\Gamma_\infty\|_\infty\le C e^{-c B^\omega},
\end{equation}
where $\Gamma_B$ is the coefficient of M, Proposition~36.1.
These coefficients are uniformly positive and H\"older.
\end{proposition}
\begin{proof}
We use the comparison in M, Proposition~44.1. We detail
the inputs for the present law, since uniformity of this
step is necessary for removing the floor.

\step{At one floor}
At every polynomial length the estimates through
M, (13.1), were verified above. For the simultaneous
crossings of M, Proposition~11.3, use the three independent
portions of P, Section~2. The initial grid link in M,
(11.6), and the short links in Section~15 cost at most
$C(1+B)d_0$ in negative part at length $d_0$.
This is $o(t^\xi)$ at $d_0\le 2t^{\xi/4}$.
Thus P, Proposition~2.1, and the estimate in
M, (13.2), apply as well. Keep the same floor during
each comparison of prices. Use Proposition~\ref{lgradient}
for all floors for the global price estimate.

For M, Sections~15--35, apply P, Sections~3--7, in
the order of P, Section~7. Here are the uniform bounds
for these uses. On a polynomial box every absolute payment
is at most $B+\log^2(2+n)$ except for rapid error. All
fixed moments of the maximum are bounded by the corresponding
powers of $C(1+B+\log(2+n))$, by integration of the
upper tail. Every prescribed short trial costs at most
its length times $C(1+B)$ in negative part, deterministically.
These give the logarithmic factors in the chord and matrix
comparisons and the polynomial moment bounds also on the
exceptional sets, just as in M, Proposition~44.1. The
signed comparison and the counting argument in P use the
resulting estimates on the score matrices, independent
copies of sets of sites, and disjoint occurrence for
whole pairs. The positive probabilities in the
anti-concentration and high crossing arguments come from
the retained times and the conditional quantile projection
for one profile. They require no lower bound on the
probability of an atom of a floored pair. Increasing the
powers on logarithms preserves all polynomial margins.
This gives M, Theorem~35.1, and hence the proof of
M, (36.1) and (36.5), with uniform power errors. When
taking the dyadic limit of the two-start variance keep
the floor fixed, which preserves its admissibility.

\step{Comparing the true free scores}
Take $\log^R(2+n)\le B\le B'\le C_0\log^{D_0}(2+n)$
with $R\zeta>2$. For all chords in a polynomial box
with duration at least $B^8$ and a supporting price
at $B$ in the indicated intervals, Lemma~\ref{llong}
gives
\[
        0\le G_B-G_{B'}\le C(1+B^8 B')
\]
except for rapid error. The end portions use at most
$4B^8+4$ changed rewards. For sums keep the good mass
of the lower floor. At a fixed label, all velocities
outside a small neighborhood of its limiting contacts
lose a fixed amount per step in the free problem by
testing at finitely many prices as in \eqref{lcontact}.
This is uniform in the price and velocity jointly off
a neighborhood of the limiting contact graph. At
durations $n^{\xi/4}\le h\le n$ the free upper estimate
\eqref{lmgf} there and an interior trial at a rounded
contact by Lemma~\ref{lsim}, item 3, exclude these
velocities with rapid error, also for the total mass
of a sum up to an exponentially small fraction.
The preferred displacements minimizing the expected
negative parts likewise stay near the graph by the
mean bound on the deficit and $S_h=o(h)$. All supports
there belong to the enlarged price interval by
Propositions~\ref{lstrict} and \ref{lgradient} and
compactness. Hence the free scores at $N=n$ in the two
comparisons of M, (36.1), differ in second norm by at
most $\log^C(2+n)$ for a fixed $C$. Use the polynomial
moment bounds above on the exceptional event.

At the preferred displacements the first norms of the
negative parts differ by the same bound, including the
rapidly small pressure error. For $h<n^{\xi/4}$ use the
prescribed path bound. Thus the heights differ by at
most $C n^{\xi/3}$, and the widths agree to a factor
two for $n^{1/2}\le t\le n$ by sublevel dilation. In
this last step the shape error near the graph is rapid
by Lemma~\ref{llong} applied at the supporting prices
of both shapes. Now the same integer $k=\lceil W_t\rceil$
can be used at both floors in the comparison of
M, (36.1), with $t=\lfloor n^{1-\lambda}\rfloor$ as
in the proof there. It satisfies $k\ge n^{1/4}$.
Taking square roots of the variances first, the
second norm bound divided by $\sqrt k$ is small by a
power. The variance divided by $k$ is subpolynomial
by the proof of (36.1), so squaring gives
$|\Gamma_B-\Gamma_{B'}|\le C n^{-c}$.

\step{The limiting units}
For $B'\in[B,2B]$ take $n=\lfloor\exp(B^{1/R}/2)\rfloor$
and fixed sufficiently large $D_0$. Summing over dyadic
intervals gives the estimate for $\Gamma$ in
\eqref{lclose} and uniform boundedness by the estimate
at bounded floors. M, (36.5), at
$n=\lfloor|m'-m|^{-1/4}\rfloor$ gives the common
H\"older modulus, reducing larger floors to
$\log^{R'}(2+n)$ with $R'$ sufficiently large.
This is exactly the comparison for M, (36.2), in the
proof of Proposition~44.1. The remaining uses there
of a change of floor are the positivity argument of
M, (37.5), and the pressure comparison in M, (38.3).
For those uses the pressure and both variance coefficients
now have rapid error under the same reduction.
Consequently the Gaussian comparison and iteration of
M, Sections~37--38, give the common positive lower
bounds and uniform H\"older estimates there. Applying
the interpolation of derivatives in M, (38.3), to
the bound of Lemma~\ref{llong} gives the $C^2$ estimate
in \eqref{lclose}. Finally the tightness and identification
arguments of M, Sections~39--40, with the step bounds
above, give the asserted uniform field limit, as in
the last step of P, Section~7.
\end{proof}

