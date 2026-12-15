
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
 \PP(Z_i>b)\leq C e^{-cb}\quad(b\geq1)\,,
\end{equation}
with $Z_i\geq0$ measurable in that slab. Indeed \eqref{QW} and \eqref{secant} give the required comparisons of widths, centers and characteristic positions for \eqref{piecesbd} at slope $p$. One may instead use the final cell. For each fixed multiple of this slab length the same bounds hold with changed constants. Cut a piece into unit slabs and in each use the maximum over cells $j$ of $Z_j-\epsilon|j-i|$, with $\epsilon$ sufficiently small depending on the number of slabs. Its exponential tail follows by summation. The index distances are at most two plus the sum of preceding oscillations in transverse units, so their costs are absorbed by the penalties.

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
 \geq1-\eta\,,
\end{equation}
on one unit slab. Here and below the arguments of $A$ refer to allowed transverse positions. We detail the order of choices, since the expected improvement at a meeting is now of constant size in the original units.

Partition the middle cell into $J$ intervals of as nearly equal size as possible. As in \eqref{singlehit}, a single high passage has probability at least $\sqrt{c_1/J}$ with the relevant endpoint in one of those intervals. Reverse and reflect if necessary and transfer the list of marks to the transposed convention, losing $O(1/Q)$ in $A$. Translate the short interval to be centered within $1/W$ of zero. Cover the other endpoints by $O_{C_1}(1/\tau)$ intervals of radius $\tau/64$. Some interval centered at $y_*$ gives a single hit with $A\geq-2\delta$ with probability at least $p_0=c_2\tau/\sqrt J$. Take $k'\geq c_3 \tau J$ disjoint translates $I_i$ of the starting interval by integral shifts in units of $1/W$, with gaps at least $1/J$, all within distance $\tau/32$ of zero. This is possible with a sufficiently small $c_3$ and $J$ large, then $n$ large. Use a common terminal interval $Y$ of radius $\tau/16$ about $y_*$. As in Section~\ref{sec:better} test
\begin{equation*}
 S_i=\max_{x,y}\{ A(x,y)-10\dist(x,I_i)-10\dist(y,Y)\}\geq-2\delta\,,
\end{equation*}
with starting columns restricted to $[-n^2,n^2]$. Denote this event by $F_i$. Each has probability at least $p_0$.

By \eqref{unitpieces} the displayed objective on cells indexed by $a,b$ is at most $C-8(|a|+|b|)+Z_a$. Thus for fixed $\delta$ the optimizing pairs on hits are tight uniformly in all indicated intervals. By \eqref{noneabove}, with failure probability tending to zero the maxima on hits are at most $\delta$ and the locations of their selected ends are within $\delta$ of the indicated intervals. Indeed first restrict to a large fixed compact set and then let it increase. This implies the desired locations for \eqref{smallhit} if $\delta$ is sufficiently small. The boundary contribution from moving the starts at $-n^2$ by a fixed $m$ is smaller than every inverse power of $n$ in expectation by \eqref{word}, or by the same cell bound and the trial of staying near zero.

For $I_i<I_j$ apply Proposition~\ref{save} at a fixed large $r$, with $m$ a sufficiently large fixed multiple. The terminal penalty has Lipschitz constant $10/Q$ in original units. On the two hits with the stated controls and with a meeting use the unit interval of lags
\begin{equation*}
 Q(S_i-S_j)-2<l<Q(S_i-S_j)-1\,,
\end{equation*}
inside $[-4\delta Q,4\delta Q]$ for large $n$. For $\delta<1/(100J)$ the winning first starts are at least $W/(4J)$ from the selected second start by the distance penalties, so the switch test applies just as in Section~\ref{sec:better}. The expected gain at each lag is at most $20m/Q$ plus the negligible boundary contribution. Hence the upper limit of the probability of the two hits with a meeting is at most
\begin{equation*}
 C e^{-c r^{4/5}}+C m\delta \exp(Cr\log r)\,.
\end{equation*}
For every prescribed $b>0$ this is below $b$ by taking first $r$ large and then $\delta$ small. The disjoint occurrence bound and the variance argument following \eqref{manyhits} bound the upper limiting probability of no hit by $(k'p_0)^{-1}+b/p_0^2$. First take $J$ large for the given $\tau,\eta$, then $b$ small, then $r,m$ and finally $\delta$. This proves \eqref{smallhit}.


\step{Contradiction by sorting}
Let $m$ be a large fixed integer. Choose $\eta<10^{-3}/m$, then a small rational $\tau>0$, and finally $\delta$ small for \eqref{smallhit}. Prepend and append independent intervals of length $\tau n$ as for \eqref{noneabove}, prescribing outer ends nearest transverse coordinates $0,y_*$. For small enough $\tau$ the cost in $A$ is at most $1/(4m)$ on each side with probability at least $1-\eta$ by the first moment estimate for short connections. Take $\delta<1/(10m)$. We obtain at time $N'=(1+2\tau)n$ a deterministic integral displacement $a_*$ with $|a_*-N'v|\leq(C_1+4)W$ such that
\begin{equation*}
 \PP\{ A\geq-1/m\text{ at displacement }a_*\}\geq1-3\eta\,,
\end{equation*}
from each prescribed start.

Let $b_*$ be the farther of $N'v\pm W/4$ from $a_*$. For every integer $j$ with $|a_*+m j-b_*|\leq W/16$, use \eqref{sort} with $m$ in place of $M$, for the scores $A$ in the present units. The exceptional displacement $a_*+m j$ on the right has score at least $-C_4$ with probability at least $0.995$, with $C_4$ independent of $m,\tau$. Use \eqref{secant}, \eqref{triangle}, \eqref{pointtail} and $|q|\leq1$. The other $m-1$ scores on that side are at least $-1/m$ with joint probability at least $1-3m\eta$. All terms on the left are at most $1/m$ with probability tending to one by \eqref{noneabove}, using the common compact window and rational $1+2\tau$. Hence with probability at least $0.99$ the sum on the left is at least $-1-C_4$ with each term at most $1/m$. On that event at most $m/50$ are below $-C_5/m$ for a fixed sufficiently large $C_5$. Averaging and translating gives probability at least $0.95$ of absolute reduced score $|A|\leq C_5/m$ at each prescribed displacement $a_*+j$ throughout an interval of length at least $c W/m$.

These velocities differ from $v$ by $O(W/n)=o(1)$ by \eqref{powerW}, and $p'=f'(v)+o(1)$ by \eqref{secant}. Thus Lemma~\ref{pinlemma} on start and end intervals of lengths at least $c' W/m$, with $p'$ and intercept $f(v)-p'v$, gives
\begin{equation*}
 C_5^2 Q^2/m^2\geq c'' W/m\,.
\end{equation*}
The fixed lower bound is independent of $m$. This fails for large $m$, proving Lemma~\ref{record}.
\end{proof}

\subsection{Connections from an interval}
On a sequence satisfying \eqref{recordbound}, a fixed starting station at duration $n$ can be connected to every station in an interval of width $W/8$ centered at the characteristic, with all scores $B$ at least $-C$ and all paths within $C W$ of the characteristic, with probability at least $3/4$. One may reverse the roles of the ends. Here and below $C$ may depend on $C_*$. We describe the construction since we also need connections for moving times later.

Use half the time for a central connection. Bisect the terminal interval repeatedly in transverse coordinates. At depth $j\geq1$ assign duration $n2^{-j-1}$ to the connections from parent centers to child centers rounded to nearest columns. Stop at $2^J\asymp W$ and use the remaining $n2^{-J-1}$ to connect to all actual stations in the last cells. Each edge of length $s$ has transverse displacement at most $s u/2+2$ and duration at least $c n/W$. The velocities are uniformly interior since $n/W$ grows at a power rate. The reduced error about zero including the shape cost at such an edge has $P$ norm at most
\begin{equation*}
 C_P \big((s/n)^\rho+1/Q\big)\,,
\end{equation*}
with the cap, by \eqref{recordbound}, \eqref{triangle}, \eqref{secant} and \eqref{pointtail}. Taking $P>40$, the maxima at each level cost at most a factor $C 2^{j/P}$. Their norms sum to a bounded quantity since $\rho>1/P$ and $W^{1/P}/Q$ is bounded. Summing the exponential failure probabilities from the velocity margin shows that no connection is missing with probability tending to one. Thus the simultaneous lower bound follows by Markov. On that event the paths may be confined by \eqref{unitpieces} at the starting or ending cell, increasing $C$.

\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=1.1cm,y=.67cm]
\draw[very thick] (0,0)--(4,0);
\foreach \i in {-1,1}{
 \draw[thick] (4,0)--(6,\i*1.36);
 \foreach \j in {-1,1}{
 \draw[thick] (6,\i*1.36)--(7,\i*1.36+\j*.68);
 \foreach \k in {-1,1}{
 \draw[blue!65!black,thick] (7,\i*1.36+\j*.68)--(7.5,\i*1.36+\j*.68+\k*.34);
 \foreach \l in {-1,1}{
 \draw[blue!65!black] (7.5,\i*1.36+\j*.68+\k*.34)--(8,\i*1.36+\j*.68+\k*.34+\l*.17);
 }}}}
\draw[gray] (8,-2.72)--(8,2.72);
\node[below] at (2,-.12) {$n/2$};
\node[above] at (5,.98) {$n/4$};
\node[above] at (6.5,1.94) {$n/8$};
\node[right] at (8,0) {terminal interval};
\end{tikzpicture}
\caption{Simultaneous connections in the frame of velocity $v$. Both the duration and the width of the target intervals decrease geometrically.}
\end{figure}

\begin{proof}[Proof of Theorem~\ref{highscore}]
\step{The lower time exponent}
The upper bound in \eqref{growthQ} was proved after \eqref{QW}. If the lower bound failed, on a sequence of velocities and times $T$ the maximum of $(T/s)^\rho Q_s(v)/Q_T(v)$ over $t_0\leq s\leq T$ would diverge. A maximizing $n$ exists by continuity and satisfies $T/n\to\infty$ by monotonicity and $n\to\infty$ by \eqref{QW}, since $Q_T(v)\geq T^{1/5}$ eventually. Then \eqref{recordbound} holds with $C_*=1$, and
\begin{equation}\label{slowgrowth}
 Q_{b n}(v)\leq b^\rho Q\qquad(1\leq b\leq T/n)\,.
\end{equation}
Use Lemma~\ref{record} to pass to a subsequence with fixed $h,\delta$ as there. The favorable crossing can be required to stay in a fixed multiple of $W$ about its characteristic with probability at least $\delta/2$ by \eqref{unitpieces} for fixed $h$.

Take $L$ a large fixed integer, then $k$ an arbitrarily large fixed integer, before letting $n\to\infty$. Consider $k$ slabs of duration $L n$ and use
\begin{equation*}
 Q'=Q_{L n}(v)\,,\qquad W'=(Q')^2\,,\qquad p'=p_v(W'/(L n))\,.
\end{equation*}
Thus $Q\leq Q'\leq L^\rho Q$, $W'\leq L^{2\rho} W$ and $|p'-p|\leq 2/Q$. Use the transposed rule. With probability at least $1/2$, for large $k$ and then $n$, a maximizing path from zero to the nearest central station at duration $k L n$ exists and has the following properties.
\begin{enumerate}
\item Every cut position is within $C_L k^{2\rho} W'$ of its characteristic.
\item On at least $k/2$ steps, the absolute transverse displacement is at most $C_0 W'$ and the score centered as in \eqref{reduced} at $p'$ before dividing by the score unit is at most $C_0 Q'$.
\end{enumerate}
For the first property use \eqref{unitpieces} at scale $k L n$ and the point lower bound there, with \eqref{slowgrowth}. For the second, the whole centered score in units of $Q'$ is at least $-C\sqrt k$ with probability at least $0.95$ by \eqref{pointtail} and the upper time bound. Apply \eqref{indexcount} in units $L n,W',Q'$ to bound the sum of absolute step displacements and of positive step scores by $Ck$. Thus $C_0$ is independent of $L,k$.

\step{A local favorable event}
In slab $j$ and for each initial transverse cell $i$ of width $W'$ there is an increasing event $G_{ji}$ of probability at least $b_L>0$ giving connections from every start in this cell to every corresponding end at transverse displacement at most $C_0 W'$, earning at least $(C_0+2)Q'$ after the same centering. It uses only clocks within $C_L' W'$ of the characteristic through the cell center.

To see this reserve durations $A L^{2\rho} n$ at both ends for a fixed large $A$ depending on $C_0$. In the middle concatenate $\lfloor (L-2A L^{2\rho})/h\rfloor$ copies of the confined favorable crossing, giving the leftover duration to the last reserve. Take the middle starts on a fixed central line up to bounded rounding per copy. Each contributes at least $\delta Q/2$ at centering $p$, and the accumulated rounding is $O_L(1)$. In each reserve cover the required endpoint interval by $O(1+L^{2\rho})$ intervals of width $W/16$. Use the preceding simultaneous connections to or from the centers in time $n$. Connect each center to the central line in the remainder of the reserve. The velocity offset is at most $u/2$ for large $A$ since $W'\leq L^{2\rho}W$. This connection costs at most $C_A L^{2\rho}Q$ in centered score with probability at least $3/4$ by \eqref{secant}, \eqref{triangle} and \eqref{pointtail}. Increase the fixed confinement radius depending on $L$ by \eqref{unitpieces} so each required event still has positive probability uniformly. Use the increasing events of the existence of the connections with the stated scores in these windows. Positive association gives joint probability bounded below for fixed $L$. Replacing $p$ by $p'$ costs at most $C L^{2\rho}Q$ on the net displacement, while the middle gain is at least $c L Q$. Choose $L$ large enough. This proves the assertion.

\step{Covariance}
Let $Z$ be the whole capped point score. Define
\begin{equation*}
 X=\sum_{1\leq j\leq k,\ |i|\leq C_L k^{2\rho}+2}
 \left(\frac{\ind_{G_{ji}}}{\PP(G_{ji})}-1\right)\,.
\end{equation*}
Independence of slabs and of cells separated by more than $2C'_L+2$ gives $\E X^2\leq C_L k^{1+2\rho}$. For each term condition on all slabs except $j$. Define $Z_*$ from the exterior by optimizing over the indicated entry and exit pairs, giving the middle step the deterministic guaranteed score from $G_{ji}$ including its plane. Retain the cap as a lower option. On $G_{ji}$ we have $Z=\max(Z,Z_*)$, so positive association within the slab gives
\begin{equation*}
 \E\left[Z\left(\frac{\ind_{G_{ji}}}{\PP(G_{ji})}-1\right)
 \,\middle|\,\text{exterior}\right]
 \geq \E[(Z_*-Z)^+\mid\text{exterior}]\,.
\end{equation*}
Indeed the maximum is an increasing function of that slab, with finite second moment by \eqref{word}. On each step in item 2 from its actual entry cell, $Z_*-Z\geq2Q'$ by using the same exterior. Summing and applying Cauchy--Schwarz, \eqref{pointtail} and \eqref{slowgrowth} gives
\begin{equation*}
 c k Q'\leq \Cov(Z,X)\leq C_L k^{1/2+\rho}\sqrt{\Var Z}
 \leq C'_L k^{1/2+2\rho} Q'\,.
\end{equation*}
For large fixed $k$ this is impossible. This proves \eqref{growthQ}.

\step{All durations}
Now \eqref{recordbound} holds with one common constant. Consequently a finite list of rational $h>0$ and a single $\delta>0$ suffice in \eqref{recordhigh} for all large $n$, with a choice from the list for each $n,v$. Otherwise enumerate the positive rationals and choose a sequence failing at the first $j$ with $\delta=1/j$, contradicting Lemma~\ref{record}. At time $t$ take $n=t/L$ for large fixed $L$ and choose a successful $h$. Concatenate favorable copies up to a remainder between $n$ and $(1+\max h)n$. Connect the remainder to the prescribed end with loss at most $C Q$ with probability at least $1/2$, by \eqref{pointtail} and \eqref{triangle} with rounding $O_L(1)$, for large $n$. The constant is independent of $L$ since the rounding is bounded for fixed $L$ and $Q\to\infty$. The number of copies is at least $c L$ and at most $C L$ for large $L$. Use $Q_t(v)\leq\sqrt L\,Q$ and independence to obtain \eqref{beat} for large enough $L$ depending on $M$. Reversal and reflection give the same fixed-pair statement for the ordinary rule. The mean is at most the shape plus a bounded rounding error by the free comparison. Thus \eqref{beat} gives the variance lower bound and \eqref{pointtail} the upper.
\end{proof}

