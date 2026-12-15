\subsection{A change of costs on a tail}

\begin{proposition}\label{ucount}
In \eqref{intJ} we have
\begin{equation}\label{ucountres}
 J(h)\leq C\exp\big(C h\phi(h)\big)\qquad(h\geq3)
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
At $p$ within $4R$ of this side, require a connected separating set as in Lemma~\ref{uerase} at radius $6R$, meeting the side and costing at most $C R$. For any $q$ within $4R$ of the same side also require
\begin{equation}\label{termcost}
 T(p,q)\geq(A_*-\kappa)|p_1-q_1|\qquad (|p_1-q_1|\geq R)\,.
\end{equation}
These failures are local within radius $C r$ with probability $Ce^{-cr}$ for the respective dyadic scales $r=2^i R$ of horizontal separation, using $r=R$ for the separator. Use the lower test in Lemma~\ref{ujoin} in the plane, which can use additional independent costs outside the rectangle.

Then $V(p)=-dp_1+O(R)$. The lower bound follows by testing the possible terminals in \eqref{termcost} and using nonnegativity on nearer ones. For the upper bound take a minimizing prefix to $p$ up to its first visit to the separating set. Its price is at most $D(p)$. Finish along the set on the terminal side at additional price at most $-dp_1+C R$ and use $D(p)+V(p)\leq U+h$. Thus two remaining contacts in this region have arrival difference at most $|d||p_1-q_1|+C R$. By Lemma~\ref{uorder} and \eqref{termcost} their separation is $O(R)$. That lemma bounds the length of the lag interval by $6H$, so the integrated number of these contacts is at most $C R^3$.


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


Except for a local event about $p$ within radius $C R$ of probability at most $C\exp(-cR/K^6)$, such a choice is possible on every tail. Indeed mark a tile of side $l$ when any potential choice $x$ in it fails. Its probability is at most $C e^{-c' h/K^4}$ including the union over sites. If there is no choice, the portion crossing from radius $R$ to $2R$ gives a chain of at least $cR/l$ distinct marked tiles adjacent in maximum norm. We can restrict the chain to tiles meeting that annulus and select a fixed fraction for independent tests by packing. Sum over at most $C R^2 8^q$ chains of length $q$. The resulting exponent is of order at least $R/K^5$, which gives the stated bound.


