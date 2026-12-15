\subsection{A stationary potential at a finite cap}\label{sec:ubuse}

For finite $B$ and fixed interior $d$ use the potential $H^{B,d}$ and centered row $Z^{B,d}$ of \eqref{reflectpot}. Write $p_d=(d,b(d))$ and use the following launch values in the original orientation with the observation row at height zero,
\begin{equation*}
 h_i^{d,L}=\max_{a\in\Z}\{da-T_B((i,0),(a,-L))\}\,.
\end{equation*}
Denote by $\hat h_i^{d,L}$ the same value in a closed strip between the two rows, or with horizontal steps on the lower row forbidden.

\begin{proposition}\label{urow}
For each finite cap and fixed interior label, almost surely simultaneously from all vertices the potential
\begin{equation*}
 H^{B,d}(x)=
 \lim_{|z|\to\infty,\ g(z)\to p_d}
      \big(T_B(0,z)-T_B(x,z)\big)\,,
\end{equation*}
exists, has stationary increments of mean gradient $p_d$ and calibrates a ray to arbitrarily low rows from each vertex. In particular $|H^{B,d}(x)-H^{B,d}(y)|\leq T_B(x,y)$.

At caps admissible at $n$ and labels of a fixed positive margin, for $1\leq q<\infty$ and $J>0$, if $L=\lceil n^b\rceil$ for each sufficiently large fixed $b$, then
\begin{align}
 \left\|\max_{|i|\leq n}
 |h_i^{d,L}-h_0^{d,L}-di-Z^{B,d}(i)|\right\|_q&\leq C n^{-J}\,,\label{uapprox}\\
 \left\|\max_{|i|\leq n}|h_i^{d,L}-\hat h_i^{d,L}|\right\|_q
      &\leq C B\log(2+n)\,,\label{utrim}\\
 \left\|\max_{|i|\leq n}|Z^{B,d}(i)|\right\|_q&\leq C n^{\beta_0}\,,\label{ubeta}
\end{align}
for some $\beta_0<1$ independent of $q$. For caps $B,B'$ admissible at $n$ and both $\geq c_0\log^2(2+n)$, $c_0>0$ fixed, using the same uncapped costs,
\begin{equation}\label{utwocaps}
 \left\|\max_{|i|\leq n}|Z^{B,d}(i)-Z^{B',d}(i)|\right\|_q
       \leq C \log^C(2+n)\,.
\end{equation}
\end{proposition}

\begin{proof}
\step{Fixed cap}
Use the first theorem of Section F12 of \citet{U} at the individual law. The cost is bounded and useful. Its proof through the vertical mean in M6.2 works with ties and nonnegative costs. Each ray can be taken along a subsequence of finite simple minimizers to targets in the indicated limit. Its calibration follows on every fixed prefix by taking that limit, and its chord gradients from the start tend to $p_d$ by Corollary~\ref{angsum}, first at each fixed tolerance and then along a countable sequence. Gradients near $p_d$ on the unit circle force the second coordinate below a negative constant by \eqref{usupport} and the cone bound there. We make no use of uniqueness of a ray or stabilization of an initial edge.

\step{Estimates for launch values}
For $|i|\leq 2n$, all winning launches are within $C L$ of their start and all corresponding simple paths have length at most $C'L$ with rapid error. This works also with prescribed uniformly bounded changes of all launch prices, simultaneously. Indeed the vertical displacement $L$ admits a trial of cost $C L$ by \eqref{openexp} at $m=L$. At larger offsets than $C L$, use the lower test \eqref{lowuniform} with fixed tolerance and the label margin to exclude every winner. Apply \eqref{longcheap} for the length bound. Moments on failure cost at most fixed powers of $n$ before restricting to that event. This follows from the deterministic vertical trial of cost $BL$ by summing the same exponential deviation estimates beyond $C B L$.

For plane distances at displacements $(x,t)$ with $t\geq2$ and $g(x,t)$ within a sufficiently small fixed distance of $-p_d$, the open distance differs by at most $C B\log^2(2+n)$ simultaneously in polynomial boxes with rapid error. This is (M6.5), using Corollary~\ref{angsum} at the endpoints to bound the two omitted horizontal displacements in \eqref{hittransfer} by $\log^2(2+n)$. Here use straight joins even at small heights. For each fixed polynomial accuracy one can use $C'\log(2+n)$ instead of $\log^2(2+n)$. The same argument applies to splitting at a fixed number of intermediate rows with gaps at least a fixed positive power of $n$, as in M6.2, by the angular test at each cut. At some steps below we also use the independent profile construction of M6.3. Replace edges with an endpoint on or above the observation row by independent copies. Chord gradients of paths from stations $2\lceil\log^2(2+n)\rceil$ below the row to common distant targets exclude visits to the row, by the same angular test in both fields. Thus the pinned profiles on the row in the two fields differ by $O(B\log^2(2+n))$ with rapid error for each polynomial window. These estimates use neither uniqueness nor strict positivity.

By \eqref{adequate}, the chord of every unrestricted launch winner from the observation site has gradient close to $p_d$. Indeed comparison to a launch nearest $i-Lv(d)$ gives normalized support deficit at most $C L^{-1/2}\log^C(2+L)$ on the localized box. Use \eqref{gdef} to obtain gradient error $O(L^{-\gamma/3})$. The same assertion holds for strip winners by the just proved repair applied to the rounded trial. Thus \eqref{utrim} follows from the repair for the plane winner at the required polynomial accuracy, using the polynomial moment bounds on failure.

\step{Approximation}
Now apply the proof of Theorem M6.3. For clarity, its ray estimate uses the support deficit comparison along the ray at successive dyadic depths from $L$ onwards, with \eqref{adequate} at each such depth. The cap remains admissible. Thus the ray errors in gradient at the first hit of depth $L$ are $O(L^{-\gamma/3})$ with rapid error, by summation up to the limit already proved. For $r=n^{-P}$ choose $b\gamma/3>P$ and $b>1+P/\omega$. The comparison (M6.6) then holds for the launches and the limiting potential, bracketed by the two potentials at labels $d\pm r$. Its planar exchanges only require calibrated prefixes and use Corollary~\ref{angsum} to exclude horizontal displacements larger than $\sqrt n$ at the visits. The signed width over $[-2n,2n]$ has mean $8nr$ and absolute value at most $8Bn$. On success the maximum in \eqref{uapprox} is at most twice this nonnegative width, and on failure at most $C B n$. Hence its $q$th moment is at most $C_q(B n)^{q-1} n r$ plus a rapid error. Take $P>q(J+1)+1$. The last argument of Theorem M6.3, using depth $\lceil n^{3/2}\rceil$, gives \eqref{ubeta}. Its three error terms have orders
\begin{equation*}
 n^{3/4}\log^C(2+n)\,,\qquad n^{1-\gamma/2}\,,\qquad n^{1-\omega/2}\,,
\end{equation*}
and $C B n$ suffices on failure.

Finally compare the two plane launches at the same large depth. Use the two separating sets from Lemma~\ref{arm} as in the proof of \eqref{capsdiff}, now at the smaller cap and with radii of order $\log^2(2+n)$ small enough in proportion to $c_0\log^2(2+n)$. All localized pairs have endpoint distance at least $L$. The retained portion has unchanged costs and the deterministic attachments cost at most $C(B+B')\log^2(2+n)$. This holds with rapid error, so \eqref{uapprox} and the same polynomial moment bounds give \eqref{utwocaps}.
\end{proof}

