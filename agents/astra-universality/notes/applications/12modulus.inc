
\section{Space and time regularity at both temperatures}\label{sec:modulus}

We strengthen the lattice estimates by using a change of slope depending on the duration of the shorter interval. This will also let us test the effect of a large cost incident to just one endpoint. For $p=(s,x)$ and $p'=(s',x')$ in scaled coordinates define
\begin{equation*}
 \mathfrak d(p,p')=\max\{|s-s'|^{1/3},|x-x'|^{1/2}\}\,.
\end{equation*}
On pairs of points use the maximum of the two distances. On a compact set $K$ use the norm
\begin{equation*}
 \|g\|_{\lambda,K}=\|g\|_{\infty,K}
       +\sup_{u\ne v\in K}\frac{|g(u)-g(v)|}{\mathfrak d(u,v)^\lambda}
 \qquad (0<\lambda\leq1)\,.
\end{equation*}
Write $c^\lambda_{\rm loc}$ for the continuous functions on $\D$ with these norms finite on compacts and quotients tending uniformly to zero there as $\mathfrak d\to0$. For $\lambda=0$ take the ordinary space and norms of locally uniform convergence.

\begin{theorem}\label{holder}
In Theorem~\ref{directed}, Proposition~\ref{edges} and Theorem~\ref{und}, the scaled interpolated fields satisfy, for every compact $K\subset\D$, $0\leq\lambda<1$ and $p\in[1,\infty)$,
\begin{equation}\label{hestimate}
 \sup_{N\text{ sufficiently large}}\E\|K^N\|_{\lambda,K}^p<\infty\,.
\end{equation}
For this estimate neither test in \eqref{rowtest} is needed in the directed problems. It holds for each of the versions in the conclusions of those results. Their convergence assertions hold also in $c^\lambda_{\rm loc}$, with convergence of every positive moment of the corresponding norms on compacts.
\end{theorem}

\begin{proof}
We keep $a=N^{1/3}$, $w=a^2$ and the notation $\sigma_l,\ell_l,R$ for the two kinds of lattices. We work on grid windows
\begin{equation*}
 |s|,|t|\leq TN\,,\qquad |x|,|y|\leq R_0\,,\qquad t-s\geq\delta N\,,
\end{equation*}
where $s,t$ are lattice times, $x,y$ scaled positions, $T,R_0\geq1$ and $\delta>0$ fixed. We allow fixed enlargements of these windows with a smaller positive time separation. All bounds will be uniform on compact parameter intervals as before.

\step{The potential in its own frame}
Take $|l|\leq c_0 a$, with $c_0>0$ small enough for $m_N+l/a$ to lie in a fixed compact subinterval. Let $\mathfrak d_l$ use coordinates with velocity $v_l=P'(m_N+l/a)$, so $\mathfrak d=\mathfrak d_0$ on the grid. For $0<b'<1$, all $q\geq1$ and pairs in a bounded window in this new frame,
\begin{equation*}
 \|\sigma_l(U,V)\|_q\leq C_q \mathfrak d_l(U,V)^{b'}\,.
\end{equation*}
Use Lemma~\ref{chartime} and \eqref{momrow} in the directed case. For Theorem~\ref{und} the proof of Lemma~\ref{usharp} works for every fixed $0<\delta_0\leq1/30$. Indeed only $\eta=\delta_0/20$, the cutoff $N^{\delta_0/4}$ in the spatial estimate, and the error allowances for repairs change with it. The condition $17\eta/4<\delta_0$ persists. Choose $3\delta_0<1-b'$. For a time difference $1\leq h\leq 2TN$ one has
\begin{equation*}
 a_h/a \leq C_T(h/N)^{(1-3\delta_0)/3}\,.
\end{equation*}
A displacement on a row of fewer than $N^{\delta_0/4}$ steps costs at most $C N^{\delta_0/2}/a$ by the cap and otherwise we use \eqref{momrow}. These estimates and a single rounding step suffice since distinct sites have distance at least $1/a$. For negative time use antisymmetry. By stationarity the bounds apply to each translate of a window of fixed size in this frame.

On each such window and for $0<b<b'$, the supremum of
$|\sigma_l(U,V)|/\mathfrak d_l(U,V)^b$ over distinct sites has bounded moments of all orders. At depth $k$ use boxes of sides $2^{-3k},2^{-2k}$ and a representative in each nonempty box. Compare each representative to that of its parent and to those within distance $4\cdot2^{-k}$ at its own depth, using all pairs at depth zero. There are $O(2^{5k})$ comparisons and their maximum in $q$-norm is at most $C_q2^{(5/q-b')k}$. Multiply by $2^{bk}$ and sum with $5/q<b'-b$. This controls every quotient by following the two chains from the sites up to the scale of their separation. The same argument works on a slightly enlarged window with arbitrary deterministic origin.

In base coordinates a fixed window is covered by $C(1+|l|)$ such windows, since $|v_l-v_N|\leq C|l|/a$. The cover can include all pairs there of $\mathfrak d_l$-distance at most a prescribed constant in a common window, by overlapping and enlarging the windows. Consequently the supremum for such pairs has $q$-norm bounded by $C_{q,\epsilon}(1+|l|)^\epsilon$ for every $\epsilon>0$, by taking a sufficiently high moment. Also \eqref{growrows} and \eqref{ugrowth} hold uniformly in this range of $l$, since the shift of the frame is at most $C_T|l|$ in space units and the centered estimates in the new frame are uniform.


\step{Long intervals at fixed levels}
We claim that the supremum norm on the grid window and the $b$-H\"older seminorm in the two spatial arguments, simultaneously for all choices of the levels, have bounded moments of all orders. In the undirected problem consider first the open slab.

Repeat the comparison for \eqref{rawcompact} with $R_0+2\leq r\leq N^{1/32}$, $r$ sufficiently large. Its error probability is at most $C_q r^{-q}$ for every fixed $q$. In fact the bounds on $\sigma_l$ for $l=0,\pm1,\pm Kr$ are uniform as just proved. In the directed problem these enlarged windows are feasible on the long intervals since $P'$ stays away from zero and one. The errors from \eqref{polycut} and \eqref{usamerow} in the undirected problem are rapid also on these windows. Use repairs costing at most $a^{-b}$ in scaled units, by taking the exponent in \eqref{usamerow} less than $(1-b)/3$.

The estimate at the high terminal and both ordered path comparisons hold on the resulting event. The change in the first station is therefore bounded in absolute value by
\begin{equation*}
 \max_{l=\pm Kr}|\sigma_l(U_2,U_1)|+Kr|x_2-x_1|+C a^{-b}\,.
\end{equation*}
On the fixed window the first term is at most $r|x_2-x_1|^{b/2}$ off a further set of probability $C_qr^{-q}$, by the new-frame estimates with $\epsilon=1/2$ and a higher moment. The additive error fits this modulus at every nonzero spacing. On the enlarged window of radius $2r$ the unweighted oscillation is at most $Cr^2$ by \eqref{eventrows}. Reversal gives the same bounds for the last station, with the following details for directed edges.

For the vertex convention, changing whether either endpoint is counted costs at most the maximum absolute reward divided by $a$ over the enlarged window. This is at most $a^{-b}$ with rapid error, by a polynomial count and all moment orders. In the normalized-pair case of Proposition~\ref{edges} the same holds for the telescoping terms there. Indeed $X-Y$ has every finite moment by the hypothesis on the pair, and $X,Y$ are independent. Restricting one to a bounded interval of positive probability shows the other has all finite moments, hence so does $X\oplus Y$. For \eqref{intertwine} use the first spatial bound for the departure field and the last for the arrival field. On a fixed enlarged window their difference in scaled units is bounded by $Cr a^{-b}$ by applying the bounds to the adjacent stations in \eqref{intertwine}. This difference fits the claimed bound for the seminorm with a factor $Cr$. On the window of radius $2r$ use just the oscillation bounds, applying the comparison with $2r$ in place of $r$ to include the extra stations. All comparisons can be made up to a fixed multiple of $N^{1/32}$.

Comparing with the high terminal using this last oscillation bound gives the supremum bound $Cr^2$ as in \eqref{rawcompact}. We thus have the two claimed bounds with threshold $Cr^2$ at cost $C_q r^{-q}$. At the largest $r$ this cost is rapid. The norms have at most polynomial moment growth without restricting the events, by the cap and coordinate trials, or by bounding every directed path by its length times the maximum absolute reward in a polynomial box and including the logarithm of the path count. The grid seminorm costs at most an additional factor $2a^b$. Integration up to the largest threshold and Cauchy--Schwarz above it prove the claim.

\step{Precision in the plane}
We strengthen \eqref{uopen}. For every $0<d_0<1$, on the grid window,
\begin{equation}\label{precise}
 \left\|\sup (R-R^{\rm o})\right\|_q\leq C_q a^{-d_0}
 \qquad (1\leq q<\infty)\,.
\end{equation}
Choose $b<1$ sufficiently near one that $b/(2-b)>d_0$. Compare a path within one of the unscaled plane optimum with the supremum of the open scores at its original ends. Use the portion between the last initial-row visit before the first terminal-row hit and that hit, as in the proof of \eqref{uopen}. Let $D_1$ be the sum of the two horizontal shifts in lattice steps, counted absolutely. By \eqref{usamerow} with exponent $\epsilon<(1-d_0)/3$ the sum of the two outside contributions after subtracting the potential is at most
\begin{equation*}
 C N^\epsilon/a - c D_1/a\,,
\end{equation*}
in scaled units, except for a rapid error. As in \eqref{uopen} this implies $D_1\leq C(N^\epsilon+aY)$, where $Y$ has bounded moments of all orders by the lower bound for the open score and the potential bounds on the grid window. Thus $D_1\leq w$ off another rapid error. The middle contribution after subtracting the potential is at most the open score with that subtraction at the shifted stations. By the two $b$-H\"older spatial estimates on the enlarged window,
\begin{align*}
 R-R^{\rm o}
 &\leq C N^\epsilon/a+Y'(D_1/w)^{b/2}-cD_1/a\\
 &\leq C N^\epsilon/a+C(1+Y')^2 a^{-b/(2-b)}\,,
\end{align*}
where $Y'$ has bounded moments of all orders. The second inequality is maximization over $D_1\geq0$. This proves \eqref{precise} since the exceptional cost is at most polynomial. Hence the plane and closed scores have the same spatial bounds at every exponent below one.


\step{Short intervals}
We prove the time estimate for the plane and the directed departure field. For a desired exponent $0<\lambda<1$ take $b<1$ and then $\epsilon>0$ so that
\begin{equation}\label{hexp}
 b-3\epsilon>\lambda\,,\qquad (b-6\epsilon)/(2-b)>\lambda\,.
\end{equation}
Use the preceding estimates at exponent $b$. Move the beginning $U$ from lattice time $s$ to a time $u>s$ keeping the end $V$ fixed and both pairs in the long-interval window. Take $U'$ at $u$ nearest in scaled space to the position $x$ of $U$, with the window enlarged by one if needed. For $(u-s)/N\leq1$ choose dyadic $\Delta\leq1$ with
\begin{equation*}
 \Delta/2<(u-s)/N\leq\Delta\,,\qquad l=\pm c_0\Delta^{-1/3}\,.
\end{equation*}
Thus $|l|\leq c_0a$. We may use one variable $Y\geq1$ of bounded moments of all orders for the following estimates on all these dyadic intervals. Include in $Y$ bounds for the supremum norm and spatial seminorm of $\ell_0$ at long durations on the enlarged window. For $\sigma_l$ use the growth estimate with multiplier $Y\Delta^{-\epsilon}$ in place of the constant times a random multiplier, retaining $1+\sqrt{|l|}$. Use also the local modulus in the new frame with multiplier $Y\Delta^{-\epsilon}$. Indeed, for this modulus the bound on the moment norms can first be taken with exponent $\epsilon/2$ on $1+|l|$. Multiplying by $\Delta^\epsilon$ leaves a summable geometric sequence of moment norms in both estimates. Include the same bounds for $l=0$ without a $\Delta$-loss.

For a station $Z$ on the intermediate row write $z$ for its scaled position and $D_1=|z-x|$. Choose the sign of $l$ according to $z-x$. For $D_1\geq1$, by \eqref{penalty},
\begin{equation*}
 \ell_0(U,Z)\leq C Y\Delta^{-\epsilon-1/6}(1+D_1)^{3/4}
                   -c_0\Delta^{-1/3}D_1+C\Delta^{1/3}\,.
\end{equation*}
In the plane this is used for $|z|\leq N^4$. Beyond that range \eqref{polycut} with $B=2$ gives an upper bound $-c N^4/a$ with rapid error. In the directed system we need only reachable sites. We discard $Y>N^{1/2}$ at rapid cost. For $\Delta<(C_1Y)^{-C_2}$ with sufficiently large fixed $C_1,C_2$, the last two upper bounds for $\ell_0$ at $D_1\geq1$ are below $-2Y-2$, since $\epsilon<1/6$. These sites cannot affect the supremum in \eqref{transcut} or the choice of a site with $\ell_0(U,Z)\geq-e_N$, where $e_N=a^{-1}\log(2TN+1)$ suffices also for the plane. For larger $\Delta$ the long-interval supremum bound already gives the desired time modulus with multiplier a fixed power of $C_1Y$.

For $D_1\leq1$ the two sites in the short interval have $\mathfrak d_l$-distance bounded by $C(\Delta^{1/3}+\sqrt{D_1})$, since the velocity change costs at most $C|l|\Delta$ in scaled space. Apply the local modulus to the two potential terms of \eqref{penalty}. We obtain
\begin{align}
 \ell_0(U,Z)+Y(D_1+1/w)^{b/2}
 &\leq C Y\Delta^{-\epsilon}(\Delta^{b/3}+D_1^{b/2})
           -c_0\Delta^{-1/3}D_1+C\Delta^{1/3}\notag\\
 &\leq C Y^2\Delta^{\lambda/3}\,.\label{shorttight}
\end{align}
In the last step use $1/w\leq\Delta^{2/3}$ and maximize the power of $D_1$ against its linear penalty. Its exponent of $\Delta$ is $(b/3-2\epsilon)/(2-b)$, as required by \eqref{hexp}.

In the upper bound from \eqref{transcut} compare $\ell_0(Z,V)$ with $\ell_0(U',V)$ using the spatial modulus. Its cost is at most the second term on the left of \eqref{shorttight}. In the lower bound take $Z$ with $\ell_0(U,Z)\geq-e_N$ and use \eqref{shorttight} at that site to bound the same spatial cost. All the longer pairs in this comparison are feasible in the directed problem for large $N$. Since $e_N\leq C a^{-\lambda}$ this gives
\begin{equation*}
 |R(U,V)-R(U',V)|\leq C (1+Y)^{C_3} ((u-s)/N)^{\lambda/3}\,,
\end{equation*}
after restoring $\sigma_0$, also for larger separations by the supremum estimates. The exceptional errors are harmless in every fixed moment as in the spatial calculation. This proves the first time modulus. Reversal gives the last one. In using reversal for Proposition~\ref{edges}, on each fixed enlarged grid window the two fields differ in supremum distance by $O(a^{-b})$ in every fixed moment under its coupling. For \eqref{intertwine} this now follows from the first spatial seminorm of the departure field and the last of the arrival field. Thus it suffices to bound the modulus after reversal in the arrival law and to use the minimum mesh distance $1/a$. The same argument with \eqref{precise} transfers the time bounds from the plane to the two slabs.

\step{Interpolation}
Together the estimates control the full seminorm on each grid window. In comparing arbitrary points use first the hull of the time intervals so that the time separation stays bounded below. At each change of time the extra spatial rounding costs at most a constant times the modulus at distance $1/a$. In an interpolation cell the scaled time spacings $1/N$ and the scaled spatial spacings $1/w$ both have $\mathfrak d$-size $1/a$ up to fixed constants, including the shear. For $\mathfrak d$ at least $1/a$, compare the corners and average. At smaller distances each coordinate of the two fractional lattice indices at the corresponding ends changes by at most
\begin{equation*}
 C(a^3\mathfrak d^3+a^2\mathfrak d^2)\,.
\end{equation*}
The slopes of the interpolant in these indices are bounded on an enlarged window by the grid seminorm times $C a^{-\lambda}$. This proves \eqref{hestimate} by integrating along a line segment.

For every $\lambda<\lambda'<1$, uniform bounds on the $\lambda'$-norms on compact windows give relative compactness for the local $\lambda$-norms. Indeed extract a subsequence on a countable dense set, extend the convergence uniformly using the modulus, then split the quotients at a small fixed distance. Below that distance use the $\lambda'$-bound. This also shows on each such compact family that a bounded continuous functional in the stronger topology can be uniformly approximated by bounded functions continuous for local uniform convergence. For example use a finite cover by uniform neighborhoods on which the oscillation on the family is small, and continuous weights given by distances to the complements, adding the distance to the family to the denominator. By \eqref{hestimate} and a summable choice of errors on nested windows, such families have probability arbitrarily close to one, also in the uniform-topology limit by closedness. Measurability in the stronger topology follows for the interpolants from their continuous dependence locally on finitely many values. The limit is supported on a countable union of these compact families on which the two topologies agree. The claimed convergence and moment convergence follow by approximation and uniform integrability. The factors in \eqref{AB} are fixed positive constants, so changing units preserves all conclusions.
\end{proof}

