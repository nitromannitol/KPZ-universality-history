
\section{The limiting fields}\label{setup}

\noindent\proved All results and proof steps are claims of
proof by the author with the indicated dependencies.
We give the new arguments, in particular the geometric
estimates needed to use the exchange proof of
\citet{T}. We abbreviate that paper T and use M, P, C
and B for \citet{M}, \citet{P}, \citet{C} and \citet{B}.
We distinguish condition \textup{(T)} by parentheses.

Let $\mathfrak K$ be the family of all subsequential weak
limits of the fields in the stated topology, regarded as
laws. We also use $K$ for a random field with one of
these laws. Write $p=(x,s)$, $p'=(y,t)$, and $K(p,p')$
or $K(x,s;y,t)$ for its values. Use units
\[
 S_l=l^{1/3},\qquad W_l=l^{2/3},\qquad u_l=W_l/l,\qquad
 K^{[l]}(x,s;y,t)=S_l^{-1}K(W_l x,ls;W_l y,lt) .
\]
We use that $\mathfrak K$ is closed under all these
rescalings. On page one, at fixed $l>0$ replace $n$
by $\lfloor ln\rfloor$. It is the same field at the
corresponding change of units. Allow rounding and
interpolation with discrepancies tending to zero locally
uniformly in probability for this comparison. When
using just a family, we assume compactness of
$\mathfrak K$ in law and closure under rescaling.
Tightness on page one gives compactness of the
family of limits.

\step{(S)}
Each $K$ is stationary under common space and time
translations. Almost surely it is superadditive
through all intermediate points and
\begin{equation}\label{order}
  K(x,s;y,t)+K(x',s;y',t)\ge
  K(x,s;y',t)+K(x',s;y,t)
                  \qquad(x\le x',\ y\le y').
\end{equation}
For each fixed pair of endpoints and $s<a<t$, almost
surely
\begin{equation}\label{comp}
   K(p,p')=\sup_{z\in\R}\{K(p;z,a)+K(z,a;p')\}.
\end{equation}
We use a semicolon also to separate an abbreviated endpoint.

\step{(I)}
Kernels on finite lists of intervals of disjoint interiors
are independent. We require T, Section 1, spatial locality
in the following form. At fixed $s<t$, on any grid $q\Z$,
$q>0$, take $R>0$ and a finite list of position pairs
with $|y-x|<R$. For every $\eps>0$ couple $K$ to
scores $L(x,y)$ computed by a common rule from
$y-x$ and i.i.d.\ column marks within $2R$ of $x$
in coordinates relative to $x$. The columns can be on
any grid of spacing dividing $q$ and marks can be
uniform random variables. Except with probability $\eps$,
simultaneously on the list,
\begin{equation}\label{strip}
    L(x,y)-\eps\le K(p,p')\le
       \max\{L(x,y),E_R(x,y)\}+\eps,
\quad
 E_R(x,y)=\sup_{\substack{s<a<t\\z=x\pm R}}
        \{K(p;z,a)+K(z,a;p')\}.
\end{equation}
Missing entries in $L$ have value $-\infty$. We may
couple separately on disjoint intervals. Indeed the
restrictions to their entire interiors and faces are
independent by \eqref{comp} and continuity, first on
finite lists, as in T, Section 1. Use regular conditional
laws given these restrictions.

\step{(N)}
In a family require
\begin{equation}\label{peak}
 \inf_{K\in\mathfrak K}\PP\{Z(0)>M+\max(0,Z(-1),Z(1))\}>0
                  \qquad(M>0)
\end{equation}
where $Z(x)=K(0,0;x,1)$. Under tightness this is
equivalent to \textup{(N)} by the open and closed
set inequalities with a change of threshold by one.
It gives T, (1.6), namely
\begin{equation}\label{pos}
           \inf_K\PP\{K(0,0;0,1)>c_0\}>c_0
\end{equation}
for some $c_0>0$.

\begin{theorem}\label{id}
Each member of any such family has the law of
$H\DL(x/A,s;y/A,t)$ for some $H,A>0$.
\end{theorem}

Constants in the proof of this theorem are uniform over
the family. The argument has two parts. First, we recover
the score estimates needed at every scale. Secondly we
check their use in T, Sections 4--7, where exchanging
the data around path meetings determines a stationary
profile. The difficulty is that our first estimates
only sandwich the loss between two quadratic functions.
At long durations we have a convex rate function, for
which we know neither differentiability nor strict
convexity except at the origin in the sense of quadratic
upper and lower bounds there.

