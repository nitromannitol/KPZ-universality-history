
\section{The structural assumptions}\label{tsetup}

\noindent\proved The statements and steps are claims
of proof by the author, subject to the specified inputs
from the project. No independent verification is claimed.

Write $K(p,q)=K(x,s;y,t)$ for an argument
$p=(x,s),q=(y,t)$ of a possible limit, with $s<t$.
Write $K^a$ as for $Y_n^a$.
Require the set of possible limits to be closed under
\[
  K^{[h]}(x,s;y,t)=h^{-1/3}K(h^{2/3}x,hs;h^{2/3}y,ht),
      \qquad h>0 .
\]
This is automatic for the scores on page one since on
replacing $n$ by $\lfloor hn\rfloor$ one uses the same
field at a change of units tending to this one. Rounding,
continuous extensions and replacements of missing entries
are allowed with errors tending to zero in probability
locally uniformly for this comparison.

\step{(S)}
Each possible limit $K$ is stationary in law under joint
translations in space and time. Almost surely it satisfies
the ordered inequality
\begin{equation}\label{torder}
 K(x,s;y,t)+K(x',s;y',t)
 \ge K(x,s;y',t)+K(x',s;y,t)
                  \qquad(x\le x',\ y\le y')
\end{equation}
and is superadditive through all intermediate points.
For fixed endpoints and $s<u<t$, almost surely
\begin{equation}\label{tcomp}
 K(x,s;y,t)=\sup_z\{K(x,s;z,u)+K(z,u;y,t)\}.
\end{equation}

\step{(I)}
For every such $K$ its two-time kernels on any finite list of
time intervals with disjoint interiors are independent.
On the same list require the following spatial approximation,
with a joint coupling and independent column arrays for
different intervals. We give the notation for one interval.

Fix $s<t$, a grid $q\Z$ with $q>0$, and a width $R>0$.
Use any finite list of pairs $(x,y)$ on this grid with
$|x-y|<R$. On each side $r=x\pm R$ choose a finite list
of probes $(b,a)$ with $b$ before time $s$ and $a$ after
time $t$. Writing $p=(x,s)$ and $p'=(y,t)$ put
\begin{equation}\label{tprobe}
 U_r(b,a)=\max_{s\le u\le t}
  \{K(p,a)-K((r,u),a)+K(b,p')-K(b,(r,u))\}.
\end{equation}
For any $\epsilon>0$ there is a coupling to scores $L(x,y)$
given by a common function of $y-x$ and the independent,
identically distributed marks in columns $[x-2R,x+2R]$
relative to $x$. The columns may have any spacing dividing
$q$, and the marks may be uniforms. Except with probability
$\epsilon$, simultaneously on the list,
\begin{equation}\label{tstrip}
 L(x,y)-\epsilon\le K(p,p')\le
  \max\{L(x,y),\ \max_{r=x\pm R}\min_{b,a} U_r(b,a)\}+\epsilon .
\end{equation}
The scores $L$ may include $-\infty$.
The collections of probes can depend on the pair and side.
Only the part of the law of $K$ used in the tests need be
coupled. One may extend such a coupling to the full
continuous field by regular conditional probabilities
\citep[Theorem 4.1.18]{Dur}.

The test compares paths staying in the strip with paths
going out. On a path reaching $(r,u)$ extend the first part
to $a$ and the second back to $b$, then subtract the two
extension scores. This gives the expression in braces in
\eqref{tprobe}. The comparison holds for an aggregate if
the cost of summing over possible exits vanishes in height
units. No approximation rate at the original scale is
required. Section~\ref{tmodels} gives checks before
identifying the limit. A change to a fixed frame in
\eqref{tprobe} adds the same deterministic correction to
both sides by cancellation at $(r,u)$. The sides of a
strip in the original test are vertical.

\step{(T)}
The second assertion on page one means that for every compact
set $B$ of arguments with $s<t$,
\begin{equation}\label{tframe}
  \lim_{M\to\infty}\sup_{a\in\R}\limsup_n
      \PP\{\|Y_n^a\|_B>M\}=0 .
\end{equation}
Equivalently the corresponding suprema are bounded in probability
uniformly over limits and frames, by compactness of the original
laws and the open and closed set bounds at each fixed $a$.
Consequently they are bounded also uniformly over all time
and space origins and scales in the indicated units.
No invariance under a change of slope is assumed.

\subsection{What the proof has to show}
Let $\mathfrak K$ be any family of continuous fields satisfying
\textup{(S,I)}, closed under the rescalings above, satisfying
the uniform bounds of \eqref{tframe} for the fields themselves,
and with
\begin{equation}\label{tpos}
       \inf_{K\in\mathfrak K}\PP\{K(0,0;0,1)>c_0\}>c_0
\end{equation}
for some $c_0>0$. Families mean families of laws. In particular
we allow a single field and its rescalings.

\begin{theorem}\label{tidentify}
Each $K\in\mathfrak K$ has law $H\DL(x/A,s;y/A,t)$
for some $H,A>0$ with $H/A^2=\lambda$.
\end{theorem}

We use three companion proofs. The invariance principle
\citep[Theorem 1.1]{IP} needs a conditional mean for a
stationary profile. We derive it by comparing translations
of a set of starting offers as in \citet[Sections 18--39]{M}
and \citet[Sections 4--7]{P}, abbreviated M and P.
Those papers in turn use the first-passage argument of
\citet{AP}. We specify the parts applying to independent
matrices, including all changes needed here. The principal
new issues are to obtain quantitative estimates from
qualitative tightness, construct suitable matrices, and
establish a bound on concentration without an order assumption
on the noise. Throughout, rapid error in a parameter $n$
means $O_a(n^{-a})$ for every $a>0$.

