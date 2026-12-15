
\section{Exchanging the weights}\label{sec:swap}
We prove \eqref{toswap}. We use Armstrong's exchange argument and his choice of radius in the archived planar manuscript \citep[Lemmas \texttt{x:decision}, \texttt{x:first}, \texttt{x:protect}, \texttt{x:preserve}, \texttt{x:exp} and Proposition \texttt{x:typical}]{AP}. It is essential that a change at a successful radius preserve the failures already tested. We distinguish the interchange, which preserves the measure, from the additions of Section~\ref{sec:match}, which are used to bound the chance of finding no interchange.

Use the two independent problems in Section~\ref{sec:transfer}. Return to physical score units. Put $\Lambda_o=X_o+Y_o$ and, for nonnegative measurable functions of the fields and sites, set
\begin{equation*}
 m(F)=\sum_{o\in\mathcal O,\ \bar o\in\bar{\mathcal O}}
            \E[\Lambda_o\bar\Lambda_{\bar o}F]\,.
\end{equation*}
By \eqref{totalmass} we have $m(1)\leq C(\log n)^C$. A simultaneous exception of probability $O(n^{-c})$ has $m$-mass $O(n^{-c/3})$ by Cauchy--Schwarz. For an event we use its indicator inside $m$.

\subsection{A measure-preserving choice}
Fix a pair of sites. Write $\sigma_r$ for the interchange by translation of the marked clocks of the two samples in \eqref{swapbox} at radius $r$. It is a measure-preserving involution. Include independent extensions in both samples. Let $E(I,r)$ denote the interval tests in $I$ in the first version of Proposition~\ref{frequency}, including every subset of interchanges at radii at most $r$. Write
\begin{equation*}
 E_r=A_r\cap B_r\,,\qquad
 A_r=\bigcap_{I\subset\{|u|\leq h\}} E(I,r)\,,\qquad
 B_r=\bigcap_{\text{remaining } I} E(I,r)\,.
\end{equation*}
Here the two sites' relative time intervals correspond. Let $\F_r$ denote the exterior of the two copies of $\mathcal H_r$ in \eqref{windows}, including the other stations in the same time interval. Use the event $J_r$ consisting of the following conditions on the four assignments.
\begin{enumerate}
\item They are confined and the selected original paths exist and are unique.
\item Assignments with common second index match in exterior values.
\item For each first index the two values of $\Delta$ differ by at most $4 Q_r$.
\end{enumerate}
Set
\begin{equation*}
 G_r^0=\{\PP(A_r\cap J_r^c\mid\F_r)=0\}\,,\qquad
 G_r=A_r\cap G_r^0\,.
\end{equation*}
Use conditional versions given by product integration. All tests are measurable by finite path enumeration and exhaustion, comparing values by subtracting one fixed entry per window. Almost surely $G_r$ implies $J_r$.

The event $G_r$ is invariant under $\sigma_r$. In fact $\sigma_r$ permutes second indices, preserves $A_r$ by its subset definition and acts separately inside and outside the two copies of $\mathcal H_r$. Change variables in the conditional integral. Also $G_r$ is invariant under $\sigma_s$ for $s\leq h r$ in $\D_n$. This interchange has support in the two interior regions since $W_s\leq W_r$, and preserves $A_r$ by the same subset property.

Almost surely on $G_r$, the interchange $\sigma_r$ exchanges $(X_o,Y_o)$ and $(\bar X_{\bar o},\bar Y_{\bar o})$. Indeed assignments with common second index agree between the windows in all data used by paths inside $|y|<D/2$, including the one-column steps and marks of the site. Apply Lemma~\ref{transfer}. The interchange sends assignments $(1,1),(2,2)$ to $(1,2),(2,1)$ respectively. The weight product is thus unchanged, and the first $\Delta$ changes by at most $4Q_r$.

For a fixed decreasing list $r_1,\ldots,r_J$ from $\D_n$ with $r_{i+1}\leq h r_i$ take $j_*$ to be the first $j$ passing $G_{r_j}$, or $J+1$ if none pass. Interchange by $\sigma_{r_{j_*}}$ on success and use the identity otherwise. This is a measure-preserving involution because each success event and all the preceding failures are invariant under the interchange used. The exceptional null sets can be removed together with their finitely many images.

\subsection{A sufficient condition for successful additions}
Take $\Xi_r$ of Proposition~\ref{match}. In particular, including the additional randomness on the left, for every nonnegative measurable $f$,
\begin{equation}\label{density}
 \E f(\Xi_r)\leq C_\Xi \E f\,.
\end{equation}
Take a fixed integer $B$ large enough that $2^{1-B}\leq h$, to be increased below. Put
\begin{equation*}
 P_r=\bigcap_{\substack{s\in\D_n\\ s\geq2^B r}}
       \ \bigcap_{I\text{ in \eqref{rows} at }r} E(I,s)\,.
\end{equation*}
Each of the four intervals is a single interval in \eqref{shells}. Let $K_r$ require after $\Xi_r$ that $G_r^0$ and $P_r$ hold and that both original samples match their respective old exterior values on the windows at $r$. The probability $\PP_\Xi(K_r)$ given the input, integrating only the fresh randomness, is $\F_r$-measurable because the additions and the comparisons use only that exterior. With $p_*$ from Proposition~\ref{match} take
\begin{equation}\label{opportunity}
 L_r=A_r\cap B_r\cap P_r\cap\{\PP_\Xi(K_r)\geq p_*/2\}\,.
\end{equation}
Only $A_r$ here involves the interior. In this section $L_r$ denotes this event, separately from the logarithmic bound $L_n$.

Let $\mathcal U$ require confinement of both original assignments at every radius with $E_r$ and occurrence of $L_r$ at at least $0.9|\D_n|$ radii. We claim that the fixed constants can be chosen for
\begin{equation}\label{manyL}
 m(\mathcal U^c)\leq C n^{-c_1}\,,
\end{equation}
for some $c_1>0$.

\begin{proof}[Proof of \eqref{manyL}]
Let $\delta_*=1/200$. Choose $Z$ by Proposition~\ref{frequency} with this allowed failure fraction and $O(n^{-10})$ exception simultaneously at all site pairs. This choice works for each fixed $D$. Now take $D,D_0$ from Proposition~\ref{match}. Use Proposition~\ref{manymeet} for $R_0=4$, range $D_0$ and tolerance $1/16$ to choose $\sigma$. Choose $w$ and repeat with tolerance $w/10$ for $\sigma'$. Use failure fraction $\delta_*$ separately in each application. Take the dyadic $h$ sufficiently small for Proposition~\ref{match} and so that \eqref{centerline} is strictly below $w$ for $|u|\leq h$ at large $n$. Thus on the simultaneous tests, every $E_r$ yields confinement in both original assignments even if one of the common mark tests fails. The position and option requirements of Section~\ref{sec:match} have been verified there at the positive sites on these tests. The exceptional probabilities are polynomially small and so are their $m$-masses.

Choose the extra input error $\eta$ of Proposition~\ref{match} small. The further input tests at each pair use only absolute time distances $[r/2,2r]$, so are independent within each parity of dyadic indices. The probability of more than a fraction $\delta_*$ of failures is at most
\begin{equation*}
 2\cdot2^{|\D_n|}\eta^{\delta_*|\D_n|/2}\,.
\end{equation*}
Since $|\D_n|\geq c\log n$, choosing $\eta$ sufficiently small permits a simultaneous $O(n^{-10})$ exception over the polynomial number of site pairs. This fixes $p_*$ and $C_\Xi$.

For each $\eta_1>0$ choose $B$ so large that at each radius for each pair, with probability at least $1-\eta_1$,
\begin{equation}\label{protection}
 P_r\ \text{holds}\,,\qquad \PP_\Xi(P_r^c\text{ after }\Xi_r)\leq p_*/2\,.
\end{equation}
In fact the probability of $P_r^c$ is uniformly small for large $B,n$ by the tail of \eqref{VI} at threshold $Z2^{B\lambda_0/2}$ in the four intervals, including the presence exceptions by a polynomial union. Apply \eqref{density} and Markov's inequality for the second test. Both tests depend only on the four intervals. Choose $\eta_1$ small, then $B$ large, so the same parity estimate yields the simultaneous bound at failure fraction $\delta_*$ with exception $O(n^{-10})$.

At every remaining radius $E_r$ includes the original and the single interchange at $r$, giving the four interval requirements before additions. On the successful operation of Proposition~\ref{match} the new exterior values match the required originals. Given this new exterior every filling passing $A_r$ meets the interval conditions for an admissible filling, by the same two arrangements. For almost every resulting exterior, almost every filling satisfies the finiteness and uniqueness requirements by \eqref{density} applied to the null set of exteriors with positive conditional probability of a failure. Hence $J_r$ holds after the change for almost every such filling. Indeed the two assignments with fixed second index both match the same original exterior values, and \eqref{newmax} bounds the change of $\Delta$ by $4Q_r$. This gives $G_r^0$. By \eqref{protection} also requiring $P_r$ leaves probability at least $p_*/2$ for $K_r$, giving \eqref{opportunity}. The union of the listed fractions is smaller than $0.1$. This proves \eqref{manyL}.
\end{proof}


\subsection{Preserving earlier tests}
At every input of $\mathcal U\cap L_r$, up to null sets, with probability at least $p_*/2$ the operation $\Xi_r$ has the following effects.
\begin{enumerate}
\item The test $G_r$ passes.
\item The original vectors $(X_o,Y_o),(\bar X_{\bar o},\bar Y_{\bar o})$ are unchanged.
\item For each $s\geq2^B r$ in $\D_n$, the indicators of $G_s,L_s$ are unchanged.
\end{enumerate}
Indeed use the event $K_r$. The additions do not affect $A_r$, so $G_r$ passes and $J_r$ holds almost surely by \eqref{density}. Both original assignments are then confined after the change and were confined before by $\mathcal U$ and $E_r$. Their data between the windows are untouched. Apply \eqref{exactweights} with the exterior equalities in $K_r$. For an earlier $s$ as stated, the changed regions lie inside $\mathcal H_s$ because $2r\leq hs$ and $W_r\leq W_s$. Thus its exterior tests are unchanged. Every affected test in $A_s$ passes before and after by $P_r$, even if $A_s$ itself fails. This proves item 3.

\begin{proof}[Proof of Theorem~\ref{response}]
For a decreasing list of radii with successive ratios at least $2^B$ write $a_j=\sum_{i<j}\ind_{L_{r_i}}$. For a constant $\lambda_*>1$ sufficiently near one we have
\begin{equation}\label{momentL}
 m(\lambda_*^{a_{j_*}})\leq 2m(1)+C n^{-c_1/2}\,.
\end{equation}
Indeed at each $j$,
\begin{equation*}
 m\big(\ind_{\mathcal U}\ind_{\{j_*>j\}}\ind_{L_{r_j}}\lambda_*^{a_j}\big)
 \leq(2C_\Xi/p_*)\,m\big(\ind_{\{j_*=j\}}\lambda_*^{a_j}\big)\,.
\end{equation*}
Apply \eqref{density} for each pair to the right integrand with the site weights. On the left event the preceding properties give first success exactly at $j$ while preserving the weights and $a_j$, with conditional probability at least $p_*/2$. Then sum over pairs. Summing the inequalities over $j$, the success events on the right are disjoint, and on the left we have the geometric sum up to $a_{j_*}-1$. Multiply by $\lambda_*-1$, taking it small enough to absorb half the moment on the right and also such that $\lambda_*^{|\D_n|}\leq n^{c_1/2}$. The discarded part on $\mathcal U^c$ costs $O(n^{-c_1/2})$ by \eqref{manyL}. This gives \eqref{momentL}.

Partition the decreasing list of all radii into blocks of $2B$ successive indices and discard an incomplete block. Independently choose uniformly one of the first $B$ indices of each block. This gives the required spacing and $J\geq c_B\log n$ choices. On $\mathcal U$ the expected number of missed $L$ tests in this random list is at most $0.1|\D_n|/B\leq J/4$ at large $n$. The probability that $a_{J+1}<J/2$ is at most $e^{-cJ}$ by exponential Markov for independent indicators. On failure of every $G$ with $a_{J+1}\geq J/2$ use \eqref{momentL}. Averaging over lists gives
\begin{equation*}
 \E_*m(j_*=J+1)\leq C n^{-c_2}\,,
\end{equation*}
for some $c_2>0$ since $m(1)$ grows at most as a fixed power of $\log n$.

Finally for a fixed list apply the measure-preserving involution separately at each pair. On success it reverses the sign of $X_o\bar Y_{\bar o}-Y_o\bar X_{\bar o}$, preserves the weight product and changes the test by at most $4Q_r/Q_n\leq C n^{-h_0/80}$ by \eqref{radii} and \eqref{growthQ}. Average the original integral with its image. Since the absolute value of the antisymmetric factor is bounded by the weight product, the left side of \eqref{toswap} is at most
\begin{equation*}
 C n^{-h_0/80}m(1)+m(j_*=J+1)\,.
\end{equation*}
It is independent of the list. Average to obtain \eqref{toswap}, which proves the theorem by \eqref{reduction}.
\end{proof}

