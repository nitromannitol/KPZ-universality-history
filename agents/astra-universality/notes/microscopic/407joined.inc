
\subsection{Joining the interval estimates}
Fix $D_0$ and take $D$ in Lemma~\ref{eachshell} sufficiently large in terms of $D_0$ and the fixed constants in the hull construction. Write
\begin{equation*}
       \chi(h,l)=\max(h/l,l/h)\,,\qquad
       Z_I=\max_l Z_{I,l}\chi(h,l)^{-\omega}
\end{equation*}
using the specified retained sizes and $0<\omega$ small. The tails \eqref{Itail} hold for $\max(1,Z_I)$ by summation. The \textbf{interval tests at radius $r$ and level $Z$} are
\begin{equation}\label{passing}
                     Z_I\le Z\chi(h,r)^\omega\qquad\text{on all }I\,.
\end{equation}
We take $1\leq Z\leq n^{1/8}$. Put $F=F_l$. The next lemma always concerns ordinary connections, without a displacement at a cut.

\begin{lemma}\label{joinboxes}
For every sufficiently small $\epsilon>0$ one can take $\omega>0$ so small that on \eqref{passing} the following estimates hold at each tested $l\le r$, using units $l,W_l,S_l$. Let $2\le B\le n^3$ dominate the time distances of both ends from $o$, $r/l$ and the absolute moving position of at least one end relative to $o$, in these units. Use times at physical distances up to $20n$ from $o$ with total duration at most $20n$. For every piece,
\begin{equation}\label{jupper}
        R\le -p x+j F^*(p)+C Z^2 B^\epsilon(1+j)^{1-\beta}
                    \qquad(|p|\le D_0)\,,
            \qquad \beta=\eta/2\,.
\end{equation}
At duration $j\ge1$ and displacement $|x|\le D_0 j$ the best score between the two stations satisfies
\begin{equation}\label{jlower}
                 R\ge -j F(x/j)-C Z^2 B^\epsilon j^{1-\beta}\,.
\end{equation}
In case 2 use a station within $n^3$ in absolute physical position for the end controlled by $B$ in the lower estimate.
\end{lemma}

\begin{proof}
Cut at interval boundaries. Use $j_i,x_i$ for the durations and displacements of the resulting pieces in $l$ units, and $h_i$ for the physical lengths of their containing intervals. With $T=\sum_i |x_i|$, all moving positions at the cuts are at most $B+T$ in absolute value relative to $o$. The threshold $z$ for the individual tests is bounded by
\begin{equation*}
            Z\chi(h_i,r)^\omega\chi(h_i,l)^\omega
               \le C Z B^{3\omega}\max(1,l/h_i)^{2\omega}\,,
\end{equation*}
since $h_i/l\le B$, including the central intervals. It is at most $n$ for small $\omega$. For $\omega<\kappa_1/4$, the sum of the upper errors is at most
\begin{equation}\label{allsum}
      C Z B^{3\omega}(1+\log(2+B+T))^{C'}(1+j)^{1-\beta}\,.
\end{equation}
Indeed at $h_i\le l$ sum a geometric series with exponent $\kappa_1-2\omega$. Above $l$ there are at most two partial end intervals and at most a fixed number of complete intervals per dyadic length. The same statement holds for a single piece contained in one of these intervals.


For $T\le (C_* Z B)^{10}$ use $p$ on every piece and absorb the logarithm into $C Z B^{\epsilon-3\omega}$, taking $3\omega<\epsilon$. Otherwise use $p+\operatorname{sign} x_i$ on piece $i$, gaining $T$ at cost $Cj$, since $F^*$ is bounded on the enlarged slope interval. This also pays for \eqref{allsum} by taking $C_*$ large, using $j\le 2B$. This proves \eqref{jupper}.

When $j\ge1$, one of the pieces has length at least $j/8$. Indeed the complete intervals have sum at most six times the longest piece, with two possibly partial pieces. Leave a longest piece for last. On each side proceed from the specified end. For every other piece of length at least one follow the chord velocity up to unit rounding in physical position using \eqref{shelllower}. For the shorter pieces use \eqref{flex}. The sum of durations of these shorter pieces is bounded by a constant in $l$ units, and the sum of their absolute moving displacements by a constant independent of $Z$ by geometric summation. Position rounding costs $O((1+\log n)/W_l)=o(1)$ in total displacement. Hence the last remaining piece requires displacement differing by $O_{D_0}(1)$ from its share of the chord. All velocities tested are in fixed ranges depending only on $D_0$ and the displacement constant of \eqref{flex}. This constant uses just the hulls and the bounds on their positions. Choose $D$ accordingly. All stations prescribed in this construction are within $n^4$ for large $n$. The cut positions relative to $o$ have magnitude at most $C_{D_0} B$.

The sum of the errors from \eqref{shelllower} and \eqref{flex} is bounded by \eqref{allsum} with $T$ replaced by $C_{D_0}B$. For \eqref{shelllower} use $h_i\ge l/32$. Since $F$ is Lipschitz on the required fixed range, all changes in the sum of the chord costs relative to $jF(x/j)$ are bounded by a constant, including the skipped short pieces. Concatenating proves \eqref{jlower}.
\end{proof}


\begin{proposition}\label{freq}
Fix $c_0,\theta,D'>0$. Use a deterministic list $\D_n$ of at least $c_0\log n$ retained radii as in \eqref{cutoffanc}, and a polynomial list of deterministic centers. There is a fixed $Z$ such that, except with probability $C n^{-D'}$, every center passes \eqref{passing} on at least a fraction $1-\theta$ of $\D_n$. The following versions hold.
\begin{enumerate}
\item At each radius one may require probability at least $9/10$ of passing on refreshing a deterministic region, which may depend on center and radius, keeping the exterior fixed.
\item For each pair of centers in independent samples, identify data by translation, preserving the grid and cuts. At each $r$ require the tests in both samples after any subset of transpositions at radii $r'\le r$ in $\D_n$. Each transposition exchanges data between samples by that identification on a deterministic set at absolute time distances at most $r'$ from the respective centers. These sets need not be the same for different pairs. The choice of $Z$ is uniform in these sets.
\end{enumerate}
The tests for every single deterministic center also satisfy
\begin{equation}\label{singlefreq}
      \PP\{\text{\eqref{passing} fails at }r\}
                   \le C e^{-c Z^{\theta_1}}
                            \quad\text{up to rapid error at }n
\end{equation}
for some $\theta_1>0$, including in version 2.
\end{proposition}

\begin{proof}
Use the counting argument of \citet[Section 24]{BD}. Fix one center or pair. For an interval of length $h$ in \eqref{shells} define
\begin{equation}\label{protectZ}
 V_I=\max_{r\in\D_n}\chi(h,r)^{-\omega/2}
           \max_{\text{allowed arrangements at }r}\max(1,Z_I)\,.
\end{equation}
In version 2 include both samples. The number of arrangements on $I$ available at $r$ is at most $C(1+r/h)$ since exchanges commute and only those with $r'\ge h$ can affect $I$. All use the same translation. At a deterministic boundary take a common allocation of time layers to intervals, using the layers of the corresponding steps. Exchanges at time radius $r'$ act only on the steps inside its two faces. In version 1 first do the replacements with fresh data from one independent sample at the corresponding coordinates, allowing just one replacement, the one specified at $r$.


Each arranged field has the original product law. Thus $V_I$ has a uniform stretched exponential tail up to rapid error by summing over dyadic $r$, including the count factor just proved. The variables $V_I$ are independent over $I$. The event $V_I\le Z\chi(h,r)^{\omega/2}$ on every interval implies passing at $r$. Summing the tails gives \eqref{singlefreq}. A single interval can spoil at most
\begin{equation*}
       \min\left(|\D_n|,\,
          \ind_{\{V_I>Z\}}\left(2+\frac4\omega\log_2^+(V_I/Z)\right)\right)
\end{equation*}
radii. Each fixed exponential moment of this bound tends to one uniformly as $Z$ grows and then $n$ grows, by integration of the tails and $|\D_n|=O(\log n)$. There are $O(\log n)$ intervals. Exponential Markov at a sufficiently large fixed parameter followed by the choice of $Z$ gives the desired probability even after the polynomial union. For version 1, if more than a fraction $\theta$ of conditional probabilities are below $9/10$, with conditional probability at least $\theta/20$ a fraction at least $\theta/20$ of the replacements fail. Use the result for that smaller fraction. The same passage by expectation gives \eqref{singlefreq} in version 1.
\end{proof}

