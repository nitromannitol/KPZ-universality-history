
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
with time spacing $\tau t_i/100$ and spatial spacing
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
