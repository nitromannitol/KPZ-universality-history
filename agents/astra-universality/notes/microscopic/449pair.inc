
\section{Disjoint paths at one change of ancestry}\label{sec:twoarms}

For an experiment of $T$ steps with the scales \eqref{descentunits}, take two distinct ordered starts and a common end. All three moving positions are within $D w_0$ of the origin. Use the same independent vertex data on both paths. Pay the interior rows, allowing either convention on the two outside rows. Write $M_1,M_2$ for the two centered values. The score of a pair is the sum of the two centered scores and its \textbf{normalized score} subtracts $M_1+M_2$. For a family of pairs use the aggregate of these normalized scores. We use the same definition with two distinct prescribed ends when indicated. For ordinary paths the normalized score of the full product is zero.

For a station $z$ on a row $t$ consider either of the following families.
\begin{enumerate}
\item The two paths are disjoint before $t$ and both visit $z$ at $t$.
\item On arriving on row $t$ but before paying there, the paths are still disjoint, at two adjacent stations, one of them $z$. Allow both paths to continue from $z$, paying for $z$ according to the ordinary convention. Thus there is one extra move of one station at no cost.
\end{enumerate}
Disjoint means no common station at the same time. Use the same plane subtraction between the prescribed ends even for the extra move. This convention changes the sum of deterministic terms for the ordinary pieces by at most $|m|$. When $t=0$, take the move before paying any initial reward. Thus if the initial row is paid, both paths of the second family pay the reward at $z$. The word \textbf{pair} below includes this possible discrepancy of one station for the second family.

Take the scales of the preceding section with $h_N\ge h_*$. Use cells at scale $h_i$ of time length $t_i/100$ and moving width $w_i/100$ on a rectangular grid. Let $u$ satisfy $1\le u\le h_N$. Count the cells of scale $h_N$ where some family at $(z,t)$ as above has normalized score at least $-u$.


Say a subfamily \textbf{fits} at $i,L$ if throughout the time interval of \eqref{descentbox} inside the experiment both paths stay within $L w_i$ of $x_P$, with $P$ the center of the final cell. We use this terminology also for cuts just before and just after the extra move. A cell with a near pair has an \textbf{ordinary comparison} for a specified subfamily at $i$ if for some $L\in\mathcal I_M$:
\begin{enumerate}
\item its normalized score restricted to pairs fitting at $i,L$ is at least $-2 h_N$,
\item the tests of Section~\ref{sec:shell} pass at $i,L$, including the refill requirement, with all absolute rewards in \eqref{descentbox} at most $2 L^2 h_i$,
\item the time coordinate $t_P$ is more than $t_i$ from both outside times.
\end{enumerate}
A \textbf{boundary comparison} requires only the first condition, and $t_P$ within $t_i$ of an outside time, at some $L\in\mathcal I_M$. The constant $D_2$ defining the inner box and the refill regions will be specified in the proof. Throughout, a near subfamily means one with normalized score at least $-u$.

\begin{proposition}\label{nearcount}
One can choose fixed constants, including $R,M,h_*$, so that:
\begin{enumerate}
\item The expected number of counted cells is bounded uniformly.
\item For $0\le l\le N$, the expected number of cells with some near subfamily having neither an ordinary nor a boundary comparison at any $N-l\le i<N$ is at most $C e^{-c l}$.
\end{enumerate}
In particular both assertions concern all subfamilies, not just the family chosen before seeing the environment.
\end{proposition}

The proof will first give a comparison of paths in nested boxes. It will then count the boxes allowing an ordinary comparison by modifying the interior. The main issue in passing between them is a single site of exceptionally high reward. It may remain the largest reward in many successive boxes. In that case we will also count intervals on which disjoint paths could have remained optimal close to a \emph{prescribed} point.


\subsection{Contraction around a specified station}

Call level $i$ a boundary level when $t_P$ is within $t_i$ of an outside time. Ignore the first level for this discussion, so $t_i\le T/R^2$. At most one of the two ends of the experiment can matter. For a good step require the three tests in Section~\ref{sec:shell}, allowing one exceptional site but \emph{none} at a boundary level. Include the refill requirement only when considering an ordinary comparison and $L\in\mathcal I_M$ and the $2L^2 h_i$ bound holds. In these requirements we use $\varepsilon$ sufficiently small after fixing $R$. If $L a(t_i)>c_0$ the step is always good and requires no tests.

\begin{lemma}\label{contractpair}
Take $R$ large, then $M,h_*$ sufficiently large. At any good step $1\le i<N$ put $L'=\max(M,R^{-\beta_i}L)$. The normalized score of pairs fitting at $i,L$ but not at $i+1,L'$ is at most
\begin{equation}\label{discarded}
                          -c R^{-u_i} L^2 h_i\,,
\end{equation}
where $c>0$ can be taken independent of $M,h_*$. At any good step requiring tests the normalized score of all pairs fitting at $i,L$ is at most $C L^2 h_i$. The same statements hold with the disjointness requirement dropped.
\end{lemma}
\begin{proof}
If $L a(t_i)>c_0$ just use bounded speed about the prescribed station since $c_0 R^{\rho/2}$ can be made larger than ten. Otherwise write $h=h_i$. Use cuts at distances $.9 t_i$ in time on both sides of $t_P$, using the nearer outside end if necessary. If an exceptional site is at time distance at least $.5 t_i$, use distances $.4 t_i$ on both sides. Round all cuts to integer times. Fix the positions of the two paths on the cuts. If a path uses the exceptional site in this interval split it also at that site, retaining its reward exactly. When the extra move is on this row, the paid site is the one after that move.


Every resulting piece between the cuts, with the possible split at an exceptional site but not yet split at the meeting row, has duration at least $.3 t_i$. At a boundary level there is no exceptional site and one side of the interval still has length $.9 t_i$ up to rounding. At an interior level with a split, the cuts at distance $.9t_i$ are separated from the exceptional row by at least $.4t_i$ up to rounding. Call these the long pieces. Make the comparison with the independent ordinary paths between the same cuts, also using that site when prescribed. The open lower links are available with the same payments at the cuts. If the extra move occurs at the initial row and it is paid, the ordinary comparison pays the original starting station instead. This costs at most $2 h_i L^{2-\delta}\le\varepsilon L^2 h_i$ by taking $M$ large, since no exceptional site is allowed at a boundary step. For a piece of duration $d$ its velocity differs from $v$ by at most $8L a(t_i)$. Use a supporting slope $p$ to its shape loss, with $|p|\le C L a(t_i)$ by \eqref{weakquad}. The upper estimate at this tilt matches the deterministic term in the lower estimate. Indeed, writing $x$ for the moving displacement and $y=v+x/d$,
\[
                         -px+d q(p)=-d\psi_m(y)\,.
\]
Use this upper estimate also for pieces containing the extra move, splitting there, at cost $O(1)$ for the move. The total comparison error is at most $C\varepsilon L^2h+O(\log h)$, counting all possible cut positions and any choices to split. For logarithmic sums this follows by factoring the sum at the cuts with these positions fixed, dropping path restrictions only for upper bounds and comparing to a subsum of the ordinary product for lower bounds. This proves the second assertion.

Failure of the next fit requires a subpiece of duration at most $3 t_{i+1}$ and moving displacement at least
\[
                              \tfrac14 R^{\rho/2} L a(t_i)t_{i+1}
\]
in one of the long pieces, by $L' w_{i+1}\ge R^{\rho/2} L a(t_i)t_{i+1}$ from \eqref{decreaseunit}, following a path from $(z,t)$ to the violating position. The change of one station is absorbed by taking $h_*$ large. In its upper bound use $p\pm L a(t_i)$ on this subpiece with sign chosen to strengthen its penalty, and $p$ elsewhere. Take $D_3$ to include these tilts before choosing $R$. The gain in the estimate is at least $(R^{\rho/2}/4-C)R^{-u_i} L^2 h$ by \eqref{weakquad}. A bounded number of extra splits at variable times and positions costs another $O(\log h)$ for sums. This proves \eqref{discarded} by the stated order of choices.
\end{proof}


\step{Starting and continuing the descent}
At a failed step use $L'=R^2L$, so fit persists by inclusion. At a boundary step with $L\in\mathcal I_M$ we can count the parent cell directly: if there is a fit then a prescribed outside endpoint is in the fitting box, hence there are at most $C_M$ such parent cells at that scale. We call this a boundary comparison and allow it even without a good step. We will also use the comparison at $i=0$ described next.

To start, take the least $L_0$ in $M,2M,4M,\ldots$ so that at all values $L\ge L_0$ on this list the following estimate holds. Paths with maximum absolute moving position in $[Lw_0/4,Lw_0/2]$ have normalized pair score at most $-c L^2 H$, using maximum over the two paths in this test. The estimate is vacuous beyond $L=C/a(T)$ by speed. Take $M\ge100(D+1)$. A failure at $L$ requires a large site at index zero or a link failure of Lemma~\ref{jointfailure}, with fixed changes of constants. Here and in these initial tests use group zero extended to times $|t-t_P|\le 2T$. To see this, test the upper planes up to tilts $\pm c' L a(T)$ with $c'$ small and fixed in a box of moving radius $L w_0$ about zero, requiring no large sites. Use the lower estimate just for the two full chords with velocity within $2D a(T)$ of $v$. The proofs of Lemmas~\ref{shortrange} and \ref{jointfailure} allow this even when $L$ is of order $1/a(T)$: use $c' L$ as parameter with the spatial enlargement constant increased, and a fixed tilt range in these units. For the lower test $M$ is large enough to include the full chords in this range, with the change of parameter. The initial test uses a fixed multiple of the ordinary spatial radius and a fixed multiple of $B_{0j}$. Split paths at a largest excursion and at any extra move. On the way to the excursion use the tilt of its sign, getting a penalty at least $(c'/8-C(c')^2)L^2 H$. Elsewhere take zero tilt. The lower cost for the full chords is $O_D(H)$ in addition to the small errors. Taking the accuracy sufficiently high and $c$ sufficiently small proves the assertion.


Any near subfamily therefore has a restriction to paths of maximum position less than $L_0 w_0/4$ with negligible loss. Thus $|x_P|\le L_0 w_0/2$ and the restricted pairs fit at $0,L_0$. The first step to level one can always take $L_1=R^2 \widetilde L_0$, where we round $L_0$ upwards to $\widetilde L_0=M R^{d\Delta}$ with the least possible integer $d\ge0$. If $L_0>M$ record the failure just explained at $L_0/2$. The same site-size estimate for group zero applies in counting this record, using a constant spatial enlargement and a fixed factor in the large-site threshold. Take the full-space enlargement at this level large enough to contain the later boxes. Use exactly $B_{0j}$ at $\widetilde L_0$ for recording a large site, adjusting the bounded clipping factors in the proof of this test. This guarantees that such a site still in a subsequent box with parameter in $\mathcal I_M$ is large there.

Continue to level $N$. For maxima the restriction to each successive fit loses nothing required by the near score. For sums the mass removed, divided by the exponential of $M_1+M_2$, is at most
\[
      \sum_{L\ge L_0\ \mathrm{on\ the\ list}} e^{-cL^2 H}
        +\sum_{i=1}^{N-1}\exp(-c R^{-3.35} M^2 h_i)
                       \le \tfrac14 e^{-h_N}\,.
\]
Here $M,h_*$ are large. In particular every restriction so obtained has normalized score at least $-2h_N$. This argument concerns a single given point of any final cell. The tests and the choice of parameters are shared by all the points satisfying the given fitting restrictions. There is no sum of the displayed bound over the points.

