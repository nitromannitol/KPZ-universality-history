
\section{A positive chance of exceeding the shape}\label{sec:high}
\begin{theorem}\label{highscore}
Uniformly on each compact interior velocity interval, with $\rho=1/10$, for $t\geq s\geq t_0$,
\begin{equation}\label{growthQ}
 c(t/s)^\rho\leq Q_t(v)/Q_s(v)\leq\sqrt{t/s}\,.
\end{equation}
For each fixed $M>0$, all large $t$ and $|z-vt|\leq 2$,
\begin{equation}\label{beat}
 \PP\{K_t(0,z)\geq t f(v)+M Q_t(v)\}\geq c_M>0\,.
\end{equation}
In particular $\Var\capK_t(0,z)\asymp Q_t(v)^2$ at such displacements.
\end{theorem}

We follow the separation and covariance arguments of \citet[Proposition \texttt{w:cheap}, Lemmas \texttt{n:support}, \texttt{n:nomeet} and subsection \texttt{q:test}]{AP}. We will use only probabilities of prescribed displacements, together with the finite trials and sorting comparison of Section~\ref{sec:better}.

At large real $n$ put
\begin{equation*}
 Q=Q_n(v)\,,\qquad W=Q^2\,,\qquad u=W/n\,,\qquad p=p_v(u)\,.
\end{equation*}
Time, transverse position and score have units $n,W,Q$ here. Thus a path of physical duration $\tau$, displacement $z$ and reward $S$ has transverse endpoints $x,y$ obtained by dividing column minus $v$ times physical time by $W$. Its reduced score is
\begin{equation}\label{reduced}
 B(\pi)=\frac{S-\tau f(v)-p(z-v\tau)}Q\,.
\end{equation}
A unit entry cell means $x\in[i,i+1]$, $i\in\Z$. In each specified time slab of length $n$, for all pieces starting in that cell we have
\begin{equation}\label{unitpieces}
 B(\pi)\leq Z_i-cD_v(\pi)/W\,,\qquad
 \PP(Z_i>b)\leq C e^{-cb}\quad(b\geq1)
\end{equation}
with $Z_i\geq0$ measurable in that slab. Indeed \eqref{QW} and \eqref{secant} give the required comparisons of widths, centers and characteristic positions for \eqref{piecesbd} at slope $p$. One may instead use the final cell. For any fixed multiple of this slab length the same bounds hold with changed constants. Cut a piece into unit slabs and in each use the maximum over cells $j$ of $Z_j-\epsilon|j-i|$, with $\epsilon$ sufficiently small depending on the number of slabs. Its exponential tail follows by summation. The index distances are at most two plus the sum of preceding oscillations in transverse units, so their costs are absorbed by the penalties.

We will use the following count in $k$ consecutive unit slabs, with a prescribed initial point in cell zero. Except with probability at most $C e^{-ck}$, for every list of successive indices $i_0=0,\ldots,i_k$,
\begin{equation}\label{indexcount}
 \sum_{j=1}^k Z_{i_{j-1}}^{(j)}
 \leq C_\eps k+\eps\sum_{j=1}^k|i_j-i_{j-1}|\,.
\end{equation}
For fixed indices the moment generating function at a sufficiently small $\theta>0$ is bounded by $C^k$ by independence. Sum exponential Markov over signed steps using $\sum_{m\in\Z}e^{-\theta\eps|m|}<\infty$. Thus for a total $B\geq-C\sqrt k$, both the sum of absolute index changes and the sum of positive scores are at most $C' k$ by \eqref{unitpieces}, taking $\eps<c/2$. At most $C_0^k$ index lists satisfy this variation bound by the same exponential count.

\begin{lemma}\label{record}
Consider a sequence $n\to\infty$, with $v$ allowed to vary, such that for a fixed $C_*$,
\begin{equation}\label{recordbound}
 Q_s(v)\leq C_*(s/n)^\rho Q\qquad(t_0\leq s\leq n)\,.
\end{equation}
On some subsequence there are fixed rational $h>0$ and $\delta>0$ such that
\begin{equation}\label{recordhigh}
 \PP\{\BK_{hn}(0,\lfloor vhn\rceil)\geq hn f(v)+\delta Q\}\geq\delta\,.
\end{equation}
Here $\lfloor\cdot\rceil$ denotes a nearest integer with a fixed convention at ties.
\end{lemma}
\begin{proof}
Suppose instead that each fixed rational duration and each fixed positive gain give probability tending to zero. Work with the transposed rule. By \eqref{recordbound}, \eqref{pointtail}, \eqref{triangle} and \eqref{secant}, for fixed $0<\tau\leq1$, over prescribed pairs at duration $\tau n$ with $|z-v\tau n|\leq\tau W/2+2$, the reduced scores with the cap have first absolute moment at most $C\tau^\rho$ for all sufficiently large $n$. Indeed the shape cost in these units is at most $\tau+O(1/Q)$ and the scale at the actual velocity is at most $C(Q_{\tau n}(v)+\sqrt\tau Q+1)$. We use this bound on small independent intervals.

\step{A single plane}
Select a subsequence along which all probabilities at rational $h>0$, rational displacements $r$ and rational score levels $b$ converge, testing for a path of duration $hn$ from zero to $\lfloor vhn+rW\rceil$ with $B\geq b$. Call $(r,b)$ attainable if one such limiting probability at some $h$ is positive. Attainable pairs with $r=0$ have $b\leq0$. For two attainable pairs with opposite displacements, take positive integer multiplicities canceling those rational displacements. The corresponding sum of $b$'s is nonpositive. Otherwise concatenate a large fixed multiple of this list in independent slabs. The remaining displacement error from rounding is bounded by the number of blocks. In one further unit slab correct it to the nearest central station at total duration, with loss at most a fixed constant with probability at least $1/2$, by the preceding estimate for $\tau=1$. This constant is independent of the fixed multiple once $n$ is sufficiently large. The total duration in units of $n$ is rational. Positive gain with probability bounded away from zero contradicts the assumption.

Hence there is $q$ with $b\leq qr$ for every attainable pair, by comparing the ratios for positive and negative $r$. There are attainable pairs at both signs. In fact for large integers $H$ the displacements $\pm H$ at duration $H$ have shape value $-H$ in reduced units with bounded rounding error and first norm of the fluctuation at most $C\sqrt H$ by \eqref{pointtail}, \eqref{triangle} and the upper time comparison. Thus some levels at least $-H-C'\sqrt H$ are attainable there. Taking $H$ large gives $|q|\leq1$.

Put $A=B-q(y-x)$, equivalently replacing $p$ by $p'=p+q/Q$ in \eqref{reduced}. Use $A$ also for the maximal such score at specified endpoints. For every fixed rational $h>0$ and fixed $R,\epsilon>0$,
\begin{equation}\label{noneabove}
 \PP\{\exists\text{ path of duration }hn\text{ between fixed time faces},
            \ |x|,|y|\leq R,\ A>\epsilon\}\to0\,.
\end{equation}
Indeed take small rational $\tau>0$. Cover both windows by finitely many intervals of radius $\tau/16$ with rational centers. For a witness in a fixed pair, prepend and append independent connections of duration $\tau n$ from and to prescribed stations nearest the two centers in transverse units. Choose the outer displacement as the nearest integer to the desired displacement, which can move the last station by one. Conditional on the witness each loss in $A$ is at most $C\tau^\rho$ with probability at least $3/4$, by the preceding first moment and $|q|\leq1$. Choose $\tau$ so twice this loss is less than $\epsilon/2$. A positive upper limiting probability would make some rational level above $q r$ attainable at the rational displacement $r$ between the centers, at duration $h+2\tau$. This proves \eqref{noneabove} also on translated time faces by integer translation.

\step{Joined high scores}
There are fixed $C_1,c_1>0$ such that, for every fixed small $\delta>0$ and all sufficiently large $n$, two consecutive unit slabs admit a path with middle station in a specified unit transverse cell, both $A\geq-\delta$ and both transverse displacements bounded by $C_1$, with probability at least $c_1$. One may take a cell of $\lceil W\rceil$ consecutive stations with prescribed left station. To prove this choose a large even $k$ depending on $\delta$. At time $kn$ a central crossing has total $B\geq-C\sqrt k$ with probability at least $0.95$, by \eqref{pointtail} and the upper time comparison. For fixed $k$ all its cut positions stay within a fixed compact transverse window by \eqref{unitpieces}, or by \eqref{indexcount}. The correction by $q$ telescopes to $O(1/W)$. By \eqref{noneabove} all individual $A$ values along the path are at most $1/k$ with probability tending to one on this window. By \eqref{indexcount} for $\eps$ small and $C_1$ sufficiently large independent of $k,\delta$, at least $k/3$ disjoint consecutive pairs from even cuts have both displacements bounded by $C_1$. At most $(C\sqrt k+2)/\delta$ steps have $A<-\delta$. Take $k$ large enough to retain at least $k/4$ pairs. There are at most $C_0^k$ lists to test. In each list the joining tests on these pairs are independent and can all use a middle cell of $\lceil W\rceil$ stations by using half-open cells in the list. Their probabilities agree by translation. A union over lists and subsets of pairs gives the claim, for example with $c_1=(4C_0)^{-4}$ since $C_0^k2^k c_1^{k/4}<1/2$ for large $k$.

\step{Amplifying the probability}
For every fixed $\tau,\eta>0$ small, and every sufficiently small fixed $\delta>0$, for large $n$ there is a deterministic $y_*$ with $|y_*|\leq C_1+3$ such that
\begin{equation}\label{smallhit}
 \PP\{\exists |x|\leq\tau/8,\ |y-y_*|\leq\tau/8:\ A(x,y)\geq-3\delta\}
 \geq1-\eta
\end{equation}
on one unit slab. Here and below the arguments of $A$ refer to allowed transverse positions. We detail the order of choices, since the expected improvement at a meeting is now of constant size in the original units.

Partition the middle cell into $J$ intervals of as nearly equal size as possible. As in \eqref{singlehit}, a single high passage has probability at least $\sqrt{c_1/J}$ with the relevant endpoint in one of those intervals. Reverse and reflect if necessary and transfer the list of marks to the transposed convention, losing $O(1/Q)$ in $A$. Translate the short interval to be centered within $1/W$ of zero. Cover the other endpoints by $O_{C_1}(1/\tau)$ intervals of radius $\tau/64$. Some interval centered at $y_*$ gives a single hit with $A\geq-2\delta$ with probability at least $p_0=c_2\tau/\sqrt J$. Take $k'\geq c_3 \tau J$ disjoint translates $I_i$ of the starting interval by integral shifts in units of $1/W$, with gaps at least $1/J$, all within distance $\tau/32$ of zero. This is possible with a sufficiently small $c_3$ and $J$ large, then $n$ large. Use a common terminal interval $Y$ of radius $\tau/16$ about $y_*$. As in Section~\ref{sec:better} test
\begin{equation*}
 S_i=\max_{x,y}\{ A(x,y)-10\dist(x,I_i)-10\dist(y,Y)\}\geq-2\delta
\end{equation*}
with starting columns restricted to $[-n^2,n^2]$. Denote this event by $F_i$. Each has probability at least $p_0$.

By \eqref{unitpieces} the displayed objective on cells indexed by $a,b$ is at most $C-8(|a|+|b|)+Z_a$. Thus for fixed $\delta$ the optimizing pairs on hits are tight uniformly in all indicated intervals. By \eqref{noneabove}, with failure probability tending to zero the maxima on hits are at most $\delta$ and the locations of their selected ends are within $\delta$ of the indicated intervals. Indeed first restrict to a large fixed compact set and then let it increase. This implies the desired locations for \eqref{smallhit} if $\delta$ is sufficiently small. The boundary contribution from moving the starts at $-n^2$ by a fixed $m$ is smaller than every inverse power of $n$ in expectation by \eqref{word}, or by the same cell bound and the trial of staying near zero.

For $I_i<I_j$ apply Proposition~\ref{save} at a fixed large $r$, with $m$ a sufficiently large fixed multiple. The terminal penalty has Lipschitz constant $10/Q$ in original units. On the two hits with the stated controls and with a meeting use the unit interval of lags
\begin{equation*}
 Q(S_i-S_j)-2<l<Q(S_i-S_j)-1
\end{equation*}
inside $[-4\delta Q,4\delta Q]$ for large $n$. For $\delta<1/(100J)$ the winning first starts are at least $W/(4J)$ from the selected second start by the distance penalties, so the switch test applies just as in Section~\ref{sec:better}. The expected gain at each lag is at most $20m/Q$ plus the negligible boundary contribution. Hence the upper limit of the probability of the two hits with a meeting is at most
\begin{equation*}
 C e^{-c r^{4/5}}+C m\delta \exp(Cr\log r)\,.
\end{equation*}
For every prescribed $b>0$ this is below $b$ by taking first $r$ large and then $\delta$ small. The disjoint occurrence bound and the variance argument following \eqref{manyhits} bound the upper limiting probability of no hit by $(k'p_0)^{-1}+b/p_0^2$. First take $J$ large for the given $\tau,\eta$, then $b$ small, then $r,m$ and finally $\delta$. This proves \eqref{smallhit}.

