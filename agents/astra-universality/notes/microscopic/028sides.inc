
\subsection{A test for displacements in both directions}

We still work at the chosen recurrent profile. The first two slopes are now positive, so
\begin{equation}\label{shortW}
       s/w\longrightarrow0\,,\qquad
       \lim_{\delta\downarrow0}\limsup W_{\lfloor\delta t\rfloor}/w=0\,.
\end{equation}
For the first fact use $W_h/S_h\geq c$ at earlier translates. Let $b$ be a speed, allowed to vary with $t$, such that $|b-v|\leq C w/t$. For clocks require $b$ in a compact subinterval of $(-1,1)$. We use this condition on long connections in the frame moving at $b$. For any fixed $0<c_0<1$ there are numbers $\epsilon_n\downarrow0$ such that for each large fixed $n$, all sufficiently large $t$ and each integer $l\in[c_0t,t]$ there exists a deterministic displacement $y$ with
\begin{equation}\label{longtest}
      |y-bnl|\leq \epsilon_n n w\,,\qquad
      \E \widehat K_{nl}(y)^-\leq\epsilon_n n s\,.
\end{equation}
Here and below a clock test on a point moment requires the displacement in the specified interior range.

\begin{lemma}\label{signs}
Under \eqref{longtest} there exist constants $c,C>0$ so that, for large $t$ and each choice of sign, there are an integer duration $h$ and displacement $y$ satisfying
\begin{equation}\label{twosigns}
                ct\leq h\leq Ct\,,\qquad
      cw\leq\pm(y-bh)\leq Cw\,,\qquad \E\widehat K_h(y)^-\leq Cs\,.
\end{equation}
\end{lemma}
\begin{proof}
We adapt the two parallel choices in \citet[proof of \texttt{tails:volume}]{U}. Suppose the right side is unavailable along a sequence, meaning that \eqref{twosigns} with positive sign fails eventually for every fixed choice of constants. The left side works by reversing the moving coordinate.

For any fixed $\alpha,D,H>0$ the following event now has probability tending to zero, at any prescribed duration in a fixed compact range in $t$ units. Some pair of stations within $Dw$ of zero in the moving frame has rightward moving displacement at least $\alpha w$ and score at least $-Hs$. Otherwise prepend and append independent links from the hull at $a=\lfloor\delta t\rfloor$. Their moving displacements are at most $C W_a+C\delta w<\alpha w/4$ by \eqref{shortW} for small fixed $\delta$. Cover the two windows with boundedly many translates as in \eqref{manyfree}, condition on a successful pair and use independent hull links with a fixed probability and $O(s)$ cost. This gives a deterministic pair moving right by at least $\alpha w/2$ with a fixed probability of cost $O(s)$, hence \eqref{twosigns} by \eqref{pointtail}. For clocks use the interior consequence of a probability test at sublinear cost as in Proposition~\ref{tailslow}.

\step{Maxima between narrow windows}
Choose $\tau\leq t$ with $b_\tau\sim s$ attaining the running maximum, and $a=\lfloor\delta t\rfloor$ with fixed small $\delta$. Put $l=\tau-2a\ge c_0t$ for some $c_0>0$ uniform at small $\delta$, by \eqref{shortS}. Write $V=Z/s$ for the maximum between two windows of radius $\zeta w$ separated by duration $l$ and displacement $b l$ rounded to a nearest station. Take $\zeta>0$ sufficiently small that both windows fit in the hull at $a$ by translation and that all velocities between them are in a compact interior for clocks. Use the capped version $\widehat V$ for clock moments. We claim that
\begin{equation}\label{Vpositive}
                   \liminf \E(V\vee(-M))\geq0\qquad(M>0)\,.
\end{equation}

Use a path to the target in \eqref{longtest}. The open scores of the consecutive $l$-crossings sum to at least $-o_{\PP}(ns)$, taking $t$ to infinity and then $n$ to infinity. Indeed take an optimizer, choose the maximizing tuple of cut stations for a sum at cost $O(n\log(nt+1))$, and for undirected paths cut as in \eqref{highslabs}. For each fixed $n$, the cuts are tight in $w$ units by \eqref{charge} at $nl$ with the lower trial \eqref{longtest}. For sums the paths with cuts outside a fixed large range have aggregate below the given total by more than the cut entropy with arbitrarily high probability, by the same charge. Thus each crossing score is bounded below in probability in $s$ units at fixed $n$, by the total and \eqref{charge} for the other pieces. In the undirected case each same-face piece has score at most $o_{\PP}(s)$ and displacement $O_{\PP}(s)=o_{\PP}(w)$ by Lemma~\ref{trim} and \eqref{shortW}. By the first paragraph on rightward displacements, each positive moving increment divided by $w$ tends to zero at fixed $n$. The total displacement in the frame has absolute value at most $\epsilon_n n w$. Therefore the sum of the absolute moving increments over all pieces, divided by $nw$, tends to zero in probability in the successive limits.

Track the moving positions by grid centers at spacing $\zeta w/8$, starting at zero and changing to the nearest center only when the error exceeds $\zeta w/3$. The total variation in grid indices is at most a constant times the variation of the positions divided by $\zeta w$, since each change consumes at least $\zeta w/4$ of variation. Thus for every fixed small $\lambda>0$ with probability tending to one in these limits, the variation in indices is at most $\lambda n$. The number of possible lists is at most $\exp(C\lambda\log(2/\lambda)n)$ by compositions and signs, including the intermediate updates on the same-face pieces. In each unchanged step the score is bounded by an exact translate of the window maximum. Round the station for each incoming center and add the fixed rounded displacement of the two windows for its outgoing center. The spare radius absorbs the two rounding errors. On a changed crossing use instead the free upper supremum for that incoming window, taking its positive part.

At a specified list we now have independent upper bounds for successive open crossings, with the window maximum divided by $s$ raised to $-M$ from below. Each upper bound has a uniformly bounded exponential moment of its absolute value at a fixed positive parameter depending on $M$, by \eqref{charge} and the bound on $|b-v|$. At most $\lambda n$ bounds are of the changed type. For centered variables the exponential moment at small argument $z$ is at most $1+C_M z^2$ by Taylor's formula. Thus by exponential Markov and the list count, with probability tending to one the sum divided by $n$ is at most
\begin{equation*}
              \E(V\vee(-M))+C_M\sqrt{\lambda\log(2/\lambda)}\,,
\end{equation*}
with sufficiently large $C_M$. This is uniform for fixed small $\delta,\zeta$ in the stated range. The lower bound on the sum and then $\lambda\downarrow0$ prove \eqref{Vpositive}.

\step{Costs of entering and leaving the windows}
The positive parts of $V$ have a common exponential tail. Thus \eqref{Vpositive} at $M=1$ gives $\PP(V\geq-1/2)\geq p>0$ for sufficiently large $t$, with $p$ independent of small fixed $\delta,\zeta$. Use Lemma~\ref{windowtail} with \eqref{charge} on the prefix and suffix tests to bound all fixed moments of $\widehat V$ uniformly. Sending $M$ to infinity in \eqref{Vpositive} gives $\liminf\E\widehat V\geq0$. By attaching hull links to prescribed ends from both sides, and then attaching just a prefix and using the free mean inequality, we obtain
\begin{equation}\label{negwin}
 \E\widehat V^-\geq 1-C S_a/s-o(1)\,,\qquad
 \E\widehat V\leq C S_a/s+o(1)\,.
\end{equation}
The first bound uses the definition of $b_\tau$. For clocks the links and a fixed interior window crossing are present except with exponentially small probability, and the prescribed pair for the combined displacement passes a fixed-probability test at cost $O(s)$, hence is eligible as before.


\step{Two translates}
For small $\delta$ the first inequality of \eqref{negwin} gives a uniform positive lower bound on the second moment. The variance too is bounded below by taking $\delta$ small in the two mean bounds. For a translate $\widehat V'$ separated by $k(w_t-1)$, with $k$ a fixed large integer, we have
\begin{equation*}
              \E(\widehat V-\widehat V')^2\geq c>0\,.
\end{equation*}
Indeed first truncate both to $[-M,M]$ for a fixed large $M$, with arbitrarily small second norm error by the moment bounds. Then restrict to disjoint tubes of radius $k(w_t-1)/3$ about their respective moving centers. By \eqref{charge} the truncated values change with arbitrarily small probability for sufficiently large $k$ for maxima, including on imposing the truncation directly on the actual score. For sums the change converges to zero in probability up to the same exception by making the excluded contributions smaller than $e^{-(M+1)s}$. The truncated restricted variables are independent. This proves the lower bound, with $k$ fixed independently of small $\delta,\zeta$.

From one start use $k$ consecutive $t$-slabs with displacements at either the left or the right extreme of $I_t$, always choosing the same side. This gives two possible positions with the prescribed separation at cost $O(k s)$ in mean negative part. Now use $j$ successive window experiments of duration $l$ in the two translates. Put an independent $a$-slab before each, taking the center displacement of the interposed link to be the rounded midpoint of the hull at $a$. Thus any chosen ends of the two successive windows on one side can be connected by a hull displacement. Decrease $\zeta$ if necessary to leave this margin. Use the better of the two sums of $\widehat V$'s before exposing any connecting or initial slabs. The differences of the two values on successive trials are independent, centered, have second moments at least $c$ and bounded fourth moments. Their sum has first absolute moment at least $c'\sqrt j$ by H\"older, since its second moment is at least $cj$ and its fourth at most $Cj^2$ by expansion.

The resulting free expected score divided by $s$ is therefore at least
\begin{equation*}
         j\E\widehat V+c''\sqrt j-Ck-Cj S_a/s-o(1)\,.
\end{equation*}
For clocks on absence of a required link or an available crossing use the free stay trial. At fixed $j,k,\delta,\zeta$ this has negligible effect by exponential absence bounds and the moment estimates. Choose $j$ large after $k$, then $\delta$ small by \eqref{shortS}, then $\zeta$ small. Taking $t\to\infty$ contradicts nonpositivity of the free mean. This proves the lemma.
\end{proof}

