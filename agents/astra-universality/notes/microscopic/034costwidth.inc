
\section{A width estimate for undirected steps}\label{sec:firstwidth}

\begin{proposition}\label{firstwidthbound}
For every $\epsilon>0$, uniformly at admissible caps and fixed label margins,
\begin{equation}\label{Wcost}
                        W_T\leq C_\epsilon T^\epsilon S_T^2\,.
\end{equation}
\end{proposition}

We use the comparison for two searches in \citet[Sections 16 and 17]{Apps}, following \citet[Section F12]{U}. It gives an increase in the expected maximum when the two starting stations are moved apart. We average over finite depths and compare only inside a fixed lag interval. This requires just first moments and uses neither a stationary potential nor the row estimates in those papers. We detail the inputs of the finite comparison to remove reliance on any unverified estimates from the project drafts.

\subsection{Inputs of the two-search comparison}

Write $g(z)=\nabla\mu_B(z)$ for $z\ne0$ and $\gamma_0=\alpha/(1+\alpha)$ with $0<\alpha\leq1$ from Proposition~\ref{gradient}. Uniformly for $z,w\ne0$,
\begin{equation}\label{diffdef}
 |g(z)-g(w)|\leq C
 \left(\frac{\mu_B(z)-g(w)\cdot z}{|z|}\right)^{\gamma_0}\,.
\end{equation}
Indeed scale $z$ to unit norm. Move a distance $h\leq1/2$ opposite a component of largest absolute gradient difference. The nonnegative function $\mu_B-g(w)\cdot(\,\cdot\,)$ at this new point is at most the old value minus $h |g(z)-g(w)|$ plus $C h^{1+\alpha}$. Take $h$ a sufficiently small fixed multiple of $|g(z)-g(w)|^{1/\alpha}$.

Thus Lemma 15.2 and Corollary 15.3 of \citet{Apps} apply. Their inputs are \eqref{diffdef} and the cost, raised-cost and trace estimates of Section~\ref{sec:costs}. In particular along a walk within $E$ of minimizing cost for its own endpoints in a rectangle, every subarc passing a specified site there with diameter at least $r_0\ge C E$ has chord gradient within
\begin{equation}\label{coneangle}
             C\sum_r (u_r+E/r)^{\gamma_0}
\end{equation}
of the whole chord gradient. Take dyadic radii $r$ starting from $r_0$ up to the diameter of the walk, with each at most a fixed multiple of the smaller side. Use the local tests in that corollary with $u_r$ small, $u_r^6 r\ge C$ and failure at a site at scale $r$ at most $C r^C e^{-c u_r^5 r}$. The bound concerns the chord in path order and includes a lower bound $c r$ for its size when the arc has diameter between $r$ and $2r$. In particular a prescribed small fixed tolerance costs $C e^{-c r_0}$ when $E/r_0$ is sufficiently small. Use $u_r=u_*(r_0/r)^{1/8}$ with small $u_*$. The geometric series in \eqref{coneangle} converges even if the larger scales extend without bound.


Take $k$ large, $L$ an integer in $[k^b,3k^b]$ for a large fixed $b$, and $B$ admissible at $k$. In the closed horizontal strip of depth $L$ let $Q_i$ be the least cost from $(i,0)$ to any station $y$ on the final face with terminal charge $-my$. The centered free value is
\begin{equation*}
                  F_L(i)=-Q_i-mi-LP(m)\,.
\end{equation*}
In Sections 16 and 17 of \citet{Apps} take the depth coordinate as time here, $d=m$ and $b(d)=P(m)$ in the notation there. For $|i|\leq 2k$,
\begin{equation}\label{launchmean}
                   \|F_L(i)\|_2\leq C\sqrt L\log^C(2+L)\,.
\end{equation}
With rapid error the searches are unchanged by restricting to the rectangle of stations $[-L^2,L^2]$. In fact every walk of price within $k^{1/32}$ of its own minimum has displacement and diameter at most $C L$ and has whole chord gradient within $C L^{-\gamma_0/3}$ of $(m,-P(m))$. These conclusions on walks hold also at nearby labels.

For the proof test the rounded contact displacement by the open trial of Lemma~\ref{fpfree}, using its high probability estimate. Outside a sufficiently wide linear range the cone estimate summed over the terminal side excludes every competitive end with exponentially small error. The total cost is thus $O(L)$, so a prefix reaching distance $C L$ is excluded by loop erasure and Lemma~\ref{boundedcost} for large enough $C$. On the resulting box \eqref{costentropy} bounds the plane errors by $C\sqrt L\log^C(2+L)$ with rapid error. Hence the same bound holds for the centered free value and for the norm deficit of the whole chord, giving the gradient bound by \eqref{diffdef}. On the exceptional events the values have polynomial bounds in each fixed norm by the deterministic vertical trial and summing the cone tails outside distance $C B L$. This proves \eqref{launchmean} and the localization including moments. We use these estimates also when a fixed multiplicative change is made in the range of $L$.


For $k/2\leq j\leq k$ take the two starting stations $0,j$ with initial prices $0,mj+\ell$ in this rectangle. Let $\ell$ range through $[-\kappa_0 j,\kappa_0 j]$ with $\kappa_0$ positive and less than one eighth of the label margin. Denote the least combined price by $U$ in this paragraph. Color a vertex according to the strictly better arrival from these two offers, red for $0$ and blue for $j$, ignoring the finite set of tied lags. A site of a route priced within $h$ of $U$ with both colors at distance at most $h$ is called a contact of the searches. It is unrelated to a velocity contact.

We use Corollary 16.8 of \citet{Apps} in its first case. At a contact of allowance one, the integrated expected number of failures of local tests of radius $O(r)$ and failure probability at most $C\exp(-cr/(\log r)^\delta)$ at a fixed site tends to zero on summing over dyadic scales from any diverging radius up to a polynomial bound, for $\delta<1/120$. Integration here uses Lebesgue measure on the indicated lag interval. The hypotheses of that proof follow as follows.
\begin{enumerate}
\item The localization input in Lemma 16.1 is the estimate just proved, with \eqref{coneangle}. A gradient sufficiently close to $(m,-P(m))$ forces a time increase at least a fixed fraction of the chord size by the cone bound. The two colors near their roots are strict by \eqref{costlower} and the short coordinate paths.
\item Lemmas 16.2--16.4 use this localization, planarity and the separating sets in the proof of Lemma 13.2 there. Lemma 16.5 in the first case uses Lemma 14.1, Corollary 14.2 and the dyadic cover proved within Lemma 16.5. For its subadditive rate limit one can divide into identical integer multiples and a bounded remainder as for \eqref{pside}. In Lemma 16.6 the cited disjoint occurrence estimate is Lemma~\ref{disjoint} here, applied in finite boxes and then by exhaustion.
\item The redraw and counting argument of Proposition 16.7 then uses these inputs, the trace bounds of Lemma 14.3 there and Lemma 15.2 as checked above. Neither the straightness assumption (16.5) there nor the second choice in that proposition is needed. The proof of Corollary 16.8 uses just that proposition and Lemma 16.3. All counts in these arguments use $L$ only through the localization and polynomial box bounds, valid throughout our range.
\end{enumerate}


\subsection{A truncated integral}

Choose an integer depth $\mathsf L$ uniformly on $[\lceil k^b\rceil,2\lceil k^b\rceil]$, independently of the costs. Define
\begin{align*}
    D_j&=F_{\mathsf L}(j)-F_{\mathsf L}(0)\,,&
    H_j(\ell)&=\E\max(F_{\mathsf L}(0),F_{\mathsf L}(j)-\ell)\,.
\end{align*}
\begin{lemma}\label{lagfixed}
For sufficiently large fixed $b$ there is an integer $d_k\asymp\log k$ such that the following holds uniformly for $k/2\leq j\leq k-d_k$. If $1<A\leq\kappa_0 j$ and $\PP(|D_j|\leq A-1)\geq 3/4$, then
\begin{equation}\label{lagup}
      \int_{-A}^A(H_{j+d_k}(\ell)-H_j(\ell))\dd\ell\geq k^{-o(1)}\,.
\end{equation}
The last bound means at least $k^{-\epsilon}$ for each fixed $\epsilon>0$ and sufficiently large $k$.
\end{lemma}
\begin{proof}
Condition on the depth, retaining the hypothesis about $D_j$ only after averaging. In the infinite strip the two-start price is $Q_0-(D_j-\ell)_+$. Thus the integrand is the expected price saving. Restrict both prices to the rectangles, with rapid integrated error. Apply the exposure and outward translation in Section 17 of \citet{Apps}, using the first choice of parameters there. Here is the precise part of the proof being used.

At almost every lag, read the edges when the first endpoint is settled by the two-source distance search. Assign the cost to the unchanged address for a red read, translated by $d_k$ to the right for blue, keeping the first assignment and filling unused addresses with independent costs. The choice before reading gives the product law at fixed lag, as proved in Section 17.1 there. Set $d_k=\lceil C_4\log k\rceil$ with $C_4$ large. The exclusion of collisions on entirely strict routes of price at most $U+1$ uses just the alternating endpoint argument of Section 17, \eqref{coneangle} above a sufficiently large multiple of $\log k$ and the whole gradient estimate. In detail, a red site close to the translated position of a vertex of an entirely blue such route forces an almost horizontal chord of that route. Extend the red prefix to the right boundary along a horizontal row to get the intersection. The prefix itself is disjoint from the blue route. The opposite colors and left boundary give the other exclusion. This also leaves a box of radius $o(\log k)$ at every translated blue visit entirely blue in the old array. The failures have probability at most $C_M k^{-M}$ for any prescribed fixed $M$ by taking $C_4$ large depending also on $M,b$. On success the translated ordinary winner gives nonnegative saving. The integrated error on failure is $O(k^{-2})$ on choosing $M>2b+5$, since the rectangle prices have absolute value at most $C B L^2$.


Fix $0<h_0<1/10$. With probability at least $3/4-o(1)$ after averaging over the depth we may test the full interval
\begin{equation*}
                 [D_j-h_0/2,D_j-h_0/4]\subset[-A,A]
\end{equation*}
and use Lemma 17.3 of \citet{Apps}. Its proof compares arrivals to a midpoint of a blue individual winner with three terminal prices at labels $m,m\pm k^{-8}$. The estimates required for the comparison are the whole gradient bound after \eqref{launchmean}, the sum \eqref{coneangle} at radii of order $L$ with $u_r=r^{-1/8}$, and Proposition~\ref{gradient} on the unit circle. Taking $b$ large makes the gradient errors $o(k^{-8})$ and forces the reversed order of the crossings there. The expected width of the bracket between the exterior starts $-2k,2k$ is $8k\cdot k^{-8}$ in the infinite strip by translation, with rapid error for the rectangle. Thus the lemma needs no comparison with an infinite potential.

For these lags the construction following that lemma gives two routes within $h_0$ of the winning blue price, one from the red root and one entirely blue, through a common vertex $x$. A minimizing prefix of the former is red up to the step to $x$, so $x$ is a contact of allowance one, away from the terminal side. Put $r_*=\lceil \log k/(\log\log k)^2\rceil$. The first choice of local tests at $x$ in Section 17.3 there uses \eqref{coneangle} down to fixed multiples of $r_*$, with $u_r=(\log r)^{-1/900}$ below the global logarithmic cutoff. These extra scales contribute $o(1)$ to the angle error and have local failure exponent $\delta=5/900<1/120$. The trace and raised-cost tests at scale $r_*$ have exponentially small local failure by Section~\ref{sec:costs}. The integrated expected lost length of lags is $o(1)$ by the contact estimate.


Now use the cheaper trial in Section 17.3 there. Its comparison of the two chords follows from Proposition~\ref{gradient} and the just checked angle and trace tests. It replaces a final part of the blue prefix by a join and a stretch of the red prefix, with a positive fraction of order $r_*$ of expensive edges on the latter, using Corollary 14.2 there. Translated addresses of the red edges except possibly the last one are fresh because the translated box is blue and both old endpoints were red. Requiring the fresh edges of the replacement to have cost sufficiently close to the essential infimum costs conditional probability at least $\exp(-C r_*)$. The proof there gives saving at least one, with the retained edges collision-free. The assignment of fresh costs is conditional on the old array at fixed lag. The use of a random interval of lags above is an integration of these conditional estimates.

The expected length on which this improvement can be tried is at least $h_0/8$ after averaging over depths for large $k$. The integral is at least $(h_0/8)\exp(-C r_*)-O(k^{-2})$. This proves \eqref{lagup}. The only use of the restriction to $[-A,A]$ is inclusion of the displayed test interval and domination of the integrated failures by those on the full lag range.
\end{proof}


\begin{proof}[Proof of Proposition~\ref{firstwidthbound}]
Take $k=w_T-1\asymp W_T$, an integer between $c T^{1/3}$ and $CT$. Increase $b$ if necessary. The cap is admissible at $k$. For $j\leq k$ take two stations in the hull at separation $j$, and prepend an independent open crossing of duration $T$ from zero to either of them. The joining horizontal edges belong only to the closed strip. The two initial losses have mean at most $C S_T$ by \eqref{pointtail}. Thus
\begin{equation}\label{telhold}
        \tfrac12 \E|D_j|\le
      \E(F_{\mathsf L+T}(0)-F_{\mathsf L}(0))+C S_T\leq C' S_T\,.
\end{equation}
Indeed the two free values at the join have the same mean, and their maximum has additional mean $\E |D_j|/2$. For the last inequality the average over depths cancels except at $2T$ boundary terms, at cost $O(T k^{-b/2}\log^C k)=o(1)$ by \eqref{launchmean}.

Take $A=C_5 S_T$ with $C_5$ sufficiently large for the probability test of Lemma~\ref{lagfixed} by \eqref{telhold}. If $A>\kappa_0 k/2$ the claim already holds. Otherwise use that lemma summing down from $k$ in steps of $d_k$ to the last station at least $k/2$. Since
\begin{equation*}
    0\leq H_j(\ell)-\E F_{\mathsf L}(0)-(-\ell)_+
                 \leq\E |D_j|
\end{equation*}
by Jensen and Lipschitz continuity, telescoping gives
\begin{equation*}
                  c (k/d_k) k^{-o(1)}
                       \leq 2 A\,\E|D_k|\leq C S_T^2\,.
\end{equation*}
This is \eqref{Wcost}.
\end{proof}

