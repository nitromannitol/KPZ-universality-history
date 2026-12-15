
\section{Connections near the moving line}\label{sec:links}
Under either test the scale ratios satisfy
\begin{align}
 c (h/T)^{2/5}\leq a_h/a_T&\leq C (h/T)^{3/10}
       &&(1\leq h\leq T)\,,\label{scale}\\
 c t^{1/3}\leq\liminf_{T\to\infty} a_{\lfloor tT\rfloor}/a_T
 &\leq\limsup_{T\to\infty}a_{\lfloor tT\rfloor}/a_T\leq C t^{1/3}
       &&(0<t<\infty)\,.\label{rel}
\end{align}
Indeed under \textbf{II} use Proposition~\ref{squares}. Under \textbf{I}, Proposition~\ref{equal} and monotonicity give \eqref{rel}, using reciprocals for $t>1$. For \eqref{scale} fix a large integer $n$ so that for all sufficiently large $h$, $n^{3/10}\leq a_{nh}/a_h\leq n^{2/5}$. Iterate and use monotonicity, absorbing the finite initial range in the constants. This proof permits every fixed lower and upper exponent strictly on opposite sides of $1/3$, with constants depending on them. In particular $a_T^2=o(T)$ and $T\leq C_\delta a_T^{3+\delta}$ for each $\delta>0$.

\subsection{Changing the diameter cost}
We will use bounds on subintervals of a long slab with many possible initial sites. Put $a=a_T$, $w=a_T^2$. Use moving displacement and diameter in raw stations at speed $v$. In the next lemma $N$ and $l$ are positive integers fixed before $T\to\infty$.

\begin{lemma}\label{largepen}
Take a slab of length $NT$, a window of $l w$ initial stations in moving coordinates and a coefficient $D_1\geq1$. There are $m=m(D_1)$, $C=C(D_1)$ and $\theta>0$ so that with ceiling $a_{\lfloor T/m\rfloor}$ the supremum $V$ of
\begin{equation*}
 \frac1a\agg_\pi \{ K^{\rm ceil}(\pi)+D_1 a\,\diam(\pi)/w\}
\end{equation*}
over fixed endpoints and subintervals with one designated end in the window satisfies
\begin{equation}\label{highcost}
 \E e^{\theta V}\leq C(1+l)(1+N)^2 e^{C N}\,.
\end{equation}
For each prescribed $\theta>0$ one may take $m,C$ depending also on $\theta$. For fixed $N,l,m$ the ceiling excess per cell of dimensions $N T$ by $l w$, in units $a$, satisfies \eqref{walk}.
\end{lemma}
\begin{proof}
Take a grid of blocks of length $h=\lfloor T/m\rfloor$, including the part of one beyond the slab. In units $a_h,a_h^2$ the exponential estimate of Lemma~\ref{upper} holds with payment $\delta'>0$ per unit diameter by Proposition~\ref{squares}. The requested payment is $D_1 a_h/a$ in these units, and the exponential parameter becomes $\theta a_h/a$. By \eqref{rel} one can take $m$ sufficiently large to retain half the diameter coefficient and use an exponential parameter in the available range. For summing lists of cells the remaining coefficient times the parameter is bounded below by a positive constant depending on $m,\theta$.

Use cells of integer width $\lceil a_h^2\rceil$. For every list of visited cut cells there is a separate upper bound in each time block given by the charged estimate, retaining a penalty at least $c(|i-j|-2)_+$ in block units for displacement from cell $i$ to cell $j$. Summing the log weights for at most $C a_h^2$ possible stations per cut costs at most $C\log(2T)/a_h$ in these units. For a fixed list take the exponential moment by independence across blocks. The geometric penalty sums over successive cells with a fixed factor per step. This bounds the exponential moment of the maximum over lists and also the aggregate, since the power $\theta/a$ of the exponential sum is subadditive for large $T$. There are $O_m(N)$ steps, $O_m(1+l)$ initial cells and $O_m((1+N)^2)$ possible first and last blocks. Use the subinterval estimate on these two blocks, or just one block if they coincide. This proves \eqref{highcost}. The last claim follows as in \eqref{excess} since \eqref{volume} holds and the ceiling is at least $c_m a$.
\end{proof}


\subsection{Both sides by the pressure test}
Under \textbf{II} we prove a trial in a cell. Fix $K_0\geq1$. For each sign, for some $C_0<\infty$ and all large $T$, with probability at least $1/C_0$ there is a connection from one of $\lceil w\rceil$ consecutive starts to some end with
\begin{equation}\label{celltrial}
 K\geq-C_0 a\,,\qquad \pm\Delta>K_0 w\,.
\end{equation}
Here and below the cell is prescribed. Suppose this fails, say for the plus sign. Take a sequence on which for every fixed $C_0$ the probability tends to zero. For a large fixed $D>0$ use Lemma~\ref{repeat} in units $T,a,\lceil w\rceil$ at speed $v$ with $z=D$ and fixed small $d,\theta>0$ for which Lemma~\ref{upper} gives a bounded exponential moment at parameter $2\theta$ for payment $2d$ in these units. Use the ceiling from Lemma~\ref{largepen} at $D_1=4(D+1)$ with parameter $4\theta$. With this smaller ceiling the terms of displacement at most $K_0 w$ contribute at most $C e^{\theta D K_0}$ to the exponential moment, with $C$ independent of $D$, by Lemma~\ref{upper}. The supremum for the other terms tends to $-\infty$ in probability. Indeed the bound with $D_1$ allows us first to discard arbitrarily large diameters, and for bounded diameters use the failure of \eqref{celltrial}. Its exponential moment tends to zero by \eqref{highcost}. In taking the two parts separately one may add $\log2/a$ for the aggregation. The bounds are independent of the prescribed cell by lattice translation. Thus \eqref{repeatbd} gives
\begin{equation*}
 \limsup_T (T/a)q(Da/\lceil w\rceil)\leq C'+D K_0
\end{equation*}
along that sequence, with $C'$ independent of $D$. By \eqref{bilat} and $a\asymp T^{1/3}$ the left side is at least $c D^2$, a contradiction for large $D$. Use $z=-D$ for the minus sign. This proves \eqref{celltrial}.

\begin{proposition}\label{pairs}
For each $C_2<\infty$ there are constants $C,c$ depending also on $C_2$ such that for every pair of duration $T$ with $|\Delta|\leq C_2 a_T^2$, the arrival score restricted to a tube of radius $C a_T^2$ about the initial moving coordinate satisfies
\begin{equation}\label{tube}
 \PP(K^{\rm in}<-z a_T)\leq C e^{-cz}+C a_T^{-\nu}/z\qquad(z\geq1)\,.
\end{equation}
This holds for $T$ sufficiently large depending on $C_2$.
\end{proposition}
\begin{proof}
We first obtain a fixed positive probability trial for all pairs from zero to $j$ with $|j-vT|\leq c_2 a_T^2$ for a fixed $c_2>0$. Under \textbf{I}, use $c_2=b_0/2$ from \eqref{rightleft} in Corollary~\ref{sides}. There is a right trial from zero to some $y\geq j$ with $|y-vT|\leq C w$ at bounded scaled cost. The reversed and reflected left event gives a trial of positive probability from some $0\leq i\leq C w$ to $j$. In this reversal first pass from arrivals to departures on the left trial. The extra cost is at most the negative part at its fixed start and the maximum positive part on the terminal row, of mean $O((T+1)^{1/5})=o(a)$. Reversal and reflection now give arrivals with probability bounded below for the required trial. Both existence tests are increasing in the original coordinates. Use positive association, then \eqref{order} and the upper bound on $K(i,y)$ of Lemma~\ref{upper} on $O(1)$ cells, choosing its probability of failure smaller than half the probability of joint success.

Under \textbf{II} take $c_2=1$ and $K_0$ so large that a connection from the cell ending at start zero satisfying the right test \eqref{celltrial} ends to the right of every $j$ and of $c_T$. Intersect this event with a preferred trial from zero to $c_T$ of score at least $-2a$. With $x\leq0$ the start of the right trial, the switch in \eqref{order} gives a right trial from zero to some $y\geq vT+2w$ after subtracting the free score at $x$, with probability bounded below by positive association and Lemma~\ref{upper}. Increase $K_0$ to ensure this bound on $y$. Confine $y$ to $|y-vT|\leq C w$ using the diameter estimate. The left trial from zero follows identically from the cell starting at zero and a large left displacement. Now repeat the preceding paragraph for the prescribed $j$.

To cover general fixed $C_2$ choose a large fixed integer $n$ and split the time into $n$ nearly equal pieces along the chord, rounding the stations. By \eqref{rel} the required displacement per piece in the smaller width units is at most $C C_2 n^{-1/3}+o(1)$ for fixed $n$. Take $n$ large enough to use the trial just proved, retaining bounded cost in units $a_T$ and fixed positive probability by independence. Apply Lemma~\ref{lower} with $s=a_T$ to this trial as in \eqref{link}, obtaining \eqref{tube} and uniform integrability of $(K^{\rm in})_-/a_T$.
\end{proof}

