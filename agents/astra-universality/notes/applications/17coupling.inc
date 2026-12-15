
\section{Moving one starting station}\label{sec:translate}

\begin{proposition}\label{uvariance}
Uniformly in caps admissible at $k$ and labels at fixed positive margin, for all sufficiently large $k$,
\begin{equation}\label{prevariance}
 k\exp(-C S(k))\leq \E |Z^{B,d}(k)|^2\leq C k\,,
 \qquad S(k)=\left\lceil\frac{\log k}{(\log\log k)^2}\right\rceil\,.
\end{equation}
If \eqref{straighttest} holds for the family and the norm gradients are uniformly $1/2$-H\"older on the unit circle, the lower bound improves to $c k$.
\end{proposition}

\subsection{A coupling and a formula for the variance}

Keep the set-up of Section~\ref{sec:contacts}, using $L=\lceil k^b\rceil$ with $b$ fixed sufficiently large. In the horizontally infinite closed strip let $Q_i=-\hat h_i^{d,L}$ be the minimum from $(i,0)$ with just the terminal charge, and put
\begin{equation*}
 X_j=Q_0-Q_j-dj\,.
\end{equation*}
Then $\E X_j=0$ by horizontal translation, and $|X_j|\leq C B j$ for $j\geq1$ by the horizontal path. By \eqref{uapprox} and \eqref{utrim}, for each fixed $q\geq2$ and sufficiently large $b$,
\begin{equation}\label{xapprox}
 \left\|\max_{1\leq j\leq 2k}|X_j-Z^{B,d}(j)|\right\|_q
       \leq C_q B\log(2+k)\,.
\end{equation}
In this section take $q$ large enough that $q(1-\beta_0)>100$. Then for $k^{1/4}\leq j\leq k$ and $0\leq m\leq j$,
\begin{equation*}
 \PP\{|X_{j+m}|\geq\kappa j/2\}\leq C k^{-20}\,,
\end{equation*}
by \eqref{ubeta} at $2j$, with the enlarged admissibility constants there. The joint minimum in the infinite strip is $Q_0-(X_j-s)_+$. Integrate this formula at separations $j,j+m$ over $[-\kappa j,\kappa j]$ and subtract. The positive-part integral for a value $X$ inside the interval is $(X+\kappa j)^2/2$. The tail bound and deterministic bounds on $X$ allow use of this expression in expectation up to $O(k^{-10})$ for both separations. By localization of individual minima as in Lemma~\ref{loccontact}, we may use the finite rectangle minima on the left in the following identity,
\begin{equation}\label{varlag}
 \int_{-\kappa j}^{\kappa j}\E[U_j(s)-U_{j+m}(s)]\dd s
     =\tfrac12\big(\E X_{j+m}^2-\E X_j^2\big)+O(k^{-10})\,.
\end{equation}
The error of this localization is rapid even in mean by Proposition~\ref{urow} and its proof.


\step{Sending edges to a new array}
Consider an old separation $j$ and an integer shift $m$ of either sign with $1\leq |m|\leq C\log k$, changing the separation to $j+m$. All applications have $j,j+m\in[k^{1/4},k]$. On the old rectangle settle the sites in order of least tentative price, starting with only the two root offers, as in the exploration in M6.1 and Section F12 of \citet{U}. Choose a fixed tie rule and determine the winning root for the site from the offer used to settle it. Upon settling read all still unread incident edge costs in a fixed order, offering the settled price plus the edge cost at the other endpoint. The settled price is $D$, by nonnegativity of step costs, also when some starting prices are negative. At almost every lag the winning root gives the strict color.

Just before reading an edge $e$, choose its destination to be $e$ if the settled endpoint is red and $e+m e_1$ if it is blue, writing $e_1=(1,0)$. At the first use of an available destination assign the cost read there, meaning that the old cost on $e$ is put at this destination in the new array. Ignore destinations outside the rectangle. Call an edge whose destination was already taken a collision. After the exploration assign independent fresh costs at all unused destinations, from an independent reserve indexed by the new edges.

This constructs an array with the original product law at each fixed lag. In fact, the choice of old address and of destination is made before the read, so each assignment puts an independent new sample at an address selected from previous information. Equivalently, start with an independent product table at the new addresses. At a first use read that table for the old cost, and at repeated or unavailable destinations draw independent old costs. Induction gives the product law on the old array and the conditional fresh-cost rule at the unused new addresses.


\step{Translating a route}
For a route entirely of one strict color with price at most $U+1$, move the whole route by $m e_1$ for blue and leave it fixed for red. All sites are available on the localization event, and the change in starting price cancels that in terminal charge. If the old prices of the traversed edges are provisionally kept, we obtain exactly the old route price. The new costs equal the provisional ones except possibly at collisions. At each collision on such a route, the traversal start $p$ in the old array is in $\mathcal C_{|m|+2}$. Indeed the other use must have the opposite color, and a settled site of that color lies within one step of $p+m e_1$ if the route is blue, or of $p-m e_1$ if red. This also proves the assertion for each retained edge if part of a route is replaced and the new part is priced at actual costs.

\begin{lemma}\label{ucollision}
A collision on a translated route as above can be charged for a repair at a cost with the following properties.
\begin{enumerate}
\item For $|m|=1$ the integrated expected sum of charges is bounded by a constant, for each such route of bounded edge multiplicity, even if selected using both arrays.
\item For fixed positive $m$ suppose all collisions are confined to contacts at which a local test at some dyadic scale $r\geq c m$ fails, outside an exceptional event of integrated probability $O(k^{-M})$ for sufficiently large $M$. Suppose the tests at a site obey Corollary~\ref{ubad} with fixed constants and a polynomially bounded range, and the first scale is comparable to $m$. Then the integrated expected charge is $o_m(1)$ in the limit superior as $k\to\infty$, uniformly in the other parameters.
\end{enumerate}
In both cases one may repair just the retained edges of such a route if other edges are at their actual new costs. The repaired price is at most the provisionally computed price plus the charges. We allow errors of integrated expectation $o_k(1)$, taking the old and new joint minima on the exceptional events.
\end{lemma}

\begin{proof}
\step{A connected set safe under all assignments}
Mark a new address usable if its reserve and both possible old costs at this address and at displacement $-m e_1$ are at most a large fixed constant $A$, ignoring absent choices. Every usable address has actual cost $\leq A$. Dependence of these indicators has bounded degree independently of $m$, since only an address and its two translates can use its old variables. For a lattice rectangle with both sides in $[r/2,10r]$, failure of a usable crossing in a given direction has probability at most $C e^{-cr}$. Indeed by rectangle duality \citep[Lemma 3]{BoR} there is then a simple dual crossing of length at least $c r$ on unusable edges. For length $t$ there are at most $C r 4^t$ such trial paths, and a fixed fraction of their indicators can be chosen independent. The marginal failure probability is at most $3\PP(\tau>A)$. Choose $A$ sufficiently large and sum.

For each collision at $p$ test for a connected separating set of usable edges around the new traversal start at radii
\begin{equation*}
 r=2^i r_0\,,\qquad r_0=8(|m|+2)\,,\qquad i\geq0\,,\quad r\leq k^{1/40}\,.
\end{equation*}
Use the bands from Lemma~\ref{uerase}, including the clipping at the terminal side. Test at both candidate centers $p,p+m e_1$ to make the failure a local event at $p$ independently of the color. On the localization and root separation event both centers are far enough from the other three sides. Restrict the tests to those deterministic $p$ satisfying that separation. Failure at each radius has probability $\leq C e^{-cr}$, using variables in a square of radius $C r$ about $p$. The connected set has total cost $O(r^2)$, by the number of edges of the square. We do not need a linear cost estimate here.


\step{Payment}
Take the first successful radius and charge $C r^2$. The last test alone makes the probability of a failure somewhere on the polynomial list a rapid error. Keep provisional costs on the colliding occurrences still to be repaired and actual costs everywhere else. Pick one remaining occurrence. The current walk starts outside its square since the top is far by Lemma~\ref{loccontact}. There is a visit to the separating set before this occurrence. Replace between visits surrounding the occurrence by a path on the set at its actual costs. If there is no later visit, end instead at a terminal vertex of the set. This is possible since then the current terminal is within $2r$ of the center. The increase of terminal charge is $O(r)$. All removed costs are nonnegative, so the price increase is bounded by the stated charge. Each operation reduces the number of remaining occurrences and creates none, even if part of an earlier repair disappears.

\step{Expectation}
For the unit shift the first-radius charge is covered by Proposition~\ref{ucount} at allowance three and the multiplicity bound. For every shift the expected payments at later radii use failure at the preceding radius. By Corollary~\ref{ubad} with $a=0$ their sum after integration is at most
\begin{equation*}
 C\sum_{i\geq1}(2^i r_0)^2 e^{-c 2^i r_0}\,,
\end{equation*}
up to rapid error. This is uniformly bounded and tends to zero as $m\to\infty$. Under the hypothesis in part 2, the first-radius charge is at most $C r_0^2$ per collision. By Corollary~\ref{ubad} its integrated expectation is bounded by a constant times
\begin{equation*}
 m^2\sum_{r\geq c m}\exp(-c' r/(\log r)^a)\,,
\end{equation*}
up to $o_k(1)$, which suffices. On the exceptional events the absolute values of the two minima are at most $C B L^2$ by the linear charge and vertical trials. Take $M>2b+3$ in part 2. All the expectation bounds count every possible contact. They do not condition the reserves on a particular repair or choice of route.
\end{proof}


\step{The upper variance estimate}
In \eqref{varlag} with $m=1$, start the coupling at the larger separation $j+1$ and translate with shift $-1$. Use a simple winner at $j+1$. It is entirely of its root's color for almost every lag, since otherwise the opposite root would give a route of smaller price through an oppositely colored site. Lemma~\ref{ucollision} gives
\begin{equation*}
 \int_{-\kappa j}^{\kappa j}\E[U_j(s)-U_{j+1}(s)]\dd s\leq C\,.
\end{equation*}
The integration range is contained in that allowed at $j+1$. The initial $\E X_{\lceil k^{1/4}\rceil}^2$ is at most $C B^2 k^{1/2}=o(k)$. Sum \eqref{varlag} up to $k$ and use \eqref{xapprox} for the upper bound in \eqref{prevariance}.

