
\section{One high score and two disjoint high scores}\label{sec:fast}
We next estimate where two families of paths with competing initial offers can still be close to winning. The following input distinguishes one improved path from two. We adapt the change of measure, approximation by finitely many pieces and comparison in \citet[Lemmas \texttt{r:cover}, \texttt{r:tilt}, \texttt{r:tube} and Proposition \texttt{r:onevstwo}]{AP} to the time direction. A short path here has no deterministic speed bound.

For increasing events witnessed by disjoint finite lists of marks we use the product upper bound of \citet[Theorem, (4)]{vdB}. On a finite set of columns view time as the base and column as mark. The Poisson intensity in time is the number of columns and labels are independent and uniform by \citet[Proposition 3.8]{LP}. The test of disjoint occurrence is itself increasing, so iteration applies to every fixed number of events. Exhaust finite boxes for unbounded searches. Tests used below are measurable since in each box there are finitely many lists and the remaining choices of endpoints are over intervals determined by the marks, with affine inequalities or continuous score bounds. In the comparisons with continuous shape bounds one can also round out to the indicated finite tests. We use positive association of increasing events from \citet[Theorem 20.4]{LP}.

Write $F(t,z)=tf(z/t)$ for $t>0$, $|z|\leq t$. For rational $v$ and real $y$ let
\begin{equation}\label{rate}
 J_0(v,y)=\lim_{k\to\infty}-\frac1{kD}
 \log\PP\{K_{kD}(0,kDv)\geq kDy\}\,,\qquad D\in\N\,,\quad Dv\in\Z\,.
\end{equation}
The limit equals the infimum by concatenation on independent slabs and \citet[(6.4.1)--(6.4.2)]{Dur}. It is independent of $D$ by common multiples, and has the same value for the other rule by reversal and reflection. The rate is finite, uniformly bounded on compact parameter sets. Indeed split the duration into a fixed sufficiently large number of slots per unit of time. Make the required moves then sufficiently many stays by requiring a prescribed column to ring in each slot. Concatenation in rational proportions gives convexity on rational pairs. On every rational rectangle inside a larger bounded one the coordinate secants are uniformly bounded away from the larger boundary by convexity and the local bounds. Hence the function extends continuously and convexly to the plane. Monotonicity in $y$ gives agreement for all real $y$ at each rational $v$.

On the compact interior velocity intervals already specified, use the notation
\begin{equation*}
 I(v,d)=J_0(v,f(v)+d)\,.
\end{equation*}
The rough estimate in Proposition~\ref{rough}, \eqref{freeupper} at a support and continuity give
\begin{equation}\label{ratequad}
 I(v,d)=0\quad(d\leq0)\,,\qquad I(v,d)\geq c d^2\quad(0\leq d\leq1)\,.
\end{equation}
For $K>0$ write $\mathcal I(K)$ for the assertion that on each such compact interval, for all large $s$,
\begin{equation}\label{ratesec}
 I(v,y)-I(v,x)\leq(\log s)^{-K}(y-x)
 \qquad(0\leq x\leq y\leq1/s)\,.
\end{equation}

\begin{lemma}\label{ratefirst}
The bound $\mathcal I(1/20)$ holds.
\end{lemma}
\begin{proof}
It suffices by continuity to consider rational $v$. Put $n=\lceil s^4\rceil$. With probability at least $1/2$ a path from zero to a nearest integer to $nv$ earns $nf(v)-n^{3/5}$ or more and uses at most $C n$ marks by Proposition~\ref{rough} and \eqref{word}. Join jumps horizontally. Parametrize by length at constant speed on $[0,n]$, which gives a uniformly Lipschitz curve.

Apply the deterministic interpolation estimate in the proof of \citet[Lemma \texttt{r:cover}]{AP}. For dyadic parameter intervals $H$ write $e_H$ for the largest distance from chord interpolation divided by $|H|$. The estimate gives $\sum_{j\geq0} 2^{-j}\sum_{|H|=n2^{-j}}e_H^2\leq C$. For clarity, differences of dyadic averages of the derivative have summable mean squares by orthogonality. The normalized midpoint errors are a fixed multiple of these differences in norm. Each normalized interpolation error is at most the sum over depths $k\geq0$ of $2^{-k}$ times the maximum normalized midpoint error on descendants at that depth. In the root mean square over $H$ this costs at most $2^{-k/2}$ times the root mean square on the finer level. Summing this geometric kernel gives the estimate.

Thus for $\eta=(\log s)^{-1/5}$ at some $l=n2^{-j}\in[n^{1/10},n^{1/5}]$ the average $e_H$ is at most $\eta$. Round all chord ends to mesh $\eta l$. Around each rounded chord take the neighborhood of radius $(\lceil e_H/\eta\rceil+3)\eta l$ in maximum norm. This covers the entire curve. At given $l$ the number of possible unions is at most $\exp(C(n/l)\log(C/\eta))$. Indeed from each rounded point there are $O(\eta^{-2})$ choices of the next, and the widths in mesh units sum to at most $5 n/l$. Their total volume in counting measure on columns times time is at most $C n\eta l$ since each width $r$ is between one and $Cl$ and its neighborhood can be covered by $C l/r$ squares of side $C r$.

At some scale a fixed such union contains a witnessing curve with probability at least $e^{-H_0}$, where $H_0=C(n/l)\log\log s$, absorbing the number of scales. Add independent marks of intensity $\alpha=(\log s)^{1/10}/l$ there. Along a selected old path we can earn all additional stays, whose count is Poisson of mean $\alpha n$ given the old clocks. Thus at increased intensity the probability of a gain of $\alpha n/3$ over $n f(v)$ is at least $e^{-H_0}/2$. The density has second moment at most $\exp(Cn/l)$ as in Section~\ref{sec:width}. Cauchy--Schwarz gives original probability at least $\exp(-2H_0-Cn/l)/4$.

Concatenate $k$ copies and correct the displacement to velocity $v$ over an extra time $C_0 k$. Choose $k$ divisible by the denominator of $v$, and $C_0$ a large fixed integer keeping the correction velocity in a larger compact interior interval. A correcting route exists with probability tending to one. As $\alpha n\to\infty$, this proves $I(v,\alpha/4)\leq C(\log\log s)/l$. Since $\alpha/4\geq 2/s$ for large $s$, convexity bounds the secants in \eqref{ratesec} by $C(\log\log s)(\log s)^{-1/10}$.
\end{proof}

\begin{lemma}\label{finiterate}
For $0<\delta<1/10$, integers $\ell\geq h\geq C\delta^{-20}$, $z=\ell v\in\Z$, $0<d\leq1$ with $I(v,d)\leq1$, the probability of a path of duration $\ell$ from zero to $z$ staying in $|x-vt|\leq h$ and earning at least $\ell(f(v)+d-\delta)$ is at least
\begin{equation}\label{fastlower}
 \exp(-\ell(I(v,d)+\delta))\,.
\end{equation}
\end{lemma}
\begin{proof}
Take $m=\lceil C_1\delta^{-3}\rceil$ and $n$ an arbitrarily large multiple of $\ell$. Require the rate event in \eqref{rate} at duration $n$ and level $f(v)+d$, using at most $C_2 n$ marks. By \eqref{word} for large $C_2$ this has probability at least $\exp(-n(I(v,d)+\delta/20))$ for $n$ sufficiently large.

Cut the path successively when the elapsed time, absolute displacement or number of marks since the last cut first reaches $m$. Include the final piece. There are at most $C_3 n/m$ pieces by the bound on the number of marks. Round cut times down to integers. Extend each piece from its rounded start to one unit after its rounded end by waiting. Record that integer duration $t$, displacement $b$ and reward rounded down to $q$. The event for this triple is existence of a path of the recorded displacement and duration from the specified start, with score at least $q$ and remaining within distance $m$ of the starting column. Its negative log probability $r$ depends only on the triple. The list determines all starts, and the witnesses are disjoint even where the extended times overlap. Each triple has $1\leq t\leq m+1$, $|b|,q\leq m$. By the product bound and the list count $\exp(C(n/m)\log m)$, some list, with multiplicities divided by $n$ denoted by $\lambda_i$, has
\begin{align*}
 1\leq\sum_i\lambda_i t_i&\leq1+C_3/m\,,\qquad
 \sum_i\lambda_i b_i=v\,,\qquad \sum_i\lambda_i\leq C_3/m\,,\\
 \sum_i\lambda_i q_i&\geq f(v)+d-\delta/10\,,\qquad
 \sum_i\lambda_i r_i\leq I(v,d)+\delta/5\,.
\end{align*}
Here $C_1$ is taken large to absorb both rounding and the list count.

Split $\ell$ into integer lengths $L\in[m^6,2m^6]$ and at each boundary prescribe a nearest station to velocity $v$ from the origin. In each piece concatenate $\lfloor (1-\eps)L\lambda_i\rfloor$ copies of each test, in fixed order, with $\eps=c_0\delta$. There are $O(m^3)$ different triples, so the remaining duration is $\eps L+O(L/m+m^4)$ and the remaining displacement is $\eps L v+O(1+m^4)$. For small fixed $c_0$ and then $C_1$ large the correcting velocity has fixed interior margin. Prescribe hops in disjoint slots of length one, paying at most $C\eps L$ in negative log probability. This costs no score. Every point stays within $C_4 L$ of the desired line by $\sum\lambda_i\leq C_3/m$ and the spatial restriction on each copy. We have $h\geq 2 C_4 m^6$ by the stated hypothesis with large $C$. The score lost through rounding counts is $O(m^4)$ and the test cost can only decrease. Independence and the displayed inequalities give \eqref{fastlower} by the same choices of $c_0,C_1$.
\end{proof}

\begin{proposition}\label{onetwo}
Suppose $\mathcal I(K)$ holds and fix $0<\alpha<K$. Put
\begin{equation}\label{tubescale}
 b_h=(\log h)^{-\alpha}\,,\quad
 \xi=\min(1/1000,\alpha/10)\,,\quad
 \ell=\lceil h^{1+\xi}\rceil\,.
\end{equation}
Uniformly for $z=\ell v$ integral in the indicated velocity range there is $S$ with $S/h\to\infty$ and $S/\ell\to0$ as integer $h\to\infty$ such that the following hold for each fixed $M>0$ at large $h$.
\begin{enumerate}
\item A path of duration $\ell$ from zero to $z$ staying in $|x-vt|\leq h$ earns at least $F(\ell,z)+S-h$ with probability at least $e^{-1.1 b_h h}$.
\item With probability at most $e^{-1.7 b_h h}$ there are two paths using disjoint marks, each with both endpoints in $0\leq t\leq\ell$, $|x-vt|\leq h+2$, duration $l\geq C_* h$ and displacement $z'$ earning at least $F(l,z')+S-Mh$. Here $C_*$ depends only on the velocity interval. The two pairs of endpoints may differ and the paths may exit the tube.
\end{enumerate}
\end{proposition}
\begin{proof}
Choose $d$ by $I(v,d)=b_h h/\ell$. From \eqref{ratequad}, $d\leq C\sqrt{b_h h/\ell}$, so the secants on $[0,d]$ are $o(b_h)$ by \eqref{ratesec}, for instance with $s=h^{\xi/3}$. Thus $S=\ell d$ has the two asserted comparisons. Use Lemma~\ref{finiterate} with $\delta=b_h h/(20\ell)$, permitted since $20\xi<1$.

For the second assertion round each duration interval outwards to integral times in $[0,\ell]$. This changes $F$ by $O(1)$ since all velocities have a fixed interior margin by the choice of $C_*$. Write $l',z'$ for the rounded duration and displacement. Then $|z'-v l'|\leq 2h+6$. Complete to velocity $v$ at duration $N=\ell+C_5 h$ with $C_5$ a large fixed integer. For the probability $p_*$ of the rounded test at one prescribed pair, concatenate $k$ copies, then add displacement $k(Nv-z')$ in duration $k(N-l')$ with $k$ a multiple of the denominator. This correction has a fixed interior velocity margin. Its score is at least $kF(N-l',Nv-z')-o(k)$ with probability tending to one by Proposition~\ref{rough}. The two shape values sum to at least $N f(v)-C h$ by the displacement errors and bounded derivatives. Hence by continuity and \eqref{ratesec},
\begin{equation*}
 -\log p_*\geq N I\left(v,\frac{S-(M+C)h}{N}\right)\geq0.98 b_h h\,,
\end{equation*}
since the difference in the two rate arguments is $O_M(h/N)$ and the secants cost $o(b_h)$. The product bound for disjoint marks and a polynomial union over the rounded endpoints give the result. The time rounding includes the extreme marks almost surely since there are no marks at integer times.
\end{proof}

