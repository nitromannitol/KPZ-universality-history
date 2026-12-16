
\section*{The tail experiment for local paths}

There is a reason for dividing by the area of the test square.
A single obstacle may surround many stations. The field must
detect it once. Counting every affected station can give a
strictly stronger condition, as we will prove in
Section~\ref{sec:barriers}.

For integer $i\ge1$ put $r=i^2$, $h=2^i$ and let $Q_a$ be the
square of radius $a$ in maximum norm. Use all grid stations
$z\in Q_r$. Let $M_i$ be the supremum of the absolute values of
both free scores at these stations, to first hit and from last
visit of $\partial Q_{2r}$, using that same boundary for every
station. Write $U_{4r}$ for the nonnegative through trial of
\eqref{twoexposures} on $Q_{4r}$. As above the cutting boundary is the actual path boundary.
For attachments one can keep both designated and lattice
centers, using lattice boundary vertices. Thus with $i$ independent
of the inputs and $\PP(i=k)=c k^{-4}$, where
$c^{-1}=\sum_{k\ge1}k^{-4}$, we use
\[
          W=h\ind_{\{M_i>h\}}\big(2\ind_{\{U_{4r}>h\}}-1\big).
\]
The law in these events is at fixed $i$. Test (E) is exactly
\begin{equation}\label{windowtest}
 \frac{h^5}{r^2}\PP(M_i>h)\longrightarrow0,\qquad
 \sum_{i\ge1}\frac{h^5}{r^2}\PP(M_i>h,\ U_{4r}>h)<\infty.
\end{equation}
Indeed the two conditions on $W$ are equivalently a finite
positive fifth moment and $u^5\PP(|W|>u)\to0$. For values at
geometrically separated heights the latter is equivalent to
decay to zero of the individual fifth-moment terms, by the
geometric series. This gives \eqref{windowtest}. To draw even
fewer cells in mean one may take any index probabilities $p_i>0$
summing to one and replace the \emph{recorded} heights by
$h(p_i r^2)^{-1/5}$, provided their successive ratios are
bounded below by a constant greater than one. For example
$p_i$ proportional to $e^{-i^4}$ gives an exponential tail on
the number of cells read. The trial thresholds stay $h$.

\begin{theorem}\label{thm:windowtest}
The first limit in \eqref{windowtest} is necessary for continuous
field tightness in the general setting of
Theorem~\ref{th:localnecessary}. For all laws of
Proposition~\ref{prop:escape}, including arbitrary directed real
pairs, \textup{(E)} and \textup{(F)} are equivalent.
\end{theorem}

\begin{proof}
\step{The necessary test}
For each translated box the same oscillation bound as in
Theorem~\ref{th:localnecessary} holds for all its free scores
at once, since all are tested against the same boundary.
Use $n=h^3$ and pack $c h^5/r^2$ independent boxes of inputs
in a moving compact. Their physical diameters $O(r)$ cost
$o(h)$ in the affine centering. The probability of any failed
trial tends to zero. The independent product bound proves the
first limit.

\step{Directed pairs}
Work at departures. Let $V=\max(0,\eta_0,\eta_1)$ and $D$ be as
in \eqref{pairtail}. First, when $M_i\le h$, apply the one-step
recursion to the free profiles at every site in $Q_{r-2}$.
In the forward direction every outgoing payment is at most
$2h$ and at least one is no smaller than $-2h-\log2$.
The reverse recursion gives the same conclusion for the two
incoming payments. Thus the first limit in \eqref{windowtest}
implies
\begin{equation}\label{weakpair}
                    t^5\PP(V+D>t)\to0 .
\end{equation}
Indeed on a fixed mesh in $Q_{r-2}$ one has at least $c r^2$
independent trials for each of the two payment tests and for $V$.
An event of probability $a$ in each has probability at least
$c'\min(r^2a,1)$ of occurring. Use dyadic monotonicity to pass
to all $t$. Reversing time handles arrivals.

Conversely assume \eqref{weakpair}. Set $s=h/(100r^2)$ and
choose a type $g$ minimizing $\PP(\eta_g<-s)$. Its probability
is at most $\PP(D>s)^{1/2}\le C s^{-5/2}$ by the independent
pair test. In the whole $Q_{2r}$, outside probability
$C r^6s^{-15/2}$, at most two sites have the payment of type $g$
below $-s$, by independence. If neither incoming nor outgoing
pairs anywhere in the interior have both payments below $-h/8$,
every free trial has score at least $-h$. Indeed keep taking
type $g$ in the orientation of the trial except when its
payment is below $-s$. There take either step paying at least
$-h/8$. There are at most two exceptions since the paying
stations for type $g$ encountered in this search have distinct
times, even in the reverse orientation. All paths have length at
most $4r$. The exceptional probabilities therefore cost at most
\[
                 C r^6 s^{-15/2}+C r^2\PP(D>h/8).
\]
The first term times $h^5/r^2$ is summable, and the second
times that factor tends to zero.

For the positive part, all free and through scores are bounded
above by $C r$ for entropy plus the sum of the $V$ in $Q_{4r}$.
If this exceeds $h$, for large $i$ one such $V$ exceeds $h/2$
or two exceed $c_0 h/r^2$, for a sufficiently small constant
$c_0>0$. The probability is at most
\[
                 C r^2\PP(V>h/2)+C r^4\PP(V>c_0h/r^2)^2.
\]
The squared term times $h^5/r^2$ is summable under
\eqref{weakpair}. This proves the first limit, and also the
second test in \eqref{windowtest} when $\E V^5<\infty$.

To recover the moment, choose a site of $Q_{r/2}$ and one
entry there exceeding $4h$. In the chosen direction take this
step and use only type $g$ elsewhere along a path extended both
ways to first hits of the outer boundary. The two partial paths
from the station to the intermediate boundary are available in
the free trials. It suffices that all other payments of type $g$
in $Q_{4r}$ be at least $-s$, an independent condition of
probability $1-o(1)$. Then both $M_i$ and $U_{4r}$ exceed $h$.
The probability of this occurrence for at least one site is at
least $c r^2\PP(V>4h)$. To see this, sum the probabilities and
subtract at most $C r^4\PP(V>4h)^2$ for pairs of sites, negligible
by \eqref{weakpair}. Thus the second test forces
$\sum_i 2^{5i}\PP(V>4\cdot2^i)<\infty$, equivalent to the
moment by dyadic summation.

\step{Reversible edges}
The through score is zero. At each station the cost to the
boundary dominates the minimum of the incident costs. Separated
stations prove necessity as for \eqref{weakpair}. Conversely
write $p(t)=\PP(\tau>t)$, so $p(t)^4=o(t^{-5})$. With
$s=h/(100r^2)$ as above, the chance of five edges above $s$
in $Q_{2r}$ is at most $C r^{10}p(s)^5$, summable after
multiplication by $h^5/r^2$. Delete just edges above $h/8$.
With at most four such deletions, failure of any station to
reach the boundary forces all four edges of one station to be
deleted. Indeed a finite component strictly inside has at least
two boundary edges per occupied row and two per occupied column.
The chance of such an isolation is at most $C r^2 p(h/8)^4$.
Otherwise each trial has a simple path with at most four payments
above $s$ of at most $h/8$ each, and the remaining total at
most $(4r+1)^2s$. This proves the test.

\step{Isolated events}
The same waiting bounds as before and a Poisson count of mean
$O(r^2)$ give both tests by exponential Markov. This completes
the proof.
\end{proof}
