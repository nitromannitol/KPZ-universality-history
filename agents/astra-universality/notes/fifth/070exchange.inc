
\section{Interchange for the two areas}

For each center $o=(z,t)$ put $X_o^\pm=X^\pm_{t,z+1}$,
and use the same convention with the cutoff $B$.
Let $Y_o$ be the probability of first meeting at
$o$ for independent paths from the two groups
given the environment, with the group prices.
Use Gibbs probabilities for sums and uniform
probabilities on all maximizing choices for
maxima. Thus $\sum_o Y_o=1$. In M, Section~64,
one selects a center at threshold $b$ by requiring
a counted position of Proposition~\ref{fcount}
at distance at most one on its row, with both
single starts including their prices within $b$
of the respective ordinary group values.
Write $\Delta$ for the ordinary difference of
the two group values and $\Delta^*$ for the
difference in \eqref{frow}. Using the centering of
the shorter experiment for both outputs in
\eqref{frow} does not change $\Delta^*$.

\begin{lemma}\label{froot}
\proved The three assertions of M, Lemma~65.1,
hold for the present weights.
\end{lemma}
\begin{proof}
For total masses and their truncations use
Proposition~\ref{ftotal}. The preliminary
position selection there suffices also for
$Y_o$ by using the first family in
Proposition~\ref{fcount}. Indeed, for sums the
contribution outside loss $b$ is bounded above
by $C\sum_{l=b,2b,\ldots}l^6 e^{-l}$ by
decomposing over the finitely many single
start pairs. In maxima there is no such term.
It remains to impose the conditions involving
the prices on the starts.

For fixed $B$, at positions counted for a given
single pair with bounded loss, the two modified
outputs for this pair are bounded above by the
corresponding ordinary values plus a fixed
constant, with arbitrarily small exceptional
expected count. Use the fixed comparison and
the enlarged choices in M, Lemma~63.2, as
verified in Proposition~\ref{fmatch}. This works
for the entire square of offered scores
$[-2B-1,2B+1]^2$, since every marked entry
there can use the larger ordinary continuation.
The same lower bound as in the rectangle estimate
in Section~\ref{fareas} applies to each group
relative to its ordinary value, with arbitrarily
small exceptional count. Indeed, condition on
all ordinary data. The expected loss from the
unmarked pairs is at most $\E U$ for either
group, and the additional marked loss is bounded
by $2B+1$. The number of preliminary positions
has bounded expectation. With these exceptions
discarded, a start with priced ordinary value
more than $b$ below its group value has coefficient
at most $e^{-b+C}$ in the derivative matrix of
sums, or is excluded from winning in maxima for
$b>C$. This gives the selection claim in the
order of limits of M. On the resulting selection
use the group version of the enlarged upper bound
as well. Thus $\Delta^*-\Delta$ is bounded in
probability under the summed expected area
measures, first at fixed cutoff then by
\eqref{farui}. This proves the third assertion.
\end{proof}

\subsection{Effect of the windows on the integration domains}

Require passages through the two windows of M,
Section~64.3, and its common intervening region.
Compute the restricted quantities from just
these paths, including the restricted continuations
in both integration domains. We prove stability
in the form used for M, Theorem~65.3.

\begin{lemma}\label{fstable}
\proved Use $W=Y_o,X_o^\pm(B)$ and write
$\widetilde W$ for its restricted version. If
the exterior prices agree to tolerance $\tau$
as in M, Section~64, between two assignments
with identical intervening data including the
fresh pairs, their restricted weights differ
by at most $C_B\tau$, exactly zero in maxima.
Suppose in one assignment the modified scores
over the entire indicated square of offered
scores are at least the ordinary scores minus
$\kappa r/4$ for each group. Assume nonpassing
scores with the enlarged choices and a visit
within three stations of the center on the
given row are at most the ordinary scores
minus $\kappa r$. Then for fixed $\kappa>0$
at large $r$,
\[
                 W\le\widetilde W+C_B e^{-\kappa r/2}.
\]
If the nonpassing bound holds even without the
visit requirement, this holds in both directions.
For maxima there is no error.
\end{lemma}
\begin{proof}
For $Y_o$ use the proof of M, Lemma~65.2, at
the parents $z-1,z$ of the meeting. The two
exponential factors for the paid steps in its
determinant are those of $\eta_1$ and $\eta_0$
respectively at these two parents. They are
common to the two assignments. All products
after normalization are still bounded by one,
and first-meeting cancellation and the limit for
uniform sampling among maxima are unchanged.
In particular the proportional multiplicities
in M, Proposition~64.3, are needed in this step.

For the area weights put $C_0,C_1$ equal to the
uncentered continuation scores from stations
$z,z+1$ in the shorter array, and write
\[
      Q_i=e^{C_i},\quad Q=\max_i Q_i,\qquad
                               q_i=Q_i/Q .
\]
Set the integrals to zero if $Q=0$. Assume both
marked pairs have magnitude at most $B$, since
otherwise the truncated weights vanish.
We need the following two properties of each
truncated domain $D_B(q)$ from Section~\ref{fareas}.
\begin{align}
 |D_B(q)\mathbin{\triangle}D_B(q')|
                   &\le C_B \max_i |q_i-q_i'|,\label{fdomains}\\
 D_B(q)&=D_B(q')\quad\text{in maxima if}\quad
 \max(q_i,e^{-4B-2})=\max(q'_i,e^{-4B-2})
                             \text{ for both }i.\label{fmaxdomain}
\end{align}
The first left side is area. For the square the two
endpoints are each the logarithm of a maximum or
sum of $q_i e^{P_{\pm,i}}$, bounded below before
the logarithm by $e^{-B}$. This gives both claims.
For the triangle use offsets $\alpha,\beta$ in
$[-d,0]$, where
\[
              d=-\log\max(e^{-B},\min(q_0,q_1)).
\]
Use the half $\beta\le\alpha$ for $q_1=1$ and
$\alpha\le\beta$ for $q_0=1$. Its coordinates
after mapping are
\[
 \log\big(q_0 e^{P_{-,0}}\diamond e^{\alpha+P_{-,1}}\big),
 \qquad
 \log\big(e^{\beta+P_{+,0}}\diamond q_1 e^{P_{+,1}}\big),
\]
where $\diamond$ is addition for sums and maximum
for maxima. Both are uniformly Lipschitz in all
arguments shown with fixed marked pairs and
constant $C_B$, since their logarithms have inputs
at least $e^{-2B}$. This proves \eqref{fmaxdomain}
as well, since the small term cannot affect the
maximum and $d$ is unchanged.


For \eqref{fdomains} set $\delta=\max_i|q_i-q'_i|$.
In a common orientation parametrize both triangles
from the unit half-square by multiplying the offsets
by $d$ or $d'$. If the orientation changes then
both $d,d'$ are at most $C_B\delta$. In either case
the images are within Hausdorff distance $C_B\delta$.
Their boundaries are contained in the images of
the three sides. Indeed each coordinate is continuous
and nondecreasing, and if a preimage of an image
boundary point is interior, either the map is
locally open there or a constant interval in a
coordinate extends to a side. For the latter step
the only possible constancy is the initial flat
interval in a maximum, reaching the lower side
of the coordinate range or the diagonal.
Each side image is a curve of length at most $C_B$.
The $\rho$-neighborhood of the boundary has area
at most $C_B\rho$ for $0<\rho\le1$, by covering
each curve by at most $1+C_B/\rho$ disks of
radius $2\rho$. This proves \eqref{fdomains}
since a point in just one image is within the
Hausdorff distance of the other boundary.

For restricted assignments with price agreement,
every prefix mass and continuation mass in sums
is within factors $e^{\pm\tau}$ after extracting
one common factor per list. This includes zero
entries in both samples. The common factors cancel
in the two derivative rows. On the same offered
scores their entries change by at most $C\tau$,
and the domain disagreement costs $C_B\tau$ by
\eqref{fdomains}. For maxima the additive constants
cancel exactly. If a family is empty in the
restricted problem it is empty in both assignments.

\step{Restriction in sums}
Write tildes for passing contributions.
At the two marked stations write $H_{Ji}$ for
the prefix masses including the offers from
group $J$, $Z_J$ for its full modified output
mass. The two derivative entries of the row are
\[
                 \frac{H_{Ji} Q e^{\xi_i}}{Z_J},
                       \qquad (\xi_0,\xi_1)=(\xi,\zeta).
\]
For the entire square of offered scores,
with $d_*=\max_i(Q_i-\widetilde Q_i)/Q$,
the nonpassing bound gives
\begin{equation}\label{ferror}
 (H_{Ji}-\widetilde H_{Ji})Q+H_{Ji} Q d_*
                \le C_B e^{-3\kappa r/4} Z_J .
\end{equation}
For the first term use a nonpassing prefix and
a larger continuation, and for the second use
a lost continuation, from either marked station.
Both comparisons are with allowed enlarged choices
giving the required visit, including the bounded
centering correction. For the full marks one
may use the larger continuation even if the
triangle parameter in \eqref{ftri} used only
the smaller one. This is why we work on the
entire square of offered scores.

The derivative numerator errors divided by the
old denominators are thus at most
$C_B e^{-3\kappa r/4}$. On common domains replace
the numerators first. The determinant with these
new numerators and old denominators is nonnegative
by ordering under the common passage restriction.
Replacing the denominators by the smaller restricted
ones can only increase it. If a restricted mass
is zero this intermediate determinant is zero.
Under the stronger hypothesis unmarked losses
are covered as well, so both denominators change
by at most the same relative error.

If $\widetilde Q>0$ the two normalized ratios
change by at most $4d_*$, considering separately
$d_*\ge1/2$. When $\widetilde Q=0$, $d_*=1$.
By \eqref{fdomains} the lost area is at most
$C_B d_*$ in either case. Its integral with the
full determinant costs at most $C_B e^{-3\kappa r/4}$
since the product of the determinant with $d_*$
is bounded by that quantity by \eqref{ferror}.
Under the stronger hypothesis the same argument
on the entire square with the lower denominator
comparison controls the added area. This proves
both assertions for sums.

\step{Restriction in maxima}
At a point of the square where a marked station
wins, the nonpassing bound forces all maximizing
prefixes to that station and all its optimizing
continuations in the modified choice to pass.
More precisely one can use either ordinary
continuation with $Q_i\ge e^{-4B-2}Q$ after a
jump of at most one. Concatenating a winning prefix
with any maximizer of that continuation costs
at most $C_B$ relative to the modified optimum
in the enlarged test. A nonpassing realization
would contradict the gap $3\kappa r/4$.
Thus $\widetilde Q=Q$ and the truncated ratios in
\eqref{fmaxdomain} agree whenever any full
marked choice wins. Since the ratios are independent
of the offered scores, the entire truncated domains
then agree. With determinant one the two strict
winning choices therefore persist after restriction.
Under the stronger hypothesis the full maximizers
are retained also for the unmarked choices. This
makes the strict winning tests equivalent at
almost every point of the square, even if neither
mark ever wins. It proves the remaining comparisons.
\end{proof}

