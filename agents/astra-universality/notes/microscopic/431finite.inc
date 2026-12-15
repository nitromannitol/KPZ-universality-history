\subsection{A finite test for a directed reward pair}\label{sec:finite}

Suppose we are given the law of the pair and $0<v<1$, and wish to check the direction condition without knowing the shape. At positive temperature just require that the pair is nonconstant. Here is one for maxima. It uses only finite path problems, one-dimensional integrals and inequalities between piecewise linear functions.

For each integer $k\ge2$ put $M=k^{1/8}$ and let $L_k$ be the least concave majorant on $[0,1]$ of the $k+1$ numbers $k^{-1}\E G(0,0;j,k)$ at $j/k$. Write $L_k^M$ for the same function computed with both rewards clipped to $[-M,M]$. Put
\begin{align*}
     p(u)&=\PP\{\max_i|\eta_i|>u\}\,,\\
     T_k&= L_k^M+
           16e\int_M^\infty\sqrt{p(u)}\dd u
                     +\frac{\log(k+1)+2e^2 M^2}{\sqrt k}\,,\\
     I_k(m)&=\left\{z\in[0,1]:
              T_k(z)+mz\ge \max_{0\le x\le1}(L_k(x)+mx)\right\}\,.
\end{align*}
Let $b(z)=(1-z)b_0^++z b_1^+$ for $0<z<1$. The test is
\begin{equation}\label{finitecheck}
   \exists k\ge2\quad
   \bigcup_{\{m:\ v\in I_k(m)\}} I_k(m)
               \subset \{z\in(0,1):T_k(z)<b(z)\}\,.
\end{equation}
For a given $k$ this is a finite decision with exact law integrals. Indeed the labels placing $v$ in $I_k$ form a bounded interval by the two endpoint inequalities. The forbidden set is the union of the two endpoints and finitely many closed intervals on each of which $T_k$ is affine. To test whether a given $I_k(m)$ meets such an interval it suffices to test its two ends. Membership of each fixed point is a finite list of linear inequalities in $m$.

\begin{lemma}\label{shorttest}
The test \eqref{finitecheck} is equivalent to \eqref{labelsteps} and \eqref{sat} for every label supporting $v$. If either reward is unbounded above, or
\begin{equation}\label{thinatom}
                \PP(\eta_0=b_0^+)+\PP(\eta_1=b_1^+)<1\,,
\end{equation}
the test holds for every interior $v$.
\end{lemma}


\begin{proof}
We have
\begin{equation}\label{brackets}
                   L_k\le f\le T_k\,,\qquad
             \|T_k-L_k\|_\infty\longrightarrow0\,.
\end{equation}
The lower bound follows from \eqref{lshape} and concavity. Clipping changes either a prescribed-end mean per step or the shape by at most the integral term, by the list count of Section~\ref{sec:projection}. In detail, for duration $n$, at $r$ visits with rewards over the absolute threshold $u$ the union bound there is at most $(2e n\sqrt{p(u)}/r)^{2r}$. Summing the minimum with one gives at most $16e n\sqrt{p(u)}$ by using the geometric bound from $r\ge4e n\sqrt{p(u)}$, retaining the first squared factor when this threshold is below one. Integrate over $u\ge M$.

For the clipped array, expose the independent time layers in one $k$-step block. The martingale differences of a prescribed score are at most $2M$ in absolute value by replacement of a layer. For $\lambda=k^{-1/2}$ the conditional log moment generating function of each at $\lambda$ is at most $2e^2 M^2\lambda^2$ by Taylor expansion. In $l$ blocks there are at most $(k+1)^l$ lists of block displacements. For any given list ending at velocity $x$, its total has mean at most $lk L_k^M(x)$ and the block scores are independent. Bound the exponential of the maximum by the sum of exponentials and use Jensen. The mean per step is at most
\begin{equation*}
                L_k^M(x)+
              \frac{\log(k+1)}{\lambda k}+2e^2 M^2\lambda\,.
\end{equation*}
Let $l$ increase with a nearest terminal station to any given velocity. This proves the upper bound. Uniform convergence follows by \eqref{lshape2}, continuity of $f$, and the integral estimate for $L_k^M-L_k$.


Every contact belongs to $I_k(m)$ by \eqref{brackets}, proving sufficiency. Conversely if the test fails for arbitrarily large $k$, take a violating pair $m_k,z_k$. The endpoint inequalities bound $m_k$ uniformly since $v$ is interior and $T_k$ bounded. Take a converging subsequence of the pairs. By \eqref{brackets} both $v$ and the limiting $z$ are contacts at the limiting label, and $z$ is an endpoint or $f(z)\ge b(z)$. This contradicts the two requirements.

For finite upper endpoints satisfying \eqref{thinatom}, choose $a>0$ so that $\sum_i \E\exp(a(\eta_i-b_i^+))<1$ by bounded convergence. The expectation of the sum of these exponential weights over paths of length $n$, multiplying along each path, decays exponentially. Hence the shape is strictly below $b$ by a uniform amount. Neither axis can support by the argument of Section~\ref{sec:pressure} since both rewards are nonconstant. With an infinite upper endpoint there is no interior saturation. If one reward is constant, it also cannot supply an axis contact. Indeed $P(m)\ge\E\max(\eta_0,\eta_1+m)$ by the one-step comparison in the departure rule, strictly above the deterministic offer. This proves the lemma.
\end{proof}


\subsection{Short direction checks}

\step{Vertex rewards}
Take $\eta_0=\eta_1=\eta$ nonconstant. For the logarithmic sum every interior velocity is allowed. For the maximum write $p$ for the mass of the top value, zero if there is none. For oriented \emph{site} percolation on the square lattice let $p_c^{\rm site}$ denote the critical probability and $\beta_p$ the right edge speed in the station coordinate for $p>p_c^{\rm site}$, from the nonpositive half-line. Exclude precisely
\begin{equation}\label{badcone}
     \begin{cases}
       \varnothing & p<p_c^{\rm site}\,,\\
       \{1/2\} & p=p_c^{\rm site}\,,\\
       [1-\beta_p,\beta_p] & p>p_c^{\rm site}\,.
     \end{cases}
\end{equation}
Indeed at a finite upper endpoint shift it to one and use \citet[Theorem 2.10 and Remark 2.11]{GRS}. Their limit agrees with $f$ by \eqref{lshape2} and the deviation bound there. They give equality to the upper endpoint precisely on this set, with derivative zero there including the boundary. Thus a support at any other interior velocity has no saturated contact. The axis contacts were excluded in Section~\ref{sec:pressure}. The exclusion is necessary with the centering \eqref{basicK}. On the set \eqref{badcone} every score is at most the upper endpoint times the duration, and the centered score is nonpositive. But $\PP(\DL(0,0;0,1)>0)>0$. For example this follows already by Theorem~\ref{fieldbase} for points at $m=0$, using Corollary~\ref{regular} at a sequence of retained times, \eqref{cubicscale} and the closed event inequality at a strictly positive threshold.

Association of the equal pair follows by the independent-copy formula for covariance of increasing functions of a scalar. These checks include Bernoulli laws, bounded log-concave examples, the Gaussian law and a rate-one exponential plus an independent bounded or Gaussian perturbation, since all satisfy \eqref{earlytail}. Changing either endpoint convention in a vertex model costs at most the two absolute endpoint rewards. On every polynomial box these are bounded by $\Lambda$ with rapid error and have polynomial moments. The interpolation estimate in Proposition~\ref{modulus} thus gives the same limit and moment conclusions for all four choices, jointly.


\step{Edge rewards}
An independent pair with the two marginals satisfying \eqref{earlytail} is associated, by conditioning on one variable and using the scalar comparison twice. The same applies to coordinatewise nondecreasing functions of a finite list of independent variables, for instance a common vertex reward plus independent bonuses on the two incoming edges. Use \eqref{finitecheck}, or the automatic cases of Lemma~\ref{shorttest}, for maxima and just nonconstancy of the pair for sums.

\step{Ballistic deposition}
At a mark the new height is the maximum of the old height plus one and the two neighboring heights plus $a$. Thus the paths of Section~\ref{sec:rules} give its kernel, including ordinary deposition at $a=0$. All velocities in $(-1,1)$ are allowed by Section~\ref{sec:pressure}.

In these direction checks the supporting labels of each allowed velocity form a compact interval in the open admissible range. Indeed interior secants bound the labels and the support graph is closed. By \eqref{holgrad} the interval is a singleton, and the same compact margin persists on a sufficiently small neighborhood. Thus one uses $m=-f'(v)$ in Theorem~\ref{fieldbase}, uniformly on compact subintervals of the indicated velocity sets.

\step{Poisson forcing}
Every real velocity is allowed with $m=v$. A positive constant multiplying the quadratic cost is reduced to one by dividing the rewards and the score by the same constant. The field conclusion includes independent bounded positive point rewards at any positive intensity. With unit rewards and unit intensity it gives convergence for the negative of the action in \citet[(2.1)]{BCK} with zero boundary price. We give the joint assertion with the global solution next.

