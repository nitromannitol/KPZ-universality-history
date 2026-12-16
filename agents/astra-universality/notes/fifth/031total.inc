
\subsection{Integrating with respect to the difference of the offers}

\begin{proposition}\label{ftotal}
\proved Uniformly in the above experiments, with a
bounded number of starts and arbitrary offers,
\begin{align}
       \sum_{t,k}\E X^\pm_{t,k}&\le C,\label{fareabound}\\
       \lim_{B\to\infty}\ \sup
       \sum_{t,k}\E\big(X^\pm_{t,k}-X^\pm_{t,k}(B)\big)&=0.
                                                        \label{farui}
\end{align}
For fixed $B$, outside positions counted in
Proposition~\ref{fcount} at loss $b$ for at least one
pair of starts in the shorter experiment below,
the truncated masses have total expectation tending
uniformly to zero as $b\to\infty$. In counting, allow
a shift of at most one station.
\end{proposition}
\begin{proof}
For sums the two rows of the derivative matrix are
averages over the starts in their respective groups.
Bilinearity bounds the determinant by the sum of
the determinants for the possible single pairs,
without offers. For maxima select winners at the
given prices. This gives the same bound almost
everywhere even with ties, since affine functions
agreeing on a region have the same derivatives
there. Work with two individual starts.

Delete row $t$ and use the displacement-one step
without charge there, translating the later environment
one station to the left. This gives the ordinary
experiment of duration $T-1$ with terminal $a-1$.
At the join, write $A_j(x)$ for the uncentered
prefix from start number $j$ and $C_x=y_{x+1}$
for the continuation. In this notation the two
marked stations are $z=k-1,z+1=k$, with
$u=C_z,v'=C_{z+1}$. Let $F_j$ denote the ordinary
uncentered outputs. Use one such shorter experiment
for the estimates summed over all rows $t$, by
linearity of expectation, with a fresh independent
row of pairs for each $t$.

Give start number two a difference $\lambda$ of
price and set
\[
 c_x=A_1(x)\oplus(\lambda+A_2(x)),\qquad
 b_x=\partial_\lambda c_x,\qquad
 G_k=b_k-b_{k-1},\qquad Z^0=F_1\oplus(\lambda+F_2).
\]
Use only edges where both columns are accessible.
At a missing column the determinant vanishes.
The $b_x$ are nondecreasing where defined, by
ordering of the two rows of prefix scores. For
this price let $Z$ be the aggregate of all the
$c_x$ plus the corresponding entries in
\eqref{frow}. The two marked terms are
\[
              V_-=c_z+y_*+\xi,\qquad
                       V_+=c_{z+1}+y_*+\zeta .
\]
For sums the measure $J\dd\xi\dd\zeta$ is obtained
by integration in $\lambda$ of
\begin{equation}\label{fprice}
              G_k e^{V_-+V_+-2Z}
                   \dd\lambda\dd\xi\dd\zeta .
\end{equation}
Indeed $G_k e^{c_z+c_{z+1}}$ is the prefix minor times
$e^\lambda$, and $\int e^{\lambda-2Z}\dd\lambda$
is the reciprocal product of the two unpriced
output masses. For maxima impose $V_-=V_+=Z$,
take $\xi=\lambda+\zeta+A_2(k)-A_1(k-1)$
and use $G_k\dd\lambda\dd\zeta$, omitting missing
prefixes. This is exactly the unit-Jacobian change
in M, Section~57.2. On the region of positive
determinant the two winners strictly choose the
respective marks and this is the price at which
their values agree. Conversely $G_k=1$ requires
the corresponding strictly winning prefixes,
and ties with unmarked alternatives have zero area.

For $l\ge1$ introduce the test
\[
 E_l=\{|c_k-c_{k-1}|\le l,\
            \min(c_k,c_{k-1})+y_*\ge Z^0-l\},
\]
requiring all terms finite. We use
\begin{equation}\label{foccupation}
   \sum_k\int G_k\ind_{E_l}\dd\lambda\le C l,\qquad
     \sum_{t,k}\E\int G_k\ind_{E_l}\dd\lambda\le C l^4.
\end{equation}
Here is the argument from M, (57.6). For
$|\lambda+F_2-F_1|\le2l+2$ sum $G_k\le1$
in the sense $\sum_k G_k\le1$. To the right of
this price interval, at the marked station $x$
with $C_x=y_*$ we need
$A_2(x)+C_x\ge F_2-l-\log2$. Take the leftmost
such $x_0$. For $k>x_0$ the sum of $G_k$
is at most $1-b_{x_0}\le 2e^{l-\lambda-F_2+F_1}$.
For $k=x_0$ integrate the derivative of
$c_k-c_{k-1}$ while it lies in $[-l,l]$,
costing at most $2l$. On the left use the
rightmost admissible first-start station and
its immediate right edge. This proves the first
bound.

Let $d$ be the normalized score in the shorter
experiment of the second family of
Proposition~\ref{fcount}, with adjacent columns
$k-1,k$ continuing from the one with $C_x=y_*$.
For sums, first-meeting cancellation gives
\[
             G_k\le\exp(d+2l-|\lambda+F_2-F_1|)
                                    \quad\text{on }E_l .
\]
Indeed the disjoint prefix mass is the prefix minor
and the two continuations contribute $e^{2y_*}$.
For maxima with $G_k=1$ the two winning prefixes
are disjoint by their strict choices, giving the
same inequality. Rows with $d\ge-4l$ have expected
count at most $C l^3$, so the first bound suffices.
For $-2d_0\le d<-d_0$, $d_0=4l,8l,\ldots$,
there are at most $C d_0^6$ positions in expectation
and the integral per position is at most
$2 e^{-d_0+2l}$. This gives \eqref{foccupation}.

\step{Rectangles in the plane of the two offers}
Suppose a domain is in a rectangle in
$[-C_0 b,C_0 b]^2$ with one side of length
at most $d_1$, $b\ge1$. The rectangle may be
chosen from the shorter experiment and the two
marked pairs. For fixed $\lambda$, integrating
in the other variable first costs at most two
by $e^{-|V_--V_+|}$ in sums or by the price
constraint in maxima. This applies with the
roles of the variables interchanged. Hence the
cost is at most $2d_1G_k\dd\lambda$.

We also have
\[
                         Z\ge Z^0-C_0 b-R
\]
where $R$ is the average of the \emph{unmarked}
$U_x$ with weights $e^{c_x+C_x-Z^0}$ for sums,
or is the corresponding cost at an ordinary
winning station for maxima, zero if marked.
Indeed \eqref{frow} offers $C_x$ at every
unmarked station with a payment, and the two
marks offer at least $C_x-C_0b$. For sums use
Jensen. Conditional on the shorter experiment
and the marked pairs at fixed $\lambda$,
$\PP(R>l)\le C l^{-5}$ for $l\ge1$.

Use $E_{C_1 b}$ first with $C_1$ sufficiently
large depending on $C_0$. Its cost after summing
and averaging is at most $C d_1 b^4$ for
deterministic $d_1$. On first success at $E_l$
with $l=2C_1 b,4C_1 b,\ldots$ and $R\le l/20$,
failure at $l/2$ implies either
$|V_--V_+|\ge l/4$ or $\min(V_-,V_+)\le Z-l/4$.
This costs an extra factor $C e^{-l/8}$ by
keeping half the exponential for integration,
or gives zero in maxima. On $R>l/20$ the
conditional probability bound applies before
summation since we have dropped all other
constraints involving the unmarked row.
The total for these larger levels is thus at most
$C d_1\sum_l l^{-5}l^4\le C d_1/b$.
All these bounds may be multiplied by an
upper bound on the conditional probability
of any required event on the two marked pairs
given the shorter experiment, since the estimates
are uniform in those pairs, with a deterministic
side bound on that event.

\step{The dyadic sum}
For the square assign the least dyadic $b\ge1$
bounding $U_\pm$. For the triangle use also
$|r-y_*|,|s-y_*|$ in taking this maximum.
For $b>1$ and $\max U_\pm\ge b/8$, use
$d_1=C b$ and the probability bound
$2\PP(U\ge b/8)$. In the remaining part of
such a triangle one offset exceeds $b/2$
in absolute value. On a rise the second
coordinate lies in an interval of length
$e^{-b/4}$ above $P_{+,1}$ in sums, since
$s-y_*\le-b/2$. For maxima it is constant.
On a fall apply this to the first coordinate
and $P_{-,0}$. The rectangle estimate with
$d_1=e^{-b/4}$ therefore gives
\[
      C+C\sum_{b=2,4,\ldots}
              \big(b^5\PP(U\ge b/8)+b^4 e^{-b/4}\big)<\infty .
\]
This proves \eqref{fareabound} and \eqref{farui}.
For fixed truncation use first price threshold
$L\gg B$, losing $O_B(1/L)$ outside it. Within
it omit $d<-4L$ by the exponential sum just after
\eqref{foccupation}, at cost tending to zero with
$L$. This proves the statement about positions.
\end{proof}

