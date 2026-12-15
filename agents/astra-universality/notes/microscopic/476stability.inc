
\subsection{Weights computed inside two windows}

Use the passage restriction of Proposition~\ref{rawmatch}. A
restricted weight uses the same formulas as before with paths
required to pass, including when computing the ordinary
continuations used in the triangle. The triangles are then
translated and truncated using their \emph{own} upper endpoint
$y_*$. If a required family has no path we set the corresponding
weight to zero. Only centers with time margins exceeding $2r^3$
are considered below. The two-group passing problem has finite
outputs when its ordinary value is finite for each group:
all modified rules allow the ordinary link at every cut station.

\begin{lemma}\label{stableactual}
Take $B$ fixed, and any of the three weights $Y_o,X_o^\pm(B)$,
denoted by $V$, with restricted version $V^{\rm in}$. Use
$\kappa>0$ fixed.
\begin{enumerate}
\item Between two assignments with common data between the
windows inside the passage restriction and exterior price
agreement to tolerance $0<\tau\le1$, restricted weights differ
by at most $C_B\tau$, and agree exactly for maxima.
\item Suppose the ordinary and both modified outputs are at
least $M_J-\kappa r/4$ for each group, where $M_J$ is the
ordinary value in this assignment and the bounds are on the
truncated domains. Suppose also that the nonpassing score with
enlarged choices, for paths visiting within three stations
of the center on the central row, is at most $M_J-\kappa r$
for both groups. Then
\[
                         V\le V^{\rm in}+C_B e^{-\kappa r/2}.
\]
For maxima there is no error. If the nonpassing bound holds
without the visit requirement, this comparison holds in both
directions.
\end{enumerate}
\end{lemma}
\begin{proof}
For $Y_o$ the disjoint prefix calculation must be made on the
whole prefix, including the part before the window. Here is
the formula for sums. Form the two-by-two matrix of ordinary
prefix masses, from the two groups to the parents $z-1,z$ on
row $t-1$, before paying there. Take its determinant, multiply
by the two parent payment factors and the square of the common
continuation mass at $z$, and divide by the product of the
two ordinary output masses. Use uncentered scores throughout,
including the initial adjustments $p_i-mi$. First-intersection
cancellation gives exactly $Y_o$. The formula holds for
restricted as well as full problems, since both paths have
the same restrictions at each row and exchanged tails still
satisfy them. Each product in the determinant separately
contributes at most one after normalization. Under exterior
price agreement the corresponding restricted masses to each
parent differ by the prefix factors, up to $e^{\pm\tau}$.
Continuation masses have the analogous property. These factors
cancel, proving the first assertion for sums. For a maximum
problem the probability is the limit of the sum formula with
all scores and offers multiplied by $\beta\to\infty$. For each
fixed finite array a window mass is then asymptotic to the
number of its maximizers times the exponential of $\beta$
times its maximum. By the proportionality requirement the
same cancellation applies, including the multiplicities.
Errors in the two bounded products tend to zero separately.

For item 2 any loss from the numerator for $Y_o$ involves
a nonpassing path visiting the center. Thus it is bounded
after normalization by $2e^{-\kappa r}$ for sums. Restricting
the denominators can only increase this weight, and under the
stronger assumption changes both by a relative error of at
most $e^{-\kappa r}$. For maxima if the full weight is positive
every optimizing pair first meeting here is retained and both
restricted maxima are unchanged. Their counts may only decrease
and under the stronger assumption they are unchanged in every
case. This proves both claims for $Y_o$.

For a modified problem at a fixed pair of prices, the integrand
before the factor $W$ in the square, or the triangle indicator,
is the determinant of two rows of derivatives. In the square
each derivative for sums is the ratio of mass using a specified
mark to the total output mass. For maxima the strict comparisons
are identical in the two restricted assignments of item 1 for
almost every price. For item 2, if the full determinant is one,
all optimizing paths at either start group must use the
corresponding mark. All are retained, since a nonpassing one
is excluded by the gap to the modified value. Under the stronger
assumption all modified maximizers are retained for almost
every price. This proves the maximum assertion.

For sums in the square, price agreement changes the entries of
the normalized derivative matrix by $O(\tau)$ by the same
cancellation as for $Y_o$. In item 2 the lost marked mass
divided by the full output mass is at most
$C e^{-3\kappa r/4}$, since all such terms are dominated by
the enlarged choices with the visit requirement. Compute the
restricted determinant first with the old denominators,
changing each entry by at most this bound. Replacing the
denominators by the restricted ones can only increase the
nonnegative determinant. Here the sign still follows by prefix
ordering under the common restrictions. With the stronger
assumption both denominators change by at most the same
relative bound. Integrate over the bounded square.


\step{The moving triangle}
Write $U=e^u$, $V'=e^{v'}$, $Q=\max(U,V')$. At offsets
$\rho=l-y_*,\ \rho'=l'-y_*$ in $[-B,0]$ the two marked output
mass terms for group $J$ are
\begin{equation}\label{trirow}
        H_0(U+Qe^\rho),\qquad H_1(V'+Qe^{\rho'}),
   \qquad H_i=\exp(A_J(z+i)+P_{z+i}) .
\end{equation}
The two derivative numerators are $H_0 Qe^\rho,H_1 Qe^{\rho'}$.
On the square of offsets the triangle selects one half of a
square of side
\[
           -\log\max\big(e^{-B},\,\min(U,V')/Q\big)
\]
adjacent to the origin, according to the ordering of $U,V'$.
Thus its area of symmetric difference under changes of at most
$\delta$ in the two ratios $U/Q,V'/Q$ is at most $C_B\delta$.
If the orientation changes both sides are at most $C_B\delta$.
Under item 1 the relative comparisons of all nonzero terms after
extracting the common factors give the required entrywise
bounds and $\delta\le C\tau$. Zeros stay zero. This proves
item 1 also for the triangle.

For item 2 put tildes on all restricted quantities. If $Q=0$
there is nothing to check. Otherwise write
\[
           e_*=\max(U-\widetilde U,V'-\widetilde V')/Q,\qquad
           \zeta_*=C e^{-3\kappa r/4}.
\]
Let $Z_J$ be the full output mass at the given offsets, using
\eqref{trirow} and the unmarked terms. On the full triangle
the visit bound implies for either $i$
\begin{equation}\label{trierror}
     (H_i-\widetilde H_i)Q+H_i Q e_*\le \zeta_* Z_J .
\end{equation}
Indeed the first loss has a nonpassing prefix to a mark and
uses a better of the two ordinary continuations. The second
uses either ordinary continuation lost by the restriction,
and all these moves are available among the enlarged choices,
also if they are absent from the particular triangle term.
The stronger nonpassing bound includes losses from the unmarked
terms too.

Consequently the derivative numerator errors with full
denominators are at most $\zeta_*$. The restricted mass at the
same offsets cannot be larger, and is at least
$(1-C\zeta_*)Z_J$ under the stronger assumption, on the common
domain. The determinant comparison therefore works as for the
square. If $e_*<1/2$ the triangle domains differ in area by at
most $C_B e_*$, and the same estimate is trivial for $e_*\ge1/2$,
including an empty restricted triangle. The integral on the
lost part is at most $C_B\zeta_*$ by \eqref{trierror}, since
the integrand times $e_*$ is bounded by $2\zeta_*$.

For the reverse comparison under the stronger assumption,
\eqref{trierror} and the denominator bounds hold also off the
original triangle on the entire square of offsets: for a
given station \eqref{trirow} always includes the ordinary
continuation with extra reward $P_{z+i}$. Under the stronger
assumption an outside-domain lower bound for $Z_J$ can be
ensured by the same test on the full square of offsets.
Alternatively every point of this square has masses within
a factor $e^B$ of those at $(0,0)$, the common vertex in the
closure of the full triangle even in case of zero area.
Thus the added part has integral at most $C_B\zeta_*$ as
well, using its restricted derivative numerators bounded by
the full ones and the denominator comparison. We take the
lower-bound assumption on the closed domain, including this
vertex. This proves the lemma for all sufficiently large $r$.
\end{proof}

