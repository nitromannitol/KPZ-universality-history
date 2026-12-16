
\section{Pressure and paths in a strip}\label{apress}

Until indicated otherwise allow $5\le r\le6$ and
$\PP(D>u)\le C u^{-5}$. Denote a score with the two
cutoffs by $G_{B,H}$ and the corresponding free score by
\[
 F_n=\bigoplus_{j=0}^n(G_{B,H}((0,0),(j,n))+mj),
 \quad P_{B,H}(m)=\sup_{n\ge1}n^{-1}\E F_n,\qquad
 f_{B,H}(z)=\inf_m(P_{B,H}(m)-mz).
\]
Use $P,f$ for $B=H=\infty$, and only the subscript $B$
when $H=\infty$. Constants in this section are uniform for
$B,H\ge1$ and $m$ in a fixed compact set.

\begin{lemma}\label{apressure}
\proved Both conventions have the same pressure. We have
\begin{align}
 \|F_n\|_2&\le C n,\qquad
 0\le nP_{B,H}(m)-\E F_n\le C n^{.96},\label{amean}\\
 0\le P_B-P_{B,H}&\le C H^{1-r/2},\qquad
 0\le P_{B,H}-P_{\infty,H}\le C B^{-.02}.
 \label{acutpress}
\end{align}
Both bounds on pressures carry over to shapes locally
uniformly in $0<z<1$. The shape $f$ gives the asserted
limit in probability, also along varying interior speeds
converging to $z$. Every contact $z$ of a bounded set of
labels $m$ with $P(m)=f(z)+mz$ is bounded away from both
axes, also for $B,H$ sufficiently large.
\end{lemma}
\begin{proof}
For later use record the visit count. The probability that
some path from a fixed station in $n$ layers visits at
least $k$ distinct paid sites with $V>u$ is at most
\begin{equation}\label{acount}
        \binom nk^2 C_0^k \PP(V>u)^k .
\end{equation}
Indeed in coordinates $(x,t-x)$ both entries are weakly
increasing and each has at most $n+1$ possible values,
giving the bound by counting the two lists
($k\le n$). The same estimate with $n$ replaced by a
constant multiple holds for all comparable
ordered lists in a square of side $O(n)$, with a change
of the constant, and for either payment convention.
Summing the tail using $\binom nk\le(en/k)^k$ bounds
the second norm of the maximum count by $C n\sqrt{\PP(V>u)}$,
using the sum from $k=1$ if this quantity is small.
Integration over $u\ge H$ therefore bounds the second norm
of the largest path sum of $(V-H)^+$ by $C n H^{1-r/2}$,
also on a square. The greedy lower trial of L, Section~1
gives the second norm bound in \eqref{amean}. The same
superadditivity as there gives convergence of the means
per step. Removing the upper cutoff proves the first
estimate of \eqref{acutpress}.

At $H\le n^{1/32}$, the proof of L, Proposition~1.1
gives
\[
 \log\E e^{\lambda(F_n-\E F_n)}
       \le C\lambda n^{3/4}+C\lambda^2 n^{3/2},
 \quad 0\le\lambda\le c n^{-1/4},\qquad
        nP_{B,H}(m)-\E F_n\le C n^{3/4}\log(2+n).
\]
Here are the changes to that proof. For the continuation
from $O(n)$ possible stations in $2n$ layers use the
preceding square bound to obtain an upper mean $C n$.
For the maximum over a newly inserted layer use $n^{1/32}$
in place of the exponential estimate, bounded by $n^{1/4}$.
For the at most $\lceil n^{3/4}\rceil$ extra finishing
layers it suffices to bound the mean of the largest
positive score over all the possible continuations by
$C n^{3/4}$. In \eqref{acount} use the duration
$\lceil n^{3/4}\rceil$ and include $O(n)$ choices of start,
giving at most $C n^{3/4}\sqrt{\PP(V>u)}+C\log(2+n)$
in mean. Integrate only to $n^{1/32}$ and add the price
and the entropy. These bounds justify all three uses of
the exponential estimate in L. The comparison of
conventions in that proposition also applies, first at
fixed finite $H$, then by \eqref{acutpress}. For larger
$H$, comparison with $n^{1/32}$ gives \eqref{amean},
since $1+(1-r/2)/32<.96$.

Take $n=\lfloor\sqrt B\rfloor$. Except when either the
greedy total loss or the maximum total gain exceeds $B/4$,
the free mass using any payment $\le-B$ after flooring
is at most $e^{-B/4}$ relative to a greedy path for
large $B$, counting $2^n$ paths. In a maximum none is
used. On the exceptional event of probability $O(n^2/B^2)$
use the second norm bound. Now \eqref{amean} gives the
second estimate of \eqref{acutpress}.

Use the fast and slow greedy trials of L, (2.1), for
uniform boundedness of supporting prices in interior
intervals, which proves the assertion on shapes.
At fixed finite cutoffs the axis shapes are the means of
the corresponding straight payments, as in L, Lemma~3.1.
For $H=\infty$ with finite $B$ use uniform upper comparison
in \eqref{acutpress}, which is independent of price for
that comparison. At $B=H=\infty$ the proof of that lemma
applies. First pass to the limit in the upper bound
from finite floors. A straight trial gives the reverse
inequality at finite mean. The two-column argument there
uses only the first moment along the axis in this case. A contact at an axis would require
a constant reward there and a finite upper endpoint
for the other reward, contrary to unbounded $V$.
Apply closedness of the contact relation under local
uniform pressure convergence to obtain the compactness
asserted, including the cutoffs.

Finally for length $l$ and speed $z$ in a compact
interior interval,
\begin{equation}\label{atube}
       G_{B,H}^{\rm tube}\ge l f_{B,H}(z)-C l^{.98}
\end{equation}
with probability tending uniformly to one, in the tube
of radius $l^{.9}$ about the chord. Use L, Lemma~2.1,
mixing the extreme maximizing displacements at a price
minimizing the finite free mean with outer maximum minus
the linear term. Over $\lfloor\sqrt l\rfloor$ layers the
second moments of the chosen displacement and score are
$O(l)$ as before by \eqref{amean}. The total mean deficit
is now $O(l^{.98})$. The same $l^{7/8}$ final connection
and maximal inequality apply. For the matching upper
bound use the displayed exponential estimate with upper
cutoff reduced to $l^{1/32}$ and the second norm bound
on the excess. This proves the first-order limit.
\end{proof}
