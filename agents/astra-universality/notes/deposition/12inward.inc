
\section{Spatial moments uniform in the time horizon}\label{sec:inward}
\begin{proposition}\label{spatial}
For every $T\geq0$, $d\in P$, integer $k\geq1$ and real $p\geq1$, for both rules,
\begin{equation}\label{spatialmax}
 \left\|\max_{0\leq j\leq k}|H_T^d(j)-H_T^d(0)-dj|\right\|_p
 +\left\|\max_{0\leq j\leq k}|U_T^d(j)-U_T^d(0)|\right\|_p
 \leq C p^C\sqrt k\,.
\end{equation}
\end{proposition}
\begin{proof}
We use the clock assignment in Section~\ref{sec:move} for a shift of one towards the other start, following the comparison in \citet[Proposition \texttt{c:shift}]{AP}. Conflicts may now occur. We bound their effect using only the last loss on a winning path.

\step{Control of a loss}
Start the transposed rule at $0,k$ with offers $0,-dk+l$, and terminal offer $dj$ at station $j$. This uses terminal slope $-d$ in Section~\ref{sec:contact}, allowed by symmetry. Let $D_k=U_2-U_1$ be the difference of the totals before lag. By reversal it has the law of $H_T^d(k)-H_T^d(0)-dk$ for ordinary heights. Use $u=1$ for the first family with priority always to the family of higher old initial offer, including lag. If $k=1$ the new starts coincide. Give them their prescribed individual offers.

Choose an old maximizing route. If it loses no used mark then it transfers. Otherwise let $t,i$ be the time and source of the last lost mark, and $p_*=(\lfloor t\rfloor,i)$. Just before that mark a strict prefix of the priority family at a station $j$ one step from $i$ requests the same translated position. Let $A,A'$ denote respectively the old winning and priority prefix values just before the mark. Suppose $\G_{p_*}(r)$ holds for dyadic $r\geq h_0$. We have
\begin{equation}\label{lastloss}
 A'\geq A-Cr\,,\qquad |l+D_k|\leq C r\,,\qquad E_{p_*}(Cr,l)\ \text{holds}\,.
\end{equation}
Indeed if $t\geq Lr$ with $L$ fixed large, the winning prefix can change its last $Lr$ to reach $j$ instead. Its old chord has interior velocity by the direction estimate, hence so does the changed one with a slightly smaller margin. Use the connection test and the word bound at the corresponding scale. If $t<Lr$, the priority prefix has at least its initial offer and the other gains at most $C r$ above its lower offer. This proves the first inequality. Extend the priority prefix to the old winner $Lr$ later, skipping the lost mark, by the same tests. If less time remains then stay, paying at most $C r$ also in terminal offer. This gives the other conclusions of \eqref{lastloss}.

In the new diagram impose at each prescribed center one further test. All pairs of duration $Lr$ in the relevant box with velocity in the enlarged compact interval must be connected inside a fixed enlargement. The conditional failure probability given the old field outside a square of radius $C_1 r$ is at most $C e^{-cr}$ by the conditional assignment property and the two Poisson displacement tails, using inward rounding on a unit grid and the word bound. Take $C_1$ to include the possible shifted sources. On both good tests,
\begin{equation}\label{newloss}
 U'\geq U-C r\,.
\end{equation}
Indeed the priority prefix transfers through the cut just before the lost mark and is now at the exact translated position of the winner there. Use a new connection from that position to the translated winning route $Lr$ later. The remainder transfers by the choice of the last loss. If less time remains, stay. Translation of initial and terminal offers cancels their changes along each transferred route, and the difference between the translations in the joined route costs at most $|d|$. This proves \eqref{newloss}.

\step{Integration in the lag}
At every center large dyadic scales are almost surely good for almost every lag by summability. In case of a last loss use the least good dyadic $r\geq h_0$ for that center, and denote the event of its use by $B_r(l)$. At every size above the first,
\begin{equation*}
 \int_\R\PP(B_r(l))\dd l\leq C e^{-c r^{4/5}}\,,
\end{equation*}
by \eqref{lastloss} and the last two bounds of Proposition~\ref{contacts} at $r/2$, summing over centers. At the first size use just the band in \eqref{lastloss}. Its length is deterministic although its center is random.

At each lag the difference of expectations $\E(U-U')$ equals
\begin{equation*}
 \E\big[(D_k+l)^+-(D_{k-1}+l)^+\big]\,,
\end{equation*}
by translation, where $D_0=0$. Take integer $p\geq1$, write $a_k=\|D_k\|_{2p}$ and integrate against $2p(2p-1)l^{2p-2}$ as in \eqref{call}. Both centered variables have zero mean. Thus
\begin{equation}\label{summoment}
 a_k^{2p}-a_{k-1}^{2p}\leq C p^2
 \sum_{r} r^2(a_k+C r)^{2p-2} w_p(r)\,,
\end{equation}
where $w_p=1$ at the first size and $w_p(r)=\exp(-c r^{4/5}/p)$ otherwise. Indeed by \eqref{newloss} the integrand before the factor $2p(2p-1)$ is bounded above on each event by $C r(|D_k|+Cr)^{2p-2}$, and it is nonpositive off all events. For $p>1$ use H\"older with exponents $p/(p-1),p$ on field and lag, retaining the band of length $Cr$ in the first factor and the integrated event probability in the second. For $p=1$ use either the band or the probability bound directly. This also justifies taking the integral by truncation using the call subtractions.

For $b_p=C_2 p^{C_3}$ with large fixed constants the right side of \eqref{summoment} is at most $C p^2 b_p^2(a_k+b_p)^{2p-2}$. In fact $\sum r^2w_p(r)\leq C b_p^2$ and $\sum r^{2p} w_p(r)\leq (c' b_p)^{2p}$ with arbitrarily small fixed $c'>0$ after choosing $C_2,C_3$. Maximize $r^{2p}\exp(-c r^{4/5}/(2p))$ and sum the remaining tail. Apply Minkowski with weights $r^2w_p(r)$ to power $2p-2$ when $p>1$, increasing $C_3$ if needed. If $a_k\geq 2p b_p$, division by $a_k^{2p-2}$ bounds $a_k^2-a_{k-1}^2$ by $C p^2 b_p^2$ whenever this difference is positive. Otherwise the same bound is immediate. Summation from $a_0=0$ gives $a_k\leq C p^C\sqrt k$.

By the identity with $S$ in Section~\ref{sec:model}, an increment after taking neighboring maxima is between the extreme paired increments, giving the same bound up to a factor three. Reversal gives the free versions. Finally use a dyadic partition up to the next power of two above $k$. At level $j$ take the maximum of at most $2^j$ increments of length at most $2k/2^j$. In norm of order $\max(4,\lceil p\rceil)$ this costs at most $C p^C 2^{-j/4}\sqrt k$. Each difference from zero uses at most one increment per level. Summation gives \eqref{spatialmax}.
\end{proof}

