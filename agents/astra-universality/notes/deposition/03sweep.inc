
\section{A lower bound from moving a profile one column}\label{sec:sweep}
The next estimate only tests probabilities at prescribed endpoint pairs. It will be used before we have a bound on the maximum error over a rectangle. The comparison integrates a one-form along a path of heights. We will use a form whose integral stays bounded on a monotone traversal, however large the height jump is.

\begin{proposition}\label{sweeptest}
Fix compact bounds on $b,d$ and a compact interval $I\subset(-1,1)$. Let $n$ be large and let $S,J_1,J_2$ be intervals of integer stations, each containing at least $w\geq10$ stations, with $\max J_1<\min J_2$. For every $s\in S$ and $j\in J_1\cup J_2$ suppose $(j-s)/n\in I$ and
\begin{equation}\label{rect}
 \PP\{|K_n(s,j)-bn-d(j-s)|\leq H\}\geq 3/4
\end{equation}
for some $H\geq1$. Then
\begin{equation}\label{sweeplower}
 w\big(d^2+\delta_n\big)\leq C H^2\,,\qquad
 \delta_n=
 \begin{cases}
 1&\text{if }0<a<1\,,\\
 1/\log n&\text{if }a\in\{0,1\}\,.
 \end{cases}
\end{equation}
\end{proposition}
\begin{proof}
We can take $H\leq n^2$ since $w\leq2n+1$. Fix $s\in S$ and $x\in J_1,y\in J_2$. Start at height zero at $s$ and $-\lceil n^2\rceil$ elsewhere. For a cut at time $t\in[0,n]$ write $h$ for the heights at the cut and $Q_x,Q_y$ for the two output maps of the remaining slab from that cut. Given $0\leq\lambda\leq1/16$, change $h_j$ to $h_{j+1}+\lambda$ one coordinate at a time, in order from left to right, along straight segments. Denote the path by $P(h)$ and its segment at $j$ by $P_j(h)$. Only finitely many coordinates affect the two outputs by \eqref{word}.

Let $X=Q_x-bn-d(x-s)$, $Y=Q_y-bn-d(y-s)$ and $r=X-Y$. For $\psi(u)=e^{-|u|/H}$ define
\begin{equation}\label{form}
 \omega=-W(r,Y)\dd r\,,\qquad
 W(r,Y)=\int_{-\infty}^Y\psi(r+u)\psi(u)\dd u\,.
\end{equation}
The integral of $\sup_Y W(r,Y)$ over $r$ is $4H^2$. Hence the absolute integral along a traversal monotone in $r$ is at most $4H^2$. The oriented area density is $\psi(X)\psi(Y)$ in $(X,Y)$ coordinates. Indeed integrate first in $Y$ at fixed $r$, then in $r$ on regions between piecewise affine graphs. Let $M(t)$ be the line integral on the image of $P(h)$.

\step{Change at a mark}
We prove
\begin{equation}\label{transport}
 \E M(n)\leq\E M(0)+O(n^{-5})
\end{equation}
for $\lambda=0$, for $0<a<1$ and $\lambda\leq\min(a,1-a,1/16)$, and for $a=0,1$ and $\lambda=c_0/\sqrt{\log n}$ with $c_0>0$ sufficiently small. By insertion, the difference on the left minus $\E M(0)$ is the time integral of the expected sum over $i$ of the line integrals for
\begin{equation*}
 P(F_i h)-F_i P(h)\,,
\end{equation*}
with the same suffix map at the inserted time. The minus sign reverses orientation. We may subtract the unchanged path in both terms separately. All sums are integrable since possible changes are confined to the two suffix searches enlarged by two sites. The counts there have moments bounded by polynomials in $n$, by \eqref{word} and Poisson moments on deterministic enlargements. Each segment has a bounded number of parts on which the outputs are affine, by maximization over the changed coordinate and the fixed alternatives.

In the sum for segment $j$, the terms $P_j(F_i h)$ equal $F_i P_j(h)$ for $i\geq j+2$ and $F_{i-1}P_j(h)$ for $i\leq j-1$. The remainder is
\begin{equation*}
 P_j(F_j h)+P_j(F_{j+1}h)-F_{j-1}P_j(h)-F_jP_j(h)-F_{j+1}P_j(h)+P_j(h)\,.
\end{equation*}
The difference $F_jP_j(h)-P_j(h)$ varies only in coordinate $j$. Its integral equals the sum for the segment from the updated initial value back to $h_j$ and the segment from $h_{j+1}+\lambda$ to the updated final value. Group these at the two adjoining pairs of columns.

For pair $i-1,i$ use coordinates $u,v$ in those columns. The other coordinates are $h_{j+1}+\lambda$ on their left and $h_j$ on their right. Write
\begin{align*}
 A&=h_{i-1}\,,\qquad B=h_i\,,\qquad C=h_{i+1}\,,\qquad U=B+\lambda\,,\\
 L&=\max(B+1,A+a)\,,\qquad R=\max(B+1,C+a)\,,\qquad F=\max(L,R)\,.
\end{align*}
The positive path is $(A,F)$ to $(F+\lambda,F)$ to $(F+\lambda,C+\lambda)$. It comes from $P_{i-1}(F_i h)$ and $P_i(F_i h)$. Subtract the following path between the same ends.
\begin{enumerate}
\item From $u=A$ to $U$ take $v=\max(u+a,R)$.
\item At $u=U$ move to $v=B$, then at $v=B$ to $u=L+\lambda$.
\item From $v=B$ to $C+\lambda$ take $u=\max(v+a,L+\lambda)$.
\end{enumerate}
The first and last pieces are $F_iP_{i-1}(h)$ and $F_{i-1}P_i(h)$, since $L+\lambda\geq B+a$. The two intervening segments are the splits just described.

\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=.95cm,y=.78cm,>=Stealth]
\fill[green!10] (1.2,.35) rectangle (2.1,1.35);
\draw[->,blue!60!black,thick] (-.4,3.1)--(4.15,3.1);
\draw[->,blue!60!black,thick] (4.15,3.1)--(4.15,3.9);
\draw[->,dashed,thick] (-.4,3.1)--(1.2,3.1);
\draw[->,dashed,thick] (1.2,3.1)--(1.2,.35);
\draw[->,dashed,thick] (1.2,.35)--(2.2,.35);
\draw[->,dashed,thick] (2.2,.35)--(2.2,1.95)--(4.15,3.9);
\node[left] at (-.4,3.1) {$(A,F)$};
\node[right] at (4.15,3.1) {$(F+\lambda,F)$};
\node[right] at (4.15,3.9) {$(F+\lambda,C+\lambda)$};
\node[below left] at (1.2,.35) {$(U,B)$};
\node[below right] at (2.2,.35) {$(L+\lambda,B)$};
\node at (1.65,.85) {$+$};
\end{tikzpicture}
\caption{The two paths in a pair of coordinates, drawn schematically. The dashed path is subtracted. The shaded rectangle contributes to the negative of the oriented integral.}
\end{figure}

\step{Sign of the area}
Almost everywhere the Jacobian of $(X,Y)$ in $(u,v)$ is zero or one. Each output is the maximum of three affine functions with gradients $(1,0),(0,1),(0,0)$, omitting missing choices. Reversed strict choices are impossible by \eqref{monge}. The Jacobian is one exactly when $X$ uses $u$ and $Y$ uses $v$ strictly against the other gradients. Multiply it by $\psi(X)\psi(Y)$ to obtain $D_i(u,v)$, and set $f_z(y')=\int_B^{y'}D_i(z,v)\dd v$. The negative of the loop integral equals
\begin{align}
 &\int_A^U\big(f_z(F)-f_z(\max(z+a,R))\big)\dd z
 +\int_U^{L+\lambda}\big(f_z(F)-f_z(B)\big)\dd z\nonumber\\
 &\hspace{30mm}+\int_{L+\lambda}^{F+\lambda}\big(f_z(F)-f_z(z-a)\big)\dd z\,.\label{slices}
\end{align}
Indeed the area formula in \eqref{form} on each polygon of affinity gives the same loop integral as the form $-f_u(v)\dd u$ by vertical integration. On shared edges the original tangential integrals cancel by continuity, and vertical edges for the new form give zero. This also justifies the expression for paths that cross themselves.

If $A\geq U$, reverse the first integral and combine with the second on $[U,A]$, using $L+\lambda\geq A$. The integrand there becomes $f_z(\max(z+a,R))-f_z(B)\geq0$. If $A<U$ and $\lambda\leq1-a$, the first integral vanishes. In either case the second, with this modification if needed, contains the integral of $D_i$ over
\begin{equation}\label{goodrect}
 U<z<B+1\,,\qquad B<v<B+1\,.
\end{equation}
The last integral is nonnegative for $\lambda\leq a$. This proves \eqref{transport} with zero error in the indicated exact cases.

\step{The two extreme lateral rewards}
Here the heights and suffix scores are integral before shifting. For $a=0$ the possible negative part of the last integral is confined to $F<z<F+\lambda$, $F<v<z$. For $a=1$ a negative part is possible only in the first integral with $A\leq B$, $C\leq B$, $F=B+1$, on $B<z<B+\lambda$, $B+1<v<z+1$. The positive rectangle \eqref{goodrect} remains available. Let $T_i(h,Q)$ be the integral of $D_i$ over
\begin{equation*}
 1/2<z-B<3/4\,,\qquad 1/8<v-B<1/4
\end{equation*}
for $a=0$, interchanging the two intervals for $a=1$. If the Jacobian is one anywhere in the possible negative triangle at a point of differentiability, it is one throughout the rectangle for $T_i(F_i h,Q)$. The update changes $B$ to $F$ but leaves the fixed exterior coordinates on this plane unchanged. The two variables both increase by at most three. Their difference stays in $(0,1)$ for $a=0$, or $(-1,0)$ for $a=1$. Since the mutual comparisons use integer suffix scores, they are unchanged, and both comparisons with exterior choices improve. The weight changes by a factor at most $e^6$. Comparing areas gives the lower bound on \eqref{slices}
\begin{equation}\label{negative}
 T_i(h,Q)-16 e^6\lambda^2 T_i(F_i h,Q)\,.
\end{equation}

We claim, writing $h,Q$ for the independent prefix and suffix at $t$, that
\begin{equation}\label{bias}
 \int_0^n\E\sum_i T_i(F_i h,Q)\dd t
 \leq C\log n \int_0^n\E\sum_i T_i(h,Q)\dd t+O(n^{-6})\,.
\end{equation}
For each $i$ separately construct the prefix and suffix as $t$ varies. Use the original clocks up to the cut. Afterwards assign clock $j$ to $j-1$ for $j\leq i-1$, leave clocks $j\geq i+1$ in place, omit clock $i$, and use two extra independent clocks at $i-1,i$. At deterministic $t$ the law is correct. Put $T(t)=T_i(h,Q)$ in this construction. The $i$th term on the left is the expected sum of $T(t)$ immediately after the marks of clock $i$ by insertion. Passing a mark outside the five clocks $i-1,i,i+1$ and the two extra clocks leaves $T(t)$ unchanged. In fact the update on these exterior coordinates commutes with the relabeling and vertical shift, leaves $B$ unchanged and preserves the output map of the two variable heights.

Partition time into intervals of lengths in $[1,2]$. In one interval find the nearest empty ordinary columns on both sides, searching from $i-2$ to the left and from $i+2$ to the right. Include all intervening columns and the two extra clocks. Their mark count $N$ has an exponential tail uniformly, by the geometric search tails and the Poisson bound on a fixed enlargement of radius a small constant times the tested count. Conditional on the two empty columns, the ordered word of the $N$ clocks and the data outside this part of the diagram, the ordered times are uniform order statistics. The values of $T(t)$ on the $N+1$ gaps are fixed by this conditioning. Indeed in the prefix, interior and exterior updates commute across each empty column since updates at distance at least two commute. This remains true in the suffix after relabeling the empty columns. Moving an exterior mark through the cut leaves the output map on the plane unchanged, as just checked. Thus exterior marks may all be placed first without changing the gap values.

Each gap has conditional expected length at least $1/(N+1)$. The sum of values just after the specified marks is therefore at most $N+1$ times the conditional expectation of the time integral. On $N\leq C_1\log n$ this gives the desired factor. On the complement the sum is at most $N$, with expectation $O(n^{-10})$ there by choosing $C_1$ large. Sum over $O(n)$ intervals and $O(n)$ columns within $C_2n$ of either target. Columns outside this range give an exponentially small contribution to the left side by the summable word tails for a suffix to the targets, since the determinant requires reachability. This proves \eqref{bias}. Choose $c_0$ with $16e^6 c_0^2 C<1$ and integrate \eqref{negative}. This completes \eqref{transport}.

\step{Evaluate the ends}
Discard the two outermost sites of each interval when averaging uniformly over $s,x,y$. Work on the event of simultaneous connectivity of every required pair and word lengths at most $C n$ for all suffix searches to the targets at time $n$. Its failure has probability $O(e^{-cn})$ by the compact velocity assumption and \eqref{word}. Low initial heights have no effect on the output at either end of the comparison. The errors in expected integrals are exponentially small by the polynomial moment bounds from the word count and $H\leq n^2$.

Put $D_{s,j}=K_n(s,j)-bn-d(j-s)$ and $z=d+\lambda$. At the initial cut the sweep opens the alternative start at $s-1$ with height $\lambda$ and then removes $s$. The difference $r$ increases weakly from $D_{s,x}-D_{s,y}$ to $D_{s-1,x}-D_{s-1,y}$. The new offer is taken first at $x$ and the old one is left first there by \eqref{monge}. The common $z$ in the new scores cancels from their difference. Hence as $s$ decreases these traversals join monotonically, so the absolute sum of their integrals is at most $4H^2$.

At the final cut put $X_j=D_{s,j}$. The path goes from $(X_x,X_y)$ to $(X_{x+1}+z,X_y)$ to $(X_{x+1}+z,X_{y+1}+z)$. After averaging over $x,y$, its integral differs by at most $C H^2/w$ from the average for the path going instead to $(X_x+z,X_y)$ and then to $(X_x+z,X_y+z)$. Indeed the extra horizontal segments telescope in $x$. For the vertical segments first telescope the upper endpoints in $y$ at fixed $x$. Then telescope in $x$ the difference of the vertical integrals at first coordinate $X_{x+1}+z$ and $X_x+z$. Each uncanceled segment costs at most $4H^2$.

Close the latter path by a diagonal, on which $\omega$ vanishes. Its oriented area is nonnegative for either sign of $z$. On $|X_x|,|X_y|\leq H$ it is at least $c z^2$ since the triangle has both coordinates bounded by $H+|z|$. The two bounds hold together with probability at least $1/2$ by \eqref{rect}. Thus \eqref{transport} yields $(d+\lambda)^2\leq C H^2/w$ after absorbing the negligible error. Use both zero and the indicated positive choice of $\lambda$ to obtain \eqref{sweeplower}.
\end{proof}
