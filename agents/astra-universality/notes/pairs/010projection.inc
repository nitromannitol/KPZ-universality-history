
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
Here $s(v)$ is the best attainable rate of C, Theorem~13.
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

\subsection{The order of one profile}

For arrival payments, start with arbitrary fixed prices at the
initial stations. Missing prices are $-\infty$. With the tilt and
centering absorbed into $\eta$, a new profile has the entries
\begin{equation}\label{pupdate}
       h'(x)=(h(x)+\eta_0(x))\oplus(h(x-1)+\eta_1(x)).
\end{equation}
Here $\oplus$ means maximum or logarithmic sum. Deterministic
restrictions to a graph may delete terms of the formula. Given
$h$ these entries are independent. Write $Q_x(u,h)$ for the
lower quantile of the right side at $0<u<1$, assigning
$-\infty$ when there are no finite terms. It is increasing
in $u$ and coordinatewise in $h$. Deleting terms only decreases
it. The update may therefore be made at independent uniforms,
successively on each row. This gives the full law of all
profiles from this one initial condition. In particular the
scores from a fixed start to all endpoints of a common duration
are associated, by product association as in M, Section~19.1 after Lemma~19.1. For departure pairs the
corresponding statement holds with the terminal prices fixed
and the rows traversed in reverse, replacing $x-1$ by $x+1$.

We may do this while retaining the old paths. On each site
let $F$ be the conditional distribution function of its
update given the preceding profile in the chosen order. Use
a fresh uniform on the quantile interval
$[F(h'(x)-),F(h'(x))]$, with the only point if the interval
is a singleton. The result is uniform conditionally on
everything so far, by the distributional transform
\citep[Proposition~2.15 and Theorem~2.16]{Oer}. It recovers the given update
under $Q_x$ almost surely. A deterministic missing value
uses an independent uniform. Different rows and sites thus
give independent uniforms. Conversely given these uniforms
one may draw the original pairs by regular conditional
probability \citep[Theorem~4.1.18]{Dur}. We only need
finite graphs throughout this construction.


\subsection{Projection in a finite graph}

Work in the order of \eqref{pupdate}, reversing time if
necessary. In a directed graph take a score $V$ between
two nonempty finite sets on given time faces with prices
on both sets, aggregating with the same operation also
over the two sets. We assume a finite score and use
deterministic restrictions on the allowed sites and
edges. Missing prices are allowed. Use any deterministic
centering additive over steps.

Take a partition of time and finitely many boxes $Q$ in its
intervals, one interval per box. For each $Q$ of duration
$h_Q$ choose fixed sets $I_Q,J_Q$ of stations on its
initial and final faces and real thresholds $B_Q,D_Q$,
$D_Q>0$. Assume that with probability at least $p>0$ the
score from every $x\in I_Q$ to every $y\in J_Q$ using
just the graph and data in the box is at least $B_Q+D_Q$.
An interval of a path passes at $Q$ if it has these ends
and the full graph score in the interval at those ends is
at most $B_Q$. In the maximum take one maximizing path.
For sums use the normalized path measure at $V$. Write
$M_Q$ for the mass passing at $Q$ under this choice.

\begin{lemma}\label{praise}
\proved There are variables $Y_Q$ on the enlarged space of
pairs and uniforms, with
\[
 \E Y_Q=0,\qquad \E Y_Q^2\le p^{-1},\qquad
 \E Y_Q Y_{Q'}=0\quad\text{for disjoint boxes}.
\]
Here disjointness is for the sites charged in the two
boxes. Write $r_y$ for the old mass at exit $y$ on the final face
of this interval, and $m_y$ for the mass there passing
at $Q$, so $\sum m_y=M_Q$. For each nondecreasing bounded
function $\phi$,
\begin{equation}\label{pgain}
 \E[\phi(V)Y_Q]\ge
 \E[\phi(V+L_Q)-\phi(V)],\qquad
 L_Q=\frac{D_Q}2\sum_{y:\ m_y\ge e^{-D_Q/2}r_y}m_y.
\end{equation}
We may also use $\phi(x)=x$ if $V$ is integrable.
\end{lemma}
\begin{proof}
At the start of the interval let $h$ be the profile
from the initial prices. If all $h(x)$ on $I_Q$ are
missing take $Y_Q=0$, since $M_Q=0$. Otherwise put
$c_Q=\bigoplus_{x\in I_Q}h(x)$. Generate a profile on the
restricted box graph with these initial values on $I_Q$
and no others. Use its own quantile map on the original
uniforms, with missing terms deleted. Write $A_Q$ for the
event that all outputs on $J_Q$ are at least
$c_Q+B_Q+D_Q$. This event is increasing in the uniforms
inside $Q$, depends otherwise just on the prices at the
beginning of the interval, and has conditional probability
$p_Q\ge p$ by the simultaneous crossing hypothesis and
aggregation over all entrances. Use
\[
                       Y_Q=\ind_{A_Q}/p_Q-1 .
\]
The first two assertions are immediate by conditioning on
the past. The orthogonality follows by that conditioning
for different intervals, and by conditional independence
for disjoint boxes in the same interval.

Given the past, condition these uniforms on $A_Q$ by
coupling them upwards by product association and
\citet[Section~1, (2)]{Lin}. One may do this separately
for every fixed past in evaluating the expectations. Keep
the other uniforms of the interval and the actual pairs
strictly afterwards. At the end of the interval every
new unrestricted price $h'(y)$ dominates the old one
$h_0'(y)$ by monotonicity, and on $J_Q$ also dominates
$c_Q+B_Q+D_Q$ by comparison with the restricted update.
The new value $V'$ is obtained with the same remaining data.
The conditional-law comparison gives
$\E[\phi(V)Y_Q]=\E[\phi(V')-\phi(V)]$, understood as iterated
integrals. The unused uniforms afterwards need not be kept.

For a maximum the gain is at least $D_Q$ if $M_Q=1$.
For a sum the mass in the profile at $y$ from all
passing entrances, before normalization, is at most
$e^{c_Q+B_Q}$. The ratio to the total there,
$e^{h_0'(y)}$, is $m_y/r_y$ when $r_y>0$ since all
continuations are given the same weight for this $y$.
Thus the gain factor for this exit is at least
$\max(1,e^{D_Q}m_y/r_y)$. Jensen's inequality gives
\[
 V'-V\ \ge\ \sum_{y:r_y>0}r_y\log\max(1,e^{D_Q}m_y/r_y)
             \ \ge\ L_Q .
\]
This proves \eqref{pgain}, including for the identity by
truncation since $L_Q\le D_Q$ and $Y_Q$ is bounded.
\end{proof}

If at most $C_1$ exit windows in the same interval contain
any given station, and $D_Q=D$ throughout, then over this
interval we have deterministically
\begin{equation}\label{pmissing}
          \sum_Q L_Q\ge
                 (D/2)\left(\sum_Q M_Q-C_1e^{-D/2}\right).
\end{equation}
In particular the small mass discarded is controlled
independently of the number of entrance windows.

\subsection{Using the gap at a fixed length}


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
radius $D W_t$ about a contact chord. We fix an integer $L$ sufficiently
large and justify this choice below. Divide time into $q=\lfloor t/L\rfloor$ complete
intervals, leaving a last interval of length less than $L$.
A list of successive stations at the cuts specifies a block
displacement $j_i$, moving from $x_i$ to $x_i+j_i$, and a
block score $G_i$ without centering. For maxima select a
maximizing list. For logarithmic sums take the distribution
of lists under the free path measure. Denote averages over
the selected list or distribution by $\langle\cdot\rangle$.

Choose $\delta>0$ so that $s\ge f+6\delta$ on a
compact neighborhood $V\subset(0,1)$ of all contact
speeds in \eqref{pstrict}. This is possible by C,
Theorem~13. For all sufficiently large $L$, for each
$j/L\in V$,
\[
       \PP\{G_L(j)>L(f(j/L)+2\delta)\}>0,
\]
where $G_L(j)=G((0,0),(j,L))$. To check uniformity,
pass on a contrary sequence to $j/L\to x\in V$. On
an initial segment of duration $\lfloor(1-\theta)L\rfloor$
use the rounded displacement of speed $x$, reaching
rate $f(x)+5\delta$ with positive probability by C,
Lemma~1.2. For fixed small $\theta>0$ the remaining
displacement can be completed for all large $L$, since
$x$ is interior. Require at each of these remaining
steps a score at least $-B$, possible for a fixed finite
$B$ on both kinds of step. Independence, continuity of
$f$ and a sufficiently small $\theta$ give the contradiction.

We show that, given any $\varepsilon>0$, by taking
$L$ large then $t$ sufficiently large,
\begin{equation}\label{ploss}
 \E\left\langle\sum_{i=1}^q
   \ind_{\{j_i/L\notin V\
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
by compactness. Together with the estimate on $\sum D_i$ this proves \eqref{ploss}.


Use one test for each complete interval and each pair
of end stations with initial station in the tube and
$j/L\in V$. Apply Lemma~\ref{praise} with singleton
entrance and exit sets, interchanging the two ends for
a departure pair. Its box contains the whole cone for
this displacement. Use the original score threshold
$B_Q=L(f(j/L)+\delta)$ and $D_Q=\delta L$.
Use uncentered scores within this application, assigning
the full tilt and centering to the end prices.
The lower bound on success probabilities is positive
uniformly by finiteness at this fixed $L$. At a given
interval any exit belongs to at most $L+1$ tests in
either order. Thus \eqref{pmissing}, \eqref{ploss}
at $\varepsilon=1/8$ and expected confined mass at least
$0.98$ give
\[
 \sum_Q \E[U_t Y_Q]\ge
       \frac{\delta L q}2
             \left(0.98-\frac18-(L+1)e^{-\delta L/2}\right)
                  \ge c t
\]
by fixing $L$ large. There are $O_L(t W_t)$ boxes,
each intersecting at most $O_L(1)$ others. Cauchy--Schwarz
and the orthogonality in Lemma~\ref{praise} prove the
lower bound.
\end{proof}
