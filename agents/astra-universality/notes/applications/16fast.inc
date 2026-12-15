\subsection{Faster paths in a tube}

We give the probability estimates needed for changing the field in a small part of the rectangle. Here the costs are in the plane with an arbitrary cap $B\in[B_0,\infty]$. Write $\mu=\mu_B$ and for $v\in\mathbb Q^2$ with $|v|=1$ put
\begin{equation*}
 I_v(t)=\lim_{n\to\infty} -\frac1n\log\PP\{T_B(0,nv)\leq n(\mu(v)-t)\}\,,
\end{equation*}
along multiples of a denominator. We retain maximum norm. Define the following property of a family of norms, for all sufficiently small $a'>0$, uniformly over the family and $|x|=|y|=1$,
\begin{equation}\label{straighttest}
 \mu(x)-g(y)\cdot x\leq a'
 \quad\Longrightarrow\quad |x-y|\leq C\exp\big(-c(\log|\log a'|)^2\big)\,.
\end{equation}
We will first use the next estimates without this property, then prove the property and use the stronger estimates it gives.

\begin{lemma}\label{usecant}
The limits exist and are convex on a common interval about zero, with
\begin{equation*}
 I_v(t)=0\quad(t\leq0)\,,\qquad I_v(t)\geq c t^3\quad(0<t<c)\,.
\end{equation*}
Uniformly in the cap and $v$, all secant slopes on $[0,1/s]$ are at most $(\log s)^{-1/20}$ for $s$ sufficiently large. If \eqref{straighttest} holds then the bound holds with $1/20$ replaced by every fixed $P\geq1$.
\end{lemma}
\begin{proof}
\step{Rate and cost reduction}
Concatenation and positive association make the negative logarithm subadditive. Use the subadditive sequence lemma along multiples, as in the proof of the local probability estimate in Section F12 of \citet{U}. The cost lower bound in \eqref{capsnorm} and prescribing coordinate trials with edges sufficiently close to $a$ bound the rate above uniformly on an interval about zero. Rational mixtures by concatenation give convexity, extended to real mixtures by monotonicity, approximating the argument from above. Use \eqref{probmean} for $t<0$ and continuity at zero, then \eqref{lowuniform} for $t>0$.

For $y$ nearest $nv$ with $n$ an arbitrary large integer, with probability tending to one a simple optimizer to $y$ has at most $C n$ steps, cost at most $n\mu(v)+C n^{3/5}$ and at least $c n$ edges costing more than $a+\theta$. Use \eqref{probmean}, \eqref{longcheap} and the raised lower test of Corollary~\ref{raised}. We will cover paths on this event by lists. For each list at a scale $l\leq n^{1/4}$ we prescribe a set of at most $C n\eta l$ edges containing every path on that list, with $0<\eta<1/2$. We need a list carrying the indicated event with probability at least
\begin{equation}\label{listprob}
 \exp\big(-C(n/l)\log(1/\eta)\big)\,.
\end{equation}
On its prescribed edges independently replace a cost with the minimum of itself and a fresh sample with probability $\alpha$. Use $0<\alpha<1$ with $\alpha n\gg n^{3/5}$. Given the old field on the indicated event for this list, choose a path from it. With probability at least $1/2$ its cost drops by at least $c n\alpha$, by counting replacements below $a+\theta/2$ on the expensive edges. Each updated marginal has density $1+\alpha(r-1)$ with respect to the previous law, where $0\leq r\leq2$ and $\E r=1$. Thus the squared likelihood has mean at most $\exp(C n\eta l\alpha^2)$. By Cauchy--Schwarz in the original law,
\begin{equation*}
 -\log\PP\{T_B(0,y)\leq n(\mu(v)-c\alpha)\}
        \leq C n\big(l^{-1}\log(1/\eta)+\eta l\alpha^2\big)\,.
\end{equation*}
Concatenate $m$ copies with $mnv$ integral and correct from $my$ to $mnv$ by prescribing bounded costs on $O(m)$ steps. Positive association gives the product lower bound on probability with an extra factor $e^{-Cm}$. Hence
\begin{equation}\label{usecright}
 I_v(c'\alpha)\leq C\big(l^{-1}\log(1/\eta)+\eta l\alpha^2\big)\,,
\end{equation}
for some $c'>0$ and all large $n$, since $n\alpha\to\infty$.


\step{Covers}
First use the dyadic cover in Section F12 of \citet{U}. Parametrize a path of length at most $C n$ at constant speed over $[0,n]$, interpolating linearly. On each dyadic subinterval $H$ write $d_H,e_H$ for the midpoint and maximum deviations from linear interpolation between its endpoints, divided by $|H|$, respectively. Orthogonality of differences of successive dyadic averages of the velocity gives $\sum_H |H|d_H^2\leq C n$. Indeed the changes of average velocity on the two halves are opposite, of size $2d_H$. The dyadic interpolants give
\begin{equation*}
 e_H\leq\sum_{j\geq0}2^{-j}\max_{G\subset H,\,|G|=2^{-j}|H|}d_G\,,
\end{equation*}
including $H$ for $j=0$. Cauchy--Schwarz with weights $2^{-j/2}$ and summation give $\sum_H |H|e_H^2\leq C n$, since after summing over $H$ the coefficient at distance $j$ for each $|G|d_G^2$ is at most $C 2^{-j/2}$. Thus for $\eta=(\log n)^{-1/5}$ at some level of lengths $l\in[n^{1/10},n^{1/5}]$ the average $e_H$ is at most $\eta$. Record that level, the successive endpoints rounded to mesh $\eta l$ and the integers $\lceil e_H/\eta\rceil$. The sum of those integers is at most $2n/l$. The rounded displacements have at most $C\eta^{-2}$ choices each. The count by compositions gives at most $\exp(C(n/l)\log(1/\eta))$ lists at that level. Neighborhoods of the rounded segments with widths $(4+\lceil e_H/\eta\rceil)\eta l$ contain the paths. Their total number of edges is at most $C n\eta l$ since $e_H\leq C$. There are only $O(\log n)$ possible levels, so \eqref{listprob} holds for some list, increasing $C$.

Take $n=\lceil s^4\rceil$ and $\alpha=(\log n)^{1/10}/l$. Then $c'\alpha\geq 2/s$ for large $s$. All secants in question are bounded by $2I_v(c'\alpha)/(c'\alpha)$ by convexity. Substituting in \eqref{usecright} gives the first bound.

\step{The stronger cover}
Under \eqref{straighttest} take $l=\lceil s\rceil$, $n=l^4$ and $\eta=(\log n)^{-4P-4}$. On the optimizer mark successive first exits to distance $l$ from the last mark, starting at zero. There are at most $C n/l$ complete pieces. Except with probability tending to zero, throughout the box of radius $C n$ all these pieces lie within $\eta l$ of their chords. To see this, use the tests of Lemma~\ref{ang} and its trimming proof at scale $l$ with $u=l^{-1/12}$ throughout the box, at rapid error by \eqref{joinerr}. Trim both ends within $O(ul)$ as there. At every intermediate vertex of the trimmed arc, each leg of displacement $w$ from or to its respective trimmed endpoint in path order satisfies
\begin{equation*}
 \mu(w)-g(z)\cdot w\leq C u l\,,
\end{equation*}
where $z$ is the original chord. For $|w|\geq l^{23/24}$ the normalized deficit is $O(l^{-1/24})$, so by \eqref{straighttest} the direction differs from $z/l$ by $o(\eta)$. Short legs are themselves of length $o(\eta l)$ in displacement. These estimates from both ends place the vertex within $o(\eta l)$ of the segment, since the two nonnegative multiples of $z/l$ sum to $z$ up to an error $o(\eta l)$. The omitted end pieces already stay near their respective ends.

Record the successive endpoints rounded to mesh $\eta l$, and cover the last remainder by a square of radius $2l$. This costs $O(l^2)=O(n\eta l)$ edges besides the $O(n\eta l)$ in the bands about the rounded chords. The number of possible lists is at most $\exp(C(n/l)\log(1/\eta))$, as before. Apply \eqref{usecright} with $\alpha=(\log n)^{2P+1}/l$. The same secant argument gives the improved estimate.
\end{proof}


\begin{lemma}\label{utube}
Use either of the following choices, taking the second only when \eqref{straighttest} holds,
\begin{align}
 \phi(h)&=(\log h)^{-1/120}\,,& K&=\exp(\sqrt{\log h})\,,
       \label{uphi}\\
 \phi(h)&=(\log h)^{-P}\,,& K&=h^{1/100}\qquad(P\geq1\text{ fixed})\,.\label{uphisharp}
\end{align}
Put $l=\lceil K h\rceil$. For every lattice $z$ with $|z|=l$ there is a deterministic $\Delta=\Delta(B,z,h)$ with $\Delta/h\to\infty$, $\Delta/l\to0$ uniformly such that for each fixed $M$ and all large $h$ the following hold. Use the tube of radius $h$ around the segment $[0,z]$.
\begin{enumerate}
\item With probability at least $e^{-1.1 h\phi(h)}$ a path from $0$ to $z$ in the tube costs at most $\mu(z)-\Delta+h$.
\item With probability at most $e^{-1.7 h\phi(h)}$ there are two edge-disjoint paths, each with both endpoints in the tube, with respective costs at most the norms of their displacements minus $\Delta-Mh$.
\end{enumerate}
\end{lemma}
\begin{proof}
Take $v=z/l$. Choose $\Delta$ solving
\begin{equation}\label{deltai}
 l I_v(\Delta/l)= h\phi(h)\,.
\end{equation}
The lower bound on the rate at $K^{-1/4}$ gives a solution below that argument by continuity. By Lemma~\ref{usecant} at $s=K^{1/4}$ the secants up to this argument are $o(\phi(h))$, using $P+1$ in the second case. Thus $\Delta/h\to\infty$, and decreasing $\Delta$ by a fixed multiple of $h$ changes the left side of \eqref{deltai} by $o(h\phi(h))$.


\step{One path}
Put $\epsilon=\phi(h)/(100K)$, $m=\lceil\epsilon^{-3}\rceil$. Use the finite list argument of \citet[Section F12, proof of the uniform contact bound]{U}. Take the rate event at distance $n$ along multiples of a denominator of $v$, with $n$ arbitrarily large at fixed $h,z,B$. By \eqref{longcheap} we may restrict to a simple winner of length $\leq C n$ at an exponentially small loss compared to the probability in the rate limit. Record the displacement $w$ and the cost rounded up to an integer $t$ between successive first exits to distance $m$ from each mark, including the last remainder. There are at most $Cn/m+1$ pieces. Even for unbounded costs, the sum of rounded costs is $O(n)$, so counting by compositions and using at most $(2m+1)^2$ displacement choices per piece costs at most $\exp(C(n/m)\log m)$ lists for large $n$.


Let $r(w,t)$ be minus the logarithm of the probability of a path of cost at most $t$ to $w$ in the box of radius $m$ about zero. A list is witnessed on disjoint edge sets. Apply the disjoint occurrence inequality of M4.5, using strict tests with thresholds decreasing to the given bounds for weak inequalities. Thus some list satisfies
\begin{equation*}
 \sum w=nv\,,\qquad
 \sum t\leq n(\mu(v)-\Delta/l+\epsilon)\,,\qquad
 \sum r(w,t)\leq n(I_v(\Delta/l)+\epsilon)\,.
\end{equation*}
Indeed the entropy per unit length $C m^{-1}\log m$ and the cost rounding error $O(m^{-1})$ are $o(\epsilon)$. Apply Carath\'eodory's theorem \citep[Theorem 17.1]{Roc} to the average of the four coordinates. This preserves the sums and the number of pieces with nonnegative real multiplicities $a_i$ on at most five types.

For each integer $0\leq j\leq l$ prescribe cumulative counts $\lfloor j a_i/n\rfloor$, adding the new pieces in a fixed order at each step and concatenating. The position reached differs from $jv$ by at most $5m$ and only a bounded number of pieces are added per step. Thus all the boxes used lie in the tube since $m=o(h\phi(h))$. Correct the final displacement by $O(m)$ prescribed steps at bounded cost per step. Positive association gives probability at least
\begin{equation*}
 \exp\big(-l(I_v(\Delta/l)+\epsilon)-C m\big)\geq e^{-1.1 h\phi(h)}\,,
\end{equation*}
and the cost is at most $\mu(z)-\Delta+l\epsilon+C m\leq\mu(z)-\Delta+h$.

\step{Two paths}
For a pair in the tube orient its displacement $w$ to be within $2h$ of $t z$ for some $0\leq t\leq1$, reversing travel if necessary. Then $\mu(w)+\mu(z-w)\leq\mu(z)+C h$. Let $p$ be the plane probability of saving at least $\Delta-Mh$ for this displacement. Concatenate $n$ copies and correct by a path of displacement $n(z-w)$ with cost at most $n\mu(z-w)+nh$, of probability tending to one by \eqref{probmean}. The correction vanishes at $w=z$. Positive association and the rate limit give
\begin{equation*}
 p\leq\exp\big(-l I_v((\Delta-(M+C+1)h)/l)\big)\leq e^{-0.95h\phi(h)}\,,
\end{equation*}
for large $h$. Apply disjoint occurrence, first in finite boxes and then by exhaustion, and sum over at most $C l^8$ ordered choices of two pairs. Since $\log l=o(h\phi(h))$ this proves the second estimate.
\end{proof}


