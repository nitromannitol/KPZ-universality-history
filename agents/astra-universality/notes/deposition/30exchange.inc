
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
Here the two sites' relative time intervals correspond. Let $\F_r$ denote the exterior of the two copies of $\mathcal H_r$ in \eqref{windows}, including the other stations in the same time interval. Use the event $\mathcal J_r$ consisting of the following conditions on the four assignments.
\begin{enumerate}
\item In \emph{each of the four assignments} there is confinement and the selected paths for both classes exist and are unique.
\item Assignments with common second index match in exterior values.
\item For each first index the two values of $\Delta$ differ by at most $4 Q_r$.
\end{enumerate}
Set
\begin{equation*}
 G_r^0=\{\PP(A_r\cap \mathcal J_r^c\mid\F_r)=0\}\,,\qquad
 G_r=A_r\cap G_r^0\,.
\end{equation*}
Use conditional versions given by product integration. All tests are measurable by finite path enumeration and exhaustion, comparing values by subtracting one fixed entry per window. Almost surely $G_r$ implies $\mathcal J_r$.

Here is the invariance of $G_r$ under $\sigma_r$. The event $A_r$ is invariant by the subset definition, and $\mathcal J_r$ is unchanged under the permutation $b\mapsto 3-b$ of the second index. In particular item~1 tests both choices at each $k$. Write the input as $(z,f)$ for exterior and interior, and let $\nu_r$ be the product law of the two interiors. It is independent of the exterior by independent increments, and exchangeable under translation between the sites, including the secondary data. Although $\sigma_r$ changes the exterior, it has the form $(z,f)\mapsto(Sz,Tf)$ with $T$ preserving $\nu_r$. For $E=A_r\cap \mathcal J_r^c$ the chosen version thus satisfies for every $z$
\begin{equation*}
 \int\ind_E(Sz,f)\dd\nu_r(f)
     =\int\ind_E(Sz,Tf)\dd\nu_r(f)
     =\int\ind_E(z,f)\dd\nu_r(f)\,.
\end{equation*}
This proves the assertion for $G_r^0$ and hence $G_r$. Also $G_r$ is invariant under $\sigma_s$ for $s\leq h r$ in $\D_n$. This interchange has support in the two interior regions since $W_s\leq W_r$, and preserves $A_r$ by the same subset property.

Almost surely on $G_r$, the interchange $\sigma_r$ exchanges $(X_o,Y_o)$ and $(\bar X_{\bar o},\bar Y_{\bar o})$. Indeed assignments with common second index agree between the windows in all data used by paths inside $|y|<D/2$, including the one-column steps and marks of the site. Apply Lemma~\ref{transfer}. The interchange sends assignments $(1,1),(2,2)$ to $(1,2),(2,1)$ respectively. The weight product is thus unchanged, and the first $\Delta$ changes by at most $4Q_r$.

For a fixed decreasing list $r_1,\ldots,r_{j_{\max}}$ from $\D_n$ with $r_{i+1}\leq h r_i$ take $j_*$ to be the first $j$ passing $G_{r_j}$, or $j_{\max}+1$ if none pass. Interchange by $\sigma_{r_{j_*}}$ on success and use the identity otherwise. This is a measure-preserving involution because each success event and all the preceding failures are invariant under the interchange used. The exceptional null sets can be removed together with their finitely many images.

\subsection{A sufficient condition for successful additions}
Take $\Xi_r$ of Proposition~\ref{match}. In particular, including the additional randomness on the left, for every nonnegative measurable $f$,
\begin{equation}\label{density}
 \E f(\Xi_r)\leq C_\Xi \E f\,.
\end{equation}
Take a fixed integer $b_{\rm sep}$ large enough that $2^{1-b_{\rm sep}}\leq h$, to be increased below. Put
\begin{equation*}
 P_r=\bigcap_{\substack{s\in\D_n\\ s\geq2^{b_{\rm sep}} r}}
       \ \bigcap_{I\text{ in \eqref{rows} at }r} E(I,s)\,.
\end{equation*}
Each of the four intervals is a single interval in \eqref{shells}. Let $K_r$ require after $\Xi_r$ that $G_r^0$ and $P_r$ hold and that both original samples match their respective old exterior values on the windows at $r$. The probability $\PP_\Xi(K_r)$ given the input, integrating only the fresh randomness, is $\F_r$-measurable. The mixture defining $\Xi_r$ is independent of the choice of lines, so evaluating it needs only the four exterior rows and fresh randomness. The matching test compares just values outside the central time interval. The conditional probability defining $G_r^0$ integrates out the interior. With $p_*$ from Proposition~\ref{match} take
\begin{equation}\label{opportunity}
 \mathcal V_r=A_r\cap B_r\cap P_r\cap\{\PP_\Xi(K_r)\geq p_*/2\}\,.
\end{equation}
Only $A_r$ here involves the interior.

Let $\mathcal U$ require confinement of both original assignments at every radius with $E_r$ and occurrence of $\mathcal V_r$ at at least $0.9|\D_n|$ radii. We claim that the fixed constants can be chosen for
\begin{equation}\label{manyL}
 m(\mathcal U^c)\leq C n^{-c_1}\,,
\end{equation}
for some $c_1>0$.

\begin{proof}[Proof of \eqref{manyL}]
Let $\delta_*=1/200$. Choose $Z$ by Proposition~\ref{frequency} with this allowed failure fraction and $O(n^{-10})$ exception simultaneously at all site pairs. This choice works for each fixed $D$. Now take $D,D_0$ from Proposition~\ref{match}. Use Proposition~\ref{manymeet} for $R_0=4$, range $D_0$ and tolerance $1/16$ to choose $\vartheta$. Choose $w$ and repeat with tolerance $w/10$ for $\vartheta'$. Use failure fraction $\delta_*$ separately in each application. Take the dyadic $h$ sufficiently small for Proposition~\ref{match} and so that \eqref{centerline} is strictly below $w$ for $|u|\leq h$ at large $n$. Thus on the simultaneous tests, every $E_r$ yields confinement in both original assignments even if one of the common mark tests fails. The position and option requirements of Section~\ref{sec:match} have been verified there at the positive sites on these tests. The exceptional probabilities are polynomially small and so are their $m$-masses.

Choose the extra input error $\eta$ of Proposition~\ref{match} small. The further input tests at each pair use only absolute time distances $[r/2,2r]$, so are independent within each parity of dyadic indices. The probability of more than a fraction $\delta_*$ of failures is at most
\begin{equation*}
 2\cdot2^{|\D_n|}\eta^{\delta_*|\D_n|/2}\,.
\end{equation*}
Since $|\D_n|\geq c\log n$, choosing $\eta$ sufficiently small permits a simultaneous $O(n^{-10})$ exception over the polynomial number of site pairs. This fixes $p_*$ and $C_\Xi$.

For each $\eta_1>0$ choose $b_{\rm sep}$ so large that at each radius for each pair, with probability at least $1-\eta_1$,
\begin{equation}\label{protection}
 P_r\ \text{holds}\,,\qquad \PP_\Xi(P_r^c\text{ after }\Xi_r)\leq p_*/2\,.
\end{equation}
In fact the probability of $P_r^c$ is uniformly small for large $b_{\rm sep},n$ by the tail of \eqref{VI} at threshold $Z2^{b_{\rm sep}\lambda_0/2}$ in the four intervals, including the presence exceptions by a polynomial union. Apply \eqref{density} and Markov's inequality for the second test. Both tests depend only on the four intervals. Choose $\eta_1$ small, then $b_{\rm sep}$ large, so the same parity estimate yields the simultaneous bound at failure fraction $\delta_*$ with exception $O(n^{-10})$.

\step{Where the simultaneous assertion is used}
Fix a remaining radius and the full old input $\omega$. Then $E_r$ includes both the original arrangement and the single interchange at $r$. They give the four old interval tests. Use the event $S(\omega)$ at the end of the proof of Proposition~\ref{match}. For an outcome of the additions in this event let $z$ be the resulting exterior of the two copies of $\mathcal H_r$. With $\nu_r$ the product law on those copies, the test needed for $G_r^0$ is
\begin{equation}\label{fiber}
 \int\ind_{A_r}(z,f)\ind_{\mathcal J_r^c}(z,f)\,\nu_r(\dd f)=0\,.
\end{equation}
For \emph{every} $f$ passing $A_r$ with the no-coincidence conventions, the two arrangements on the interior intervals are among those tested. The additions have no support on these intervals, so $f$ is admissible for the old exterior as well. Lemma~\ref{onechoice} with the same eight additions gives confinement of all four assignments and agreement for each fixed second index through the same original sample. By \eqref{newmax} the two gaps at fixed first index are each within $2 Q_r$ of the old gap, as the common $S_*$ cancels. These are all the tests of $\mathcal J_r$ except the null exceptions in selecting paths.

The exteriors with positive $\nu_r$-probability of such an exception form a null set by product integration for the original law, including its interchange. By \eqref{density} the new exterior avoids this set almost surely, hence for almost every old input and almost every randomization given that input. This proves \eqref{fiber} on $S(\omega)$ up to these exceptions. The exterior-value comparisons to the two old samples also hold there by taking $b=k$. Requiring $P_r$ in addition costs at most $p_*/2$ by \eqref{protection}. This gives \eqref{opportunity}. Success just for the realized filling would not imply \eqref{fiber}, which makes earlier decisions invariant under later interior changes. The union of the listed fractions is smaller than $0.1$. This proves \eqref{manyL}.
\end{proof}


\subsection{Preserving earlier tests}
At every input of $\mathcal U\cap \mathcal V_r$, up to null sets, with probability at least $p_*/2$ the operation $\Xi_r$ has the following effects.
\begin{enumerate}
\item The test $G_r$ passes.
\item The original vectors $(X_o,Y_o),(\bar X_{\bar o},\bar Y_{\bar o})$ are unchanged.
\item For each $s\geq2^{b_{\rm sep}} r$ in $\D_n$, the indicators of $G_s,\mathcal V_s$ are unchanged.
\end{enumerate}
Indeed use the event $K_r$. The additions do not affect $A_r$, so $G_r$ passes and $\mathcal J_r$ holds almost surely by \eqref{density}. Both original assignments are then confined after the change and were confined before by $\mathcal U$ and $E_r$. Their data between the windows are untouched. Before the change, finiteness of the searches follows almost surely from \eqref{word}. The window values on $K_r$ are finite by the matching condition. The independent continuous secondary rewards give uniqueness almost surely. These statements hold simultaneously for the finite list, and \eqref{density} also excludes such null sets after the change. This almost sure assertion suffices for the integrals in \eqref{momentL}. Apply \eqref{exactweights} with the exterior equalities in $K_r$. For an earlier $s$ as stated, the changed regions lie inside $\mathcal H_s$ because $2r\leq hs$ and $W_r\leq W_s$. Thus its exterior tests are unchanged. Every affected test in $A_s$ passes before and after by $P_r$, even if $A_s$ itself fails. This proves item 3.

\begin{proof}[Proof of Theorem~\ref{response}]
For a decreasing list of radii with successive ratios at least $2^{b_{\rm sep}}$ write $a_j=\sum_{i<j}\ind_{\mathcal V_{r_i}}$. For a constant $\lambda_*>1$ sufficiently near one we have
\begin{equation}\label{momentL}
 m(\lambda_*^{a_{j_*}})\leq 2m(1)+C n^{-c_1/2}\,.
\end{equation}
Indeed at each $j$,
\begin{equation*}
 m\big(\ind_{\mathcal U}\ind_{\{j_*>j\}}\ind_{\mathcal V_{r_j}}\lambda_*^{a_j}\big)
 \leq(2C_\Xi/p_*)\,m\big(\ind_{\{j_*=j\}}\lambda_*^{a_j}\big)\,.
\end{equation*}
Apply \eqref{density} for each pair to the right integrand with the site weights. On the left event the preceding properties give first success exactly at $j$ while preserving the weights and $a_j$, with conditional probability at least $p_*/2$. Then sum over pairs. Summing the inequalities over $j$, the success events on the right are disjoint, and on the left we have the geometric sum up to $a_{j_*}-1$. Multiply by $\lambda_*-1$, taking it small enough to absorb half the moment on the right and also such that $\lambda_*^{|\D_n|}\leq n^{c_1/2}$. The discarded part on $\mathcal U^c$ costs $O(n^{-c_1/2})$ by \eqref{manyL}. This gives \eqref{momentL}.

Partition the decreasing list of all radii into blocks of $2b_{\rm sep}$ successive indices and discard an incomplete block. Independently choose uniformly one of the first $b_{\rm sep}$ indices of each block. This gives the required spacing and $j_{\max}\geq c(b_{\rm sep})\log n$ choices. On $\mathcal U$ the expected number of missed $\mathcal V$ tests in this random list is at most $0.1|\D_n|/b_{\rm sep}\leq j_{\max}/4$ at large $n$. The probability that $a_{j_{\max}+1}<j_{\max}/2$ is at most $e^{-c j_{\max}}$ by exponential Markov for independent indicators. On failure of every $G$ with $a_{j_{\max}+1}\geq j_{\max}/2$ use \eqref{momentL}. Averaging over lists gives
\begin{equation*}
 \E_*m(j_*=j_{\max}+1)\leq C n^{-c_2}\,,
\end{equation*}
for some $c_2>0$ since $m(1)$ grows at most as a fixed power of $\log n$.

Finally for a fixed list apply the measure-preserving involution separately at each pair. On success it reverses the sign of $X_o\bar Y_{\bar o}-Y_o\bar X_{\bar o}$, preserves the weight product and changes the test by at most $4Q_r/Q_n\leq C n^{-h_0/80}$ by \eqref{radii} and \eqref{growthQ}. Average the original integral with its image. Since the absolute value of the antisymmetric factor is bounded by the weight product, the left side of \eqref{toswap} is at most
\begin{equation*}
 C n^{-h_0/80}m(1)+m(j_*=j_{\max}+1)\,.
\end{equation*}
It is independent of the list. Average to obtain \eqref{toswap}, which proves the theorem by \eqref{reduction}.
\end{proof}

