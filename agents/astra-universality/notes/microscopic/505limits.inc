
\section{Scope of the homogeneity conditions}\label{sec:boundary}

\subsection{Which applications are immediate?}

\proved Theorem~\textup{(Layer bounds)} includes the fixed i.i.d.\ setting by taking all bounds zero. In particular one can use a standard normal law or the law of $Z+\lambda V$, where $Z$ is a mean-one exponential and $V$ is an independent bounded variable or a standard normal, at any fixed $\lambda>0$. These laws are unbounded above and have exponential absolute tails. For either aggregation one may vary the entire law independently from site to site subject to the stated bounds. If the bounds themselves satisfy $\max_{|j|\le Cn}r_{n,j}=o(a)$ then \eqref{Lindeberg} is automatic for these references by a union bound. There is no matching of means or variances.

With unbounded couplings, \eqref{thinerror} also allows these examples to have an additional independent Gaussian at each site of arbitrary standard deviation at most $\sigma_n=o(n^{-2/3}/\sqrt{\log n})$. Indeed take $e_z=4\sigma_n\sqrt{\log n}$, using zero for a zero bound. There are $O_C(n^2)$ sites to test and a directed path uses $O_C(n)$ of them. The comparison works just as well for a change in a Gaussian coefficient using the same normal variable. No sharpness for this estimate on Gaussian perturbations is asserted.

Here are changes outside the scope of any guarantee from the layer bounds. Take
\[
    b_j(u)=(-1)^j \quad\hbox{or}\quad
                b_j(u)=(-1)^j n^{-2/3} g(u)
\]
with any bounded Lipschitz function $g$ nonzero somewhere. Both satisfy \eqref{spatialmod} and \eqref{homarray} with $c_n=0$. In the second case the sum of the oscillations divided by $a$ is at most $(2C+1)\Lip(g)\delta$, and at a fixed $u$ only one term can remain in a signed interval sum. Both preserve the limit for every reference law in the first theorem passing the tail test. Neither satisfies the small-tolerance guarantee around that law, since a translate by $b$ requires coupling distance at least $|b|$ by taking expectations. For the second example take grid positions near a point where $g\ne0$. In contrast $b_j(u)=n^{-2/3}\ind_{\{0<j\le n\}}$ fails \eqref{homarray} by comparing two intervals of length $n$.

\subsection{Boundary examples for signed changes}

All the examples below are proved for the uniform $[0,1]$ reference law, velocity $1/2$ and either aggregation. Each modification is independent over sites and costs $o(n)$ on every path through a fixed time box, except for the last example where we only claim convergence in moving windows. The conditions discussed here concern the second theorem and its extension in Section~\ref{sec:array}.

\step{Straight lines alone}
Let $l=\lfloor a\rfloor$. Add $K$ at station $0$ in layers $1,\ldots,l$, and nothing elsewhere. To specify $b_j$ for all real $u$, use triangular functions with peak $K$ at $-j/(2a^2)$ and radius $1/(8a^2)$ on these layers. The supports are disjoint, so every straight line at constant $u$ sees at most $K$ in total. Both \eqref{homarray} and \eqref{arraycount} hold, as does \eqref{subquadratic}. Even the sum of all spatial oscillations is $O(a)$. But at any fixed positive mesh it is $Kl$ for large $n$, violating \eqref{spatialmod}.

Take terminal point $z'=(\lfloor n/2\rfloor,n)$. A path starting at $(1,0)$ sees no additions. From $(0,0)$ stay at zero for $l$ steps. Hence the difference in favor of the second start is at least
\[
  Kl+G^0((0,l),z')-G^0((1,0),z')
       \ \ge\ (K-C_0)l-o_{\PP}(a),
\]
where $C_0=|f(v)|+2|f'(v)|+1$. Indeed the original rewards are nonnegative, and after centering by the fixed-law plane both original scores differ by $o_{\PP}(a)$ by field convergence at arguments with a common limit. For $K>C_0+1$ the increment over one spatial step therefore rules out tightness for any plane with bounded coefficients. This shows precisely where a bound on the sum of oscillations in place of a modulus fails.

\step{Growth at infinity}
Write $R=\log n$. In layers $\lceil n/3\rceil<j\le\lfloor 2n/3\rfloor$ add $K a R^2/n$ at $R\le u\le3R$. Again \eqref{homarray} and \eqref{arraycount} hold, now with the local spatial modulus. At moving radius $r$ the left numerator in \eqref{subquadratic} is bounded by $K a r^2$ but the little-oh conclusion fails. Join the endpoints $(0,0),(\lfloor n/2\rfloor,n)$ through stations nearest $u=2R$ at the two cuts. In the fixed law the three pieces together after centering have aggregate at least
\[
                      -C_1 a R^2-O_{\PP}(a)
\]
by the Taylor estimate in \eqref{detourfar}, with chord durations comparable to $n$ and velocities tending to $v$. For the middle piece require $R\le u\le3R$ throughout. This preserves the estimate by translation and Lemma~\ref{escapeconverse}. Thus the gain is at least $K a R^2/4$. Choose $K>4(C_1+1)$. Under any alleged limit, Lemma~\ref{escapeconverse} for that limit and for the fixed law would make the uncentered difference of the two scores $o_{\PP}(a)$, since the two arrays coincide on every fixed moving window for large $n$. This contradicts the lower bound.



\step{Accumulation of distant favorable jumps}
Keep $R=\log n$. Take $m=\lfloor R^3\rfloor$ consecutive layers starting at $\lfloor n/2\rfloor$. On each take the single site $x_j=\lfloor vj+a^2 R\rfloor$, so these sites form a directed path. Put $J_z=K a$ with probability $1/R$ and zero otherwise on this list, independently, and use zero elsewhere. Take $K\ge1$ fixed. Even the maximum individual probability tends to zero. Condition \eqref{arraycount} holds because $K/(1+u_z^2)\to0$ along the list. But \eqref{bandcompare} fails in the band containing $Ka$, since the inner sum is zero.

Force the path between the same two endpoints to traverse the list. In the fixed law the cost in centered score is at most $C_2 a R^2+O_{\PP}(a)+O(m)$ by the two outside chords as before and the deterministic lower bound zero on the forced segment. The number of additions is at least $R^2/2$ with probability tending to one by the variance bound for independent indicators. Choose $K>2(C_2+1)$. The same restriction argument as in the preceding example contradicts convergence. Here the sum in \eqref{jumpbudget} tends to $K$ in probability in any fixed box containing the list. Thus boundedness of this sum also cannot replace its convergence to zero.

\step{A favorable jump behind adverse ones}
At one site on the preceding list put $J_z=n$ with probability $1/2$ and zero otherwise. At each of its two immediate predecessors put $J=-2n$ with probability $1-e^{-n}$, independently, and zero otherwise. Use zero everywhere else. Start these modifications at sufficiently large $n$. The probability of no jump is positive everywhere and eventually one on each fixed moving window. The only positive band has $r\ge\sqrt{n/(2a)}$, so \eqref{bandcompare} holds for large $n$. Conditions \eqref{Lindeberg} and \eqref{homarray} hold, but \eqref{arraycount} and \eqref{clearway} fail. With probability at least $1-2e^{-n}$ both predecessors are penalized. On this event any path with endpoints in a fixed moving window picking up the favorable jump must pay for a predecessor, since both are outside the window for large $n$. The full score is bounded above by the fixed-law score and below by that score restricted to any larger fixed window for large $n$. Lemma~\ref{escapeconverse} proves convergence. This is why a test detecting each distant jump separately can require access. The examples for \eqref{bandcompare} and \eqref{clearway} prove failure upon deletion of the respective assumptions in the general version. They leave open weaker sufficient assumptions.

