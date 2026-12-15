
\section{Control in a bounded window}\label{sec:compact}

Take $r$ retained with parameter $\gamma$. Include in the tests all radii retained for the same marks with $\gamma/2$. Take $L_0$ above the original starting size $2^{2 k_0}$ of the estimates. If $m\geq2$ and $r/m\ge L_0$, there is then a tested size $l$ such that
\begin{equation}\label{between}
             m^{c_0}/C\le r/l\le m\,.
\end{equation}
Indeed at least $(\gamma/2)\lfloor\log_2 m\rfloor$ indices in this suffix are retained with the smaller parameter by the count following \eqref{densitypast}. One can take $c_0=\gamma/2$.

Take $D_0$ sufficiently large for Lemma~\ref{descent} with $A$ larger than two plus the derivative bound on $[-2,2]$. The conclusions below hold on \eqref{passing} for a sufficiently small $\epsilon$ in Lemma~\ref{joinboxes}, hence for a sufficiently small fixed $\omega$. Use the coordinates of \eqref{coordinates} at $r$ and put $d_0=L_0/r$. Constants in this section are uniform for the finite set of retention parameters under consideration.

\begin{proposition}\label{compact}
There are $\varrho,\delta>0$ and a polynomial bound $P=C(B+Z)^C$ for $2\le B\le n^\delta$, $1\le Z\le n^\delta$ with the following properties in the rescaled units.
\begin{enumerate}
\item In $[-B,B]^2$ the best scores for duration at least $1/B$ are finite with absolute values at most $P$. Changing either endpoint by distance at most $q\le1$, subject to these same conditions, changes the score by at most $P(q+d_0)^\varrho$.
\item A path with both ends in this box and score at least $-B$ has all positions and absolute scores of pieces bounded by $P$. Over durations at most $q\le1$ its moving displacement has magnitude at most $P(q+d_0)^\varrho$. One extra jump of size at most $d_0$ for zero score is allowed in these bounds.


\item With the two ends in the box and duration at most $q\le1$, scores are at most $P(q+d_0)^\varrho$, allowing the jump in item 2. Also with just one end prescribed, over any such time interval there is an ordinary connection with absolute moving displacement at most $P(q+d_0)^\varrho$ and score at least $-P(q+d_0)^\varrho$.
\end{enumerate}
Use the time ranges of Lemma~\ref{joinboxes}, and in the last assertion take the prescribed end in the box. Positions of matrix paths here are on cuts.
\end{proposition}

\begin{proof}
All polynomial bounds below can be enlarged a fixed number of times. Decrease $\delta$ so they fit within the spatial ranges of the tests in physical units. The exponents of these polynomials and $\varrho$ may be chosen independently of sufficiently small $\delta$.

\step{Absolute bounds}
The line at $p=0$ in \eqref{jupper} at $l=r$ gives the upper estimate on ordinary paths. For near-maximizers or other paths required in item 2, bound each piece by using this estimate and the two lines at $\pm1$. More explicitly, let $T$ be the largest absolute moving position. Cut at a position attaining this value and also at the extra jump if present. Apply \eqref{jupper} on each piece with the sign of the displacement, using $B'=2+B+T$ in place of the size parameter in that estimate. This gives
\begin{equation*}
                   -B\le R\le C(B+Z)^C(1+T)^\epsilon-T\,.
\end{equation*}
In case 2, if $T$ might exceed $n^2$, one may first apply this estimate with $\log(2+T)$ to a fixed power in place of $(1+T)^\epsilon$. Indeed in the proof of \eqref{allsum} for the upper bound, no restriction on positions is needed and $B$ in its factor $B^{3\omega}$ depends only on times and $r/l$. Absorb logarithms of the sum of the absolute piece displacements exactly as there.


Thus $T\le P$, and \eqref{jupper} at zero applied also on complementary pieces bounds both signs of all piece scores. In the matrix case even the initial bound $T\le n^2$ follows from the deterministic step ranges, for large $n$, using \eqref{meshradius} and $d\ge n^{31/32}$.

For a lower bound in item 1 take $m=(C B)^{C'}$ in \eqref{between}. By \eqref{pastpower}, $u_r/u_l\le C(l/r)^\kappa$. Choose the exponent and then the constant so large that in $l$ units the velocity has magnitude at most one and the duration is at least one. Use \eqref{jlower}, since the duration and both end coordinates in these units are polynomial in $B$ by \eqref{ratios}. Take $\delta$ small in terms of $\nu$ for $r/m\ge L_0$.

\step{Short arcs}
Put $a=q+d_0$. It suffices to work with $a$ small. Take $m=1/a$ and $J=r/l$ in \eqref{between}. On ordinary subpieces of duration at most $q$ in the $r$ units, the duration in $l$ units is at most one. If their ends are within the bounds just proved, \eqref{jupper} in $l$ units at $p=0$ and $p=\pm1$ gives, in original units, for moving displacement $b$ and score $R_0'$,
\begin{equation*}
        R_0'\le P J^\epsilon S_l\,,\qquad
        |b|/W_l\le P J^\epsilon+ (R_0')^-/S_l\,.
\end{equation*}
We used $W_r/W_l\le C J$ and measured the time positions relative to $o$. Thus $R_0'/S_r\le C P J^{\epsilon-\kappa}$. With the absolute score bound of item 2, the second inequality gives
\begin{equation*}
            |b|/W_r\le P\left(J^\epsilon W_l/W_r+a_r/a_l\right)
                             \le C P J^{\epsilon-\kappa}\,.
\end{equation*}
Splitting at the extra jump gives the same estimates after increasing $P$. This proves the motion estimate and the upper bound in item 3, where for paths with a jump it suffices to consider nonnegative scores.


For the last assertion successively use \eqref{flex} in each interval. The sum of the displacement bounds in $l$ units is bounded by a constant since the total duration is at most one and the short intervals form two geometric lists. As in \eqref{allsum} the loss in $l$ units is at most $P J^\epsilon$. Return to $r$ units as above. For $a$ bounded away from zero one may use $l=r$.

\step{Changing an endpoint}
Use an optimizing path with endpoints as in item 1. On all its arcs apply \eqref{jupper} and \eqref{jlower} in the same $l$ units as above, now with $H=P J^\epsilon$ and $E=0$ in Lemma~\ref{descent}. The bound on the positions used for these tests follows from the first step with the lower bound for item 1. Substitution gives the lower bound on each arc, including in the matrices. Choose
\begin{equation*}
                0<\epsilon<\min(\kappa,\beta)\min(\beta,1)/10\,.
\end{equation*}
Take a duration $L=C'(B+Z)^{C'}J^{\epsilon/\beta}$ in $l$ units, rounded up to a cut if needed, with constant and exponent large enough for \eqref{anglen}. If $J$ is smaller than a sufficiently large fixed polynomial in $B+Z$, the absolute bounds suffice for the desired modulus by \eqref{between}, increasing $P$. Otherwise the whole velocity is at most one in $l$ units, and $L$ is at most a quarter of the whole duration $j\ge J/B$. Lemma~\ref{descent} bounds the absolute score and displacement adjacent to the changed endpoint over this duration by $C L$ in $l$ units. The proposed change alters time and moving position by at most $C$ there, since $q J\le1$ and $W_r/W_l\le C J$. Use \eqref{jlower} at the resulting bounded velocity to join the new end to the other end of that arc. We may enlarge $D_0$ at the outset for the bound in \eqref{comparechord}, which depends only on the fixed compact bounds and $A$. This replaces that arc at loss at most $C L$ in $l$ units. In $r$ units the loss is at most $P J^{\epsilon/\beta-\kappa}$. Reverse the change, and use $J\ge c a^{-c_0}$. A common positive exponent $\varrho$ works in all three conclusions.
\end{proof}


\subsection{Paths through the central box}
We record the estimate from a longer chord. In the next lemma one may enlarge $A$ and $D_0$ for any fixed bound on the indicated velocity, before fixing thresholds of the interval tests.

\begin{lemma}\label{near}
Suppose \eqref{passing} holds at fixed level $Z$. Let a path have a visit in $|u|,|y|\le B$ for fixed $B\ge2$, and individual slack on all its pieces at most $B$ in $r$ units. This means that each piece can gain at most $B$ in these units by changing it between its own ends. In either direction suppose that from the visit there is a chord of duration tending to infinity and bounded velocity in the same units. Up to each fixed duration in this direction the positions and absolute scores of pieces are bounded by a constant depending only on the fixed parameters. The movement bound of Proposition~\ref{compact} holds there with a fixed constant.
\end{lemma}
\begin{proof}
Use Lemma~\ref{descent} in its local version, with $l=r$. In each box of radius $C_1 J$ there the errors in \eqref{jupper} and \eqref{jlower} are at most $C(B,C_1) Z^2 J^{1-\beta+\epsilon}$ for $J\ge1$. This gives the hypotheses with exponent $\beta-\epsilon>0$ and $E=B$. Extend a specified short arc from the visit by doubling up to the long chord, with a final step of ratio at most four. This gives bounded position and score at a fixed duration larger than both the desired one and the threshold in \eqref{anglen}. Now apply Proposition~\ref{compact} between these bounded endpoints.
\end{proof}

