
\subsection*{How local can the observation be?}

The square example in Theorem~\ref{thm:wall} concerns a bounded
number of underlying cells. It permits returns to the same
levels and does not give independent forward products. A factor
on the whole line may itself need infinitely many independent
inputs. The distinction is essential even for a forward product.

\begin{theorem}\label{thm:kernelwalls}
\proved There are two laws of stationary independent inverse
Monge kernels satisfying \textup{(I,N)} at every $v>0$, with
the following properties.
\begin{enumerate}
\item On every fixed bounded spatial interval, the two laws
of the restricted kernel have likelihood ratio bounded above
and away from zero by constants depending only on the length.
The same holds for every fixed finite number of factors.
\item One has \textup{($\mathrm T_0$)} and locally uniform convergence to
the directed landscape. The other fails even the weak test
and is not tight with continuous limits in these units.
\end{enumerate}
Thus no vanishing expectation test of a nonnegative function
of the same fixed spatial patch can characterize convergence,
even if the function can vary with the threshold. Given the
patch size in advance, the two restricted laws can even be made
identical. The conclusion here concerns all real positions in
the field, as on page one.
\end{theorem}

\begin{proof}
\step{An independent product with a known limit}
Use independent standard two-sided Brownian motions $W_j$.
Take a maximum and put
\begin{equation*}
  K^0_j(x,y)=W_j(y)-W_j(x)\quad(x\le y),\qquad
  K^0_j(x,y)=-\infty\quad(x>y)\,.
\end{equation*}
The two finite crossed scores have the same total as the
uncrossed scores. Spatially disjoint intervals use independent
increments. The product is Brownian last passage. For $v>0$
it has the limit of page one by \citet[Theorem 1.5]{DOV}, with
\begin{equation*}
      b=2\sqrt v,\qquad c=1/\sqrt v,\qquad
      A=2v,\qquad H=\sqrt v\,.
\end{equation*}
Indeed divide the horizontal positions by $vn$ and the
scores by $\sqrt{vn}$ by Brownian scaling. Identify factor
$j$ with line $1-j$ in that theorem. At physical integer times
$s<t$ the first line is $-s$ and the last is $1-t$.
Use scaled times $s/n$ and $(t-1)/n$ and increase the scaled
terminal spatial argument by $1/(2n^{2/3})$. These changes
give the same horizontal positions. The affine correction
differs by $O_v(1)$ in raw scores, and the compact coupling
in that theorem absorbs the argument changes.

\step{Point losses in a layer}
For each $k\ge1$ independently take a rate-one stationary
Poisson process on the line, keeping a point if it is alone
within distance one. Call the retained points parents. Give
each parent $p$ possible children
\[
               p,\ p+k,\ \ldots,\ p+(k-1)k\,,
       \qquad H_k=2^k,\quad q_k=H_k^{-5}/k\,.
\]
An active child carries loss $H_k$. Independently across
parents use the following two laws for the vector of indicators.
Under $P$ use $k$ independent Bernoulli variables of parameter
$q_k$. Under $Q$ do the same with probability $1/k$ and
otherwise use one such variable repeated $k$ times.
The marginal probabilities agree. Write $D(x)$ for the
largest loss at $x$, using zero when no child is active there.
The active set is locally finite almost surely. For an interval
of length $R$ the expected count at level $k$ is at most
$(R+2)kq_k$, by the separation of parents applied separately
to each displacement.

Take independent copies $D_j$ independent also of the Brownian
motions and put
\[
                 K_j(x,y)=K_j^0(x,y)-D_j(x)\,.
\]
Order is unchanged. All restrictions and suprema here can be
observed from continuous Brownian functions and locally finite
marked sets. In particular a uniform comparison is made over
all positions, including the marked ones. We use the supremum
distance to a continuous limit in a coupling. Equivalently
one can require tightness of the oscillation and convergence
on deterministic dense sets. There is no continuity assumption
on individual factors.

\step{The law on intervals}
For two or more intervals of length at most $C R$ with gaps at
least $R$, retain the parents only at levels $k^2+2<R$.
The resulting restrictions are independent since the required
input regions are disjoint. For each interval the probability
of any missed child is at most
\[
           (C R+2)\sum_{k^2+2\ge R}kq_k=O_a(R^{-a})
\]
for every $a$. Completing the higher levels independently for
each interval gives (I). On a single interval of length $R$
condition on all parent locations. For $k>R$ at most one
child per parent can be observed and the conditional laws
coincide. For $k\le R$ there are boundedly many relevant parents
by separation and the bound $k^2$ on displacements. Every
vector pattern has strictly positive probability under both
laws. Products of the finitely many likelihood ratio bounds
give the result after integrating out the parents and the
independent Brownian input. Omitting levels $k\le R$ in both
models gives exact agreement on the prescribed patch.

\step{The full product}
Simultaneously for all $x<y$ and integer $s<t$,
\begin{equation}\label{rowdips}
              G_{s,t}(x,y)=G^0_{s,t}(x,y)-D_{s+1}(x)\,.
\end{equation}
Indeed in the closed simplex of nondecreasing intermediate
positions we can approximate any list by strictly increasing
ones avoiding every marked intermediate position. This follows
from density of the open simplex and local finiteness. The
Brownian increments vary continuously and discarded losses are
nonnegative. Every fixed scaled compact at positive speed
eventually has $x<y$ in physical positions throughout.
Fixed deterministic positions have zero loss almost surely,
so the typical rate and interiority are unchanged. For
$m$ with $\lfloor mv\rfloor\ge2$ both upper bounds in $b_m$
are infinite. With positive probability there is no loss on
the initial unit interval. Indeed the sum of probabilities
over levels is finite and each level permits emptiness with
positive probability. Independently, on the first Brownian
line the increment from one to two can be arbitrarily high
while the oscillations on the other two bounded pieces of the
required interval are bounded by a fixed constant. Use that
line for the whole displacement and the remaining lines for
zero displacements. This proves (N).

\step{Different tail decisions}
Under $Q$ the probability of any active child of one parent
is at most $2q_k$. Put $h=n^{1/3}$. In any scaled compact
the starting points lie in $O(h^3)$ layers and an interval
of length $O(h^2)$ per layer. Under $Q$ the probability of
a loss above $\epsilon h$ anywhere there is at most
\[
        C h^3\sum_{H_k>\epsilon h}(h^2+k^2+2)q_k=o(1)
\]
for each $\epsilon>0$. Thus \eqref{rowdips} gives convergence.
The weak test follows from Theorem~\ref{thm:kend}. The positive
moment follows since losses can only decrease the bulk score
and $\mathcal B([-L_i,L_i])$ for the base is at most the
Brownian range on this interval. Brownian scaling and the
finite moments of every order of that range give
\eqref{kpositive}.

Under $P$, on one such interval of length $h^2$ at $h=2^i$,
use parents of level $i$ in the middle half. With probability
bounded below there are at least $c h^2$ of them. For example
use disjoint intervals of length four and the event of exactly
one Poisson point there with location in the middle unit
interval. The events are independent with a fixed strictly
positive probability. For large $i$ all children of the
selected parents are in the original interval. Conditional
on those parents there is probability at least
$1-(1-q_i)^{\lfloor ch^2\rfloor i}\ge c'h^{-3}$
of a loss of size $h$. Use $c''h^3$ independent layers in
a moving rectangle with a common later terminal. With probability
bounded away from zero somewhere in it a score has a downward
jump of at least $h$, by comparison with nearby unmarked starts
and continuity of the base field. This destroys every tight
modulus with fixed positive units and affine centering.

For the weak test directly, repeat the one-layer estimate
in an interval of length $\sqrt h/8$ near zero. It gives
probability at least $c h^{-9/2}$ of a loss $h$ there.
At that location the base row applied to a parabola is less
than $h/4$ with probability tending to one, independently
of the choice made from the losses. Its law is that of
$\sup_{t\ge0}(W(t)-t^2)$, finite by Brownian growth at infinity.
Thus $E(K)>h/2$ with probability at least $c' h^{-9/2}$.
This finishes the proof.
\end{proof}
