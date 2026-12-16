
\section*{Proof and scope of the reduction}

\begin{proof}[Proof of Theorem~\ref{reduction}]
Let M denote \emph{Planar growth and convergence to the directed
landscape}, the companion manuscript. Its
\companion{5457}{Theorem 51.1} proves \eqref{sharp} for either
choice of aggregation, even with arbitrary fixed affine centering.
It also proves $-f''(v)=2H/A^2$ at the tested speed. The ordinary
derivative here uses \companion{5567}{Lemma 51.3} and the
secant argument following it.

For sufficiency, \eqref{sharp} gives $\E(\omega^-)^p<\infty$
for each $p<5$ with $p>0$, by integrating the tail.
If $\PP(\omega>u)=O(u^{-6})$, use
\companion{5419}{Corollary 50.4} and
\companion{5314}{Theorem 50.3} of M with upper exponent six
and lower exponent $9/2$. This includes bounded upper support.
For the other laws the upper support is unbounded.
At $m=-f'(v)$ the loss
\[
        \psi_m(v+z)= f(v)+f'(v)z-f(v+z)
\]
is asymptotic to $-f''(v)z^2/2$ under \eqref{curvature}.
The dual pressure $P(a)=\sup_{0\le w\le1}(f(w)+aw)$ then has
$P(m+h)-P(m)-hv$ between two positive multiples of $h^2$
for small $h$. Indeed this is the supremum of
$hz-\psi_m(v+z)$. Outside any small interval about zero
$\psi_m$ is bounded away from zero by convexity, and inside
use the two quadratic bounds. These are precisely the
quadratic contact assumptions of
\companion{10471}{Theorem 66.2} of M. It gives \eqref{limit},
with fixed constants
\[
          H=(D^2/(-2 f''(v)))^{1/3},\qquad A=2H^2/D,
\]
where $D>0$ is the variance per unit length in the Brownian
profile of \companion{10255}{Section 66} of M.
\end{proof}

\step{Nondegeneracy}
For a finite upper endpoint translate it to one.
\href{https://arxiv.org/pdf/1404.7786v4\#page=15}{Georgiou,
Rassoul-Agha and Sepp\"al\"ainen, Theorem 2.10 and Remark 2.11}
exclude saturation in every direction when the atom at the upper
endpoint is below the oriented site threshold. Their one-sided
integrability requirement follows from \eqref{sharp}.
At saturation the centered maximum at the central argument is
bounded above by a rounding error. Its limit cannot have the
unbounded upper support of the one-point landscape law, as in
\companion{4473}{M, Section 41.3}.

\step{Other manuscripts}
The following comparisons are conditional on unverified drafts.
For maxima
\href{https://github.com/nitromannitol/KPZ-universality-history/blob/f2a85e7/work/zongrui/General\%20LPP\%20update\%20Dec\%2015\%202pm.tex}{Z.~Yang's group},
Theorems \texttt{th:r5allpower} and \texttt{th:r5allunits},
give all nonsaturated directions under an upper tail of order
$O(u^{-q})$ for any $q>5$ and the negative tail of \eqref{sharp}.
There are additional exact fifth moment classes, including the
condition of \texttt{th:r5allpeak}. For both temperatures
\href{https://github.com/nitromannitol/KPZ-universality-history/blob/ae21069/unified/kpz-unified-proof.tex\#L43584}{L.~Zhang's group},
Theorem \texttt{tails:allfive}, give all such directions above
five, with the paid endpoint condition as in \eqref{sharp}.
The reduction in Theorem~\ref{reduction} uses neither of these
extensions.

\step{The threshold five}
The Flory prediction for the favorable tail and the exponents
below five is discussed by
\citet[Section II, (6)--(7) and Table I]{GLBR}, who trace
the argument to Zhang (1990) and Krug (1991).
See also \citet[Section 3, (7)]{BBP}. Their favorable events
are deep energy minima, corresponding to large positive
rewards here. The project simulations
\citep[Sections 1--3 and 5]{Num} support the predicted
exponents for $2<\alpha<5$. For rewards above the fluctuation
scale they also compare the clipping gain with a quantity
that vanishes exactly when $u^5\PP(\omega>u)\to0$.

Only the first step of the necessity proof shares this
single-scale mechanism. It detects large rewards directly
through continuity of the field. For the full moment we
bound the sum over disjoint ranges of smaller rewards
using the change in two passage values when two neighboring
rewards vary. This distinguishes, for example,
$u^{-5}/\log u$ from $u^{-5}/\log^2 u$ on the favorable
side. We do not prove the predicted exponents below five.
