
\section{A strict power at the sixth tail}\label{astrict}

\begin{proposition}\label{astrictsix}
\proved If $r=6$ and $\beta=1/4$ in \eqref{aheight} with
$A_0$ sufficiently large and fixed, there is $\delta_0>0$
such that uniformly in the compact label range, at large $t$,
\[
   W_t S_t^2/t\ge t^{\delta_0},\qquad
      \max_{l\le t}b_l\ge t^{1/4+\delta_0/8}.
\]
\end{proposition}
\begin{proof}
We adapt the projection at several scales of M,
Proposition~47.1, based on the argument of Yang's draft
cited there. In the argument of P, Lemma~1.1, a high
event in a box uses the prices on its incoming face.
Across scales those prices would destroy the locality
of the tests. We use just one fixed entrance and compare
its price to the other offers one time interval earlier.

\step{Choosing the scales}
Put $V_t=W_t S_t^2/t$. By \eqref{awvol} only the first
claim needs proof. On its failure choose dyadic durations
as in M, (47.3), using the retained count and (12.2)
verified above. Namely for any fixed large $K$ and any
fixed integer $l$ there are arbitrarily large
\[
   T>h_1>g_1>\cdots>h_l>g_l
\]
all diverging, with $T/h_1,h_i/h_{i+1}\to\infty$,
such that
\[
        V_{h_i}\asymp V_{g_i}\asymp V_T,\qquad
                     K\le z_i=h_i/g_i\le C_K.
\]
These comparisons are independent of $K,l$.
For $h=h_i,g=g_i,z=z_i$ we have
$S_h/S_g\le C z^{1/3}$ by M, (5.5). We will use the
free value $X=U_T$ in the arrival orientation, which is
available even if the target statement concerns departure.

\step{Paying for the fixed entrance}
Divide time into $q=T/h$ slabs of length $h$, and use
spatial bins of width $W_h$ centered on the moving
coordinates in a range $[-D W_T,D W_T]$, including
the two partial bins as full bins. The center of a bin
will always mean a nearest station. Write $R_j$
for the centered aggregate in slab $j$ at the two
positions of a path, and $i_j$ for its bin index at
the end of slab $j$, allowing all bins. The modified
total in the proof of M, (12.2), at the original label
gives the following stronger form of its three crossing
tests. For $D$ a sufficiently large fixed constant,
with probability at least $3/4$ at least $3/4$ of the
path mass of $X$ satisfies
\begin{equation}\label{aordinary}
    \sum_{j=1}^q\left(|i_j-i_{j-1}|+R_j^+/S_h\right)
                       \le D q,
   \qquad
     \text{all cut positions have moving modulus }\le D W_T .
\end{equation}
Indeed that proof gives the modified upper and free lower
bounds with failure probability at most $1/100$ each.
For sums use the exponential moment interpretation of
their difference, and use the whole-duration confinement
with error and discarded fraction below $1/100$.
For maxima use one fixed optimizing path.

Choose $D_1$ large relative to $D$. Discard the first
slab, and discard any $j$ for which the summand in
\eqref{aordinary} for $j$ or $j-1$ exceeds $D_1$.
At least $3q/4$ indices remain for large $q$.
For an entrance bin $b$ of slab $j$ require in slab
$j-1$ that every station within $(D_1+4)W_h$ in moving
coordinates of the bin center has score to that center
at least $-D_2 S_h$. By the simultaneous lower test
in Proposition~\ref{amarks}, $D_2$ can be fixed to
make the probability of failure arbitrarily small.
For any fixed list of bins, failures for distinct $j$
use disjoint layers. There are at most $C_D^q$ lists
starting at zero with variation at most $D q$, by
counting compositions of the absolute increments and
their signs. Thus with probability tending to one no
such list has more than $q/8$ failed links, by a union
bound $C_D^q 2^q p^{q/8}$ for sufficiently small
failure probability $p$.

For each slab and entrance bin consider the passing
paths satisfying \eqref{aordinary}, both adjacent summand
tests and this last link test there. Write $M_b$ for
their mass and sum over all bins and slabs using the
time index as part of $b$. We have $\sum_b\E M_b\ge c q$.
For a fixed $b$ write $x_b$ for its center and $H$ for
the profile at its time, with $H_-$ the profile one slab
earlier. If a path passes from station $u$ one slab
earlier via $x$ in the bin to $y$ on the next face, then
\[
             H_-(u)\le H(x_b)+D_2 S_h,\qquad
             R_{j-1}+R_j\le 2D_1 S_h .
\]
Thus all prefixes participating in this test at a
given exit $y$ have aggregate at most
$H(x_b)+D_3 S_h$ with $D_3=D_2+2D_1+1$.
For sums include all choices of $u,x$, at most
$O_D(h^2)$, paying $O_D(\log h)=o(S_h)$.
The same upper bound applies when some of the suffixes
at that $y$ are excluded.

\step{A high test using only local uniforms}
Use the independent uniforms for the full arrival update
as in P, (1.2). In slab $j$ start from $x_b$ alone with
value zero, using a deterministic tube of radius $C W_h$
and its restricted quantile updates on these same uniforms.
Let $I_b$ require that every exit within $(D_1+4)W_h$
of the moving center attain at least
\[
                    (D_3+c_1 z^{2/3}) S_h .
\]
The probability $p_b$ is at least $\exp(-C z)$ uniformly
for small fixed $c_1>0$ and $K$ sufficiently large.
In fact the restricted process has the law of the
ordinary restricted profile started at that station.
Use the high test in Proposition~\ref{amarks} in
the first and last quarters, and use $z/2$ central
successes of duration $g$ each giving $S_g$ in the
middle half. This gives the bound by independence,
$S_h/S_g\le C z^{1/3}$ and $W_g\le C W_h$.
The test is increasing on independent uniforms within
the tube. It does not read $H$.

Couple the uniforms in this tube upwards under conditioning
on $I_b=1$, retaining the original pairs strictly after
this slab, as in P, Lemma~1.1. The resulting unrestricted
price at each indicated exit dominates both its old value
and $H(x_b)+(D_3+c_1 z^{2/3})S_h$. For sums let $r_y$
be the original path mass through exit $y$ and $m_y$
the passing mass there for $b$. By the preceding prefix
bound, the ratio of the old passing mass to $r_y$ is
at most
$\exp(H(x_b)+D_3 S_h-H_{\rm exit}(y))$ for $r_y>0$.
This inequality suffices even if passing depends on
the entire path. The calculation of P, (1.3)--(1.4),
with gain parameter $c_1 z^{2/3} S_h$, now gives
\begin{equation}\label{acovhigh}
                \sum_b\E[X(I_b/p_b-1)]
                         \ge c z^{2/3} S_h q .
\end{equation}
The number of exit windows covering one exit is bounded
independently of $K,l$. For maxima the same calculation
just checks the chosen path. Although the coupling can
be made separately for each expectation, the original
$X,I_b$ for \emph{all} scales are defined from the
same full sequence of independent uniforms, with pairs
realizing each full quantile update by P, Section~1.

\step{Contradiction}
Put $n_i=T W_T/(h_i W_{h_i})$,
$Z_i=n_i^{-1/2}\sum_b(I_b/p_b-1)$ at each scale and
$Z=\sum_i z_i^{-2/3} Z_i$. Equations \eqref{acovhigh}
and \eqref{awvol} imply $\|Z\|_2\ge c l$ since
$S_h q/\sqrt{n_i}\asymp S_T$.
The Gaussian upper estimate of M, (47.6) and the end of
Section~47, applies without change. Indeed the supports
are deterministic tubes of the specified sizes, the
success probabilities have the bound M, (47.5), and
all tests have nonnegative pairwise covariance by
association of independent uniforms. Finer terms in
each of $h_i/h_{i+1}$ time subintervals use independent
sets of uniforms across the subintervals, since the time
meshes are nested. Thus that estimate gives
\[
       \|Z\|_2^2\le C_K l+C K^{-1/6}l\|Z\|_2+o_{K,l}(1).
\]
Take first the scale ratios to infinity, then $l$ to
infinity and then $K$ to infinity to contradict the
lower bound.
\end{proof}
