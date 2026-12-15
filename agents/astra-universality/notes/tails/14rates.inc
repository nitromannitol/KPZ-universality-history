
\section{A sufficient test for the row approximation}\label{sec:move}
For use with the project estimates we give a short proof of the passage from moving one station to \eqref{approx}. It uses just the first station in the comparison of \citet[equations with labels \texttt{tails:multigap} and \texttt{eq:directed-vector}]{U}. We state the test independently of how its coefficients are computed.

Let $Y$ be a process with stationary centered increments on $\Z$, pinned at zero, such that $\|Y(i)\|_p\leq C\sqrt{|i|}$ for some $p>2$. Write $V_Y(l)=\E Y(l)^2$ and
\begin{equation*}
 c(l)=\nf12(V_Y(l+1)-V_Y(l))\qquad(l\geq1)\,.
\end{equation*}
For $k\geq2$ and a list $\mathbf i=(i_1,\ldots,i_k)$ of strictly increasing integers in $[-n,n]$, use
\begin{equation*}
 Y(\mathbf i)=n^{-1/2}(Y(i_j)-Y(i_k))_{1\leq j\leq k}\,.
\end{equation*}
For the first unit vector $e_1$ we allow also $Y(\mathbf i-e_1)$ at the same normalization. Suppose for this list there are nonnegative measures $\nu_{1j}$, $2\leq j\leq k$, of masses $c(i_j-i_1)$ on $\R^k$ such that
\begin{equation}\label{hstep}
 n\E\big[\Phi(Y(\mathbf i-e_1))-\Phi(Y(\mathbf i))\big]
       =-\sum_{j=2}^k\int\partial_1\partial_j\Phi\dd\nu_{1j}
\end{equation}
for every $C^2$ function $\Phi$ invariant under adding the same number to all coordinates with bounded first and second derivatives.
Let $\bl$ be the supremum of the absolute differences of integrals over tests bounded in absolute value by one and $1$-Lipschitz for the supremum norm. Assume $0<c_*\leq c(l)\leq C_*$ and that there exist $\xi\in(0,1)$ and $C>0$ with
\begin{align}
 \sup_{n\leq l,l'\leq2n}|c(l)-c(l')|&\leq C n^{-\xi}\,,\nonumber\\
 \bl\big(\nu_{1j},c(i_j-i_1)\Law(Y(\mathbf i))\big)&\leq C n^{-\xi}
       \qquad(i_j-i_1\geq n^{1-\xi})\,.\label{hclose}
\end{align}
These assumptions are for all sufficiently large $n$ and all the indicated lists with the same constants.

\begin{lemma}\label{hrow}
Under these assumptions the row $Y$ satisfies \eqref{approx} in place of $Z_0-Z_0(0)$ for $D=2\lim_{l\to\infty}c(l)>0$ and some $\kappa>0$.
\end{lemma}
\begin{proof}
Summing the first bound in \eqref{hclose} on doubled intervals with a final shorter comparison gives $c(l)=D/2+O(l^{-\xi})$. Take a smooth shift-invariant test on $k$ positions with all individual partials of orders one to three bounded by $A\geq1$. Write $P_h$ for addition to the first coordinate of an independent centered normal of variance $hD/n$, followed by expectation. For a gap $i_2-i_1\geq n^{1-\xi}$, in \eqref{hstep} replace each measure by $(D/2)\Law(Y(\mathbf i))$ at total cost $C k^2 A n^{-\xi(1-\xi)}$ on the right, since the mixed partials are $k A$-Lipschitz. Shift invariance gives $-\sum_{j\geq2}\partial_1\partial_j\Phi=\partial_1^2\Phi$. Taylor expansion for $P_1$ now gives
\begin{equation*}
 \big|\E[\Phi(Y(\mathbf i-e_1))-P_1\Phi(Y(\mathbf i))]\big|
 \leq C k^2 A n^{-1-\xi(1-\xi)}\,.
\end{equation*}
Indeed the third-order error is $O(A n^{-3/2})$. For a shorter positive gap use $Ck A/n$ by the area mass bound and Taylor expansion. To pass from gap one to coincidence use $C A/\sqrt n$ by the increment bound and the normal first moment.

Move the first station toward the second by these comparisons, summing the errors with the operators $P_h$ for the already replaced steps acting on the test. These operators preserve its derivative bounds. At coincidence the first coordinate is therefore the second plus a normal of variance $D(i_2-i_1)/n$, up to the summed error in expectation. Collapse it onto the second and repeat to the right. At each subsequent stage the test is the expectation of the original test with a first group of coordinates all equal to the new first coordinate plus normal sums. Its derivative bounds increase from the original by at most $k^3$, regardless of the number of collapses, by differentiation of this representation. At most $k n^{1-\xi}$ shorter gaps and $k$ final coincidences occur. The total cost is bounded by
\begin{equation*}
 C k^6 A n^{-\xi(1-\xi)}\,.
\end{equation*}
The resulting joint law consists of independent normal increments of the required variances read from the last station. This gives the Brownian comparison on the list.

For a $1$-Lipschitz test of the list pinned at a listed zero, first pin by subtracting this coordinate, giving a $2$-Lipschitz shift-invariant function of the original list. Convolve it with a standard Gaussian vector divided by $s\geq1$ as in \citet[proof of Theorem 25.1, Brownian comparison]{App}. The uniform error is $C s^{-1}\sqrt{\log(2k)}$ by the normal tail. The partials through order three have bound $C s^2$ by putting all but one derivative on the density. Take $k$ odd of order $n^{\xi(1-\xi)/10}$ on a nearly uniform grid including $-n,0,n$, and take $s=k$. The cost is bounded by a negative power of $n$. Extending by preceding values on this grid costs $O(k^{1/p-1/2})$ in expected normalized supremum norm by the dyadic oscillation estimate after \eqref{opt}, for both processes. Thus the Kantorovich--Rubinstein formula \citep[Particular Case 5.16]{Vill} in the finite space of lattice observations gives a coupling with expected normalized error $O(n^{-c})$ for some $c>0$. Markov's inequality gives \eqref{approx}.
\end{proof}

