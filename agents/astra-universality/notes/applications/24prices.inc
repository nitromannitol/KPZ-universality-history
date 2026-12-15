
\subsection{Prices from an old filling}

We verify the exterior hypotheses for Proposition~\ref{urelative}. On each list we allow a prescribed small fraction of failures. On ordinary samples off the flag, or on included weighted samples, this costs at most $O(n^{-c})$ in probability or mass for some $c>0$. The constants and power on the principal list are independent of the fine list. We call the initial array old, by comparison with a fresh independent fill of a mask.

Apply Lemma~\ref{ufork} at the center giving the report. At the passing levels the old stem at $-4T_i$, both arms at $4T_i$ and the two last visits to $2T_i$ are within some fixed distance $L_*$ of the moving origin in $W_i$ units. Here the old graph may be displaced. Indeed the off-center error in time is at most $T_i/16$ and the spatial offset is at most $\epsilon_x$. The return and localization bounds apply with rapid error. Fix $L_0\geq L_*$, $D>L_0+4$, also covering the required common margins, in the order specified below. Use \eqref{uextwidth} with these choices.


\step{The exterior inequalities}
Use the argument through (M16.5) of Lemma M16.3. Write $Z^\star(p)$ for the maximal negative arrival price at $p$ minus $dx+bt$ and $E^\star(p,q)$ for the maximal raw $R$ from $p$ to $q$ within the strip in option $\star$. Use $\circ$ for the old option. At the old sites $p_-$ on the stem and $q_Y$ on arm $Y$ at the levels $-4T_i,4T_i$ take the pin and centerings
\begin{equation*}
 p_*=Z^\circ(p_-)\,,\qquad Z_Y=Z^\circ(Y)\,.
\end{equation*}
The repeated tests give $|Z^\circ(q_Y)-p_*|\leq C A_i$. For the upper bound use the old portion between these stations, contained in $[-8T_i,8T_i]$ by the return bound, for the lower bound an ordinary open trial between them. When converting a trial or path along the seam in either direction at most $O(n^\nu)$ crossings or exceptional costs require correction, costing $o(A_i)$ by Lemma~\ref{useam}. Missing links admit bounded detours. For the ordinary trial take a selected open optimum, using the same length estimates.

For each $p'$ in the enlarged parent the lower trials give
\begin{equation*}
 -C A_i\leq E^\circ(p_-,p')
    \leq Z^\circ(p')-p_*
    \leq Z^\circ(q_Y)-p_*-E^\circ(p',q_Y)
    \leq C A_i\,.
\end{equation*}
Corrections in the open trial near a terminal on the seam may use the ambient strip. Compare the old prices to the prices at $p'$ and at both terminals of every other option on the same old array by Lemma~\ref{useam}. Interior arrival prices are allowed there by the launch margin. Since
\begin{equation*}
 E^\star(p',Y)\leq Z^\star(Y)-Z^\star(p')\,,
\end{equation*}
this gives the upper bound in all the exterior inequalities. Indeed the portions before first and after last contact, and each bypass, use unaltered data in that option. For bottom and top lower prices use the old stem to $p_-$ or the old tail from $q_Y$ and the corresponding open connection to or from the face. These portions avoid the parent and the seam until arrival or after leaving. They are thus exterior trials for every option, including in the last-departure rule. This verifies the price bounds with a fixed $B_0$ on all required windows, including the two extreme positions of \eqref{uextwidth}.

\step{Checking the width}
The two old last stations at the upper face are within the indicated extremes. Their continuation gap \eqref{ugap} is therefore at most $B_i$ by monotonicity. Choose $\sigma>0$ in Proposition~\ref{udelayed} so small that $12\lceil n^\sigma\rceil$ is less than the smallest $T_i$ on this list. With its $\delta>0$, the condition $B_i\geq n^\delta$ now holds on all these good levels except on probability and absolute marked mass $O(n^{-c})$. Do this separately for the two lists. Choose $\epsilon<\delta/3$ small enough for the interval bounds throughout Section~\ref{sec:ucompare}, then $\nu<\epsilon/20$. We can take smaller powers for each use of the return bound.

\step{Fresh filling and witnesses}
For the conditional tests of Section~\ref{sec:ucompare} use the repeated tests with the parent mask as replacement set. On $I$ the ordinary upper and lower requirements are the two tests already given, including translated windows. The fixed open intervals of the rest of the construction are separated from the possible center times by at least a fixed fraction of the height. Thus the additional trials, gates, bounds on link failures and the exterior requirements for rewards are covered by the separated band estimate. In particular, the probabilities of \emph{exterior} failures can be made sufficiently small by the order of choices in Section~\ref{sec:ucompare}. The number of intervals in a fixed geometry can be large. The tests on a band of separated times can be grouped into a single test per level, using the total failure bound there. For example, \eqref{ulocalbound} with $z=60\log L$ pays the $O(L)$ link count and conditional threshold $L^{-12}$ before the frequency estimate. The constants for the trial and sign probabilities at a passing exterior may then be small but fixed.

For unrestricted bridge and localization errors after the refill, apply Markov's inequality with threshold $n^{-M_1}$ for each deterministic cell. The means permit every inverse power prior to the polynomial union. All these estimates precede observation of a chosen meeting. When a report is given, require the sum of its two densities restricted to successful old witnesses to be positive. This is an exterior condition. Every successful old sample satisfies it except on a null set by integration. Select a witness from the normalized sum, independently of the new fill. It fixes the pin and centerings for the local tests even if only the weighted density is positive. Thus the conclusions \eqref{uself} and \eqref{urefine} hold at passing reports with the stated failure bounds. The constants needed for a single fine history can differ from those on the principal list.

