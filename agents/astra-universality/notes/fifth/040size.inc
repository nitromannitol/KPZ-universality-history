
\section{Field and end estimates}

\begin{proposition}\label{fsize}
\proved Under \eqref{fq},
\[
        S_t\asymp t^{1/3},\qquad w(t)\asymp t^{2/3}.
\]
In the departure convention the field of centered
scores in time, space and score units $n,n^{2/3},n^{1/3}$
is tight. Its reversal as in M, Section~59, meets
the hypotheses of the planar invariance principle
\citep[Theorem 1.1]{IP} except possibly the prediction
identity. One may use for the stationary profile
the reversed row of M, Lemma~59.4, with the present law.
\end{proposition}
\begin{proof}
In the proof of M, Theorem~58.1, use
\eqref{fidentity} at $g(x)=x$ with \eqref{fareabound}.
In particular $I_T-I_0\le C$, since the subtracted
area is nonnegative. The two outside integrals
use only translation of the initial values and of
the terminal spike, the affine centering, and
monotonicity of the difference of the two scores
in the terminal position. Hence (58.3)--(58.5)
apply with the moment bound of Proposition~\ref{fscale}.
They bound the limiting second moment of the
difference at any fixed initial separation $k$
by $C k$, with constant independent of $k$.
For the contradiction to $S_t^2/w(t)$ unbounded
use the same uniform remote terminal as in M,
(58.6). The two pin mean errors there are unchanged.
The high confined test and the upper penalty for
an excursion of the other path are those of
Proposition~\ref{fscale}. The confined event
uses only departure pairs in its strip before
the pin time. Paths avoiding all these departures,
with the subsequent pin value subtracted, read
independent data. The backward search in M for
the last high continuation tests only layers
from its row onwards. Thus the link to it is fresh.
This verifies the proof of the scale assertion and of
M, (58.2), for two starts with a common terminal.
We do not use its last symmetry assertion.

M, Lemma~59.2 and Proposition~59.3, apply at each
fixed list of resolutions. Indeed use the
short-interval estimates in the proof of
Proposition~\ref{fcount} with $k=0$ there and
no forbidden pair. Removing their clipping over
the finitely many boxes costs $o(1)$ since
$n^{5/3}\PP(U>c n^{1/3})\to0$ for every $c>0$.
The two arguments for change of an endpoint
only compare bounds on oriented segments and
never identify a reversed score with an original
one. All contacts, segment centering and
diameter penalties are those of Section~\ref{fareas}
and Proposition~\ref{fscale}. The field argument
after M, Proposition~59.3, now gives tightness and
hypotheses 1, 2, 3 and 5, with exact independence
of slabs at integer cuts and of path restrictions
on disjoint spatial strips. In particular the
one-pair high test supplies hypothesis 5.1.
One can take $u_n(t)=t^{1/3}, w_n(t)=t^{2/3}$.

For M, Lemma~59.4, use the above second moment
bound for the two starts. The difference at a
fixed station between a row and its successor
has the recursion
\[
     -P(m)+\big(\eta_0\oplus(\eta_1+m+\Delta)\big),
\]
where the addition of $-P(m)$ is to the aggregate
and $\Delta$ is the centered difference at neighboring
stations of the next row. It has a bounded second
moment for fixed offsets by (58.6) and our assumption
on $U$. All remaining steps of that lemma and the
invariance argument after it use the same translation
average, future independence, the moment estimates
of Proposition~\ref{fscale}, and the field modulus.
This gives the independent profile, with stationary
increments of mean zero before scaling and
$\E|X_0(i)-X_0(j)|^2\le C|i-j|$ in the notation
of M, (59.5).
\end{proof}

\subsection{Uniform estimates with the other end far away}

We give a direct estimate for the terminal end.
Reversing a pair paid on departure gives a pair
paid on arrival, so the bound for two starts
just obtained by the area argument does not by
itself give the same bound for two terminals.

\begin{lemma}\label{fend}
\proved Fix $D\ge1$. For all sufficiently large $T$
take a reference chord of duration $T$ with moving
displacement at most $D T^{2/3}$ in absolute value.
Hold one end fixed. Vary the other by at most $D n$
in time and $D n^{2/3}$ in moving position, for
$1\le n\le T/(4D)$. Let $Z_n$ be the supremum
of the absolute changes of centered score.
Then
\begin{equation}\label{fosc}
                   \|Z_n\|_{21/10}\le C_D n^{1/3}.
\end{equation}
In particular M, (58.2), holds also for two
terminal stations with a common start.
\end{lemma}
\begin{proof}
All estimates refer to the given orientation of
the steps. By translating time we may describe
a suffix near a varying terminal. The argument
for a varying start uses prefixes with the same
slope calculation on their moving displacements.
All the chords are feasible for $T$ large.

\step{Tests at one resolution}
Use $l\ge n$, $s=l^{1/3}, w=l^{2/3}$ and
$L_*\le L\le c s$, $a=L/s$. About the moving
position and time of the reference terminal use
a box of radii $C_0 L^3w,C_0 l$. Constants $C_0$
and the angular constant below can be any fixed
large numbers, chosen first. Except with probability
$C L^{-13/2}$, all links between points in this box,
restricted to it, have the upper bound
\[
                  -p b+d q(p)+\epsilon L^2s
                        \qquad(|p|\le C_1 a)
\]
for moving displacement $b$, duration $d$.
The unrestricted score has lower bound
$-d\psi(v+b/d)-\epsilon L^2s$ for
$l/4\le d\le 2l$, $|b|\le C_1 d a$.
Here $\epsilon>0$ is any fixed small constant.

Indeed use the $k=0$ tests as in the proof of
Proposition~\ref{fsize}, with a cover by $O(L^2)$
boxes of moving radius $C_2 Lw$ and time radius
$C_0l$. The smallness of $c$ and the lower bound
on $L$ can be chosen for these constants. On the
whole required enlargement clipping at a sufficiently
small fixed multiple of $s L^{2-\delta}$ costs at most
\[
        C l L^3 w\,(s L^{2-\delta})^{-5}
                          \le C L^{-7+5\delta}.
\]
The clipped errors decay faster than any prescribed
power of $1/L$ by M, Lemma~52.1. For upper links
longer in space than one testing box, cut at
successive moving displacements of size $A Lw$
from the last cut. Increase $C_2$ to fit each
such piece. As in M, Lemma~59.2, replacing $p$
by $p+a\operatorname{sign}(b')$ on a completed
piece of displacement $b'$ saves at least $L^2s$
by taking $A$ large before choosing $C_2$. Use
the upper test with angular constant $C_1+1$.
The entropy per cut is at most $C\log l$ because
$L\le c s$. Use half the indicated error on
the unfinished piece and sum the geometric bound.
For lower links a single testing box suffices.
We also impose that paths starting or ending within
moving distance $(D+2) w$ of the reference end
and leaving the spatial box during these times
have score at most $-C_3 L^2s$ for each specified
pair of ends, with the same probability allowance.
Here $C_3$ can be any fixed constant. Use (51.5)
of M from this window with its
diameter penalty at least $c' L^3$ in $s$ units.
This costs $C L^{-9}$, increasing $L_*$ as needed.


\step{Descending to the terminal}
Take $l_i=T R^{-i}$ down to the last $j$ for
which $l_j\ge4D n$, with fixed $R$ large.
Set
\[
        L_i=L(l_i/l_j)^{1/12},\qquad
         s_i=l_i^{1/3},\qquad a_i=L_i/s_i .
\]
For $L_*\le L\le c n^{1/3}$ all the above tests
hold together except with probability $C L^{-13/2}$,
by geometric summation. The ratio $a_{i+1}/a_i$
is $R^{1/4}$. For every changed end and the
reference end let $d_i$ be the length of the
whole chord under consideration times $R^{-i}$,
rounded down. Thus $.7 l_i\le d_i\le1.3l_i$
for large $n$. We claim that, retaining at least
half the mass for each endpoint choice, the moving
displacement of every final part of length $d_i$
is bounded in absolute value by $a_i d_i$.
For maxima retain all winners.

Initially the conclusion holds by $L$ large.
Suppose it holds at $i$. For each fixed station
at distance $d_i$ from the end in time, with the
permitted displacement $b_i$, take the full score
of that suffix. It is at least $-C_4 L_i^2 s_i$
by the lower test, with $C_4$ fixed by \eqref{fq}.
The score leaving the current box is negligible
relative to it by $C_3>C_4+2$. On a violation
at $i+1$ inside the box, use the supporting slope
$p$ of $\psi$ at $v+b_i/d_i$ in both upper tests,
changing it on the last $d_{i+1}$ steps by
$a_i\operatorname{sign}(b_{i+1})$. At $p$ the
plane agrees with the lower bound before its
error. By \eqref{fq} the magnitude of $p$ is at
most $C a_i$. Hence by taking $R$ sufficiently
large the gain in the upper bound before errors is
\[
     d_{i+1}a_i(a_{i+1}-C a_i)\ge c_R L_i^2 s_i.
\]
Choose $C_0,C_1$ large enough for all these
bounds, then $R$, then $\epsilon<c_R/10$.
Specifying the extra station costs $O(\log l_i)$.
For the conditional suffix measure at each specified
station the excluded fraction is thus at most
$C\exp(-c_R' L_i^2 s_i)$. In the full problem we
may always drop all other cuts for this upper bound.
Summing over stations using their old probabilities,
then over $i$, costs less than $1/2$. This argument
uses the number of choices in a single short piece
and has no $\log T$ cost at the last scales.

At $d_j$, keep a station giving the largest
restricted contribution through that cut. The
choice costs $O(\log l_j)$ since the final piece
has at most $d_j+1$ possible displacements.
The old suffix through it has centered score at
most $C L^2 s_j$ by the upper and exit estimates.
Use the same cut in absolute time for a link to
the other endpoint. Its length is in
$[l_j/4,2l_j]$ and its displacement has magnitude
at most $C a_j l_j$, increasing $C_1$ in advance.
The lower test thus gives at least $-C L^2 s_j$.
Keeping the original prefix and interchanging the
roles proves
\begin{equation}\label{fmoderate}
  \PP(Z_n>C_*L^2 n^{1/3})\le C L^{-13/2}
                 \qquad (L_*\le L\le c n^{1/3}).
\end{equation}
All comparisons were simultaneous over the
endpoint window. This applies for all large $n$.

\step{The full tail}
For $x$ from $C_* L_*^2 n^{1/3}$ to a sufficiently
small fixed multiple of $n$, \eqref{fmoderate}
gives $C(x/n^{1/3})^{-13/4}$. For larger $x$
up to a small multiple of $T$, enlarge $n$ to
$n'=\lceil C_5 x\rceil$ with $C_5$ large enough
that $n'\ge n$ and
$L=(x/(C_* (n')^{1/3}))^{1/2}\le c(n')^{1/3}$.
Use \eqref{fmoderate} for $Z_{n'}$, giving
$C x^{-13/6}$ for all sufficiently large $x$.
If $n$ is bounded one may first enlarge to
a fixed sufficiently large $n$. To cover any
remaining range up to a fixed large multiple
of $T$, use \eqref{fmoderate} at
$n'=\lfloor T/(4D)\rfloor$ and $L=c'(n')^{1/3}$
for small fixed $c'>0$. This is still a bound
$C x^{-13/6}$, with the constant allowed to
depend on that multiple.

For $x\ge C_6 T$, $C_6$ large, use
$\PP(Z_n>x)\le C T^2 x^{-5}$. Here are details.
Bound the absolute sums along all paths of length
at most $2T$ from the fixed end by sums of $U$,
traversing the paths in either order. They use
at most $C T^2$ possible sites and the visit count
in the proof of Proposition~\ref{fscale} applies
from either end. Extend shorter paths as needed.
Exclude values above $x$ and use dyadic
$1\le z\le x$ for values in $[z,2z)$. Permit
$c_6(x z^{-3/2}+\sqrt{x/z})$ visits at each
level. Their total cost is at most $x/4$ for
small $c_6$. All smaller values, deterministic
terms and the entropy at most $2T\log2$ per
score fit by the choice of $C_6$. With $k$
the next integer above this allowance, the
probability of a violation is at most
\[
        \left(C (T/k)^2 z^{-5}\right)^k
                    \le C T^2 z^{-5} 2^{-k},
\]
taking $C_6$ sufficiently large after $c_6$.
Summing uses $k\ge c_6\sqrt{x/z}$. This proves
the claimed bound, which is $O(x^{-3})$ in
this range. Since $21/10<13/6$, integrating
the three bounds gives \eqref{fosc}.
For a terminal separation $k$ use $n=\lceil k^{3/2}\rceil$
while $n\le T/(4D)$. For larger $k$ in the
original window use the second moments of
Proposition~\ref{fscale} at both chords.
\end{proof}

\begin{corollary}\label{flocal}
\proved The transfer of local tests in M,
Proposition~60.4, holds at each fixed tolerance
for the counts in Proposition~\ref{fcount} as
the duration and initial separation go to infinity.
\end{corollary}
\begin{proof}
The counts are uniformly integrable by
Proposition~\ref{fcount}. We use M, Lemma~60.2,
only with the terminal window narrow. Its proof
is the annular estimate verified there and the
scale assertion of Proposition~\ref{fsize}.
For M, Corollary~60.3, comparing prefixes to
a bounded number of stations near the terminal
use Lemma~\ref{fend}. This excludes the terminal
boundary. The rest of the transfer proof uses
the exterior probability sums and independent
inputs inside the indicated boxes.
\end{proof}

