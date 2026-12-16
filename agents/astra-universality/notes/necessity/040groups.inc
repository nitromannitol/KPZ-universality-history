
\section{Tests on nested boxes}\label{ngroups}

We now implement the procedure of M, Sections~52--54.
The widths and lengths here are exact powers of the
heights. There will be no need for an extra move
between adjacent stations or for a comparison at a
boundary time.

Choose very large $R$ and then $M$, and let
\[
 h_i=a R^{-i},\qquad t_i=h_i^3,\qquad w_i=h_i^2,
                      \qquad 0\le i\le N .
\]
Require $h_N\ge h_*$, large after all these constants.
For a center $P$ in moving position and time, take
the layers whose times are within $t_i$ of its time.
Group $j$ consists of the layers in this interval
for $j$ but outside that for $j+1$, with all the
remaining layers of the last interval assigned to $N$.
Use the tests at $i$ with spatial allowance $L\ge M$
and $L/h_i\le c_0$. Test in moving radius $D_0 L w_i$
about $P$. In group $j\ge i$ use the threshold
\begin{equation}\label{nthreshold}
             b_{ij}=h_i\max(M,L/R^2)^{2-\delta}
                                      (1+j-i)^{-10}
\end{equation}
on the three values before Lemma~\ref{nslab}.
Call an exceedance a large value. Its support is
one or two neighboring pairs. For the spatial
location take the first pair in its support.
We explain below a choice of disjoint representatives
for large values. The test radius for the representatives
is $D_0 Lw_i$, and only radius $D_0 Lw_i-3$ is
needed for the estimates. A representative within
one station of a large value with at least its size
therefore suffices.

Here are the estimates required when there is at
most one large representative. Allow its entire
payment layer as the exception. In radius $D_2 Lw_i$,
$D_2\ge10$, use on chords missing that layer
\begin{align}
  G_{\rm inside}&\le -p x+d q(p)+\epsilon L^2 h_i
                  &&(|p|\le D_3 L/h_i),\label{nupp}\\
  G_{\rm enlarged}&\ge -d\psi(y)-\epsilon L^2h_i
                  &&(d\ge d_* t_i).\label{nlow}
\end{align}
Scores are centered, $d_*>0$ small is fixed, and
the two subscripts refer to the two radii, with
the three-station margin on the larger one.
Choose $D_3$ and $D_2,d_*$ before taking $R$ large.
The small $c_0$ and the necessary spatial enlargement
$D_0$ can be fixed before $R$. Take $\epsilon$
sufficiently small depending on $R$.

\subsection{Combining groups}

Use the upper and lower estimates of Lemma~\ref{nslab}
with $h=h_i$, $k=j-i$, and a small multiple of
$\epsilon$ in its allowances. Stop the subdivision
at the last $j\le N$ with $t_j\ge h_i^{3-\delta/2}$,
combining the rest with this final group. For that
test use $b_{ij}$ also for the deeper groups, which
is permitted since the required thresholds there
are smaller. Divide the upper path at each change
of group. For maxima addition suffices. For sums
the number of cuts is $O(1+\log h_i)$ and their
positions have polynomially many choices each, so
the extra $O((1+\log h_i)^2)$ is absorbed. Divide
the lower chord at the same times, dropping the
first or last internal cut if the corresponding
outside length is less than one quarter of its
group part. This uses at most three consecutive
parts in a combined interval, with the possibility
of one entire chord if the cuts disappear. Each
length is comparable to $t_j$ for its outermost
group $j$, with factors depending on $R,d_*$.
The threshold for a union of these neighboring
parts differs by at most fixed factors on the
uncombined groups. Use the largest allowed threshold
in proving the implication on the combined part.
Round the intermediate stations to within one on
the chord. The speeds are within $C L/h_i+10/d'$
of $v$ at length $d'$, and the total change of the
deterministic losses by rounding is $O(1+\log h_i)$
by interior Lipschitz continuity. Pay always at
departure. Thus the errors sum to the required ones.

To keep the enlargement independent of $R$, divide
each comparable-duration range into bounded-ratio
ranges and cover its time interval in boxes of that
duration. Apply the proof of Lemma~\ref{nslab} at
these durations separately. They are between
$c_R t_j$ and $C t_j$, with the upper constant
absolute. The proof uses a spatial radius at most
$C L w_i$ and angles limited by fixed multiples of
$L/h_i$ including $D_3 L/h_i$, independently of
$R$. Its inequalities for $B_k$ and the allowed
powers persist with changed constants. In particular
one may replace the lower bound on $l$ by any fixed
$c_R h_i^{3-\delta/2}$. When $i=0$ we may extend
the outside times by a fixed multiple, with the
same interpretation.

\subsection{Conditional tests}

At an ordinary comparison, defined below, there
will be no large representative. We need conditional
success after replacing a small central region $E$
by independent pairs. Use the following list of
regions. Centers are rounded to a prescribed grid
with time spacing $t_i/(100 R^3)$ and spatial spacing
$w_i/100$, where $\tau<.01$ will be fixed. Use a
nearest center and time radius $\tau t_i$. For
each center take all integer spatial radii in
$[Lw_i/4,Lw_i/3]$, with separation four, with uniform
weights. We require that for at least half the radii
the conditional probability after replacement is
at least $.9$ of both estimates \eqref{nupp}--\eqref{nlow}
throughout, with no exception. A fixed number of
other choices of center can be used, separately.
Use this condition only for
\[
               L\in\mathcal I_M=\{M R^{d\Delta}:
                    0\le d\Delta<1,\ d\in\Z\}
\]
with a small fixed mesh $\Delta$ whose reciprocal
is integral.

Here is the probability bookkeeping for these tests.
Call failure of a required estimate with no large
values on its used rows a link failure. We also
count failure of the conditional requirement in the
absence of large values. It suffices to charge the
following events.
\begin{enumerate}
\item A local failure charged to $j$ uses only
the uncombined groups within two of $j$, with
probability at most $C_A (L R^{j-i})^{-A}$.
This bound holds conditionally given $q_j$ prescribed
pairs in those five groups if
\begin{equation}\label{nfew}
                q_j\le c_R L^{\delta/16}(1+j-i)^3 .
\end{equation}
\item A failure using the combined innermost group,
or the seam of a replacement, can be charged to $N$
with probability at most $C_A(L R^{N-i})^{-A}$.
This holds conditionally given any $q$ prescribed
pairs in the tested box if
$q\le c_R L^{\delta/16}(1+N-i)^3$.
\end{enumerate}
For the first assertion apply Lemma~\ref{nslab}
and include the previous proof for the conditional
test by integrating over the new data and the
uniform choice of radius. Charge failure if this
conditional average of the exceptional indicator
at a particular $j$ exceeds $c'(1+j-i)^{-2}$,
with $c'$ small. Markov's inequality at an increased
power suffices. This test depends only on the same
time groups, since only the link implication on
those groups is tested. For tests involving the
collapsed group use the same argument, with the
first index $j'$ assigned to that piece. In this
case $j'-i\ge c_\delta(N-i)-C_R$, since $t_N\ge1$.
Increase the exponent and reduce $c_R$ to obtain
item 2. This also covers the last few groups when
no collapse is made.

When there are no old large values, the probability
of new large values supported entirely in the
replacement is bounded above by
\[
                   C_R L^{-9+5\delta}
                       \sum_{k\ge0} R^{-3k}(1+k)^{50}.
\]
Indeed sum the weak fifth tail in the full spatial
radius at each group. Fixed newly drawn data are
not prescribed in this calculation. For a value
using one new and one unchanged pair, the conditional
probability can depend on a single unfavorable old
coordinate. This is why we vary the radius. In
expectation over old data the sum of such probabilities
for a fixed radius is at most
$C_R h_i^{-2}(1+\log h_i)^{50}$
by the weak fifth tail, since at most two such
tests occur per row. The sums of conditional
probabilities, functions of the old exterior pairs
on the two spatial sides, are independent for
the different radii. Discard the radii affected by
prescriptions. At most $2q$ are lost among order
$L h_i^2$ choices. By Markov's inequality and a
union over subsets, except for rapid probability
at most a tenth of the radii have sum above $.01$.
This is an item 2 error. Taking $c'$ sufficiently
small and $M$ large gives the promised conditional
test by averaging, with room to spare.

For simultaneous charges at different $i$ take only
the strongest charged bound for each $j$, with
one deterministic allowance per $i$. For the local
ones take the geometric mean over the five classes
modulo five, which have disjoint input groups within
each class. Take a further geometric mean with the
single bound charged to $N$. Increasing the starting
power gives a joint bound
\begin{equation}\label{nlight}
       \prod_{j\ {\rm charged}}
          C_A\left(\max_{i\ {\rm at}\ j} L_i R^{j-i}\right)^{-A}.
\end{equation}
Omit charges not covered by the respective prescription
bound. The sum of $1+\log_R L_i+j-i$ over these omitted
indices is at most $C q$ for $q$ prescribed pairs
in all. Indeed a failed bound at a fixed $j$ requires
$1+j-i\le C q_j^{1/3}$ and
$\log_R L_i\le C(1+\log(1+q_j))$. Sum over $i$
and use $\sum_j q_j\le5q$. For the last charge
use the same calculation with $q$ and $j=N$.
This verifies the conclusion of M, (52.15), including
its bound on omitted charges.
