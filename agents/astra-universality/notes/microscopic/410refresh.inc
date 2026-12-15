
\subsection{An exterior test for a location}\label{sec:refresh}

Take the centers of Proposition~\ref{countmeet}, $a=B_* r$ for an integer $B_*\ge1$, and put
\begin{equation}\label{cylinder}
        \mathcal C_z=\{|t-t_z|\le a,\ |P_z|\le D W_r\}\,,
        \qquad \mathcal F_z=\text{data off }\mathcal C_z\,,
\end{equation}
for fixed $D\ge5$. Here take deterministic offers. Suppose two paths, one per problem, have slack at most $S_r$, no meeting up to $t_z-4a$, and positions and absolute scores of all pieces on $|t-t_z|\le20a$ bounded by a fixed $C_1$ in $r$ units at $z$. Assume the interval tests of Proposition~\ref{compact} at $z$ or at a center $o$ within two units of $z$ in the $r$ coordinates for level $Z$ fixed, both in the given sample and with conditional probability at least $9/10$ on refreshing $\mathcal C_z$. We call this a regular occurrence. With the shifted center enlarge the fixed windows of Proposition~\ref{compact} by two in each coordinate. Use centers and time ranges allowing the estimates over $|t-t_z|\le20a$.


\begin{corollary}\label{detect}
There is a fixed $C_0$ so that with $G_z$ of Proposition~\ref{countmeet} at $\epsilon=1/10$,
\begin{equation}\label{outercount}
      I_z=\ind_{E_z(C_0)\cap G_z}\,,\qquad
      D_z=\ind_{\{\E[I_z\mid\mathcal F_z]\ge1/2\}}
         \qquad\text{satisfy}\qquad
            \sum_z\PP(D_z=1)\le C\,.
\end{equation}
Every regular occurrence implies $D_z=1$. All conditional expectations here and below are product integrals over independent fresh data.
\end{corollary}


\begin{proof}
Use the positions $a_J,b_J$ of the supplied paths as before. The parts outside these cuts are unchanged. Their values including offers sum to within $C S_r$ of $M_J$ in both directions. Before and on any refresh passing the tests there are connections of score at least $-C' S_r$ from $a_J$ to every state of the cylinder and from there to $b_J$ within a bounded moving range in $r$ units by Proposition~\ref{compact}. Enlarge the cylinder by one spatial unit in these coordinates for this assertion, since a matrix step reading data there can have cut stations a distance $(2R_0+2)/W_r=o(1)$ outside. Scores of pieces between such states are bounded above by $C' S_r$, with no confinement needed. As a consequence every old prefix to any of these states and every old suffix from one are worth at most the corresponding outside portion of the witness plus $C'' S_r$. This again follows by attaching the connection and the other witness end.

On a passing refresh the maximum in either problem changes by at most $C S_r$. For the lower bound join the two old outside portions through one state in $Q_z$. For the upper bound any changed path has an old prefix and an old suffix, before the first and after the last affected step. For actual Poisson points use the first and last visits to points of the refreshed region, retaining the paths with no such use. The new middle has the upper bound just given. The paths constructed for the lower bound have the required earlier disjointness and their positions are bounded. Their score between the two cuts has a bounded upper estimate. Therefore $E_z(C_0)$ holds with $C_0$ fixed sufficiently large. The test $G_z$ at this constant depends only on the refreshed data, so $\E[I_z\mid\mathcal F_z]\ge 1-2/10$ on every regular occurrence. The sum bound is at most $2\sum_z \E I_z$, bounded by Proposition~\ref{countmeet}.

We record also a restoration property. On each passing refresh an old path may be restored with slack increase at most $C S_r$ keeping either its prefix before the first affected step or its suffix after the last one. For the prefix join its end to $b_J$ and use the supplied suffix. The old suffix being dropped satisfies the upper bound above and the new connection costs at most $C' S_r$. Use the maximum comparison. For suffixes keep the supplied prefix instead. All new connecting portions stay in bounded moving range in $r$ units. A path reading no changed data may be kept.
\end{proof}

