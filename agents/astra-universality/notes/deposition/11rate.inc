
\section{The rate near the shape}\label{sec:better}
We use the first row of \eqref{cases} to remove the growing cutoff. If the rate of exceeding the shape were too large, a common plane would almost bound all scores above on a polynomial box. We show that in this case many displacements would have scores unusually close to the plane, contradicting Proposition~\ref{sweeptest}. The meeting test here is a finite version of the comparison of zeros in \citet[Lemma \texttt{n:nomeet}]{AP}.

\begin{proposition}\label{allrates}
For every $K>0$ the estimate $\mathcal I(K)$ holds.
\end{proposition}
\begin{proof}
It suffices by convexity to prove for every fixed $J>0$ that $I(v,1/s)<1/(s(\log s)^J)$ for all large $s$, uniformly on each compact interior velocity interval. Indeed take $s/2$ and $J=K+1$. Suppose the asserted strict bound fails on a sequence, allowing $v$ to vary.

\step{An upper bound for all displacements}
Take a supporting affine function of $J_0$ at $(v,f(v)+1/s)$ by the supporting hyperplane theorem \citep[Section 2.5.2]{BV} applied to its epigraph. The support cannot be vertical since the domain is the whole plane. Testing at $(v,f(v))$ shows that its gradient has the form $(-p\lambda,\lambda)$ with $\lambda\geq(\log s)^{-J}$. By testing at $(y,f(y))$ and using \eqref{ratequad} and continuity we get
\begin{equation*}
 f(y)\leq f(v)+p(y-v)+1/s\,,\qquad f(v)-pv\leq b(p)\leq f(v)-pv+1/s\,.
\end{equation*}
Two short secants and Corollary~\ref{cfirst} give $p-f'(v)=o(1)$ uniformly. Thus $p$ stays in a compact subinterval of $\bD$. Write
\begin{equation*}
 A(x,y;t)=\BK_t(x,y)-tb(p)-p(y-x)\,,
\end{equation*}
and allow the same notation on a specified translated slab. For every integer duration $t\geq1$, displacement arbitrary and $h\geq0$ we have
\begin{equation}\label{tiltplane}
 \PP\{A(x,y;t)>t/s+h\}\leq\exp(-h(\log s)^{-J})\,.
\end{equation}
Indeed repeat that block in \eqref{rate} and use the same supporting affine function at the tested velocity and score.

In this proof put $w(t)=w_t(p)$ and $q(t)=\sqrt{w(t)}$. Choose $1\leq n\leq\lfloor s\rfloor$ maximizing $q(n)/n^{1/10}$ over integers. By \eqref{widthlower} and $q(t)\leq\sqrt{2t}$ we have $n\geq s^{1/4}$ for large $s$, since the value at $\lfloor s\rfloor$ is at least $c s^{3/20}(\log s)^{-C}$. Write $W=w(n)$, $Q=\sqrt W$, $L=\log n$. Then
\begin{equation}\label{chooseq}
 W\geq n^{2/5}\,,\quad
 w(t)\geq(t/n) W\,,\quad q(t)\leq(t/n)^{1/10}Q\quad(1\leq t\leq n,\ t\in\Z)\,.
\end{equation}
For $n\leq t\leq 2n$ the width is between $W$ and $2W$.

Use integer cuts in the box of radius $n^6$ about zero and durations at most $2n$. With failure probability at most $\exp(-c L^2)$ simultaneously on these slabs we have
\begin{align}
 A(x,y;t)&\leq P_0=L^{J+4}\,,\label{lowceiling}\\
 A(x,y;n)\geq-L^{J+10}&\ \Longrightarrow\ |y-x-nv_p|\leq L^{C_0} W\,,\label{restrictA}\\
 |A(x,y;t)|&\leq L^{C_0} q(t)\quad
 \text{if }t\geq n^{1/2}\,,\ |y-x-z_t|\leq w(t)/4\,.\label{midA}
\end{align}
Here $v_p\in I_p$ is fixed, $z_t$ is the midpoint of $t\{\psi_p\leq q(t)/t\}$ and $C_0\geq10$ is fixed. Use respectively \eqref{tiltplane}, \eqref{loglinear} and Corollary~\ref{pointlog}, enlarging their boxes by a fixed power. Also every displacement in a test like \eqref{restrictA} with $n\leq t\leq2n$ and centered score at least $-Q$ has velocity in a fixed compact interior interval. Apply \eqref{afflog} at $p$ plus and minus a small fixed constant and use the compact contact margin. These statements use no rate improvement.

\step{A high score with one endpoint in a short interval}
Put $P_1=L^{J+8}$. In two consecutive independent slabs of length $n$ consider a path joined at a station of $[0,\lceil W\rceil)$, with both scores $A\geq-P_1$ and displacements in the range on the right of \eqref{restrictA}. Its existence has probability at least $L^{-C_1}$ for a fixed $C_1$.

Indeed take $k=n^2$ consecutive slabs. With probability tending to one there is a path from zero with centered total at least $-k$ by the rough estimate at a nearest displacement to $knv_p$ and duration $kn$. All positions lie in the box by \eqref{word}. By \eqref{lowceiling} at most $k(P_0+1)/P_1\leq2k L^{-4}$ slab scores are below $-P_1$. At cut $jn$ record the cell index in cells of length $\lceil W\rceil$ with origin $\lfloor jn v_p\rfloor$. Each good step changes index by at most $C L^{C_0}$ and the other steps have at most $C n^6$ choices. There are at most $\exp(C_2 k\log L)$ lists including the bad subset. At least $k/3$ of the consecutive disjoint pairs starting at even cuts have both steps good. At a fixed list the tests of joining in those middle cells are independent and have the asserted common probability by translation. A union bound proves the claim with $C_1>3C_2+10$.

Fix $A_0>B>0$ to be chosen. Partition the middle cell into $\lceil L^{A_0}\rceil$ intervals as equal as possible. The sum of the products of the two individual probabilities of high paths with the respective endpoints in an interval bounds the joining probability above. Thus some interval and one of the two sides has probability at least $c L^{-(C_1+A_0)/2}$. We can take this interval at the start of a slab for $\BK$. For an ending interval reverse and reflect, then convert the ordinary list of marks to the transposed rule as in Section~\ref{sec:model}. This costs $O(1)$ in score and one at each end. Translate the starting interval $I$ to within one of zero. Cover the possible opposite ends within $C L^{C_0}W$ of $nv_p$ by intervals of length $W/L^B$. For one such interval $Y$ centered at $y_*$ we have
\begin{equation}\label{singlehit}
 \PP\{\exists x\in I,\ y\in Y:\ A(x,y;n)\geq -2P_1\}
 \geq p_0=L^{-A_0/2-C_3-B}\,,\qquad |I|\leq3 W/L^{A_0}\,,
\end{equation}
where $C_3$ depends only on $C_1,C_0$.

\step{Many trials}
For every fixed $B,E>0$, with appropriate $A_0$, there is thus a deterministic $y_*$ such that
\begin{equation}\label{manyhits}
 \PP\{\exists |x|\leq4W/L^B,\ |y-y_*|\leq4W/L^B:\ A(x,y;n)\geq-2P_1\}
 \geq1-L^{-E}\,.
\end{equation}
To see this take disjoint integer translates $I_i$ of $I$ by amounts at most $W/L^B$, with gaps at least $W/L^{A_0}$ and count $k'\geq c L^{A_0-B}$. Enlarge $Y$ to radius $2W/L^B$ about $y_*$, obtaining $\widetilde Y$. Set $\theta=n^{-1/10}$ and
\begin{equation*}
 S_i=\max_{|x|\leq n^4,\ y\in\Z}
 \{A(x,y;n)-\theta\dist(x,I_i)-\theta\dist(y,\widetilde Y)\}\,.
\end{equation*}
Each event $F_i=\{S_i\geq-2P_1\}$ has probability at least $p_0$. Choose a maximizing path for each test. Impose \eqref{lowceiling} and the word event keeping all paths from the allowed starts within the larger box. A hit then has its ends within $3P_1/\theta$ of the two specified intervals, hence suffices for \eqref{manyhits} by \eqref{chooseq}.

When $I_i$ is to the left of $I_j$, the probability of both hits and a meeting of the two selected paths is smaller than $L^{-D}$ for every fixed $D$, for large $n$. To check this integrate in the lag of test $j$ over $[-5P_1,5P_1]$. The initial offers are $px$ minus the respective penalties, and the terminal offers agree. The difference of the two distance functions is monotone, giving the required ordering. On the two hits with a meeting and the imposed bounds, for every lag
\begin{equation*}
 S_i-S_j-2<l<S_i-S_j-1\,,
\end{equation*}
we are inside the integration interval. The first path wins. The second starts at a strict second offer, and all strict first starts are at least $n^{1/4}$ away from it by the separation of the intervals, since $W/L^{A_0}\gg n^{1/4}+P_1/\theta$. It reaches a strict first station at the meeting and scores within two of the winning total.

Use Proposition~\ref{save} with $K_0=2$, $N=n$, $r=\lceil L/(\log L)^4\rceil$ and $m$ a sufficiently large fixed multiple of $r$. The expected increase at every lag is at most $2\theta m+O(n^{-10})$. Indeed in comparing the two expectations in an ordinary field, translation of both first-family offers cancels the two affine changes, leaving only changes of at most $\theta m$ each away from the artificial starting boundary. The extra starts have penalty at least $\theta n^4/2$ and a stay near $I_i$ gives a lower bound $-Cn$, so \eqref{word} gives the negligible expectation error. The conditional increases in the coupling are nonnegative. Comparing the integrated upper and lower bounds and using the lag interval of length one, the meeting probability is bounded by
\begin{equation*}
 C\exp(-c L^2)+C\exp(-c r^{4/5})
 +C P_1(\theta m+n^{-10})\exp(C r\log r)\,.
\end{equation*}
This proves the claim since the last term is $n^{-1/10+o(1)}$. The exceptional integral is added after dividing by the success probability.

If there is no meeting the paths have disjoint marks. The events $F_i$ are increasing. The disjoint occurrence bound therefore gives $\PP(F_i\cap F_j)\leq\PP(F_i)\PP(F_j)+L^{-D}$. The variance of the hit count is at most its mean plus $(k')^2L^{-D}$. By Chebyshev the probability of no hit is at most $(k'p_0)^{-1}+L^{-D}/p_0^2$. Take $A_0/2>2B+C_3+E+5$ and then $D>A_0+2C_3+2B+E+5$. Adding the negligible failures gives \eqref{manyhits}.


\step{A prescribed pair and a rectangle}
Fix $d>2C_0+10$ and $e>10(d+C_0+5)$, and put $M=\lceil L^d\rceil$, $t=\lfloor n/L^e\rfloor$, $N'=n+2t$. Use $B>e+5$, $E>2d+10$ in \eqref{manyhits}. By \eqref{chooseq} we have $w(t)\geq W/(2L^e)$ and $q(t)\leq Q L^{-e/10}$. Attach time $t$ to both sides of the successful path in \eqref{manyhits}. Use outer endpoints nearest $-z_t$ and $y_*+z_t$. Each connecting displacement differs from $z_t$ by at most $4W/L^B+2$. Thus \eqref{midA} on the two added slabs and translation give a prescribed integer $a_*$ with
\begin{equation}\label{onetight}
 \PP\{A(0,a_*;N')\geq-Q/M\}\geq1-2L^{-E}\,,
\end{equation}
since $2P_1+2L^{C_0}q(t)\leq Q/M$. Its velocity stays in a fixed compact interior interval by the test following \eqref{midA}.

Let $b_*$ be the farther of $z_{N'}\pm w(N')/8$ from $a_*$. For every integer $j$ with $|a_*+M j-b_*|\leq W/32$ sort the assignments of ends to starts to obtain
\begin{align}
 \sum_{i=0}^{M-1} A(ij,a_*+(i+1)j;N')
 \ \geq\ A(0,a_*+M j;N')+\sum_{i=1}^{M-1} A(ij,a_*+ij;N')\,.\label{sort}
\end{align}
Indeed on the left the lists are ordered, decreasing if $j<0$. Each exchange to sort the right side uses \eqref{monge}. The affine totals agree. The right side is at least $-C Q L^{C_0}$ with probability tending to one uniformly in $j$, by \eqref{midA}, \eqref{onetight} and a union bound. Each term on the left is at most $P_0$ with high probability. Since $M P_0=o(Q)$, on this event fewer than $M/20$ are below $-C_4 Q L^{C_0}/M$ for a sufficiently large constant. Averaging and translating gives
\begin{equation*}
 \PP\{|A(0,a_*+j;N')|\leq C_4 Q L^{C_0}/M\}\geq0.9\,.
\end{equation*}
The displacements fill an interval of length at least $c W/M$ in a compact interior velocity range. Choose three intervals of starts and separated ends of lengths at least $c' W/M$ with all displacements there. For the transposed rule Proposition~\ref{sweeptest} applies to this displacement test by reversal and reflection, since each prescribed score has the same law. It gives
\begin{equation*}
 C_4^2 Q^2 L^{2C_0}/M^2\geq c W/(M L)\,.
\end{equation*}
This contradicts $Q^2=W$ and $d>2C_0+10$.
\end{proof}

\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=1cm,y=.69cm,>=Stealth]
\foreach \x in {0,7}{
\foreach \j in {0,1,2,3}{
\fill (\x,\j) circle(1.9pt);
\fill (\x+3,\j+1) circle(1.9pt);
}}
\draw[thick,->,orange!80!black] (0,0)--(3,4);
\foreach \j in {1,2,3} {\draw[thick,->] (0,\j)--(3,\j);}
\foreach \j in {0,1,2,3} {\draw[thick,->,blue!70!black] (7,\j)--(10,\j+1);}
\node at (5,2) {$\leq$};
\node[below] at (1.5,-.15) {one long displacement};
\node[below] at (8.5,-.15) {equal displacements};
\end{tikzpicture}
\caption{The exchange in \eqref{sort} for four starts, in coordinates moving at speed $a_*/N'$. The inequality compares sums of scores.}
\end{figure}

From now on we use Proposition~\ref{contacts} with $\alpha=200$, $m_N=h_0$, without restrictions involving $N$.

