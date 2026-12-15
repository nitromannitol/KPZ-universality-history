
\section{Control near a specified site}\label{sec:local}
Use the interval tests at fixed level $Z$, taking $\eps$ in Lemma~\ref{joined} small enough for Lemma~\ref{bend}. All assertions in scaled units in this section are for $n$ sufficiently large in terms of the fixed parameters. Set $\alpha=\rho/2$. The following estimates also apply with a single extra displacement by one column of zero centered score when specified.

\begin{proposition}\label{compact}
For each $B\geq2$ there is $C=C(B,Z)$, polynomially bounded in $B,Z$, with the following properties in coordinates \eqref{coord}.
\begin{enumerate}
\item For endpoints in $[-B,B]^2$ with duration at least $1/B$, the best centered score is at most $C$ in absolute value. Changing an endpoint in time and transverse position by at most $d\leq1$, subject to the same conditions, changes it by at most $C(d+L/r)^\alpha$.
\item Every path between points in this square with score at least $-B$ stays in $|y|\leq C$ and has absolute scores of all pieces at most $C$. Its transverse change over time differences at most $d\leq1$ is at most $C(d+L/r)^\alpha$. One extra displacement is allowed here.
\item For duration at most $d\leq1$ and endpoints in the square every score is at most $C(d+L/r)^\alpha$, even with a displacement. If the transverse coordinates agree to within $2/W_r$ and the duration is at least $L/r$, the best ordinary path has score at least $-C(d+L/r)^\alpha$.
\end{enumerate}
\end{proposition}
\begin{proof}
Use Lemma~\ref{joined} with $s=(B+2)r$ and physical positions. For the first absolute bound use the linear upper estimate and the lower cost estimate. The velocity condition holds for large $n$ since $u_r=o(1)$. For $|w|\leq u_*l/2$ the cost is at most $C Q_l(1+|w|/W_l)^{\alpha_+}$ by \eqref{Dpower}. At $l\geq r/B$ up to $2Br$ the ratios of units are polynomially bounded in $B$ by \eqref{timepower}.

For a path of score at least $-B$ apply the linear estimate with $l=2s$, splitting at the extra displacement if present. In scaled units with maximum transverse offset $R$ the two span penalties together control $c_B (R-B-1)$, where $1/c_B$ grows at most polynomially in $B$. The errors are at most $C(1+B+Z)^C(1+\log(2+R))^C$. Absorbing this logarithm gives the asserted polynomial bound. Apply the same estimates to pieces for the upper bounds, then to the two complementary pieces for the lower bounds. For shorter pieces use $l=\max(dr,L)$ in the linear estimate, for which the error divided by $Q_r$ is at most $C(B,Z)(l/r)^{\rho-\kappa}$. The span penalty together with the lower bound on each piece thus gives transverse change at most $C(B,Z) Q_l/Q_r+1/W_r$. This proves item 2 and the upper bound of item 3, since in the latter case one need test only nonnegative scores to control the location of a displacement. For the lower bound of item 3 use the actual duration in the lower estimate, with $|w|\leq2$.

For the endpoint change let a maximizing path in item 1 be given. All its pieces of physical duration $j\geq L$ have arbitrarily small absolute transverse velocity for large $n$. Otherwise the extended cost is at least $c j$ for a fixed tolerance, contradicting the absolute piece bound in item 2 and the upper estimate with error at most $C(B,Z)(1+r/L)^\kappa Q_r=o(L)$, since $Q_r\leq C\sqrt n$. From either end double the durations $j,2j,\ldots$ up to at least half the full length. Apply \eqref{contraction} downwards with zero slack and the errors in Lemma~\ref{joined}. Writing $X_j$ for the transverse displacement in absolute value divided by $W_j$, we have
\begin{equation*}
 X_j\leq\zeta_2 X_{2j}+C(B,Z)(1+r/j)^\kappa\,.
\end{equation*}
The initial bound at the longest duration is polynomial by item 2 and \eqref{timepower}. Summation gives $X_j\leq C(B,Z)(1+r/j)^\kappa$.

Change the first endpoint, replacing the piece of duration $j=2\max(dr,L)$ if this is less than a quarter of the path length. Otherwise the absolute bound suffices since $d+L/r\geq1/(8B)$. The new duration is in $[j/2,3j/2]$, the transverse perturbation is at most $dW_r\leq W_j$ by the monotonicity of $u_j$, and the new chord velocity is still within the lower test range. Use the upper bound on the old piece and a new connection at loss at most
\begin{equation*}
 C(B,Z)(1+r/j)^{\kappa\alpha_+}Q_j\leq C'(B,Z)Q_r(d+L/r)^\alpha\,,
\end{equation*}
in physical units. Interchange endpoints in the comparison for the other inequality. The argument from the terminal end uses the last piece.
\end{proof}

\subsection{Paths seen near the site}
Use
\begin{equation*}
 s_*=r n^{h_0/32}\,.
\end{equation*}
At each retained site there is time at least $3s_*$ on both sides of the site inside the experiment, by \eqref{retained} and \eqref{radii}. A logarithmic spatial bound at that larger length will suffice to start the contraction.

\begin{lemma}\label{near}
Consider a path of slack at most $B Q_r$ relative to its own endpoints, with a visit in $|u|\leq1$, $|y|\leq R$ in the scaled coordinates. Suppose in one direction from that visit the path extends at least $2s_*$ and has physical transverse change at most $(\log n)^{C_0}W_s$ at every distance $s\in[s_*,2s_*]$ in time. Under the interval tests, between the visit and every fixed scaled duration on this side, positions and scores of pieces are bounded, with the transverse modulus of Proposition~\ref{compact}, item 2. The constants depend on $B,Z,R$ and the chosen duration. The threshold on $n$ may also depend on $C_0$.
\end{lemma}
\begin{proof}
Double from $l$ a fixed multiple of $r$ greater than the desired duration and $2r$ to some $s\in[s_*,2s_*]$. At this last scale the chord velocity differs from $v$ by $o(1)$ since $u_s$ is polynomially small. The lower estimate of Lemma~\ref{joined} and substitution bound the piece score below by $-L_n(s/r)^\kappa Q_s$, using \eqref{Dpower}. The linear estimate gives span at most $L_n(s/r)^\kappa W_s$. All pieces have absolute scores at most $L_n(s/r)^{2\kappa}Q_s$ by upper estimates for them and their complements, using duration bound $3s$ for \eqref{movelinear} with time radius $3s$. The same order bounds the errors of the upper cost estimates on the doubled pieces, since $(s/j)^\kappa Q_j\leq C Q_s$ for $j\leq s$. These bounds are $o(L)$ by $s\leq 2 n$ and $Q_s\leq C\sqrt s$. Consequently the parent velocity condition of Lemma~\ref{bend} holds at each comparison by the extended cost.

Write $X_j$ as in the preceding proof, now measuring from the visit. Use the tests with time radius $3j$ at the comparison of $j$ with $2j$, so only the visit and the two other chord endpoints are used in the logarithm. We obtain
\begin{align*}
 X_j&\leq\zeta_2 X_{2j}
     +C_{B,Z,R}(j/r)^\kappa(1+\log(2+X_j+X_{2j}))^C\\
 X_j&\leq\zeta_3 X_{2j}+C'_{B,Z,R}(j/r)^{2\kappa}\,,
\end{align*}
where the last bound on $X_j$ follows by absorbing a sufficiently small multiple of $X_j+X_{2j}$ and dividing through. Summation yields a fixed bound on $X_l$ since $2^{2\kappa}\zeta_3<1$ and $\zeta_3^{\log_2(s/l)}$ absorbs the last logarithmic power. Use substitution and the lower estimate again at $l$, then Proposition~\ref{compact}, item 2.
\end{proof}

In particular every ordinary route of individual class slack at most $B Q_r$ through the stated window has these bounds on both sides at each passing radius, on the simultaneous tests of Section~\ref{sec:transfer}. Use \eqref{coarsebd} at $s_0=r$. For a relevant option apply the assertion separately to its two sides measured from the displacement. Each of those sides has at most $4L_*+L_n$ slack for its endpoints by the repair argument, and the same coarse estimates. Thus except with probability $C n^{-c}$, at each positive retained site, meaning $X_o+Y_o>0$, on each passing radius, every relevant route satisfies
\begin{equation}\label{centerline}
 |y|\leq C_Z\big(n^{-h_0/2}+(2d+L/r)^\alpha\big)
       \qquad(|u|\leq d,\ 0<d<1/16)\,.
\end{equation}
Indeed Proposition~\ref{keep} gives the initial positions at a mark of the site. The extra time of one physical unit and transverse displacement of one column are absorbed in the displayed error.

