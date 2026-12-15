
\subsection{A finite list of interchanges}

\begin{theorem}\label{exchangeactual}
There are finite constants $q^+,q^-\ge0$ depending just on the
law and direction such that along any sequence of the experiments
of Section~\ref{sec:farshift} with duration and initial separation
tending to infinity, and any $\phi$ with $|\phi|\le1$ and
$\Lip(\phi)\to0$,
\begin{equation}\label{exchformula}
       \sum_o \E[X_o^\pm \phi(\Delta)]
                    -q^\pm\E\phi(\Delta)\longrightarrow0 .
\end{equation}
One can use $\phi(\Delta^\pm)$ under the integrals instead.
\end{theorem}
\begin{proof}
Take two independent experiments with the same law and direction.
Use $X$ for one of $X^+(B),X^-(B)$ and write bars for the second
experiment. We first prove
\begin{equation}\label{exch2}
 \sum_{o,\bar o}\E\left[
          \phi(\Delta)(X_o\bar Y_{\bar o}-Y_o\bar X_{\bar o})
                   \right]\longrightarrow0
\end{equation}
for every fixed $B$, when the durations and initial separations
in both experiments tend to infinity. Write $P=X_o\bar Y_{\bar o}$,
$Q=Y_o\bar X_{\bar o}$, and let $\nu$ denote summation over the
two positions and integration over the two full samples. Thus
$\nu(P+Q)\le C_B$ by Lemma~\ref{rootmass}. Unlike the setup
of Section~\ref{sec:swap}, the number of positions can be
arbitrarily large compared to the inverse of a matching error.

Fix $\epsilon>0$. For either weight product we may discard
mass below $\epsilon$ outside the following set, after enlarging
$b$ and taking $\beta_0>0$ small:
\begin{enumerate}
\item Both centers satisfy the selection of
Section~\ref{sec:rawmatch} at threshold $b$.
\item The given weight product is at least $\beta_0$.
\end{enumerate}
Indeed use Lemma~\ref{rootmass}, then the bounded expected
product count on this selection. The two cuts can be taken the
same for $P,Q$. We can require also eligibility with a fixed
larger threshold by \eqref{commonroot}. We use a further mass
allowance $\epsilon$ for the failures of the next estimates.

Apply Proposition~\ref{rawmatch} with exceptional count small
enough in terms of $\epsilon,B$. All its parameters, including
$c,C_*,p_*$, are now fixed, independently of how many radii we
will use. Decrease $c$ so that $0<c<1$. At a radius $r$ call
the following the full tests on the four assignments:
\begin{enumerate}
\item all nonpassing group scores including the enlarged
choices are below the ordinary values in their own assignments
by at least $c r/2$,
\item the external lists with common second index agree to
tolerance $2e^{-c r}$,
\item the ordinary group values with common first index differ
by at most $2 r$ for each group,
\item both fresh rows on $|y|\le D$ are bounded in absolute
value by $c r/1000$.
\end{enumerate}
Require time margins exceeding $2r^3$ in both samples. The
four assignments use the same two underlying arrays, as in
Section~\ref{sec:sidetest}.

Use a decreasing finite list $r_1,\ldots,r_m$ of even integers,
choosing the smallest first. In the test at $r_j$ set to zero
in both samples every payment at times within $2r_{j+1}^3+2$
of the respective centers and moving distance at most
$(D+2)r_{j+1}^2$ of their moving positions. Include that
segment of the fresh row. Omit this change for $j=m$. Call the
test after zeroing $G_j$. All the zeroed positions are strictly
between the two windows and in the current exchanged region,
by sufficient separation of successive radii. Denote the sum
of the absolute payments in these two smaller boxes by $L_j$
before zeroing, taking $L_m=0$.


\step{Two invariances}
For each fixed pair of centers let $\sigma_j$ exchange the two
copies of $\C_{r_j}$ including the corresponding fresh payments
by translation. This is a measure-preserving involution. One
may extend all inputs independently past the two experiments.
Zeroing commutes with the exchange, which interchanges the two
second indices of the assignments. Thus $G_j$ and $L_j$ are
unchanged. Every test $G_i$ with $i<j$ is unchanged under
$\sigma_j$, and also under $\Xi_{r_j}$, since both operations
use only positions zeroed for that test. Determine the first
successful index $j_*$ or put $j_*=m+1$ for failure. On first
success at $j$, use $\sigma_j$ if
\begin{equation}\label{boxvol}
                       L_j\le c r_j/10000.
\end{equation}
Use the identity otherwise. This piecewise transformation
$\sigma$ is a measure-preserving involution. The extra size test
is made \emph{after} deciding the first successful index.

At a success satisfying \eqref{boxvol}, restoring the original
payments costs at most $3L_j$ for any single path even with
the enlarged choices, hence also for any such aggregate.
The exterior lists are unchanged. Thus the four nonpassing
bounds have gaps at least $c r_j/3$ in the actual assignments.
Their ordinary values are attained up to $o(1)$ by passing
paths. Every such path has the ordinary link available in both
modified problems, with a decrease of at most $B+c r_j/500$
at that link. In particular the hypotheses in
Lemma~\ref{stableactual} hold for $\kappa=c/3$ and large radii.
With common second index all payments for the restricted
problem between the windows agree. By that lemma and the
third full test we have
\begin{equation}\label{goodv}
      |P-Q\circ\sigma|+|Q-P\circ\sigma|\le C_B e^{-c' r_j},
           \qquad |\Delta-\Delta\circ\sigma|\le6r_j
\end{equation}
with some $c'>0$.

\step{Probability of an opportunity}
Fix any list length $m$ for the moment. For each $j$ we can make
the failure of \eqref{boxvol} on the selected centers cost at
most $\epsilon/m$ in each weighted measure, by taking $r_j$
large after fixing $r_{j+1}$. In fact the sum in $L_j$ concerns
a fixed finite box. On the selected centers it is bounded with
arbitrarily small exceptional count: use a comparison at
sufficiently large fixed height so that the box fits in the
region with the absolute reward bound at that comparison.
The exceptions are treated as at the start of the proof of
Lemma~\ref{lateral}, and the fresh payments are independent.
Also the fourth full test on the actual data fails with
vanishing exceptional count as $r_j$ increases, by
\eqref{weakfive} and independence, and the time margins follow
from Corollary~\ref{bothfar}.

On the retained inputs for a given $j$ require
Proposition~\ref{rawmatch} to apply, and the indicated tests
of size, margins and fresh payments to hold. With conditional
probability at least $p_*$, after $\Xi_{r_j}$ the following hold:
\begin{enumerate}
\item $G_j$ holds, and all preceding tests $G_i$ are unchanged.
\item For the weight under consideration, say $P$,
$P\circ\Xi_{r_j}\ge P/2$.
\end{enumerate}
Indeed \eqref{boxvol} is unaffected by this change. After
zeroing, the two value tests retain the required margins by
Proposition~\ref{rawmatch} and the $3L_j$ bound. The two list
comparisons with the same old sample give the required tolerance.
For the second assertion compare the weights before zeroing.
After the increase the two-sided comparison to passing paths
applies, by the same argument as for \eqref{goodv}. Before
the increase the modified lower bound in
Lemma~\ref{stableactual} follows from the bounded ordinary
loss for visiting the center by eligibility, and the bound
on its fresh payment. By item 3 of Proposition~\ref{rawmatch}
we can use the one-sided comparison there. The restricted
weights before and after agree up to $C_B e^{-c r_j}$ by
item 2 of that proposition, since no payment between the
windows changes. Thus the product loses at most
$C_B e^{-c' r_j}$, which is less than $\beta_0/2$ for a
sufficiently large smallest radius. This proves the two
assertions, also with $Q$ in place of $P$.


\step{Summing and exchanging}
Use the density bound at fixed centers and then sum.
For $j=1,\ldots,m$ the preceding two assertions give
\[
 \nu(P\ind_{\{j_*>j\}})
    \le C\epsilon+(2C_*/p_*)\,\nu(P\ind_{\{j_*=j\}}).
\]
Here $C$ is absolute, using sufficiently large radii and then
sufficiently large durations and separations. In fact the
excluded weight on the left consists of the original discarded
mass and the exceptions for \emph{just this} $j$. On the retained
event success of the operation gives exactly first success at
$j$. The density bound applies to the weight of that event in
the new input without imposing any of the original restrictions.
Consequently
\[
   \nu(P\ind_{\{j_*=m+1\}})
            \le C\epsilon+\frac{2C_*}{m p_*}\nu(P)
\]
by summing in $j$. The same bound holds for $Q$. We can
therefore choose a fixed sufficiently large $m$ to make both
errors $O(\epsilon)$, and then choose each radius as specified
above. Failure of the final size test \eqref{boxvol} on the
selected centers has the allowed total cost by summation.

For clarity, the exponential errors in \eqref{goodv} are not
summed over all positions. Outside a set of $P$-mass
$O(\epsilon)$ we have actual exchange, $P\ge\beta_0$ and
hence $|P-Q\circ\sigma|\le\epsilon P$ by taking the smallest
radius sufficiently large. Outside a set of $Q\circ\sigma$-mass
$O(\epsilon)$ we likewise have $|P-Q\circ\sigma|\le\epsilon
Q\circ\sigma$. Integrate the positive part using the first bound
and the negative part using the second. Thus
$\nu(|P-Q\circ\sigma|)\le C_B\epsilon$. Changing the gap test
under the involution costs at most
$6 r_1\Lip(\phi)\nu(Q)$, which tends to zero with the list
fixed. This proves \eqref{exch2} by sending $\epsilon$ to zero.

Remove $B$ by Lemma~\ref{rootmass}. Taking $\phi=1$, the totals
$\sum_o\E X_o^\pm$ in any two such experiments differ by $o(1)$
since the $Y$ weights sum to one. Hence the totals have a
common finite limit $q^\pm$ by the Cauchy criterion, using, for
example, a reference sequence of pairs of individual starts
at distance $\lfloor T^{2/3}\rfloor$. Any fixed choices of
the window, aspect and cardinality bounds can be enlarged to
accommodate the reference as well. For general $\phi$ the
second term in \eqref{exch2} after removing the truncation is
$\E\phi(\Delta)\sum_{\bar o}\E\bar X^\pm_{\bar o}$ by
independence. This proves \eqref{exchformula}. The last
assertion follows from Lemma~\ref{rootmass}.
\end{proof}

