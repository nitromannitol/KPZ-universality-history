
\subsection*{Why changing the local size alone cannot suffice}

\begin{theorem}\label{thm:arrow}
\proved In the class of Theorem 1, no real-valued function
of the entries on a fixed finite set in a fixed finite number
of strips can make the asserted implication true. This holds
even if the set may depend on the law. The same holds for any
size bounded on kernels of bounded range having a fixed finite
alphabet of allowed scores and missing transitions.
\end{theorem}
\begin{proof}
We give the construction of \citet[section on both time
faces]{Astra}. At every $z\in\Z^2$ choose independently a
fair bit $B_z$ and a fair sign $\sigma_z$. The only bond drawn
upward from $z$ goes to $z+(B_z,1)$, with scores $\sigma_z$
up and $-\sigma_z$ down. Take maxima. All finite scores are
in $\{-1,1\}$. Within each strip no two bonds cross.
The strips are i.i.d.\ with independent inputs at each lower
station. In particular $X\le2$.

There is no simple cycle, since a lowest vertex of a cycle
would have two upward bonds. All upward rays coalesce almost
surely. Indeed after bringing their starts to a common level
the separation until meeting is the walk with step probabilities
$1/4,1/2,1/4$ at $-1,0,1$. At initial distance $d$ the chance
of avoiding zero for $k$ steps is at most
$C d/\sqrt{k}$ for $d\ge1$. To see this, condition on the
$\mathrm{Bin}(k,1/2)$ number $m$ of nonzero moves. The
reflection principle \citep[Theorem 4.9.1]{Dur} gives the
survival probability $\PP(1-d\le S_m<1+d)$ for simple
symmetric walk $S$ started at zero, bounded by
$C d/\sqrt{m+1}$ by the central binomial bound.
Use Chebyshev's inequality below $k/4$.
Countable intersection gives one tree on the plane.
Every walk reduces by backtracking to its unique simple
path with unchanged score.

For endpoints $0,(\lfloor nv\rfloor,n)$ the length of
this path is $n$ plus twice the further meeting time.
The distance on alignment is $O(n)$, and is
$O_{\PP}(\sqrt n)$ at $v=1/2$. Thus the length is
$O_{\PP}(n^2)$ at all fixed speeds and $O_{\PP}(n)$ at
the speed $1/2$. Conditional on the arrows the score is
the sum of that many independent fair signs. Chebyshev's
inequality, first on a fixed multiple of the length bound,
gives interiority and $f(1/2)=0$. For both roundings a
monotone ray of length $n$ with prescribed endpoint and
all positive signs has positive probability. Hence $s(1/2)\ge1$.
In fact the gap persists if the comparison freezes any
fixed number of layers at each end. Extend the two rays to
just above the frozen region of the upper endpoint. On the
remaining free layers prescribe arrows to close the gap at
one station per step. This takes at most $n+O(1)$ steps
per ray, and one can choose all free traversal signs favorably.
Only a bounded number of traversals use frozen signs.

The largest atom of the conditional score distribution is
at most $C/\sqrt n$ since the length is at least $n$.
No interval of length $O(n^{1/3})$ can have probability
bounded below. This precludes even one-point tightness
for any deterministic centering. On every finite observation
set there are only finitely many possible inputs, proving
the claim about moments.
\end{proof}

\begin{remark}
The example uses missing edges and requires a deterministic
rate only at the tested speed. Theorem~\ref{thm:dimers} on six
exits has neither limitation, but it concerns the proposed
one-step observation. A test assigning infinite size to
a forbidden local pattern is a structural exclusion.
Theorem~\ref{thm:arrow} does not concern arbitrary unbounded
functions of a whole infinite strip.
\end{remark}

\subsection*{Which model checks survive?}

\begin{proposition}\label{prop:singlemoment}
\proved For the two directed steps of displacements zero and
one with real i.i.d.\ pairs at departures or arrivals, (T)
is finiteness of the absolute fifth moments of the better
incoming and the better outgoing reward. For a single
vertex reward it is $\E|\eta|^5<\infty$.
For i.i.d.\ plane bond costs it is $\E(\min_{1\le j\le4}\tau_j)^5
<\infty$ using independent copies. For the two Poisson rules
of Proposition~\ref{prop:kpois} it holds with every power.
\end{proposition}
\begin{proof}
For the directed steps each aggregate differs from its better
entry by at most $1+\log 2$. One of the two orientations reads
one pair itself and the other reads independently sampled
coordinates. The vertex case follows since one orientation
reads the same reward twice. The plane calculation follows
from the four distinct bonds above.
For deposition the chronological count in
Proposition~\ref{prop:kpois} bounds every score out of or into
one station from above with a factorial tail. Waiting gives zero
as a lower bound on the aggregate. For the action the constant
path gives the same lower bound. A unit-time path starting
in $[0,2]$ in either time orientation with largest displacement
in $[j,j+1)$ has score at most
$bN([-j-1,j+3])-j^2/2$, where $N$ counts all points in the
indicated interval in that unit of time. Hence even before
subtracting the endpoint penalty, the probability of exceeding
$u$ for some such path is at most
\[
       e^{-u}\sum_{j\ge0}
            \exp\{\lambda(2j+4)(e^b-1)-j^2/2\}.
\]
\end{proof}

\step{Implications}
For plane costs require the gap in every direction, equivalently
usefulness by Theorem~\ref{allfpp}. The moment implies the
required endpoint bound, so the conclusion holds. For the two
Poisson rules the gap and the conclusion hold at every interior
speed by Proposition~\ref{prop:kpois} and
Corollary~\ref{cor:elementary}. For the directed rules the
gap is computed in Proposition~\ref{prop:kpair}. The conclusion
holds under the additional assumptions of
Corollary~\ref{cor:elementary}, with the explicitly solvable
pairs in Section~\ref{sec:twelve}. For vertices, at precisely
the fifth moment, the remaining condition is
$0<-f''(v)<\infty$ by \citet[Theorems 51.1 and 66.2,
Corollary 50.4]{M}. That condition follows there if the
upper tail is $O(u^{-6})$. For edges with arbitrary
dependence at a site, \citet[Theorem 1]{Powers} gives the
same sufficient test under $\PP(\max_i\eta_i>u)=O(u^{-r})$,
$r>5$, with curvature automatic at $r=6$. An individual
negative part can have infinite mean. For \textup{(T)} alone on the tails,
\citet[Theorem 1]{Best} proves the same curvature
criterion. With two-sided quadratic bounds at the speed,
the units may be taken slowly varying and bounded
above and away from zero \citep[Theorem 8.2]{Best}.

For ordinary products let $Q=e^K$ on $\Z$, supported exactly
on $0\le y-x\le d$ for any fixed integer $d\ge1$.
Take bounded log entries there and assume each row is the same
nondecreasing Borel function of the independent uniforms in
a fixed finite neighborhood of its index. Planarity is exactly
nonnegativity of the ordered two by two minors.
Now (I,T) hold, and (N) at one interior speed is equivalent to
one nonconstant entry. Indeed \citet[Lemma 3.1]{Band} gives the
strict gap at every such speed, using the essential supremum
at both rounded displacements. In the deterministic case the
two rates agree. Its Theorem~1 proves the conclusion at every
$0<v<d$ under this single nondegeneracy test.

\begin{remark}[Converse]
For pairs, convergence at one interior
speed forces $\E\max(0,\eta_0,\eta_1)^5<\infty$
and $u^5\PP(D>u)\to0$, with $D$ as in
\eqref{pairtail}, by \citet[Theorem~1]{Necessary}.
Even for vertices (T) can be stronger than necessary. For example,
let $\eta=-Y$ with $Y\ge0$ and
$\PP(Y>u)=u^{-5}/\log u$ for $u\ge e$, with a continuous
distribution. The fifth moment diverges by integration, but
the adverse endpoint test holds and the upper support is
bounded. Thus the field converges at every interior velocity
for both rules by \citet[Corollary 50.4 and Theorem 50.3]{M}.
\end{remark}

\step{Why five}
For the Flory prediction on favorable vertex rewards see
\citet[Section II, (6)--(7) and Table I]{GLBR}, citing
Zhang (1990) and Krug (1991), and
\citet[Section 3, (7)]{BBP}. The project simulations
\citep[Sections 1--3 and 5]{Num} support the exponents
predicted for $2<\alpha<5$. The large-site mechanism
appears in the endpoint test below. It gives only the
weak tail condition. The necessity of the favorable fifth
moment in \citet[Theorem 51.1]{M} uses in addition a sum
over smaller rewards, controlled by varying two adjacent
payments and tracking the effect on two passage values.
For arbitrary pairs, \citet[Sections 1--2]{Necessary}
insert an independent pair where the preferred start
changes and sum gains over disjoint ranges of prices.
This too uses rewards below the fluctuation scale.
