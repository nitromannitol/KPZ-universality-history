
\section{A preliminary bound from passage times}\label{sec:rough}
For each slope $d$, let $I_d=-\partial b(d)$ be the negative of the interval of subgradients. This is the set of velocities in contact with the line $b(d)+dv$. We justify this description below. For missing connections to prescribed points use $\capK_t=\max(K_t,-1-t^2)$ when taking moments.

\begin{lemma}\label{hitting}
Start the rule \eqref{rule} from a single finite height at the origin, with all other heights $-\infty$. For a deterministic target $q_i\in\R\cup\{+\infty\}$ finite somewhere let $\tau$ be the first time some height reaches its target, with missing heights excluded. If $m=\E\tau$, then
\begin{equation}\label{inverse}
 \Var \tau\leq m\,,\qquad
 \PP\{|\tau-m|\geq r\}\leq 2\exp\left(-\frac{r^2}{4(m+r)}\right)
 \quad(r>0)\,.
\end{equation}
\end{lemma}
\begin{proof}
Work first in a finite interval of columns containing the start and one finite target. Following a fixed route there and earning sufficiently many stays bounds $\tau$ by a sum of finitely many exponential waiting times. Write $v(h)$ for the mean remaining time. Until hitting, the numbers $p_i=v(h)-v(F_i h)$ are nonnegative by monotonicity and sum to one by conditioning on the first clock. In particular, for the conditional mean
\begin{equation*}
 M_s=s\wedge\tau+v(H(s\wedge\tau))\,,
\end{equation*}
the jumps are bounded even for unbounded jumps of height. Between jumps before hitting, $M$ has derivative one. For fixed $s$, integration of the derivative of $(M-m)^2$ between the marks and Poisson insertion at its jumps gives
\begin{equation*}
 \E(M_s-m)^2=\E\int_0^{s\wedge\tau}\sum_i p_i^2\dd u\leq m\,.
\end{equation*}
Here and for the exponential test the $p_i$ use the state immediately before $u$. Integrands up to a deterministic time are bounded since $v$ is nonincreasing along the path. Fatou gives the variance bound. For $|\theta|\leq1$ do the same with $\exp(\theta(M_s-m)-\theta^2(s\wedge\tau))$. The derivative and jump terms together have multiplier
\begin{equation*}
 -\theta^2+\sum_i(e^{-\theta p_i}-1+\theta p_i)\leq0\,.
\end{equation*}
Hence the mean is at most one. At $s=m+r$ use $\theta=\pm r/(2(m+r))$ for the late and early events respectively. For the late event $M_s\geq m+r$ even at equality, and for the early event $M_s\leq m-r$. On increasing the finite interval the hitting times decrease to the full hitting time by \eqref{word}. The fixed-route bound gives convergence in second moment. Pass the tail inequality with a slightly smaller threshold, then take the indicated threshold.
\end{proof}

The expected free score from one site is superadditive in time by concatenation and independence after a deterministic cut. It is nonnegative by staying and at most $C(1+|d|)t$ by \eqref{word}. Dividing into blocks of a fixed length and a remainder therefore gives
\begin{equation*}
 \lim_{t\to\infty}t^{-1}\E U_t^d(0)=b(d)\,.
\end{equation*}
For one-dimensional convex functions we use the one-sided derivative and supporting-line facts in \citet[Appendix C, Section 2, Theorem 1]{Pol}. The function $b$ is even and convex. It is 1-Lipschitz by using the maximum absolute reachable displacement divided by time, whose mean tends to one by the two Poisson marginals. Staying and the fastest one-sided paths give $b(d)\geq\max(1,|d|+a)$. Thus $a\leq f(v)\leq b(0)$ on $[-1,1]$. The closed concave function $f$ has a supporting slope at each interior velocity, all such slopes bounded on compact interior intervals. By the supporting-line inequalities, $v\in I_d$ exactly when $f(v)=b(d)+dv$. In particular $I_d$ is a nonempty closed interval contained in $[-1,1]$ and $I_d$ moves weakly to the left as $d$ increases.

\begin{lemma}\label{free}
For an integrable stopping time $\sigma$ and a path from zero chosen using the data through $\sigma$, ending at $Z$ with reward $S$ and $\E(|Z|+S)<\infty$,
\begin{equation}\label{stop}
 \E(S-dZ-b(d)\sigma)\leq0\,.
\end{equation}
For $|d|\leq D$, $t,r>0$,
\begin{equation}\label{freeupper}
 \PP\{U_t^d(0)>tb(d)+r\}\leq 2\exp(-c_D r^2/(t+r))\,.
\end{equation}
\end{lemma}
\begin{proof}
If \eqref{stop} fails, repeat the rule independently from the current endpoint using the strong Markov property. By the strong law \citep[Theorem 2.4.1]{Dur}, for $\eps>0$ small, the first $\lfloor(1-\eps)t/\E\sigma\rfloor$ repetitions finish before $t$ and yield score minus spatial cost greater than $(b(d)+c)t$ with probability tending to one for some $c>0$. Waiting preserves this bound. This contradicts the mean limit since $U_t^d(0)\geq0$. The case $\E\sigma=0$ is immediate. For \eqref{freeupper} take the first hit of $tb(d)+r+di$ at some $i$. The time is at most the waiting time to earn $\lceil tb(d)+r\rceil$ at zero. The position and reward have finite moments by this exponential tail and \eqref{word}, splitting according to integer upper bounds on the time. Thus the mean hitting time is at least $t+r/b(d)$ by \eqref{stop}. Use the early bound of \eqref{inverse}, whose exponent $(m-t)^2/(4(2m-t))$ increases for $m\geq t$.
\end{proof}

By \eqref{freeupper} and the mean limit, $U_t^d(0)/t\to b(d)$ in first norm. At a differentiability point of $b$ the displacement of every maximizing path divided by $t$ tends in probability to $-b'(d)$ by testing at $d\pm\eta$ and letting $\eta$ decrease to zero. Thus for either end $\gamma$ of $I_d$ and each $\eps>0$, with probability tending to one some path has displacement within $\eps t$ of $\gamma t$ and centered score at least $-\eps t$. Indeed use a nearby differentiability point on the appropriate side, where the derivative approximates the corresponding one-sided derivative. This observation includes endpoint speeds one and minus one. It does not prescribe an exact station at these speeds.

\begin{proposition}\label{rough}
Fix $D>0$ and let $t\geq2$. For displacements $z$ with $|z|<t$, $v=z/t$, suppose
\begin{equation}\label{margin}
 \min_{\pm}\{b(\pm D)\pm Dv\}\geq \min_{|d|\leq D}(b(d)+dv)+t^{-1/4}\,.
\end{equation}
Then
\begin{equation}\label{roughmean}
 |\E\capK_t(0,z)-tf(v)|\leq C_D\sqrt{t\log(2+t)}\,,
 \qquad
 \PP\{|K_t(0,z)-tf(v)|>C_{D,m}\sqrt{t\log(2+t)}\}
 \leq C_{D,m}t^{-m}\,,
\end{equation}
for each $m\geq1$. These conclusions hold on every compact interval of interior velocities by choosing $D$ large. There, at thresholds $Cr$ for $\sqrt{t\log(2+t)}\leq r\leq t$, the probability is at most $C e^{-cr^2/t}$. The same conclusions for $U_t^d(0)$ centered by $tb(d)$ hold when $I_d$ meets a fixed compact interior interval and $|d|\leq D$.
\end{proposition}
\begin{proof}
\step{A large score in a block}
Fix $|d|\leq D$. For duration $l\geq2$ split starting stations into consecutive intervals $[kl,(k+1)l)$. Let $X_k$ be the maximum centered score over starts there and arbitrary ends. By \eqref{freeupper} and a union bound, $\|X_k^+\|_{\exp}\leq C_D\sqrt{l\log(2+l)}$. For some $k$ we have
\begin{equation}\label{highcell}
 \PP\{X_k\geq-C_1\sqrt{l\log(2+l)}\}\geq c_1\,,
\end{equation}
for $C_1,c_1$ independent of $d,l$. Indeed in $m$ successive slabs of duration $l$ every path from zero uses at most $Cml$ marks except on an event of probability tending to zero by \eqref{word}. The sum of absolute changes of the interval index is at most $(C+1)m$, so there are at most $e^{C_0 m}$ possible index lists by recording signs and a weak composition. For each fixed list the $m$ variables in the different slabs are independent. By exponential Markov and a union bound, with probability tending to one every list has sum of positive parts at most $C_2m\sqrt{l\log(2+l)}$. If \eqref{highcell} failed for all $k$, then, with $2e^{C_0}\sqrt{c_1}<1$, no list would meet its threshold on half the slabs with probability tending to one. Taking $C_1>2C_2$ contradicts convergence in probability of the free score per time to $b(d)$ as $m\to\infty$ at fixed $l$.

\step{Approximation on an interval reaching close to speed one}
Put $s_t=\sqrt{t\log(2+t)}$. Use
\begin{equation*}
 J_t=\{z\in\Z:|z|\leq t-C_3s_t\}\,,
\end{equation*}
with $C_3$ so large that each prescribed route there, also with either endpoint displaced by one, exists with probability at least $1-t^{-100}$ for all large $t$. Use the Poisson tail by exponential Markov. Conversely, in \eqref{highcell} all trials have $|z|\leq l+C_4s_l$ except with probability $o(1)$ by the same bound summed over starts. Translation and a union bound give a prescribed displacement in this range with probability at least $c/l^2$ of earning $lb(d)+dz-C_1s_l$ from zero. For this level at that displacement the mean hitting time is at most $l+C_5s_l$ by \eqref{inverse}. It is at most $C l$ to begin with, by moving there along a fixed route and staying. Hence at duration $l+C_6s_l$ the score reaches this level with probability $1-O(l^{-10})$ by \eqref{inverse}. Choose $l=t-C_7s_t$ for $C_7>C_3+C_4+C_6+1$. Then $z\in J_t$ and
\begin{equation}\label{coarsedual}
 \left|\max_{z\in J_t}\{\E\capK_t(0,z)-dz\}-tb(d)\right|\leq C_D s_t\,.
\end{equation}
The upper bound uses $\E U_t^d(0)\leq tb(d)$ and the fact that an absent-route cap cannot raise the maximum above $U_t^d(0)\geq0$ for large $t$.

\step{Recover prescribed displacements}
The expected capped scores on $J_t$ have second differences at most $C t^{-40}$ by \eqref{monge} at starts $0,1$ and ends $z,z+1$, using the route probabilities, \eqref{word} and Cauchy--Schwarz. Subtract $C t^{-40} z^2$ and interpolate linearly to get a concave function there, preserving \eqref{coarsedual} with a larger constant. For $v$ in \eqref{margin} the minimum of the adjusted left support function plus $dtv$ over $[-D,D]$ lies in the interior, since $t^{3/4}\gg s_t$. Indeed the constrained minimum in \eqref{margin} is attained strictly inside and hence equals $f(v)$ by convexity. The two extreme maximizing grid displacements at an interior minimum bracket $tv$, by the one-sided slopes of the maximum of affine functions. The interpolated value at $tv$ thus equals that dual minimum by concavity. This proves the mean assertion.

Take a minimizing slope, of absolute value at most $D$. The upper bound \eqref{freeupper} and the mean estimate give $\E(tf(v)-\capK_t(0,z))^+\leq C_Ds_t$. Hence a level $tf(v)-C'_D s_t$ is reached by time $t$ with probability at least $1/2$ for large $t$. Its mean hitting time is at most $t+C_D''\sqrt t$ by \eqref{inverse}. To obtain a high probability lower bound at time $t$, repeat this argument at $t'=t-C_m s_t$ with the same $z$. The dual argument there still works with half the margin. Indeed the competitor for the dual problem at $t$ uses a bounded slope, the two end gaps change by $O_D(t-t')$ in score, and strict gaps confine the minimizers at both times. In fact $1-|v|\geq t^{-1/4}/(2D)$ since $b$ is 1-Lipschitz, by comparing the minimizing slope with $-D$ for $v\geq0$ and $D$ for $v<0$. Hence $|z|<t'$. The levels differ by $O_{D,m}(s_t)$ by the same bounded slopes. Apply \eqref{inverse} to the earlier level at time $t$. For a fixed compact interior interval one can use $t'=t-cr$ for all $s_t\leq r\leq t$, keeping the velocities in a slightly larger compact, and use \eqref{inverse} with constants absorbing $r=O(s_t)$. The positive tail always follows from \eqref{freeupper}. For $U_t^d$ test a nearest integer displacement to a contact times $t$, using bounded slopes on a slightly larger compact, and apply \eqref{freeupper} for the upper bound.
\end{proof}
