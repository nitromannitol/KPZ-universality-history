\section{Large negative rewards on the directed lattice}\label{sec:floor}

We continue with independent vertex rewards $\eta$, nonconstant, using either aggregation. In this section suppose
\begin{equation}\label{vertexlower}
       \E e^{c\eta}<\infty\,,\qquad \E(\eta^-)^p<\infty
                    \quad\text{for some } c>0,\ p>1\,.
\end{equation}
We give the argument for arrival rewards and allow reversal in the intermediate estimates. Use subscripts $B$ for the floor $\eta\vee(-B)$, including $B=\infty$ for the original law. We will apply the preceding theorem to a moving floor. The first issue is accuracy of its pressure. For a power tail the mean lost in restoring the reward of one site can be large compared to the precision needed for the pressure.

The argument uses two features of the directed paths. Independent strips give a lower bound between points that have a small neighborhood free of very negative rewards. A finite succession of supporting lines suffices to keep long pieces of an optimizer in an interior cone across a polynomial range of lengths. This first comparison does not use differentiability of the limiting shape. It will give enough precision to make the gradient estimate uniform in the floor.

\subsection{Preliminaries on floors}

Fix compact label intervals in the region of \eqref{labelsteps} and, for maxima, \eqref{sat} at the original law, with a small fixed enlargement. The shapes and pressures at large finite floors obey
\begin{equation}\label{roughfloor}
  0\leq f_B-f_\infty\leq C B^{1-p}\,,\qquad
  0\leq P_B-P_\infty\leq C B^{1-p}
\end{equation}
everywhere on $[0,1]$ and $\R$ respectively. Indeed for prescribed ends or a free end with prices, use the floored optimizer with fixed order at ties, or use the Gibbs probabilities in the logarithmic sum. For each site the mass visiting it is nondecreasing in its own reward. Thus the expected loss there is at most its expected mass times $\E(-B-\eta)^+$, by the independent-copy covariance identity conditional on all other sites. For the sum use Jensen's inequality on the ratio of partition functions. The masses on each paid layer sum to one. This gives \eqref{roughfloor} by passing to limits, including existence of the same limits and dual formulas at infinity by uniform approximation. In particular $f_\infty$ is continuous. The label conditions persist for all $B\ge B_0$ with $B_0$ sufficiently large, by compactness of the contact graph, using also convergence of the means.

No finite label supports either axis. In the argument of Section~\ref{sec:pressure} with a single lateral step the difference of the two sums, apart from terms of bounded first moment, is a sum of $n-2$ independent copies of the symmetric variable $\eta-\eta'$ for an independent copy $\eta'$. Truncating its absolute value at a fixed constant, keeping the sign, can only reduce the expected absolute sum. Condition on the magnitudes and average over one sign at a time, using $(|z+r|+|z-r|)/2=\max(|z|,r)$ for $r\ge0$. The central limit theorem \citep[Theorem 3.4.1]{Dur} for the bounded nonconstant variables gives the same $c\sqrt n$ gain. The entropy argument is unchanged for sums.

The percolation test \eqref{badcone} for the vertex model still applies. We do not use \eqref{finitecheck} for the original law since the integral of the square root of the negative tail may diverge. In the maximum case the shape at any velocity is at the top exactly when this holds for every sufficiently large fixed floor. Indeed if the limit is at the top, every such floor is at the top by monotonicity. The converse follows by taking limits. The percolation test at those floors is the same, including the critical case.

\begin{lemma}\label{roughvertex}
For $l\geq2$, $0\le j\le l$, and $B_0\le B<\infty$,
\begin{equation}\label{finitebias}
          0\le l f_B(j/l)-\E G_{B,l}(j)
                           \le C(1+B)\sqrt l\,\log^3(2+l)
\end{equation}
where $G_{B,l}(j)=G_B(0,0;j,l)$. In the bound on the right one can replace $B$ by $b\in[B_0,B]$ and add $C l b^{1-p}$. The latter assertion includes $B=\infty$.
\end{lemma}
\begin{proof}
The first inequality is superadditivity. Use an upper clipping at $M=\log^2(2+l)$. The mean per step changes by at most $C e^{-c M}$ by the visit count of Section~\ref{sec:projection} applied to positive excesses. For the clipped law the mean at fixed duration is concave on the displacement grid by ordering and translation. For the sum take the logarithm after the two-path cancellation as in the proof of Lemma~\ref{firstcosts}. Extend the mean linearly between adjacent stations.

Divide a path of length $k l$ and displacement $k j$ into $k$ equal parts. For each list of displacements the sum of the clipped scores has mean at most $k$ times the clipped mean at $j$. The martingale differences on revealing one layer at a time are bounded in absolute value by $B+M$. By Taylor expansion the centered logarithmic moment generating function of the sum is at most $C k l (B+M)^2\lambda^2$ for $\lambda=1/((B+M)\sqrt l)$. Bound the exponential of the maximum by a sum over at most $(l+1)^k$ lists and use Jensen. For logarithmic sums allow another $k\log(l+1)$ before dividing by $k$. Taking $k$ to infinity proves \eqref{finitebias}. The uniform version follows from the comparison preceding \eqref{roughfloor}.
\end{proof}

The same layer argument on one block gives the following bound. For the law at $B$, on clipping above at $M\geq\log^2(2+l)$, the deviations from the clipped means have tails $2\exp(-c x^2/(l(B+M)^2))$ at threshold $x$, by bounded differences \citep[Theorem 1]{War}. We may ignore the upper clipping with an extra probability $Cl^2 e^{-cM}$ and a change in the mean of at most $Cl e^{-cM}$.

\subsection{Trials in parallel strips}

Fix $\epsilon=1/100$ and $L=\lfloor l^\epsilon\rfloor$. At length $l$ call an endpoint good if the absolute values of the negative parts at sites within time and station distance $3L$ are at most $l^{1/8}$. Goodness refers to the original law. Write $\mathcal E_l$ for the following simultaneous assertions in a box of time and station diameter $n^D$, for any fixed $D>0$. Use lengths $l$ between $l_0$ and $n^D$. Constants may depend on the compact interior velocity interval $I\subset(0,1)$ used below.
\begin{enumerate}
 \item Each path of length $\lceil l^{1/4}\rceil$ in the box contains an endpoint good at length $l$.
 \item For every pair of duration $l$ and velocity $z$,
 \[
                  G_B\le l f_B(z)+C l^{1-\nu}\,.
 \]
 \item If both endpoints are good and $z\in I$, then
 \[
                  G_B\ge l f_B(z)-C_I l^{1-\nu}\,.
 \]
\end{enumerate}
Here $\nu>0$ is fixed in terms of $p$, and we ask for the last two statements at any one fixed $B\in[B_0,\infty]$.

\begin{lemma}\label{lanes}
There is $\nu>0$ such that for all large $l\le n^D$, uniformly in $B$, the probability of failure of $\mathcal E_l$ is at most $C_I n^{C_D}e^{-c_I l^\nu}$.
\end{lemma}
\begin{proof}
Inspect a proposed path at times $20L$ apart. Round its stations down to multiples of $L$. For a given rounded station, all sites tested for goodness are in one rectangle of at most $C L^2$ sites. These rectangles for a specified list are disjoint in time. Each has a bad site with probability at most $C L^2 l^{-p/8}$. Given the first station, there are at most $22$ choices at each further time. Summing over these choices and the first site proves item 1. For item 2 replace $B$ by $\min(B,l^{1/8})$ and use the upper deviation estimate with $M=\log^2(2+l)$ replaced by $l^{1/8}$. Use \eqref{roughfloor} and the mean upper bound.

For item 3 use the consequence
\begin{equation}\label{blockone}
              \E|G_{B,k}(j)-k f_B(j/k)|\le C k^{1-\rho}
\end{equation}
for some $\rho>0$, uniformly for $0\le j\le k$ and including infinity. Use $\min(B,k^{1/8})$, integrating the deviation estimate for the clipped variable and restoring both clippings in mean by the same estimates as in Lemma~\ref{roughvertex}.

Put $k=\lfloor\sqrt L\rfloor$. Use the interval of times from $L$ to $l-L$, the starting time taken as zero. On it draw lines parallel to the chord at offsets $4k i$ with $|4k i|\le c_I L$, where $c_I$ is small enough for the rounded ends to be reachable from and to the given endpoints. Use consecutive blocks of lengths in $[k,2k]$ on each line with endpoints at the rounded stations. The whole cones between those endpoints stay within $2k+1$ of their line. To ensure disjointness use only even $i$. The concatenated trials on the lines are independent. On a given line the mean absolute deviation of the sum of block scores from $(l-2L)f_B(z)$ is at most
\[
                   C_I l(k^{-\rho}+k^{-1})
\]
by \eqref{blockone} and the common interior Lipschitz bound for $f_B$ from \eqref{roughfloor} and concavity. Thus the probability that no line reaches that target minus twice the bound is at most $2^{-c_I L/k}$. We estimate this event without conditioning on goodness. At good endpoints the two connecting paths then cost at most $2L l^{1/8}$ in negative score. Reducing $\nu$ and taking the stated union proves all three assertions.
\end{proof}


\subsection{Crossing a polynomial range of lengths}

When we use item 1 of Lemma~\ref{lanes} to choose the two ends of an arc of approximate length $l$, require the neighborhood there of radius $8L$ and bound $(l/2)^{1/8}$ on the negative parts. The proof is unchanged with these constants. Thus if the actual length is between $l/2$ and $2l$ we can use item 3 at the actual length.

We use additive scores on a selected path. For maxima take the actual rewards. For sums let $Z_j(x)$ be the partition function from the given initial point to $(x,j)$ and use increments of $\log Z$ along a Gibbs path to the given end. Denote the score of a subarc by $R$. At every subarc with endpoints $A,C$,
\begin{equation}\label{prefixink}
           R\ge G_B(A,C)\,,
       \qquad R\le G_B(A,C)+E
\end{equation}
with an exceptional Gibbs probability for the second inequality at most the number of pairs times $e^{-E}$. Indeed read the path backwards. Given its location at the later cut, the probability of its location at the earlier one is $\exp(G_B(A,C)-R)$. This also gives the bound on a single step. For maxima take $E=0$. This construction was used for the mesh comparison above.

\begin{lemma}\label{polyskip}
Fix $D>10$ and an interior compact interval $I_0$. For $B^8\le n\le B^D$ and large $B$, simultaneously for prescribed pairs in a box of diameter $B^D$, of duration between $B^8$ and $n$ and velocity in $I_0$, the following hold except with probability $C_D e^{-c_D B^{\nu_1}}$ for some $\nu_1>0$.
\begin{enumerate}
 \item Every subarc of length at least $B^8$ of the optimizing path has velocity in a fixed interior compact interval.
 \item Every paid site at time distance at least $2B^8$ from the ends has $\eta>-B$.
\end{enumerate}
Here one can take all optimizers at a maximum and a set of paths of mass at least $1-C_D e^{-c_D B^{\nu_1}}$ for each logarithmic sum.
\end{lemma}
\begin{proof}
Take the simultaneous bounds of Lemma~\ref{lanes} at $B^{1/3}\le l\le B^D$ with the interior intervals specified below. At lengths $l\ge B^8$ the lower bound is valid for all pairs without endpoint tests, reducing $\nu$ to at most $1/8$. Indeed \eqref{finitebias} and the deviation estimate with $M=l^{1/8}$ give this with the same type of exception. Use $E=B^{1/16}$ in \eqref{prefixink} for sums.

Suppose a parent arc of duration $l$ and velocity $z$ in a compact interior interval has the lower estimate. Use any label $m_0$ supporting at $z$, bounded uniformly by concavity. Then for any subarc of duration $h\ge l^{1-\nu/2}$ and velocity $y$ we have
\begin{equation}\label{jumpbound}
              P_B(m_0)-m_0 y-f_B(y)\le C l^{-\nu/2}\,.
\end{equation}
Subtract the upper bounds with the same supporting line on the two complementary arcs from the parent lower bound. On lengths less than $B^{1/3}$ use the bound $C B^{1/3}$ for each of these upper errors. This holds simultaneously in the box except with probability $C_D e^{-c B^{1/3}}$, by exponential Markov along paths and a union over the $2^h$ choices at each length $h$, allowing also $h\log2$. In this application parents have length at least $B^{1/2}/2$. Thus $B^{1/3}\le C l^{1-\nu}$ and the child lengths exceed $B^{1/3}$. Apply the upper bound at the child velocity to obtain \eqref{jumpbound}.

By \eqref{roughfloor} and exclusion of axis contacts, the new velocity is in another fixed compact interior interval. Indeed a failure along a sequence with $y$ tending to an axis would give a finite limiting label supporting there. This argument can be used a bounded number of times, choosing each next interval to contain the preceding one. No lower bound on how quickly the support changes with direction is needed.


For item 1 start from the whole chord and use nested intervals containing the desired subarc. At length $l$ reduce to $\lceil l^{1-\nu/4}\rceil$ or the desired length, whichever is larger. The number of reductions is bounded in terms of $D,\nu$. For item 2 start with the interval of length $\lceil B^8\rceil$ centered to within one step at the site. At each reduction take approximate length
\[
                    \max\{\lceil B^{1/2}\rceil,\lceil l^{1-\nu/4}\rceil\}
\]
until the first term is reached. Center at the same site and move both ends inwards by at most twice the fourth root of the new length to good sites. If the parent length is already at most $2\lceil B^{1/2}\rceil$, stop. Thus these arcs can be nested and contain the paid site strictly inside. Again the number of reductions is bounded. The final lower bound is $-C_D B^{1/2}$, while a reward at most $-B$ gives $R\le -B+C_D B^{1/2}$ by the one-step bound in \eqref{prefixink} and the upper bounds on the rest. This proves the assertion.
\end{proof}

\begin{corollary}\label{powfloor}
On every compact label interval and for every $A>0$,
\begin{equation}\label{presspower}
             0\le P_B(m)-P_\infty(m)\le C_A B^{-A}\,.
\end{equation}
\end{corollary}
\begin{proof}
Take $l=\lfloor B^D\rfloor$ with $D>20+2A$. For a velocity $j/l$ in an interior compact interval compare floors $B$ and $2B$. On the event of Lemma~\ref{polyskip} use the paths there, losing at most $C B^9$ at the two ends and, for sums, at most one more in the logarithm by keeping the indicated mass. Off the event the total loss is at most $l B$. Thus \eqref{finitebias} gives $0\le f_B-f_{2B}\le C_A B^{-A}$ there, extending to intermediate velocities by the common interior Lipschitz bound. Contacts at all the indicated labels lie in such an interval, also for all large floors. Sum on dyadic floors and use \eqref{roughfloor}.
\end{proof}

