\subsection{Uniform control of the label}

\begin{proposition}\label{floorgradient}
On the compact label intervals specified above, \eqref{holgrad} holds with common constants for $B\in[B_0,\infty]$.
\end{proposition}
\begin{proof}
We first use only the argument leading to \eqref{aglob}, with a finite floor fixed during the argument. Here are the details of uniformity. At size $H\to\infty$ we can use $B=o(H^\xi)$ for \eqref{charge}, \eqref{pointtail}, \eqref{volume} and \eqref{grow}, and in Proposition~\ref{mark} this suffices at the first size. The following list checks the uses of the reward law.
\begin{enumerate}
\item In Section~\ref{sec:initial}, $S_H=o(H)$ and the concentration for contact localization are uniform by \eqref{blockone} and the layer bound for large $H$ at these floors. In the assertion on $S_H$, use \eqref{blockone} itself for all smaller sizes with the common bound on the first moment. To round a contact use the common interior Lipschitz bound. Preferred continuations, the two axis trials and the one-step mean errors need only bounded first moments. All upper tests use the unchanged upper exponential bound. 
\item In \eqref{pointtail} and Lemma~\ref{windowtail} the lower bound on each reward now holds deterministically with room to spare, even with threshold $\epsilon H^\xi$ for fixed $\epsilon>0$. This removes both the exceptional-jump and the large-$u$ estimates in that argument.
\item For \eqref{volume} in logarithmic sums we need only the \emph{count} of visits outside a fixed reward interval. Its expectation is at most $CH\sqrt{\PP(|\eta|>M)}$ by the proof in Section~\ref{sec:projection}. All fixed redraws on bounded intervals and their constants can be used uniformly at large $B$. For maxima choose the thresholds as there. Use a fixed floor $B_1\ge B_0$ so large that \eqref{roughfloor} changes the shape by less than $\delta_0/2$. If $B>B_1$ then the optimizer's sum with all its rewards raised to this floor is bounded above by the optimum there. By the free upper bound at $B_1$ and the contact localization at $B$, with probability tending to one the thresholds minus these raised rewards still sum to at least $\delta_0 H$. Each positive term is bounded by a fixed constant, so there are at least $cH$ deficits of size at least $\delta_0/2$ in the original problem. For $B\le B_1$ apply the bounded negative reward argument directly. This proves the same projection estimate without an integral of the square root of the negative tail.
\item The proof of \eqref{grow} uses the estimates just checked at the base and larger lengths. The limiting profile argument through \eqref{threerise} uses them at fixed multiples of the lengths under consideration, including arbitrarily small fixed multiples. The cutoff is still $o(H^\xi)$ there. In particular the window tests with any fixed positive fraction of this threshold are available before passing to the limit. The layer count and the entropy $O(\log H)$ in logarithmic sums are unchanged.
\end{enumerate}

Consequently \eqref{aglob} holds for $B\le T^{\xi/20}$, since its proof uses lengths between $T^{1/10}$ and $T$. To get \eqref{holgrad} for arbitrary $B$ at separation tested at $T$, work at $\min(B,T^{\xi/20})$. By \eqref{presspower} the change in pressure on the given intervals is $O(T^{-3})$. The same error bound holds for the shape on compact interior velocities by the proof of Corollary~\ref{powfloor}. The small sublevels of the deficits stay on such velocities by uniform shape convergence and the support margin. Hence \eqref{midwidth} applies with factor eight at the reduced floor, and gives the assertion since $W_T\ge cT^{1/3}$ by \eqref{volume}.
\end{proof}


\subsection{Accuracy of the pressure}

\begin{lemma}\label{longskip}
There is $\zeta>0$ such that Lemma~\ref{polyskip} holds in boxes of diameter $\exp(B^\zeta)$, over the same lower range $B^8$ for durations, provided the whole chord has a supporting label in the given compact intervals at floor $B$. All subarcs in item 1 have supporting labels in a fixed small enlargement. Moreover there are $c,\zeta'>0$ such that
\begin{equation}\label{pressfloor}
             |P_B(m)-P_\infty(m)|\le C\exp(-c B^{\zeta'})\,.
\end{equation}
\end{lemma}
\begin{proof}
The simultaneous estimates in the first paragraph of the proof of Lemma~\ref{polyskip} hold in the enlarged box with probability of failure at most $C e^{-c B^{\nu_2}}$ for some $\nu_2>0$. Indeed each estimate before the union has a fixed power of $B$ in the exponent. Use $\zeta$ smaller than all those powers, including $1/16$ in \eqref{prefixink}, and decrease $\zeta$ further so that $\zeta\le\nu_2$.

We now compare a parent of length $l$ with a child of length $h\ge l/4$, at lengths at least $B^{1/2}/2$. The same proof as for \eqref{jumpbound} bounds the deficit at $y$ by $C l^{-\nu}$, and first puts $y$ in a compact interior interval. If the parent label $m_0$ stays in the first enlargement, any label at $y$ is within $C l^{-\nu\alpha/(1+\alpha)}$ of $m_0$. In fact if a label at $y$ is at least $m_0+r$ for $r>0$ within the remaining margin, take a contact $u$ at $m_0+r/2$ and a contact $u'$ at $m_0+3r/4$. By Proposition~\ref{floorgradient}, $y-u\ge u'-u\ge c r^{1/\alpha}$. Use the supporting line at $u$ to see that the deficit for $m_0$ at $y$ is at least $r(y-u)/2$. The same argument to the left bounds a smaller label. First test a fixed margin, and then all smaller $r$.

For item 1 halve repeatedly down to the desired arc, keeping it inside each new interval. For item 2 halve with the endpoint adjustment of the previous proof down to length comparable to $B^{1/2}$. The sum of the changes in label is $o(1)$ by geometric summation. This proves the two assertions. To prove \eqref{pressfloor} take $l=\lfloor \exp(B^\zeta)/2\rfloor$ and round one contact at $B$ to a station. All supports there are in a small enlargement by Proposition~\ref{floorgradient} and the same intermediate-contact argument, now using the velocity rounding error alone. Repeat the comparison of Corollary~\ref{powfloor} for this direction and test the same velocity at the other floor. The exceptional probability times $B$, the error from \eqref{finitebias} divided by $l$, the term $C B^9/l$ and the rounding error together are at most $C e^{-c B^{\zeta'}}$ for some $\zeta'>0$. Sum as before.
\end{proof}

