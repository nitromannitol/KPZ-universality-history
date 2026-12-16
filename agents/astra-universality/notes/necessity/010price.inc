
Write $r=x-vs$ for moving position. A box of scale $h$
has time radius $h^3$ and moving radius $h^2$, up to
fixed factors. The constants in the next proposition
are independent of $T$ and $j$.

\begin{proposition}\label{nloc}
\proved There is an event $\Omega$ of probability at least
$1-p/16$ on which to count. The expected number of
$(t,k)$, $s_0<t\le s_1$, with $d_{t,k}\ge-u$, multiplied
before expectation by $\ind_\Omega$, is at most
$C(1+u)^6$ for all $u\ge1$.
Given $\epsilon>0$, there are constants $C_1,c_1>0$
and $b_0$ such that for $b_0\le b\le c_1a$ we have
the following assertion.

There is a deterministic finite list of boxes $E$
of scales $b\le h\le C_1 b$. Each comes with an event
$B_E$ and price $z_E$ determined by the exterior of
$E$, and weights $\nu_E>0$, such that
\begin{equation}\label{ncharge}
                      \sum_E\nu_E\PP(B_E)\le C_1 .
\end{equation}
Except on an event of probability $\epsilon$, the
following holds for every $s_0<t\le s_1,k$ and every
subfamily at $(t,k)$ of normalized score at least
$-10b$. Boxes of total weight at least $1/2$ satisfy
all the following conditions.
\begin{enumerate}
\item $B_E$ occurs and $|z_0-z_E|\le C_1 b$.
\item There is a deterministic interval $[l_E,r_E]$
associated with the box, of length at least $c_1 b^3$
strictly before $t$. Restricting the subfamily to
stay on this interval inside an inner moving window
of the box leaves normalized score at least $-C_1 b$.
Between any two stations of this window at $l_E,r_E$
the old score restricted to stay there is at most
$C_1 b$.
\end{enumerate}
The time interval lies in $E$. The inner window is
centered on the box, has radius at most $C_1 b^2$ and
has a margin of at least $b^2$ to the spatial sides.
The test at a station of $E$ refers to its pair of
departure rewards.
\end{proposition}

\section{Following the last change of preference}\label{nlast}

Let $Z=[z_0-2b,z_0-b]$. For $z\in Z$ require a pair
through a station $(k,t)$, $s_0<t\le s_1$, with the
first path left throughout and the second right up
to row $t-1$ and left from row $t$ on. Call its
family the restricted family at $(k,t)$.

\begin{lemma}\label{nlastchoice}
\proved On the event of Proposition~\ref{nbulk},
except on an event of probability at most $p/8$,
for a set of prices in $Z$ of length at least $3b/4$
some restricted family has normalized score at least
$-10b$. The constants $b_0$ may be increased and
$c_1$ decreased.
\end{lemma}
\begin{proof}
For maxima the second optimal path is right at $s_0$,
by the disjoint windows and $2b<a$. It cannot be right
at $s_1$. Indeed any optimal second prefix ending on
the right stays right, by propagating any strict loss.
The optimal first path stays left. This would give
$D_{s_1}=0$. At its change to the left the second
optimal path can use only left stations from then on,
by propagating the strict loss against its optimal
prefixes. Substitute a winning first prefix there and
keep its suffix. This gives the required pair at cost
at most $2b$.

For sums sample the second path with its normalized
weight, without any price. Use the prefix ratio
$\rho_s(x)=\exp(A_{1,s}(x)-A_{2,s}(x)-z)$ on
second-reachable stations. Write $w_z=z-z_0$.
The probability that the station at $s_0$ is left
is at most $2e^{2b-a}$ by item 2 of
Proposition~\ref{nbulk}. At every $s\ge s_1$ the mass of second
prefixes staying right, with unrestricted suffixes,
is at most $2 e^{-a}$ in second probability units,
since first prefixes staying left supply at least
$1-e^{w_z}\ge1/2$ of the first mass with unrestricted
suffixes. Hence the second probability on right
stations with $\rho_s\le1-e^{-a/4}$ is at most
$2e^{-3a/4}$ by the positive difference estimate.
At each station the excluded right prices have length
at most $2e^{-a/4}$. This last error costs at most
$2e^{-a/4}$ after integration since the second marginal
on that row has total mass one and is independent of $z$.
Sum over at most $T+1$ rows. Thus, on integrating over
$Z$, at least $b-o(1)$ of the second mass is right at
$s_0$ and never again right from $s_1$ on.

For a step $e$ from $x$ on row $t-1$ to $k$ on row $t$
let $\pi_e$ be its probability, and $\pi_e(z)$ the
probability of using the step and staying left from
$k$ on. Use these only at prices where $x$ is right
and $k$ is left. The latter test is an interval in $z$.
Write $\rho_-=\rho_{t-1}(x)$ and $\rho_+=\rho_t(k)$.
By restricting prefixes on both sides, the restricted
family has normalized exponential mass at least
\begin{equation}\label{nlastmass}
              e^{w_z}(1-\rho_-)(\rho_+-1)\pi_e(z)^2 .
\end{equation}
Indeed the second prefix on its side supplies the
factor $1-\rho_-$, and at $k$ the first prefix on its
side supplies at least the positive difference.
One can use two independent copies of the left suffix
sum. Using unrestricted suffixes gives the same lower
bound for $e^{d_{t,k}}$ with $\pi_e$ instead.

For an interval of crossing prices intersected with $Z$
of length $l>0$, use the middle price in this last
bound. Each factor in parentheses is at least
$c\min(l,1)$. Hence
\[
        \int_{Z\cap\{x\ {\rm right},\, k\ {\rm left}\}}
               \pi_e(z)\,\dd z
                       \le C b e^{b+d_{t,k}/2}.
\]
For $d_{t,k}<-12b$, sum the expectations on $\Omega$ using dyadic
bands and Proposition~\ref{nloc}. The total is at most
$C b^7 e^{-5b}$. Among the remaining edges omit prices
within $e^{-b}$ of either end of their interval and
omit contributions with $\pi_e(z)<e^{-b}$.
This costs at most $C b^7 e^{-b}$ in expectation on $\Omega$ by the
same proposition. Allow $p/16$ for its complement. By Markov's inequality, apart from
probability $p/8$ the retained integral exceeds $3b/4$
on our event. Here $b_0$ is large. At each price
the last change from right to left is unique on each
counted path, so the retained sum of probabilities
is at most one. At a retained contribution
\eqref{nlastmass} is at least $c e^{-6b}$.
This proves the lemma.
\end{proof}
