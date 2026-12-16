
\section{A convex cost for long intervals}\label{cost}

For $t>0$ write $m_t(x)=\E K(0,0;x,t)$. Order and
stationarity imply that $m_t$ is concave. Indeed
\eqref{order} in expectation gives the midpoint
inequality, and \eqref{up}--\eqref{lo} give continuity
by dominated convergence on compact sets. They give
also
\begin{equation}\label{mrough}
 -C x^2/t-C S_t\le m_t(x)\le -c x^2/t+C S_t .
\end{equation}
In particular for $t\ge1$ on $|x|\le D t$ the
Lipschitz constant is bounded by $C_D$, by the two
outer secants to $\pm(D+1)t$. Put
\[
          F(v)=-\lim_{t\to\infty} m_t(vt)/t
              =\inf_{t>0}(-m_t(vt)/t).
\]
The equality follows by superadditivity. Use any
fixed block length and one remaining part of length
below it, whose mean is bounded below by \eqref{mrough}.
Consequently $F$ is convex and
\begin{equation}\label{Fbound}
        c v^2\le F(v)\le C v^2 .
\end{equation}
For $K^{[l]}$ the corresponding function is
$F_l(v)=l^{2/3}F(l^{-1/3}v)$. Thus \eqref{Fbound}
holds in all units with the same constants.
Each supporting slope has magnitude at most $C'|v|$
by the secants at $0,2v$, or the derivative zero
at $v=0$.

\subsection{Concentration around the mean}

\begin{lemma}\label{entropy}
For some fixed $\eta,\theta>0$ independent of $D$,
for $t,z\ge1$ and $|x|\le D t$,
\[
 \PP\{|K(0,0;x,t)-m_t(x)|>z t^{1-2\eta}\}
          \le C_D \exp\{-c_D (z t^\eta)^\theta\}.
\]
\end{lemma}

\begin{proof}
Use $k=\lfloor t\rfloor$ independent layers of
duration $t/k$. Write $K_i(a,b)$ for these kernels.
At a level $L\ge1$ clip each entry to
\[
        [-C(b-a)^2-L,\ -c(b-a)^2+L] .
\]
Choose $0<c<C$ by Proposition~\ref{roughquad}.
Use all positions in $[-B t\sqrt L,B t\sqrt L]$
on the intermediate faces, with fixed large $B=B_D$.
The maximum $V$ for the clipped layers is attained
and bounded by $C_D L t$ in magnitude by comparison
with the straight chord. The maximum is measurable
by continuity.

We have
\begin{equation}\label{clip}
 \PP\{V\ne K(0,0;x,t)\}\le C_D(tL)^{C'}e^{-c L^{3/2}} .
\end{equation}
Indeed the clips can be imposed simultaneously in
the box by \eqref{up}--\eqref{lo} with a polynomial
number of unit cell pairs. The full score is at least
$-C_D Lt$ up to the indicated error, by
\eqref{lo} in $t$ units. In the same units a path
via $|y|>B t\sqrt L$ has one piece of displacement
at least $B t^{1/3}\sqrt L$. Apply \eqref{up}
to both pieces, reserving half the cost for summation
over the possible cells of $y$. Take $B$ sufficiently
large to exclude all such cuts. This proves \eqref{clip}
by composition.

\step{The largest step}
Use any optimizer of the clipped problem. For step
increments $d_i$ and each interval $I$ of consecutive
indices let $Q(I)=\sum_{i\in I}d_i^2$. Substitution
of the straight chord is allowed on every $I$ since
the spatial interval is convex. Thus, deterministically,
\begin{equation}\label{reverse}
 Q(I)\le C_1\left(L|I|+
                \frac{(\sum_{i\in I}d_i)^2}{|I|}\right),
\end{equation}
where $C_1$ is independent of $D$. For $J\subset I$
with $|J|\le a |I|$, Cauchy--Schwarz on $J$ and
its complement bounds the second term in parentheses
by $2a Q(I)+2(Q(I)-Q(J))$. Choose
$a\in(0,1/(8C_1))$. This gives
\[
           Q(J)\le \rho Q(I)+C_2 L|I|,
                   \qquad 0<\rho<1.
\]
Decrease $a$ if needed so $a<\rho$. Starting at
the full interval with $Q\le C_D L t$, follow
any chosen step through nested intervals of lengths
$\lfloor a|I|\rfloor$ down to bounded length.
While $|I|\ge2/a$ the ratio is in $[a/2,a]$.
Summing the geometric estimates gives, for some
$\delta\in(0,1)$ independent of $D$,
\begin{equation}\label{largest}
          \max_i d_i^2\le C_D L t^{1-\delta}.
\end{equation}
For example use
$\delta=\min(1/2,\log(1/\rho)/\log(2/a))$.

\step{Entropy}
Use the replacement calculation in M, Section 2.
We include the details because the influence bound
now depends on the optimizer. For an independent
replacement of layer $i$ let $V_i'$ be the new optimum.
By the original path the decrease is bounded by
$C(L+d_i^2)$. Thus for every input and every list
of replacements
\[
     \max_i (V-V_i')^+\le C_D L t^{1-\delta},
 \qquad
     \sum_i ((V-V_i')^+)^2\le C_D L^2 t^{2-\delta}
\]
by \eqref{reverse} and \eqref{largest}. These bounds
use any one optimizer for the whole list.

For $Z=e^{\alpha V}$ use
$\operatorname{Ent}(Z)=\E[Z\log Z]-\E Z\log\E Z$.
It is bounded by the sum of expected conditional
entropies integrating one layer at a time. For
completeness, split off one coordinate by the
conditional entropy identity and proceed by induction
on the entropy of the conditional mean. Averaging
one coordinate cannot increase the expected entropy
in another, by joint convexity of
$(u,v)\mapsto u\log(u/v)-u+v$, applied to $Z$ and
its mean in that other coordinate. Joint convexity
follows from convexity of $r\log r$ by weighting by
$v$. This proves the asserted inequality. Jensen on
the logarithm of the conditional mean and symmetry
bound the $i$th term by
\[
       \E[(Z-e^{\alpha V_i'})\alpha(V-V_i')
                            \ind_{\{V>V_i'\}}].
\]
For $|\alpha|\le c_D/(Lt^{1-\delta})$ use the mean
value theorem, then the sum of squares. This gives
$\operatorname{Ent}(Z)\le C_D\alpha^2 L^2 t^{2-\delta}\E Z$.
Divide by $\alpha^2\E Z$ and integrate the derivative
of $\alpha^{-1}\log\E Z$ from zero, using either sign.
Exponential Markov then gives
\[
 \PP\{|V-\E V|>s\}
 \le 2\exp\left\{-c_D\min\left(
   \frac{s^2}{L^2 t^{2-\delta}},\,\frac{s}{L t^{1-\delta}}\right)\right\}.
\]

Take $L=z^{1/4}t^{\delta/8}$ and $\eta=\delta/32$.
Use \eqref{clip}, Cauchy--Schwarz, the deterministic
bound on $V$ and the $O_D(t)$ second norm of the
full score by Proposition~\ref{roughquad}. The mean
error is below $z t^{1-2\eta}/2$ for $zt$ large.
Apply the last inequality at this same half threshold.
The two exponents are bounded below by positive
multiples of $z^{3/4}t^{\delta/2}$, and
$L^{3/2}=z^{3/8}t^{3\delta/16}$. These prove the
claim, enlarging constants for bounded $zt$.
\end{proof}

