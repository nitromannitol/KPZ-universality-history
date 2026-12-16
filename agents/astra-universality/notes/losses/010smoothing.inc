
\section{Averaging over finishing times}\label{lsmooth}

\begin{proposition}\label{lpressure}
\proved For either convention let $F_n$ be the free score
\[
       F_n=\bigoplus_{j=0}^n\{G_B((0,0),(j,n))+m j\}.
\]
There is a common deterministic pressure $P_B(m)$ for the two
conventions. Uniformly on bounded sets of prices and for
$1\le B\le\infty$,
\begin{align}
 0\le nP_B(m)-\E F_n&\le C n^{3/4}\log(2+n),\label{lrate}\\
 \E e^{\lambda(F_n-\E F_n)}&\le
   \exp\{C\lambda n^{3/4}+C\lambda^2 n^{3/2}\},
             \quad 0\le\lambda\le c n^{-1/4}.\label{lmgf}
\end{align}
Also $P_B\downarrow P_\infty$ uniformly on compact sets.
\end{proposition}

\begin{proof}
Fix the convention and price. The greedy rule taking the
better of the two rewards at each step has successive losses
bounded in law by $D$, independently in time. In the arrival
convention the two candidates at that step use distinct
pairs. Thus $\|F_n^-\|_2\le C n$. For a path of length $n$
the positive parts are bounded by independent copies of
$V+|m|$. Exponential Markov and the count $2^n$, allowing
$n\log 2$ for sums, give
\begin{equation}\label{ltop}
         \PP(F_n>C n+u)\le C e^{-c u}\qquad(u\ge0).
\end{equation}
The expectations are superadditive, by choosing a best cut
station for a maximum and Jensen's inequality with the
normalized weights at the cut for a sum. Thus
$\lim_n \E F_n/n=\sup_n\E F_n/n$, initially denoted $P$.
Here and below the limit follows by division with a bounded
remainder.

\step{The extra layer}
Start with an arbitrary finite nonempty list of finite
offers $U_x$ on distinct stations. Let $a_r$ be the expected
free score starting with these offers for $r$ new layers.
Let $C_r(y)$ be free continuation values from $y$ on the
same $r$ layers including the price. Set
\[
 T_i=\bigoplus_x\{U_x+C_r(x+i)\},\qquad
 M_r=\max(T_0,T_1),\qquad
 d_r=\E M_r-a_r=\tfrac12\E|T_1-T_0|.
\]
The last identity uses spatial stationarity. Insert one
independent layer $K$ before the continuations. Write
$Y_r(K)$ for the expectation over only the continuation
layers of the resulting score. The inserted rewards at $x$
on the two edges are $R_{x,i}$. No price is included in $R$.
We have
\begin{align}
 Y_r(K)&\le a_r+d_r+C+\max_{x,i}R_{x,i}^+,\label{lup}\\
 \E_K Y_r(K)&=a_{r+1}\ge a_r+\tfrac12 d_r-C,\label{ldrift}\\
 \|(a_r-Y_r(K))^+\|_{2,K}&\le C+d_r.\label{ldown}
\end{align}

To check these, the upper bound follows by aggregation over
the two moves. For each $i$ choose $X_i$ attaining $T_i$
for a maximum. For a sum sample $X_i$ from the probabilities
proportional to $\exp(U_x+C_r(x+i))$. Use any coupling of
the two choices independent of $K$, given the continuations.
Before averaging over the continuations, the inserted score
is at least the conditional average over these choices of
\[
              \max_i\{T_i+R_{X_i,i}+mi\}.
\]
Indeed for a sum the new total mass is the expectation
of the sum of the two exponentials and we use Jensen.
Let $I$ choose the larger $T_i$ before revealing $K$.
For $L$ fixed with $\max_i\PP(\eta_i<-L)\le1/4$, the
loss from $M_r$ is bounded above, inside this average, by
\[
       |m|+L+\min_i R_{X_i,i}^-
               +|T_1-T_0|\ind_{\{R_{X_I,I}<-L\}} .
\]
The minimum has second norm at most $\|D\|_2$, since the
two edges use the same pair or different pairs. Taking
expectations proves \eqref{ldrift}. For \eqref{ldown}
use $\min_i T_i-|m|-\min_i R_{X_i,i}^-$ instead as lower
bound before averaging. Its first term has expectation
$a_r-d_r$. Jensen gives the claim.

\step{A conditional martingale bound}
For $n\ge2$ let $l=\lceil n^{3/4}\rceil$ and
$Z=l^{-1}\sum_{k=0}^{l-1} F_{n+k}$ on one sequence of layers.
Reveal them in order. Just before layer $j$, take for $U$
the attained scores at the $j$ possible positions, including
the price. The martingale difference for $Z$ is
\[
       D_j=\frac1l\sum_{r\in J_j}(Y_r(K_j)-a_{r+1}),
       \qquad
       J_j=[\max(0,n-j),n+l-1-j]\cap\Z .
\]
For this fixed list of offers, telescope \eqref{ldrift}.
At every $0\le r\le 2n$ we have
\[
           \left|a_r-\bigoplus_x U_x\right|\le C n .
\]
For the upper bound use \eqref{ltop} on at most $2n$
continuations, and for the lower bound use the greedy
trial from the largest offer, losing at most $\log(2n)$
from the list. Thus $\sum_{J_j}d_r\le C n$.
The bound $\E_K |a_{r+1}-a_r|=|a_{r+1}-a_r|
\le d_r+C\log(2+n)$ follows from \eqref{lup} and
\eqref{ldrift}. With $\E_{j-1}$ conditional on the revealed
layers, \eqref{lup} and \eqref{ldown} give
\[
 D_j^+\le C n^{1/4}+\max_{x,i}R_{x,i}^+,\qquad
                  \E_{j-1}(D_j^-)^2\le C n^{1/2}.
\]
The maximum has an exponential upper tail above
$C\log(2+n)$ by a union bound. Therefore
$\E_{j-1}[D_j^2 e^{\lambda D_j^+}]\le C n^{1/2}$ for the
$\lambda$ of \eqref{lmgf}. Taylor's formula and centering,
iterated through the at most $2n$ layers, give
\[
           \E e^{\lambda(Z-\E Z)}
                     \le e^{C\lambda^2 n^{3/2}} .
\]
Given the first $n$ layers, the conditional expectation
of $Z$ is at least $F_n-C l$ by the greedy extension and
Jensen. Its mean is at most $\E F_n+C l$ by \eqref{ltop}
for each of the at most $n+1$ possible continuations of
each length less than $l$. Conditional Jensen now proves
\eqref{lmgf}. Increase constants for $n=1$.

\step{Convergence of the means}
Cut a free score of length $kn$ into $k$ pieces of length
$n$. It is bounded by the maximum, over at most $(n+1)^k$
lists, of sums of $k$ free scores, plus $k\log(n+1)$.
At a fixed list the scores are independent. Bound the
exponential of the maximum by the sum, apply
\eqref{lmgf} at $\lambda=c n^{-3/4}$, then use Jensen
and let $k$ tend to infinity. This proves \eqref{lrate}
with $P$. At duration $n$ the free maximum is at least
each point score. The free value for the other convention
is at most the largest of its $n+1$ point scores plus
$\log(n+1)$. Since the corresponding point laws coincide,
the same exponential bound and a union over those $n+1$
choices show that its expectation is at most
$\E F_n+C n^{3/4}\log(2+n)$. Interchanging conventions
gives a common limit. At fixed $n$, dominated convergence
by the greedy trial and \eqref{ltop} gives convergence of
the means as $B\to\infty$. The mean error in
\eqref{lrate} is uniform, and the mean divided by $n$ is
$1$-Lipschitz in $m$, giving the last assertion.
\end{proof}

