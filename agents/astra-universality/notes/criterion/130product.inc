
\section{A product law at one site}\label{sec:product}

We give a second test on the same local rule. It does not require
association, or a family of stationary measures, or a test on the shape.
An independent solution of one probability identity gives the
curvature, with a formula for all three scale constants. We also use
a local change of orientation to treat the last endpoint of the field.
The first identity is the product measure calculation of
\citet[Lemma 6.2]{Apps}. Our additions are that one tilt suffices, a
strict second derivative follows, and the orientation check can be made
by an identity of two band matrices.

\begin{definition}[Change of orientation]\label{orient}
In matrix multiplication add entries along a product and use $\oplus$
over intermediate sites, with missing entries $-\infty$. A departure
matrix $M$ has entries $\eta_i(x)$ at $(x,x+i)$, $x\in\Z$, $i=0,1$,
using independent copies over $x$. An arrival matrix $\bar M$ uses
$\bar\eta_i(x+i)$ instead, with the same law for its pairs. Say the
law admits a change of orientation if for a distribution of band
matrices $Q$ one can couple
\begin{equation}\label{moveQ}
              Q M=\bar M Q',\qquad Q\indep M,\qquad
          \bar M\indep Q',\qquad Q'\law Q.
\end{equation}
Here $\indep$ denotes independence. Require a deterministic finite
bandwidth, a finite diagonal, and
\begin{equation}\label{Qtails}
   u^5\sup_{x\in\Z}\PP\!\left(
      \max_{y:\, Q(x,y)>-\infty}|Q(x,y)|>u\right)\longrightarrow0.
\end{equation}
This test can also be used after exchanging the steps.
\end{definition}

\begin{theorem}[One independent pair]\label{product}
Assume the rewards have all absolute moments and admit
Definition~\ref{orient}. Suppose there exist independent nonconstant
real random variables $I,J$ with an absolute exponential moment,
independent of the rewards, such that with $X=I-J$,
\begin{equation}\label{prod}
  (T,T-X)\law(I,J),\qquad T=\eta_0\oplus(\eta_1+X).
\end{equation}
Put
\[
 m=\E X,\quad D=\Var X,\quad v=\Var I/D,\quad
 C_*=\frac{(1-v)\E(I-\E I)^3+v\E(J-\E J)^3}{D^2}.
\]
Then $C_*>0$ and the score shape near $v$ is analytic with
\[
  f(v)=\E I-mv,\qquad f'(v)=-m,\qquad -f''(v)=1/C_* .
\]
For both orientations we have the locally uniform landscape limit
with height and space multipliers
\begin{equation}\label{produnits}
         H=(D^2 C_*/2)^{1/3},\qquad A=2H^2/D .
\end{equation}
\end{theorem}

\begin{proof}
\step{Generating nearby tilts}
Change measure on the input of \eqref{prod} by
$e^{\theta X}/\E e^{\theta X}$ for $\theta$ near zero. This preserves
independence. The output difference is exactly the input difference,
so \eqref{prod} holds under the new measure. Write $\mu=\E_\theta X$.
Since $d\mu/d\theta=D_\theta=\Var_\theta X>0$, the analytic function
$P_0(\mu)=\E_\theta I$ is well defined near $m$. Differentiating the
two independent exponential tilts gives
\begin{equation}\label{analytic}
 P_0'(\mu)=\Var_\theta I/D_\theta\in(0,1),\qquad P_0''(m)=C_* .
\end{equation}

\step{Strict sign}
Put $Y=X-m$, $\alpha=\E Y^3/D$, $q(Y)=Y^2-\alpha Y-D$.
Then $q(Y)$ is orthogonal to $1,Y$. The conditional mean of $I$
given $X$ is
\[
             g(X),\qquad g(x)=\E[\eta_0\oplus(\eta_1+x)]
\]
by \eqref{prod}, since $T-(T-X)=X$. By independence and expansion
of the centered moments,
\begin{equation}\label{curvtest}
          D^2 C_*=\E[g(X) q(Y)] .
\end{equation}
The two real roots of $q$ are distinct. Subtract from $g(m+y)$ its
secant through the two roots. The product of the difference with
$q(y)$ is nonnegative by convexity. Equality in expectation would
make $g$ affine on the convex hull of the support of $X$. Indeed
the difference must vanish on that support after translation, including
at the roots. There are at least three support points by independence
and nonconstancy of $I,J$. A convex function vanishing at three
ordered points is zero between the outer ones.

For sums $g$ is strictly convex. For maxima, affinity would imply
that $\eta_0-\eta_1$ has no mass in the open interval
$(l,u)=(\inf\supp X,\sup\supp X)$. For example, the right derivative
of $g$ is the distribution function of this difference. Its slope
on that interval would be $v$, by
$\Cov(I,X)=\Var I$. Thus $\eta_0-\eta_1\le l$ and
$\eta_0-\eta_1\ge u$ must each have positive probability. Both
endpoints are then finite, as are the support endpoints of $I,J$
by independence. On the event $\eta_0-\eta_1\ge u$,
$T=\eta_0$ for every $X$. The law of $T$ given $X$ thus contains
the same nonzero subprobability at every $X$ up to null sets.
But $X>u-\epsilon$ implies $I>\sup\supp I-\epsilon$, and
$X<l+\epsilon$ implies $I<\inf\supp I+\epsilon$. Both events have
positive probability for every $\epsilon>0$. Using $(T,X)\law(I,X)$
gives disjoint required supports for small $\epsilon$. This contradiction
proves strict positivity in \eqref{curvtest}. Decrease the interval
of $\mu$ so that $P_0''$ stays positive.

\step{Matching the pressure}
By \citet[Lemma 6.2]{Apps}, \eqref{prod} at the nearby tilts gives
the stationary differences with mean $P_0(\mu)$ per time step and
$\mu$ per spatial step, independent on each spatial row. All moments
of the differences are locally bounded by the exponential moment.
Iterating the recursion from terminal data with these differences
rather than constant slope changes the mean free score at time $h$
by at most the expected maximum of the centered row walk over $h+1$
stations. This is $o(h)$, for instance by the fourth moment estimate
in that lemma and a union bound. Hence $P(\mu)=P_0(\mu)$.
The estimates \eqref{firstorder} still apply for all absolute moments.
Indeed, in the proof there clip at $h^{1/8}$ instead of $\log^2(2+h)$
and use arbitrarily high moments to undo clipping in any fixed norm.
For continuity at an axis first clip at fixed $K$ and use the path
count in Lemma~\ref{av} to bound the per-step error by
$C\int_K^\infty\sqrt{\PP\{\max_i|\eta_i|>z\}}\,\dd z$.
Thus $P$ is the maximum of $f(x)+\mu x$. Its unique contact is
$P_0'(\mu)$, and inversion of this derivative proves the assertions
about $f$.

\step{Changing the pairing}
We justify extending \citet[Proposition 5.1]{Apps} to \eqref{moveQ}.
The part of that proof through the first spatial modulus uses only
independent pairs with all moments, the stationary differences from
the preceding step and $0<P_0'<1$, $P_0''>0$. It gives the first
spatial modulus for the departure field and hence the last one for
the arrival field, by reversal. The only further use of the special
laws there is to compare the two within a coupling.

On a finite time range start with $Q_s$ of law $Q$ and independent
departure rows. Given the current $Q_s,M_s$, generate
$\bar M_s,Q_{s+1}$ by the conditional law in \eqref{moveQ}. These
are countable products of standard Borel spaces, so conditional laws
exist \citep[Theorems 2.1.22 and 4.1.18]{Dur}. Inductively $\bar M_s$
has its prescribed law independently of previously generated arrival
rows, and $Q_{s+1}$ has the original law independently of these
rows through $s$ and the unused departure data. Thus simultaneously
for every two cuts $s<t$ in the range,
\[
 Q_s G_{s,t}=\bar G_{s,t} Q_t.
\]
Here $G,\bar G$ denote the respective products of the two types of
matrices. Compare the entry $i,j$ on the two sides on a fixed scaled
compact with time gap bounded below, with the time range chosen to
contain its cuts. On the left the first spatial modulus makes all the
scores at the boundedly many possible neighbors of $i$ differ from
$G_{s,t}(i,j)$ by $o_{\PP}(n^{1/3})$ uniformly. On the right use the
last modulus at $j$ for $\bar G$. The change in linear centering is
bounded. Each side includes the diagonal option and log summation
costs at most the logarithm of the band size. All finite entries of
the $Q$'s used are $o_{\PP}(n^{1/3})$ uniformly by \eqref{Qtails}
and the union bound over $O(n^{5/3})$ row indices and times.
This proves exactly the comparison (5.2) of \citet{Apps}. Exchanging
steps amounts to station reflection $x\mapsto t-x$ at time $t$,
preserving the comparison after the corresponding change of speed.

\step{The limit}
The remainder of that proposition now applies. Its row test follows
from \citet[Lemma 6.2]{Apps}, with continuous positive variance
$D_\theta$. Its proof uses independence of future increments of the
spatial row from every maximum over points in the past of that row.
By \citet[Theorem 4.1]{Apps}, the parabolic coefficient in preliminary
units is $1/(2P_0''(m))$. This gives exactly \eqref{produnits}.
\end{proof}

\subsection{Local checks of orientation}

These calculations also give examples of \eqref{moveQ} beyond
a pointwise equality of matrices. Write $E$ for the identity matrix,
$S$ for the unit shift with $S(x,x+1)=0$, and $F=E\oplus S$.
\begin{itemize}
\item If $\eta_0,\eta_1$ are independent, take $Q=E$. If they coincide,
$M=L F$ for the diagonal matrix $L$ of the common entries.
Take $Q=F$ and $\bar M=F L$.
\item If $\eta_0=0\oplus\eta_1$ a.s., then $M=E\oplus L F$ with
$L$ the diagonal of the second entry. Take $Q=F$ and
$\bar M=E\oplus F L$.
\item Suppose a real $Z$ independent of the pair has
$u^5\PP(|Z|>u)\to0$ and the two coordinates of
$(\eta_0+Z,\eta_1+Z)$ are independent. Use an independent diagonal
of copies of $Z$ for $Q$. The entries of $Q M$ on the edges are
mutually independent. Group them by the arriving station. For each
group draw a pair and a common shift from their conditional law given
the two sums. This produces $\bar M,Q'$ of the correct independent
laws. This check includes normalized beta pairs by the splitting
identity in \citet[proof of Theorem 6.1]{Apps}.
\end{itemize}
The last check extends the use of normalization in
\citet[Proposition 5.1]{Apps}. It applies, for example, to a Gaussian
pair of equal marginal variance and negative covariance, by adding
an independent centered Gaussian of variance the negative covariance.
This verifies orientation alone.
