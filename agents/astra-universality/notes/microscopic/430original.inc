\section{Directions and original costs}\label{sec:original}

\subsection{All directions for useful costs}

For the undirected rule let $B=\infty$ designate the original costs, and write $S(u)=\PP(\tau>u)$. Take any sequence of velocities in a fixed compact interval. Every direction is covered after a possible rotation of the lattice. In the following assertion use \eqref{prelim} and \eqref{mult} at the given velocity and its label for $B=\infty$.

\begin{corollary}\label{costresult}
For every useful law of finite nonnegative costs, the norm $\mu_\infty$ is twice continuously differentiable off the origin, with locally H\"older second derivatives and strictly positive curvature of its unit circle. The plane, closed strip and open strip fields converge in law to the same directed landscape, jointly for local convergence in measure and on finite lists of deterministic arguments converging to points of $\D$.

For these conventions put $j=4,3,1$ respectively. In each of the following spaces tightness is equivalent to convergence in law to the directed landscape, and to the displayed condition as $u\to\infty$.
\begin{equation}\label{undtest}
\begin{array}{ll}
 c^{\lambda'}_{\rm loc},\quad 0\le\lambda'<1
     & S(u)^j=o\big(u^{-5/(1-\lambda')}\big)\,,\\[2pt]
 L^p_{\rm loc},\quad 1\le p<\infty
     & S(u)^j=o\big(u^{-5p/(p+5)}\big)\,.
\end{array}
\end{equation}
These limits hold jointly for finite collections. Under the respective conditions, convergence of the $q$-th moment, $q>0$, of the norm on a compact product of two rectangles of positive area in $\D$ holds exactly when $\E(\min_{1\le i\le j}\tau_i)^q<\infty$ for independent copies $\tau_i$. This same moment test applies to a nonempty list of evaluations with no tail restriction.
\end{corollary}

\begin{proof}
For $|v|\le1$ Proposition~\ref{gradient} gives a uniform horizontal margin for the unique label $m=\partial_1\mu_B(v,1)$, including in a slightly larger interval. Thus Theorem~\ref{curvature} applies. By homogeneity the Hessian at $(x,t)$, $t>0$, has quadratic form
\begin{equation*}
             \frac{-f''(x/t)}t\big(h-(x/t)k\big)^2
\end{equation*}
on $(h,k)$. This is strictly positive away from radial vectors. Rotate and reflect to obtain the regularity and curvature in all directions, at all caps. In particular $m$ is strictly increasing on all finite $v$. Since $|m|\le\mu_B(1,0)$, every compact velocity interval has a positive horizontal margin, uniform also in the caps by the compactness argument of Proposition~\ref{gradient}.


First take $B=\log^2(2+n)$, with the moving frame fixed at $v$ and the label solving $P'_B(m_B)=v$. By \eqref{pcap} and \eqref{curvp} the label and both affine centering coefficients differ from the original ones by $O(e^{-cB})$. Indeed invert on a slightly larger compact interval. By \eqref{gcap} and \eqref{gmod} also the two multipliers differ by $o(1)$. Thus Theorem~\ref{fieldbase} applies with the stated centering and multipliers. To change the units in little H\"older norms, first bound a slightly larger exponent by Proposition~\ref{modulus}, then split the quotient at a fixed small distance. This gives convergence of the errors in every fixed moment.

Use now the endpoint comparison and its consequences in \citet[Section 13, proof of Theorem 13.1]{Apps}. Its uses of a theorem for the modified model are the convergence and moment estimates just obtained and the localization in the first step of Lemma 13.2 there. For the latter take Lemma~\ref{boundedcost} and the coordinate trial as in Section~\ref{sec:costs}. No estimate on the stationary row of that paper remains. In particular the argument of that section applies to the hard cap, which agrees with the modification allowed there. All comparisons are uniform for these velocities since the centering, frame velocity and multipliers are bounded and the multipliers bounded away from zero. This proves \eqref{undtest}, including necessity, and the moment assertions.
\end{proof}

For example the integer law $\PP(\tau=0)=1/4$, $\PP(\tau\ge k)=(3/4)k^{-1/8}$ for $k\ge1$ is useful. It gives local convergence in measure and finite lists in all three conventions, with the moment test $q<j/8$ on lists. Neither local uniform nor local $L^1$ tightness holds for any of them. This supplies the conclusion for the example in \citet[Section 25.1]{Apps} without a row construction in the original environment.

