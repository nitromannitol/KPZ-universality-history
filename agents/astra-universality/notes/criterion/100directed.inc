
\section{Testing a direction from the law of one pair}\label{sec:pair}

Use i.i.d.\ copies of $\eta=(\eta_0,\eta_1)$ on $\Z^2$. The steps are
$e_i=(i,1)$ for $i=0,1$. Pay the corresponding entry of the pair at
departure, or throughout at arrival. Work with maxima or logarithms of
sums of exponentials, denoted by $\oplus$. Assume
\begin{equation}\label{exp}
                \E e^{c\max_i|\eta_i|}<\infty\quad\text{for some }c>0.
\end{equation}
Until the field conclusion we allow \emph{arbitrary} dependence inside
the pair. Use $G_h(j)$ for the score from $(0,0)$ to $(j,h)$.
On $[0,1]$ let $f$ be the limiting score per step,
$P(m)=\max_x\{f(x)+mx\}$. A contact of $m$ is an attaining $x$.
For either rule we use the following functions of the input law,
\begin{equation}\label{ceiling}
 C(m)=\operatorname{ess\,sup}\big(\eta_0\oplus(\eta_1+m)\big),
 \qquad s(v)=\inf_{m\in\R}\{C(m)-mv\}\qquad(0<v<1).
\end{equation}
The deterministic tilt $m$ prices net displacement. For a real number
$z$ set $z^-=\max(-z,0)$ and $z^+=\max(z,0)$.

\begin{theorem}[Saturation and affine intervals]\label{faces}
Under \eqref{exp} the following are equivalent at any $0<v<1$.
\begin{enumerate}
\item There is a strict gap $f(v)<s(v)$.
\item Either $s(v)=\infty$ or for some integer $h\ge1$, $m\in\R$
and $0<\lambda\le1$,
\begin{equation}\label{law}
 \sum_{j=0}^h\E\exp\{\lambda[G_h(j)+m(j-hv)-h s(v)]\}<1 .
\end{equation}
\item The following input test passes.
\begin{itemize}
\item For maxima let $b_i=\operatorname{ess\,sup}\eta_i$. If both
are finite, some $\epsilon>0$ satisfies
\begin{equation}\label{nochain}
 \lim_{h\to\infty}\PP\{\exists\text{ path to }(\lfloor hv\rfloor,h)
   \text{ from }(0,0)\text{ with }\sum (b_i-\eta_i)\le\epsilon h\}=0 .
\end{equation}
The step index and the pair used in each summand are those of that step.
An infinite upper endpoint passes automatically.
\item For logarithmic sums there is no $m\in\R$ and $c_*>0$ with
\begin{equation}\label{propagate}
              e^{\eta_0}+e^{m+\eta_1}=c_*\quad\text{a.s.},
              \qquad v=\E e^{m+\eta_1}/c_* .
\end{equation}
\end{itemize}
\end{enumerate}
Moreover, \emph{every nontrivial affine interval of $f$ for maxima is
saturated throughout its interior}, where saturation means $f=s$.
For logarithmic sums $f$ is strictly concave, even for a deterministic
pair. At a saturated interior speed no fixed linear centering and fixed
positive units give the directed landscape limit.
\end{theorem}

The test in \eqref{law} uses only a finite product of the input law.
With a strict inequality one may search over rational parameters when
$s(v)<\infty$. The finite maximum in a single box is a finite expression
in the input variables. There is no test of a fluctuation exponent.
The assertion about affine intervals removes a further direction check
in \citet[(41.2)]{M}. We prove it in Sections~\ref{sec:average}
and~\ref{sec:face}.

\subsection{Best attainable score}

Here and below the first-order estimates used for either orientation are
\begin{equation}\label{firstorder}
 \E G_h(j)\le h f(j/h),\qquad
 \E\max_{0\le j\le h}|G_h(j)-h f(j/h)|=o(h).
\end{equation}
The proof in \citet[Section 3.1, (3.2)--(3.3)]{M} uses only independent
sites and \eqref{exp}. It gives continuity and concavity on $[0,1]$.
Indeed its ingredients are concatenation at deterministic stations,
a path count near the axes and bounded differences after clipping the
pairs. Reversing time, station and direction of travel preserves the
law of each individual score with the opposite convention. We can
work at departures.

\begin{lemma}\label{support}
At every interior velocity $v$,
\[
      s(v)=\lim_{h\to\infty}
          h^{-1}\operatorname{ess\,sup}G_h(\lfloor hv\rfloor).
\]
For maxima $s(v)=(1-v)b_0+vb_1$.
\end{lemma}

\begin{proof}
The tilted free score over all stations is at most $h C(m)$ by iteration
of the one-step bound. For a maximum, prescribe one path and make its
steps approach their individual upper endpoints. This has positive
probability for every fixed precision by independence at distinct
sites. The same lower bound handles an infinite upper endpoint in either
rule.

For sums with both upper endpoints finite put
$e(x)=-x\log x-(1-x)\log(1-x)$ with $0\log0=0$. For a pair
$(a,b)$ in the topological support of the law one can achieve per
step $(1-x)a+xb+e(x)$ in this limiting sense. Indeed, require all
pairs in the finite cone to be within $\epsilon$ of $(a,b)$, and use
$\log\binom hj=h e(j/h)+O(\log(2+h))$. This estimate follows by
evaluating a binomial probability at a mode. One can achieve any
finite convex combination at the corresponding average velocity by
concatenating blocks, rounding their lengths and displacements with
bounded errors. To see the last assertion, take integer block lengths
summing to $h$, within one of their desired values. Round each
displacement down and redistribute the bounded discrepancy, increasing
or decreasing within capacity. There is room since $0<v<1$.

The supremum $g$ of these combinations at each velocity is finite,
concave, and
\[
 \sup_x(g(x)+mx)=\sup_{(a,b)}\log(e^a+e^{b+m})=C(m),
\]
by optimization in $x$ for each pair. A supporting line to $g$ at
$v$ thus gives $g(v)=s(v)$, proving the reverse inequality.
\end{proof}

\subsection{The finite integral and the one-site test}

\begin{proof}[Proof of Theorem~\ref{faces} except for the affine intervals]
For finite $s(v)$ both upper endpoints are finite. For a fixed endpoint
or the logarithmic sum or maximum over any deterministic nonempty
set of admissible endpoints, let $Z$ be the score with any
deterministic prices at the endpoints. Uniformly,
\begin{equation}\label{mgflayer}
 \log \E e^{\lambda(Z-\E Z)}\le C h\lambda^2\qquad(0\le\lambda\le1).
\end{equation}
To verify this, replace one time layer by the upper endpoints
$(b_0,b_1)$. Given all other layers, the nonnegative drop upon restoring
the random layer has second moment at most $C$. Use a maximizer before
restoration, or Jensen's inequality with the old path probabilities
for a logarithmic sum. Exactly one step of a path is there. In the
martingale exposing the layers, the next difference is consequently
bounded above by $C$ and its conditional second moment is bounded by
$C$, by averaging the drop over future layers. Taylor's inequality
$e^x\le1+x+C' x^2$ for $x\le C$ gives \eqref{mgflayer} by iteration.

If $f(v)<s(v)$ choose $m$ supporting at $v$. The logarithm of the left
side of \eqref{law} is at most
\[
  \log(h+1)-\lambda h(s(v)-f(v))+C h\lambda^2 ,
\]
by \eqref{firstorder}. Choose $\lambda$ small and then $h$ large.
Continuity permits rational choices. Conversely, concatenate $l$
independent slabs of height $h$. The exponential moment of the tilted
free score minus $lh s(v)$ with the same station centering as in
\eqref{law} is bounded by the $l$th power of its left side. Indeed,
sum over lists of slab displacements using
$(\sum a_i)^\lambda\le\sum a_i^\lambda$ for $a_i\ge0$, or bound a
maximum by a sum. Each list uses independent slabs. Taking logarithms,
Jensen's inequality at a prescribed endpoint $\lfloor lhv\rfloor$
and \eqref{firstorder} give a strict gap.

For maxima \eqref{nochain} now follows in both directions by
\eqref{firstorder} and Lemma~\ref{support}. For sums take a minimizing
$m$ in \eqref{ceiling} when $s(v)$ is finite. This is possible since
$C(m)-mv$ is continuous and tends to infinity at both ends. The
expected total tilted mass through $h$ steps is
$(\E[e^{\eta_0}+e^{m+\eta_1}])^h$, by independence. Thus equality
$f(v)=s(v)$ requires constancy of the one-step mass by Jensen's
inequality. On normalizing by that constant $c_*$, the expected
endpoint probabilities are binomial with parameter
$p=\E e^{m+\eta_1}/c_*\in(0,1)$. For $v\ne p$ the probability at
$\lfloor hv\rfloor$ is exponentially small, by the binomial estimate
above and strict concavity of $e$. This gives strict loss by Jensen
again.

At $p$ the random total normalized mass is exactly one. Its mass
outside every fixed open neighborhood of $p$ in velocity tends to
zero in probability by the binomial estimate and Markov's inequality.
With probability tending to one at least one endpoint in that
neighborhood has mass at least $1/(2h+2)$. By \eqref{firstorder}
and continuity, $f(p)+mp=\log c_*$, proving saturation. These arguments
also apply whenever \eqref{propagate} holds without a prior choice of
minimizer. A nonconstant pair has at most one such tilt since two
distinct identities solve for both weights.

Finally at saturation there is a deterministic upper bound
$h f(v)+O(1)$ at $\lfloor hv\rfloor$ for every $h$, from the tilted
bound or the upper endpoints. The first-order limit forces this time
centering. The directed landscape has strictly positive probability
of a positive value at $(0,0;0,1)$, as used in
\citet[Section 41.3]{M}. This excludes its limit even at that pair.
\end{proof}
