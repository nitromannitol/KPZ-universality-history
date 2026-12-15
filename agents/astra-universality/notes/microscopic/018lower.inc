
\subsection{From one probability to a lower tail}

We now use bands of prefix scores for a decreasing test as in \citet[proof of \texttt{pc:bk}]{U}. The difficulty with Poisson noise is that a transition can be absent. In the clock rule we use an unrestricted prefix value on an interior cone. We first justify a common finite graph argument.

\begin{lemma}\label{lowergraph}
Let paths with specified ends be chosen from a fixed finite family in a finite graph. Edge rewards include all deterministic terms. An absent edge has reward $-\infty$ and may still be included in the family. A coordinate can govern several edges provided they have a common initial or a common final vertex. Assume independence of the coordinates, association within each coordinate and monotonicity of rewards. Write $F(\gamma)$ for the additive score of a segment. Suppose that with probability at least $p>0$ there exists a probability measure on the family such that
\begin{equation}\label{segbound}
      \PP_{\rm path}(\gamma\text{ occurs})\leq
                             \exp(C_0 s+F(\gamma))
\end{equation}
for every segment, where $s\geq1$, $C_0\geq1$. Consider the event on which real numbers $L_x$ can be assigned to vertices in the following way.
\begin{enumerate}
\item On every path, starting at a possibly path-dependent cut with $-L_x\leq s$ and ending at the terminal vertex with $-L\geq u s$, the upward jumps of $-L$ are at most $s$. This includes candidate paths using absent edges.
\item For fixed vertices $x,y$ the exponential sum over the relevant segments from $x$ to $y$ is at most $\exp(L_y-L_x)$, or the same bound holds for the maximum of their exponential weights when only point masses are used in \eqref{segbound}.
\end{enumerate}
Here relevant segments are confined to the portions just described. In the exponential sum case require the number of vertex pairs to be less than $e^s$. The event has probability at most $C e^{-cu}$ for $u\geq1$, where $C,c$ depend only on $p,C_0$.
\end{lemma}
\begin{proof}
Use disjoint bands for $-L$, with endpoints strictly above $s$ and below $us$, of width $(C_0+6)s$, separated by $s$. Each path must have a segment inside each band gaining at least $(C_0+2)s$ in $-L$. For instance take the last value below the bottom plus $2s$ before the first value above the top minus $2s$. Use the jump bound. In every band these segments rule out \eqref{segbound} using only their edges. In the point mass case each path would have a segment of weight less than $e^{-C_0s}$. In the exponential sum case the sum of their weights times $e^{C_0s}$ is less than one by item 2. Each such obstruction is a decreasing event on a specified list of segments covering the path family. There are only finitely many possible lists. Coordinates used by distinct bands are disjoint by the common vertex condition. Thus their simultaneous occurrence costs at most $(1-p)^j$ with $j$ the number of bands by Lemma~\ref{disjoint}. This gives the assertion since $j\geq c(C_0)u-2$.
\end{proof}

\begin{proposition}\label{tailslow}
Fix $p>0$ and $V<\infty$. At $|y|\leq Vt$, $t\geq2$, restrict to possible directed displacements, and for clocks take $|y|\leq v_0 t$. For $s\geq S_t$ with
\begin{equation}\label{pointprob}
              \PP\{K_t(y)\geq-s\}\geq p
\end{equation}
there are $c,C,\theta>0$ independent of $t,y,s$ such that at all sufficiently large $t$,
\begin{equation}\label{pointtail}
         \PP\{\widehat K_t(y)<-us\}\leq C e^{-c u^\theta}
                            \qquad(u\geq1)\,.
\end{equation}
In particular all stations of the interval spanned by $I_t$ satisfy this estimate with $s=2K_* S_t$ and $p=p_*/2$.
\end{proposition}
\begin{proof}
For the last assertion use Lemma~\ref{firstcosts}. All displacements passing that test have $|y|\leq Ct$ by the word, cone or shear bounds. For clocks they also satisfy the specified interior restriction. In fact $v_0$ was chosen with strict room beyond the contacts, so for fixed small $e>0$,
\begin{equation*}
       P(m\pm e)-P(m)\leq e(v_0-c)
\end{equation*}
uniformly on the compact set by the supporting velocities in its enlargement. Apply the free upper tail of Section~\ref{sec:pressure} at the appropriate label in that display, using pointwise reversal if necessary.

\step{A common success test}
On an event of probability at least $3p/4$ the test \eqref{pointprob} succeeds and the scores of all prefixes from the start and suffixes to the end are at most $C_p s$ by \eqref{charge}. For undirected walks use loop erasure here. For a maximum, choose an optimizer. Each of its segments has score at least $-(1+2C_p)s$. For a logarithmic sum, use paths sampled with probabilities proportional to the exponentials of their scores. The segment probability satisfies \eqref{segbound} with $C_0=1+2C_p$, by multiplying the weight of the segment by the two outer partition functions and dividing by the full one. We can increase $C_0$ by two for all the approximations below.


\step{Lattice steps}
Take $L_x$ to be the centered best prefix value, or the centered logarithmic sum of all prefixes, using reachable vertices. Concatenation gives item 2 of Lemma~\ref{lowergraph}, since in a directed sum the exponential sum of distinct segments counts each concatenated prefix once. For undirected steps take the family of simple paths in an open strip restricted to a polynomial box of radius $t^3$, with both prescribed ends on its boundary levels, and compute $L$ allowing walks. All vertices can be reached, confining the list of boundary vertices to the two ends. A true optimizer stays in this box with probability at least $1-Ce^{-ct^2}$ by Lemma~\ref{boundedcost} and the coordinate trial. Every edge has reward at least $-s$ at large $t$ because the cap is admissible. Thus $-L$ can rise by at most $s$ along any step. The restricted score is at most the true one, so Lemma~\ref{lowergraph} proves \eqref{pointtail}. For directed steps with $O(t^2)$ vertices the same argument applies on the event of no reward below $-s+C_1$ in this graph, where $C_1$ covers the affine terms. Its complement costs $C e^{-c t^\xi}$ by \eqref{earlytail}. To absorb this error take $u\leq C_2 t$, decreasing $\theta$ if necessary. At larger $u$ use a prescribed directed path with \eqref{earlytail}, which gives $C e^{-cus}$ by exponential Markov for large $C_2$.

\step{Poisson points}
Use a fixed space-time rectangle of spatial radius $C t$ for $C$ sufficiently large depending on $V,p$. The prescribed straight trial and \eqref{wordpoints} with $L=V^2t/2$ show that an optimizer stays in the rectangle with probability at least $1-p/8$. Replace the marked process in each cell of a deterministic mesh there by a single candidate point at a fixed position and interior time in the cell. Give it the largest mark in that cell, or zero for an empty cell. Choose distinct times for all candidates. These marks are independent. The graph permits a visit at every candidate, including those of mark zero, with the reward on a single edge from the state before to the state after. Connect successive visits, and the given ends, by all possible straight links. With mesh tending to zero at fixed $t$, almost surely the order of the actual points is eventually unchanged and their times and positions are approximated. Visits to zero marks can be deleted by straightening. Thus the finite optimum converges to the restricted score. The winning list on the original success event supplies paths satisfying \eqref{segbound} for all sufficiently fine meshes. In fact there are only finitely many segments of that list and their scores converge. For deterministic links the score is
\begin{equation*}
       -g d-(z-md)^2/(2d)
\end{equation*}
at displacement $z$ over duration $d$. Subdivide each such edge privately into pieces of reward at least $-1$ by straight interpolation. The new segments still obey \eqref{segbound}, since a partial deterministic link can be extended to a whole one at nonpositive additional score. Entirely deterministic segments obey the same bound by the test on a whole link. Now take $L$ equal to the best prefix value. The finite graph lemma with point masses and probability $p/2$ applies at all sufficiently fine meshes. Pass to the limit for the strict lower event and use that the restricted score is a lower bound.


\step{Clocks}
Use the ordinary orientation by pointwise reversal. Let $d=\lfloor t^{\xi/2}\rfloor$. By \citet[Corollaries 4.2 and 4.3]{BD} on the angles and neighboring scores there are fixed $v_1<v_2<1$ with the following properties except for probability $Ct^C e^{-c d^{1/10}}$.
\begin{enumerate}
\item Every optimizer to the prescribed endpoint has $|x(r)|\leq v_1 r$ for $d\leq r\leq t$.
\item For $r\in[d,t]$ the centered best prefix values to consecutive stations with $|x|\leq v_2 r$ are finite and differ by at most $C d$, with either cut at a mark.
\end{enumerate}
For item 2 use the neighboring score assertion on a slightly larger interior interval, with a smaller fixed multiple of $d$ as minimum length. Connectivity follows from the Poisson reach estimate, waiting from integer cuts and a polynomial union bound. The assertion of item 1 uses the angle bound at duration $d$, taking $v_1$ slightly larger if needed. At time $d$ all the centered values at $|x|\leq v_2 d$ have absolute value at most $C d$ by the word bound. Also, except with probability $Ce^{-ct}$, every path starting at zero stays within $|x|\leq C t$.

Use the graph within this last box, with waiting edges, one update per possible mark and the cut at $d$. As for the points, approximate by independent variables, here Bernoulli indicators of nonempty cells at each column in a fine partition of time containing $d$. Give all candidates distinct fixed interior times, and permit the three reward edges only at present marks. They share the output vertex. For each fixed $t$ almost surely the full order of the present marks and the cut at $d$ is eventually unchanged. Require candidate paths in the finite graph to stay within $|x(r)|\leq (v_1+v_2)r/2$ for $r\geq d$. On the success event with the preceding bounds the original optimizer supplies such a path for all fine meshes. The times of its true visits change by a vanishing amount. Between visits, segments beginning or ending in a waiting portion can be extended over that portion with nonpositive additional score. Thus \eqref{segbound} holds with the enlarged constant and the restricted family with probability at least $p/2$ for fine meshes and large $t$.

Assign to vertices from $d$ on within the smaller cone the best prefix values $L$ in the box \emph{without} the cone restriction. Other numbers can be arbitrary. On the high probability event these values are finite on all such vertices and the two estimates for them persist, with $2C d$ in place of $C d$, on fine meshes. Indeed each height is constant before centering between actual updates, and the interpolated times of corresponding cuts can be matched to within the mesh size. The margin between the two cones includes adjacent stations. Along a waiting edge $-L$ can rise by at most $P(m)$ times the time step. At a possible update the rise is bounded by the neighboring difference immediately before it since staying without reward is always possible. This last bound holds even when the mark is absent. Thus item 1 of Lemma~\ref{lowergraph} holds from the cut at $d$ whenever the restricted endpoint value computed without the cone constraint is below $-us$. The word and connectivity estimates exclude absence on this event of control. Concatenation gives item 2. Take the fine mesh limit. The exceptional probability is absorbed in \eqref{pointtail} for $u\leq C_3t$, with $\theta>0$ small. Larger $u$ give the empty event because of the cap on absence and the bound on negative score on presence.
\end{proof}

