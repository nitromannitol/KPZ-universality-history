
\subsection{Disjointness near a prescribed point}

Write $s_i$ for the nearest row to $t_P-t_i/3$. At each $s_i$ take the window within moving distance $D_4 w_i$ of $x_P$. These windows and times are deterministic here. On the interval $[s_i,s_j]$, $i<j$, test for two disjoint paths in the following sense. For some ordered pair of starts in the first window and ordered pair of ends in the last, the score of \emph{all} disjoint pairs with these ends is within $D_5 h_j$ of the sum of the two separate values. Use either end convention. In particular this event uses only the strictly interior rows.
 
\begin{lemma}\label{annularpair}
For fixed $D_4,D_5$ and any $p>0$, the test has probability at most $p$ when $j-i=m_0$ is a sufficiently large fixed integer and $h_j$ is sufficiently large after $m_0$.
\end{lemma}
\begin{proof}
First we may use the extreme stations of the two windows. For sums write $Z_{kl}$ for the two-by-two matrix of partition functions for any ordered choice. Dividing the total weight of disjoint pairs by $Z_{11}Z_{22}$ gives
\[
                            1-\frac{Z_{12}Z_{21}}{Z_{11}Z_{22}}
\]
by first-meeting exchange. By ordering this increases when either interval of stations expands. The same normalized comparison holds for maxima by using rewards multiplied by a positive integer $b$, taking the logarithm of the disjoint fraction divided by $b$, and letting $b$ tend to infinity in this finite graph. Thus optimizing ties do not require an assumption on the law.


Use these fixed extremes and $D_s$ in this shorter experiment. Let $M_0$ be large independently of $m_0$. Except with probability $o_{M_0}(1)$, the normalized pair score outside moving distance $M_0 w_i$ of $x_P$ at any time is at most $-M_0^{1/2} h_i$. Indeed the extreme fixed scores have tight negative parts in units $h_i$ by \eqref{meanangle}, \eqref{smallangle} and Lemma~\ref{onehole}. Bound the paths leaving the interval by \eqref{fifthcharge}, keeping the diameter penalty and using \eqref{weakquad}; here $D_4$ is fixed before $M_0$. The estimates are uniform in $j-i\ge1$ once $h_j$ is large.

Starting with allowance $M_0$ at $i$, use the fits and the contraction of Lemma~\ref{contractpair} on $i\le k<j$. Require no large sites for a good step and use $M_0$ as minimum allowance. The proof there works with the terminal point of each path as the specified point. Indeed at the first step use the whole interval of length at least $.3 t_i$, and subsequently use the cut $.9 t_k$ to the left and the terminal on the right. There is no exceptional site. The terminal offset of at most $D_4 w_j$ is absorbed in the displacement test with factor $1/4$ by taking $M_0\ge10D_4$. The time distance of the terminal to $t_P$ is at most $t_{k+1}/3+1$. Each good step thus has the same discard bound. On the disjointness test the normalized score remaining after all these restrictions is at least $-(D_5+1)h_j$ for $M_0$ sufficiently large.


The probability of a failed test at $k$ for \emph{any} possible allowance is $o_{M_0}(1)$, uniformly in $k$. Sum \eqref{lightest} and the large-site probabilities over $j'$ from $k$ onwards and over $L=M_0 R^{a\Delta}$, $a\ge0$ integer. Here tests can extend outside the shorter experiment by independent data. At $L=M_0$ include the conditional test of Section~\ref{sec:shell}, with $K$ there replaced by $2M_0^2$ and with $E$ centered at time $t_P-t_k/2$ and moving position $x_P$. Each failure increases $\log_R(L/M_0)$ by two. At most $C_\eta=\lceil 4/\eta_0\rceil+2$ times the number of failures can be good steps taken with $L>M_0$, since the decrease before truncation is at least $\eta_0/2$, and each run that returns to zero needs a failure to start it. Consequently except for an event of probability $o_{M_0}(1)$, at least half the steps are good at $M_0$, by Markov's inequality.

For $i<k<j$ among these last steps take cuts $.2t_k$ either side of the indicated center. Both cuts lie in the fitted interval and in the experiment. On the disjointness test, fixing the four stations of some pairs left by the restrictions costs $O(\log h_k)$ at this level. The upper bound on the intervening pieces proves \eqref{anchorzero}, with $C_0$ absolute since $D_5+1\le M_0^2$. Thus the exterior admits the conditional test of Lemma~\ref{force}. The expected number of such exterior events is bounded independently of $j-i$. Indeed in the fresh sample at most one of the corresponding \eqref{dropD} can occur, since the time intervals are disjoint in increasing order while $M_0^2h_k$ decreases. All constants in Lemma~\ref{force} are uniform once $M_0$ is fixed. Take first $M_0$ large, then $m_0$ large compared to this expectation, to obtain the required probability by Markov's inequality. The event in the statement uses no data outside the specified interval.

There is a local version. We may require both the disjoint paths and their separate competitors to stay inside moving radius $D_6 w_i$ of $x_P$, for a sufficiently large fixed $D_6$. For large $h_j$ all the connections in question are possible in this tube by rounded straight lines. The same reduction to extreme ends holds within it. For either of the extreme pairs, increasing $D_6$ makes the cost of the restriction in its ordinary score at most one except with arbitrarily small probability by the first estimate of the proof, using the diameter penalty for discarded paths. Then disjointness in the tube at loss $D_5 h_j$ requires unrestricted disjointness at loss $(D_5+2)h_j$. Apply the result with this last constant and a decreased probability bound.
\end{proof}


\begin{lemma}\label{intervalsforce}
Consider a deterministic collection of $s$ disjoint intervals of indices $[a,b]\subset[1,N-1]$, totaling $n$ indices, with $t_P$ more than $t_a$ from both outside times for each interval. Fix $q$ individual rewards at arbitrary prescribed values. Consider the following requirements, with the same center $P$ throughout:
\begin{enumerate}
\item On each interval the descent of Section~\ref{sec:twoarms} has $L_k<M R^{\beta_k}$ at $k=a,b$, with a good step at both ends. The tests are those stated before Lemma~\ref{contractpair}. Throughout each interval at most one of the prescribed rewards is large in any tested box.
\item There are pairs at a point of the final cell whose normalized score after \emph{all} the indicated fit restrictions is at least $-2h_N$. The actual point and the family may be different for each interval.
\end{enumerate}
There are constants $C<\infty$, $c>0$ such that the conditional probability of these requirements is at most
\begin{equation}\label{intervalexp}
                            C^{q+s} e^{-c n}\,.
\end{equation}
The estimate also holds, with the constant allowed to depend on a fixed $I$, if we do not use disjointness tests in the first $I$ indices of the entire list. It suffices for this bound that the time groups from the least $a$ through $N$ have independent unfixed data in the tested boxes and on the time blocks used below. For the disjointness test on one of these blocks one may restrict all the paths to a box if all of the ordinary comparison paths used to give a lower bound are also restricted, as detailed below.
\end{lemma}


\begin{proof}
First, except with a bound of the form \eqref{intervalexp}, fewer than $n/(1000 C_\eta)$ failures occur in the intervals. Indeed a failure at $i$ requires a link failure or at least one \emph{unfixed} large site. Test all allowances $L=M R^{d\Delta}$ with $d$ a nonnegative integer. Charge the large site to its group $j$. At each $j$ let $X_j$ be the largest $1+j-i$ among the possible charges, or zero, using only $i$ in the intervals and omitting link charges when \eqref{holesmall} fails. Then
\[
        \PP(X_j\ge r)\le
        C M^{-6}\sum_{\substack{i\ {\rm in\ the\ intervals}\\
                   1+j-i\ge r}} R^{-2(j-i)}\qquad(r\ge1)
\]
by \eqref{lightest} and the single-site union bound in its proof, using $(1+j-i)^{50}\le C R^{\eta_0(j-i)}$. More than one step can be charged to $j$, but at most $X_j$ different indices. The omitted link charges cost at most $Cq$ indices by \eqref{holesmall}. Split the $j$'s into the five independent classes. Summing tails first in $r$, then in $j$, and using H\"older gives, with some fixed $\theta>0$,
\[
                      \E\exp\big(\theta\sum_j X_j\big)
                           \le\exp(C M^{-6} n)\,.
\]
This proves the assertion for large $M$.


On the complement there are at most $n/100+s$ indices of failure or allowance above $M$, by the count used in Lemma~\ref{annularpair}. Consider one interval and any two indices $a\le i<j\le b-1$ of allowance $M$. Then the disjointness test of that lemma holds with $D_4=2M$ and $D_5=C R^3 M^2$ sufficiently large, also in its local version with $D_6>2M$. Indeed the fitted paths lie in the tube on $[s_i,s_j]$ and are disjoint there. If the test fails, fix their four stations at these cuts. Replace the conditional segment aggregate of the two paths by the independent one within the tube, gaining at least $D_5 h_j$. For an upper bound drop all other restrictions except the fit at $b$ and the prescribed stations of the meeting or extra move. The fit at $b$ is unaffected since $s_j<t_P-t_b-1$. The replaced choices, summed even over the four stations, are among the pairs in the second assertion of Lemma~\ref{contractpair}. Indeed after fixing the four stations we bound by the product of the outside sum and the disjoint segment sum, then enlarge the latter and recombine, counting every unrestricted path with its own four stations. Hence the original normalized score is at most $C R^3 M^2 h_b-D_5 h_j$, impossible by item 2. This also proves the assertion for maxima.


Take $m_0$ in Lemma~\ref{annularpair} for these parameters at $p=1/100$. Use blocks $[i,j]$ of length $j-i=m_0$ as just considered, with $i$ in a common residue class modulo $m_0$ throughout. Some choice gives at least $.9 n/m_0-6s$ tests with both allowances $M$, by averaging the count of spoiled endpoints. At most $q$ blocks use prescribed sites in their open intervals. In all the others, for a deterministic choice of the blocks the local disjointness tests are independent. For any residue class there are at most $n/m_0+s$ candidate blocks. Sum the probabilities over all subsets and all $m_0$ choices, obtaining a bound
\[
                    m_0 2^{n/m_0+s}p^{.9 n/m_0-6s-q}\,.
\]
This proves \eqref{intervalexp}. Discarding the first $I$ possible block starts merely decreases the lower bound on the number of tests by at most $I$. The proof uses only the indicated local necessary events, so it applies even if all outside data have been fixed arbitrarily. The comparison of scores in the preceding paragraph did not use any probability bound on that exterior.
\end{proof}

