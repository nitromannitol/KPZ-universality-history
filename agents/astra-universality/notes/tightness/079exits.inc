
\section{Checking the hypotheses}\label{tmodels}

\subsection{Passing to a side of a strip}

\begin{lemma}\label{texits}
\proved Assume \textup{(S)}, time independence and
\eqref{tframe}. Fix $p,p'$ and a side $r$ as in \eqref{tprobe}.
Suppose $u\in[s,t]$ and $F$ is bounded above by
\begin{equation}\label{texit}
 K(p,a)-K((r,u),a)+K(b,p')-K(b,(r,u))
\end{equation}
for every rational point $b$ strictly earlier than $u$
and every rational point $a$ strictly later than $u$.
Then almost surely $F\le E_R(x,y)$. This holds
simultaneously for all such $u,F$.
\end{lemma}
\begin{proof}
Use the simultaneous path property of Lemma~\ref{tgeo}
and the almost sure short-time assertion in its proof.
By continuity we may drop rationality. Approach $(r,u)$
by $a$ from above along an optimal path from $(r,u)$ to
a fixed later point, and by $b$ from below on an optimal
path from an earlier point to $(r,u)$. Both subtractions
tend to zero by continuity of the cumulative scores.
For interior $u$ this gives the sum in \eqref{tprobe}.
At either endpoint the corresponding positive-sign
term tends to $-\infty$ by the short-time assertion,
since both positions are strictly inside the strip.
\end{proof}

Here is how the bound is used. Couple the fields on a
subsequence converging to $K$ by the representation
theorem \citep[Theorem 6.7]{Bil} on the continuous
interpolations. Retain the original data by their
conditional laws given the interpolations. We take
standard Borel data spaces, as for the marked processes
and the product inputs below. For estimates holding in
probability we can pass to further subsequences with
almost sure bounds, by summable errors, also on countably
many fixed tests. For a given pair, restrict travel to
the moving strip. Suppose any exiting contribution uses
a side at some time, up to vanishing errors, with upper
bound \eqref{texit} in the limit for each pair of
extensions $b,a$ as above. More precisely take any
sequence realizing the upper limit of the exiting score
and pass to a subsequence with fixed side and with times
converging to $u$. Require the upper bound at $u$.
Then Lemma~\ref{texits} gives the upper bound by
$E_R(x,y)$. Together with the restricted score as
a lower bound, and the maximum of restricted and
exiting scores as an upper bound up to vanishing error,
this proves \eqref{tstrip} on a finite list at any
desired tolerance, taking one sufficiently large index.
We verify the necessary restricted-input property below.

