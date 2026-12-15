
\section{Correlated rewards on two edges}\label{sec:edges}

Keep the paths, units, differences, mean and moment hypotheses of Section~\ref{sec:rows}. At each vertex use a pair $(\eta_0,\eta_1)$ of real rewards with all finite moments. The pairs are independent with the same law. Use the pair at the departure site and choose the component by the increase in station. Write $\oplus$ for $\mathcal A_\tau$ on two terms and replace \eqref{rec} by
\begin{equation}\label{edgerec}
 H^\mu_s(i)=(\eta_0+H^\mu_{s+1}(i))\oplus(\eta_1+H^\mu_{s+1}(i+1))\,,
\end{equation}
with rewards at $[s,i]$. Write $\bar G$ for the model using pairs with the same distribution at arrival sites. The two arrays need not initially be coupled.

\begin{proposition}\label{edges}
Suppose one of the following holds, allowing also exchange of the two components.
\begin{enumerate}
\item The components are independent or they agree almost surely.
\item We have $\eta_0=0\oplus\eta_1$ almost surely.
\item There are independent real $X,Y$ with $T=X\oplus Y$ independent of $(X-T,Y-T)$, $\E |T|^6<\infty$ and $(\eta_0,\eta_1)\law(X-T,Y-T)$.
\end{enumerate}
Then Theorem~\ref{directed} with \eqref{edgerec} in place of \eqref{rec} holds for both $G$ and $\bar G$, omitting the assertion on vertex endpoints. Here the row hypotheses, including \eqref{rowtest} for convergence, concern only $G$.
\end{proposition}

The exchange argument uses complete edges and hence works for the new rewards. The issue is that the reversal used for the second spatial modulus and for the profile test changes the pairing. We compare the two fields after proving just the first spatial modulus.

\begin{proof}
The proof through the first spatial modulus is unchanged with the following substitutions. Use $|\eta_0|+|\eta_1|$ to bound the one-step contribution of the rewards. Use the chosen component of $\eta$ in the transition probability. Strips with disjoint vertex sets have independent rewards. The path exchange in Figure~\ref{fig:rowexchange} preserves both the list of edges with multiplicity and the component used on each edge.

For every fixed compact in $\D$ we will couple the two environment laws so that
\begin{equation}\label{coupleedge}
 N^{-1/3}\sup_{U,V}|G(U,V)-\bar G(U,V)|\pto0\,,
\end{equation}
over grid arguments in the compact. The coupling may depend on $N$ and on the compact. In particular we may work on a finite interval of layers covering all these arguments. Reversal $[s,i]\mapsto[-s,-i]$ followed by transposition takes the law of $G$ to that of $\bar G$, preserving the form of the centering. So we already have the last spatial modulus for $\bar G$ on every compact. We use both moduli on slightly larger compacts than the original.

\step{Separate or equal components}
Independent edge variables can be kept on their edges, giving equality. Equal components give the vertex endpoint estimate from Section~\ref{sec:rows}.

\step{One component given by the other}
Matrix multiplication in this step uses addition for products and $\oplus$ for sums. These operations distribute, and the matrices have finite bands with $-\infty$ elsewhere. Let $I$ be the identity, $S(i,i+1)=0$ the shift with all other entries $-\infty$, and $Q=I\oplus S$. On layer $s$ write $D_s$ for the diagonal matrix of marks $\eta_1$ at that layer. The transition matrix and a coupled arrival transition matrix to layer $s+1$ are
\begin{equation*}
 M_s=I\oplus D_sQ\,,\qquad \bar M_s=I\oplus QD_s\,.
\end{equation*}
In the second matrix the mark at $i$ is assigned to $[s+1,i]$. Thus $QM_s=\bar M_sQ$ and multiplication from $s$ to $t-1$ gives
\begin{equation}\label{intertwine}
 G_{s,t}(i,j)\oplus G_{s,t}(i+1,j)
 =\bar G_{s,t}(i,j)\oplus\bar G_{s,t}(i,j-1)\,,
\end{equation}
writing $G_{s,t}(i,j)=G([s,i],[t,j])$ and similarly for $\bar G$. See Figure~\ref{fig:intertwine}. Each side differs from its first term by at most $\log 2$ plus the absolute difference between its two terms. The latter divided by $N^{1/3}$ vanishes in probability uniformly by the first modulus for $G$ and the last for $\bar G$, since the respective centerings change by at most $|m_N|$. This proves \eqref{coupleedge}. For exchanged components reflect $[s,i]\mapsto[s,s-i]$ throughout this comparison. The transverse coordinate changes sign with velocity changed to $1-v_N$. The first and last moduli are preserved and \eqref{coupleedge} transfers back.

\begin{figure}[tbp]
\centering
\begin{tikzpicture}[x=1.0cm,y=.87cm,>=Latex]
 \foreach \x in {0,7}{
 \begin{scope}[shift={(\x,0)}]
 \foreach \y in {0,1,2}{
 \draw[gray!55] (0,\y)--(4,\y);
 \foreach \u in {0,1,2,3,4}{\fill[gray] (\u,\y) circle (1.1pt);}}
 \foreach \u in {0,1,2,3} {\foreach \y in {0,1}{
 \draw[gray!55] (\u,\y)--(\u+1,\y+1);}}
 \ifnum\x=0\relax
 \draw[->,very thick,orange!80!black] (0,0)--(1,0);
 \draw[->,very thick,orange!80!black] (0,0)--(1,1);
 \draw[blue!55!black,thick] (1,0)--(2,1)--(3,1)--(4,2) (1,1)--(2,1);
 \node[below] at (.5,-.14) {$Q$};
 \node[below] at (2.5,-.14) {$G_{s,t}$};
 \else
 \draw[->,very thick,orange!80!black] (3,1)--(4,2);
 \draw[->,very thick,orange!80!black] (3,2)--(4,2);
 \draw[blue!55!black,thick] (0,0)--(1,0)--(2,1)--(3,2) (2,1)--(3,1);
 \node[below] at (3.5,-.14) {$Q$};
 \node[below] at (1.5,-.14) {$\bar G_{s,t}$};
 \fi
 \node[left] at (0,0) {$i$};
 \node[right] at (4,2) {$j$};
 \end{scope}}
 \node at (5.5,1) {$=$};
\end{tikzpicture}
\caption{An extra step with both rewards zero precedes the departure field on the left and follows the arrival field on the right. The identity sums or maximizes over all paths. Blue edges illustrate possible continuations.}\label{fig:intertwine}
\end{figure}

\step{Normalized pairs}
At the first layer of the interval put independent variables $Z_{s,i}$ of law $T$, independent of all departure rewards. Add $Z_{s,i}$ to both outgoing rewards from $[s,i]$. The resulting two variables are independent with laws $X,Y$. Regroup these raw edge variables by their arrival sites. At each arrival take their $\oplus$ sum as $Z_{s+1,j}$ and subtract it from both to obtain the arrival pair. By the independence in the hypothesis, the new $Z$ row is again independent with the prescribed law, independent of all arrival pairs so far and all unused departure pairs. Thus induction gives the arrival environment law on the interval. On each edge the difference between departure and arrival rewards is $Z_{s+1,j}-Z_{s,i}$. These differences telescope along every path with the same endpoints. The sixth moment and the $O(N^{5/3})$ endpoint count on each fixed compact give \eqref{coupleedge} by the union bound.

\step{Completion}
Consequently the last spatial modulus and the upper probability estimate on the last spatial oscillation pass from $\bar G$ to $G$, allowing an extra one in the latter bound. The first time modulus now follows for $G$ by \eqref{transcut}, and the last for $G$ by reversal and \eqref{coupleedge} again. This proves tightness, with identical limits along common subsequences. In the four tests, take departure scores, with strips restricted by vertices and disjoint layers of rewards as before. The reversed slab in the profile calculation has the arrival law, which has the required limit by \eqref{coupleedge}. Independence of the input is used for the original departure slab, without requiring a coupling that preserves this independence. Thus the same proof yields the asserted conclusions.
\end{proof}

