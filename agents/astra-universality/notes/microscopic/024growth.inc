
\section{Growth strictly slower than linear}\label{sec:sublinear}

\begin{proposition}\label{growth}
There exist $\eta>0,C<\infty$ such that for $T\geq t$ with $t$ large and with any common cap admissible at $t$,
\begin{equation}\label{grow}
                 S_T\leq C(T/t)^{1-\eta} S_t\,.
\end{equation}
\end{proposition}
\begin{proof}
The proof adapts a division into blocks from \citet[proof of \texttt{tails:finitegrowth}]{U}. Denote by $e_h=\E U_h(0)^-$ the expected loss with a free endpoint. Put
\begin{equation*}
             \B_t=t^\xi+\max_{1\le h\le t}(b_h+e_h)\,,
                 \qquad S_t\leq \B_t\leq 2S_t\,.
\end{equation*}
Dividing $h$ into parts, $U_h(0)$ is bounded in every convex decreasing test with finite expectations by a sum of independent free scores on the parts. Indeed take the best endpoint successively. For sums sample from the free endpoint probabilities successively in each slab. Conditioned on the whole environment, $U_h(0)$ dominates the conditional expectation of the sum by composition and concavity of the logarithm, or by summing the product of the successive free partition functions against these sampling probabilities. Before conditioning the chosen free scores are independent by translation and fresh noise at each step. This proves the test by Jensen. In particular $e_h$ is subadditive. For $b_h$ we have subadditivity except for clocks. For clocks use a division into $j$ parts of lengths at least $l$ large, with total duration $h$. By the reach bound and concatenation, the upper bound by the sum has error at most $C h j e^{-c l}$.

\step{Consequences of linear growth}
It suffices that for some integer $k\geq2$, $\epsilon>0$ and all sufficiently large $n$ one has
\begin{equation*}
                  \B_{kn}\leq k(1-\epsilon)\B_n\,.
\end{equation*}
Indeed iterate with $k(1-\epsilon)>1$ and use monotonicity, as admissibility persists. Suppose this fails. Take $k=2^{2j}\to\infty$, $n$ arbitrarily large compared with $k$, with $\B_{kn}\geq(1-o(1)) k\B_n$ allowing labels and caps to vary. By dividing into $n$-blocks, reserving a last part in $[n,2n]$ when necessary, the reverse bound holds up to $o(k\B_n)$. The last part costs $O(\B_n)$ by \eqref{simpleupper}, and $O(k^2n e^{-cn})$ is negligible. The same argument shows that a duration attaining the maximum in $\B_{kn}$ is asymptotic to $kn$.

Set $s=2^j n$ and $H=\B_s$. For each fixed positive dyadic rational $r$,
\begin{equation*}
              \B_{rs}\sim b_{rs}+e_{rs}\sim r H
            \,,\qquad H\sim 2^j\B_n\,,\qquad s^\xi=o(H)\,.
\end{equation*}
For the upper bound by $(1+o(1))r2^j\B_n$ use the same division. For the lower bound divide the maximizing duration at $kn$ into $rs$-blocks and a last part in $[rs,2rs]$. This costs at most $O_r(2^j \B_n)$ beyond the full blocks and negligible absence errors. The powers of the durations in $\B$ are negligible since $\xi<1$. Thus, after a subsequence on which $e_s/H$ converges to $d\in[0,1/2]$,
\begin{equation}\label{lineargains}
       b_{rs}/H\longrightarrow (1-d)r\,,\qquad
       e_{rs}/H\longrightarrow dr\,.
\end{equation}
Indeed for a fixed dyadic subdivision into equal parts both subadditive bounds must be asymptotic equalities, first on $s$ and then on multiples of the subdivision length. The clock errors vanish in these units.

In fact $S_{rs}\sim(1-d)rH$. To bound the maximum over shorter durations divide them into blocks of length $\delta s$ for a fixed small dyadic $\delta$, allowing a last part shorter than $2\delta s$. Use $\B_{2\delta s}$ for this part, also for durations less than $\delta s$ taken alone. Let $\delta$ decrease to zero. By \eqref{dilate}, $W_{rs}\sim r W_s$. Write $W=W_s$. The second norms of $U_{rs}(0)$ divided by $rH$ have a uniform bound in the limit for each such $r$, by \eqref{charge} and the preferred displacement in \eqref{pointtail}.

\step{Excluding $d=0$}
Suppose $d=0$. Fix a small dyadic $\tau>0$. With probability tending to one a score at least $-o(H)$ occurs to some endpoint at time $(1-\tau)s$, for a deterministic error tending to zero in $H$ units. Indeed use \eqref{lineargains} and the free mean bound, subtracting $\log(1+s)$ for sums. By \eqref{charge} and Proposition~\ref{costwidth}, outside an interval of length $C W$ about a contact displacement the chance of this success is at most $1/2$. Cover that interval by $O(1/\tau)$ translates of the reflected hull of $I_{\tau s}$ by \eqref{widthtrue}. The failure events in these intervals and the exterior are positively associated, since all are decreasing in the favorable order. It follows that on some deterministic translate, allowed to vary with $s$, the success probability tends to one.

Select such an endpoint on success and append the indicated hull displacement to the fixed target of this translate. The added cost in negative mean with the capped convention is at most $C S_{\tau s}$ by \eqref{pointtail}, and an absent clock connection has probability at most $Ce^{-c\tau s}$. This target now passes \eqref{pointprob} at time $s$ with fixed probability and budget $O(H)$. The test forces $|y|\leq Cs$, and $|y|\leq v_0s$ for clocks as in the first paragraph of the proof of Proposition~\ref{tailslow}. Thus the loss to the target on failure of the first test or absence on the last part has expectation $o(H)$ by \eqref{pointtail} and Cauchy--Schwarz. This gives
\begin{equation*}
                   b_s\leq C\tau H+o(H)
\end{equation*}
with $C$ independent of fixed $\tau$, contradicting \eqref{lineargains}.

\step{Excluding $d>0$}
For every fixed positive dyadic rational $r$ we now have
\begin{equation}\label{freeconstant}
                          U_{rs}(0)/H\longrightarrow -dr
                      \quad\text{in first norm.}
\end{equation}
Indeed the negative part test on two successive $rs$-blocks gives asymptotic equality with the sum of the two expectations of the negative parts. Thus every subsequential limit at $rs$ is nonpositive. It has positive expected negative part by \eqref{lineargains} and uniform integrability, so positive probability of a strictly positive value would cause strict loss for the sum of two independent copies. The means therefore converge to $-dr$ in these units. Next use the test $(-dr-x)_+$ on the total in $H$ units, subdividing into $2^i$ equal parts. The total of the independent scores has limiting mean $-dr$ and limiting upper bound $C r^2 2^{-i}$ on its variance in these units, by the second norm bounds. Send $i$ to infinity. The test and the convergence of means prove \eqref{freeconstant}.

For a large fixed integer $q$, with probability tending to one all free scores over duration $qs$ from a given cell of width $W$ are at most $-dqH/2$. Indeed prepend an independent duration $s$ to any successful start as in \eqref{manyfree}, using boundedly many translates, losing at most $2K_* S_s$ with probability bounded below. This contradicts \eqref{freeconstant} at $r=q+1$ if success persists.

Divide the time faces into cells of width $W$ moving at a contact speed. For the transitions $Y_{ij}$ of \eqref{celltrans}, now over a duration $qs$ in units $H$, using open crossings in the undirected case, we have
\begin{equation*}
            \E e^{2\alpha Y_{ij}}\leq C^q e^{-c|i-j|}
\end{equation*}
at some fixed $\alpha>0$. This follows by the proof of \eqref{highslabs} with $q$ successive $s$-slabs, allowing the whole first and last cells. All estimates there hold with $W$ and $H$ by comparability, using $\alpha$ small. Also $Y_{ij}\leq-dq/3$ with probability tending to one uniformly in $i,j$, by the preceding all-start bound, with $\log(CW)/H=o(1)$ for sums. Hence
\begin{equation*}
                \sup_i\sum_j \E e^{\alpha Y_{ij}}\leq e^{-c' q}
\end{equation*}
for large fixed $q$ and then sufficiently large $s$. For $|i-j|\geq C_1q$ sum the exponential bound with $C_1$ large, and for the remaining $O(q)$ terms use Cauchy--Schwarz on the exceptional event.

Iterate this row sum over $N$ blocks as in \eqref{highslabs}, including for undirected steps the disjoint same-face pieces at each block cut with row sum bounded by a constant independent of $q$. This constant is absorbed by choosing $q$ large. For a contact displacement rounded at time $Nqs$ the centered score, on the plane for undirected steps, is then at most $-c''qNH$ with probability tending to one as $N\to\infty$. This contradicts the shape limit at fixed $s,q$.
\end{proof}

