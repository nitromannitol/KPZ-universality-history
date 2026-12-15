
\section{Cost estimates for useful laws}\label{sec:compcost}

We now let the edge cost $\tau$ have an arbitrary law on $[0,\infty)$. Write $a$ for its essential infimum. Following \citet{vBK}, the law is \textbf{useful} if
\begin{equation*}
 \PP(\tau=a)<\begin{cases}
  1/2&\text{if }a=0\,,\\
  \vec p_c&\text{if }a>0\,,
 \end{cases}
\end{equation*}
where $\vec p_c$ is the critical probability of oriented bond percolation on the square lattice. Assume this throughout the remaining first-passage arguments. We use caps $\tau\wedge B$ for $B\geq B_0$ large, and $B=\infty$ denotes the full law. Write $T_B$ for plane distance and $\mu_B$ for its time constant. At infinite cap take the time constant in probability, defined on integer vectors by
\begin{equation*}
 \frac{1}{n}T_\infty(0,nx)\pto\mu_\infty(x)\,.
\end{equation*}
These functions extend by homogeneity to continuous norms with the lattice symmetries \citep[Theorems 1, 2 and 4]{CT}. In that notation $\theta=1$ because every edge is finite. For $\E U_4<\infty$ with $U_4$ from Section~\ref{sec:tails}, this agrees with the usual mean definition \citep[Section 1.2]{CT}.

The following estimates and the comparisons between paths will use no integrability hypothesis on $\tau$. We adapt Sections F12 and F13 of \citet{U}. For the references to estimates in \citet{Fi}, we put M before the number of a section, result or equation, as in Part F of \citet{U}. We use M numbers for the corresponding formulas with the costs and conventions specified here. Results that we transfer from those proofs will be distinguished from ones to which we apply the original statements.

\subsection{Changing the cap}

Use maximum norm $|x|$ for boxes and distances between sites, writing $|x|_1$ for the sum of the absolute coordinates. Constants may depend on the original law. A finite cap $B\geq B_0$ is \textbf{admissible at $n$} if $B\leq C_0\log^{P_0}(2+n)$, for fixed positive $C_0,P_0$. Estimates for admissible caps hold for each such choice with constants allowed to depend on it, uniformly in $B,n$ for all sufficiently large $n$. We also allow dependence on fixed box sizes and powers of polynomial ranges, moment orders, probability orders and compact label intervals. A rapid error at $n$ is as in Section~\ref{sec:undirected} with $n$ in place of $N$.

\begin{lemma}\label{capsall}
There are positive $c,C,\epsilon$ independent of $B$ such that
\begin{align}
 \PP\{\text{some simple path of length $n$ from $0$ costs less than $cn$}\}
       &\leq C e^{-cn}\,,\label{longcheap}\\
 (a+\epsilon)|x|_1\leq\mu_B(x)&\leq C |x|_1
     \qquad (x\in\R^2)\,,\label{capsnorm}\\
 0\leq\mu_\infty(x)-\mu_B(x)&\leq C e^{-cB}|x|_1
      \qquad (x\in\R^2)\,.\label{capsdiff}
\end{align}
For a single pair at distance $n$, uniformly in its direction and in $B\in[B_0,\infty]$,
\begin{equation}\label{probmean}
 \PP\{|T_B(0,x)-\mu_B(x)|>n^{3/5}\}\longrightarrow 0\,.
\end{equation}
For $0<u<c$, $r\geq1$, $u^6r\geq C$ and $|x|\leq r$,
\begin{equation}\label{lowuniform}
 \PP\{T_B(0,x)<\mu_B(x)-ur\}\leq C e^{-c u^3 r}\,.
\end{equation}
\end{lemma}

\begin{proof}
\step{Lower costs}
For the fixed cap $B_0>a+1$, \citet[Lemma 5.5]{vBK} bound the probability of a plane cost below $(a+\epsilon)|x|_1$ by $C e^{-c|x|_1}$. Use monotonicity in the cap and the time constant limit. This gives the first bound in \eqref{capsnorm}. Use also the tile consequence of this estimate in \citet[proof of the first theorem of Section F12, paragraph on shortcuts]{U}. The test of a tile uses only this fixed cap. Thus \eqref{longcheap} holds even for $B=\infty$, and the good tiles and their shortcuts in that proof are available simultaneously at every higher cap. For clarity, in a tiling of fixed large side $l$, except with probability $Ce^{-cn}$ every simple path as in \eqref{longcheap} hits at least $c n$ distinct tiles whose concentric triples have the following property. Within the triple every passage over displacement of $1$-norm at least $l/2$ costs at least $a+\epsilon$ times this norm. The count follows there by a union over tile animals and independence in each of sixteen classes. In particular finite-distance optima are attained, by summing \eqref{longcheap} and comparing with one finite trial.

\step{Bounded cost estimates}
For $B<\infty$, $|x|\leq r$, $r\geq1$, let $m_B(x)=\E T_B(0,x)$. We use the following bounded part of the argument of \citet[Section F1, proof of the norm approximation]{U},
\begin{align}
 0\leq m_B(x)-\mu_B(x)
     &\leq C B^2\sqrt r\log(2+Br)\,,\label{absbias}\\
 \PP\{|T_B(0,x)-m_B(x)|>s\}
     &\leq C\exp\big(-c\min(s^2/(B^3 r),s/B)\big)
        \qquad(s>0)\,.\label{abstail}
\end{align}
Only \eqref{longcheap} and the upper bound $B\geq1$ on costs are used here. Indeed the path length restriction at $CBr$ costs $C e^{-cBr}$ in probability and $C Br e^{-cBr}$ in the mean by the coordinate trial. The entropy estimate for the restricted value applies with a selected simple minimizer, and $|T_B-m_B|\leq 2Br$ allows the displayed extension of the tail. The argument comparing $m_B(2x)$ with $2m_B(x)$ by two cuts in a minimizing path uses this estimate for all pairs in a box of radius $C B |x|$, with no uniqueness of the path or density needed. These are exactly the hypotheses needed in the cited proof. In particular at admissible caps, on each polynomial box, with rapid error simultaneously over pairs with $|x-y|\leq r$, for $1\leq r\leq n^{C_1}$,
\begin{equation}\label{adequate}
 |T_B(x,y)-\mu_B(y-x)|\leq C\sqrt r\log^{C_2}(2+n)\,,
\end{equation}
for some fixed $C_2$, by a union over integral radii and pairs.

\step{A quantitative norm comparison}
First compare $B$ to $2B$. Put $n=\lceil e^{c_1B}\rceil$ for a sufficiently small fixed $c_1$. For $|x|=n$, a minimizing path at $B$ stays in the square of radius $C B n$ about zero by \eqref{longcheap} except with probability $C e^{-cBn}$. Use the two connected sets of the proof of Lemma~\ref{arm} with $M=B$, simultaneously throughout this square. Their construction from short crossings uses only the full independent costs. Its failure probability at one center is at most $Ce^{-cB}$. Choosing $c_1$ sufficiently small, the probability of a failure anywhere is still at most $Ce^{-c'B}$. In the comparison the endpoint connections involving the two caps can be made by straight walks at cost $C B^2$ instead of using the variables $J_z^-$. Thus on success
\begin{equation*}
 0\leq T_{2B}(0,x)-T_B(0,x)\leq C B^2\,.
\end{equation*}
On failure use the bound $4Bn$. Divide expectations by $n$ and use \eqref{absbias} at $B$. Rounding on the unit square changes the two norms by at most $C B/n$ by coordinate trials. We obtain
\begin{equation*}
 0\leq\mu_{2B}(y)-\mu_B(y)\leq C e^{-cB}|y|_1
 \quad (y\in\R^2)\,.
\end{equation*}
Monotonicity and summation on doublings give a limit norm with the asserted rate and upper bound.

To identify this norm, at separation $n$ use $D=\log^2(2+n)$. For every cap at least $D$, including infinity, the discrepancy relative to $D$ is $o_{\PP}(n^{1/3})$ uniformly for a single pair. Indeed by monotonicity it suffices to compare with infinity. Use the same two connected sets and \eqref{longcheap} for localization of the lower optimizer. Then use the fixed endpoint assertion of Lemma~\ref{arm}, whose proof for $J_z^-,J_{z'}^+$ uses no assumption on modified potentials. This supplies the estimate without using a moment of the discrepancy. By \eqref{adequate} at $D$ the limit norm must agree with $\mu_\infty$ on integer directions, thus everywhere. This proves \eqref{capsnorm} and \eqref{capsdiff}. For all caps \eqref{probmean} now follows by using \eqref{adequate} at $\min(B,D)$ and the just proved comparison.

Finally, take a cap of $\min(B,C_3\log(2/u))$ with $C_3$ large. The change in the norm on the indicated box is at most $ur/2$ by \eqref{capsdiff}. Monotonicity of distances, the lower bound in \eqref{absbias} and \eqref{abstail} at this cap give \eqref{lowuniform}, since the cube of the cap is at most $C/u$.
\end{proof}


\begin{corollary}\label{raised}
There are $\theta,\epsilon>0$ such that, after increasing $B_0$, the norm $\mu_B^+$ for the raised costs
\begin{equation*}
 \tau_B^+=(\tau\wedge B)+\ind_{\{\tau>a+\theta\}}\,,
\end{equation*}
satisfies $\mu_B^+(x)\geq\mu_B(x)+\epsilon |x|$. The lower bound \eqref{lowuniform} applies also to the raised costs relative to their own norm.
\end{corollary}
\begin{proof}
Take $\theta$ small enough that $\PP(\tau>a+\theta)>0$. The raised law at infinite cap is useful. Apply \citet[Definition 1.2 and Theorem 1.5]{Jac} to it, with the unit square, opposite corner vertices and the event that all four edges exceed $a+\theta+1$. This is a valid pattern, since the costs are finite, the endpoints have distinct external normals and the event has positive probability. Thus outside probability $Ce^{-cn}$ every simple raised geodesic to distance $n$ at a prescribed point uses at least $c n$ raised edges. Indeed each pattern occurrence uses at least one such edge and each edge belongs to at most two squares. Testing the same geodesic in the original law and taking the limits in probability gives a uniform norm gap, first on integer vectors and then on all vectors. For $B>a+\theta$ the displayed costs are the raised law capped at $B+1$. Lemma~\ref{capsall} thus gives both assertions.
\end{proof}

\subsection{Joining paths at a prescribed accuracy}

For the estimate near a point selected on a path we need a comparison uniform in the cap even at distances much smaller than the cap. Costs from a specified vertex can have arbitrarily slow tail decay. We will join two sets each of which already reaches a certain distance from that vertex. By a \textbf{trace} to distance $s$ from $z$ we mean a connected vertex set containing $z$ and reaching maximum norm distance at least $s$ from it. We may use just the part of a path up to first reaching this distance.

\begin{lemma}\label{ujoin}
Let $r\geq1$, $0<u<c$ and $u^6r\geq C$, and let $\Lambda$ be an axis-parallel lattice rectangle with both side lengths at least $r$, allowing half-planes and the plane. Use costs at cap $B\in[B_0,\infty]$. Fix a box of radius $r$. There are $C_1,C_2,C_3$ such that, except with probability
\begin{equation}\label{joinerr}
 C r^{C} e^{-c u^5r}\,,
\end{equation}
the following hold for every $z,w$ in the box in $\Lambda$.
\begin{enumerate}
\item Every path from $z$ to $w$ costs at least $\mu_B(w-z)-ur$.
\item Every two traces in $\Lambda$ to distance $C_1ur$ from $z,w$ respectively can be joined, at some vertices of the traces, at cost at most $\mu_B(w-z)+C_2ur$ inside $\Lambda$ and the concentric box of radius $C_3r$.
\end{enumerate}
The upper test is decreasing in the costs. Both requirements can be imposed by tests within the box of radius $C_3r$, and the lower one applies also to paths avoiding a prescribed set of edges by a test not using their costs. The same estimates hold with each fixed multiple of $r$ in the box radius or a fixed positive multiple of $r$ as minimum side length, with changed constants.
\end{lemma}
\begin{proof}
The first assertion follows from \eqref{lowuniform} after changing the parameters by fixed factors. To localize it, use the test inside the larger box and exclude simple initial segments of length $\lfloor (C_3-2)r\rfloor$ costing less than $c$ times that length, by \eqref{longcheap}. Take $C_3$ large using \eqref{capsnorm}. It suffices to test simple paths by loop erasure. For avoiding paths restrict both tests to the permitted edges.

\step{A path near a chord}
We claim first that for specified sites $x,y$ with $|y-x|\leq C_4r$ there is a path within distance $C_5 u r$ of their line segment, starting and ending within this distance of $x,y$ respectively, at cost at most $\mu_B(y-x)+C_5 u r$, with error as in \eqref{joinerr}. We work in the plane. Here $C_5$ can depend on $C_4$. We may suppose $|y-x|\geq u r$, the shorter case requiring just one site. By symmetry write $y-x=d(1,v)$, $|v|\leq1$. Put
\begin{equation*}
 m=\lceil u^{-4}\rceil\,,\qquad n=\lfloor d/m\rfloor\,,\qquad H=ur/m\,.
\end{equation*}
We have $H\geq c u^5r$ and $H-1\leq n\leq C_4 H/u$. Take the map from the coarse square lattice to sites
\begin{equation*}
 q(i,j)=x+(mi,\lfloor miv\rfloor+mj)\,.
\end{equation*}
At each image point choose by a fixed rule one of the connected sets of the proof of Lemma~\ref{arm}, using crossings at the fixed cost threshold there and radii $\lfloor u m\rfloor$ and $2\lfloor u m\rfloor$ for the inner and outer boundary. Thus its total cost is at most $C u m$.

Call a coarse site good if this set and those at its four neighbors exist, and if for each neighbor there is a path connecting the two sets within distance $C_6 m$ of the image site at cost at most the norm of the displacement of the sites plus $C u m$. Use the actual capped costs and take the constants in this definition fixed and large. For each $D>0$, by making $c$ small enough the failure probability is at most $u^D$. Indeed for two neighboring sites try a minimizing path between the image points at cap $\min(B,\log^2(2+m))$. Its cost is at most the desired bound by \eqref{adequate}, with rapid error at $m$, since $u m\geq c' m^{3/4}$. Its confinement follows from \eqref{longcheap} and \eqref{capsnorm}. If a smaller cap was used, retain the piece between the last visit to the first set and the next first visit to the second set. Its edges have unchanged costs by the smaller separating sets of radius $c'\log^2(2+m)$ throughout the confinement box, with $c'$ small as in Lemma~\ref{arm}. All these tests cost only rapid error at $m$. Goodness is decided within a fixed multiple of $m$, so sufficiently separated coarse sites have independent tests, at a fixed separation uniform in $u,v$.


\step{Detours on the coarse grid}
Join bad sites at maximum norm distance one into components. For this construction call every site outside $[-4n,4n]^2$ good, ignoring its test. With probability at least $1-Ce^{-c H}$ the sum of sizes of components touching the row segment $[-n,2n]\times\{0\}$ is at most $H/100$. In fact for total size $l$ choose $i\leq l$ distinct initial sites on the row in increasing order, then a composition of $l$ into $i$ positive sizes. A connected set of size $j$ containing a fixed site can be recorded by a doubled tree walk with at most $8^{2j}$ choices. Thus for $l\geq H/100$ the number of lists is at most
\begin{equation*}
 C^l\sum_{i\leq l}\binom{3n+1}{i}\leq (C'/u)^l\,.
\end{equation*}
The last bound follows by multiplying the binomial summands by $u^i$ and using $n u\leq C_4 H$. For each possible disjoint list we can choose at least $c'l$ mutually independent sites by packing. Take $D$ large enough and sum $(C' u^{c'D-1})^l$.

For each such component its exterior vertex boundary in maximum norm consists of good sites and is connected in the ordinary nearest-neighbor graph \citep[Lemma 23]{Ahl}. Here exterior means reachable from infinity by a nearest-neighbor path avoiding the component. The boundary has at most eight times as many sites as the component. Walk rightwards along row zero with detours via these boundaries as in Figure~\ref{fig:detour}. More precisely start at a position between $-n/2$ and $-n/4$ outside the horizontal projections of all components in the count. Such a position exists by the size bound. It is exterior to each component in the count by the vertical line at this position. At the next proposed bad step, continue from the current vertex to the row site just after the last intersection of this component with the row, along its exterior vertex boundary. The current vertex is exterior by the walk so far, and the return vertex is exterior by the ray to the right. Stop on reaching or passing $\lfloor5n/4\rfloor$ in a row step or a return. Only components in the count are encountered, each requiring at most one detour, and the artificial convention outside the box is never used on the walk.

Keep the portion from the start of the row step or detour first reaching or passing index zero up to the end of the step or detour reaching or passing $n$. There are $O(H)$ steps in detours and at most $n+C H$ ordinary right steps. Every used site lies within $C H$ of the segment in the coarse grid, with endpoints within $C H$ of its ends. For each ordinary step the norm of its image displacement differs by at most $C$ from $m\mu_B(1,v)$. For the other steps it is at most $C m$. Using the joins of good sites, including movement within each intervening set, the expenditure is at most
\begin{equation*}
 n m\mu_B(1,v)+C(n+H m+n u m)\leq \mu_B(y-x)+C' u r\,.
\end{equation*}
All points are within $C' H m$ of the segment, with the required endpoint accuracy. This proves the claim.

\begin{figure}[tbp]
\centering
\begin{tikzpicture}[x=.48cm,y=.48cm]
 \draw[step=1,gray!35,thin] (-2,-3) grid (18,3);
 \draw[black!50,thick] (-2,0)--(18,0);
 \foreach \a/\b in {0/0,1/1,1/0,1/-1,6/0,7/0,8/0,8/-1,9/1,9/0,14/1,14/0,15/0}{
   \fill[orange!80!red] (\a-.32,\b-.32) rectangle (\a+.32,\b+.32);}
 \draw[blue!70!black,ultra thick] (-2,0)--(-1,0)--(-1,-1)--(0,-1)--(0,-2)--(2,-2)--(2,0)--(5,0)--(5,1)--(8,1)--(8,2)--(10,2)--(10,0)--(13,0)--(13,-1)--(16,-1)--(16,0)--(18,0);
 \foreach \a/\b in {-1/0,2/0,5/0,10/0,13/0,16/0} \fill[blue!70!black] (\a,\b) circle (3pt);
 \node[below] at (0,-3) {$0$};
 \node[below] at (15,-3) {$n$};
\end{tikzpicture}
\caption{The horizontal row follows the chord in coarse coordinates. Orange squares are bad sites and the blue walk avoids their components. The first and last detours allow the endpoints to move by the total size of the components.}\label{fig:detour}
\end{figure}

\step{Attachment to both traces}
Move the two prescribed sites into the rectangle by at most $2 C_5ur+2$ in each coordinate, so that both lie at distance greater than $C_5ur$ from each finite face. We can use $C_4=4$ and decrease the allowed $u$ after choosing $C_5$. The path near the new chord now lies in the rectangle. Its endpoints lie within $C_7 u r$ of the original sites, and the chord norm changes by at most $C_7ur$. Use connected sets separating radii $D u r$ and $2D u r$ about the original sites for a fixed $D>2C_7+2$, rounding radii down. In a rectangle one clips the vertical or horizontal bands to the available rows or columns, respectively, and omits a band whose outer side is cut off in its transverse direction. At least one band of each orientation remains, each length is at least the radius, and retained bands of opposite orientations meet as before.

If $|z-w|\geq 6D u r$, these two sets meet the path and the corresponding traces. Use their total cost at most $C u r$ for the attachments. For $|z-w|<6D u r$ use a single such set about $z$ with inner radius $\lfloor 10D u r\rfloor$ and both traces reaching outside it. Choose $C_1>30D$ and decrease the upper bound on $u$ to ensure all the required bands fit. This proves the estimates at a fixed pair. The upper requirement can itself be used as the decreasing test by limiting paths in each trace to first exits and retaining only joins in the indicated enlargement. A polynomial union over pairs gives \eqref{joinerr}. Fixed changes of box sizes are absorbed by rescaling $r,u$ by fixed factors, retaining $u r$ in the lower test and changing the other constants.
\end{proof}

