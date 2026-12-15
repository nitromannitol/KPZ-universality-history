\subsection{Paths with a small excess in cost}

Let $g=\nabla\mu_B$ and $\gamma=\omega/(1+\omega)$. For all nonzero $z,w$ we have
\begin{equation}\label{gdef}
 |g(z)-g(w)|\leq C\left(\frac{\mu_B(z)-g(w)\cdot z}{|z|}\right)^\gamma\,,
\end{equation}
by (M6.1), applied on a compact annulus. A route in a rectangle $\Lambda$, possibly with repetitions, has \textbf{excess} at most $E$ if its cost is within $E$ of the minimum there with the same endpoints. The same holds on all subarcs by concatenation. A point on a route will be called interior at radius $s$ if both parts from that occurrence to the two ends reach distance $s$ from it. This is a condition along the route, allowing the vertex to lie on the boundary.

\begin{lemma}\label{ang}
Fix $F\geq1$ and use the rectangle, box, cap and parameters of Lemma~\ref{ujoin}, allowing side lengths $\geq r/F$. By local tests with failure probability \eqref{joinerr} in a fixed enlargement, the following hold when $u$ is sufficiently small. Use $0\leq E\leq c r$.
\begin{enumerate}
\item For nested arcs of a route of excess at most $E$, both in the box enlarged by a factor ten and of diameters in $[r,6r]$, their respective chords $z,w$ in path order satisfy
\begin{equation}\label{arcs}
 |z|,|w|\geq c' r\,,\qquad |g(z)-g(w)|\leq C(u+E/r)^\gamma\,.
\end{equation}
\item For points $x,y$ in this enlarged box, each interior at radius $C_1ur$ on some such route, a path joining them in a fixed enlargement costs at most
\begin{equation}\label{through}
 \mu_B(y-x)+C u r+2E\,.
\end{equation}
For each prescribed $a_1>0$, if $|y-x|\geq a_1r$, then every path between them of cost at most $\mu_B(y-x)+c_{a_1} r$ uses at least $c_{a_1}r$ steps of cost above $a+\theta$, for $c_{a_1}>0$ sufficiently small. In this last test take $u$ sufficiently small depending on $a_1$.
\end{enumerate}
We may also test that simple paths of at least $C_2r$ steps from anywhere in the enlarged box cost at least $c C_2r$, for each prescribed $C_2>0$.
\end{lemma}

\begin{proof}
Use the two tests of Lemma~\ref{ujoin} with fixed enlargement. Denote by $s$ the required reach for the traces, of order $ur$, enlarging the constants to absorb rounding. On an arc of diameter at least $r$ from $x$ to $y$, take traces from both ends up to first reaching $s$. These initial and final pieces are in disjoint time intervals along the arc. Indeed a vertex at distance at least $r/2$ from $x$ exists, and when the two end balls overlap it is also far from $y$. The join between the traces gives, after trimming to its two sites, a remaining arc of cost at most $\mu_B(y-x)+C u r+E$. It still has diameter at least $r-Cs$, so by the lower test it costs at least $c' r$ for small enough $u$. This proves the chord lower bound for $u,E/r$ small. For two arcs trim the larger in this way. Clipping the smaller arc to this remaining part changes its chord $z$ by at most $Cs$, since neither omitted end can contain the smaller arc. Split at the clipped endpoints and subtract $g(w)$ applied to each displacement. The three norm deficits are nonnegative. Their sum is at most $C u r+E$ by the cost upper bound and the three lower tests, using $g(w)\cdot w=\mu_B(w)$ and bounded gradients. By Lipschitz continuity the deficit for $z$ is at most $C u r+E$ as well. Now apply \eqref{gdef}.

For \eqref{through} use a connected separating set of cost $O(ur)$ about the point at radii $s$ and $2s$ as in Lemma~\ref{ujoin}. Take $C_1ur>3s$ in the interior condition. Both parts of the route must meet this set. Between those two visits the arc costs at most $C u r+E$. This gives a trace reaching $s$ at cost at most $C u r+E$ from each point, and we use the upper test between the two traces. All traces can be stopped at first reaching $s$. The additional test on expensive steps follows by the lower test for the raised costs of Corollary~\ref{raised}, localized as in Lemma~\ref{ujoin}. Finally use \eqref{longcheap} on initial segments of the specified length. All extra failures obey \eqref{joinerr}.
\end{proof}


\begin{corollary}\label{angsum}
At a fixed site $p$ test Lemma~\ref{ang} for $r=2^j r_0$, $j\geq0$, up to $r\leq F$ times the smaller side length, with parameters $u_r$ and $E\leq c r_0$. On success, for every route through $p$ of excess $\leq E$ and diameter within that range, every subarc containing $p$ of diameter at least $r_0$ has chord gradient within
\begin{equation}\label{sumgrad}
 C\sum_{r}(u_r+E/r)^\gamma\,,
\end{equation}
of the whole chord gradient. In the plane with $E=0$, the probability of an error larger than a prescribed $\epsilon>0$ is at most $C_\epsilon e^{-c_\epsilon r_0}$.
\end{corollary}
\begin{proof}
Double the diameter of the subarc by successive single steps along the route, or stop upon reaching the full route. At diameter in $[r,2r)$ each comparison in \eqref{arcs} is in the box of Lemma~\ref{ang} since the enlarged diameter is at most $4r+1$, and each scale is used at most once. In the last assertion take $u_r=u_0(r_0/r)^{1/8}$ with $u_0$ sufficiently small, then $r_0$ sufficiently large and sum \eqref{joinerr}. Increase the prefactor for bounded $r_0$.
\end{proof}


