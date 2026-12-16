
\begin{theorem}[What continuity alone forces]\label{th:localnecessary}
Use a translation-invariant lattice path rule with steps of maximum
norm one, reading a bounded neighborhood in i.i.d.\ cells. Record
all lattice stations. Allow all walks for a maximum and strictly
time-advancing paths for a logarithmic sum, with the original
payments in either direction of the experiment. If at some velocity
the affinely centered field with fixed positive units is tight for
local uniform convergence to continuous real fields, then
\begin{equation}\label{necessaryZ}
                         u^5\PP(|Z|>u)\longrightarrow0.
\end{equation}
The assertion holds even if one omits the cap $U_R$.
In particular the full adverse condition in \eqref{pairtail}
is necessary for arbitrary pairs.
\end{theorem}

Here tightness includes feasibility with probability tending to one
for all grid pairs on each compact in $\D$. In the elementary lattice
cases feasibility there is automatic for large scales. The proof
also applies to a periodic lattice with a fixed finite number of
recorded stations per period cell and jointly tight fields with the
same asymptotic values on different station types. It uses no
positive association.

\begin{proof}
Use the original law on a square of deterministic radius $k$.
Let $B_k^*$ denote the larger absolute value of the two free
scores in the trial at the center, before applying the cap. For
a terminal $w$ later than the square, write $H(x)=G(x,w)$ on
the square. Similarly write $J(x)=G(w',x)$ from a much earlier
start. Suppose the two profiles are real there. With $\osc$
denoting supremum minus infimum,
\[
           \max(U_k,B_k^*)\le\max(\osc H,\osc J).
\]
Indeed a passage from $x$ to $y$ in the square scores at most
$H(x)-H(y)$, by concatenation. In the sum case the split at a
specified station is unique. For the free exit score $E$ from
the center $z$, decomposition by first hit gives
\[
       E+\min_{\partial}H\le H(z)\le E+\max_{\partial}H ,
\]
including when a continuation can return to the square in the
maximum case. Decomposition by last entrance gives the reverse
assertion with $J$. This proves the inequality.

Put $n=\lfloor u^3\rfloor$ and take all possible centers in a
fixed box of positive rescaled area in moving coordinates. Use
common $w,w'$ at respective later and earlier times separated by
order $n$, in the same moving frame. All tested pairs for
$1\le k\le\sqrt u$ belong to fixed compacts away from equal times.
Their within-square changes of arguments tend uniformly to zero,
and their centering changes are $O(\sqrt u)$. Tightness thus bounds
the probability of either absolute free score or $U_k$ over $u$ by $\delta(u)\to0$,
simultaneously at these radii. For each fixed integer $k$ in
this range retain $c n^{5/3}/(1+k)^2$ separated centers with
disjoint input sets. This packing follows by removing at most
$C(1+k)^2$ centers after each selection. Writing $p_k$ for
$\PP(\max(U_k,B_k^*)>u)$, independence gives
\[
       1-\exp\{-c n^{5/3}p_k/(1+k)^2\}\le\delta(u).
\]
Hence $u^5p_k\le C(1+k)^2\delta(u)$ for all such $k$ at large $u$.
Use $|Z|\le B_r^*$, since the cap is nonnegative. One can
even average over independent radii with all polynomial moments,
paying $u^5\PP(r>\sqrt u)=o(1)$ for the remainder.
\end{proof}

For a common vertex payment \eqref{necessaryZ} falls short of
(E). The upper-tail example $u^{-5}/\log u$ for $u\ge e$, with
remaining mass at zero, passes \eqref{necessaryZ} by the proof
of Proposition~\ref{prop:escape} using a union bound in place of
the moment estimate. Its fifth moment diverges. The exclusion
of its landscape limit uses the accumulation of contributions
from many scales, \citet[Theorem 51.1]{M}. We have no proof of
that stronger necessity for arbitrary pairs.
