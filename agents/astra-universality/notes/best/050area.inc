
\section{The row identity with a moment on the best moves}

We use F, Section~3, at duration $T$ with the floor
\eqref{bfloor}. Each outside experiment therefore
has two finite fifth moments, with bounds that may
depend on $T$. We need uniform bounds in the interior
of the identity. We recall the notation to specify
where the loss estimates enter. In this section
$X^\pm_{t,k}$ are the two areas of F and are unrelated
to the size $X$ of the one-step input.

\begin{proposition}\label{barea}
\proved Uniformly in $T$ and \eqref{bfloor}, the two
areas satisfy F, Proposition~3.2, including the
truncation and position conclusions. One can require
the bounds on the two marked pairs in the truncation
before flooring.
\end{proposition}

\begin{proof}
It suffices to use one start in each ordered group
by the bilinearity argument of F. In the shorter
experiment of duration $T-1$ use terminal $a-1$
if the old terminal was $a$, and keep the same
floor. The two locations are $z=k-1,k$. Use
$c_x,C_x,Z^0,y_*$ and $D_k$ as in Section~\ref{bcount}.
Set $u=C_z$, $v'=C_k$ and let the independent
fresh pairs at this row be $P_x$, with $P_-=P_z$,
$P_+=P_k$. Write
$T_P(u,v')=(P_0+u)\oplus(P_1+v')$. For offers
$\xi,\zeta$ the entries after the prefix are
\[
 \begin{array}{c|c|c|c}
   x<z & z & k & x>k\\ \hline
   T_{P_x}(C_x,C_{x+1}) & y_*+\xi & y_*+\zeta
                                  & T_{P_x}(C_{x-1},C_x)
 \end{array}
\]
as in F, (3.1). Let $Z$ aggregate these entries
added to the $c_x$, with marked terms
$V_-=c_z+y_*+\xi$ and $V_+=c_k+y_*+\zeta$.
The positive domain is the square between the
two diagonal points with coordinates
$T_{P_\pm}(u,v')-y_*$. The subtracted domain is
the image
\begin{equation}\label{btri}
     \big(T_{P_-}(u,r')-y_*,\ T_{P_+}(s',v')-y_*\big)
\end{equation}
of the triangle $u\le s'\le r'\le v'$ on a rise,
or $v'\le r'\le s'\le u$ on a fall. Use the limiting
domains for infinite gaps and zero areas if
$y_*=-\infty$. F, Lemma~3.1 gives the identity
with the two signs and factors $1/2,1$.

\step{Price integration}
Write $G_k=\partial_\lambda(c_k-c_z)$ when both
columns are accessible. The other determinants
vanish. By F, (3.6) the measure to integrate on
each domain for sums is
\[
                 G_k e^{V_-+V_+-2Z}\dd\lambda\dd\xi\dd\zeta .
\]
For maxima take $G_k\dd\lambda\dd\zeta$ with
$V_-=V_+=Z$ and $\xi$ fixed by equality of the
two marked scores. Thus an interval of length
$d$ in either offer costs at most $2d G_k\dd\lambda$
after the other integration, using
$e^{-|V_--V_+|}$ in sums. With an additional
exponential saving one may keep half the exponent
for integration. For maxima a positive saving in
this convention means an empty contribution.
Use
\[
 E_l=\{|c_z-c_k|\le l,\ \min(c_z,c_k)+y_*\ge Z^0-l\}.
\]
On this event $\max(c_z,c_k)+y_*\le Z^0+l$,
by testing the better continuation at its own
station. By F, (3.7),
\begin{equation}\label{bprice}
    \sum_k\int G_k\ind_{E_l}\dd\lambda\le C l,\qquad
       \sum_{t,k}\E\int G_k\ind_{E_l}\dd\lambda\le C l^4.
\end{equation}
The proof uses Proposition~\ref{bpair}, and in
particular the second family with continuation
from the better station. With $d_{t,k}$ its
normalized score, $G_k$ on $E_l$ is bounded by
$\exp(d_{t,k}+2l-|\lambda+F_2-F_1|)$ as in F.
Hence terms $d_{t,k}<-4l$ cost only $C e^{-c l}$
in the second bound after summing over dyadic
ranges of $-d_{t,k}$ with the position count.

We may also discard $G_k<e^{-l}$ at that cost.
In sums $G_k$ is the difference of two logistic
functions with common argument and ordered shifts,
allowing constant limits at either end. For two
finite shifts at distance $a$ its integral over
the line is $a$ and its maximum is $\tanh(a/4)$.
On each side of the midpoint at distance $d$
its value is $\sinh(a/2)/(\cosh(a/2)+\cosh d)$.
If $a\le 16e^{-l}$ use the integral. Otherwise
for large $l$ the region in question is on
the two tails with $\cosh d\ge\cosh(a/2)$,
so its integral is $O(e^{-l})$. Constant limits
give the same assertion by direct integration.
In maxima $G_k$ is zero or one. Multiply by
the position count with $d_{t,k}\ge-4l$.
On the remainder we have
\begin{equation}\label{bpricepair}
           D_k+\lambda+2y_*\ge 2Z^0-3l,
\end{equation}
by first-meeting cancellation in sums, or by the
strict choices of the two prefix winners in maxima.
This places the row in \eqref{bpaid} with $3l$
in place of $h_N$.

\step{Sizes of the offers}
Use the least dyadic $b\ge1$ such that
$|\xi|\vee|\zeta|\le b$. This is the size of the
offers themselves, which can be much smaller
than the magnitude of an individual fresh payment.
Test $E_l$ at
$l=C_1 b,2 C_1 b,4 C_1 b,\ldots$ with $C_1$
large fixed, and use the first success.
The discarded terms of \eqref{bprice} cost
at most $C b e^{-c l}$ on each such choice.
For bounded $b,l$ the full estimate of that
display suffices. We give summable bounds for
all other terms.

At $l>C_1 b$, failure at $l/2$ gives an exponential
saving $C e^{-c l}$ in the integrand unless
$Z< Z^0-l/8$. Indeed either the two marked offers
after the prefix differ by more than $l/4$, or
the lesser is below $Z-l/4$, by the bound $b$
on the two changes. When $l>T^{1-\kappa/2}$
this last alternative for $Z$ is impossible at
all large $T$ since every unmarked station has
its ordinary continuation with loss at most $B_T$
and both marks have loss at most $b$.

For $l\le T^{1-\kappa/2}$ let $\pi_x$ be the
ordinary priced probability through $x$, using
a fixed winner for maxima. At a marked station
the ordinary contribution is available within
loss $b$. At any other $x$ with
$c_x+C_x\ge Z^0-l$, apply Lemma~\ref{bswitchlemma}
with $z=x$ and $\epsilon$ small. If the prefix
can be changed, the same continuation can be
kept with either of two payments. For $x<z$
in the notation of this section these are
$P_{x,0}$ and $P_{x-1,1}$, for $x>k$ they are
$P_{x,1}$ and $P_{x+1,0}$. If the continuation
can be changed, use the better move of $P_x$.
Thus outside failure of the lemma, the contribution
is available within loss $2\epsilon l$ except
for a fresh event of conditional probability
at most $2\PP(X>\epsilon l)$. Only unmarked
pairs were needed. There is bounded multiplicity
in this transfer since a station can change by at
most one. Consequently $Z<Z^0-l/8$ requires a
total ordinary probability at least $1/2$ on
the three kinds of exceptions: fresh failures,
failures in Lemma~\ref{bswitchlemma}, or stations
of probability below $e^{-l}$. This holds for all
sufficiently large $l$ by summing the transferred
contributions. For maxima just test the winner.


Bound the indicator by twice the exceptional
probability mass. For the fresh failures conditioning
on the shorter experiment suffices, with sum
of the $\pi_x$ equal to one. The cost is at most
\[
                       C b l^4 \PP(X>\epsilon l)
\]
by \eqref{bprice}. For the small probabilities
split $-\log\pi_x$ dyadically into $[d,2d)$
starting at $l$. By \eqref{bpricepair} and
Proposition~\ref{btwopath}, with final height
comparable to and at least $3d$, the expected
number of possible $(x,t)$ allowing any such
choice of $k,\lambda$ is at most $C d^6$.
Use $O(T^2)$ if $3d>h_0$. We can therefore bound
their mass on each row by $e^{-d}$ times the
number of possible $x$, before the sum over $k$
and the integral over $\lambda$. The first
bound of \eqref{bprice} gives total cost
$C b l\sum_d d^6 e^{-d}$.

For failures in Lemma~\ref{bswitchlemma}, use
Proposition~\ref{btwopath} at $r\ge K l$ with
$K>10$. Use the row bound at the original $x$,
again allowing all $k,\lambda$ before the sum
and price integral, and bounding the total
possible ordinary mass by one on a participating
row. This costs at most
\begin{equation}\label{bissuecost}
 C b l\sum_{r=Kl,2Kl,\ldots}
       \big\{r^{-2}(r/b_r)^{10}a(b_r)+r^{-10}\big\}.
\end{equation}
This completes the bound for $l>C_1 b$.

\step{A negative offer at the first price threshold}
It remains to treat $l=C_1 b$ at large $b$.
We can pay $C b^5\PP(X>c b)$ for any required
fresh event of probability at most $C\PP(X>c b)$,
by \eqref{bprice}, also when it uses unmarked
pairs. Hence assume both fresh gains and the best
loss of each marked pair are at most $b/100$.
Any offer of absolute size greater than $b/2$
must be negative. We describe a rise $u\le v'$.
Such a negative offer requires
\[
                    v'-u\ge b/3
\]
by the best loss bound and the restriction on
the offsets in \eqref{btri}. We claim we can
also require
\begin{equation}\label{bpay}
              P_{-,1}\le-b/8\quad\text{or}\quad P_{+,1}\le-b/8
\end{equation}
apart from an exponentially thin interval in
one coordinate. In the square this is immediate
from the two diagonal values. In the triangle
a large negative second coordinate forces the
second inequality. For a large negative first
coordinate and neither inequality we have
$s'\le r'\le v'-3b/8$. The second coordinate
is then in an interval of length $e^{-b/5}$
above $P_{+,1}$ in sums and equals it in maxima.
Its total cost is at most $C l^4 e^{-b/5}$ by
\eqref{bprice}. If $l>T^{1-\kappa/2}$ then
\eqref{bpay} is impossible for large $T$ by
\eqref{bfloor}.

At smaller $l$ apply Lemma~\ref{bswitchlemma}
with $x=k$ and with prefix at the station of
the large negative offer, choosing
$\epsilon<1/(100 C_1)$ and $D_1=1$. The price
test supplies \eqref{bnear}. The continuation
alternative fails by the large difference just
proved. If the prefix alternative holds we can
go to station $k+1$ instead, then keep the same
continuation $v'$ by paying $P_{k+1,0}$. Unless
this payment is below $-b/100$, this beats the
negative offer by at least $b/4$ and gives the
exponential saving. In conjunction with \eqref{bpay}
the exceptional payment requires one of two
independent-pair tests of probability at most
$\PP(X>b/101)$. Here the step-one payment in
\eqref{bpay} and the new step-zero payment are
from independent pairs, whether or not their
sites are adjacent. These are tests of the same
law as the third variable in \eqref{bthree}.
On a fall interchange the two coordinates in
the argument, using $r'\le s'\le u$, the
step-zero payment of a mark and the step-one
payment at $z-1$. In this case the first
coordinate is exponentially close to $P_{-,0}$
when the second is large negative and neither
step-zero payment is below $-b/8$. This gives
the same bounds. The remaining possibility is
failure of the station comparison itself, with
cost \eqref{bissuecost} now by the second family
at the marked stations.

\step{Summation and truncation}
For each $l$ the sum of the possible $b$ is
$O(l)$. Thus the fresh costs sum by
$\sum_l l^5\PP(X>c l)<\infty$ on the geometric
list. In \eqref{bissuecost} put $r=2^j K l$.
For each $j$ the sum of $a(c_* (2^j K)^{1-\alpha}l)$
over $l$ is uniformly bounded by the fifth moment
as in \eqref{bseries}. The remaining series has
terms $C\,2^{-j(2-10\alpha)}$ and converges.
All exponential errors and the $r^{-10}$ sums
are finite as well. These bounds are uniform
for large $T$ and have vanishing tails on
discarding $b$ or $l$ above large constants.
Bounded durations can also be included by F,
Lemma~3.1 with a uniformly bounded floor cost
and integrable squared gains.

For fixed upper bounds on $b,l$ the restriction
to bounded actual marked pairs before flooring
has vanishing cost by \eqref{bprice} and their
independence of the shorter experiment. With
these pairs bounded the offsets outside a large
square in \eqref{btri} have exponentially small
width in one coordinate by the same suppression
as above. This proves the uniform truncation
assertion. To localize positions, after fixing
$b,l$ discard $d_{t,k}<-D$ for large $D$ by
the exponential sum following \eqref{bprice}.
Thus all the remaining mass is within one
station of a counted position at a fixed loss.
This proves the proposition.
\end{proof}

