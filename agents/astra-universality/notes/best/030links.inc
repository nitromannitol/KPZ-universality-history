
\section{Estimates on the boxes used to count meetings}\label{blinks}

Use the scales of M, (52.1)--(52.4). For clarity,
write
\[
 w_i=w(T)R^{-2i}=w(t_i),\qquad h_i=S_{t_i},\qquad
                        a_i=w_i/t_i,\qquad 0\le i\le N .
\]
Here $h_N\ge h_*$, a sufficiently large constant.
For some $\eta_0>0$, by \eqref{bratios}, we have
\[
  2+\eta_0\le u_i:=\log_R(t_i/t_{i+1})\le3.35,\quad
             h_i/h_{i+1}=R^{4-u_i},\quad a_{i+1}/a_i=R^{u_i-2}.
\]
Fix $\eta,\eta_0\in(0,1/4)$ by decreasing them if
necessary. Take
\[
 0<\delta<\min(10^{-7},\eta/100,\gamma/100),\quad
 \chi=\eta\delta/8,\quad 0<\kappa<\chi/10 ,
\]
using $\gamma$ of M, (51.8) and $\kappa$ in \eqref{bfloor}.
We give two changes to N, Sections~3--4. The time
length now varies relative to the height cubed.
Also we allow explicit errors for the total of the
large values on a chord. The latter change is important
when the same large value is seen at many scales.

\subsection{One interval}

Write $t=t_i$, $h=h_i$ and $l=t_{i+k}\ge t h^{-\chi}$
for $k\ge0$. Allow $l$ to be multiplied by any fixed
factor in $[c_R,C]$, with $C$ independent of $R$.
Use
\begin{align}
      L\ge M,\qquad L a(t)\le c_0,\quad
        B_k=\frac{h L^{2-\delta}}{(1+k)^{10}},\qquad
        e_k=\frac{\epsilon h L^2}{(1+k)^2},\qquad
        Q_k=L^{\delta/16}(1+k)^3 .                     \label{bpar}
\end{align}
As in M and N, $R$ is sufficiently large, $M$
sufficiently large after $R$, and $h_*$ sufficiently
large last. Use arbitrary $\epsilon>0$ and $A<\infty$,
chosen before $M$.

\begin{lemma}\label{bslab}
\proved Test chords in an interval of length at most
$D_0' l$ and moving radius $D_0' Lw(t)$, $D_0'$ fixed.
Allow a fixed spatial enlargement. On any payment
row $s$ let $Y_s$ be the largest of \eqref{bthree}
above $c_R B_k$ in the enlargement, zero if there
is none. The factor $c_R>0$ is arbitrary and fixed.
Except on an event in these data of probability at
most $C_A(L R^k)^{-A}$, the following hold for
all such chords. Put $E=e_k+C\sum_s Y_s$, summing
over their payment rows.
\begin{enumerate}
\item If $x$ is moving displacement, $d$ duration,
the centered score restricted to the box is at most
$-p x+d q(p)+E$ for $|p|\le D_1 L a(t)$.
\item For $l/D_0'\le d\le D_0'l$ at speed $y$ with
$|y-v|\le D_1 L a(t)+10/d$, the centered score within
the enlargement is at least $-d\psi(y)-E$.
\end{enumerate}
The bound on the exception probability holds with
any $Q_k$ individual pairs fixed. The spatial enlargement
and small $c_0$ may be chosen depending on the law,
$D_0',D_1,C$, before $R$.
\end{lemma}

\begin{proof}
We adapt the grid proof of N, Lemma~3.1. Use
$V(s,J)=S_s J^{2-\gamma}$ and write $J_s=1+L a(t)/a(s)$.
By \eqref{bratios}, $J_s\le C(1+L)$ for $s\le C t$.
Also $L\le C t^{(1-.333)/2}$ and
\[
 B_k\le C t\,a(t)^\delta\le C t^{1-\eta\delta/2}
                       =o(l),\qquad C_R B_k\le B_T
\]
for all fixed $C_R$ at large $h_*$. For the upper
bound take both clippings at $c_R B_k$. The negative
floor only improves on the given payments and the
positive error is at most $\sum_s Y_s$. We have
\[
     B_k/V(l,J_l)\ge c_R (L R^k)^{\delta},\qquad
            e_k/B_k=\epsilon L^\delta(1+k)^8 .
\]
The first inequality uses $h/S_l\ge c_R R^{.65 k}$.
The exponential upper estimate in N, Section~3.1,
last paragraph, applies in any tested tilt at height
$C_R B_k$, since $B_k\ge c l^{1/3}$ by the first
inequality and \eqref{bratios}. Use the changed
height and width of M, (51.8) for that argument.
The enlarged width and drift of the frame therefore
allow a polynomial number of starting intervals
in $L R^k$, as in M, Lemma~52.1. With tilt mesh
$c e_k/(Lw(t))$ this is still polynomial. A change
of all the prescribed pairs costs $O_R(Q_k B_k)$
after clipping, which is $o_M(e_k)$. This proves
the first assertion.

\step{The lower tests}
Use the two chains and the middle link from N,
Lemma~3.1, starting at $s_0\asymp h^{1/2}$ up to
a sufficiently small fixed multiple of $l$.
Indeed $s_0=o(l)$. At scale $s$ use spatial
spacing $\lfloor w(s)\rfloor$ and time spacing $s$,
rounded to integers. Replace the parameters of N by the following,
setting $s=l$ on the middle link.
\[
 N_s=L(t/s)^{1/3},\qquad
 E_s=c' e_k(s/l)^{.01},\qquad
 B=\min(s^{.44},E_s/N_s^{\delta/2}),\qquad
 U=B/N_s^{\delta/2}.
\]
Use $c'$ small enough for the total of $E_s$ to
be at most $e_k/10$, allowing for the bounded
multiplicity. All nominal speeds differ from $v$
by at most $C J_s a(s)$. The number of possible
grid links at this scale is bounded by a polynomial
in $N_s$, since $w(t)/w(s)\le C(t/s)$ for $s\le t$.
We have
\begin{align*}
 E_s/V(s,J_s)&\ge c_R N_s^{4\delta},\qquad
     Q_k\le C_R N_s^{\delta/8},\quad N_s\le C s^4 ,\\
 U&\ge s^{1/3},\qquad Q_k B=o_M(E_s).
\end{align*}
Indeed the first ratio is at least
$c_R L^\gamma(t/s)^{.19}(1+k)^{-2}$ and
$t/s\ge c R^{2k}$, up to fixed factors. For the
cap $s^{.44}$ use $s\ge c h^{1/2}$ and $t\le C h^3$,
$L\le C h$ to see that $U\ge s^{.43}$. Without
the cap use $U\ge c_R N_s^{3\delta} V(s,J_s)$.

Here are the details of the applications to a grid link.
At its supporting tilt use the original fixed-pair
trial at cost $C V(s,J_s)$ from Lemma~\ref{bbasic}
and Q, (3.2). The deterministic changes of the two
ends by $O(B)$ in N change the shape cost by $O(B)$
and the speed by $O(s^{-.56})=o(a(s))$. A tube
of radius $C J_s w(s)$ suffices by the excursion
test in M, Lemma~51.5, with no site forbidden. The
probability of clipping above $U$ in it is small.
In the active-cap case use $s^2\PP(V>U)=o(1)$,
and otherwise
\[
             C s J_s w(s)\PP(V>U)\le
                         C_R J_s S_s^5/U^5=o_M(1).
\]
Use M, Lemma~4.4 on the clipped link at height
$C(V(s,J_s)+B)$ as in N. Its prefix and suffix
bounds for the successful trial come from the
original upper estimate. The loss jump in failure
is at most $B+C$. Thus the clipped lower estimate
at error $E_s/10$ holds except with probability
$C e^{-c N_s^{\delta/2}}$. For confinement use
prefixes at $\pm L a(t)$ and suffixes at zero,
with the clipped upper bound at this same height,
increasing the constant. As $J_s^2 S_s\le C L^2 h$ including rounding,
the linear penalty at displacement $D' Lw(t)$
dominates all costs for $D'$ large.
Here the tested height is $o(s)$ uniformly at large
$s$ and $M$, by the subquadratic exponent in
$V(s,J_s)$ and $J_s a(s)\le c$ for fixed $c$.
The change in clipped scores from all prescriptions
is absorbed in the error as above. Thus exactly
the confinement and lower bounds of N are
available on the clipped link.


Return to the unmodified rewards in the middle of
each such link by the proof of N, Lemma~3.1, from
the test of payments using the floor through the
join at good stations. For clarity its power
requirements are $s^{1/3}\le U\le B\le s^{.44}$,
$Q_k\le C_R N_s^{\delta/8}$ with $N_s\le C s^4$,
and $s\ge c h^{1/2}$. At scales $d\ge c B$ they
give $Q_k\le C_R d^{.000025}$,
$(C_A+Q_k)U/B=o_M(1)$, and $Q_k=o(h^{.01})$.
Consequently the upper estimate of Q, Lemma~1.2
after splitting at large and prescribed payments
has the same error
$C d^{1-.00005}+C(C_A+Q_k)U$ as in N. Its
good-station count, median lower estimate with
layer error $O(B\sqrt{s}\log s)$ and successive
interior speed tests therefore apply. In particular
the two short end pieces can use the open columns
from the chosen stations within $h^{.05}$ of the
nominal grid, joining the retained paths with score
and multiplicity cost $O(B)$. Here even $C B$
is absorbed in $E_s$ after $M$ is large. The
argument uses only the lengths of the link and
these powers, and estimates all its prescriptions
at once. It gives a lower bound for the true law,
hence also with \eqref{bfloor}.

Only the very first and last pieces of length
comparable to $h^{1/2}$ still use any hypothesis
on the size of a best loss. In N, (3.6) bound
the greedy payments above the cutoff on those
pieces instead by the sum of the $Y_s$ on their
actual time intervals. The circuit argument and
the count of the other exceptional rows there
are unchanged, since $Q_k=o(h^{.05})$ and the
weak fifth bound holds. This gives error
$C h^{1/2}+C_R(C_A+Q_k)B_k+C\sum_sY_s$ on the
two pieces, with the first two terms $o_M(e_k)$.
All deterministic shape errors from the grid
roundings sum to at most
\[
             C\big(S_l+L a(t) w(l)+h^{1/2}\big).
\]
Indeed the velocity errors at scale $s$ are
$O(a(s))$ with supporting slopes relative to
$m$ bounded by $C(a(s)+L a(t))$. Sum by
\eqref{bratios}. This total is $o_M(e_k)$
since $S_l/h\le C_R R^{-.65 k}$ and
$w(l)/w(t)\le C_R R^{-2k}$. The exponential
bounds summed over scales with their polynomial
grid counts and the errors smaller than every
power in $1/h$ give the required probability.
As in N, take failure of the asserted inequalities
on the specified data as exceptional event,
regardless of the extension used to prove the
bounds. This finishes the proof.
\end{proof}

