
\section{Exchanging two site weights}\label{sec:swap}

We use Armstrong's selection of the interchange in \citet[Lemmas \texttt{x:decision}, \texttt{x:first}, \texttt{x:protect}, \texttt{x:preserve}, \texttt{x:exp} and Proposition \texttt{x:typical}]{AP}, as in \citet[Section 30]{BD}. The interchange must preserve the earlier decisions in the test. Here the weights themselves are preserved only approximately.

\begin{theorem}\label{responsemain}
With the choices of Section~\ref{sec:retain}, there is a nonnegative $\Gamma_n$ common to all experiments with \eqref{target} and \eqref{groups} at this label and cap, for which
\begin{align}
   \Gamma_n&\le 4G^2/\rho\,,\nonumber\\
   |\Rcal(\phi)-\rho\Gamma_n \E\phi(\Delta)|
       &\le C G^2 \left(n^{-c}+n^{-c}\sqrt{W_t}\Lip(\phi)\right)
                                      \qquad(|\phi|\le1)\,.\label{finalresponse}
\end{align}
Take the displacement and meshes the same for all such experiments except at the last slab as specified there.
\end{theorem}


Take the second experiment at $\bar t=\lfloor n^{1-\lambda}\rfloor$, horizon $n$, with singleton groups of offer zero at zero and $\lceil W_{\bar t}\rceil$. Take
\begin{equation*}
                \Gamma_n=\frac1\rho
                   \sum_{\bar o\in\bar{\mathcal O}}\E\bar X_{\bar o}\,.
\end{equation*}
In each sample put $\widetilde X_o=X_o/G^2$, $V_o=\widetilde X_o+Y_o$. Define for nonnegative functions of the samples and of the two sites the measure
\begin{equation}\label{weightmeasure}
          \mathfrak m(F)=\sum_{o\in\mathcal O,\,\bar o\in\bar{\mathcal O}}
                              \E[V_o\bar V_{\bar o} F]\,.
\end{equation}
In particular $\mathfrak m(1)\le25$ by Lemma~\ref{pathmass}. A simultaneous exception of probability $\epsilon$ has mass at most $25\epsilon$. In view of \eqref{resultresponse}, \eqref{retainedX} and \eqref{finetiny}, it suffices to show that
\begin{equation}\label{toswap}
    \left|\sum_{o,\bar o}\E\big[
       \phi(\Delta)(\widetilde X_o\bar Y_{\bar o}-Y_o\overline{\widetilde X}_{\bar o})\big]\right|
             \le C n^{-c}\big(1+\sqrt{W_t}\Lip(\phi)\big)\,.
\end{equation}
Indeed $p\le n^{2\delta_1}$, $p z\le n^{-\delta_1}$, $p \tau_*/G\le n^{2\delta_1-1/700}$, and $G\le n^{-c}\sqrt{W_t}$ by \eqref{sratios} and \eqref{bothR}.


\subsection{Choosing an interchange}

Fix the two sites, with independent extensions in time. Let $\sigma_r$ interchange by translation the two copies of $\mathcal C$ in \eqref{fourwindows} at radius $r$, a measure-preserving involution. Write $E(I,r)$ for the augmented tests in both samples in interval $I$ at level $Z$, including all arrangements of Proposition~\ref{freq} with transpositions at radii at most $r$. Put
\begin{equation*}
          E_r=A_r\cap B_r\,,\qquad
          A_r=\bigcap_{I\text{ in }|u|\le h} E(I,r)\,,\qquad
          B_r=\bigcap_{\text{remaining }I} E(I,r)\,.
\end{equation*}
Here $u$ uses radius $r$. The intervals correspond by the common translation. Write $\mathcal F_r$ for all data outside the two copies of $\mathcal H$ at this radius. On the four assignments test the event $\mathcal J_r$ consisting of the following requirements.
\begin{enumerate}
\item All four assignments are confined, including the required probability over redraws.
\item Assignments with common second index match to error $2\tau_*$.
\item For each first index the two values of $\Delta$ in physical units differ by at most $4 S_r$.
\end{enumerate}


Define
\begin{equation}\label{producttest}
      G_r^0=\{\PP(A_r\cap\mathcal J_r^c\mid\mathcal F_r)=0\}\,,
                      \qquad G_r=A_r\cap G_r^0\,.
\end{equation}
Use product integration also for the redraw probabilities and for \eqref{producttest}. These events are measurable from finite lists of paths, with the individual step integrals and products over fresh data described above. A match can be tested from the oscillation of the differences of the two price lists and their finiteness. Almost surely $G_r$ implies $\mathcal J_r$.

Both $A_r$ and $\mathcal J_r$ are unchanged by $\sigma_r$. For $A_r$ use the subset definition. For $\mathcal J_r$ the interchange permutes the two second indices of the assignments, including their conditional redraw tests. In particular item 1 must hold in all four assignments. Writing an input as $(z,f)$ of exterior and interior, this map has the form $(S z,T f)$. The two independent interiors have the common product law $\nu_r$ invariant under $T$ by exchangeability after translation. Thus for $E=A_r\cap\mathcal J_r^c$ and every $z$,
\begin{equation*}
        \int \ind_E(S z,f)\dd\nu_r(f)
           =\int \ind_E(S z,T f)\dd\nu_r(f)
           =\int \ind_E(z,f)\dd\nu_r(f)\,.
\end{equation*}
This proves pointwise invariance of $G_r^0$ and $G_r$. A smaller interchange $\sigma_s$ also preserves $G_r$ when $s\le h r$ and $W_s\le W_r$, since it acts only in the interiors and preserves the subset test.


Almost surely on $G_r$, $\sigma_r$ exchanges the two vectors $(\widetilde X_o,Y_o)$ and $(\overline{\widetilde X}_{\bar o},\bar Y_{\bar o})$ up to error $n^{-1/800}$ by \eqref{weightmatch}. Indeed the two assignments with common second index agree inside $\mathcal H$. The first $\Delta$ changes by at most $4S_r$.

For a decreasing list $r_1,\ldots,r_m$ in $\D_n$ with successive ratios at least $2^a$, take $j_*$ first passing $G_{r_j}$, or $m+1$ if none pass. Take $a$ large enough that $s\le 2^{-a} r$ in the list implies $2s\le h r$ and $W_s\le W_r$ by \eqref{pastpower}, increasing it later if necessary. Apply $\sigma_{r_{j_*}}$ on success and the identity otherwise. This is a measure-preserving involution because both the success and each earlier failure are invariant under the interchange used. The exceptional null sets and all their finitely many images may be removed.


\subsection{Conditions for a successful change}

Use the increasing operation $\Xi_r$ of Proposition~\ref{match}. We have for every nonnegative measurable $F$ on the original product space
\begin{equation}\label{density}
                     \E F(\Xi_r)\le C_\Xi\E F
\end{equation}
including its fresh randomness on the left. Put
\begin{equation*}
  P_r=\bigcap_{\substack{s\in\D_n\\ s\ge 2^a r}}
                         \ \bigcap_{I\text{ in \eqref{rows} at }r} E(I,s)\,.
\end{equation*}
Each of the four rows is an interval of \eqref{shells}. Let $K_r$ require after $\Xi_r$ that $G_r^0$ and $P_r$ hold and that both diagonal assignments match their respective old prices to error $\tau_*$ on the two windows at $r$. Then $\PP_\Xi(K_r)$, integrating only the new randomness, is $\mathcal F_r$-measurable. Indeed the operation does not consult any data from $\mathcal H$, the matching test needs only the exterior values, and \eqref{producttest} integrates out the interiors.


With $p_*$ of Proposition~\ref{match} set
\begin{equation*}
       \mathcal V_r=E_r\cap P_r\cap\{\PP_\Xi(K_r)\ge p_*/2\}\,.
\end{equation*}
Only $A_r$ here uses the two interiors of $\mathcal H$. Let $\mathcal U$ require confinement for the two diagonal assignments at each $r$ passing $E_r$ and occurrence of $\mathcal V_r$ on at least a fraction $0.9$ of $\D_n$.

\begin{lemma}\label{opportunities}
The constants may be fixed so that $\mathfrak m(\mathcal U^c)\le C n^{-c_1}$ for some $c_1>0$.
\end{lemma}
\begin{proof}
Use a failure fraction $\delta=1/200$ in Proposition~\ref{freq} with error $O(n^{-10})$ simultaneously for all pairs of sites and with the augmentation, fixing $Z$ independently of $D$. Take the constants of Proposition~\ref{match} in order. First choose the large position constants, then apply Proposition~\ref{manymeet} in both samples for tolerance $1/16$ and range $D_0$ to choose $\vartheta$. Take $w$ and repeat with tolerance $w/10$ to get $\vartheta'$, in each case with fraction $\delta$. Take $h$ small enough also for \eqref{centerbounds} to give confinement at each $E_r$. These tests and Proposition~\ref{keep}, including its high probability estimates, give items 1--4 before Proposition~\ref{match} for all but at most $5\delta|\D_n|$ radii at every pair contributing positive mass, and confinement at every $E_r$. Their simultaneous exceptions have polynomially small mass.

Take $\epsilon_1$ in Proposition~\ref{match} small. For each pair, the further input events depend just on the four rows, so they are independent within each parity of dyadic index. The probability of more than $\delta|\D_n|$ failures is at most
\begin{equation*}
                 2\cdot2^{|\D_n|}\epsilon_1^{\delta|\D_n|/2}\,.
\end{equation*}
Thus we may ensure an $O(n^{-10})$ simultaneous error. This fixes $p_*,C_\Xi$.


For every $\epsilon_2>0$ take $a$ large enough that for each pair and radius, with probability at least $1-\epsilon_2$,
\begin{equation}\label{protection}
           P_r\text{ holds}\,,\qquad
                \PP_\Xi(P_r^c\text{ after }\Xi_r)\le p_*/2\,.
\end{equation}
Indeed in the four rows use the tails of \eqref{protectZ} at $Z 2^{(a-1)\omega/2}$. These are never the extra interval of the augmented tests. Use \eqref{density} and Markov's inequality for the second claim. Both are tests on the four rows only, so the same parity argument with small $\epsilon_2$ gives the simultaneous bound on the failure fraction $\delta$.

Fix any remaining radius at a positive pair, and the entire old input. On the event of probability at least $p_*$ in Proposition~\ref{match}, the resulting exterior $z$ of the two copies of $\mathcal H$ satisfies
\begin{equation}\label{zero}
                 \int\ind_{A_r}(z,f)\ind_{\mathcal J_r^c}(z,f)\dd\nu_r(f)=0\,.
\end{equation}
Indeed the operation is outside the central time intervals. For every pair of fillings $f$ passing $A_r$ the tests include the two original assignments and the single interchange. These cover all four possible assignments. Thus the pair is admissible for the old exterior, with the redraw condition in each. The same eight changes work for every such $f$ by Lemma~\ref{onechoice}. We obtain confinement, and the two assignments with common second index match through the same old sample to the required error. At each first index, both gaps are within $2S_r$ of the old gap by \eqref{newmax}. These are all conditions of $\mathcal J_r$. This proves \eqref{zero}, which requires the uniformity in $f$ since the successful changes were specified using the old witnesses.


The same event gives the comparison with the two old diagonal prices on the windows. Requiring $P_r$ after the change costs at most $p_*/2$ by \eqref{protection}. Thus $\mathcal V_r$ holds. The total fraction excluded by the tests is less than $0.1$, proving the lemma.
\end{proof}

\subsection{Preserving the larger decisions}
For almost every input on $\mathcal U\cap\mathcal V_r$, the operation $\Xi_r$ with conditional probability at least $p_*/2$ has the following effects.
\begin{enumerate}
\item The test $G_r$ passes.
\item The two site vectors of normalized weights are each preserved up to $n^{-1/800}$.
\item For every $s\in\D_n$, $s\ge2^a r$, the indicators of $G_s,\mathcal V_s$ are unchanged.
\end{enumerate}
Use the event $K_r$. The changes preserve $A_r$, so $G_r$ passes and $\mathcal J_r$ holds almost surely in the new input by \eqref{density}. The diagonal assignments were confined before the operation since $\mathcal U$ and $E_r$ hold. They are confined after the operation and the intervening data are unchanged. The exterior prices match their old values by $K_r$. Use \eqref{weightmatch} to get the second claim.

For $s$ as in item 3 all changed regions are inside $\mathcal H$ at $s$, since $2r\le h s$ and $W_r\le W_s$. Thus the exterior tests at $s$ are unchanged. All affected interval tests in $A_s$ pass before and after by $P_r$, even when other tests of $A_s$ fail. This proves item 3.


\begin{proof}[Proof of Theorem~\ref{responsemain}]
Fix a decreasing list with the specified spacing. Put $a_j=\sum_{i<j}\ind_{\mathcal V_{r_i}}$ for $1\le j\le m+1$. We show that for a fixed $\lambda_*>1$ sufficiently near one,
\begin{equation}\label{expfirst}
                         \mathfrak m(\lambda_*^{a_{j_*}})\le C\,.
\end{equation}
For $j\le m$,
\begin{align*}
 \mathfrak m\big(\ind_{\mathcal U}\ind_{\{j_*>j\}}\ind_{\mathcal V_{r_j}}\lambda_*^{a_j}\big)
 &\le (2C_\Xi/p_*)\,
            \mathfrak m\big(\ind_{\{j_*=j\}}\lambda_*^{a_j}\big)
            + C n^{6\delta_1-1/800}\lambda_*^{|\D_n|}\,.
\end{align*}
Indeed apply \eqref{density} for each pair with the weight product in \eqref{weightmeasure} included in the function on the right. On the event on the left the three effects just proved give first success at $j$ with $a_j$ preserved. Since the individual weights are bounded by five, the product costs at most $C n^{-1/800}$ in absolute error at each pair. The pair count is at most $n^{6\delta_1}$ by \eqref{sites}.

Choose $\lambda_*$ with $\lambda_*^{|\D_n|}\le n^{\min(c_1/2,1/2000)}$ and $(\lambda_*-1)2 C_\Xi/p_*<1/2$. Sum in $j$ and multiply by $\lambda_*-1$. The left side becomes $\mathfrak m(\ind_{\mathcal U}(\lambda_*^{a_{j_*}}-1))$. Use Lemma~\ref{opportunities} for its complement. The right side is at most half the desired moment plus $o(1)$, proving \eqref{expfirst}.


Partition the full decreasing list into blocks of $2a$ successive indices ignoring an incomplete final block. Choose one index independently and uniformly from the first $a$ in each block. Thus $m\ge c_a\log n$. On $\mathcal U$ the expected number of missed opportunities in this random list is at most $0.1|\D_n|/a\le m/4$ at large $n$. By exponential Markov on their independent indicators the probability of $a_{m+1}<m/2$ is at most $e^{-c m}$. On $j_*=m+1$ with $a_{m+1}\ge m/2$ use \eqref{expfirst}. Averaging over lists and using Lemma~\ref{opportunities} gives
\begin{equation*}
                     \E_*\mathfrak m(j_*=m+1)\le C n^{-c_2}
\end{equation*}
for some $c_2>0$.


For each fixed list apply its measure-preserving involution separately to each pair in \eqref{toswap}. On success the factor in parentheses changes sign up to $C n^{-1/800}$ and the first $\Delta$ changes by at most $4\max_{r\in\D_n}S_r$. Bound the absolute factor before interchange by $V_o\bar V_{\bar o}$. Averaging with the image bounds the sum in absolute value by
\begin{equation*}
 C\left(n^{6\delta_1-1/800}+
   \mathfrak m(1)\Lip(\phi)\max_{r\in\D_n} S_r
       +\mathfrak m(j_*=m+1)\right)\,.
\end{equation*}
We have $\max_{r\in\D_n} S_r\le n^{-c}\sqrt{W_t}$ by \eqref{sratios} and \eqref{bothR}. Average over the lists. This proves \eqref{toswap} and the theorem.
\end{proof}

