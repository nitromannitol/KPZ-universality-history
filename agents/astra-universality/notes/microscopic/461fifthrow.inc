
\subsection{A stationary row from one terminal}\label{sec:fifthrow}

Use the random terminal $(a,N)$ in the proof of \eqref{pinmean}.
Pay on departure. Take a subsequential limit in law, jointly with
the environment on the entire lattice, of the countable collection
\[
        K(i,s;a,N)-K(0,0;a,N)
                      \quad ((i,s)\in\Z^2).
\]
Fill in arbitrary real values at unreachable entries. Each fixed
entry is reachable eventually since $0<v<1$. Denote the limits by
$X_s(i)$. We give the details since the choice of boundary law will
matter in the remaining test.

\begin{lemma}\label{stat5}
Such limits exist. They have stationary space-time differences,
mean zero, and
\begin{align}
 \E |X_s(i)-X_s(j)|^2&\le C |i-j|,\label{sta2}\\
 \E\max_{|i|\le l}|X_s(i)-X_s(0)|&\le C\sqrt l\qquad(l\ge1).\label{sta1}
\end{align}
For each integer $s$ the differences within row $s$ are
independent of the environment at earlier times. Almost surely
for all $s<t$ and $i$,
\begin{equation}\label{stajoin}
       X_s(i)=\bigoplus_{i\le j\le i+t-s}
                      [K(i,s;j,t)+X_t(j)] .
\end{equation}
\end{lemma}
\begin{proof}
For a fixed row \eqref{pinmean} bounds the second moments of the
spatial differences in the approximations. The same holds for a
fixed time step at a given station. Indeed the difference at $i$
from time $s+1$ back to $s$ is the sum of
$\eta(i,s)-P(m)$ and
\[
       0\oplus\big(m+K(i+1,s+1;a,N)-K(i,s+1;a,N)\big)
\]
eventually. This proves tightness on every finite list with bounded
second moments, hence existence by diagonal extraction. Passing
means and lower bounding second moments in the approximations by
those of the limit gives \eqref{sta2} and the mean assertion by
\eqref{pinmean}, using its pin at time zero. The identity and
independence follow on finite lists by continuity and factorization,
respectively. For any fixed integer space and time shift $(b,r)$
the law of $(a-b,N-r)$ differs from the terminal law by at most
$C_{b,r}(1/T+1/w(T))$ in total variation, by comparing the uniform
time intervals first and the conditional station intervals next.
Translation of the entire environment and repinning prove
stationarity, jointly with the translated environment.

To prove \eqref{sta1} take $s=0$ and
$d=\lceil C_0 l^{3/2}\rceil$, with $C_0$ sufficiently large.
Write $y_u=\lfloor vu\rfloor$. By \eqref{stajoin} we have
\[
 X_d(y_d)+K(i,0;y_d,d)
       \le X_0(i)\le X_{-d}(y_{-d})-K(y_{-d},-d;i,0)
                       \qquad(|i|\le l).
\]
Take the maximum of the upper bounds and the minimum of the lower
bounds and subtract in expectation. The two random offsets have
zero mean. Lemma~\ref{fivereg}, item 1, and \eqref{fifthsizecon}
bound the expected range by $C\sqrt l$.
\end{proof}


\begin{proof}[Conclusion of Theorem~\ref{fifthcompact}]
Use the reversed and reflected field
$\K^n_{-t,-s}(-y,-x)$, as allowed for the backward test in
\citet[Theorem 1.1]{CLT}. Use a row of Lemma~\ref{stat5} independent
of the field and interpolate linearly between the values
\begin{equation}\label{fifthR}
        R_n(-i/n^{2/3})=n^{-1/3}(X_0(i)-X_0(0)).
\end{equation}
The bound on the first moment of the absolute supremum on a unit
interval about the pin follows from \eqref{sta1}. We first check
localization in the backward update before claiming tightness.

Fix $t>0$, put $l=\lfloor nt\rfloor$, and consider the output at
stations $j$ with $|j+vl|\le D n^{2/3}$. Work in the coupling of
\eqref{stajoin} from row $-l$ to row zero, which has the required
product law for the input differences and this slab. In the
aggregation over $i$ for each $j$ we can first use the trial
$i=0$, with score bounded below simultaneously by
$-O_{\PP}(n^{1/3})$ by Lemma~\ref{fivereg}. For links to
$|i|>A n^{2/3}$, \eqref{fifthcharge} at duration $l$ gives
\[
          K(j,-l;i,0)\le -c_t |i| n^{-1/3}
\]
simultaneously for large $A$, except with upper limiting probability
at most $C_{t,D} e^{-c_t A}$. Use a fixed number depending on $t,D$
of initial windows in that bound. By \eqref{sta1} on the doubled
intervals of radii $2^k A n^{2/3}$, $k\ge1$, and Markov's inequality,
the additions $X_0(i)-X_0(0)$ erase at most half this saving except
with probability $C_t A^{-1/2}$. There are at most $l+1$ reachable
stations per output. Thus after division by $n^{1/3}$ the update
equals the maximum on $|i|\le A n^{2/3}$ up to an error tending to
zero in probability as $n\to\infty$ then $A\to\infty$, uniformly
over the output window. This includes the error
$\log(l+1)/n^{1/3}$ for logarithmic sums.

On this restricted grid the modulus in the output position is at
most the corresponding modulus of the field, irrespective of the
input differences. By stationarity the output differences, pinned
at the integer nearest to $-vl$, have the same law as the input
differences. Hence the tightness already proved for the scores gives
tightness of the interpolated $R_n$ on every compact interval.
Rounding translations to the grid now gives asymptotic stationarity
of the increments. On each fixed compact set we can replace the
grid maximum by the continuum maximum and rounded times and
positions by the prescribed ones, by both tightness statements.
This proves the required invariance. Finally \eqref{sta2} gives
uniform integrability of the increments in the prediction test.
\end{proof}

Thus, at a quadratic contact, the only remaining hypothesis of that
principle is the prediction test for \eqref{fifthR}. In particular no
regularity of this row at vanishing spatial scales has been assumed.

