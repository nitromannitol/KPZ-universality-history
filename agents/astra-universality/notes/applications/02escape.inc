
\section{Restricting paths to a strip}\label{sec:escape}
We give a sufficient condition for condition 2 of Section~\ref{sec:limits}. It uses the full score, an upper bound on the contribution of paths leaving a strip, and a lower bound by concatenation. An advantage for first passage is that we can use distances in the whole plane in the estimates for pieces of a path.

Fix $h>0$ and a subsequence of the scores converging to $K$ as in condition 1. Work in coordinates and values normalized as for $M=M^{[h]}$. It suffices to consider the slab $[0,1]$ and a cut at $\theta\in(0,1)$, since $h$ is arbitrary and time translation holds in law for $K$. At the microscopic level the faces and the cut can be rounded to admissible times tending to $0,1,\theta$. Use the notation $P^n_{s,t}(x,y)$ for scores in the following test, allowing $-\infty$ at missing connections. The scores used on the full slab will be denoted by $S^n(x,y)$.

\subsection{Sufficient estimates}
Require $P^n$ to agree in probability with the rescaling of $K^n$ locally uniformly at admissible arguments, on compact sets strictly away from equal times. For $S^n$ require the same agreement for each finite list at the faces. We allow two kinds of rounding, to deterministic sites tending to the specified sites, and uniform errors of $o(1)$ in coordinates on compact sets. A uniform estimate in probability may always be given on measurable events of probability tending to one.

For fixed $r\geq16$, $y\in\R$ and a finite list of $x$ with $|x-y|\leq\sqrt r$, suppose there are scores $S^n_r(x,y)\leq S^n(x,y)$ with the following properties.
\begin{enumerate}
\item For two groups of terminals at distance at least $3r$, the two groups of restricted lists are independent for large $n$. We may use $-\infty$ for an empty restricted class.
\item Write $c_\pm=y\pm r$. Extend the two pieces, as in Figure~\ref{fig:exit}. Define, for $c=c_\pm$,
\begin{align*}
 L^n(c)&=\inf_{\substack{0\leq u\leq1\\ |z-c|\leq1}}
          \big(P^n_{u,2}(z,c)+P^n_{-1,u}(c,z)\big)\,,\\
 E^n(x,y)&=\max_{c=c_\pm}\{P^n_{0,2}(x,c)+P^n_{-1,1}(c,y)-L^n(c)\}\,.
\end{align*}
The infimum is over admissible positions and times. Use a slightly larger compact set for rounding. The required comparison is
\begin{equation}\label{exit}
 S^n(x,y)\leq\max\{S^n_r(x,y),E^n(x,y)\}+o_{\PP}(1)\,.
\end{equation}
\item For the composition assertion require also
\begin{equation}\label{cut}
 S^n_r(x,y)\leq
 \sup_{|z-y|\leq r+1}\{P^n_{0,\theta}(x,z)+P^n_{\theta,1}(z,y)\}+o_{\PP}(1)\,,
\end{equation}
at admissible $z$.
\end{enumerate}
All errors may depend on the fixed geometric parameters and lists. If an infimum might fail to be measurable, one can use the stated inequalities on events, estimating all connecting scores at once.

\begin{figure}[tbp]
\centering
\begin{tikzpicture}[x=2.5cm,y=1cm,>=Latex]
 \fill[blue!5] (0,-1.8) rectangle (1,1.8);
 \draw[dashed] (0,-1.8) -- (0,1.8) (1,-1.8) -- (1,1.8);
 \draw[gray] (-1,1.8)--(2,1.8) (0,-1.8)--(1,-1.8);
 \node[left] at (0,-1.8) {$y-r$};
 \node[above] at (-.14,1.9) {$y+r$};
 \draw[very thick,blue!60!black] (0,.3)--(.21,.56)--(.37,1.36)--(.56,1.8);
 \draw[very thick,orange!80!black] (.56,1.8)--(.62,2.12)--(.76,1.23)--(.85,.4)--(1,0);
 \draw[thick,blue!60!black,densely dashed,->] (.56,1.8)..controls (1.05,1.3) and (1.61,2.2)..(2,1.8);
 \draw[thick,orange!80!black,densely dashed,->] (-1,1.8)..controls (-.52,1.18) and (.13,2.25)..(.56,1.8);
 \foreach \p in {(0,.3),(.56,1.8),(1,0),(-1,1.8),(2,1.8)}\fill \p circle (1.4pt);
 \node[left] at (0,.3) {$(0,x)$};
 \node[right] at (1,0) {$(1,y)$};
 \node[above] at (.56,2.2) {$(u,z)$};
 \node[left] at (-1,1.8) {$(-1,c)$};
 \node[right] at (2,1.8) {$(2,c)$};
 \draw[->] (-1,-1.08)--(-.52,-1.08) node[below,midway]{time};
\end{tikzpicture}
\caption{Time is horizontal. A path exits near $c=y+r$. Each solid piece has an extension of duration at least one with both ends near $c$.}\label{fig:exit}
\end{figure}

\begin{proposition}\label{escape}
Under condition 1, the first two estimates above give the dependence bound of condition 2. With \eqref{cut} they also give composition.
\end{proposition}
\begin{proof}
Fix a terminal $y$. We show, with failure probability in the upper limit at most $C_m r^{-m}$ for each $m\geq1$, that $E^n(x,y)<S^n(x,y)-1$ throughout the list for large $r$. The constants are independent of the list, $y$ and $h$.

For each $c=c_\pm$ the parabolic losses for the two extended scores of duration two sum to
\begin{equation*}
 \frac{\lambda}{2}\big((x-c)^2+(c-y)^2\big)\geq\frac{\lambda r^2}{2}\,.
\end{equation*}
The full score has loss at most $\lambda r$. Use Lemma~\ref{legs} at durations two and one, covering the start interval by $O(1+\sqrt r)$ unit intervals. The possible connectors are bounded below by the first assertion of that lemma. Outside probability $C_m r^{-m}$, the three errors about the parabolas in the limiting field and the negative parts of the two connectors are each at most $\lambda r^2/32$. This uses Markov's inequality with $p=m+2$. By weak convergence on the fixed compact sets, the same bounds with denominator $16$ hold in the upper limiting failure estimate at the microscopic level. Indeed the suprema on the relevant compact sets are continuous functionals. Use a closed violation at the larger threshold for the continuous functions, allowing room between the thresholds for the approximations. The small changes of arguments are absorbed by tightness. The connectors may be tested with $|z-c|\leq2$. Thus \eqref{exit} implies, for every $\eps>0$,
\begin{equation*}
 \limsup_n\PP\left\{\max_x|S^n(x,y)-S^n_r(x,y)|>\eps\right\}\leq C_m r^{-m}\,,
\end{equation*}
counting nonfinite list entries as failures. Enlarge $C_m$ for $r$ in a bounded range.

Replace missing restricted entries by zero. The replacement preserves independence across the two groups. The bounded Lipschitz comparison costs at most $\eps+2C_m k r^{-m}$ in the upper limit for the joint law and as much again for the product law, using independent copies. Pass to the limit for the original lists and decrease $\eps$ to zero. The constants are independent of the fineness of the lists. Linear interpolation on increasingly fine deterministic meshes is a contraction from the list norm, and converges uniformly on each continuous section. This gives the estimate on whole sections by bounded convergence.

Finally fix $x,y,\theta$. For all large fixed $r$ the preceding comparison and \eqref{cut} bound the probability of a positive gap larger than $\eps$ above the compact maximum in the limit by $C_m r^{-m}$. Indeed the upper bound by the supremum over the complete compact interval follows by approximation and continuity, enlarging the radius to $r+2$ and using the open violation in the limit. Superadditivity gives the reverse inequality. The probability that the maximum on this interval is strictly smaller than the full score is at most $C_m r^{-m}$ by decreasing $\eps$. Increasing $r$ through integers proves equality with attainment.
\end{proof}

\subsection{Path interpretations}
For an additive score, if an exiting path reaches $(u,z)$ with $|z-c|\leq1$, the score of its first piece is at most $P^n_{0,2}(x,c)-P^n_{u,2}(z,c)$ by concatenation. Its second piece has the other such bound. Here $P^n$ may allow more paths, provided both extended concatenations are allowed. This proves \eqref{exit} for a maximum. Cutting a path staying in the strip gives \eqref{cut} when each piece is allowed in $P^n$. The path need only hit the prescribed time, even if it moves backwards in time elsewhere.

For a logarithm of a sum with positive factors, group the exiting paths by a possible exit site and bound their total weight by the sum of the products of the two unrestricted weights. Require that concatenation through a prescribed site maps pairs of paths injectively into extended paths, with the weight of the pair equal to the product. This gives a lower bound by the product for each extended partition function. The same argument at the prescribed time cut bounds the restricted sum. If there are at most $b_n$ possible sites for each split and the score is the logarithm in units $H_n$, the error in each comparison is at most $\log(1+b_n)/H_n$. The deterministic centerings cancel when additive over a split. The assertion for a path maximum or sum is unaffected by a uniform error $o_{\PP}(1)$ at the joins.

