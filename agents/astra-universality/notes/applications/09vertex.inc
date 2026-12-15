
\section{Vertex weights with atoms or unbounded support}\label{sec:generalvertex}

Take $\tau=0$ with real nonconstant rewards $\eta$ in Section~\ref{sec:rows}. Assume $(S)$ from Section~\ref{sec:polymer}, and assume either $(R_-)$ there or the following condition for constants $C<\infty$ and $r>\gamma>0$,
\begin{equation*}
 S_\eta(y-a)\leq C e^{\gamma a} S_\eta(y)
      \quad(y,a\geq0)\,,\qquad \E e^{-r\eta}<\infty\,.
\end{equation*}
Write $b=\operatorname{ess\,sup}\eta$, allowing infinity, and use $f,C^v,D_v$ as in Section~\ref{sec:vertex}. Set
\begin{equation*}
 \mathcal V=\{v\in(0,1):f(v)<b\}\,,\qquad
 P(m)=\max_{u\in[0,1]}\{f(u)+mu\}\,.
\end{equation*}
For finite $b$ the complement of $\mathcal V$ in $(0,1)$ is determined by $p=\PP(\eta=b)$. It is empty below the directed site percolation threshold, is $\{1/2\}$ at the threshold, and above it is the closed interval between the two speeds of the percolation cone in horizontal fractions. Indeed apply \citet[Theorem 2.10 and Remark 2.11]{GRS} to $1-b+\eta$. The lower tail is integrable, and the maximum possible weight is one.

\begin{theorem}\label{generalvertex}
For every law just specified, $f''$ exists, is locally H\"older continuous and is strictly negative on $\mathcal V$. For each fixed $v\in\mathcal V$ the differences $C^v$ exist almost surely simultaneously in all sites and target sequences in their definition, and $D_v$ exists and belongs to $(0,\infty)$. For every deterministic sequence $v_N\to v$ in $\mathcal V$, take $m_N=-f'(v_N)$ in Section~\ref{sec:rows}. The field conclusion of Theorem~\ref{directed} holds with $\lambda=-f''(v)/2$ and $D=D_v$. For a fixed velocity outside $\mathcal V$ in $(0,1)$ the field conclusion with that linear centering and positive fixed space and height factors is false.
\end{theorem}

In particular the theorem applies at every interior velocity to the Gaussian and to the sum of an exponential and an independent bounded or Gaussian variable, by Section~\ref{sec:examples}. It includes every bounded nonconstant law at its nonsaturated velocities. As in the preceding application the inputs from \citet{U} are estimates on differences before identifying the field. For real weights and arbitrary atoms their Section L9 compares offers with an interval of real prices.


\begin{proof}
\step{The slope intervals}
Our assumptions give an exponential moment of $|\eta|$ at a positive parameter, by the iteration in Section~\ref{sec:polymer}. The shape and two boundary sums in Section L3 of \citet{U}, with the absolute truncation in the proof of their Corollary L9.3, give a continuous concave $f$, with only interior maximizers in the definition of $P$ for every finite $m$. Write $\mathcal I$ for the open set of $m$ with every such maximizer in $\mathcal V$. Openness follows by compactness of the velocity interval. At a saturated velocity, \citet[Theorem 2.10]{GRS} and symmetry give differentiability with derivative zero. Thus no supporting line at a point in $\mathcal V$ can touch a saturated point. Every slope of support there is $-m$ with $m\in\mathcal I$. For $m\in\mathcal I$ we have \eqref{nonsat} when $b$ is finite. Indeed the maximizers form a closed interval by concavity. The left and right derivatives of $P$ are its two extremes, by comparing the change of the maximum at $m$ and $m+h$ using a maximizer at each and taking limit points.

\step{Stationary differences}
Use the uniform equilibrium estimate of Theorem P15.3 of \citet{U} for $\beta\eta$ at parameter $\beta m$ divided by $\beta$, $\beta\geq1$. It is uniform for $m$ on compact subintervals of $\mathcal I$, also with their alternative left-tail hypothesis, the displayed condition above. This verifies the inputs of their Corollary L9.3. In the first limiting argument of Proposition L3.1 there, the difference of the scaled pressure and $P$ is bounded by $\beta^{-1}\log2$ by counting paths. The recursion passes to the maximum with the same error. Their extension in Corollary L9.3 gives all the conclusions needed from Proposition L3.1, including the identification of these limiting differences and the centered tail estimate. In particular, $f$ is differentiable on $\mathcal V$, each $m\in\mathcal I$ has a unique maximizing $v$ with $m=-f'(v)$, and the asserted almost sure statement holds for $C^v$.

Set $H^m_s(i)=C^v([s,i],0)$. The axis means are $P(m)-m$ and $P(m)$. Recovery and independence give \eqref{rec} and the row independence, just as in Section~\ref{sec:vertex}. The means give \eqref{meanrow}, and the centered tail bound gives \eqref{momrow} by integration as in the polymer case.

\step{The test on a row}
Here we specify the estimate used, since the nonnegative constant in the comparison in Section L9.3 need not by itself give a positive variance. Write $d=-m$. The unbinned comparison at the end of Section L9.3 of \citet{U} gives the vector estimate of their Proposition N14.1 with a nonnegative limit $\delta(d)$ for the marked mass $q_k$. For unbounded or signed rewards use the proof of their Theorem L9.2 and Corollary L9.3 through this estimate. The reference measure counts the children of the current cell with the newly visible coordinates under their product law. The two refined measures need not be equivalent. In the signed comparison of L9.3 the cost of discarding part of the marked density before dividing by the width is bounded by the entire discarded mass at that parent, also on refinements of zero ordinary probability. Its relative contribution uses the ordinary upper bound there. Thus the first-moment version of N14.1 applies to bounded tests. When clearing a box of time radius $2T_0$ one can use the absolute cutoff $C\log k$ and pay $O(T_0\log k)$, choosing the exponent of $T_0$ strictly smaller than the exponent in the station error. The inverse power in the cutoff failure is arbitrary by the exponential tails and the polynomial number of sites and sources in this comparison.

Their stationary row with arrival rewards has centered values
\begin{equation*}
 C^v([0,-j],0)-dj=W^m(-j)\,.
\end{equation*}
By the linear test in Section L9.3 its variance increments are $d^2+2q_k$. Thus $D_v=d^2+2\delta(d)$ and the insertion estimate of Proposition L3.1, extended in Corollary L9.3, gives a positive lower bound locally. In fact the two expected squared positive parts above the axis means have positive sum since
\begin{equation*}
 \min(P(m)-m,P(m))\leq f(v)<b\,.
\end{equation*}
Here station distances $k$ and $-k$ have the same variance by translation.

Use the last paragraph of Section N15.1 of \citet{U} with this $D_v$ as in the completion in Section L9.3. The second derivative in the comparison of prices has coefficient $\delta(d)+d^2/2=D_v/2$. Only the total coefficient needs a strictly positive lower bound. The error for $l$ observations at diameter $N$, after averaging over gaps, is bounded by $C(N^{-\rho}+lN^{-7/16}+N^{-1/2})$ for some $\rho>0$. Thus $l\leq N^{1/8}$ and \eqref{momrow} at order eight give the price estimate by their Lemma C9.1. Reflecting both the test prices and Brownian motion gives \eqref{pricepower} at $D(m)=D_v$, uniformly on compact subintervals of $\mathcal I$.

Apply Theorem~\ref{fromprices} on each component. The derivative $P'$ has inverse $-f'$ on the corresponding velocity interval and $f''(v)=-1/P''(m)$ there, proving the regularity and identifying both constants.

\step{Saturation}
At a saturated velocity the derivative vanishes. Every score on $N$ steps is at most $bN$ with the departure convention. Thus after centering its limit at equal transverse positions would be nonpositive almost surely, incompatible with the one-point law used in Proposition~\ref{missing}.
\end{proof}

