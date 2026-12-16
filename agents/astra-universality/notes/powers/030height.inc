
\section{Heights and transverse lengths}\label{aheightsec}

Use a compact price interval, allowing fixed enlargements.
Write $K_t(y)=G((0,0),(y,t))-tP(m)+my$ and
$U_t=\bigoplus_y K_t(y)$. Use the analogous centering for
segments with other endpoints. Choose a closed interval
$I\Subset(0,1)$ containing every contact of the enlargement
strictly inside it, for all large cutoffs as well. Enlarge it to include
$[1/4,3/4]$.
Let $\widehat K$ mean replacing the \emph{uncentered}
point score by its maximum with $-C_*t$.
Use it only for point moments in $I$ and for the
short-time convention below. Take
\begin{align}
 b_t&=\min_y \E \widehat K_t(y)^-,\qquad
 c_t\in\argmin_y \E\widehat K_t(y)^-,\qquad
 S_t=A_0 t^\beta+\max_{h\le t} b_h,\label{aheight}\\
 I_t&=\{y:\PP(K_t(y)\ge-K_* S_t)\ge p_*\},\qquad
 w_t=1+\max I_t-\min I_t,\notag\\
 W_t&=t\,|\{z:P(m)-mz-f(z)\le S_t/t\}|.\notag
\end{align}
The minimum is over integer $y$ with $y/t\in I$,
using a displacement nearest $t/2$ instead below a
sufficiently large fixed $t_0$. Take the least minimizer.
Use $A_0=1$, $1/(r-2)<\beta<1/3$ for $r>5$, or
$A_0$ large fixed and $\beta=1/4$ for $r=6$.
We also allow $\beta=1/3$, $A_0=1$ at $r=5$
through Lemma~\ref{aearly}.

\step{Why the replacement in the mean is harmless}
For every $y/t\in I$, use a fast path and a reverse slow
path as in L, Lemma~6.1. They meet except with probability
$C e^{-ct}$ and give
\begin{equation}\label{acheap}
     \PP(G<-C t-u)\le C e^{-ct}+ C (1+u)^{-5}
                   \qquad(u\ge0).
\end{equation}
Choose $C_*$ larger than this $C$ by at least two and
larger than the absolute centering per step by at least
two. At each preferred displacement the probability of any
replacement can be made smaller than a prescribed constant
by choosing $t_0$ and then $C_*$ large. For the finitely
many shorter times use finiteness almost surely. This works
on the enlargement with a common interval $I$.
The free mean gives
\begin{equation}\label{afreemean}
    \E U_t^+\le\E U_t^-\le b_t+C t^{-3/2},
    \qquad \E\widehat K_t(y)
               \le -t\psi_m(y/t)+C t^{-3/2}
                     \quad (y/t\in I).
\end{equation}
Indeed off the replacement event compare with the free
score, and on it bound the extra loss by the free negative
part, using its second norm in \eqref{amean} and
\eqref{acheap}. Use a bounded supporting label of $y/t$
for the second assertion, increasing $C_*$ once.

We record a further comparison for $B=t^{1000}$, with
$K^B$ centered at its own pressure. For $y/t\in I$,
\begin{equation}\label{alargemean}
                \|\widehat K_t(y)-K_t^B(y)\|_1
                                  \le C t^{-4}.
\end{equation}
By \eqref{acutpress} the change in centering is $O(t^{-19})$.
The cost of the point replacement at floor $B$ is bounded
by integration of \eqref{acheap} up to $tB$. To bound the
increase above the replaced original score, observe that
if the maximum total gain is below $B/4$, the contribution
of paths with a floored payment is at most
$2^t\exp(-3B/4)$ in exponential units, negligible even
against the replacement. Otherwise use the second norm
bound on the maximum total gain and Markov, at expected
cost $O(t^2/B)$. This proves \eqref{alargemean}.

\begin{lemma}\label{aearly}
\proved With $p_*$ small and $K_*$ large as in M, Lemma~4.2,
the assertions of M, Lemma~4.1 hold, with
\eqref{afreemean} for the free means and an additive
$C k^2 t^{-4}$ error in M, (4.3), at all large $t$. Use $c_0=0$ for the zero-duration
preferred displacement.
Also $S_{t+1}/S_t\to1$. We have
\begin{equation}\label{awfirst}
                         w_t\le C S_t^2.
\end{equation}
For the convention at $r=6$ constants here are independent
of large $A_0$ at sufficiently large times depending on it.
\end{lemma}

\begin{proof}
The tube bound \eqref{atube} at rounded contacts and
the deterministic lower replacement give $S_t=o(t)$
uniformly over the labels. Conversely $I_t$ is eventually
strictly inside $tI$ by a linear upper gap using finitely
many comparison prices outside $I$, as in \eqref{aspeed}.
Indeed a contact outside $I$ is excluded, and the simultaneous
upper bounds at time $t$ hold with probability tending to
one by Lemma~\ref{ashort} and exclusion of $V>t^{.998}$
in the cone.

For nearly equal parts of lengths in $[t/2-1,t]$ concatenate
their preferred displacements. Their average velocity belongs
to $I$. Use the sum bound for the losses unless a replacement
was made, in which case use the deterministic bound $Ckt$
for the whole loss. By \eqref{acheap} the expected extra cost
is $C k^2 t^{-4}$. This proves the dilation assertion of
M, (4.3), also its second bound by iterated doubling.
For $t+1$, divide into parts of lengths
$l=\lceil t^{.21}\rceil$ and $t+1-l$. The same comparison
gives $S_{t+1}\le S_t+C l+C t l^{-5}$, as required.
For the lower bound $w_t\ge c S_t$ append displacements
at velocities near $1/3,2/3$ of duration $\lfloor S_t\rfloor$
to a preferred displacement and use \eqref{acheap}.
A sum of up to three preferred displacements with total
duration $t$ belongs to $I_t$ by Markov and the small
replacement probabilities. The proof of M, (4.4)--(4.5),
by averaging on the cyclic group and using ordered
differences, now applies unchanged with \eqref{afreemean}.
In particular every station in the interval spanned by
$I_t$ passes the probability test at threshold $2K_* S_t$
with probability at least $p_*/2$.

\step{A lower tail}
We give the estimate used below also for windows.
Let $Z$ be the maximum of centered point scores between
two fixed intervals of at most $w\le C_0 t$ stations each,
with all velocities in a fixed compact interior interval.
Use $\widehat Z$ for the analogous maximum after the
point replacement, choosing $C_*$ large enough there.
For some $s\ge c_0 t^{1/(r-2)}$, suppose that with fixed
positive probability $Z\ge-s$ and all prefixes from
the first interval and suffixes to the last have centered
score at most $C_1s$. For a single chord with $s\ge S_t$
the prefix and suffix condition may be omitted. Indeed stop
at the first prefix above $C_1s$, extend with conditional
probability at least $1/2$ at cost $4S_t$ by the preferred
trial and apply \eqref{afreemean}. Do this also in the
reversed problem, choosing $C_1$ sufficiently large.

For $u\ge1$, $0<\epsilon\le .01$, put
$a=s u^{1-\epsilon}$. Then
\begin{equation}\label{alow}
 \PP(\widehat Z<-u s)
 \le C e^{-c u^\epsilon}+
    C\left(t^2 a^{-1.97(r-1)}+
                       a^{2-.985r}+w a^{1.15-r}\right).
\end{equation}
Constants are independent of $c_0$ at sufficiently large
$t$ depending on it. For $us>C_*'t$ the event is empty.
Otherwise take $b=\min(t,a)$ in Proposition~\ref{aisoprop},
so $b\ge c a$ and $t\le b^{r-2+.02}$ for large $t$.
Apply M, Lemma~4.4, as in M, Lemma~9.1, with P, Section~1
for disjoint occurrence. On success use the original path
or original Gibbs law for the weight bound on each segment.
On failure use for $L$ there the prefixes with floor $b$.
This is allowed because the band witnesses use the
\emph{original} weights, bounded above segment by segment
by the increments of the floored prefixes after aggregation.
The negative prefix value rises by at most $b+C$ in a step.
Thus M's two band conditions at base size $C a$ apply.
There are polynomially many pairs and passing from a maximum
over endpoints to a log sum costs $O(\log t)$. This gives
the first term for failure at $-us/2$ with the floor.
Proposition~\ref{aisoprop} gives the rest. The same
right hand side holds for $Z$ itself up to $us\le C' t$
for each fixed $C'$, with constants allowed to depend on it.

For $w\le C_0 t$, the three power terms in \eqref{alow}
are $O_{c_0}(t^{-\chi_0}u^{-2.8})$ for some $\chi_0>0$.
Indeed $1.97(r-1)>2(r-2)$, $.985r-2>2.9$,
$r-1.15>r-2$, and $(.985r-2)(1-\epsilon)>2.8$.
In particular the replaced losses at the extremes of
$I_t$ have mean at most $C S_t$.

\step{Width from distant targets}
In the proof of M, Proposition~7.1 use the fixed floor
$B=t^{1000}$ while sending the size $N$ of the terminal
box to infinity at fixed $t$. At this floor the required
estimate M, (7.3) for the terminal box holds by the proof
in M, Section~45. Explicitly clip above at $N^{2/5}$
and reveal layers. The clipped deviations have expected
maximum $O_B(N^{9/10}\sqrt{\log N})$ by the bounded
differences estimate. The expected sum of excesses over
the $O(N^2)$ sites is $O(N^{2+(2/5)(1-r)})=o(N)$.
Uniform convergence of the point means on interior intervals
follows from \eqref{atube}, the upper pressure comparison
and the constant lower floor.

The estimates through M, (7.10), use finite-first-moment
terminal differences at fixed $B$ and the ordered
lattice updates of P, Section~2. Their constants in (7.10)
are uniform. Indeed all contacts for the tested labels
are interior by Lemma~\ref{apressure}. Extreme supporting
labels there stay bounded. For maxima the unbounded
coordinate exceeds the corresponding bounded threshold
by one with uniformly positive probability. For sums
the separation argument in L, Section~4, proof of its
width bound, applies on this entire bounded set of prices.
In its compactness proof the clipped pairs converge almost
surely, and no tilted exponential total can be constant
because $V$ is unbounded. The large-offer alternative
there needs only a fresh pair in a fixed bounded set.
This also verifies the uniformity as the two extreme
supporting prices of a corner are approached.
The last comparison in M, Section~7.5, may use the two
extremes of our original $I_t$, since they are just
two prescribed ends. Their negative parts at this finite
floor have mean at most $C S_t$ by \eqref{alargemean}
and \eqref{alow}. The mean absolute difference lower
bound in M, (7.10), now gives \eqref{awfirst}.
\end{proof}
