
\section{The structural assumptions}\label{tsetup}

\noindent\proved The statements and steps are claims
of proof by the author, subject to the specified inputs
from the project. No independent verification is claimed.

Write $K(p,q)=K(x,s;y,t)$ for an argument
$p=(x,s),q=(y,t)$ of a possible limit, with $s<t$.
Write
\[
 K^a(x,s;y,t)=K(x+as,s;y+at,t)+2\lambda a(y-x)+\lambda a^2(t-s).
\]
This is the field in a frame of velocity $a$. The correction
makes the parabola with coefficient $\lambda$ unchanged.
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
For the spatial part take a single interval $[s,t]$,
a grid $q\Z$ with $q>0$ and a width $R>0$. We ask for
a local approximation whenever optimal paths stay in
a strip. To state the test without assuming existence
of paths put, for $p=(x,s)$ and $p'=(y,t)$,
\begin{equation}\label{tprobe}
 E_R(x,y)=\sup_{\substack{s<u<t\\r=x\pm R}}
          \{K(p;(r,u))+K((r,u);p')\}.
\end{equation}
For any finite list of pairs $(x,y)$ on the grid with
$|x-y|<R$, and any $\epsilon>0$, couple $K$ to scores
$L(x,y)$ given by a common function of $y-x$ and the
i.i.d.\ marks in columns $[x-2R,x+2R]$ relative to $x$.
The columns may have any spacing dividing $q$, and the
marks may be uniforms. Except with probability $\epsilon$,
simultaneously on the list,
\begin{equation}\label{tstrip}
 L(x,y)-\epsilon\le K(p,p')\le
               \max\{L(x,y),E_R(x,y)\}+\epsilon .
\end{equation}
The scores $L$ may include $-\infty$. Thus if going via
a side costs more than $\epsilon$, the entry has to be
recovered to accuracy $\epsilon$. No rate of approximation
is required. Section~\ref{tmodels} proves this condition
for products, including log sums, and for some scores
allowing returns.

These couplings can be made simultaneously on a finite
list of intervals with disjoint interiors, with independent
arrays between intervals. Indeed all scores with times
in one interval are independent of those in the others.
For finite times within each interval this follows by
composition from consecutive two-time kernels, using
rational intermediate positions and continuity. Then
use countable dense sets. Condition in each coupling on
the restriction of the field to its interval and draw
independently from the conditional laws
\citep[Theorem 4.1.18]{Dur}. All these data can be coded
by countably many real variables. Use the sum of the
individual error probabilities.

\step{(T)}
Given ordinary tightness, the second condition in (T)
is equivalent to
\begin{equation}\label{tframe}
        \lim_{M\to\infty}\ \sup_{K,a}
        \PP\{|K^a(0,0;0,1)|>M\}=0
\end{equation}
where $K$ ranges over all limits and $a$ over $\R$.
Use compactness of the original laws and the open and
closed set bounds at each fixed $a$. By stationarity and
closure under rescaling this bounds
\[
        (t-s)^{-1/3}
       \big(K(p,p')+\lambda(y-x)^2/(t-s)\big)
\]
in probability uniformly in the pair, also in every frame.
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

