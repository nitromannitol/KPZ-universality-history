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


\subsection{Solvable pairs and the role of association}\label{sec:solvable}

Use the conventions of \citet[Table 1]{Apps}. For $t>0$ let $Z_t$ have one of three laws. For logarithmic sums use the logarithm of a gamma variable of shape $t$ and rate one. For maxima use either minus an exponential of rate $t$, or minus a geometric variable with survival $e^{-tk}$ at integers $k\ge0$. Take independent $U=Z_\kappa,V=Z_b$ with $\kappa,b>0$, and put $W=U\oplus V$. Use the first coordinate at the step of station increment zero. These are the pairs and ranges, including the zero-temperature versions. For the names see \citet[(1.7)--(1.10)]{CN}.
\begin{center}\small
\begin{tabular}{@{}llccc@{}}
\toprule
Family & Rewards & Log gamma base & Exponential base & Geometric base\\
\midrule
Log-gamma & $(-U,-U)$ & $(0,1)$ & $(0,1)$ & $(0,1)$\\
Strict-weak & $(U,0)$ & $(0,1)$ & $(0,1)$ & $(0,e^{-\kappa})$\\
Inverse-beta & $(W-U,V-U)$ & $(0,1)$ & $(0,1)$ & $(0,1)$\\
\bottomrule
\end{tabular}
\end{center}
Swapping the coordinates reflects the range by $v\mapsto1-v$.

\begin{proof}[Verification]
Every base has an absolute exponential moment of some positive order, by the gamma density at zero and infinity, or by the waiting-time tails. Since $|W|\le|U|+|V|+\log2$, \eqref{earlytail} follows. Each pair is nonconstant and associated. For the first two apply the scalar comparison to $-U$ and $U$ respectively. For inverse-beta, both coordinates are increasing functions of the single difference $V-U$, since $W-U=0\oplus(V-U)$. Thus they are also coordinatewise increasing in $(-U,V)$. The positive-temperature ranges follow. At zero temperature the first and third pairs have unbounded upper support in at least one coordinate. Use Lemma~\ref{shorttest}.

For strict-weak maxima the second coordinate is constant. The finite test can be checked by the simple stationary calculation in \citet[Lemma 6.2 and the gamma row in the proof of Theorem 6.1]{Apps}. We recall how it gives the required direction condition without using a field limit. With $\phi_t=\E Z_t$, take a terminal profile with independent increments of law $Z_r$, $r>0$. One update preserves this increment law and has mean change at a fixed station $\phi_{\kappa+r}$. Indeed for independent $X=Z_r$ and $U$, $T=\max(X,U)$ has law $Z_{\kappa+r}$ independent of $X-U$ by memorylessness, so $T,T-X$ are independent. The new increments are differences of these two components from adjacent sites. Iteration gives
\[
                       P(\phi_r)=\phi_{\kappa+r}.
\]
In fact replacing the random terminal by its mean changes the expected free score by $o(n)$ in $n$ layers, since the maximum centered partial sum on the $n+1$ reachable stations is $o(n)$ in first norm by the fourth moment and a union bound. Use Section~\ref{sec:pressure}. Now $\phi_t=-1/t$ or $-1/(e^t-1)$, respectively. Hence $P'(\phi_r)=\phi'_{\kappa+r}/\phi'_r$ increases strictly from zero to one or to $e^{-\kappa}$, with positive derivative throughout. For the geometric ratio use $e^{-\kappa}(1-e^{-r})^2/(1-e^{-r-\kappa})^2$. At each of these labels the unique contact is interior, and $f$ is strictly concave locally by inversion. It is strictly negative there, since $f\le0$ everywhere and $f(1)=0$. This proves \eqref{labelsteps} and \eqref{sat}, and the support at that velocity is unique by the same inversion. Lemma~\ref{shorttest} now applies. At the omitted interior velocities failure follows from \citet[Proposition 6.3]{Apps}.
\end{proof}

\step{Why association cannot simply be deleted}
For the beta pair $(U-W,V-W)$ the coordinates are oppositely monotone in $V-U$ with strictly negative covariance. Indeed the independent-copy identity has nonpositive integrand, strictly negative when the two differences have opposite signs, an event of positive probability also for both waiting-time choices. Truncation at large absolute values preserves this strict inequality. In particular there need not be an increasing coupling on conditioning on a favorable event for one coordinate. For the positive-temperature pair $(\log B,\log(1-B))$ with $B$ beta of parameters $\kappa,b$, the events $B>1/2$ and $1-B>1/2$ have positive probabilities and are disjoint. Even the comparison of Lemma~\ref{disjoint} fails for one coordinate when one test or the other may use it. Give each test also the unconditional choice with empty support, allowing exactly one test to take that choice. The resulting union has probability one and its probability with separate copies is strictly smaller. Also \eqref{sepvalues} fails at $m=0$ for three equal child values since the two exponential weights sum to one.

There is a genuine obstruction in the conclusion too. For this beta polymer the score is the logarithm of a transition probability in the departure convention. At $v=b/(\kappa+b)$ it is nonpositive with asymptotic rate zero, so no fixed affine centering gives the field limit by \citet[Proposition 6.3]{Apps}. At every other interior velocity the limit \emph{does} follow from \citet[Theorem 6.1, label \texttt{twelve}]{Apps}, using both orientations. That proof uses the normalized-pair coupling and stationary increments. For the exponential base the same missing speed applies. For the geometric base omit the closed interval
\[
   [\,r(\kappa,b),1-r(b,\kappa)\,]\,,\qquad
      r(\kappa,b)=\frac{e^{-\kappa}(1-e^{-b})}{1-e^{-\kappa-b}}\,.
\]
Thus association is a sufficient restriction in the common proof. These examples leave open a replacement by a weaker hypothesis with an appropriate directional exclusion.

