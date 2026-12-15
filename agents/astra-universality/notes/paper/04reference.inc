
\section{The reference field}\label{sec:reference}
Let $Q=\DL$. We collect all facts about $Q$ used in the comparison. For $Q^\top$ considered as an evolution, reverse time as well as interchanging endpoints. We only need the transposed law on a single time interval.

\begin{lemma}\label{ref}
The field $Q$ has independent slab kernels, translation invariance and \eqref{mc}. Both $Q$ and its time reversal with transpose satisfy \eqref{Pcurrent} and Lemma~\ref{standard}. Moreover for $0<t\leq T$ and input $B+\phi$ with $\phi$ deterministic and $M$-Lipschitz, the probability that some maximizing start for the output on $[y-1,y+1]$ is outside $[y-L,y+L]$ is at most $C(T,M)e^{-c(T,M)L^2}$ for $L\geq2$, in either orientation.
\end{lemma}
\begin{proof}
The flow laws, scaling, skew stationarity and the equality in law of the transposed interval with the spatial reflection are \citet[Definition 10.1, Lemma 10.2 and Theorem 10.9]{DOV}. Independence for adjacent closed intervals follows also by shortening the intervals and using continuity. In units $t^{1/3},t^{2/3}$ the field on a slab has the unit law. The centered field $Q_1(x,y)+(y-x)^2$ is stationary under separate translations in the two variables by the skew symmetry. Its absolute supremum on every unit box therefore has tail $Ce^{-cz^{3/2}}$ at $z\geq1$ by \citet[Corollary 10.7]{DOV} on one bounded box. This gives the size bounds. The argument of Lemma~\ref{cost} with quadratic loss gives probability at most $C(T,M)e^{-c(T,M)D^3}$ for a maximizing start farther than $D$ normalized units from a normalized unit interval. At distances $j$ sufficiently large the drift is absorbed by $j^2/4$, and the Gaussian and centered score probabilities for deviations of order $j^2$ are both bounded by $Ce^{-cj^3}$. Cover the given interval by at most $C(1+t^{-2/3})$ normalized intervals and take $D=(L-1)t^{-2/3}$. This proves the uniform exit estimate.

Brownian invariance for each drift is \citet[Theorem 2.1 and the statement after (2.3)]{BSS}. The mean change at zero drift is additive by composition, and scales as $t^{1/3}$ by Brownian scaling, so it vanishes. The zero-drift supremum has finite first moment by the bounds just proved. For drift $a$ translate the starting variable by $ta/2$, subtract the mean-zero Brownian value there and complete the square. Stationarity of the centered field gives the mean $ta^2/4$. Spatial reflection interchanges the signs of the drifts, proving the same assertions for the transpose.

\step{Spatial dependence}
It suffices to work at duration one by scaling. We verify \eqref{mix} using Brownian last passage and the coupling of \citet[Theorems 1.5, 1.7 and 1.8]{DOV}. At approximation index $N$ the point $(x,s)$ uses Brownian coordinate $s+2xN^{-1/3}$ on line $-\lfloor Ns\rfloor$. On line $i$ at Brownian coordinate $v$ write
\begin{equation*}
 z=\frac{i+Nv}{2N^{2/3}}\,.
\end{equation*}
Restrict paths for a section with terminal site $y$ to $|z-y|\leq r$ at every used line. For $r$ large, all starts in $[y-\sqrt r,y+\sqrt r]$ have this same restriction available. At fixed $r$ and large $N$ a deterministic path following the chord to within $O(N^{-2/3})$ in $z$ is feasible, by rounding successive line indices. These restricted scores use only Brownian increments in the prescribed intervals on each line. They are independent between sets at distance at least $3r$.

For a fixed section take the two extreme starts $y\pm\sqrt r$. For each, the rightmost maximizing path in the coupling has its $z$ coordinate, after the affine time change in \citet[Theorem 1.8]{DOV}, converging uniformly to the unique limiting geodesic. Convergence in probability suffices here, or pass to almost sure subsequences in Theorem 13.5 there. The maximum distance of the limit from the chord has tail $Ce^{-cD^3}$ at $D\geq1$. Indeed by spatial translation and skew stationarity in Lemma 10.2 there, subtracting the chord gives the geodesic between the zero positions in law. The parabolic corrections in subdivision lengths telescope under the shear. Use Theorem 1.7 there for these zero positions at unit duration. Thus the upper limiting probability that either extremal path leaves the strip is at most $Ce^{-cr^3}$. One may use the narrower strip of radius $3r/4$ in this test. Vertical jumps interpolate between the two one-sided coordinates. The jump times of the rightmost paths for all intermediate starts lie between those of the two extreme ones by \citet[Lemma 3.6]{DOV}. Hence all sections agree with their unrestricted versions outside a failure of this probability per terminal site.

For every finite collection of evaluation points in each section, apply independence of the restricted versions, paying at most $C k e^{-cr^3}$ in a bounded test for the joint and product replacements. Centering is deterministic. Pass to $Q$ by Theorem 1.5 there and then take dense meshes with linear interpolation, using continuity of $Q$. This proves \eqref{mix} with $\alpha=1/2$ without requiring a coupling of whole continuous sections in the limit.
\end{proof}

\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=1cm,y=.8cm]
\foreach \c in {0,5}{
\fill[blue!6] (\c-1.7,0) rectangle (\c+1.7,3);
\draw[dashed] (\c-1.7,0)--(\c-1.7,3) (\c+1.7,0)--(\c+1.7,3);
\draw[thick] (\c-.75,0)--(\c+.75,0);
\draw[blue!70!black] (\c-.75,0)--(\c-1.05,.4)--(\c-.3,.9)--(\c-.35,1.5)--(\c+.25,2.3)--(\c,3)
(\c+.75,0)--(\c+1,.9)--(\c+.35,1.4)--(\c+.25,2.3);
\fill (\c,3) circle(2pt);
\draw[<->] (\c,3.32)--node[above]{$r$}(\c+1.7,3.32);
}
\draw (-2,0)--(7,0) (-2,3)--(7,3);
\node[below] at (0,0) {$[y-\sqrt r,y+\sqrt r]$};
\node[below] at (5,0) {$[y'-\sqrt r,y'+\sqrt r]$};
\node[above left] at (0,3) {$y$};
\node[above left] at (5,3) {$y'$};
\end{tikzpicture}
\caption{Two strips in transverse coordinates. The extreme maximizing paths bound the jump locations for the intermediate starts.}
\end{figure}
