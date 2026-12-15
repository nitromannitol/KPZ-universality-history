
\subsection{Growth at a quadratic contact}

For the remainder of this section and in Sections~\ref{sec:shell} and~\ref{sec:twoarms} assume just the hypotheses of Lemma~\ref{anglefive}. We give the probability estimates before taking a limit of fields. This will allow their use to bound the ratio $\Gamma(t)$ itself.

\begin{lemma}\label{fivereg}
At a quadratic contact and for $1\le t\le T$,
\begin{equation}\label{fivegrowth}
          c(T/t)^{1/5}\le S_T/S_t\le C(T/t)^{1-\eta}.
\end{equation}
At duration $d\asymp t$ join all pairs of stations in two moving windows of radius $D w(t)$ about the same moving position. For all sufficiently large $t$ the following hold.
\begin{enumerate}
\item The supremum of the absolute centered scores over all these pairs has $L^{2+\nu}$ norm at most $C_D S_t$ for some $\nu>0$.
\item For each fixed $F>0$ the probability that every pair has centered score at least $F S_t$ using paths confined to a moving strip of radius $C_{F,D} w(t)$ is bounded below by $p_{F,D}>0$.
\end{enumerate}
Constants may depend also on the fixed duration ratio bounds. Both claims hold for any single convention for paying the exterior rows.
\end{lemma}
\begin{proof}
The upper bound in \eqref{fivegrowth} is \eqref{grow}. For the reverse bound, first take record times $t$ of $S_t/t^\alpha$ with $\alpha=1/10$ on the positive integers. These tend to infinity since $S_t\ge c t^{1/3}$. We first prove both claims at these times. The proof only needs $S_h\le C(h/t)^\alpha S_t$ for $1\le h\le t$.

\step{One pair}
For any fixed large $L$ let $r$ be the last record of $S_h/h^{\alpha/2}$ up to $\lfloor t/L\rfloor$. Then $r\ge c_L t$. Indeed
\[
             c L^{-(1-\eta)}\le S_{\lfloor t/L\rfloor}/S_t
              \le C (t/(Lr))^{\alpha/2}(r/t)^\alpha.
\]
At these $r$ we have \eqref{shortS} with $\sigma_r$ in place of $r^\xi$. Lemma~\ref{postrial} applies with the changes in the proof of Lemma~\ref{powermark}. Specifically the windows there at height $e S_r$ have the negative mean bound by \eqref{lowpower} for each fixed $e>0$ before taking $e\downarrow0$. For the lists at fixed length first use the ceiling and bonus proving \eqref{fifthcharge}, with \eqref{pathpower} failing with probability tending to zero. Both the trial probability and the constant $c$ in Lemma~\ref{postrial} are uniform over all large records of this kind.

Repeat the positive trial $\lfloor\theta t/r\rfloor$ times independently, with $\theta$ small and fixed, then use one last piece of duration comparable to $t$ to reach the prescribed end. The last piece has moving displacement bounded by $2D w(t)+C\theta(t/r)w(r)$. Its expected negative part is at most
\[
                    C_D S_t+C\theta^2(t/r) S_r .
\]
Indeed in \eqref{meanangle} use $J$ one plus the displacement in $w(t)$ units, with fixed constants independent of $\theta,L$. This is allowed at large $t$ since $r\ge c_L t$. Use also the upper quadratic bound and Lemma~\ref{firstcosts}. By Markov's inequality this cost, doubled, suffices with probability at least $1/2$. The gain from the repetitions is at least $c\theta(t/r) S_r$ on their joint success for $L\ge2/\theta$. Choose $\theta$ sufficiently small first, then $L$ sufficiently large, since $(t/r)S_r\ge c L^\eta S_t$. This proves the positive trial for the prescribed pair at any fixed multiple of $S_t$, with probability bounded below because $t/r$ stays bounded. We have not used confinement on the last piece.

\step{All pairs}
Use the chains in Proposition~\ref{powerchange}, with $w(h)$ in place of $W_h$ up to constant factors, and durations $h$ starting at one. Equivalently use a grid of moving spacing $\lfloor w(h)\rfloor$ rounded to at least one, going to a nearest station. At bounded lengths use a prescribed feasible displacement until the spacing is small compared with the duration. At each length there are at most $C_D t/h$ candidate links. Indeed their starting stations come from the preceding grid, and the total moving displacement is $O_D(w(t))$ since $w(h)/w(t)\le\sqrt{h/t}$ for $h\le t$. Their moving displacements are $O(w(h))$ per link. The same bound with a changed constant applies to the bounded list of middle links by duration comparability. Thus the fixed-link test \eqref{lowpower} applies at cost $C S_h$ by \eqref{meanangle}, using a fixed path and a moment bound for bounded lengths.

Allocate losses $C z S_t(h/t)^{\rho/2}$ for $z\ge1$ with $\rho>0$ sufficiently small. Apply \eqref{lowpower} with base $C S_t(h/t)^\rho$ and multiplier $z(t/h)^{\rho/2}$. The sum of the failure probabilities is at most
\[
             C e^{-c z^\epsilon}
          + C z^{-p(1-\epsilon)} t S_t^{-p}\sum_h(t/h)^{p\rho}
             \le C e^{-c z^\epsilon}+C z^{-p(1-\epsilon)}
\]
for $p=9/2$, $\epsilon=1/10$, $\rho<1/20$, including also the bounded lengths. Together with \eqref{fifthcharge} this proves the moment assertion. For the positive assertion take $z$ fixed large just for the outer chains. Use the one-pair positive trial in the middle for the bounded list there, absorbing the two losses, and use association and independence exactly as in Proposition~\ref{boost}. Apply \eqref{fifthcharge} once over the whole slab to confine all pairs, requesting first one more unit of $S_t$ in the gain. A change of exterior payment convention costs at most the maxima of absolute rewards on two intervals of length $O_D(w(t))$. These have $p$-norm $O_D(w(t)^{1/p})=o(S_t)$, so both conclusions persist.

\step{Projection}
Apply the proof of \eqref{S1} with $m'=m$ at these record times. For the modified scores there use the ceiling $B=L(t)^{1/2}S_t$ and a small fixed diameter bonus as in Proposition~\ref{powerchange}, where $L(t)$ is from \eqref{fiveheight}. The upper excess correction is bounded by $C\lfloor T/t\rfloor B$ with failure $o_t(1)$ uniformly in $T\ge t$, by \eqref{pathpower} with the cell probability factor in the proof of \eqref{fifthcharge}. This gives the fraction of passing crossings used there. The new all-pairs trial is increasing and uses only data in the indicated strip. The same replacement and second moment argument gives
\[
          T/t\le C \sqrt{(T/t)(S_T/S_t)}(S_T/S_t)^2 .
\]
This gives the lower bound of \eqref{fivegrowth} at records. For arbitrary large $t$, take the last such record $r\le t$. Use $S_t/S_r\le (t/r)^\alpha$ and $\alpha<1/5$. This proves \eqref{fivegrowth}, changing constants for bounded lengths and interpolation. The two claims now hold at all large times by the same argument.
\end{proof}

