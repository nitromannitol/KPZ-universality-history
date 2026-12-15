
\subsection{Walks from affine initial prices}

Write $H_s(x)$ for the ordinary minimum stopped at height $s\leq T$ in a strip with upper row $s$, with $H_0(x)=ex$. In particular $H_T(x)=H_x$ in the earlier notation. In what follows, writing $N_*$ for a small factor in estimates at $n$ will mean the following. Each estimate holds with $N_*=n^\eta$ for every fixed $\eta>0$, with rapid error, on the polynomial lists under discussion. In deductions involving a fixed positive power of $N_*$, we start with a sufficiently small $\eta$ so the resulting power is as small as required.

\begin{lemma}\label{uwalk}
For integer $k\geq1$ in the box we have
\begin{equation}\label{ufmod}
 |H_s(x+k)-H_s(x)-ek|\leq N_*\sqrt{k}\,.
\end{equation}
For an ordinary walk losing at most $u$ against the optimum at its terminal, the bound \eqref{uvisit} holds. At each visit $(x,s)$ the prefix price differs from $H_s(x)$ by at most $N_*(1+u)$. On a portion of positive height gain $h$ at least a fixed power of $n$, with $u\leq C A_h$, the moving displacement and absolute centered score are at most $N_* w_h$ and $N_* A_h$ respectively. The displacement bound applies also to the oscillation over $h$ consecutive levels under the same loss condition.
\end{lemma}

\begin{proof}
We follow the argument for affine launch in Section F13.2. In \eqref{ufmod} take $\eta$ small. Use horizontal trials at $k<n^\eta$. At $s<n^{\eta/8}$ use the vertical trial and \eqref{upricecone} to bound $|H_s(x)-ex|$ by $C(B+1)(s+n^{\eta/8})$ with rapid error. In the remaining ranges choose a dyadic height $U$ with $w_U\asymp k$ as in Lemma~\ref{upropagate}. If $s\leq U n^\beta$ for small fixed $\beta>0$, then
\begin{equation*}
 |H_s(x)-ex+s b(d)|\leq C n^{\eta/2} A_s\,,
\end{equation*}
with rapid error by \eqref{udiam} from the terminal and an open trial of displacement $j_s$ with \eqref{ulow}. The same holds at $x+k$. Use $A_s\leq C n^{\beta/2}\sqrt k$ by \eqref{uratio} and \eqref{uallvar}.

When $s>U n^\beta$, compare with the two stationary potentials with labels $d\pm c/\sqrt k$ at small fixed $c$. By \eqref{useparate} and its proof the speeds shift oppositely by at least $c'k/U$ and all widths at $s$ are at most $C k(s/U)^{1-\kappa}$. Thus $c's k/U$ dominates $k$ and $n^{\beta'}$ times all three widths, for sufficiently small $\beta'>0$. The finite launch is within this latter tolerance of its predicted station by \eqref{udiam} and \eqref{ulow}, and the two ray hits by (M8.24) as proved in Section~\ref{sec:ureg}. All transitions to rapid errors use sufficiently high moments. The ordered intersections of (M6.6) therefore occur for the two comparisons. Indeed the last visits to the upper row before the first lower hits change station by at most $n^{\beta'}$ by Lemma~\ref{useam} and the ray cone test, taking $\beta'<\eta/4$. From the upper row to the common vertex on a ray we may use a horizontal join to its last upper contact and then the ray at extra cost at most $B n^{\beta'}$. Thus the two negatives of the stationary increments bracket the price difference to this error. Use \eqref{uallvar} at the two labels and the additional centering error $c\sqrt k$ to obtain \eqref{ufmod}.

For the return bound, erase loops when estimating the launch offset by \eqref{upricecone}. The whole diameter is $O(T+n^{\nu/4}+u)$ by \eqref{longcheap}, comparison to the affine trial and application of the length test to an erased part between extreme visits, with the same bound for shorter durations in place of $T$ by the preceding trials. Thus the whole speed is bounded if the height exceeds $n^{\nu/3}(1+u)$. Use \eqref{uvisit} in that case and the direct total cost estimate otherwise. At a visit on row $s$, remove the return from the first hit and join back along that row. Conversely a better capped prefix can replace the actual prefix. This bounds the difference of the prefix price and $H_s(x)$ by $N_*(1+u)$.

Now consider a portion of height $h$ as in the lemma with moving displacement $z w_h$. Compare the upper arrival with a link from the station on the lower row giving displacement $j_h$. Its lower score costs at most $N_* A_h$ by \eqref{ulow}. The two prefix comparisons and \eqref{ufmod} on the lower row give the lower bound
\begin{equation*}
 R\geq - C N_* A_h(1+\sqrt{|z|})\,.
\end{equation*}
Use \eqref{ucenter} and $A_h^2\asymp w_h$. By the return bound this portion stays within $2h$ levels. Thus \eqref{upiece} gives $R\leq A_h(C N_*-c|z|)$ by using a deterministic interval of length $2h$ about the portion and the moving origin of the first vertex, with a union over possible starts and intervals. This proves both estimates after reducing the initial exponent. Compare each visit to the farther end of a level interval for the oscillation bound. The direction of these comparisons agrees with the path order since $N_*(1+u)=o(h)$. At durations $h$ and displacements at most $N_* w_h$ in moving coordinates, the corresponding links also have scores of modulus at most $N_*' A_h$ with an arbitrarily small resulting exponent by \eqref{uallends}.
\end{proof}

