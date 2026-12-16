
\subsection{Comparison with the limiting cost}

\begin{proposition}\label{rate}
For $D\ge1$, $t\ge1$, $|x|\le Dt$,
\[
       -C_D t^{1-2\eta}\le m_t(x)+tF(x/t)\le0 .
\]
In a prescribed box of length and width at most $D T$
for $T\ge1$ and for $z\ge1$, the following estimates
hold simultaneously except with probability
$C_D\exp(-c_D(zT^\eta)^\theta)$, decreasing $\theta>0$
if needed. Use $j$ for the duration in $[T/2,T]$,
$w$ for displacement and $R'$ for score. Then
\begin{align}
       |R'+j F(w/j)| &\le C_D z T^{1-2\eta}
                  && (|w|\le Dj),\label{meanbox}\\
       R'&\le -p w+j F^*(p)+C_D z T^{1-2\eta}
                  && (|p|\le D).\label{linebox}
\end{align}
In \eqref{linebox} the spatial restriction on one
of the two ends may be dropped.
Here $F^*(p)=\sup_v(pv-F(v))$.
\end{proposition}

\begin{proof}
\step{Doubling with an allowance for extension}
For $t\ge4$, $|v|\le D$, put $h=t-1$.
Use the midpoint at time $h$ on an optimal path to
$(2hv,2h)$. This midpoint $y$ lies in $[-C_Dt,C_Dt]$
except with probability $C e^{-c t}$, by
\eqref{up}--\eqref{lo} as in \eqref{clip}.
Round $y$ to a nearest integer $a$. Extend the first
piece forward by duration one and the second backward
by duration one to position $a$. The subtracted
connections are bounded below by $-t^{1-2\eta}$
simultaneously off a stretched exponentially small
exception in $t$, by \eqref{lo} with a union over
the integers. For the extended chords apply
Lemma~\ref{entropy} to all these $a$. Thus, up to
the same type of error, the score to $(2hv,2h)$ is
at most
\[
       \max_a \{m_t(a)+m_t(2hv-a)\}+4t^{1-2\eta}
          \le 2m_t(tv)+C_D t^{1-2\eta},
\]
by concavity and the uniform slope bound on $m_t$.
Taking expectations costs at most a constant on the
exception by the second moment estimate.
Iterate this inequality with $t_{i+1}=2(t_i-1)$ and
$t_0=t$, so $t_i=2+2^i(t-2)$. Divide at step $i$ by
$2^{i+1}$ and sum to get
\[
                 -(t-2)F(v)\le m_t(tv)+C_D t^{1-2\eta}.
\]
This proves the mean bound, since $F\ge0$ and
bounded durations are covered by \eqref{mrough}.

\step{The box}
For $T$ large use unit grids in both variables.
Move the two endpoints outward for an upper bound
and inward for a lower bound as in T, Proposition 3.3,
by between one and two time units and at most one
space unit. All connections cost at most
$C z T^{1-2\eta}$ by \eqref{lo}, with a polynomial
number of boxes. At bounded velocities the change of
$jF(w/j)$ costs at most $C_D$ by the slope bounds.
Use the mean bound and Lemma~\ref{entropy} on the
polynomial list of grid chords, absorbing polynomials
into the indicated error. At bounded $T$ use
\eqref{up}--\eqref{lo} directly. This proves
\eqref{meanbox}. For \eqref{linebox} apply
\eqref{meanbox} on an enlarged box for all
$|w|\le C_D T$, then use $F(v)\ge pv-F^*(p)$.
For larger $|w|$ use \eqref{up} in units of a fixed
large multiple of $T$, reserving part of the
quadratic cost for summation over the remote cells.
The remaining negative term absorbs $D|w|$
since $C_D$ can be arbitrarily large and $F^*\ge0$.
\end{proof}

\subsection{A fixed relative tolerance}

The next improvement is needed to obtain polynomial
probabilities when forcing a crossing. All estimates
remain uniform over the family of laws.

\begin{proposition}\label{relative}
In \eqref{meanbox} and \eqref{linebox} one may use
the error $\epsilon T$ for any fixed $\epsilon>0$
with failure probability at most
$C_{D,\epsilon}\exp(-c_{D,\epsilon}T)$.
\end{proposition}

\begin{proof}
It suffices to get the point estimate at duration
$t$ and displacement $vt$, $|v|\le D$, with error
$\epsilon t$. The extension proof of
Proposition~\ref{rate} then applies with reduced
tolerance. The short links have exponent $3/2$
and the far velocity upper has failure probability
at most $C e^{-c T}$ after summation.

Take $0<\epsilon<1$. Divide a sufficiently long
interval into $m$ equal parts of length
$l\in[L,2L]$, with $L$ large fixed. For the lower
bound concatenate $m$ chords with common velocity
$v$. By Proposition~\ref{rate} their means are at
least $-l(F(v)+\epsilon/4)$. The scores divided
by $l$ have uniformly bounded exponential moments
of their absolute values at a fixed parameter, by
Proposition~\ref{roughquad}. Thus the sum falls
below $-t(F(v)+\epsilon)$ with probability at most
$C_\epsilon e^{-c_\epsilon m}$. Indeed for a centered
variable with such a bound use
$e^x\le1+x+x^2 e^{|x|}$ at a small fixed parameter.

For an upper bound take cells now of width
$\alpha l$ with fixed $\alpha\in(0,1)$.
For the transition supremum $U_b$ over one part
from cell zero to cell $b$, set
\[
  D_b(p)=\frac{U_b}l+p\alpha b-F^*(p),\qquad
                       |p|\le C_D
\]
where $C_D$ includes the supporting slopes at all
$|v|\le D$. We claim that for some $\tau>0$
\begin{equation}\label{tiltmoment}
         \sum_{b\in\Z}\E e^{\tau D_b(p)}
                     \le e^{\tau\epsilon/2}
\end{equation}
uniformly in these slopes.


To prove this, \eqref{up} in $l$ units, using
$O((1+l^{1/3})^2)$ cell pairs, gives
\[
      D_b(p)\le C'_D-c'(\alpha b)^2+Y_b,
 \qquad \PP\{Y_b>u\}\le C e^{-c u^{3/2}}\quad(u\ge1)
\]
for nonnegative $Y_b$ tending to zero in probability
uniformly as $L\to\infty$. In fact the union costs
a polynomial in $l$ against $e^{-c l u^{3/2}}$
at fixed $u>0$. Hence for $\alpha|b|>B_D$ the
summands are bounded by
$2 e^{-\tau c'(\alpha b)^2/2}$ for every fixed
$\tau\ge1$ once $L$ is large depending on $\tau$.
For the remaining $b$, \eqref{linebox} gives
$D_b(p)\le\epsilon/8+C_D\alpha$ with probability
tending to one, uniformly, by the possible motion
within the cells. Choose $\alpha$ so $C_D\alpha\le
\epsilon/8$. Use uniform integrability from the
displayed bound at this fixed $\tau$ to bound
the remaining summands by $2e^{\tau\epsilon/4}$.
Take $\tau$ large compared with the logarithm of
the finite count divided by $\epsilon$, then $L$
large. This proves \eqref{tiltmoment}.

For the full chord choose a support $p$ at $v$.
Sum the products of these bounds over cell lists
starting at zero, using independence in time.
The main terms $p\alpha b$ telescope with total
error bounded by $C_D\alpha$ since the final
cell contains $vt$. By composition,
\[
       \E\exp\{\tau(K(0,0;vt,t)+tF(v))/l\}
           \le e^{\tau C_D\alpha+\tau m\epsilon/2}.
\]
Exponential Markov proves the upper estimate,
and bounded $t$ are covered by enlarging constants.
\end{proof}

