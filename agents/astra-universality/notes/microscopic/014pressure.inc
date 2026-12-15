
\section{The pressure and the shape}\label{sec:pressure}

In the directed rules set
\begin{equation}\label{pside}
       P(m)=\sup_{h\geq1}\frac1h\E\Big(\bigoplus_y
                       [G(0,0;y,h)+my]\Big)\,,
\end{equation}
using integer $h$. This is the mean limit as $h\to\infty$. Indeed the numerator is superadditive by concatenating independent slabs, optimizing greedily in the first one. For a logarithmic sum use the average of the later logarithms with weights proportional to the first partition functions as a lower bound on the logarithm of the weighted average. We use here the elementary consequence of superadditivity obtained by division into equal blocks and a bounded remainder. We check finiteness below. Thus $\E U_h(0)\leq0$. In the three directed rules the concave shape $f$ is the infimum of $P(m)-mv$ over $m$. The pressure is convex, so \eqref{basicK} recovers it. We use the one-sided derivative and support properties of \citet[Appendix C, Section 2, Theorem 1]{Pol}. For each rule the contact interval is the subgradient interval of $P$. We verify the endpoint and uniformity properties used in this assertion.

\subsection{Directed steps}

Let $h$ be a positive integer. For the directed step law the shape extends continuously to $[0,1]$. For $0\leq j\leq h$,
\begin{align}
 \E G(0,0;j,h)&\leq h f(j/h)\,,\label{lshape}\\
 \max_{0\leq j\leq h}|\E G(0,0;j,h)-h f(j/h)|&=o(h)\,.\label{lshape2}
\end{align}
The same assertions hold for the arrival rule. At the two ends $f(i)=\E\eta_i$ for $i=0,1$.

\begin{proof}
First define the mean limits at rational velocities by repetition of prescribed integer displacements. They dominate every finite ratio there by superadditivity and are concave on the rationals by joining blocks in rational proportions. They are bounded below by following a deterministic path and above by a constant since the maximum of $2^h$ path scores has mean at most $Ch$ by \eqref{earlytail}, exponential Markov and the union bound. The logarithmic sum adds at most $h\log2$. For continuity at the ends, a single path has mean the linear interpolation of the two axis means times $h$, and the log moment generating function of its centered score is at most $C\lambda^2 h$ for $0<\lambda<c$. There are at most $\exp(h e(x))$ paths when $x=j/h$, $e(x)=-x\log x-(1-x)\log(1-x)$, by the binomial formula. The excess of the mean per unit time over this interpolation is at most $C\lambda+e(x)/\lambda+e(x)$. First send $x$ to an endpoint and then $\lambda$ to zero. This proves continuity of the extension and uniform convergence near the ends to within arbitrarily small error.

On an interior interval approximate $j/h$ by a fixed finite rational net with mesh $\delta$. Use a block reaching the rational direction nearest to it at the last multiple of the denominator before $(1-C\delta)h$. The rounding and velocity errors permit the remaining steps to reach $j$, by taking $C$ large in terms of the distance of the net to the ends. A prescribed continuation costs $O(\delta h+1)$ in negative mean, with fixed net and sufficiently large $h$. This proves \eqref{lshape2} for the extension and gives \eqref{lshape} by its definition.


For every fixed $p<\infty$ the maximum absolute deviation from the means over these $h+1$ destinations has $p$-norm at most $C_p\sqrt h\log^3(2+h)$. Indeed on clipping at $\pm\log^2(2+h)$ use bounded differences \citep[Theorem 1]{War} on the independent layers, each changing the value by at most $2\log^2(2+h)$, then a union bound and integration. Undoing the clipping costs less than every inverse power in this norm by bounding the error by the sum of tail excesses at the $O(h^2)$ sites. This proves \eqref{pside} is the maximum of the extension plus $mv$, including for the arrival rule by reversal for individual scores. Thus the extension is $f$ by support and continuity.
\end{proof}

Work with labels satisfying
\begin{equation}\label{labelsteps}
                  P(m)>\max(\E\eta_0,m+\E\eta_1)\,.
\end{equation}
This puts all contacts in a compact interior interval, uniformly over compact subsets of this open set since the contact graph is closed. For the logarithmic sum \eqref{labelsteps} always holds. Indeed Jensen's inequality gives the linear interpolation of the axis means plus $e(v)$ as a lower bound for the shape, using $\log\binom hj/h\to e(v)$ when $j/h\to v$. The latter limit follows by evaluating the binomial probabilities of parameter $j/h$ at a mode $j$, where the probability is between $1/(h+1)$ and one.

For maxima, if the reward on the straight path along an axis is nonconstant then no finite label supports that axis. Here are details for axis zero. In $n$ steps ending at station one compare the two paths whose single step to the right comes first or last. The difference of their centered sums divided by $\sqrt n$ converges to a centered normal of variance $2\Var\eta_0$ by the central limit theorem \citep[Theorem 3.4.1]{Dur}, since the interior straight portions have independent rewards on different columns and the bounded number of other terms vanish in second norm. The endpoint conventions differ only in these boundary terms. Thus
\begin{equation*}
       f(1/n)\geq (1-1/n)\E\eta_0+n^{-1}\E\eta_1+c/\sqrt n
\end{equation*}
by taking the maximum and using a fixed positive threshold for the normalized difference. This proves the assertion. Reflect for axis one.

\subsection{Clocks}

For ordinary clocks \eqref{pside} and its dual are $b(-m)$ and $f$ of \citet[Section 2]{BD}. We use only the following preliminary results of that paper.
\begin{enumerate}
\item The number of marks that can be used in an interval of length $h$ from or to a prescribed column has tail bounded by $(3eh/k)^k$ at $k\geq1$ by counting words as in Section 1 there. The farthest one-sided reach is Poisson of mean $h$ by following the successive clocks. Thus connections with prescribed displacement in a compact interior subinterval of $(-1,1)$ times $h$ fail with probability at most $Ce^{-ch}$.
\item The shape is finite on $[-1,1]$. Restrict to labels for which all contacts are interior. This is an open interval containing all supporting labels at interior velocities by Proposition 4.1 there.
\item On compact interior velocity intervals, the score to a specified column differs from $hf(v)$ at its velocity $v$ by at most $C_D\sqrt{h\log(2+h)}$ with failure probability at most $C_D h^{-D}$ for every $D>0$. The analogous free bound holds on compact label intervals as above with center $hP(m)$. These are Proposition 2.3 there. For the upper bound on the free score at all bounded labels use Lemma 2.2 there.
\end{enumerate}
Reversal gives the same individual point bounds for the transposed rule. A free maximum in that rule has the same mean rate, by testing a prescribed contact displacement for the lower bound and using the original free upper bound separately at all $O(h)$ ends followed by the word estimate for farther ones. Hence the mean inequality also holds there by superadditivity.


\subsection{Poisson points}

Let the intensity be $\lambda_0$. The following list bound is the marked form of the estimate at \texttt{bgr:start} of \citet{U}. From a specified start, the probability of visiting $j$ points in time $h$ with energy at most $bj+L$ is at most
\begin{equation}\label{wordpoints}
 e^L\big(C h/j\big)^{3j/2}\qquad(L\geq0,\ j\geq1)\,.
\end{equation}
Indeed bound the expected number of ordered lists by integrating the indicator against $\lambda_0^j$ times Lebesgue measure on space and ordered times. This factorial moment formula follows from \citet[Corollary 4.10]{LP}. Bound the indicator by $e^{bj+L}$ times the exponential of minus the minimum energy up to the last visit. The position integrals give $\prod_{i=1}^j\sqrt{2\pi(t_i-t_{i-1})}$ for visit times $t_i$ and initial time $t_0$. Use the arithmetic-geometric mean and time volume $h^j/j!$.

At zero label a free optimizer or a bridge with both ends at zero can use the horizontal trial. Thus all competitive lists have length with tail at most $Ce^{-cj}$ at $j\geq C h+1$, and their ranges are at most $\sqrt{2bhj}$ for length $j$. Maxima are attained, with straight links between used points. For a free optimizer the last segment can be taken horizontal. On compact endpoint sets off the time diagonal simultaneous attainment follows by the same estimate on an enlarged interval. Extend both ends by straight links to fixed exterior positions and times using one unit of time or more, and bound the energy allowance by the straight trial and these attachments. All relevant lists therefore belong to a finite random box. This argument also proves measurability by finite optimization and exhaustion. At fixed cuts without atoms the kernel is locally the maximum of finitely many continuous functions of the positions. At fixed endpoints or with one end free, the maximizing list is almost surely unique. Condition on the times and marks in a finite box and vary the position of one point belonging to just one of two lists. The two scores agree for at most two positions since at least one adjacent segment ends at another prescribed position. Exhaust the boxes.

Let $g=\lim_{h\to\infty}h^{-1}\E G(0,0;0,h)$, using integer times first. The limit exists by concatenation, is finite by \eqref{wordpoints}, and is strictly positive by the trial visiting one point of positive reward near the middle of the straight chord. It equals $P(0)$. Indeed for a fixed positive integer $h$ concatenate $k$ successive free optima of duration $h$. Their displacements are independent and identically distributed with mean zero by symmetry and finite variance by the list bound. Returning to zero over another $\lceil\sqrt k\rceil$ units costs $O_h(\sqrt k)$ in mean. Divide by $kh$ and let $k$ increase. The reverse bound follows by the prescribed trial.

The shear adding $m$ times elapsed time to all positions preserves the Poisson law. Expanding the energy therefore gives
\begin{equation*}
     P(m)=g+m^2/2\,,\qquad f(v)=g-v^2/2\,,\qquad
     \psi_m(v)=(m-v)^2/2\,.
\end{equation*}
All real labels are allowed. In particular in the frame moving with speed $m$ the full centered process has the zero label law. At each of the two prescribed and free trials at zero label the centered value divided by $h$ tends to zero in first norm. For the negative part, use successive independent fixed-duration returns and the law of large numbers in first norm, letting the fixed duration increase afterwards and waiting in the remainder. The positive part then follows by the mean bounds. The limits at noninteger times follow by waiting at either end and comparing with neighboring integer times.

