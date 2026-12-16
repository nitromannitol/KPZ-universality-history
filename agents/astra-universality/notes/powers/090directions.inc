
\section{Directions}\label{adirections}

\begin{proof}[Proof of Theorem~\ref{amain}]
By Proposition~\ref{amarks} and M, (13.3), each
interior velocity has a unique supporting label $m$.
We claim that
\begin{equation}\label{apressgap}
 P(m+h)+P(m-h)-2P(m)\ge c h^{1+\sigma}
       \quad(0<h\le c),\qquad 1\le\sigma<r-4 ,
\end{equation}
for some $c,\sigma$, suffices for \eqref{aroom} at
all lengths with appropriate $\beta,\epsilon_0,c_0$.
Indeed use M, (10.12), with $h=c_2 a_t$, which
tends to zero by M, (13.1). We obtain
$t(c_2 a_t)^{1+\sigma}\le C S_t$.
Since $a_t\ge c/S_t$ by \eqref{awvol}, this gives
$t\le C S_t^{2+\sigma}$. Take
\[
         1/(r-2)<\beta<\beta+\epsilon_0
                            <1/(2+\sigma)\le1/3.
\]
At $r=6$ we get \eqref{aroom} for all labels
without a test by Proposition~\ref{astrictsix},
since $\max_{l\le t} b_l$ is unchanged on changing
the artificial term.

Propositions~\ref{acompprop} and \ref{arestore}
give the assertions wherever this applies by local
inversion of $P'$, so $f'(v)=-m$ and
$f''(v)=-1/P''(m)<0$ there. In particular there
cannot be two distinct contacts at any one label.
Otherwise testing them at $m\pm h$ gives \eqref{apressgap}
with $\sigma=1$ and thus differentiability of $P$
there. A strictly negative finite ordinary second
derivative of $f$ also gives \eqref{apressgap}
with $\sigma=1$, by testing at $v\pm c' h$ with
$c'>0$ small.

Conversely assume the field convergence at an interior
velocity. As in M, proof of Corollary~50.4, it suffices
to take the negative parts at the stations nearest
$vt$ and $vt+t^{2/3}$ at duration $t$. Both are tight
after division by $t^{1/3}$ since these grid arguments
stay in fixed compact sets. If $S_t/t^{1/3}$ were
unbounded, pass to a sequence on which it tends to
infinity and take $l\le t$ maximizing $b_l$. Thus
$b_l\sim S_t$ and $l\to\infty$. At duration $l$ use
the first station with \eqref{alow} at $s=S_t$.
It passes with probability at least $1/2$. Its
replaced loss divided by $S_t$ is uniformly integrable
and tends to zero in probability. This contradicts
the definition of $b_l$.

Hence $S_t\le C t^{1/3}$. Use \eqref{alow} at the
second station with $s=C' t^{1/3}$ for sufficiently
large $C'$ to obtain expected replaced loss at most
$C'' t^{1/3}$. By \eqref{afreemean} and duality,
\[
       t[P(m+h)-P(m)-hv]\ge
                    h(t^{2/3}-1)-C_3 t^{1/3}
                         \qquad(h>0).
\]
Take $t=\lceil(2(C_3+1)/h)^3\rceil$ for small $h$.
Convexity gives \eqref{apressgap} with $\sigma=1$.
This proves the equivalence and openness. For
necessity of the test on $D$ use C, Theorem~28 and
Proposition~27, at radius one. The two choices of
orientation give the within-site minimum and the
minimum at independent sites. These arguments for
necessity of the endpoint test do not assume it.
The strict gap is automatic for unbounded gains and
was necessary by L for bounded gains.

Finally use the covering in M, Corollary~50.4. For
each $1<\sigma<r-4$, at any failing label there
are arbitrarily small dyadic $h$ for which
\[
      h[P'(m+h)-P'(m-h)]
       \le P(m+2h)+P(m-2h)-2P(m)<h^{1+\sigma}.
\]
For the last strict inequality, a lower bound at
all sufficiently small dyadic scales would imply
\eqref{apressgap} by monotonicity. The dyadic interval
of length $h$ containing the label has image under
$P'$ of length at most $h^\sigma$. On any compact
label interval the sum of the $d$-th powers of the
image lengths over all such intervals and scales
is finite if $d\sigma>1$. Let $\sigma$ increase to
$r-4$ and exhaust the price line by compact intervals.
\end{proof}

