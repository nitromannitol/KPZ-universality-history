\section{Uniform control of the field}\label{sec:field}

Use preliminary units $n,n^{2/3},n^{1/3}$ for duration, moving position and score. Write $\D=\{(x,s,y,t):s<t\}$ and set
\begin{equation}\label{prelim}
 \K^n_{s,t}(x,y)=
       n^{-1/3}K(vns+n^{2/3}x,ns\,;\,vnt+n^{2/3}y,nt)\,.
\end{equation}
We distinguish actual values, using all allowed arguments, from the continuous function obtained by multilinear interpolation on the original grid of integer station and integer time, including for the Poisson rules. In interpolation alone put zero at unavailable entries. Arbitrary deterministic times may be used for the origin of the integer time grid in the Poisson rules, and similarly in space for points. In the lattice models nearest stations are always in the original lattice. For the undirected rule consider all three choices of allowed paths. Take the maximum over the two ends of the distance
\begin{equation*}
 \mathfrak d\big((x,s),(x',s')\big)
               =\max(|x-x'|^{1/2},|s-s'|^{1/3})\,.
\end{equation*}
For $0<\lambda'<1$ use the little H\"older space $c^{\lambda'}_{\rm loc}$ of continuous functions on $\D$ with seminorms defined on compacts by differences divided by $\mathfrak d^{\lambda'}$, requiring these quotients to vanish uniformly there as the distance goes to zero. Add the supremum norm for the corresponding norms. Use locally uniform convergence for $\lambda'=0$.

\begin{proposition}\label{modulus}
The continuous fields are tight in every $c^{\lambda'}_{\rm loc}$, $0\le\lambda'<1$. All positive moments of the corresponding norms on a compact set are bounded uniformly as $n\to\infty$. On each such set all actual scores exist with rapid error, and their difference from the interpolation tends to zero uniformly in probability. This includes either convention at a Poisson mark. At admissible caps all three undirected interpolations differ by quantities tending to zero in probability in each of these spaces.
\end{proposition}

\begin{proof}
Fix a compact window with $\max(|x|,|s|,|y|,|t|)\le D$ and $t-s\ge1/D$. We allow fixed enlargements retaining a positive gap. Write $\|\cdot\|_p$ for a probability $p$-norm. Constants in this proof can depend on $D$ and the exponents of regularity and moments. We shall establish the uniform grid bounds even with $\lambda'$ arbitrarily close to one.

\step{The large window}
The scaled absolute scores are at most $C z$ except with probability $C e^{-c z^\theta}$ up to rapid error, for $1\le z\le n$. For open crossings and the other rules use \eqref{charge} and Lemma~\ref{allcuts} at a retained size comparable to $n$ by Corollary~\ref{cubic}. Cover the time interval by a containing integer slab of duration comparable to $n$ in \eqref{charge}. In particular on this event every maximizing path in the maximum rules stays in the moving strip of scaled radius $C' z$ about zero, using simple paths in the undirected rule. In the logarithmic sum rule the paths leaving that strip contribute at most $\exp(-c z n^{1/3})$ of the total for each pair by the diameter penalty, increasing $C'$.

For the undirected rule, plane costs differ from the open costs by at most $\Lambda$ in original units, with rapid error simultaneously on the window. Indeed, the plane optimizers can be chosen simple in a polynomial box by Lemma~\ref{boundedcost} and the coordinate trial. Their chord gradients are uniformly close to $(m,-P(m))$ by Proposition~\ref{gradient}. Use \eqref{coneangle} in the plane at every site, starting from $\log^2(2+n)$ and taking a small fixed tolerance. By \eqref{cone} every subarc with nonpositive time displacement has diameter at most $\Lambda$ on success. In particular from the start to the last visit to its level before the first visit to the terminal level, and from that first terminal visit to the end, the displacements are at most $\Lambda$. Use the open middle and attach on the two interior rows by horizontal paths at cost $O(B\Lambda)$, with the two mandatory edges. This proves the comparison and includes the closed costs by order.


\step{Smaller windows}
Fix a small $\epsilon>0$. For each retained $l\in[n^\epsilon,C n]$ use units $l,W_l,S_l$. On the moving strip just specified and the enlarged time interval, impose \eqref{lineupper} and \eqref{shapelower} at every dyadic size $J$ from one to the first size above the time length in these units, using
\begin{equation*}
            H_l=C z(1+\log(2+n/l))^{C}
\end{equation*}
in place of $C z$ in those bounds. Use the least $J$ at least the requested duration and at least one. This gives the same failure estimate $C e^{-c z^\theta}$ up to rapid error after summation. Indeed at a given $l$ a polynomial in $(1+z)(1+n/l)$ overlapping boxes suffices by \eqref{cubicscale}, with fixed enlargement for the velocities and slopes in Lemma~\ref{descent}. Take $D_1$ in Proposition~\ref{bigbox} large in terms of $\epsilon$. Choose the logarithmic power large in terms of \eqref{boxfail}, then sum over the dyadic $l$.

Take the optimizing paths of the large window, and for the sum rule paths satisfying \eqref{gibbsall} and confined as above. They exist at every pair by the two path probability bounds. As in the proof of Proposition~\ref{approxcut}, along these paths \eqref{upperlinear} and \eqref{lowerchord} hold with $\beta=\eta/2$, $H=H_l$ increased by a fixed factor, $E=0$. In detail, record all times for the continuous rules, integer times for directed steps and the first visits to each increasing level for open paths. For sums use differences of prefix values, adding $C\log n$ in original units to the bound from above. For open optimizers use substitution for the lower bound. For the upper bound trim each piece to an open crossing as in \eqref{hit}, using the same-face penalty with error $\Lambda$ at all the tested slopes. These slopes in original units are $m+p a_l$, still within a fixed margin. The two errors are absorbed since $\Lambda=o(S_l)$. The first-visit arcs need not stay in their own time intervals before trimming. To apply \eqref{lineupper} to the trimmed arc one can enlarge the testing strip by one scaled unit since all original positions are in the strip. The whole chord velocity is bounded in $l$ units by \eqref{cubicscale}. The slope and velocity ranges are chosen accordingly.


\step{An endpoint change}
Suppose one endpoint is changed through distance $q\le1$ in $\mathfrak d$. Put $q_*=\max(q,n^{-(1-2\epsilon)/3})$. Choose $l$ retained comparable to $n q_*^3$ by Corollary~\ref{cubic}. Thus in $l$ units the endpoint moves by at most a constant in both coordinates. Let
\begin{equation*}
             L=C_3 H_l^{2/\eta}
\end{equation*}
with $C_3$ large enough for \eqref{anglen} and for the endpoint change. If $L$ exceeds a quarter of the whole duration in $l$ units, the large window bound already gives a change of at most $C z L S_l$ in original units since $n/l\le C L$. Otherwise take the arc of duration $L$ next to the endpoint, rounding inward to the next recorded level if necessary. Its moving displacement and absolute score are at most $C L$ by Lemma~\ref{descent}. Join the changed endpoint to the other end of that arc, still at bounded velocity, by \eqref{shapelower} at loss at most $C L$ in $l$ units. The fixed slope and velocity ranges can be enlarged for these connections in advance as in Proposition~\ref{compact}.

For an undirected path the remaining arc may go outside the new time interval. Make the substitution in the plane and use the comparison of plane and open costs above on the new whole chord. For sums keep the partition function of the remaining link to the opposite endpoint. By \eqref{gibbsall} taking its true score in place of the additive score costs at most $10\log n$. Both errors are absorbed. Reverse the comparison. Hence, for every fixed $0<\lambda''<1$, the change in scaled score is at most
\begin{equation}\label{mod}
        C z^{C}q_*\big(1+\log(2+1/q_*)\big)^C
                    \le C_{\lambda''} z^C q_*^{\lambda''}\,.
\end{equation}
For changes at both ends use two such comparisons, reducing the time gap by at most a fixed factor for small $q$. For larger $q$ use the large window estimate.


\step{Interpolation}
Distinct grid sites have distance at least $n^{-1/3}$. Thus $q_*^{\lambda''}\le q^{(1-2\epsilon)\lambda''}$ at distinct grid pairs. Choose $\epsilon,\lambda''$ so that $(1-2\epsilon)\lambda''>\lambda'$. The resulting grid norm bound gives the same bound with a fixed factor on the interpolation. At distances at least $n^{-1/3}$ compare all corners. At smaller distances each fractional index changes by at most
\begin{equation*}
             C(n q^3+n^{2/3} q^2)\le C(n^{1/3}q)^2
\end{equation*}
including the shear. Interpolate successively, using the largest adjacent difference in these cells. This proves the asserted bound. Also \eqref{mod} at $q\le C n^{-1/3}$ gives the uniform comparison to actual scores. For the three costs the grid differences at distance $q\ge n^{-1/3}$ have quotient of order at most $C n^{-(1-\lambda')/3}\Lambda$ by the plane comparison, and the same interpolation argument applies.


On failures the interpolated norms have polynomial moments of all fixed orders. Indeed use the polynomial number of grid points, the word and energy bounds, coordinate paths at the cap, or sums of absolute lattice rewards plus the entropy bound, and use zero on absence. The grid factor is at most a fixed power of $n$. By Cauchy--Schwarz the rapid error is negligible. More explicitly integrate the norm tail through the bound corresponding to $z=n$, then use Cauchy--Schwarz above it. This gives the claimed moment bounds. Tightness follows by compactness on every smaller exponent. Uniformly convergent functions with a common bound at the larger exponent converge also at the smaller one by splitting at a small distance. Use Arzel\`a--Ascoli \citep[p.~1, Theorem]{AA}, a countable compact exhaustion and summable failure budgets.
\end{proof}

