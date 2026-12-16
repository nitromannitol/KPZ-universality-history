
\subsection*{Which field estimates suffice for a product?}

\begin{theorem}[An equivalence for products]\label{thm:kfield}
\proved Under \textup{(S,I)} at an interior velocity, convergence
on page one is equivalent to the weak test in \eqref{ktests}
and the following three estimates for some fixed centering.
\begin{enumerate}
\item The centered scores have a tight modulus on pairs of
ordinary stations \eqref{ordinarykernel}.
\item At unit time the error at any fixed spatial offset from
a single downward parabola has upper limiting tails of every
power, uniformly in the choice of offset.
\item On one remote profile, moving a group of prices to
the right has to first order the effect of a centered Gaussian
price of positive variance per unit displacement.
\end{enumerate}
The precise tests are \eqref{onemod}, \eqref{onesize} and
\eqref{lagmean} below, using all spatial arguments in continuous
space and \eqref{ordinarykernel} for the first. In particular,
there is no extra hypothesis about paths or composition in
the limit. With $\lambda$ the coefficient of parabolic loss
and $D$ the variance rate, the units are
\begin{equation}\label{kunits}
             H=(D^2/(4\lambda))^{1/3}\,,\qquad A=2H^2/D\,.
\end{equation}
\end{theorem}

The three estimates are restrictions on the field. A microscopic
proof of the proposed criterion must still obtain them from
\textup{(N,$\mathrm T_0$)}. A sharp converse for the weaker tests would also require the positive
moment in \eqref{ktests}.

\begin{proof}
\step{Necessity}
Use Theorem~\ref{thm:kend}. In units $A=H=1$ of the estimates
the limiting field is $H\DL(x/A,s;y/A,t)$. At duration one
the parabolic coefficient is $\lambda=H/A^2$, and the errors
have the scaled GUE Tracy--Widom law
\citep[Definitions 1.2 and 10.1 and Theorem 2.3]{DOV}.
This gives \eqref{onesize}, using closed exceedance events in
the upper limit. At time zero the limiting profile started
from zero at time $-L$, with its value at zero subtracted, has
law
\begin{equation*}
 H L^{1/3}\left\{\mathcal A_2(x/(A L^{2/3}))-\mathcal A_2(0)
                       -x^2/(A^2 L^{4/3})\right\}\,,
\end{equation*}
where $\mathcal A_2$ is the stationary Airy process.
By \citet[(1.6)]{Pim} this tends on every finite list to
two-sided Brownian motion of variance rate $D=2H^2/A$.
One may translate the leftmost point to zero and repin.
The exponential test in \eqref{lagmean} is bounded and the pin
cancels. For Brownian motion the effect of inserting a gap
$d$ is multiplication of the characteristic function by
$\exp(-Dd/2)$, by independent increments and stationarity of
increments to the right of the gap. This proves necessity and
the stated units.

\step{Order, superadditivity and time independence}
For sufficiency Theorem~\ref{thm:kend} gives the full modulus.
The argument from \eqref{onemod} and \eqref{onesize} below now
gives tightness. The product has the required order by
Proposition~\ref{prop:rate}. Superadditivity through a fixed
point is exact except for a log integral with length measure.
There restrict the intermediate position to the unit interval
starting at that point. Its length is one, and both scaled
profiles vary by $o_{\PP}(1)$ there. We obtain \eqref{atcuts}.
Disjoint time intervals use independent factors. We prove the
remaining strip estimates for any finite lists at once.

\step{A side of a strip}
Work first with duration $n$, preliminary units $A=H=1$ and
moving spatial coordinates, so the physical location of
a side $a=y\pm R$ at integer time $j$ is $vj+n^{2/3}a$.
Restrict every intermediate position to the moving strip
$[y-R,y+R]$ in scaled coordinates. Its score $K_R^n(x,y)$
is at most the full score. At an internal cut the aggregate
over the strip is at most the supremum plus $O_R(\log n)$ in
raw units, since the strip has measure $O_R(n^{2/3})$. Thus
the last two lines of \eqref{atsides} hold. To prove the first
line split the remaining contributions into those visiting a
thin band about a side and those jumping across it. All affine
terms cancel in the comparisons below. Aggregation still
precedes height rescaling for logarithmic sums.

Write $w_n=n^{1/3}$ in physical space. At an intermediate layer
$j$ first consider all terms passing within $w_n$ of the side.
Extend the prefix from each position $z$ in this band to the
side at time $2n$, and extend the suffix backwards to the side
at time $-n$. In maxima the sum of the two extended scores
bounds the contribution plus the two extensions. For log sums
or integrals one must justify this comparison after integrating
in $z$. Suppose $j\le n/2$. The suffix score oscillates by
$o_{\PP}(n^{1/3})$ after centering on the band, uniformly in $j$,
by the full modulus. The same holds for both extensions.
The aggregate of the prefixes over the band plus the infimum
of the first extension is bounded by the forward extended score.
The supremum of the suffixes plus the infimum of the second
extension is bounded by the backward extended score up to the
oscillation error, since the band has measure at least one.
For $j>n/2$ use the oscillation of the prefixes. Thus in scaled
units the subtraction is at least $L^n(a)-o_{\PP}(1)$ as in
\eqref{atsides}. This reasoning uses the centered factors,
obtained by subtracting $b+c(z'-z-v)$ on a transition $z\to z'$.

\step{A jump over the band}
Consider a transition $u\to z$ on the right, with $u$ below
the side by more than $w_n$ at layer $j$ and $z$ above it
by more than $w_n$ at $j+1$. For positions $p,q$ within $w_n/2$
of the respective sides at these times, order gives
\begin{equation}\label{jumpover}
 K_{j+1}(u,z)+K_{j+1}(p,q)
 \leq K_{j+1}(u,q)+K_{j+1}(p,z)\,.
\end{equation}
Here and below we can subtract the affine terms just given.
The same comparison applies to the other side. The aggregate
over the central $p,q$ on the left has centered score at least
$-o_{\PP}(n^{1/3})$ uniformly over the layers. Indeed take $p$
in a unit interval about the side and $|q-p|\le L_i$ with
$i=\lfloor\log_2(\epsilon n^{1/3})\rfloor$. These positions
are allowed for every fixed small $\epsilon$ at all large $n$.
Use item 1 of the modulus proof. The affine corrections cost
$O(1+L_i)$, and $\epsilon$ can be arbitrarily small.

Add the prefix to $u$, suffix from $z$, the extension from
time $-n$ to $p$ and the extension from $q$ to time $2n$.
Aggregate over all four positions. The right side splits into
two extended scores, bounded by the full scores from $(x,0)$
to $(a,2)$ and from $(a,-1)$ to $(y,1)$ in scaled coordinates.
The left side contains the score of the crossing terms plus
the auxiliary central aggregate and at least the sum of the
infima of the two extensions. In scaled units that last sum is
at least $L^n(a)-o_{\PP}(1)$ by the full modulus at durations
at least one. This proves the desired comparison, including
for positive temperature. For a first or last transition use
the prescribed endpoint for $u$ or $z$ without integrating it.
There are $O(n)$ choices of bands, jumps, sides and times,
so the logarithmic sum costs $O(\log n)$ more in raw units.
Every exiting sequence has one of the two kinds of visits.
This proves \eqref{atsides}.

\step{Approximating by independent strips}
For two groups of terminal positions separated by $3R$, at
each layer take the hulls of the intervals used by each strip
in the adjacent layers. Distinct groups have gap at least
$R n^{2/3}-O_v(1)$. Merge intervals with gap less than
$R n^{2/3}/2$. Each resulting interval involves only one group,
and has length $O_l(R n^{2/3})$ for $l$ fixed terminals.
By (I) we may approximate the restrictions on all merged
intervals by independent copies with error at most $n^{-3}$
in raw scores, except with probability $O_l(n^{-3})$ per layer.
Do this independently over the layers. On success every
restricted list differs by at most $n^{-2}$ from the list
computed with these copies, with all missing entries matched.
Indeed each product has $n$ factors and either aggregate is
nonexpansive in the uniform norm. Thus the two groups admit
independent approximations with vanishing error in probability.

The proof of \citet[Proposition 2.1]{Apps} applies with these
approximations. More explicitly, in its last bounded Lipschitz
comparison replace the restricted lists, using zero for
missing entries, by the independent lists just constructed.
For the joint law and for each marginal the additional error
tends to zero for each fixed mesh, which is all that is needed
before passing to arbitrarily fine meshes. A fixed other duration
uses its rounded actual duration in place of $n$. Hence every
limit satisfies conditions 1 and 2 of \citet[Theorem 1.1]{Apps}.
The proof beginning at \emph{A profile from the scores} below
uses only these conditions and \eqref{lagmean}. It identifies the
limit and gives \eqref{kunits}, proving sufficiency.
\end{proof}
