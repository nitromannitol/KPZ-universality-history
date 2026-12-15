
\section{Spatial increments before the scale is known}\label{sec:shift}
Hereafter slope estimates are uniform on each compact subinterval $P\subset\bD$ and velocity estimates on each compact $V\subset(-1,1)$. Use a slightly larger such interval whenever a fixed margin is needed. A bound written $L_N$ means $C(\log N)^C$ for all large $N$, where the fixed exponent can increase in successive estimates. In iterations with a growing number of steps we display the dependence. For this section and the next, \textbf{high probability} means failure probability at most $\exp(-(\log N)^2)$ for all large $N$. All the assertions hold with every fixed power in place of two by increasing the fixed logarithmic powers.

\begin{proposition}\label{preinc}
For each fixed $B\geq1$, with high probability, for $0\leq s\leq t\leq N^B$, $|x|,|y|\leq N^B$, $d\in P$ simultaneously,
\begin{equation}\label{logincrement}
 |H^d_{s,t}(x)-H^d_{s,t}(y)-d(x-y)|+
 |U^d_{s,t}(x)-U^d_{s,t}(y)|\leq L_N\sqrt{|x-y|}\,.
\end{equation}
The same holds for the transposed rule, including one-sided values at clock times.
\end{proposition}

\begin{proof}
\step{Compare two separations}
Use the ordinary rule at fixed slope $d$. Write $D_k=H_T^d(k)-H_T^d(0)-dk$ at a fixed horizon $T$. We claim that with $\Phi(x)=x^{2p}$ for each integer $p\geq1$ and $k\geq1$,
\begin{equation}\label{incmoment}
 0\leq \E\Phi(D_{k+1})-\E\Phi(D_k)
 \leq C p^2 \sum_{\pm}\E\left[G_\pm^2(|D_k|+G_\pm)^{2p-2}\right]\,.
\end{equation}
To define the two variables, choose one maximizing path to $k$ and one to zero. For $G_+$ take the maximum, along the path to $k$, of the positive part of $h_i-h_{i+1}+d$ for its current station $i$ and the current height vector $h$. For $G_-$ use $h_i-h_{i-1}-d$ along the path to zero. Include the states on both sides of marks. These choices are independent of the prices introduced next.

Give endpoint zero price zero and endpoint $k$ price $\lambda$. At a cut let $g_i$ be the best suffix score from $i$ including the endpoint price, with label L or R according to the preferred endpoint. Ignore starts with neither endpoint reachable. Outside finitely many $\lambda$ for the realization the labels are strict on all cuts, and L stations precede R stations by \eqref{monge}. For $h$ the affine evolution to the cut put $p_i'=h_{i+1}-d$ and
\begin{equation*}
 Z(h,p';g)=\max\{\max_{\rm L}(h_i+g_i),\ \max_{\rm R}(p_i'+g_i)\}\,.
\end{equation*}
At the initial cut $p'=h$. At the final cut $g$ contains only the two prices. Thus the change of the expected value of $Z$ is
\begin{equation}\label{call}
 \E[(D_{k+1}+z)^+-(D_k+z)^+]\,,\qquad z=\lambda+dk\,.
\end{equation}

Pass one mark at $i$. With $h$ just before, $g$ just after and $F_i^*g$ labeled by its best suffix option, set
\begin{equation*}
 P_i=Z(F_i h,F_i p';g)\,,\qquad Q_i=Z(h,p';F_i^*g)\,.
\end{equation*}
By insertion \eqref{call} equals $\int_0^T\E\sum_i(P_i-Q_i)\dd t$ for almost every $\lambda$. Indeed subtract the unchanged $Z(h,p';g)$ separately in the forward and backward differences. A forward update at station $j$ can change an L expression at $j$ or an R expression at $j-1$, never both by the order. Reindex it by $j=i$ for L and $j=i+1$ for R. This gives $P_i$ in the sum. The backward difference gives $Q_i$ without reindexing. All terms have the required integrability by \eqref{word}, using the suffix search and its translate for the possible marks, and the earlier searches from those stations for $h$. For the latter one may first bound the radius and then take a union over the corresponding deterministic interval, since one can wait to time $T$.

In $P_i$ a predecessor can use each suffix option with the prefix of its label. In $Q_i$ it can only use the preferred option. Thus $P_i\geq Q_i$. Bound the excess by the sum of the positive excesses of the L and R terms of $P_i$ separately. For the L excess undo insertion. The L expression uses the ordinary profile. For fixed lag let $\mathcal A,\mathcal B$ be the best ordinary totals restricted by the current L and R labels. As the cut moves backwards both are nonincreasing. Indeed the best suffix selection discards options at each predecessor but preserves the ordinary maximum
\begin{equation*}
 M=\max(H_T^d(0),H_T^d(k)+\lambda)\,.
\end{equation*}
The L excess requires a strict drop of $\mathcal A$ since $Q_i$ dominates its older value. Then $\lambda>\lambda_*=H_T^d(0)-H_T^d(k)$, up to ties. The chosen path to $k$ realizes $M$ and has label R at every cut. Hence $Q_i\geq M-G_+$. The excess is bounded by the length of
\begin{equation*}
 [M-\mathcal A_{\rm newer}, M-\mathcal A_{\rm older})\cap[0,G_+)\,.
\end{equation*}
These intervals are disjoint for successive marks and start at least at $\lambda-\lambda_*$. For the R excess, before undoing insertion use $p_i'=H_t^d(i)$ and $h_i=H_t^d(i-1)+d$ at the earlier cut. This preserves their joint law by translation independently of $g$. The same proof now uses the ordinary right total, $G_-$ and $\lambda_*-\lambda$.

Multiply \eqref{call} by $\Phi''(-z)$ and integrate in $z$. Each $D_k$ has mean zero, so in each term subtract $z^++D_k\ind_{\{z>0\}}$. The nonnegative remainder integrates with this weight to $\Phi(D_k)$ by the second order integral formula. The disjoint intervals contribute only at $|z+D_k|\leq G_\pm$, with total integrated length at most $G_\pm^2/2$ in the respective ordinary sample. This proves \eqref{incmoment}.

\step{High moments and simultaneous versions}
Take $p=\lceil(\log N)^7\rceil$ first and $T\leq N^B$. There is $b_N=(\log N)^{C_1}$ bounding $\|G_\pm\|_{2p}$ and $\|D_1\|_{2p}$. Indeed use Corollary~\ref{neighbors} in a window of size $C N^B$ at the relevant endpoint with $L=(\log N)^{120}$. On its exception, or on leaving the window, apply Cauchy--Schwarz with the $4p$ moments, of norm at most polynomial in $N$ by the factorial estimate for the searches above. The factor $\exp(-c(\log N)^{12}/(4p))$ absorbs this polynomial. Writing $a_k=\|D_k\|_{2p}$, we get
\begin{equation*}
 a_{k+1}^{2p}\leq a_k^{2p}+C p^2 b_N^2(a_k+b_N)^{2p-2}\,,
\end{equation*}
by H\"older. If $a_k\geq p b_N$, then $(1+b_N/a_k)^{2p-2}\leq e^2$ and the tangent inequality for the $p$th power gives $a_{k+1}^2\leq a_k^2+C p b_N^2$. Otherwise $a_{k+1}\leq C p b_N$. Thus $a_k\leq C p b_N\sqrt k$.

Markov at twice this norm proves the assertion with failure at most $\exp(-(\log N)^6)$ on a polynomial grid of slopes and integer times. To vary either time by one, use the uniform word length bound $L_N$ on all unit slabs in an enlarged polynomial box. At the first end the evolved line then differs from the original by at most $L_N$ there, so use order and invariance under constant shifts. At the other end use the estimate on the earlier integer cut within $L_N$ columns of the endpoint, and the word bound. The same reasoning covers durations below two, including one-sided limits. On a box of radius $C N^B$ a slope grid of step $N^{-3B-10}$ suffices by \eqref{word} and bounded displacement on the enlarged box. Time reversal, \eqref{adjoint} and the identity $SF_i=F_i^*S$ give the other three estimates, since taking neighboring maxima preserves a uniform bound on increments at equal displacements after affine subtraction. Increasing the powers in $p,L$ gives the other failure exponents.
\end{proof}
