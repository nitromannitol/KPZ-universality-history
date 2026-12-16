
\section{Variance from a strict gap at every contact}\label{psingle}

Use the directed lattice with independent pairs at the sites,
paying either on arrival or on departure. Assume
$\E\exp(c(|\eta_0|+|\eta_1|))<\infty$ for some $c>0$.
Use maxima or logarithmic sums. For each tilt $m$ let
$P(m)=\sup_{0\le v\le1}(f(v)+mv)$, and let
$\mathcal V(m)$ be the set of maximizers. Use a compact set
of tilts satisfying
\begin{equation}\label{pstrict}
       \mathcal V(m)\subset(0,1),\qquad
       f(v)<s(v)\quad(v\in\mathcal V(m)).
\end{equation}
All constants may depend on that set and the pair law.
Here $s(v)$ is the best attainable rate of C, page one.
By M, Section~3.1, $f$ is continuous including at the two
axes. Its proof uses independence between sites and absolute
exponential integrability. Write $U_t$ for the centered free
value at time $t$ from zero and use $W_t,S_t$ as in M,
Sections~4--5.

\subsection{Disjoint occurrence}

\proved All uses in M, Sections~4--5, of the product bound
for disjoint witnesses on the directed lattice hold with no
association within a pair. Treat one pair as one independent
coordinate. The events in question are Borel tests on finitely
many pairs. Code the two values as a single real by mapping
each value bijectively and continuously to $(0,1)$ and
interleaving binary digits, using expansions with infinitely
many zeros. The coding map and inverse on its Borel image
are Borel. Extend the inverse outside the image by a fixed pair
and test the original events on these decoded values. Each witness is still a witness. Apply
\citet[Theorem~6, (21)]{AGH} to any fixed number of events.
This includes the decreasing tests of the proof with bands
of prefix scores. When a joint test has extra compatibility
requirements we may forget them before using the product
bound. In particular M, Propositions~4.3,
4.5 and 5.1, hold with their
original constants allowed to depend on the new pair law.
We need only the product of the individual probabilities
when applying disjoint occurrence in those arguments.

\subsection{Filling a fixed rectangle}

\begin{lemma}\label{ppattern}
\proved There are $\delta>0$, $B<\infty$ and a compact
$V\subset(0,1)$ containing a neighborhood of all contact
speeds in \eqref{pstrict} with the following property.
For every fixed $R>2$ and all large integers $L$, with
positive probability every pair of rewards on the sites
of a strip of width $\lceil RL\rceil$ and duration $L$
is in $[-B,B]^2$, and for every integer $x$ with
$[x,x+L]$ in that strip and every $j/L\in V$,
\[
               G_{0,L}(x,x+j)\ge L(f(j/L)+4\delta).
\]
Use the $L$ rows of payments of the indicated convention.
\end{lemma}
\begin{proof}
The contact set in the velocity coordinate is compact.
The best rate is concave on the interior, or identically
infinite, by C, Theorem~13. Thus we may choose
$V$ with $s\ge f+12\delta$ on a neighborhood of $V$.
At each velocity there is a fixed integer length and a
pattern on the finite cone giving score per step at least
$f+11\delta$ to either rounded displacement, using separate
patterns if needed. This follows from the definition of
$s$ on the lattice. We can choose the patterns at points
of the support and with finite coordinates, since all the
finite scores are continuous. Include one fixed support point
for arbitrary additional moves. By concatenating the two
rounded displacements in suitable proportions we approach the
given speed. A fixed small fraction of extra steps permits
any nearby rational speed exactly, with score per step at
least $f+10\delta$ at the new speed. Indeed use a large
multiple of the denominator as duration and use as many
copies as fit before the extra fraction. Round the original
proportions to within one copy. The required displacement
can be completed by the extra steps since the speed stays
in the interior. Their score is bounded below by the smaller
coordinate of the fixed support point per step. Take the
fraction small and use continuity of $f$. By a finite cover,
for all rational speeds near $V$ this gives patterns with
a common bound $B-1$ on absolute coordinates.

Choose $\epsilon>0$ small in terms of $B,\delta$, the
distance to the axes and the modulus of $f$. Use a finite
net of distinct rational speeds near $V$ with mesh at most
$c_0\epsilon$ for sufficiently small $c_0>0$. From time
$\lfloor\epsilon L\rfloor$ run tracks of these slopes from
a grid of spacing $\lfloor c_0\epsilon L\rfloor$.
For each track repeat its fixed pattern up to time
$\lfloor(1-\epsilon)L\rfloor$, finishing at the last complete
copy. Use only tracks with their patterns inside the strip.
Rounding affects positions by a bounded amount. Each required
pair can enter one such track and reach its terminal from
the other end. Indeed take the net speed closest to $j/L$
and the grid point nearest the chord. The two displacements
on the remaining links differ from their chord displacements
by at most $2c_0\epsilon L+O(1)$. The interior margin gives
feasibility. The distance of the middle chord to each end of
$[x,x+L]$ is at least a fixed multiple of $\epsilon L$,
so the full pattern fits.

The patterns lie in strips of bounded radius about their
lines. Parallel tracks do not conflict for large $L$, and
two nonparallel ones intersect in at most a bounded number
of rows depending on the chosen finite net. There are
$O_{R,\epsilon}(1)$ tracks. Resolve conflicts arbitrarily and
fill all remaining sites with the fixed support point. Every
track loses at most a constant since changes in one row cost
at most $2B$ in either operation. The two links cost at most
$2B\epsilon L+O(1)$ in negative score. By the choices of
$\epsilon,c_0$ the required inequalities hold even with
$5\delta$ in place of $4\delta$ for large $L$. Finally
require sufficiently small neighborhoods of all the chosen
support points, an event of positive probability by independence.
\end{proof}

\subsection{Counting losses under replacement}

\begin{proposition}\label{pprojection}
\proved Uniformly on the indicated compact set of tilts and
for all large $t$,
\[
                  t\le C W_t\Var U_t\le C'W_t S_t^2.
\]
\end{proposition}
\begin{proof}
The upper bound and confinement of the optimizer or at least
$99$ percent of the free path mass with probability at least
$0.99$ follow from M, Section~6, opening of the proof of
Proposition~6.1. Those steps use only the
estimates of Sections~4--5. Use the moving tube there, of
radius $D W_t$ about a contact chord. Fix $R$ and then $L$
large. Divide time into $q=\lfloor t/L\rfloor$ complete
intervals, leaving a last interval of length less than $L$.
A list of successive stations at the cuts specifies a block
displacement $j_i$, moving from $x_i$ to $x_i+j_i$, and a
block score $G_i$ without centering. For maxima select a
maximizing list. For logarithmic sums take the distribution
of lists under the free path measure. Denote averages over
the selected list or distribution by $\langle\cdot\rangle$.

We first show that, given any $\varepsilon>0$, by taking
$L$ large then $t$ sufficiently large,
\begin{equation}\label{ploss}
 \E\left\langle\sum_{i=1}^q
   \big(1+|G_i|/L\big)\ind_{\{j_i/L\notin V\
            \text{ or }\ G_i>L(f(j_i/L)+\delta)\}}\right\rangle
       \le \varepsilon q .
\end{equation}
At every fixed list the centered deviations
$D_i=|G_i/L-f(j_i/L)|$ are independent. For each $\gamma>0$
their probabilities of exceeding $\gamma$ are at most
$C_\gamma\exp(-c_\gamma L/\log^4(2+L))+
C L^2\exp(-c\log^2(2+L))$ by the clipped concentration and
mean approximation of M, Section~3.1. For $z\ge C_1$,
$\PP(D_i>z)\le C\exp(-c L z)$ by the exponential moment
along a fixed path, counting $2^L$ paths and allowing
$L\log2$ for the entropy. Consequently
$\log\E\exp((\log L)^{3/2}D_i)=o((\log L)^{3/2})$
uniformly, by splitting at $\gamma,C_1$ and then decreasing
$\gamma$. There are at most $(L+1)^q$ lists. Bounding the
exponential of the maximum by a sum gives
\[
             \E\max_{\rm lists}\sum_i D_i\le o_L(1)\,q .
\]
The free value has mean $-o(t)$ uniformly by M, Section~4.
In logarithmic sums the entropy of the list of cuts including
the final point is at most $(q+1)\log(L+1)$. The expected
supremum of the absolute final short score, including its
tilt, is $O_L(\log(2+t))$ by the exponential moment and
a union over initial positions and paths. Thus
\[
 \E\left\langle\sum_{i=1}^q
    [P(m)-f(j_i/L)-m j_i/L]\right\rangle
                      \le (o_L(1)+o_{t;L}(1))q.
\]
The bracket is bounded away from zero outside $V$ uniformly
by compactness. Together with boundedness of $f$ and the
estimate on $\sum D_i$ this proves \eqref{ploss}.

Use one box $Q$ of Lemma~\ref{ppattern} on each complete
interval at each integer left endpoint for which some
$x_i$ in the tube satisfies $[x_i,x_i+L]\subset Q$ in
space. Replace it by an independent sample conditional on
the pattern event. For a fixed list the change is exactly
the change in $G_i$. The change in $U_t$ is at least its
average over the old lists by taking the old choice or using
Jensen's inequality. These comparisons are simultaneous
for arbitrary separate choices of the new patterns.
If the full spatial interval $[x_i,x_i+L]$ lies in $Q$
and the block is good in \eqref{ploss}, the increase is at
least $3\delta L$. At any intersecting box the loss is at
most $G_i^++B L$ when the spatial interval is contained.
For partial overlap one must also bound the old rewards
outside the box. More directly for \emph{every} overlap
the loss is at most
\[
   BL+\max_{\pi\text{ from }x_i}\sum_{p\in\pi}
             (|\eta_0(p)|+|\eta_1(p)|),
\]
with paths of length $L$ and the appropriate payment convention,
by testing each old path separately. Call this last bound $Z_i$.
It satisfies $\E\max_{\rm lists}\sum_i Z_i\le C_B L q$
with $C_B$ independent of $L$ by the same exponential count
over full paths of length $qL$ from zero. Indeed the paths
in this last maximum need not end at the next cut in the
list. Allow instead all $(L+1)^q$ choices of beginnings
and $2^{Lq}$ choices of paths, still at most $\exp(C Lq)$
in total. For each choice the payments are independent.

For each entrance the number of full containments is at most
$\lceil RL\rceil$ and, in the tube, at least $(R-2)L$.
The number of partial overlaps is at most $2L+2$. The
expected mass in the tube is at least $0.98$. Summing the
changes thus gives at least
\[
     3\delta(0.98-\varepsilon)(R-2)L^2q
         - C_B(R+1)\varepsilon L^2q-C'_B L^2q.
\]
Choose $R$ large, then $\varepsilon$ small, then fix $L$.
This is at least $c t$ for all sufficiently large $t$.

The sum of the mean changes is the covariance of $U_t$ with
the sum of the pattern indicators divided by their respective
probabilities, even for signed changes. The number of boxes
is $O(t W_t)$, their overlap degree is bounded and their
probabilities are bounded below, since $L,R$ are now fixed.
Cauchy--Schwarz proves the lower bound.
\end{proof}
