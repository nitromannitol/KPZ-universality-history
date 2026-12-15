
\section{Intrinsic units and Brownian prices}\label{sec:units}

\subsection{What the second difference determines}

Use a concave finite shape $f$ near $v$ and set
\[
 d_v(u)=f(v)-\tfrac12(f(v+u)+f(v-u)).
\]
For a positive height $Q_n$ and a width $W_n$ the intrinsic equations
of \citet[(1.3)--(1.4)]{AP} in the score convention are
\begin{equation}\label{intrinsic}
                 n d_v(W_n/n)=Q_n,\qquad W_n=Q_n^2 .
\end{equation}
For a variant calibrated to Brownian variance $D>0$ put instead
$W_n=\alpha Q_n^2$ with $\alpha=2/D$.

\begin{lemma}\label{intrin}
Let $\alpha>0$. If $v$ belongs to the interior of no affine interval
of $f$, then for all large $n$ the equations with
$W_n=\alpha Q_n^2$ have exactly one positive solution in the domain
of $d_v$. We have $W_n/n\to0$. For $a>0$,
\[
 \frac{d_v(u)}{u^2}\longrightarrow a\quad(u\downarrow0)
 \quad\Longleftrightarrow\quad
 \frac{Q_n}{n^{1/3}}\longrightarrow (a\alpha^2)^{-1/3}.
\]
The equivalence holds also for two-sided comparability with positive
finite constants.
\end{lemma}

\begin{proof}
The function $d_v$ is convex, positive for $u>0$ and vanishes
at zero. Thus $d_v(u)/\sqrt u$ increases strictly from zero, since
$d_v(u)/u$ is nondecreasing and locally bounded on the right
of zero. For $u_n=W_n/n$ the ratio must be $(\alpha n)^{-1/2}$,
giving the assertions about solutions, with continuity at interior
arguments. Further
\[
 \frac{d_v(u_n)}{u_n^2}=\frac{n}{\alpha^2 Q_n^3},
 \qquad
 1\le \sqrt{u_n/u_{n+1}}\le \sqrt{(n+1)/n}.
\]
Interpolate by monotonicity of $d_v$ between these arguments.
\end{proof}

Only symmetric loss occurs in this lemma. For example, different
negative multiples of $u^2$ to the left and right of zero give a
concave shape with the displayed limit but no second derivative
there. A corner can even give bounded $Q_n$. At a twice differentiable
velocity with $-f''(v)>0$, $a=-f''(v)/2$. Thus for the calibrated
variant the multipliers are
\[
       H^3=\frac{D^2}{-2 f''(v)},\qquad A=\frac{2H^2}{D}.
\]
They solve $(-f''(v))A^2/(2H)=1$ and $DA/H^2=2$.
For \citet[Theorem 40.2, (40.3)]{M}, take $D=2\Gamma^{\rm rev}$
from the reversed boundary experiment. For Theorem~\ref{product}
take $D=\Var(I-J)$. In these theorems the calibrated $Q_n,W_n$
can replace $H n^{1/3}, A n^{2/3}$ by deterministic changes tending
to the identity on the scaled compact sets. If the boundary variance
is zero the calibration is unavailable, even if \eqref{intrinsic}
still gives the two powers. Proposition~\ref{betacurv} gives precisely
such a warning about using shape alone.

\step{The comparison with the public first-passage proof}
In \citet{AP} the exponential moment and usefulness enter without
curvature. Lemma 2.2 locates heavy traversals on sufficiently cheap
paths by comparison with the raised law. Proposition 11.2 gains by
inserting fresh edges between separated starts. Theorem 13.1 proves
a power lower bound on the tangent cost, then Theorem 14.1 gives
$\Var T_{n,t}\asymp R(n,t)^2$ uniformly for $|t|\le1$, with the
uncalibrated choice $\alpha=1$. This is a pair of inequalities with
constant factors. Section 23 proves uniform positive curvature and
H\"older regularity of the second derivative. Theorem A concerns
fluctuations and curvature. The public paper links the separate
\href{https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261214T084954Z/landscape.pdf}{landscape proof}
and \href{https://github.com/scottnarmstrong/FPP-fluctuations}{formalization repository}
on its first page. No verification of the present paper by those
files is claimed.

For unbounded costs \eqref{intrinsic} need not even be comparable
to an actual standard deviation. For example in the stress test of
\citet[Section 25.1]{Apps} the tail of the cheapest of four costs
has exponent $1/2$, so even the mean of a nontrivial distance is
infinite. The norm and its curvature still exist by
\citet[Corollary 41.1]{M}.
