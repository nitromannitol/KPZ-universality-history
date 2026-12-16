
\section{A test within one model}\label{sec:stein}

For the model proofs a second comparison is useful. The
object that must become Gaussian is the spatial profile from
a distant source. We can test it by resampling the model's
own blocks. In particular the reference model is unnecessary.
Here is the underlying scalar estimate.

\subsection{Interactions}

Take a square-integrable statistic $F=F(X_1,\ldots,X_k)$ of
independent random elements. Use independent copies $X'_i$.
For $A\subseteq[k]$ write $F^A$ for the score with the inputs
in $A$ replaced by the copies. Use the same copies in all
evaluations. Let $A_i$ be the predecessors of $i$ in a uniform
random permutation independent of these data. Put
\begin{align*}
 a_i&=F-F^{\{i\}},&
 b_i&=F^{A_i}-F^{A_i\cup\{i\}},&
 d_i&=\E[a_i\mid X_i,X_i'],\\
 J&=\|\max_i |a_i|\|_2,&
 V_1&=\tfrac12\sum_i\E d_i^2,&
 W_i&=\tfrac12(a_i b_i-d_i^2).
\end{align*}
Write $U_{x,y}$ for uniform probability on the segment
between $x$ and $y$, with $U_{x,x}=\delta_x$. For a signed
measure use $\|\cdot\|_{\rm BL}$, the dual norm for functions
bounded by one of Lipschitz constant at most one. The test at
variance $v\ge0$ is the number
\begin{equation}\label{exstein}
 \boxed{\displaystyle
 \mathcal S_v(F)=J+
 \left\|\sum_i\E[W_i U_{F,F^{\{i\}}}]
            -(v-V_1)\Law(F)\right\|_{\rm BL}.}
\end{equation}
It is unchanged by adding a constant. Its second term is at
least $|\Var F-v|$, by testing the constant one and using
\eqref{excha} below. It vanishes identically on sums of
separate inputs of matched variance.

Here $d_i$ is the change in the additive projection
$\sum_i(\E[F\mid X_i]-\E F)$. For clarity, with
$\partial_i F^A=F^A-F^{A\cup\{i\}}$ for $i\notin A$,
\[
 b_i-a_i=-\sum_{j\in A_i}\partial_j\partial_i F^{A_j},
 \qquad
 2W_i=a_i(b_i-a_i)+(a_i+d_i)(a_i-d_i).
\]
Also $a_i-d_i$ is the conditional mean, given $X,X_i'$,
of $a_i-\partial_i F^{[k]\setminus\{i\}}$. The latter
is the sum of mixed differences on replacing all the other
inputs, one at a time. Thus the first term in \eqref{exstein}
uses one exchange, and the weights in the second use the
signed mixed differences. Taking absolute values on individual
entries can discard cancellations. This is a test after
projection onto the score, with averaging along a jump.
It can be small even when the path that gives the score
changes substantially.

For a real variable $W$ let $d_1(W,N_v)$ be the supremum
of the absolute differences of expectations over $1$-Lipschitz
functions, with $N_v$ centered normal of variance $v$.

\begin{theorem}\label{exbound}
\proved Put $R=\mathcal S_v(F)$. For $0\le v\le D$ and $R\le1$,
\begin{equation}\label{exrate}
 d_1(F-\E F,N_v)\le C_D R^{1/3}.
\end{equation}
For $v$ bounded below by a positive constant the exponent
can be replaced by one, with a constant depending also on
that bound. Conversely, for any coupling of
$F-\E F$ with $N_v$ and $\Var F\le D+1$,
\begin{equation}\label{exreverse}
       R\le C_D\left(J+\|F-\E F-N_v\|_2\right).
\end{equation}
On independent sums of variance one the test $\mathcal S_1$
is exactly the maximal exchange of \citet[Section 1.1]{Wang},
so its convergence to zero is equivalent to Lindeberg's
condition.
\end{theorem}

\begin{proof}
Center $F$. The covariance identity of
\citet[Lemma 2.3]{Cha} uses exactly the probabilities of the
sets $A_i$. For $\psi$ bounded Lipschitz and
$h(x)=\int_0^x\psi(t)\dd t$, it gives
\begin{equation}\label{excha}
 \E[F h(F)]=\tfrac12\sum_i\E[b_i(h(F)-h(F^{\{i\}}))]
       =\tfrac12\sum_i\E[a_i b_i U_{F,F^{\{i\}}}(\psi)].
\end{equation}
This measure divided by $\Var F$, if positive, is the
zero-bias law of \citet[Definition 1.1 and Lemma 2.1]{GR}.
In particular the full measure is determined by the law of
the score. Separating the additive contribution is what
makes the mixed part disappear for sums.

\step{The additive contribution}
Let $V=\Var F$, so $V_1\le V$ by orthogonality of the
one-coordinate projections. We claim for $V\le D+1$
\begin{equation}\label{exadd}
 \left\|\tfrac12\sum_i\E[d_i^2 U_{F,F^{\{i\}}}]
          -V_1\Law(F)\right\|_{\rm BL}\le C_D J.
\end{equation}
First $\|\max_i |d_i|\|_2\le\sqrt{2}J$.
Indeed test the maximum against any nonnegative variable
of second norm one, dividing it into $Z_i$ according to
the first maximizing index. Then
\[
 \E\sum_i Z_i |d_i|
 \le J\left\|\sum_i\E[Z_i\mid X_i,X_i']\right\|_2
 \le\sqrt{2}J.
\]
The conditional expectations are independent, their total
variance is at most $\sum_i\E Z_i^2=1$ and their mean sum
is at most one. Take as test the maximum divided by its
second norm when nonzero.

Suppose $0<J\le1$, the zero case being immediate and
$J>1$ covered by the total masses. For $u=3J$ the
probability of $\max_i |d_i|>u$ is at most $2/9$. By
independence, keeping the disjoint events on which just
one $|d_i|$ exceeds $u$ gives
\[
       \sum_i\E[d_i^2\ind_{\{|d_i|>u\}}]\le 4J^2.
\]
The sum of the remaining squares has variance at most
$2u^2 V_1$. Hence $\|\tfrac12\sum_i d_i^2-V_1\|_1\le C_D J$.
For a unit test replace each segment average first by its
value at $F$. This costs at most the expectation of
$(2\wedge\max_i|a_i|)\tfrac12\sum_i d_i^2$.
Replacing the last factor by $V_1$ here and in the main
term proves \eqref{exadd}.

\step{The normal comparison}
Since $|V-v|\le R$, the bounds just proved apply for
$R\le1$. By \eqref{excha}--\eqref{exadd},
\[
 \sup_{h:\,\|h'\|_\infty,\,\Lip(h')\le1}
       |\E[Fh(F)-v h'(F)]|\le C_D R.
\]
For $v>0$ the solution of the normal Stein equation for a
$1$-Lipschitz test has first derivative bounded by
$v^{-1/2}$ and second derivative bounded by $2/v$, by
\citet[Lemma 4.2]{Cha} and dilation. This gives the
linear bound away from zero, and \eqref{exrate} when
$v\ge R^{2/3}$. For smaller $v$ use
$\sqrt V+\sqrt v$. If $R=v=0$ the variable is constant.
Conversely take any coupling and $h(0)=0$ in this supremum.
The normal satisfies the identity by integration by parts.
Since $|h(x)|\le|x|$, the difference for $F$ and $N_v$ is
bounded by $(\sqrt V+\sqrt v+v)\|F-N_v\|_2$. Apply
\eqref{exadd} once more to get \eqref{exreverse}.
For sums $a_i=b_i=d_i$ and the last assertion follows
from the independent-sums inequalities in the stated reference.
\end{proof}
