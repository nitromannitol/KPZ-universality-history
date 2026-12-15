
\subsection{What (T) measures for every finite-range cost law}

The full criterion for arbitrary dependent costs is open. The
adverse test by itself has the following general meaning. Use
the nearest-neighbor square lattice in the plane with stationary
finite-range dependent finite nonnegative costs. Finite range means
that collections of edge variables at separation greater than a
fixed constant are independent. We do not require a representation
in terms of independent cells. Write $T$ for the infimum of the
costs of all walks. Use $K_n,w_n$ as in Theorem~\ref{prop:circuit}
and set $a_n=(\log n)^2$.

\begin{theorem}\label{thm:allcosts}
For these costs the following are equivalent.
\begin{enumerate}
\item Test (T) holds.
\item For every $D>0$,
\[
 \max_{x,y\in K_n,\ |x-y|_\infty\le D a_n}
                              T(x,y)=o_{\PP}(n^{1/3}).
\]
\item For some $D>0$,
\[
 \max_{x,y\in K_n,\ |x-y|_\infty\le D a_n}
               |T(x,w_n)-T(y,w_n)|=o_{\PP}(n^{1/3}).
\]
\end{enumerate}
One rectangle of positive area and one such terminal suffice in
the third assertion. Hence the first assertion gives the second
in every moving frame. No assumption on atoms or moments is used.
\end{theorem}

\begin{proof}
Here $U_{4r}=0$ and $M_i$ is the largest cost to escape to
$\partial Q_{2r}$ from $Q_r$. For a large fixed $K$, except
with probability $C e^{-cr}$ a simple circuit of edges of cost
at most $K$ surrounds $Q_r$ strictly inside $Q_{2r}$. We include
the argument to specify the required independence. Start from
all dual vertices in $Q_{5r/4}$ and follow dual edges crossing
costs above $K$. To leave $Q_{7r/4}$ requires a simple path of
length at least $r/3$ for large $r$. Of any $k$ distinct edges
one can select at least $k/C_0$ at separation greater than the
dependence range by greedy deletion. Thus a union bound costs
\[
         C r^2 \sum_{k\ge r/3}4^k p_K^{k/C_0},
\]
where $p_K$ is the larger marginal exceedance probability over
the two orientations. This is exponentially small on fixing $K$
large. Otherwise the primal edges on the boundary of the reached
dual set have costs at most $K$ and lie in the stated annulus.
They form an even graph as in Theorem~\ref{thm:wall}. Decompose
into simple cycles. A straight dual ray from a central dual vertex
crosses the boundary an odd number of times, so some cycle contains
the vertex in its interior. It surrounds all of $Q_r$.

Now assume (T). As in Theorem~\ref{thm:holes} use $h=2^i$
just below $\epsilon n^{1/3}$ and $r=i^2$. Cover by squares
translated on the grid of mesh $r$, extending the rectangle by
$O_D(r)$. With probability tending to one all have $M_i\le h$
and the indicated circuits. Two points in a common inner square
can reach its cheap circuit within $h$ each. Thus their distance
is at most $2h+C K r^2$, using the circuit. Points at distance
at most $D a_n$ in maximum norm can be joined by at most $C_D$
such comparisons by the overlapping grid. The constant can be
chosen independently of $\epsilon$ for all large $n$ because
$r/a_n\to(3\log2)^{-2}$. Let $\epsilon$ tend to zero. This
proves 2 and the triangle inequality gives 3.

Assume 3 and use $n=h^3$. At a translated test square lying
inside $K_n$ the escape cost from an inner point $x$ is at most
\[
                 T(x,w_n)-\min_{y\in\partial Q_{2r}}T(y,w_n)
\]
with the boundary translated accordingly, by first exit.
On the square any two stations are joined by at most a constant
depending on $D$ comparisons in 3. Hence the largest $M_i$ among
$c h^5/r^2$ squares packed at separation beyond the dependence
range is $o_{\PP}(h)$. The tests are independent. This proves
the first limit in \eqref{windowtest}, as required.
\end{proof}
