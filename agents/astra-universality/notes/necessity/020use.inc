
\subsection{Keeping a random price inside a fixed interval}

We use the following consequence of the hypothesis.
In moving units $b^3,b^2$ of time and space take a
bounded rectangle and a spatial subinterval with
positive margin to its sides. For any $\delta>0$
and $d>0$, except with probability at most $\delta$
all pairs of stations in this subinterval with time
gap at least $d$ have centered score at least $-C b$
using only paths in the rectangle. The constant and
the threshold on $b$ can be uniform with fixed bounds
on the rectangle and fixed lower bounds on the two
margins and $d$.

Indeed divide each chord into $K$ nearly equal lengths
and round the straight line at these cuts. In units
$b^3/K, b^2/K^{2/3}$ each piece has bounded duration
above and below and bounded moving displacement. Use
overlapping boxes of bounded size in these units,
in number polynomial in $K$. Apply Lemma~\ref{nslab}
below at height $b/K^{1/3}$, with $L=K^{1/3}$,
all constants in that lemma fixed first. There is
only one time group. An arbitrary power of $L^{-1}$
and an $o_b(1)$ for each fixed $K$ suffice by choosing
$K$ large and then $b$ large. The spatial enlargement
$O(K^{-1/3}b^2)$ fits in the margin and concatenation
proves the bound. The lemma uses only Lemma~\ref{nbase}
and earlier papers.

\begin{proof}[Proof of Theorem~\ref{nmain} from the two propositions]
Use Proposition~\ref{nloc} with $\epsilon=p/8$.
In the changed array, require lower scores of $-C_2 b$
from every translated left station of the inner window
on $l_E$ to $(x_s,s)$ and from $(x_s+i,s+1)$ to every
translated left station of the inner window on $r_E$.
Here $s$ ranges over the middle third of $[l_E,r_E]$,
$x_s$ must be in the window up to a unit, and
$i=0,1$. In testing, use \emph{all} such spatial
positions, translated or not, with two additional
stations of margin, and use paths inside $E$ with a
further margin of two stations to its sides. Neither
link uses the payment on row $s$.

For fixed $z$, conditional on the exterior of $E$,
the changed array inside this last rectangle has the
ordinary product law. Indeed each row uses distinct
old sites from that row inside $E$ and possibly one
fresh site. The allocation is fixed before the row
is read, even with the exterior fixed. Thus the
preceding consequence gives failure probability at most
$\delta$ for all the tests together, on choosing
$C_2$ sufficiently large. Given the old array, call a
price bad for $E$ if conditional failure probability
over fresh draws exceeds $1/2$. We have
\[
 \E\sum_E\nu_E\ind_{B_E}
       \int_{|z-z_E|\le(C_1+2)b}
              \ind_{\{z\ {\rm bad\ for}\ E\}}\,\dd z
                   \le 4\delta(C_1+2)b C_1
\]
by conditioning and \eqref{ncharge}. This step uses
the exterior measurability of the center price. With
the whole price range of order $a$ in place of this
interval the bound would be insufficient.

Choose $\delta$ small. By the two propositions and
Lemma~\ref{nlastchoice}, with probability at least
$p/2$ we have $|z_0|\le2C_0 a$ and a set of prices
of length at least $b/2$ in $Z$ with a restricted
family and at least one of its boxes at which the price
is not bad. Indeed a price failing at all these boxes
charges weight at least $1/2$ to the last integral.
Use Markov's inequality.

At any such price the two paths bracket $x_s$ in the
window on each middle row, since they are on opposite
sides. The first path stays left throughout.
For some two stations on $l_E,r_E$ its two exterior
pieces restricted to stay left have combined score
at least $F_1-C_3 b$. To see this, bound the other
path by $F_2$ and the middle part by $C_1 b$.
Summing over the two stations costs $O(\log b)$.
The left exterior pieces transfer exactly after a
unit translation, since they use only left payments.
For a middle row $s$, connect by the two changed
links and take step $i$ with the larger new reward
at $x_s$. If $\max(\xi_{s,0},\xi_{s,1})>C_4 b$
for a sufficiently large constant, the resulting
gain is at least $b$. Here $M=F_1$ and the centering
on the one new step costs a bounded amount.

For each $s$ the two link tests at that $s$ have
conditional probability at least $1/2$ given the
old array. They do not use $\xi_s$, as all insertion
positions use the old array alone. Writing
$P_b=\PP(V>C_4 b)$, each trial therefore succeeds
with probability at least $P_b/2$, and two distinct
trials succeed together with probability at most $P_b^2$.
Use $\lceil c b^3\rceil$ middle rows with fixed small
$c>0$. Since $b^3P_b\to0$, the conditional expected
gain is at least $c' b^4 P_b$ by inclusion-exclusion.
The choice of box depends only on old data and price.
All tests on subfamilies here use finite sums and
inequalities, so the first eligible choice suffices.

For $b=b_0 2^k\le c_1 a$, $k\ge0$, the price intervals
$Z$ have disjoint interiors for each old array. Keep
only the contributions just obtained, all with
$|z|\le (2C_0+2)a$ for $c_1<1$. Integrate and sum over
$j$. Lemma~\ref{nbudget} gives
\[
        c w\sum_{k:\ b_0 2^k\le c_1 a}
              (b_0 2^k)^5\PP(V>C_4 b_0 2^k)\le C a^2 .
\]
As $w=a^2$, sending $T\to\infty$ and summing the
fifth powers on these dyadic bands proves the theorem.
\end{proof}
