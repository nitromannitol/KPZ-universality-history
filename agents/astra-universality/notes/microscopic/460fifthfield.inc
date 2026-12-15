
\section{Tightness with a fifth moment}\label{sec:fifthfield}

Keep the hypotheses of Theorem~\ref{fifthsize}. Thus the favorable
part has finite fifth moment, the adverse part satisfies the weak
tail condition in \eqref{fifth} and we have a quadratic contact.
The estimates here concern either aggregation. We need no rate for
$u^5\PP(|\eta|>u)\to0$. In particular, applying a moment criterion
for continuity to single microscopic increments could require more
than the available moments. Instead we estimate the modulus down
to an arbitrary fixed resolution before increasing that resolution.

\begin{theorem}\label{fifthcompact}
The fields \eqref{prelim} are tight for local uniform convergence,
jointly for departure, arrival, both and neither of the two outer
rewards. The differences between these conventions tend to zero
locally uniformly in probability. Hypotheses 1, 2, 3 and 5 of
\citet[Theorem 1.1]{CLT} hold with $u_n(t)=t^{1/3}$,
$w_n(t)=t^{2/3}$. There is also an independent tight sequence of
profiles with all the properties in hypothesis 4 except possibly
the prediction identity.
\end{theorem}

\subsection{Plane bounds at a fixed resolution}

Measure time in units $n$, moving position $x-vs$ in units $n^{2/3}$
and score in units $n^{1/3}$. For the estimates before rescaling,
use $d$ for an integer duration and $b$ for a moving displacement.
In this section constants in local estimates may depend on the law,
$v$ and the constants at the quadratic contact. For fixed $B\ge2$
and $L\ge1$ take the box of times of absolute value at most $Bn$
and moving positions of absolute value at most $L^4 n^{2/3}$.
Fix a sufficiently large integer $R$. Use the following resolutions
for $i=0,\ldots,J$, with $J$ arbitrary but fixed before $n\to\infty$:
\begin{equation}\label{fifthmesh}
 l_i=n R^{-i},\quad h_i=l_i^{1/3},\quad
 w_i=l_i^{2/3},\quad L_i=L R^{i/30},\quad a_i=L_i/h_i .
\end{equation}
The symbols for these levels are local to this section. The factor
$a_i$ is an angular bound.

\begin{lemma}\label{fixedplane}
Fix $B,D\ge2$, $0<\epsilon<1$. For any $P<\infty$ and all large
$L$ the following tests hold with upper limiting probability of
failure at most $C_{B,D,\epsilon,P,R}L^{-P}$, independently of $J$.
For any $i\le J$ use both endpoints in the box.
\begin{enumerate}
\item For duration $d\le 4 B l_i$ the score restricted to the box
is at most
\begin{equation}\label{toph}
               -p b+d q(p)+\epsilon L_i^2 h_i
                       \qquad (|p|\le D a_i) .
\end{equation}
\item At $l_i/(4B)\le d\le4B l_i$ and $|b|\le D d a_i$ the
unrestricted score is at least
\begin{equation}\label{lowh}
                  -d\psi_m(v+b/d)-\epsilon L_i^2 h_i .
\end{equation}
\end{enumerate}
All four endpoint conventions can be used. The second test may
use just a tube of radius $C_{B,D,\epsilon} L_i w_i$ about the chord.
\end{lemma}
\begin{proof}
Apply Lemma~\ref{shortrange} at duration $\lceil l_i\rceil$
with $k=0$ there. By Theorem~\ref{fifthsize} the three units
$S_{l_i},w(l_i),a(l_i)$ are comparable with $h_i,w_i,1/h_i$.
Use $L_i$ as its parameter, increasing the fixed spatial, time
and angular factors as needed. The estimate then holds in boxes
of radius any fixed multiple of $L_i w_i$ and duration at most
$C l_i$, with an arbitrarily small fixed fraction of $L_i^2 h_i$
in the error. Use a grid of time spacing $l_i$ and moving spacing
$w_i$ with integer rounding. At resolution $i$ we need only
$C_B(1+L)^C R^{Ci}$ grid boxes. Choose the tail exponent there
larger than $30(C+P+2)$ and sum the geometric bounds. At each of
these finitely many resolutions, for fixed $J,L$, clipping anywhere
in the enlarged boxes has probability $o_n(1)$ by \eqref{weakfive}.
Indeed each cutoff is bounded below by a fixed positive multiple of
$n^{1/3}$ and all the boxes use $O_{J,B,L,D,\epsilon,R}(n^{5/3})$
sites. The largest absolute reward there is $o_{\PP}(n^{1/3})$,
which also gives the changes at the two ends.

For the lower test every pair fits in such a box, using a fixed
enlargement. For the upper test choose $A$ large in terms of $D,B$
and the quadratic bounds. On any path cut at each first moving
displacement of absolute value at least $A L_i w_i$ from the
preceding cut. Each piece, including the last unfinished one,
fits in a grid box. For a completed piece use
$p'=p+a_i\operatorname{sign}(b')$, where $b'$ is its moving
displacement. The extra cost from changing $q$ is at most
$C_{B,D}L_i^2 h_i$ since $d\le4B l_i$. Thus at $p$ this piece
saves at least $2 L_i^2 h_i$ for large enough $A$. On the
unfinished piece take the error at most $\epsilon L_i^2h_i/2$.
For sums the internal cuts have at most $C_{B,L}(n+1)^2$
possibilities apiece, and their number ranges from zero to
$2Bn+1$. The exponential savings per completed piece absorb
the sum over the lists, since $\min_{i\le J} h_i\gg\log n$.
Use first departure payments at the cuts. This proves the lemma.
\end{proof}


\subsection{A modulus before passing to a limit}

\begin{proposition}\label{fifthmodulus}
On the scaled box of coordinates of absolute value at most $B$ and
time gap at least $1/B$, with upper limiting failure probability at
most $C_{B,P}L^{-P}$ for every fixed $P$, we have
\[
  \sup|\K^n|\le C_B L^2,\qquad
  \osc(\K^n;c_B R^{-J})\le C_B L^2 R^{-4J/15}.
\]
Here $\osc(F;\delta)$ is the supremum of $|F(a)-F(b)|$ over
points in this box at distance at most $\delta$. The bound holds
for large fixed $L$ and any fixed $J\ge0$, with $R$ sufficiently
large depending on $B$. The constants are independent of $J$.
\end{proposition}
\begin{proof}
Use grid endpoints in a slightly larger box, replacing $B$ by a
fixed larger number. Take the tests of Lemma~\ref{fixedplane}
with $D$ large in terms of $B$ and the quadratic bounds. The order
of choices below is $D$, then $R$, then $\epsilon$, then $L$.
The lower test at zero index gives $K\ge-C_B L^2 n^{1/3}$ for
all the pairs. We may exclude paths leaving the much larger box of
that lemma. Indeed their total centered score for each pair is at
most $-c_B L^4 n^{1/3}$ by \eqref{fifthcharge} at duration scale
$\lceil 2Bn\rceil$ and Theorem~\ref{fifthsize}, outside an event
of upper limiting probability $C_B e^{-c_B L^4}$. The upper test
at zero tilt now gives the first estimate.

For a pair of duration $d_0$ take prefix lengths
$d_i=\lfloor R^{-i}d_0\rfloor$ for $1\le i\le J$.
Except for paths of negligible total weight, at every such time
their moving displacement $b_i$ from the start satisfies
\begin{equation}\label{initialh}
                         |b_i|\le a_i d_i .
\end{equation}
Here negligible means a score lower by $c_{B,R,J,L}n^{1/3}$
than the unrestricted score, so no maximum can use such a path.
At zero index the assertion holds by $L$ large. Suppose the first
failure is at index $i+1$. Fix the stations at the two cuts. Take a
supporting slope $p$ to $\psi_m$ at $v+b_i/d_i$. Then
$|p|\le C a_i$ by the quadratic bounds and
\[
      -d_i\psi_m(v+b_i/d_i)=-p b_i+d_i q(p).
\]
Use the upper estimate \eqref{toph} at index $i$ on both pieces up
to $d_i$, changing $p$ on the first one by
$a_i\operatorname{sign}(b_{i+1})$. The saving before the two
errors is at least
\[
     d_{i+1}a_i(a_{i+1}-C a_i)\ge c_B R^{-1} L_i^2 h_i ,
\]
since $a_{i+1}/a_i=R^{1/3+1/30}$. Use \eqref{lowh} between the
ends of the whole prefix. For small $\epsilon$ the loss persists
after all three errors. The remaining paths after the second cut
can be kept unchanged. The number of possible indices and pairs of
stations is polynomial in $n$ for fixed $J,L$. Hence the loss again
absorbs the entropy, proving \eqref{initialh}.

At $d_J$ replace the initial part by one from a changed start
at distance at most $2c_B R^{-J}$ in the scaled coordinates.
Choose $c_B$ small. Its new length is in
$[l_J/(4B),4B l_J]$ and the moving speed in absolute value is at
most $4a_J$. The new score is at least $-C_B L_J^2 h_J$ by
\eqref{lowh} and the quadratic upper bound on $\psi_m$. The old
prefix score is at most $\epsilon L_J^2 h_J$ by \eqref{toph}.
For logarithmic sums one may choose a station at this cut losing
$O_{B,L}(\log n)$ more. Thus the change costs at most
$C_B L_J^2 h_J$ in one direction, and interchanging the two
starts gives both inequalities. The terminal argument uses the
same estimates in reverse. All single-end changes can be made on
an enlarged box, and
$L_J^2 h_J/n^{1/3}=L^2 R^{-4J/15}$. The vanishing grid mesh at
each fixed resolution gives the estimates by interpolation.
\end{proof}

\begin{proof}[Proof of the score assertions of Theorem~\ref{fifthcompact}]
The modulus gives tightness by fixing $L$ first, then choosing $J$.
For the maximum over any scaled endpoint box the payment change
at the ends is $o_{\PP}(n^{1/3})$ in original units by
\eqref{weakfive}. The first and last one-duration bounds in
hypothesis 2 follow from \eqref{fifthcharge} with the diameter
penalty and \eqref{lowh} with $L$ of order $\sqrt z$ respectively.
Use the duration scale $\lfloor nt\rfloor$ and Theorem~\ref{fifthsize}.
The first bound needs only a starting window of fixed size and the
second one only a bounded window enlarged by translation. The upper
limiting constants are therefore uniform in the fixed duration
$t$ and the two unit intervals. For a section with ends separated
by at most $r^{1/4}$ take $L$ a large constant times $r^{1/4}$
in the lower test and translate to put the fixed end at the origin.
The larger position box there is sufficient. This gives a uniform
lower bound $-C\sqrt r$ outside upper limiting probability $C_p r^{-p}$
for every $p$. By \eqref{fifthcharge}, paths exiting a moving strip
of radius $r$ cost at least $cr$ in the same units with this error.
As in the proof of Theorem~\ref{fieldbase}, disjoint strips use
independent data, giving hypothesis 3. One can work on finite
lists first and use the modulus on the section. The same localization
and the exact cut identity, with at most logarithmic error for
maximizing in sums, give the composition in hypothesis 1. The
independence, stationarity and order tests there follow by the
same consistent rounding. Finally Lemma~\ref{fivereg}, item 2,
gives the first alternative in hypothesis 5 with a fixed positive
constant at every duration.
\end{proof}

