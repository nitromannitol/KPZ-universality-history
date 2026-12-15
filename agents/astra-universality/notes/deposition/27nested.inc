
\section{Common marks near a selected site}\label{sec:nested}
For $R_0\geq4$, $D_0\geq1$, $0<\eta<1/4$, consider each class separately at $o\in\mathcal O$ in the coordinates \eqref{coord}. Test all original routes with class slack at most $\sigma Q_r$ which stay within $|y|\leq D_0$ on $|u|\leq R_0+4$. On $|u|\leq R_0$ require the following.
\begin{enumerate}
\item At every time the diameter of their transverse positions is at most $\eta$.
\item Every pair has a common used mark on every time interval of length at least $\eta$.
\end{enumerate}

\begin{proposition}\label{manymeet}
For every $\delta_0>0$ there is $\sigma\in(0,1]$ such that, except with probability $C n^{-c}$ for some $c>0$, every positive retained site passes both tests at a fraction at least $1-\delta_0$ of $\D_n$.
\end{proposition}
\begin{proof}
We adapt the conditional counting argument of \citet[Lemmas \texttt{o:cylinder}, \texttt{o:renew} and \texttt{o:project}]{AP}. We use the same pair of paths supplied by a positive weight for all radii at that site. They have no common mark before the contributing clock and meet there. Their individual class slacks are at most $G$.

\step{Deterministic regions}
Let $B=R_0+2$. At each radius round the site to $z=z_r(o)$ by taking time nearest on the grid of step $r$ and station nearest on the grid of step $\lfloor W_r\rfloor$ to the line through $o$ at the rounded time. Set
\begin{equation*}
 \mathcal C_z=\{|t-t_z|\leq B r,\ |P_z|\leq D W_r\}\,,\qquad
 \F_z=\text{data outside }\mathcal C_z\,,
\end{equation*}
with fixed $D$ large below. Use Proposition~\ref{countmeet} at scale $Br$ for all these distinct centers. Its box $\mathcal Q_z$ lies within $\mathcal C_z$ for large $D$ by \eqref{timepower}, and its multiplicity condition holds with a constant depending on $B$ since the rounding grids have the given spacings. The necessary time margins hold by \eqref{retained} and \eqref{radii}.

We describe the requirements at a radius called \textbf{regular} below. All but a fraction $\delta_0/4$ are regular simultaneously at every positive retained site, except with probability $O(n^{-10})$. Use the repair and long piece tests of Section~\ref{sec:transfer} and the word bound, so the supplied pair visits within a bounded physical distance of $o$ at a mark of the site and has logarithmic slack. Take the interval tests at level $Z$, and conditional probability at least $9/10$ of passing them on refreshing $\mathcal C_z$. Proposition~\ref{frequency} gives these assertions by choosing $Z$ large enough for the indicated polynomial union bound, independently of $D$. Here and in the use of this assertion a specified power, for instance $n^{-10}$, suffices, and $Z$ is chosen for that power.

The consequences at regular radii are as follows, with distances and scores in units $r,W_r,Q_r$ about $z$.
\begin{enumerate}
\item On the interval of time radius $30 B$ both supplied paths have bounded positions and bounded absolute scores of all pieces. Use Lemma~\ref{near} at their meeting with \eqref{coarsebd}.
\item On the cylinder time interval all routes tested at the beginning of this section have bounded positions and bounded absolute scores of pieces, and transverse modulus $C(d+L/r)^\alpha$ at time differences at most $d\leq1$. Indeed that interval lies in $|u|\leq R_0+4$. Their endpoints are bounded, and by substitution their scores are within one of the best between these endpoints. Apply Proposition~\ref{compact}.
\item Choose $D$ larger than ten times these position bounds and large enough for the containment above. From each supplied path's position at $t_z-2Br$ one can reach every cylinder point and from there the supplied path at $t_z+2Br$, with bounded loss and bounded range. Allow two extra columns at the walls. Scores between cylinder points, or between the two witness cuts at bounded positions, are bounded above even on paths leaving the cylinder. These assertions hold in the original sample and with conditional probability at least $9/10$ on refreshing the cylinder, by the same interval tests and Proposition~\ref{compact}, now with constants depending on $D$. For the connections test all bounded positions at the two witness cuts, so the chosen original paths need not be measurable in the exterior.
\end{enumerate}


\step{What a replacement preserves}
On each successful refresh, each maximum changes by at most $C_1 Q_r$ and $E_z(C_0)$ holds at scale $Br$ for some fixed $C_0$. Further, an old path can be restored with slack increase at most $C_1 Q_r$, retaining its prefix before first use of a possibly changed mark, or instead its suffix after last use. A path unaffected by the refresh may be kept.

Indeed use the original prefix and suffix of the supplied witness outside the cuts $t_z\pm 2Br$. Their values sum to within $C Q_r$ of the original maximum by item 1. Every old prefix to the cylinder or suffix from it has value at most the corresponding outside value plus $C_D Q_r$ by the original connections. These bounds apply to new prefixes before first use of a changed clock and suffixes after last use, with both positions within the two-column margin. The new middle upper bound thus controls the increase of the maximum. For the lower bound use the new connections to join the two old outside pieces through one fixed point in $\mathcal Q_z$. These new paths have the location and score requirements of $E_z(C_0)$ with fixed $C_0$, and their prefixes through $t_z-4Br$ are disjoint since that cut precedes the contributing clock. All connections in that event are given by item 3. To retain an old prefix, join it at the first possibly lost mark to the witness at the later cut and compare to the upper bound on the old suffix. Use the reverse construction to retain a suffix. The comparison includes the maximum change in the asserted slack bound.

Let $I_z=\ind_{E_z(C_0)\cap G_z}$ from \eqref{twomom} at scale $Br$ with $\epsilon=1/10$. Since $G_z$ uses only clocks being refreshed, we have at a regular radius
\begin{equation}\label{condfirst}
 \E[I_z\mid\F_z]\geq1/2\,.
\end{equation}
Conditional expectations here are the product integrals over fresh clocks evaluated at the old exterior.

\step{Detecting a failure from a smaller radius}
Given $\F_z$, take the best prefix and suffix offers on the two cylinder time faces in each class. Restrict crossings to the cylinder and to its clocks, omitting inaccessible ends. Test crossings of slack at most $2\sigma Q_r$ in this restricted problem with $A\geq-M_1 Q_r$ and $|P_z|\leq(D-1) W_r$ throughout. Let $B_z$ be failure in either class of the diameter or common mark requirements on $|t-t_z|\leq(R_0+1)r$, using tolerances $\eta W_r/2$ and $\eta r/5$. There is no failure for an empty family. For every fixed $M_1$ and $\epsilon_1>0$,
\begin{equation}\label{condbad}
 \PP(B_z\mid\F_z)\leq\epsilon_1\,,
\end{equation}
for sufficiently small fixed $\sigma>0$ and all large $n$.

Indeed use Lemma~\ref{separation} and Proposition~\ref{common} at duration $2Br$ with its comparable units, conditioning on the cylinder exterior. Choose $H$ large enough for \eqref{controlled} and the wall margin for these paths, for the desired diameter and for small failure of both controls \eqref{twocontrol} on independent extension. The exterior prices are fixed and substitution is allowed within the cylinder. Use finitely many smaller bands strictly inside its time interval so that each tested interval of length $\eta r/5$ contains one. Take $H$ sufficiently large for a total error at most $\epsilon_1$, then $\sigma$ sufficiently small for the slack requirements.

Suppose a regular radius $r$ fails one of the tests of this section at $o$, and $r'\leq r/B_*$ is another regular radius there. Write $w=z_{r'}(o)$. Then $\mathcal C_w\subset\mathcal C_z$ and
\begin{equation}\label{condnext}
 \E[I_w\ind_{B_z}\mid\F_w]\geq1/2\,,
\end{equation}
for a sufficiently large $M_1$ fixed before $\sigma$, then sufficiently large $B_*$ after $\sigma$. To see this, a diameter failure in or near the smaller time interval persists just outside it by item 2. Moving the time by at most $(2B+5)r'$ leaves separation greater than $\eta W_r/2$ and permits the larger time range in $B_z$. A disjoint interval contains on one side a subinterval of length $\eta r/5$ avoiding the smaller time interval. Upon refreshing $\mathcal C_w$ retain the offending portions of both paths on that side, using the restoration just proved. Their slack in the full problem becomes at most
\begin{equation*}
 \sigma Q_r+C_1 Q_{r'}\leq2\sigma Q_r\,,
\end{equation*}
by \eqref{timepower}. Within the larger cylinder interval the unchanged parts consist of portions of the offending paths and the original supplied paths at this same site. They obey items 1 and 2 at the larger scale. The new connections have range $C_D W_{r'}$ about the smaller center and score at least $-C_D Q_{r'}$. Thus the restored paths stay within $(D-1) W_r$ of the larger line, by \eqref{timepower} and rounding, and each scores at least $-M_1 Q_r$ in that interval for fixed $M_1$ depending only on the preceding bounds with $\sigma\leq1$. Optimizing outer portions and restricting to this cylinder does not increase slack. This proves the failure $B_z$ on the successful refresh, so \eqref{condnext} follows as in \eqref{condfirst}.


\step{Summing over centers}
At fixed radii let $D_z$ and $D_{z,w}$ denote the indicators of \eqref{condfirst} and \eqref{condnext}. We have
\begin{equation*}
 \sum_z\E D_z\leq C_2\,,\qquad
 \sum_{w:\mathcal C_w\subset\mathcal C_z}
          \E[D_{z,w}\mid\F_z]\leq C_2\sqrt{\epsilon_1}\,.
\end{equation*}
For the first inequality sum $2\E I_z$. For the second sum $2\E[I_w\ind_{B_z}\mid\F_z]$ by nested integration, using that $B_z$ is a single event for all $w$. Apply Cauchy--Schwarz, \eqref{condbad} and the conditional second moment \eqref{twomom}. For this last bound first condition outside the union of the smaller test boxes and then integrate the remaining part of $\mathcal C_z$. In particular $C_2$ is independent of the ratio of radii, $\epsilon_1$ and $\sigma$.

For each decreasing list of $k+1$ radii with successive ratios at least $B_*$, the expected number of nested center sequences satisfying the first and successive tests is at most $C_2(C_2\sqrt{\epsilon_1})^k$. Indeed every initial segment of tests is measurable outside the last cylinder, so one may condition and sum from the final step back. Fix $\epsilon_1$ so small that $2(C_2\sqrt{\epsilon_1})^{\delta_0/4}<1/2$, then $\sigma$, then $B_*$. Split dyadic indices into residue classes modulo a fixed integer $b_*$ with $2^{b_*}\geq B_*$. If the assertion fails and the simultaneous tests hold, some residue class of size $j\geq c_{b_*}\log n$ contains at least $\delta_0 j/2$ regular failures at one site. They give a nested sequence with $k\geq\delta_0 j/4$ by \eqref{condfirst} and \eqref{condnext}. Sum over the at most $2^j$ lists, then over the fixed number of classes. This gives a polynomially small error uniformly over the sites.
\end{proof}

