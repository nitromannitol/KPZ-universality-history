\subsection{Bypassing one site}


\begin{lemma}\label{onehole}
For the chord of \eqref{meanangle} take the open link (neither end paid), restricted to distance $C_D J w(t)$ of its chord, with an arbitrary \emph{prescribed} interior site forbidden. Suppose $t$ is large. The following lower estimates concern this link. They hold also without a forbidden site.
\begin{enumerate}
\item The score exceeds $-d\psi_m(y)-C_D V(t,J)$ with probability bounded below.
\item Let $B\ge C_D V(t,J)$. Use the floor $-B$. An upper clipping anywhere between $B$ and infinity is allowed, provided the probability of any upper change in the tube is small enough. The probability of a score below $-d\psi_m(y)-u B$ is at most $C_D e^{-c_D u}$.
\item With no floor and with the same proviso on upper clipping, the probability of a score below $-d\psi_m(y)-u V(t,J)$ is at most
\begin{equation}\label{oneholeloss}
       C e^{-c u^\epsilon}+C t(u^{1-\epsilon} V(t,J))^{-p}
                         \qquad (u\ge1)
\end{equation}
for $4<p<5$ and any $0<\epsilon<1/4$.
\end{enumerate}
\end{lemma}
\begin{proof}
First use unrestricted scores and the tilt $p_0$ supporting the shape loss at $y$. A disallowed site can be avoided by splitting at its time. There is an intervening station other than that site within distance two of the chord, reachable on both sides, since the displacement and its complement are positive integers. On either side the centered score at this tilt is at least $-C_D V(t,J)$ with probability arbitrarily close to one by increasing $C_D$. To check this for a part of length $d'\le d$, take $t'=d'$ and $J'=1+J a(t)/a(t')$ in \eqref{meanangle}, enlarging its fixed constants. Here $J'\le C J$ by \eqref{grow} and $J'a(t')=a(t')+J a(t)$ is sufficiently small for $d'$ large and $c_D$ small. The two slopes differ from $y$ by $O(1/d')$ for the respective $d'$, so the change in mean loss after centering at $p_0$ costs $O(1)$ by interior Lipschitz continuity. Use \eqref{smallangle} for the upper first moment in this centering and Markov's inequality. For bounded $d'$ use a fixed path. Unpaying the two outer ends costs at most a tight random variable.


To see confinement with high probability, bound all prefixes from the first end at the two tilts $p_0\pm J a(t)$, and all suffixes to the second at tilt $p_0$. The upper bounds are $C V(t,J)$ except for arbitrarily small probability by \eqref{smallangle} and \eqref{fifthcharge}. Use departure or arrival to split at a crossing site, omitting the prescribed outer ends. Changing the prefix tilt back, a moving excursion of size $D_1 J w(t)$ costs at least $(D_1-C_D) J^2 S_t$ by \eqref{weakquad}. This allows the bounded difference between chord and moving coordinates and, for logarithmic sums, the logarithm of the polynomial number of splits. Take $D_1$ large. Thus even after forbidding the site there remains a trial of the required size in the tube. This proves item 1 and its persistence with the stated upper clipping.

At tilt $p_0$ we now have the success and the prefix and suffix bounds used in Lemma~\ref{powerlow}. Apply Lemma~\ref{lowergraph} to the restricted family. In its construction use prefixes on the graph with the site removed. They are finite on the vertices traversed by the family, and the floor gives the jump bound. This proves item 2. The argument for \eqref{lowpower} with floor $-C V(t,J) u^{1-\epsilon}$ proves item 3. The expectation change estimate there continues to hold under upper clipping since the absolute excess below the floor has the same mean and is still nonincreasing in the original reward. All open-end conventions change edge bounds by at most a constant in the deterministic terms.
\end{proof}


