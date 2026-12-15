
\section{Changes of label with power tails}\label{sec:powerlabels}

\begin{proposition}\label{powerchange}
Under \eqref{tailpower} with the same choice \eqref{betareg}, Proposition~\ref{longproject}, Lemma~\ref{forwards} and Proposition~\ref{gradient} hold on the original law. At retained times item 2 of Proposition~\ref{boost} holds as well.
\end{proposition}
\begin{proof}
Use the chains of Proposition~\ref{boost} for item 2, starting with $d_0=1$. Increase fixed constants at bounded lengths to have a nonzero integer grid spacing, using one preferred displacement if necessary. With a possibly smaller $\kappa>0$, \eqref{geosum} holds down to one by monotonicity and \eqref{ratios}. On each link of length $d$ use as base threshold
\[
                     C s(d/t)^\rho
\]
with $0<\rho<\kappa/2$. This dominates the required multiple of $S_d$. Test the unrestricted link at a loss of $z(t/d)^{\rho/2}$ times this threshold. The sum of losses on one chain is at most $C z s$. By \eqref{lowpower} the total failure probability over the links is bounded by
\[
       C e^{-c z^{\epsilon}}+
       C z^{-p(1-\epsilon)}\sum_d(t/d)d s^{-p}(t/d)^{p\rho}
       \le C e^{-c z^\epsilon}+o_t(1)
\]
for $\rho$ small by $\beta p>1$. For bounded lengths use any fixed path and the $p$ moment in the same estimate. There are $O_D(t/d)$ tests at each length, including the first by $w\le Ct$. The middle connections have the required joint probability by Corollary~\ref{regular} and association as before. After joining we can confine \emph{all} pairs in one strip using \eqref{chargepower} on the whole duration, by first increasing the desired gain by $s$ and taking the strip sufficiently wide. This proves item 2.

To prove Proposition~\ref{longproject} we need to check the modified total for the three crossing tests at $m'$. Work in the primed frame with $w'=W'_t$, $s'=S'_t$ and use the ceiling $B=s't^{-\epsilon_0}$ for some small fixed $\epsilon_0$. For each pair of cut stations let $\widetilde R$ be the corresponding clipped aggregate with a bonus $\lambda s'$ times the diameter in $w'$ units added on each path, with small fixed $\lambda>0$. Then the modified total with $\widetilde R$ in place of $R$ satisfies the same high-probability bound, by \eqref{celltrans} as justified in the proof of Proposition~\ref{powerstrip}. This argument works for slab lengths in $[t,2t]$ by comparability. Write $g(x)=x+\epsilon x^+$ for the score modification and let $R$ be the true aggregate. Then
\[
   g(R)\le g(\widetilde R)+
          \max_{\text{paths between the cut stations}}
            ((1+\epsilon)\cdot\text{sum of upper excesses}
                         -\lambda s'\cdot\text{diameter})\,.
\]
Indeed $R-\widetilde R$ is bounded above by the maximum of the excess less the bonus, and $g$ is increasing with slopes in $[1,1+\epsilon]$. The diameter is still in $w'$ units. Sum by using the maximizing path for this correction in every slab, retaining the negative corrections too.

Apply \eqref{pathpower} with $l=u=q_0$ to the resulting concatenation. For the different slab lengths use cells of duration $t$, since each individual slab meets at most three such layers of cells. The total correction is at most $C q_0 B$ outside probability $O(t^{-\chi})$. The argument then applies before the final aggregation over station lists. This proves the needed bound. All other steps use \eqref{chargepower}, the second moments and the joint test just proved. Finally Lemma~\ref{forwards} works as written since $\beta<1/3$. In particular $\beta$ still gives \eqref{negligible} in its contradiction argument. The proof of Proposition~\ref{gradient} is unchanged.
\end{proof}

