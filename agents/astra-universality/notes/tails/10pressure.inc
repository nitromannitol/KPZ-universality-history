
\section{Pressure and normalization}\label{sec:normal}
Continue on a subsequence in \eqref{cluster}. Put $a=a_T$, $w=a^2$ and $\lambda=B/R^2$. We claim that
\begin{equation}\label{qh}
 \frac{T}{a}q(z/a)\longrightarrow \frac{z^2}{4\lambda}\qquad(z\in\R)
\end{equation}
locally uniformly. We use both the field limit at fixed durations and the upper bound for arbitrary lengths in Lemma~\ref{repeat}.

\step{Lower bound}
For each integer $n\geq1$ test \eqref{press} at length $nT$ with displacement nearest to $v nT+n w x$. The scores divided by $a$ have uniformly integrable negative parts, by Proposition~\ref{pairs} at $nT$ and \eqref{rel} with $n,x$ fixed. At this prescribed pair changing the finitely many paid layers has negligible mean cost. All possible sites within each of those layers are in a fixed-size cone from an endpoint. By \eqref{cluster},
\begin{equation*}
 \liminf_T (T/a)q(z/a)
 \geq z x-\lambda x^2+B n^{-2/3}\E \DL(0,0,0,1)\,.
\end{equation*}
Here we used the skew stationarity and scaling of the landscape \citep[Lemma 10.2 and Theorem 10.9]{DOV}. Take $x=z/(2\lambda)$ and send $n$ to infinity.

\step{Upper bound}
Fix $z\in\R$, $0<d<1$. In a slab of length $nT$ take a cell of $\lceil n w\rceil$ initial stations. Put $Y$ equal to the supremum over fixed starts there and fixed ends of
\begin{equation*}
 \frac1a\agg_\pi\{K^{\rm ceil}(\pi)+a z\Delta/w+a d\,\diam(\pi)/w\}\,.
\end{equation*}
Use the ceiling of Lemma~\ref{largepen} for $D_1=4(1+|z|)$, with $N=n$, $l=2n$. That lemma gives
\begin{equation}\label{unif}
 \PP(V>A n+y)\leq C e^{-c(n+y)}\qquad(y\geq0)
\end{equation}
for a fixed $A=A(z)$, all fixed $n$ and sufficiently large $T$. Here $V$ includes the larger diameter payment of that lemma. Thus for every fixed $\Theta>0$, $e^{\Theta Y/n}$ is uniformly integrable in the successive limits $T\to\infty$ then $n\to\infty$, by taking $n$ sufficiently large depending on $\Theta$. The part of the aggregation from paths of diameter above $A' n w$ has value in units $a$ at most $V-2 A'n$. Choose $A'>A+1$, independently of $d$ and $\Theta$.

For the remaining paths discard the ceiling in the upper bound. Changing from arrivals to $\bar K$ in the upper bound costs at most a constant times the largest positive reward on a fixed enlarged box, $o_{\PP}(a)$ for each $n$ by \eqref{sites}. The diameter term costs at most $d A'n$ after scaling. After translating the initial cell to the origin, use the supremum of the interpolated field on the enlarged compact set below as an upper bound, excluding this term and the vanishing error. By \eqref{cluster} this supremum with the tilt converges to that of
\begin{equation*}
 B\DL(x/R,0,y/R,n)+z(y-x)
\end{equation*}
over $|x|\leq2n$, $|y-x|\leq A'n+1$. This supremum divided by $n$ is at most $z^2/(4\lambda)+o_{\PP}(1)$ as $n\to\infty$. Indeed complete the square using $-\lambda(y-x)^2/n$. After removing this parabola and scaling to duration one, the centered field is stationary under separate translations and has exponential upper tails for its supremum on each unit box \citep[Lemma 4.1]{CLT}. The search covers only $O_{A',R}((1+n)^2)$ such boxes and the remaining factor is $B n^{-2/3}$. Hence
\begin{equation}\label{mgf}
 \limsup_{n\to\infty}\limsup_T\E e^{\Theta Y/n}
 \leq \exp\big(\Theta(z^2/(4\lambda)+d A')\big)
\end{equation}
by \eqref{unif}. This is uniform over choices of the cell since the law for a list of consecutive initial stations is translation invariant.

For fixed $n$ use Lemma~\ref{repeat} on these slabs with height $a$, width $w'=\lceil n w\rceil$, speed $v$, tilt $z w'/w$, diameter coefficient $d w'/w$ and exponential parameter $\Theta/n$. The cell excess test follows from Lemma~\ref{largepen}, enlarging to $2n w$ for the count. The proof of Lemma~\ref{repeat} permits the bounded rounding in the tilt and diameter parameters, since the latter is at least $nd$. Its left side is $n(T/a)q(z/a)$. Divide by $n$, take upper limits first in $T$ and then $n$, and apply \eqref{mgf}. We obtain
\begin{equation*}
 \limsup_T(T/a)q(z/a)\leq
 \frac{z^2}{4\lambda}+d A'
      +\frac1\Theta\log\left(2\sum_{j\in\Z} e^{-\Theta d(|j|-1)_+/2}\right)\,.
\end{equation*}
Send $\Theta$ to infinity then $d$ to zero. This proves pointwise convergence in \eqref{qh}. Convexity gives uniform convergence on compact intervals by bounding secants there using two fixed exterior points.

\subsection{The units in Theorem~\ref{row}}
Equation \eqref{qh} gives $Q_T\to1/(2\lambda)=R^2/(2B)$. Hence \eqref{units} gives $B_T\to B$ and $R_T\to R$. This proves \eqref{joint} on the full sequence and the bounds on $D_T,Q_T$ by subsequence selection. For $T'=\lfloor uT\rfloor$ pass to a further subsequence on which $a_{T'}/a_T\to r\in(0,\infty)$, possible by \eqref{rel}. Brownian scaling in \eqref{cluster} and uniform integrability of squared increments give $D_{T'}/D_T\to1$. By \eqref{qh} applied at $z=a_T/a_{T'}$ we have $Q_{T'}/Q_T\to u/r^3$. Substitution in \eqref{units} gives \eqref{ratios}, independently of the subsequence.

If the two scalar limits in the statement hold, $Q_T\sim QT/a_T^3$ gives \eqref{fixed}. In this case $a_T\asymp T^{1/3}$ since $Q_T$ is bounded above and bounded away from zero. The asserted powers in the tests follow by monotonicity of $S$ and comparison on consecutive integer values of $T$, since each argument of $S$ is comparable to the corresponding fixed power of $T$.
