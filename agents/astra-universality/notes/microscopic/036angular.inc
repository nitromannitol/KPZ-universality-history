
\section{Motion on long connections}\label{sec:motion}

We give a deterministic consequence of the two estimates of Proposition~\ref{bigbox}. A path can be specified only at a list of cuts. The conclusion controls its chords down to the length at which the error and any excess over the best cost become comparable to the duration. First work in units of a retained time, with $F$ as in \eqref{Fdef}. Thus $F\geq0$, $F(0)=F'(0)=0$, and by \eqref{qtop} and \eqref{locgrad}, $F^*$ and the H\"older norm of $F'$ are bounded on each fixed compact interval.

\begin{lemma}\label{descent}
Fix $A\geq2$, $0<\beta<1$. Choose $D$ sufficiently large in terms of $A$ and these compact bounds. Consider increasing times with gap at most $d$, positions at the times and real additive scores on the resulting path. Let $H\geq1$ and $E\geq0$. On each subarc of duration $l>0$, displacement $x$ and score $R$, assume
\begin{align}
 R&\leq -p x + l F^*(p)+H(1+l)^{1-\beta}+E
                                      &&(|p|\leq D)\,,\label{upperlinear}\\
 R&\geq -l F(x/l)-H l^{1-\beta}-E
                       &&(l\geq1,\ |x|\leq D l)\,.\label{lowerchord}
\end{align}


Write $z_0$ for the whole chord velocity. Suppose $|z_0|\leq D$ and $|F'(z_0)|\leq A$, or assume instead that the whole path has score at least $-H(1+l)^{1-\beta}-E$ at its duration $l$. Then on every subarc with
\begin{equation}\label{anglen}
                      l\geq L=C(H^{1/\beta}+E+d)
\end{equation}
one has
\begin{equation}\label{comparechord}
 \frac{|x|+|R|}{l}\leq C_1\,,\qquad
 |F'(x/l)-F'(z_0)|\leq
                  C_1(H l^{-\beta}+E/l)^{\gamma_0}\,,
       \qquad \gamma_0=\alpha/(1+\alpha)\,.
\end{equation}
The constants are independent of $H,E,d$. On shorter subarcs $|x|+|R|\leq C_1 L$, provided either the whole duration is at least $L$ or the alternative lower bound on the whole score holds.
\end{lemma}
\begin{proof}
For a whole chord of length at least $L$ satisfying the alternative, test \eqref{upperlinear} at $p=\pm1$. It follows that $|z_0|\leq C_2$ for fixed $C_2$ from the compact bounds. Taking $p=F'(z_0)$ then gives $F(z_0)\leq C_3(H l^{-\beta}+E/l)$. Here and below choose $D$ to include each fixed velocity and slope range needed. The inequality
\begin{equation}\label{deficitF}
        |F'(z)-F'(y)|\leq C_4\big(F(z)-F(y)-F'(y)(z-y)\big)^{\gamma_0}
\end{equation}
holds on each fixed bounded range, by moving $z$ a short distance towards $y$ as in \eqref{diffdef}. Indeed move a small constant times $|F'(z)-F'(y)|^{1/\alpha}$, which is at most $|z-y|$ by \eqref{locgrad}. Thus $|F'(z_0)|\leq1$ if $C$ is large, using $y=0$.

Compare a parent of duration $l$ and chord velocity $y$ with a contained subarc of duration $l'\in[l/4,l]$, $l'\ge L$, and chord velocity $z$. Suppose $|F'(y)|\leq A+1$. This implies $|y|\le C_5$ since the subgradient inequality with $F^*$ at $\pm(A+2)$ bounds every such velocity. Put $p=F'(y)$. Apply \eqref{lowerchord} on the parent and \eqref{upperlinear} at $p$ on the at most two complementary arcs. For the child one obtains
\begin{equation*}
          R'\geq -p l' z+l' F^*(p)-C_6(H l^{1-\beta}+E)\,.
\end{equation*}
The lines at $\pm(A+2)$ on the child now force $|z|\leq C_7$, and the line at $F'(z)$ bounds its deficit in \eqref{deficitF} by $C_8(Hl^{-\beta}+E/l)$. All constants defining the velocity ranges here can be taken using just $A$ and the bounds on $F^*$ at $\pm(A+2)$ and $\pm1$, with $C$ large. Thus the original $D$ suffices on choosing it also above the derivative bound on these ranges.

From any requested subarc of duration at least $L$ extend by successive cuts until at least twice as long or the whole path is reached. Each extension gives a ratio at most three since $L\ge d$. Compare in reverse order. The sum of the gradient errors is at most $C_1(H l^{-\beta}+E/l)^{\gamma_0}$ at the requested length by geometric summation, including a possible last incomplete doubling. Taking $C$ large makes this at most one and closes the induction. The score bounds in \eqref{comparechord} follow from the two tests at these bounded velocities.


For a shorter subarc extend to a duration in $[L,2L]$ or take the whole path. Its score is bounded below by $-C_1 L$ in either case. Use the line at zero on the complementary pieces to obtain the same type of lower bound on the subarc. Then use the lines at zero and $\pm1$ on it.
\end{proof}

There is a version requiring upper and lower tests only locally. Fix a position and a time, and a path with a visit in the unit box about them. Consider a nested list of intervals starting at this visit, ending at the visit instead if desired. To compare chords on this list with successive duration ratios in $[1,4]$, all but one in $[2,4]$, it suffices at each dyadic size $J\geq1$ to require \eqref{lineupper} and \eqref{shapelower} in a box of radius $D J$ at the given center. In fact, when the parent duration lies in $[J,2J]$ and its velocity is bounded by $C_5$, its endpoints are in the box. The upper bound on the complementary piece uses just the far parent endpoint in this box. The upper bound on the child needs only the endpoint at the visit. Thus the proof goes through with $\beta=\eta/2$ and $H=C z$ uniformly on success of these local tests. For the final bound on short pieces one may first apply this argument to all shorter prefixes with one end at the visit, using that same fixed end in \eqref{lineupper}. To bound the other piece in the last comparison use the far end of the smallest parent already bounded. Differences of prefixes then give both bounds on every piece within that shorter portion. Summing \eqref{boxfail} over dyadic $J$ costs $C\exp(-c z^\theta)$ up to rapid error in the stated polynomial range.

