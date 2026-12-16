
\section{Identification}\label{tidentification}

\begin{proof}[Proof of Theorem~\ref{tidentify}]
Fix $K\in\mathfrak K$. Write
\[
        U_L(x)=\sup_y K(x,0;y,L),\qquad \pin f=f-f(0).
\]
Apply \citet[Proposition 2.2]{Apps} to the time reversal
$K^\leftarrow(x,s;y,t)=K(y,-t;x,-s)$ with zero input
profile. Its hypotheses follow from \textup{(S)}, time
independence and Proposition~\ref{tsharp}. Thus
$\pin U_L\to X$ locally uniformly in probability.
The pinned continuous $X$ has stationary mean-zero
increments, integrable suprema on compact sets, and
is invariant in law under the reversed evolution and
repinning, using an independent kernel.

\step{The characteristic function of a gap}
Take two fixed finite groups of positions with strict
separation, the right group translated by $s\ge0$.
Give the positions arbitrary prices. Write $\Delta_s(X)$
for the difference of the left and right maxima on $X$
including these prices, and
\[
                       g(s)=\E e^{\mathrm i\xi\Delta_s(X)}.
\]
Use Proposition~\ref{tresponseprop} at the field
$K^{[1/t]}$ with its choices of $n,t,w,\rho$.
Multiply the original positions by $w$, round to the
grid, and multiply the prices by $S_t$. Translate the
right list by $j\rho$, $j\ge0$. Denote the characteristic
function of the resulting matrix gap divided by $S_t$ at
frequency $\xi$ by $g_{n,j}$. All list conditions hold for
large $n$ on each fixed bounded interval of $s_j=j\rho/w$.
Then on that interval
\begin{equation}\label{tg}
                   \sup_j|g_{n,j}-g(s_j)|\to0 .
\end{equation}
Indeed Proposition~\ref{tproducts} gives the simultaneous
comparison with $U_{n/t}$ at the rescaled positions.
The pin cancels, $n/t\to\infty$, and the limiting continuous
profile is uniformly continuous on the compact interval
containing these positions. Use the convergence in
probability in the supremum norm and boundedness of the
exponentials.

The second derivative in lag of the expected difference
in \eqref{tchange} is the difference of the two gap
laws, in the same order. Each hinge has derivative one
to the right of its threshold and zero to the left.
For the finite matrices the expected difference vanishes
outside a bounded interval by the equal means and the
deterministic entry bounds. Integrate twice against
$\exp(\mathrm i\xi u/S_t)$, or against its real and
imaginary parts, to obtain
\[
 g_{n,j+1}-g_{n,j}
      =-\xi^2(\rho/w)\{\Gamma_n g_{n,j}+O_\xi(n^{-c})\}.
\]
Here $w=S_t^2$.

First take singleton groups at zero and one with zero
prices. For a fixed small nonzero frequency the real
part of $g$ is greater than $3/4$ on some interval
$[0,s_*]$ by continuity at $(\xi,s)=(0,0)$.
Sum the last display over this interval and use
\eqref{tg}. Since $\rho/w\to0$ and the real parts on
the left telescope to a number in $[-2,2]$, the
nonnegative $\Gamma_n$ stay bounded. Pass to a
subsequence with limit $\Gamma$. This same subsequence
works for all finite lists and all frequencies, by
commonality of the coefficient. Riemann sums then give
\[
       g(s)-g(0)=-\xi^2\Gamma\int_0^s g(u)\dd u,
       \qquad g(s)=g(0)e^{-\xi^2\Gamma s}.
\]
Continuity also gives the formula when the two lists
touch initially. Thus opening a gap $s$ adds an
independent centered normal of variance $2\Gamma s$
to the gap in law.

\step{Closing all gaps}
The expected maximum is the mean of the left maximum
plus $\E(-\Delta_s(X))^+$. Consequently closing a gap
and adding a centered Gaussian price of variance $2\Gamma s$
to the right group preserves this expectation. Close all
consecutive gaps of a list from right to left, conditioning
on the previous independent prices each time. The value
at the leftmost point has mean zero. Hence the expected
maximum agrees with that for a pinned two-sided Brownian
motion of variance rate $2\Gamma$, including the zero
process if $\Gamma=0$. As in \citet[proof of Theorem 19]{C},
include position zero at variable price $a$. The right
derivative of the expectation in $a$ is the probability
that all other offers are at most $a$, by bounded
convergence. Vary the other prices to get every joint
distribution. This identifies the law of $X$.

Apply \citet[Theorem 1.1]{IP} to the constant laws of
$(x,s;y,t)\mapsto K^\leftarrow(-x,s;-y,t)$ and an
independent $X(-\,\cdot\,)$. The ordered
inequality and composition hold after reversal, the
latter with compact tests by attainment. Use $l^{1/3},l^{2/3}$
at duration $l$, the bounds of Proposition~\ref{tsharp},
and Remark~\ref{tmix}, which works also with the two
positions exchanged between the lists. Reversal does
not change the disjointness of the input regions there.
Invariance of the profile gives the evolution test by
increasing compact maxima. The prediction test is just
the zero conditional mean of the next increment, also
when $X$ vanishes. The first alternative for nondegeneracy
holds by \eqref{tpos} after rescaling. Hence the profile
is nonconstant and the field is a rescaled directed
landscape. Its coefficient of parabolic loss is $\lambda$
by the uniform one-point bound as $|y-x|\to\infty$ at
time one. Thus, also by \citet[Theorem 1.1]{Apps},
\[
      H=\big((2\Gamma)^2/(4\lambda)\big)^{1/3},
              \qquad A=2H^2/(2\Gamma).
\]
Here reflection of space accompanies time reversal, so
\citet[Lemma 10.2(3)]{DOV} gives the stated law in the
original coordinates. This proves the result.
\end{proof}


\begin{proof}[Proof of Theorem~\ref{tmain}]
Use tightness to consider all limiting laws. Take
$\liminf d_n>0$. For independent copies $Z,\widetilde Z$,
\[
 \E\frac{|Z^+-\widetilde Z^+|^2}{1+|Z^+-\widetilde Z^+|^2}
       \le c^2+2\PP(Z>c)\qquad(c>0).
\]
The expectation is continuous in the law of $Z$ by bounded
continuity and convergence of product laws. Thus the family
of all limits satisfies \eqref{tpos}. Apply
Theorem~\ref{tidentify}.

For $V=\DL(0,0;0,1)$ let $d(H)$ be the expression on the
left with $Z=H V$. It is strictly increasing and continuous
for $H>0$, since $V^+$ is nonconstant by the unbounded
upper support of the one-point law
\citep[Definitions 1.2 and 10.1, Theorem 2.3]{DOV}
\citep[Theorems 1.1 and 1.3, $\beta=2$]{RRV}.
Hence if $d_n\to d>0$ all limits have the same $H$,
and $A=\sqrt{H/\lambda}$ is common too. Tightness gives
convergence in law. Conversely for the claimed landscape
limit $d_n\to d(H)>0$. By skew stationarity
\citep[Lemma 10.2(4)]{DOV} every fixed frame has
the same limiting law, so \eqref{tframe} holds.

For the last assertion use $H_n=d^{-1}(d_n)$,
$A_n=\sqrt{H_n/\lambda}$. These are eventually well
defined and stay in compact subintervals of $(0,\infty)$.
Indeed every subsequence has a further one converging
in law to a landscape in finite positive units, and
the corresponding $d_n$ converge to an interior point
of the range of $d(\cdot)$. Assign one to the units at
any exceptional initial indices. The same argument gives
$H_n^{-1}Y_n(A_n x,s;A_n y,t)\tod\DL$. Along any such
subsequence the fields at sizes $\lfloor rn\rfloor$,
$r>0$ fixed, have the same limit by the relation at the
start of Section~\ref{tsetup} and the scaling symmetry
\citep[Lemma 10.2(5)]{DOV}. Hence both ratios of units
at $\lfloor rn\rfloor$ and $n$ tend to one.
\end{proof}

