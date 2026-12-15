
\section{Exchange of the two area terms}\label{sec:rawexchange}

Use the ordinary grouped experiment of Section~\ref{sec:farshift}
with duration $T$, terminal $a$ and real initial offers $p_i$.
Write $\Delta=M_A-M_B$. We work on a common probability space
for the two terms in \eqref{transport} and for first meetings.
For each row $0\le t\le T$ the variables $P_x$ of its fresh
row may be common to the summands for different stations,
independent between rows and independent of the whole ordinary
sample. Put
\[
 C_x=Z_t(x),\qquad
 A_J(x)=\bigoplus_{i\in J}\{p_i-mi+
                       \text{uncentered prefix from }i\text{ to }x\}.
\]
Here $Z_t(x)$ is the uncentered continuation, the prefix
excludes time $t$, and the terminal is unpaid. Thus the ordinary
output is
\[
          M_J=ma-TP(m)+\bigoplus_x(A_J(x)+C_x).
\]
These follow the notation \eqref{mixed} after deleting one
step. The longer experiment has duration $T+1$ and terminal
$a+1$. The station index $k$ in \eqref{mixed} there is $z+1$
for our center $o=(z,t)$.

\subsection{Three nonnegative weights}

At $o$ use two modified experiments. Replace $C_x$ outside
$z,z+1$ by
\begin{equation}\label{twobases}
  \begin{cases}
      P_x+(C_x\oplus C_{x+1}) & x<z,\\
      P_x+(C_{x-1}\oplus C_x) & x>z+1 .
  \end{cases}
\end{equation}
Write $u=C_z,\ v'=C_{z+1}$ and $y_*=\max(u,v')$. If both are
$-\infty$ take both weights below to be zero. Otherwise the
two remaining entries, in order, are
\[
\begin{array}{c|cc}
 & z & z+1\\ \hline
 +&\xi+(u\oplus v')&\zeta+(u\oplus v')\\
 -&P_z+(u\oplus l)&P_{z+1}+(l'\oplus v').
\end{array}
\]
Use the lower row only for logarithmic sums. Here $(l,l')$
ranges over the triangle of Section~\ref{sec:adjacent} with
vertices $(u,u),(v',u),(v',v')$, using the limiting domain
in translated coordinates if needed. We keep the ordinary
centering, which subtracts the same additional constant in
both outputs compared with the longer experiment. Thus a move
of size $e$ at the cut uses the two separately centered pieces
plus $m e$ and an extra reward when it has one.

Use the following weights:
\begin{enumerate}
\item $X_o^+$ is the integral of the output Jacobian in
$(\xi,\zeta)$ times $W(\xi,\zeta)$ of Section~\ref{sec:adjacent}.
\item $X_o^-$ is the integral of the output Jacobian in $(l,l')$
over the triangle, zero for maxima.
\item $Y_o$ is the probability that two independent paths
sampled in the ordinary experiment, one per group with their
offers, first meet at $o$. Use Gibbs sampling for sums and
uniform sampling among maximizing paths for maxima.
\end{enumerate}
The integrals are nonnegative by ordering, and $\sum_o Y_o=1$.
For truncation at $B\ge1$ use $|\xi|,|\zeta|\le B$ or
$-B\le l-y_*,l'-y_*\le0$ respectively and denote the two
weights by $X_o^\pm(B)$. All three truncated weights are
bounded by $C_B$. A superscript $\pm$ in an estimate denotes
either term separately. Use $\Delta^\pm$ for the corresponding
modified gap, a function of the two integration variables.

\begin{lemma}\label{rootmass}
The following estimates are uniform in the experiments with the
fixed parameters of Section~\ref{sec:farshift}.
\begin{enumerate}
\item $\sum_o \E X_o^\pm\le C$ and
$\sum_o\E(X_o^\pm-X_o^\pm(B))\to0$ as $B\to\infty$.
\item For fixed $B$, the three weights $X_o^\pm(B),Y_o$ give
arbitrarily small total expected mass outside the center selection
of Section~\ref{sec:rawmatch} by taking $b$ large. Take upper
limits as duration and initial separation increase.
\item With these limits the differences $\Delta^\pm-\Delta$
are bounded in probability in the finite measures given by the
two integrands summed in $o$ and averaged. In particular an
additional factor $\phi(\Delta^\pm)$ may be replaced by
$\phi(\Delta)$ with error tending to zero in the total expected
integrals when $|\phi|\le1$ and $\Lip(\phi)\to0$.
\end{enumerate}
\end{lemma}


\begin{proof}
For sums the determinant of the two derivatives is a convex
combination over single-start pairs of their determinants. The
coefficients are products of the two probabilities of the
specified starts under the modified rule, since the two rows
of the derivative matrix are averaged separately. At almost
every price for maxima we can take a winning start in each group
and use its derivatives. If several starts give the same value
on a region they have the same derivatives there. For $Y_o$
the analogous decomposition uses the two ordinary probabilities.
The number of pairs is bounded. In particular upper estimates
for a sum of the single-pair contributions suffice.

For one pair, Theorem~\ref{absolutearea} gives the first assertion
for $X_o^+$. For $X_o^-$ use \eqref{anglearea} with its bound
$C u_0^4$ on the occupation integral at threshold $u_0$.
The contribution whose first successful dyadic price test has
$u_0>L$ costs $O(1/L)$. On the test at $L$ use
\eqref{jacsoft} and the integral of the two leading factors
outside the truncated domain. This costs $C L^4 e^{-B/2}$
for $B\ge2$. These estimates also prove the full mass bound.

For the second assertion first find a position counted without
the offers. In the triangle on the price test at $L$ the loss
from $\widehat d_{t,k}<-4L$ tends to zero by the final
exponential estimate of Section~\ref{sec:adjacent}. The remaining
positions are counted in $N_{4L}$ up to a shift by one. In the
truncated square apply the argument following \eqref{occboth}
with the mark range fixed at $B$ and the initial price threshold
$L\gg B$. The loss outside the test at $L$ is at most
$C B\sum_{l=2L,4L,\ldots} l^{-1}$, and on that test the loss
from $\widehat d_{t,k}<-4L$ is zero for maxima and bounded by
$C B\sum_{l=4L,8L,\ldots} l^6 e^{2L-l}$ for sums.
For ordinary first meetings use the first family in
Section~\ref{sec:twoarms}. In sums its normalized score is
exactly the logarithm of the single-pair meeting probability.
The contribution with normalized score below $-L$ is at most
$C\sum_{l=L,2L,\ldots}(1+l)^6 e^{-l}$ by the same position
count. In maxima a positive probability already requires
normalized score zero.

Fix $L$ sufficiently large. For these counted positions the
expected count is bounded. For each contributing pair, with
small exceptional count the upper bound on its two modified
values relative to their ordinary values is a constant,
uniform on the truncated domains. Indeed use the fixed-scale
attachment through $o$ as in \eqref{commonroot} for the
singleton groups, and Lemma~\ref{outerprice}. In
\eqref{twobases} and the square every path uses an enlarged
choice. In the triangle each extra entry $l,l'$ is at most
$y_*$, so its exponential mass is bounded by that of a move to
a maximizing continuation with the same extra reward. Allow a
factor two for duplication.

For the lower bound on either group output, every station
with its ordinary continuation remains available with extra
payment $P_x$ or one of the two prices bounded below by $-B$.
For sums average the negative parts $P_x^-$ against the ordinary
probabilities of visiting the stations on the cut, using Jensen.
For maxima use a fixed maximizing path. The conditional mean
of this loss given the ordinary sample is at most $\E\eta^-$,
in addition to $B$. Thus with arbitrarily small exceptional
count the lower loss is bounded by a constant for the whole
truncated domain. This is a test after fixing all ordinary data
and can be used because the counted positions just obtained are
independent of the fresh row. The bounded truncated weights
pay for the discarded count.

If a contributing start with its offer now falls more than $b$
below its ordinary group value, its coefficient in the modified
derivative is at most $e^{-b+C}$ for sums, zero for maxima for
$b>C$. The ordinary weights give the same statement with $C=0$.
This proves the second assertion by taking $b$ large, including
the initial threshold $4L$. To finish, on this selection apply
\eqref{commonroot} and the group version of Lemma~\ref{outerprice}.
Together with the lower bound just proved they give the assertion
about the gap on the truncated domains. Remove truncation by
the first assertion. Boundedness of $\phi$ and its vanishing
Lipschitz constant prove the last claim.
\end{proof}

