
\section{Lower bounds for all endpoints}\label{sec:mesh}
In this section we estimate the score $\bar K$ that omits four layers at each end. A tube restriction will always allow a deterministic multiple of the indicated width. The point of using several paths through each piece of the mesh is to make the error in \eqref{tube} summable even at very short durations.

\begin{lemma}\label{parallel}
Fix $D<\infty$ and a positive integer $k$. There are fixed nonnegative integers $u_1<\ldots<u_k$ and $l_0$ with the following property. For every pair of duration $l\geq l_0$ and $|\Delta|\leq D a_l^2$, translate both ends by $u_i$ stations, for $1\leq i\leq k$. There are deterministic disjoint sets of sites in which to make these $k$ connections, all within $C_{D,k}a_l^2$ of the original chord. For each $i$ the arrival score $K_i$ for the corresponding restriction satisfies
\begin{equation}\label{parallelprob}
 \PP(K_i<-z a_l)\leq C e^{-c z}+C l^{-\nu/4}/z\qquad(z\geq1)
\end{equation}
with constants depending also on $D,k$. These scores are independent.
\end{lemma}
\begin{proof}
Take a large fixed integer $d_0$, and use $d=d_0,2d_0,4d_0,\ldots$ up to the largest $d_*\leq l/4$, assuming $l\geq8d_0$. On each of the rows at distance $d$ from either end place the $i$th point at the chord plus $i\lceil a_d^2\rceil$ stations, rounded down. At the two endpoints use $u_i=i\lceil a_{d_0}^2\rceil$. Join consecutive points by straight segments. For a segment between distances $d$ and $2d$ use parameter $d$, for the two end segments use $d_0$, and for the middle use $d_*$. Each duration is between $d$ and $6d$. By \eqref{scale} each moving displacement has magnitude at most $C_{D,k} a_d^2$, since $(d/l)a_l^2\leq C a_d^2$. At every common time on the segments the separation between successive curves is at least $a_d^2$.

Split each segment into $n$ nearly equal pieces and round their endpoints down on the segment. For suitably large fixed $n$ then large $d_0$, each such piece of length $h$ has displacement at most $a_h^2$ in absolute moving coordinates, by \eqref{rel} applied to the finitely many comparison ratios $1/(2n)$ and $7/n$. In fact the displacement bound is $C_{D,k}a_d^2/n+O(1)$ and $a_h^2\geq c n^{-2/3}a_d^2$. Also $a_h^2\leq C n^{-2/3}a_d^2$. The tube in Proposition~\ref{pairs} at each such piece, using its constant for $C_2=1$, fits within $a_d^2/8$ of its segment by taking $n$ large. The same choice gives disjoint tubes on the junction rows, since at a common endpoint the separation is at least $a_d^2$ for each adjacent parameter $d$. Use the unions of the tubes for the separate restrictions.

For each piece at parameter $d$ require the bound in \eqref{tube} with multiplier $z(l/d)^{1/10}$. The sum of the costs is at most $C_{D,k}z a_l$ by the upper ratio in \eqref{scale}. Summing the exceptional probabilities gives \eqref{parallelprob} after changing constants. Indeed $a_h^{-\nu}\leq C_n d^{-\nu/4}$ and $1/10>\nu/4$. Disjointness gives independence.
\end{proof}

\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=.85cm,y=.54cm]
\draw[densely dashed] (0,0)--(12,0);
\foreach \i in {0,1,2}{
 \draw[blue!9!white,line width=5pt] (0,\i*.55)--(1,\i*.55)--(2,\i)--(4,1.6*\i)--(8,1.6*\i)--(10,\i)--(11,\i*.55)--(12,\i*.55);
 \draw[blue!60!black] (0,\i*.55)--(1,\i*.55)--(2,\i)--(4,1.6*\i)--(8,1.6*\i)--(10,\i)--(11,\i*.55)--(12,\i*.55);
 \foreach \x/\y in {0/.55,1/.55,2/1,4/1.6,8/1.6,10/1,11/.55,12/.55} \fill (\x,\i*\y) circle(1.6pt);
}
\foreach \x/\lab in {0/0,1/{d_0},2/{2d_0},4/{4d_0},12/l} \node[below] at (\x,-.15) {$\lab$};
\end{tikzpicture}
\caption{Disjoint connections in coordinates relative to the chord. The separation grows with the width at the distance to the nearer end. Each segment is subdivided before applying the tube estimate.}
\end{figure}


\begin{proposition}\label{mesh}
Fix $D\geq1$. In a window of $D T$ times and $D a_T^2$ consecutive moving spatial units, let $E_T(z)$ be the event that some pair with duration in $[T/D,DT]$ has $\bar K$ below $-z a_T$. One may restrict to paths in the window enlarged on each spatial side by $C_D a_T^2$. Then
\begin{equation}\label{lowerall}
 \limsup_{T\to\infty}\PP(E_T(z))\leq C_D e^{-c_D z}\qquad(z\geq1)\,.
\end{equation}
The estimate is uniform over translates of the window.
\end{proposition}
\begin{proof}
We use the following consequence of \eqref{implied} with $\sigma$ fixed as in Section~\ref{sec:strip},
\begin{equation}\label{badpairs}
 T a_T^2 S(a_T l^{-1/10})^5\leq C a_T^{4-4\sigma} l^{\sigma/2}\qquad(l\geq1)\,.
\end{equation}
Indeed $T\leq C a_T^{3+\sigma-1}$ by the strengthened version of \eqref{scale}.

\step{Intervals and grids}
Choose a large fixed minimal length $H$ as specified below. For an arbitrary pair in the test, take the first multiple of $H$ at least $3H$ after the start, and the last multiple at least $3H$ before the end. Between them partition into maximal aligned dyadic intervals of sizes $l=2^j H$, $j\geq0$, with length at most the distance to either end of the interval being partitioned, always admitting size $H$. They cover it since the $H$ intervals do, and distinct maximal intervals are disjoint except at their endpoints. At most a constant number of intervals of each size occur. Indeed a parent of twice the size fails, so the interval is within $4l$ of one end. Adjacent lengths differ by at most two in ratio. If the larger were at least four times the smaller, the parent of the smaller would have distance at least twice the smaller length from both ends by the condition on the larger. The two outer intervals have size $H$.

At each joining time round the moving coordinate of the full chord to a grid of spacing $\lceil a_l^2\rceil$ for the smaller adjacent size $l$, then round to a lattice station. Use size $H$ at the outside joins. Thus for an interval of size $l$ the grids at the two ends are among those for $l,l/2$, omitting $l/2$ at the least size. The moving displacement between rounded stations is at most $C_D a_l^2$ by \eqref{scale}. The number of possible intervals and pairs of grid points of size $l$ is at most
\begin{equation}\label{gridcount}
 C_D(1+T/l)(1+a_T^2/a_l^2)\leq C_D(1+T/l)^{9/5}\,.
\end{equation}
Indeed the two grids have comparable spacing and a bounded number of second points per first point. The constants here are independent of $H$.

\step{Core intervals}
Fix $k=128$. At either end of each interval reserve $B$ steps along the line of speed $v$ from its grid point, rounding the new stations to the nearest integer. Apply Lemma~\ref{parallel} on the remainder with these new ends. The displacement constant for the lemma depends only on $D$ and the constants in \eqref{scale}, provided $H\geq4B$. Choose the resulting translations $u_i$ first. Next take $B$ so large that every translated end can be joined to every translated start across the $2B$ steps at a grid point with at least one step of each type, using $v\in(0,1)$. Finally take $H$ sufficiently large for the lemma and for joining every possible first or last paid site on the layer four steps from the corresponding end to every translated point on the nearest core interval, again with both step types. Indeed the two outer joins have between $3H-4$ and $4H+B$ steps and moving displacements bounded by $C_D(a_H^2+1)+2u_k$, which is $o(H)$ as $H\to\infty$.

Require that at least nine connections succeed on each core with arrival score at least
\begin{equation*}
 -C_D z(1+T/l)^{1/10} a_l\,.
\end{equation*}
Independence in Lemma~\ref{parallel} bounds the failure probability for each test by
\begin{equation*}
 C_D e^{-c_D z(1+T/l)^{1/10}}+
 C_D\left(l^{-\nu/4}z^{-1}(1+T/l)^{-1/10}\right)^{64}\,.
\end{equation*}
Multiply by \eqref{gridcount} and sum in $l$. The exponential terms cost $C_D e^{-c'_D z}$. For the powers, $64/10>9/5$ and $64\nu/4>0$, so the sum vanishes as $T\to\infty$, for example by splitting at $\sqrt T$.


\step{Joining successive pieces}
At an interior join with smaller adjacent size $l$ use the entire fixed box of possible joining sites, including both faces of the gap. Require at most four rewards below $-a_T l^{-1/10}$ there. There are at most $C_D(1+T/l)^{9/5}$ such boxes by \eqref{gridcount}, or more precisely at most $C_D(T/l)(a_T^2/a_l^2)$ since $l\leq DT$. Thus the failure probability for this size is bounded by
\begin{equation*}
 \frac{C_D}{l a_l^2}\,T a_T^2 S(a_T l^{-1/10})^5\,.
\end{equation*}
These bounds sum to $o(1)$ by \eqref{badpairs}, since $a_l^2\geq l^{1/2}$ and $\sigma/2<3/5$. At the two actual endpoints use boxes of fixed radius $C_D H$ about every possible site with threshold $-a_T$. There are at most $C_D T a_T^2$ boxes. Once again failure has probability $o(1)$.

Use the path taking all horizontal steps and then all vertical steps in each gap. A bad site can exclude at most one possible start of the gap on its horizontal line and one possible end on its vertical line, since each face is a time layer. Thus on each core we can choose a successful connection with an initial site allowed by the preceding gap and a terminal site allowed by the next. At most eight choices are lost. At the two outside gaps choose the first and last paid site, respectively, among the five candidates on the corresponding layer. At most four are excluded. This joins the chosen connections by paths paying no bad rewards in the gaps. Count arrivals exactly once on the interior pieces and joins, pay the first chosen site as well, and append or prepend unpriced steps to reach the actual endpoints. Multiplication of the restricted partition functions or concatenation of the paths gives a lower bound. The total loss is at most
\begin{equation*}
 C_D\left(a_T+\sum_{l} \left(z(1+T/l)^{1/10}a_l+a_T l^{-1/10}+1\right)\right)
 \leq C'_D z a_T
\end{equation*}
by \eqref{scale}, since the number of pieces of each size on one path is bounded. All paths lie in the prescribed enlargement by the construction and \eqref{scale}. This proves \eqref{lowerall} after changing constants.
\end{proof}
