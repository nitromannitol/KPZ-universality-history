
\section{Averaging over translations}\label{sec:average}

Here is the estimate for point scores that we will use in the
affine-interval argument. It also works for logarithmic sums and
pairs of dependent entries. It uses the translation idea of
\citet{BKS}. Averaging over translations will be useful even though
we need an estimate at an \emph{individual} displacement. We will
extend a path in both directions to serve all the translated pairs.

In the rest of the proof of Theorem~\ref{faces}, set
\[
 K(x,s;y,t)=G(x,s;y,t)+m(y-x)-(t-s)P(m),\qquad K_h(j)=K(0,0;j,h).
\]
All constants can depend on the pair law. For $0\le j\le h$,
$1\le k\le h$ write
\[
     Z=Z_{h,j,k}=\frac1k\sum_{i=0}^{k-1} K(i,0;i+j,h).
\]
\begin{lemma}\label{av}
Under \eqref{exp}, uniformly in $j,k$ and $h\ge3$,
\begin{equation}\label{varav}
 \Var Z\le Ch,\qquad \|(Z-\E Z)^+\|_4\le C\sqrt h,\qquad
 \Var Z\le Ch\,\frac{\log\log(10h)}{\log h}
                      \quad(k\ge h^{1/4}).
\end{equation}
\end{lemma}

\begin{proof}
At each translation put unit mass on a maximizing path using a
translation-covariant tie rule, or use normalized exponential weights.
Let $r_z$ be the average probability of using the pair at $z$.
Then $\sum_z r_z=h$, $0\le r_z\le1$ and $\E r_z\le1/k$ since
each of the $k$ terms in this expectation tests a different station
on one row of the same path law. Put $A_z=1+\max_i|\eta_i(z)|$.
Use a prime for independent replacement of one pair. If $Z'_z$ is
the resulting average,
\begin{equation}\label{replace}
        (Z-Z'_z)^+\le r_z(A_z+A'_z).
\end{equation}
For a maximum use the original trial. For a sum apply Jensen to the
change of log partition function in the original path probabilities.

Here are details of the moment bounds. Mark a site by any event of its
own data of probability $p$, the same at every site. In the union
of the path families the expected maximum number of marks on a path
is at most $Ch\sqrt p$. Indeed, for $l$ visits both lists of step
coordinates (station and time minus station) are nondecreasing in
intervals of length $O(h)$. The chance of $l$ visits is at most
$\min(1,(Ch\sqrt p/l)^{2l})$, counting only lists of distinct sites.
Sum this bound using the geometric series beyond $2Ch\sqrt p$,
retaining the first squared factor if $2Ch\sqrt p<1$. In particular
\[
 \E\sum_z r_z A_z^q\le C_q h\qquad(q\ge1)
\]
by integrating tails and \eqref{exp}. Put
$V^+=\sum_z\E'[((Z-Z'_z)^+)^2]$ with only the new pairs averaged.
By \eqref{replace},
\[
 V^+\le C\sum_z r_z A_z^2,\qquad
 \E[(V^+)^2]\le C h\,\E\sum_z r_z A_z^4\le C h^2.
\]
The first two conclusions follow by \citet[Proposition 1 and
Theorem 2 with $q=4$]{BBLM}, using symmetry of resampling.

\step{Finite partitions}
To use the influence inequality on fair bits we project $Z$ itself
onto a finite alphabet. Quantizing the weights and recomputing the
optimal path could change the mean by much more than $\sqrt h$.
Write $L=\log h$. Outside probability at most $L^{-16}$ we have
$A_z\le C\log(10L)$ by \eqref{exp}, with $C$ sufficiently large.
Partition this bounded part of the pair space into sets of diameter
at most $1/L$ in maximum norm, using at most $C' L^2\log^2(10L)$
sets. In each set retain mass rounded down to a multiple of $2^{-d}$
where $d\le C''\log(10L)$ is chosen so the total discarded rounding
mass is at most $L^{-16}$. A uniform $d$-bit word selects the retained
pieces or the residual part. Given a word, sample the original
conditional law in its part, with all words for the residual part using
the same conditional law. Splitting atoms proportionally is allowed.
Do this independently at each site.

Let $\bar Z$ be the conditional expectation given the words. Conditional
Efron--Stein and \eqref{replace} applied within each part give
\[
 \E(Z-\bar Z)^2\le C h/L^2+
 C\E\sum_z r_z\ind_{\{\text{residual at }z\}}
                               (A_z^2+p^{-1/4}),
\]
where $p\le2L^{-16}$ is the residual mass, omitting that term if
$p=0$. Indeed the conditional second moment on the residual part is
at most $C p^{-1/4}$ by H\"older with the eighth moment. The visit
bound applies to the words. By Cauchy--Schwarz with the fourth moment
sum the last term is at most $C h p^{1/4}$. Hence the error in variance
is $O(h/L^2)$.

\step{Influences}
For a bit $i$ at site $z$ let $D_i$ be the difference between $\bar Z$
and its value after flipping the bit. For $a=1,2$,
\[
 \E |D_i|^a\le 2^a\E |Z-Z'_z|^a .
\]
Indeed subtract the mean over the word at $z$ at both ends of the
flip, use invariance of the uniform word and Jensen with an independent
word. Conditional expectation is a contraction. Thus, by \eqref{replace},
symmetry and the visit estimates,
\[
  \sum_i(\|D_i\|_1+\|D_i\|_2^2)\le Cdh,\qquad
  \sup_i\|D_i\|_1\le C k^{-1/2}.
\]
For the last bound use Cauchy--Schwarz with $\E r_z^2\le 1/k$.
Apply Talagrand's inequality as stated in \citet[(2)]{BKS}. For bits with
$\|D_i\|_2\ge k^{1/8}\|D_i\|_1>0$ the denominator is at least
$1+(\log k)/8$. For the remaining bits the sum of squared second
norms is at most $Cdh k^{-1/4}$. Thus
$\Var\bar Z\le Cdh/(1+\log k)$. This proves \eqref{varav}.
\end{proof}
