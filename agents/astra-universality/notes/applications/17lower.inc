
\subsection{Two routes to nearly the same minimum}

For the rest of the proof take $k/2\leq j\leq k$. The constants below are uniform in $j$. Let $y$ be the first hit of depth $\lfloor L/2\rfloor$ on a simple minimizer from $(j,0)$ of the individual cost with terminal charge, in the finite rectangle. Make this choice independently of the lag, meaning by a fixed measurable rule on the costs.

\begin{lemma}\label{midpointlag}
By taking $b$ sufficiently large we have, with probability $1-o(1)$,
\begin{equation}\label{midlag}
 |T(o,y)-T(z,y)-(Q_0-Q_j)|\leq k^{-2}\,.
\end{equation}
\end{lemma}
\begin{proof}
Put $\lambda=k^{-8}$ and consider the four starts on the top side at stations $-2k,0,j,2k$. Use the three terminal charges with labels $d,d\pm\lambda$. Except for a rapid error the corresponding individual optima agree with those in the horizontally infinite strip and the paths localize as before. The whole gradient at a launch with label $e$ differs from $p_e^\downarrow$ by $O(L^{-\gamma/3})$ by the proof of Proposition~\ref{urow}. For every such path, every initial segment of diameter at least $L/5$ has gradient within $O(L^{-\gamma/8})$ of the same vector, by Corollary~\ref{angsum} with $u_r=r^{-1/8}$ from scale $L/5$.


This applies to the prefix to $y$ from $z$. The three other chords to $y$ differ in gradient by $O((k/L)^\omega)$ by H\"older continuity. Simple minimizers to $y$ from the four starts have length $O(L)$ with rapid error, by first going to $z$ and following the given path for a trial, and using \eqref{longcheap}. Thus their first hits at depth $\lfloor L/4\rfloor$ also have gradients within $O(L^{-\gamma/8}+(k/L)^\omega)$ of $p_d^\downarrow$. All these errors are $o(\lambda)$ on increasing $b$.

For a charge of label $e$ write $F_i^e$ for minus the individual optimum price at start $i$, and let $G_i$ be either $F_i^d$ or $-T((i,0),y)$, using the same choice throughout. The path for $F_i^{d+\lambda}$ from an earlier station $i$ has its first hit of depth $\lfloor L/4\rfloor$ to the right of the hit on the path for $G_{i'}$ from every later station $i'$. Indeed the horizontal gradient component is nondecreasing in horizontal displacement per unit depth by convexity, and the difference at least $\lambda/2$ requires horizontal separation in displacements at least $c L\lambda^{1/\omega}\gg k$ by taking $b$ large enough. The speeds are bounded by the cone estimate. The paths must therefore intersect. We can extend them one edge beyond both cut rows at their respective endpoints on these rows to allow for horizontal edges on the top side. Exchanging continuations there and using the reverse comparison at $d-\lambda$ gives
\begin{equation*}
 F_{i'}^{d-\lambda}-F_i^{d-\lambda}
   \leq G_{i'}-G_i\leq F_{i'}^{d+\lambda}-F_i^{d+\lambda}\,.
\end{equation*}
Here the exchange is at an intersection in the original strip.

The signed width of the bracket between $-2k$ and $2k$ is bounded by $8Bk$ in absolute value, and its mean in the horizontally infinite strip is $8k\lambda$. On success the width between $0$ and $j$ is nonnegative and no larger than this full width. The comparison of the two choices of $G$ therefore gives \eqref{midlag} by Markov's inequality, charging a rapid error for failure of the bracket or localization.
\end{proof}

Fix $0<h_0<1/10$. Except on an event of probability $o(1)$, the lag interval
\begin{equation}\label{lagblue}
 [X_j-h_0/2,X_j-h_0/4]\,,
\end{equation}
lies inside $[-\kappa j,\kappa j]$. At almost every such lag the blue individual winner attains $U$ and is entirely blue. Take a simple minimizing path from $o$ to $y$ followed by that winner from $y$ onwards. By the comparison \eqref{midlag} of Lemma~\ref{midpointlag} this route costs at most $U+h_0$. Its initial site is red on the event of Lemma~\ref{loccontact}. On the prefix to $y$ let $w$ be the last red site and $x$ the next site. The entire portion through $w$ is red since the path from $o$ to $y$ is a minimizer from that root. Replace its initial part through $x$ by a simple minimizing prefix from the blue root. This gives an entirely blue route via $x$ at price at most $U+h_0$. The site $x$ belongs to $\mathcal C_1$. It is at depth at least $c k^{1/8}$ and no greater than $3L/4$ on the common high probability tests. For the upper bound a portion from $x$ to $y$ decreasing depth by $L/4$ would contradict the cone conclusion in the proof of Lemma~\ref{loccontact}, using the same angular test at $x$. We always take the displayed occurrence of $x$ if there are repeated visits.


\subsection{The outward translation}

\step{Excluding collisions by angles}
Take $m>0$. Suppose at a vertex $p$ of an entirely blue route there is a red vertex $v$ within $m/C_{12}$ of $p+m e_1$, with $C_{12}$ a large fixed constant. Join the red root by a strict prefix to $v$ and extend horizontally to the right side of the rectangle. By alternating endpoints this walk and the blue route intersect. More precisely, enlarge the rectangle by one in each direction, adding vertical edges at the two roots and the blue terminal, and continuing the horizontal extension to the new side. This reduces to alternating boundary order for two walks interior apart from those endpoints, and loop erasure and planar separation as in M2.4 give an intersection. The intersection must be on the horizontal extension by strictness. Hence the blue route has a chord with one endpoint $p$, of horizontal magnitude at least $m(1-1/C_{12})$ and vertical magnitude at most $m/C_{12}$. This is impossible if the chord gradient in path order is within a sufficiently small fixed tolerance of $p_d^\downarrow$, by the cone bound. The same applies for a red route with a blue vertex near $p-m e_1$, using the left side.

We describe two choices for the angular tests of Corollary~\ref{angsum} on routes of price at most $U+1$. The tolerance may be made as small as prescribed. Use the localization of Lemma~\ref{loccontact}, including its whole gradient bound. All tests below have maximum scale a sufficiently large fixed multiple of $L$.
\begin{enumerate}
\item For the lower bound in \eqref{prevariance}, put $S=S(k)$. From a dyadic scale $r_0$ between $C_{\rm ang}\log k$ and twice that value, use $u_r=u_0(r_0/r)^{1/8}$ at all sites. Choose $u_0$ sufficiently small and then $C_{\rm ang}$ sufficiently large. This gives the desired tolerance above diameter $2r_0$, except with probability $O(k^{-M})$ for each prescribed $M$, by \eqref{joinerr} and \eqref{sumgrad}. Take $m=\lceil C_{13}\log k\rceil$ with $C_{13}>10 C_{\rm ang}$. Thus there are no collisions on entirely strict routes in the test, outside that error, and the box of each fixed radius $C_{14} S$ about $x+m e_1$ is entirely blue at the lags in \eqref{lagblue} where $x$ has been constructed, since $S=o(m)$.

At $x$ we also require angles down to each fixed positive multiple of $S$. For the additional dyadic scales below $r_0$ take $u_r=(\log r)^{-1/900}$. These contribute $o(1)$ to \eqref{sumgrad}, since there are $O(\log\log\log k)$ such scales and $\gamma>0$. The integrated expectation of the number of contacts of allowance one failing at least one such test tends to zero by Corollary~\ref{ubad}, since $5/900<1/120$.
\item For the improved lower bound, use \eqref{uphisharp} with $P=80$ and $\gamma=1/3$. Take $S$ a sufficiently large constant and then $m$ a sufficiently large constant. At contacts use $u_r=(\log r)^{-12}$ from a fixed positive multiple of $S$ for allowance one at $x$, and from $m/4$ for allowance $m+2$ at possible collisions. The tail sum of gradient errors tends to zero with the starting scale, since the dyadic sum uses powers $(\log r)^{-4}$. Corollary~\ref{ubad} applies with $a=60$, absorbing polynomial factors in \eqref{joinerr} by decreasing the exponential constant. Its bound on the integrated expected number of failures at $x$ tends to zero as $S\to\infty$ in the limit superior in $k$. Take $m>C_{12}C_{14}S$ so that on success the box about $x+m e_1$ is again entirely blue. For collisions on either color, at a contact of allowance $m+2$ the angular error at scale $m/4$ or above must fail one of the local tests. Thus Lemma~\ref{ucollision}(2) applies to the retained edges.
\end{enumerate}
In either case we can also impose at $x$ the tests of Lemma~\ref{ang} at radius $S$, with arbitrarily small fixed parameter $u>0$, and \eqref{lowuniform} for the raised costs as a local test there. The failure at a site is at most $C e^{-c S}$ with constants depending on the fixed choices. This is again covered by Corollary~\ref{ubad}.


\step{A cheaper trial}
Use the two routes through $x$ constructed at \eqref{lagblue}. Take the last site $z_1$ at distance $S$ before $x$ on the incoming blue prefix. Take the last site $z_2$ at distance $\lceil\vartheta S\rceil$ before $x$ on the prefix from $o$, with $\vartheta>0$ small and fixed. Set
\begin{equation*}
 Z=x-z_1\,,\qquad Y=x-z_2\,.
\end{equation*}
Take the angular tolerances above sufficiently small, down to diameter $\vartheta S/2$. For each fixed small $\eta>0$ we can thus ensure
\begin{equation}\label{uxytaylor}
 \mu_B(Z-Y)
 \leq\mu_B(Z)-g(Z)\cdot Y+C\vartheta^{1+\omega}S
 \leq\mu_B(Z)-\mu_B(Y)+\eta\vartheta S+C\vartheta^{1+\omega}S\,,
\end{equation}
by the H\"older estimate on the annulus and the closeness of both gradients to $p_d^\downarrow$. In the first bound we take $S$ large enough that $|Y|\leq2\vartheta S$.


All three sites are interior along the respective routes at the radius required in \eqref{through}. Indeed the roots and terminal side are at distances at least $c k^{1/8}$, by the choice of $x$. The arc from $z_2$ to $x$ is minimizing between these sites and has cost $T(z_2,x)$ even though $x$ is blue. Take the accuracy $u$ in the tests at radius $S$ sufficiently small compared to $\eta\vartheta$, and $S$ sufficiently large. By \eqref{through}, the lower test in Lemma~\ref{ujoin} and \eqref{uxytaylor}, we have
\begin{equation}\label{ufshort}
 T(z_1,z_2)+T(z_2,x)
       \leq T(z_1,x)+3\eta\vartheta S+C\vartheta^{1+\omega} S\,.
\end{equation}
Use simple minimizers. A join from $z_1$ to $z_2$ and the arc from $z_2$ to $x$ have at most $C S$ edges by the last test of Lemma~\ref{ang}, since their costs are $O(S)$. They lie within $C_{14} S$ of $x$ with $C_{14}$ fixed sufficiently large. The latter arc contains at least $c_2\vartheta S$ expensive edges, with $\theta$ as in Corollary~\ref{raised} and $c_2>0$ independent of small $\vartheta$. Indeed with the increment of one on expensive edges, its cost is at least
\begin{equation*}
 \mu_B(Y)+\epsilon |Y|-uS\,,
\end{equation*}
while its actual cost is at most $\mu_B(Y)+C u S+2h_0$. Decrease $u$ also compared with $\epsilon\vartheta$.

Translate the blue route through $x$ by $m e_1$, replacing its arc from $z_1$ to $x$ by the translate of the join to $z_2$ followed by the arc from $z_2$ to $x$. On the replacement use the actual assigned costs of the new array. Each such edge at its translated address either has its own old cost or receives a fresh independent sample. This follows because all translated endpoints are blue, so there was no red assignment to these addresses. On the arc from $z_2$ through $w$ both old endpoints of every edge are red, so every assignment there is fresh. At most the last edge to $x$ is lost in this count.

Require the fresh costs of the replacement to be at most $a+\epsilon'$ for a small fixed $\epsilon'>0$. Conditional on the old field this has probability at least $p_S=\exp(-C_{\epsilon'} S)$, uniformly in $m$, by the length bound and the fresh-cost rule. The increase relative to the old cost of this replacement is at most
\begin{equation*}
 C\epsilon' S-\theta(c_2\vartheta S-1)\,,
\end{equation*}
even for repeated edges. In particular the step from $w$ to $x$ never requires paying its full cost as an extra error. By \eqref{ufshort}, first choosing $\vartheta$ small, then $\eta$ small and then $\epsilon'$ small, this saves at least two against the removed blue arc for large $S$. All other constants in the angular and local tests can be chosen after $\vartheta,\eta$. In the fixed choice take $S$ large enough for those tests and only then take $m$ large. The gain and $p_S$ are independent of this last increase.

\step{Integrating the gain}
Outside an error tending to zero in probability, the initial event providing \eqref{lagblue} has lag length $h_0/4$. In the first choice of $S$ the integrated measure removed by additional local tests at the selected contact tends to zero. In the second it can be made less than $h_0/16$ for all sufficiently large $k$. Thus the expected lag measure on which we can try the saving is at least $h_0/8$. Use the new trial on success, and otherwise translate the ordinary winner. The provisional price with actual costs on the replacement decreases by at least one below $U$, allowing for $h_0$. Collisions on unchanged parts are charged as in Lemma~\ref{ucollision}. Each of the routes consists of at most three simple pieces so the multiplicity is bounded. The collision charges are bounded in unconditional expectation including the event of cheap fresh assignments, since we count all possible failing contacts.

For $S=S(k)$ the errors from failed global tests are $O(k^{-2})$ in integrated mean by choosing $M>2b+5$ and using the deterministic cost bounds. The retained edges have no collisions on success. For fixed $S$ the errors are bounded in the limit superior by a quantity tending to zero with $m$, so take $m$ large enough to make this less than $h_0p_S/32$. In both cases we obtain, for $k/2\leq j\leq k-m$ and large $k$,
\begin{equation*}
 \int_{-\kappa j}^{\kappa j}\E[U_j(s)-U_{j+m}(s)]\dd s\geq h_0 p_S/16\,.
\end{equation*}
Here $k^{-2}=o(p_S)$ also in the first case. Sum \eqref{varlag} backwards from $k$ in steps of $m$ down through $k/2$. This gives $\E X_k^2\geq c k p_S/m$. Use \eqref{xapprox}. In the first case $\log m=o(S(k))$ and in both cases the error in second norm is negligible relative to $\sqrt{k p_S/m}$. This completes the proof of Proposition~\ref{uvariance}.

