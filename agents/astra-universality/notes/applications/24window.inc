
\subsection{Refining the reports}

\begin{proof}[Proof of Theorem~\ref{ucoeff}]
We apply the growth argument of Section L9.3 of \citet{U} to the measures here. First fix all principal constants, including the lag, choosing the loss fractions so that two independent ordinary histories have at least $J/2$ joint successes for \eqref{urefine} and \eqref{urepupper}, with $i+l\leq J$, except on probability $O(n^{-\eta})$ for some fixed $\eta>0$. This includes the flag probabilities. The pair in the second history can differ from the first, and the geometric parameters at a given level agree. The success test at $i$ is measurable at those parent reports. Let $\delta$ be the principal exponent in \eqref{urefine}.

At the first passing fine report with sufficient width, the ratio $b_i/a_i$ is bounded by
\begin{equation*}
 C B^2\#c\, A_i\leq n^{4\zeta}=L_*\,,
\end{equation*}
for large $n$ by \eqref{uareas}, \eqref{uself} and $\lambda_i\geq 1/A_i$. Here $B$ is again the cap. Retain the weighted samples reaching this stopping level. The loss in each experiment is $O(n^{-\eta_f})$ with $\eta_f>0$ possibly depending on $\zeta$, including exclusions. Thus on each principal report the retained measure is dominated by $L_*$ times ordinary probability. In fact the ancestor maps are the same in both experiments. Pull a principal event back to each fine report intersected with first success there, apply the bound and sum over these disjoint ordinary events, as at (M14.3). In particular there is no hidden singular part on reports of ordinary density zero.


Write $M_i^j$ for the retained density relative to ordinary probability on principal reports of experiment $j=1,2$, taking zero on the flag. These are bounded nonnegative martingales in the independent ordinary experiments. Write $\mathcal F_i$ for their joint report information, $X_i=M_i^1-M_i^2$ and $d_j=M_i^j$. Let $e_j$ be the difference between full and retained weighted densities on the parent, divided by $a_i$, taken zero where $a_i=0$ and on the flag. Thus $\E e_j\leq C n^{-\eta_f}$. On a joint success, replacing $b$ in \eqref{urefine} by the retained refined density costs at most $a_i e_j$, including the loss on refinements of zero ordinary density. With $d'=d_j$ the resulting left side is
\begin{equation*}
 a_i \E\big[|M_{i+l}^j-d_j|\mid\mathcal F_i\big]\,.
\end{equation*}
In this formula $a_i$ is the current experiment's density. By \eqref{urepupper}, division by $\lambda_i$ costs only a bounded factor on the two expressions. Use the triangle inequality on the common measure, with $\int\mathfrak a\dd\lambda_0\geq c_*$. By conditional independence and Jensen, each single conditional absolute increment is at most the conditional absolute increment of the difference. Thus for a fixed principal constant $C_1$,
\begin{equation}\label{ugain}
 |X_i|\leq C_1\left(\E[|X_{i+l}-X_i|\mid\mathcal F_i]+R_i\right)\,,\qquad
 R_i=e_1+e_2+n^{-\delta/2}(1+d_1+d_2)\,.
\end{equation}


For $1<p\leq3/2$ put $\Lambda=1+c_1(p-1)$ with $c_1>0$ small depending only on $C_1$. On success, \eqref{ugain} gives
\begin{equation}\label{uincrease}
 \E[|X_{i+l}|^p\mid\mathcal F_i]
 \geq \Lambda |X_i|^p-C L_*^{p-1}R_i\,.
\end{equation}
Indeed, with $x=X_i$, $Y=X_{i+l}-x$ and $m=\E[|Y|\mid\mathcal F_i]$, Taylor's inequality with the integrable singularity at zero and conditional Cauchy--Schwarz give a gain of at least
\begin{equation*}
 \frac{p-1}{2}\E\left[\frac{Y^2}{(|x|+|Y|)^{2-p}}
                 \ \middle|\ \mathcal F_i\right]
 \geq \frac{p-1}{2}\frac{m^2}{(|x|+m)^{2-p}}\,,
\end{equation*}
taking $0/0=0$. This suffices for $m\geq |x|/(2C_1)$. Otherwise $|x|\leq2C_1R_i$ and $|x|\leq L_*$, giving the error term.

Start at zero. At joint successes advance by $l$, using \eqref{uincrease} with discount $\Lambda^{-1}$, and elsewhere take a single step using Jensen. Iterate up to $J$. Every successful step accounts for at most $l$ successful indices including those skipped, and each error can be charged at most once. With $Q$ equal to one plus the two total masses for the sign we have $\E |X_J|^p\leq L_*^{p-1}Q$. Thus
\begin{equation*}
 \E |X_0|^p\leq C L_*^p n^{-\eta}
  +L_*^{p-1}Q\Lambda^{-J/(2l)}
  + C J L_*^{p-1} Q (n^{-\eta_f}+n^{-\delta/2})\,.
\end{equation*}
Choose $\zeta$ small enough that
\begin{equation*}
 6\zeta<\eta/2\,,\qquad
 4\zeta<\frac{c_J}{4l}\inf_{1<p\leq3/2}
                   \frac{\log(1+c_1(p-1))}{p-1}\,,
\end{equation*}
then $p>1$ close enough to one that $4\zeta(p-1)<\min(\eta_f,\delta/2)/2$. Finally $Q\leq C_\xi n^\xi$ for every $\xi>0$ by Corollary~\ref{umarkmass}. Take $\xi$ smaller than half the remaining saving. By independence and Jensen we have
\begin{equation*}
 \E\big|M_0^1-\E M_0^2\big|\leq C n^{-c'}\,,
\end{equation*}
for some $c'>0$. Replacing $\E M_0^2$ by the full mass for that sign costs $O(n^{-\eta_f})$.

\step{The full profile}
Compare $(F,G)$ with $(-N,N)$ and take $\|g\|_{\rm BL}\leq1$. On each nonflag initial report use the ordinary price profile computed with all masked costs set to zero. It is determined by that report. Use $g$ on this profile after $P$, and the value zero on the flag. As in Proposition F4.1 the modified minima exist because a simple path saves at most the sum of finitely many original costs, and distant launches are excluded by \eqref{upricecone}. A coordinate walk between the first and last contacts with the altered edges restores a trial in the original graph for at most $C B T_0$ extra cost. This uses $D W_0\leq C T_0$ and applies at every station. Monotonicity bounds the other difference. For a weighted profile use also Lemma~\ref{useam} on the original array with exponent below $1/4$. Thus after pinning and division by $\sqrt N\asymp n$ the test error is $O(n^{-1/2})$ outside arbitrarily small polynomial errors. The initial comparison just proved applies to the report test, with all mass factors in the profile error bounded by $C_\xi n^\xi$. Restore omitted masses for both experiments. Subtracting the two signs proves \eqref{usigned} with a fixed positive power.

In the sum defining $B_{ab}$ there are $2(b-a)-1$ terms and at most $2n$ have separation below $n$. Including the missing main term, their errors are at most $C_\xi(2n+1)n^\xi$ by Corollary~\ref{umarkmass}. Applying \eqref{usigned} to the others gives \eqref{usignedsum} after decreasing $c$. Scaling $g$ proves the theorem.
\end{proof}

