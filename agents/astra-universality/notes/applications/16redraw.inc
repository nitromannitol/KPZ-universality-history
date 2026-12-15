\subsection{A change of costs on a tail}

\begin{proposition}\label{ucount}
In \eqref{intJ} we have
\begin{equation}\label{ucountres}
 J(h)\leq C\exp\big(C h\phi(h)\big)\qquad(h\geq3)\,,
\end{equation}
for \eqref{uphi}, and also for \eqref{uphisharp} if \eqref{straighttest} holds uniformly for the family of caps used.
\end{proposition}

\begin{proof}
Take $h$ a sufficiently large integer with $h\leq\log^2 k$. Use $K,l$ from Lemma~\ref{utube} and
\begin{equation*}
 R=\lceil \min(\exp(h\phi(h)),\log^8 k)\rceil\,.
\end{equation*}
In particular $R/l\to\infty$ uniformly. Discard the common exceptional event of Lemma~\ref{loccontact}. Other exclusions below are local failures at the center $p$ of a contact and will be counted at the end by Lemma~\ref{uerase}. First impose Lemma~\ref{ugeotime}, leaving witnesses of each color within $T$-distance $H=C_2 h$ for a fixed $C_2$.

\step{Near the terminal side}
At $p$ within $4R$ of this side, require a connected separating set as in Lemma~\ref{uerase} at radius $6R$, meeting the side and costing at most $C R$. For every $q$ within $4R$ of the same side also require
\begin{equation}\label{termcost}
 T(p,q)\geq(A_*-\kappa)|p_1-q_1|\qquad (|p_1-q_1|\geq R)\,.
\end{equation}
These failures are local within radius $C r$ with probability $Ce^{-cr}$ for the respective dyadic scales $r=2^i R$ of horizontal separation, using $r=R$ for the separator. Use the lower test in Lemma~\ref{ujoin} in the plane, which can use additional independent costs outside the rectangle.

Then $V(p)=-dp_1+O(R)$. The lower bound follows by testing the possible terminals in \eqref{termcost} and using nonnegativity on nearer ones. For the upper bound take a minimizing prefix to $p$ up to its first visit to the separating set. Its price is at most $D(p)$. Finish along the set on the terminal side at additional price at most $-dp_1+C R$ and use $D(p)+V(p)\leq U+h$. Thus two remaining contacts in this region have arrival difference at most $|d||p_1-q_1|+C R$. By Lemma~\ref{ordercontact} and \eqref{termcost} their separation is $O(R)$. That lemma bounds the length of the lag interval by $6H$, so the integrated number of these contacts is at most $C R^3$.


\step{Choice of a box}
Suppose $p$ is more than $4R$ from the terminal side. Take a minimizing tail from $p$, and choose on it a vertex $x$ at distance between $R$ and $2R$ from $p$. Let $y$ be the first subsequent site at distance $l$ from $x$. We describe local tests for choosing $x$, using a fixed large integer $K_0$. Write
\begin{equation*}
 a_0=h\lceil K_0 l/h\rceil\,,\qquad
 \mathcal A=\{w:|w-x|<a_0\}\,.
\end{equation*}
We will redraw the costs on all edges with at least one endpoint in $\mathcal A$. This square and its fixed enlargement fit in $\Lambda$ for all large $h$, by the distances to the sides. The following tests depend only on old variables within $C l$ of $x$.
\begin{enumerate}
\item There is a connected set $S$ of cost $\leq C l$ in the annulus with radii $a_0,a_0+h$, separating its inside and outside, using only retained edges. At each of its vertices it contains a trace reaching distance at least $h/2$ at cost $\leq C h$.
\item In the box of radius $2a_0$ about $x$, the two tests of Lemma~\ref{ujoin} hold with errors $\leq C_0 h$ and required trace radius at most $h/3$. Conditional on the retained edges, they both hold after the redraw with probability at least $0.99$.
\end{enumerate}
For the first, place rectangles of size $2h$ by $h$ along the four sides with their longer directions along the sides. Use bands of width $h$ from one end of the outer square to the other with consecutive rectangles overlapping in squares of side $h$. Require a short longitudinal crossing of each rectangle and a short transverse crossing of each overlap as in Lemma~\ref{arm}. The crossings of adjacent bands meet at the corners. Their union separates the squares, since it contains a crossing of each band from end to end. Each vertex on this union has the asserted trace along a single crossing. The failure probability is at most $C K e^{-ch}$.

For the second test take $u=c_0 h/(2a_0)$ with $c_0$ small. We have $u^6 a_0\geq c h/K^5\to\infty$. By \eqref{joinerr} and Markov's inequality for the conditional failure probability, either test at a fixed $x$ fails with probability at most $C e^{-c h/K^4}$. For the conditional test the retained data outside the fixed enlargement are immaterial. These bounds are uniform over all possible directions of the step to $y$.


Except for a local event about $p$ within radius $C R$ of probability at most $C\exp(-cR/K^6)$, such a choice is possible on every tail. Indeed mark a tile of side $l$ when some potential choice $x$ in it fails. Its probability is at most $C e^{-c' h/K^4}$ including the union over sites. If there is no choice, the portion crossing from radius $R$ to $2R$ gives a chain of at least $cR/l$ distinct marked tiles adjacent in maximum norm. We can restrict the chain to tiles meeting that annulus and select a fixed fraction for independent tests by packing. Sum over at most $C R^2 8^q$ chains of length $q$. The resulting exponent is of order at least $R/K^5$, which gives the stated bound.


\step{Prices at the boundary}
Require every walk from $p$ reaching distance $R/2$ to cost at least $c'R$. Require also the tests for \eqref{through} at scale $R$ in the box about $p$, with a sufficiently small fixed $u$ and excess $h$. These are local conditions at radius $C R$ with failure $Ce^{-c R}$. Both $p$ and $x$ are interior at the required radius on the route through $p$, by the separation from roots and from the terminal side. Thus the tail between $p$ and $x$ costs at most $C R$, by \eqref{through} and minimality. Let $f,g_0$ be the first and last visits to $S$ on this tail. They surround $x,y$ in travel order. In particular
\begin{equation}\label{udfront}
 D(f)\geq D(p)+c'R-h\,,\qquad T(p,f)\leq C R\,.
\end{equation}
For the first inequality use $D(f)+V(f)\geq U$ and $V(p)\geq c' R+V(f)$. The path as far as $f$ on this tail uses retained edges.

After each redraw, denoting quantities by primes, $|U'-U|\leq C l$, by reconnecting between extreme visits to $S$. The least arrival at $S$ is unchanged. It is at least $D(p)+c'R-h-C l$ by \eqref{udfront} and the cost of $S$. Hence $D'(p)=D(p)$, and the two witnesses of colors at passage distance $\leq H$ keep their colors and that distance bound. Indeed reaching one of them from $p$ within $H$ cannot use $S$, and arrival at each of the three sites is cheaper than every first arrival at $S$. See Figure~\ref{fig:redraw}.

\begin{figure}[tbp]
\centering
\begin{tikzpicture}[x=.71cm,y=.61cm,>=Stealth]
 \draw[gray!40,fill=gray!8] (5,-3.5) rectangle (13,3.5);
 \draw[black!55,dashed,thick] (5,-3.5) rectangle (13,3.5);
 \draw[teal!75!black,thick] (4.64,-3.81)--(4.71,-2)--(4.6,-1)--(4.74,1.6)--(4.67,3.8)--(8,3.73)--(10,3.85)--(13.3,3.78)--(13.37,2)--(13.2,0)--(13.3,-1.8)--(13.3,-3.75)--(9,-3.83)--cycle;
 \draw[orange!40,line width=9pt,line cap=round] (9,0)--(11,-.65);
 \draw[black,thick] (0,2)--(1.2,2.6)--(2.2,1.55)--(3.3,1.2)--(4.2,1.55)--(4.71,1)--(5.5,.5)--(6.2,1)--(7.4,.5)--(8.1,.8)--(9,0)--(9.85,.55)--(11,-.65)--(12,-.52)--(12.2,-1.5)--(13.25,-.9)--(14.2,-2)--(14.9,-1.9)--(16,-2.65);
 \draw[blue!80!black,very thick,dashed] (4.71,1)--(6.45,-.3)--(7.1,-.1)--(8.4,-.65)--(9.27,-.1);
 \draw[blue!80!black,very thick] (9.27,-.1)--(9.85,-.15)--(10.38,-.55)--(10.84,-.55);
 \draw[blue!80!black,very thick,dashed] (10.84,-.55)--(11.8,.02)--(12.3,-.63)--(13.25,-.9);
 \foreach \x/\y/\a/\b in {0/2/p/above,4.71/1/f/above left,9/0/x/above left,11/-.65/y/below,13.25/-.9/g_0/above right}
  {\fill (\x,\y) circle (2.7pt) node[\b] {$\a$};}
 \node[teal!75!black,right] at (13.38,2.5) {$S$};
 \node at (7.5,2.5) {redraw in $\mathcal A$};
 \node[orange!65!black] (tube) at (10.2,-2.6) {tube of radius $h$};
 \draw[->,orange!65!black] (tube.north)--(10.15,-.75);
 \draw[gray,thick] (16,3.8)--(16,-3.8) node[midway,sloped,above] {terminal side};
\end{tikzpicture}
\caption{The terminal side is drawn at the right. The old tail in black runs through the chosen chord. The two dashed joins and a part of the fast path in the tube form a trial between $f$ and $g_0$. The green connected set stays fixed.}\label{fig:redraw}
\end{figure}


\step{The redraw}
Use the tube on the segment $[x,y]$. Call an edge internal to the tube if both endpoints lie in it. This tube lies strictly in $\mathcal A$. Given the entire old field, independently redraw the indicated edges. With probability at least $e^{-1.2h\phi(h)}$ all the following hold.
\begin{enumerate}
\item There is a fast crossing as in Lemma~\ref{utube}(1) with $\Delta$ for $y-x$.
\item The pair in Lemma~\ref{utube}(2) does not exist with paths in $\mathcal A$, for a fixed large $M$ specified below.
\item The upper join test in the chosen box holds, and the lower test holds for paths avoiding the internal tube edges.
\end{enumerate}
In fact the conditional probability of the upper test given the fast crossing is at least $0.99$ by positive association. The lower test restricted to avoiding paths can use just nontube edge variables and is implied by the full lower test. Its conditional probability given the fast crossing is also at least $0.99$. The probability bound for two disjoint paths applies before conditioning on the fast crossing since all their allowed edges are redrawn. Thus subtracting $e^{-1.7h\phi(h)}$ from $0.98e^{-1.1h\phi(h)}$ suffices. The estimates are uniform at a good choice of $x$, even though $x$ and $y$ were selected using the old field.

The new route via $p$ can use the old tail up to $f$ and from $g_0$ onwards. Join $f$ to the initial part of the fast path by the upper test with the trace in $S$ and the part of that path up to first reaching distance $\lceil h/3\rceil$ from $x$. Similarly join its last part to $g_0$. The two parts are disjoint in path order since $l\gg h$. Use the portion of the fast path between the joins. The two joining costs are bounded by $\mu_B(x-f)+C h$ and $\mu_B(g_0-y)+C h$, including travel along $S$. The old piece from $f$ to $g_0$, split at $x,y$, is bounded below by the three corresponding norms minus $C h$. This proves
\begin{equation}\label{reduceroute}
 D'(p)+V'(p)\leq U-\Delta+C_3 h\,,
\end{equation}
for a fixed $C_3$ including the initial allowance.


\step{All routes attaining a comparable saving}
Fix $C_4>C_3+3 C_2+2$ and consider a new route priced at most $U-\Delta+C_4 h$. This price is strictly less than $U$ at large $h$. It must therefore enter the changed region. Let $a',b'$ be its first and last visits to $S$. Outside this portion the costs are unchanged. In the old field the two visits can be joined at cost at most $\mu_B(b'-a')+C h$ by the upper test between their traces on $S$. Thus by original optimality the new portion costs at most
\begin{equation*}
 \mu_B(b'-a')-\Delta+(C_4+C)h\,.
\end{equation*}
The avoiding lower test now forces a visit to the tube. Denote its first and last tube vertices by $v_1,v_2$. On the parts before $v_1$ and after $v_2$ between the two visits to $S$, apply the avoiding lower test again. Subtracting the two lower bounds and using the triangle inequality shows that the middle piece costs at most
\begin{equation}\label{middlebound}
 \mu_B(v_2-v_1)-\Delta+C_5 h\,.
\end{equation}
This comparison requires no old cost bound for access to the particular vertices $v_1,v_2$.


The middle piece stays in $\mathcal A$. In fact $\mu_B(v_2-v_1)\leq C_6 l$ where $C_6$ uses only \eqref{capsnorm}. Between the last visit to the tube before an exit and the exit itself the avoiding test would give cost at least $c(K_0-2)l-C_0h$. Take $K_0$ large relative to $C_6/c$, then $h$ large relative to all fixed constants. Take $M>C_5$ in the exclusion for two paths. Thus the middle pieces of every pair of routes under consideration must have a common edge. Loop erasure preserves \eqref{middlebound} if needed, since the right side precludes equal endpoints.

All tube visits of each such route occur at accumulated price (starting price plus cost so far) at most $D'(p)+C_7 R$. To see this, $p$ connects to $a'$ in the new field at cost $O(R)$ using the old segment to $f$ and travel on $S$. Moreover $V'(p)\geq V(p)-C l$ by the same restoration as for $U$. Hence $V'(a')\geq V(p)-C R$. The price up to $a'$ is at most $U-V'(a')\leq D(p)+C R$, and the whole portion up to $b'$ adds at most $C l$.

\step{Counting after the change}
In the new field form, for each integer $0\leq m'\leq C_8 l$, the list of sites $q$ with
\begin{equation*}
 D'(q)+V'(q)\leq U'+m'\,,
 \qquad\text{both colors within $T'$-distance $H$ of $q$}\,.
\end{equation*}
Keep sites whose arrival price is within $C_9 R$ of the largest one on the list, with $C_9>C_7+2$. Consider the level
\begin{equation*}
 m'=\lceil U-\Delta+C_3 h-U'\rceil\,.
\end{equation*}
It belongs to the range by \eqref{reduceroute} and $|U'-U|\leq C l$ on taking $C_8$ large enough. The site $p$ belongs to this list. If it were discarded, a later site $q$ on the list would give two strict prefixes of opposite colors to its witnesses, with arrival prices greater than $D'(p)+C_7R$ since $H=o(R)$. Continue each via $q$ to a minimizing terminal, with total price at most
\begin{equation*}
 U'+m'+2H\leq U-\Delta+C_4h\,.
\end{equation*}
All the tube visits must precede the corresponding witnesses by nonnegativity of costs. Thus the two strict prefixes contain the two middle pieces. They are disjoint by strictness, a contradiction.

By Lemma~\ref{ordercontact} with allowance $\max(H,m')$ the kept sites of each list lie within pairwise $T'$-distance $C_{10}R$. Impose a final condition for keeping a site. It has no path of cost at most $C_{10}R$ reaching geometric distance $C_{11}R$, with $C_{11}$ sufficiently large. This holds at $p$ if the old test with budget $2C_{10}R$ held there. Indeed both endpoints up to first reaching this distance are outside the square surrounded by $S$, and the old costs can be restored at a loss $O(l)$. The old test fails locally within $C R$ with probability $C e^{-c R}$ by \eqref{longcheap}. Thus we keep at most $C R^2$ sites per list. By the lag bound of Lemma~\ref{ordercontact} each nonempty list restricts the lag to an interval of length $O(l)$ for that field. Summing over the $O(l)$ levels gives an integrated count of at most $C R^4$ in every field.

Return to the original count on which the old conditions were imposed. A successful redraw places $p$ in this last count with conditional probability at least $e^{-1.2 h\phi(h)}$. For each fixed offset $x-p$ the redraw at that specified box has the original product law before conditioning. Thus we can sum over the $O(R^2)$ possible offsets, ignoring the event of selection after we have bounded the probability by that of keeping $p$ in the new field. This gives an integrated expected contribution of at most $C R^6 e^{1.2h\phi(h)}$.


\step{The excluded events}
Prove $J(h)\leq e^{C_* h\phi(h)}$ for integers $h\geq h_*$ by downward induction, with $C_*>10$ fixed, then $h_*$ sufficiently large. For $h\geq\log^2 k$ use $J(h)\leq C k^{3b+1}$. For the induction step we give details to keep the effect of the local choices explicit.

By Lemma~\ref{uerase} the local failures can be charged using radii $u$ and probability bounds $\epsilon$ as follows, increasing constants in the radii to have $u\geq h$,
\begin{center}
\begin{tabular}{lll}
\toprule
Test&$u$&$\epsilon$\\
\midrule
Colors within cost $H$&$6h$&$C e^{-c h}$\\
Terminal region&$C r$, $r=2^iR,\ i\geq0$&$C e^{-c r}$\\
Other tests at $p$ and existence of a good choice&$C R$&$C e^{-c R/K^6}$\\
\bottomrule
\end{tabular}
\end{center}
Only $O(\log k)$ terminal scales have to be checked. A radius larger than $k^{1/80}$ in that row costs a rapid error by a direct union. The errors in \eqref{ueraseineq} are also rapidly small after this many applications.

At all terms with $i>0$ in \eqref{ueraseineq}, use the induction bound rounded up at $Cv$ to absorb $v^2 J(Cv)$ into $e^{cv/2}$ by taking $h_*$ large. The terms with $i=0$ for the first two rows are bounded by $C e^{-c'u}$ by the same induction and $\phi(u)\to0$, so they sum to a bounded amount. For the third row with $R$ given by the exponential choice, use
\begin{equation*}
 \phi(C R)=o(K^{-6})\,,
\end{equation*}
for every fixed $C>0$. Indeed in the first case of Lemma~\ref{utube} this is at most $h^{-1/130}$ for large $h$, and in the second at most $h^{-P/2}$. Thus $v^2 J(Cv)$ for $v=\lceil4u\rceil$ is absorbed by the failure probability there as well. If the logarithmic cap for $R$ applies then $R/K^6\gg\log k$ uniformly for $h\leq\log^2 k$, so the polynomial count suffices. Hence the excluded events add $O(1)$, and
\begin{equation*}
 C R^3+C R^6 e^{1.2h\phi(h)}+O(1)\leq e^{C_* h\phi(h)}\,,
\end{equation*}
at sufficiently large $h_*$. This proves the induction. Monotonicity and rounding give \eqref{ucountres} for the full range.
\end{proof}


\begin{corollary}\label{ubad}
Write $\phi(h)=(\log h)^{-d_0}$ in either bound of Proposition~\ref{ucount}. Suppose $1\leq h\leq C_1 r$ and the failure at each fixed $p,s$ is local in radius $C_1 r$ with probability at most
\begin{equation*}
 C e^{-c r/(\log r)^a}\,,\qquad 0\leq a<d_0\,,\quad r\geq3\,.
\end{equation*}
Then the integrated expected count of such failures on $\mathcal C_h$ is at most $C'e^{-c' r/(\log r)^a}+O_M(k^{-M})$ for each $M$. In particular over each polynomially bounded dyadic range beginning at $r_0\to\infty$ it tends to zero, allowing $h$ to vary within that range as specified.
\end{corollary}
\begin{proof}
Apply \eqref{ueraseineq} with $u=C_1 r$. In the first term the cost of $v^2 J(Cv)$ in the exponent is $o(r/(\log r)^a)$ by Proposition~\ref{ucount}. In later terms it is $o(v)$. For $C_1 r>k^{1/80}$ count directly as above.
\end{proof}

