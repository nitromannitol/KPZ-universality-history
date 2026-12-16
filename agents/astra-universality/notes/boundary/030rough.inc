
\section{Upper and lower costs}\label{rough}

\begin{proposition}\label{roughquad}
There are $c,C>0$ for which the following estimates
hold at $u\ge1$, uniformly over all $i,j\in\Z$. Take
$x\in[i,i+1],y\in[j,j+1]$, $0\le s<t\le1$. Then
\begin{align}
 \PP\big\{\sup\big(K(p,p')+c(y-x)^2\big)>u\big\}
                      &\le C e^{-c u^{3/2}},\label{up}\\
 \PP\big\{\inf_{t-s\ge1/4}\big(K(p,p')+C(y-x)^2\big)<-u\big\}
                      &\le C e^{-c u^{3/2}}.\label{lo}
\end{align}
For every $\delta\in(0,1)$ the same holds with $\delta$
in place of $1/4$ and constants depending on $\delta$.
\end{proposition}

\begin{proof}
\step{Unit size}
For any fixed velocity bound $D$ we may use the proofs
of T, Lemmas 3.1 and 3.2, in the frames of velocities
$|w|\le D$ over one unit of time. Here make just the
coordinate change $x\mapsto x+ws$ at time $s$, with
no change in score. The upper bound in probability on
bounded boxes and the exclusion of quick moves there
hold uniformly by Lemma~\ref{jump}. Compactness gives
the lower bound in probability on the full score to a
specified bounded endpoint. At each smaller duration
$h\le1$ in its own units the moving velocity is
$h^{1/3}w$, still bounded. Time independence, path
existence and continuity hold after the shear. For
the spatial approximation use \eqref{strip} in the
original coordinates and take the step short enough
that the moving center shifts less than one tenth
of the width, exactly as in T. These are all the
inputs of those two lemmas, so
\begin{equation}\label{firsttail}
      \sup_{|w|\le D}\PP\{|K(0,0;w,1)|>u\}\le C_D e^{-c_D u}.
\end{equation}
In particular no estimate on unbounded velocities
was used for the lower bound.

We also need, for arbitrary $i,j$,
\begin{equation}\label{line}
 \PP\{\sup K(p,p')>u-b|i-j|\}\le C e^{-c u}\qquad (u\ge0)
\end{equation}
for some $b>0$. Here are details of the modification
of the upper count in T. Start a maximizing path
anywhere in the first cell. Stop on first reaching
either boundary, then each time the path moves one
unit from its last stop. Before that first boundary
and after the last full step there are at most two
partial pieces. Each full piece lies within one of
its starting integer. The number $m$ of full pieces
satisfies $m\ge |i-j|-2$.

Take $B,\gamma$ as in T, Lemma 3.1, so either a
piece above $B$ in one such box or a move of one
unit in duration below $\gamma$ scoring above $-3B$
has probability at most $2^{-20}$ per specified test.
Record $\lfloor v/(2B)\rfloor$ high occurrences
on a piece of positive score $v$ by continuity of
the accumulated score. On a full short move of
score above $-3B$ and no such records, count one
quick move. With $k$ records the score divided by
$B$ is at most $-3m+4+5/\gamma+7k$ by the same
summation as there. The number of lists for specified
$m,k$ is at most $C\,2^{2m+2k}$, allowing the first
boundary choice and two partial pieces. The product
bound $2^{-20 k}$ for each list follows by the
dyadic witnesses of T, Lemma 3.1, using
\citet[Theorem 6, (21)]{AGH}. With $b=B/2$, summing
over $7k\ge u/B+(5/2)m-C_\gamma$ proves \eqref{line}.

\step{Many time intervals}
For $V=K(0,0;x,1)$ take $m$ equal intervals and
spatial cells of width $m^{-2/3}$. For the maximum
over cell pairs $i,j$ on one interval the exponential
moment of the score in its own units at a small fixed
positive parameter $\theta$ is at most $C e^{-c|i-j|}$
by \eqref{line}. Multiply over intervals by independence
and sum the intermediate cells by composition,
retaining half the penalty for the total displacement.
This gives
\[
 \PP\{V>u-\epsilon x^2\}
 \le C\exp\{C m-c m^{2/3}|x|
                      -\theta m^{1/3}(u-\epsilon x^2)\}.
\]
Write $R=|x|+\sqrt u$ and take $m=\lceil a^3 R^3\rceil$
with fixed $a>0$ small. For $aR\ge1$ the two negative
terms dominate $c' a^2 R^3$, using $|x|\ge R/2$ or
$\sqrt u\ge R/2$. Choose $a$ first and then $\epsilon$
small, giving an upper bound $C e^{-c' R^3}$ with a
new constant, also for bounded $R$.

For the lower tail take $m=\lceil |x|^3+a^3 u^{3/2}\rceil$.
Use the $m$ equally spaced chords. Each scaled displacement
has magnitude at most one. By \eqref{firsttail} we have
\[
 \PP\{V<-u-C_1 x^2\}
 \le\exp\{C m-\theta m^{1/3}(u+C_1 x^2)\}.
\]
Taking $a$ small and $C_1$ large gives the desired
exponent, since $m^{2/3}\le 1+x^2+a^2u$.

\step{Passing to cells}
In bounded boxes and at durations bounded below the
simultaneous lower estimate follows by the dyadic
connections in T, proof of Proposition 3.3. Each link
at spacing $h$ moves at most $h$ in duration $h$ or
$2h$, so both the additional deterministic losses
$C h$ and the allowances $C u h^{1/3}(1+|\log h|)^2$
are summable. To obtain \eqref{lo} between distant
cells use these same links at each end separately.
Leave a middle chord of duration at least $\delta/2$
on a fixed mesh, moving at most $|y-x|+C$.
There are boundedly many choices relative to the two
cells for the middle chord. For \eqref{up} extend
to times $-1,2$ at the cell centers. The two subtractions
have the simultaneous lower estimate in bounded
translated boxes. Apply the one-point upper bound at
duration three and decrease $c$.
\end{proof}

