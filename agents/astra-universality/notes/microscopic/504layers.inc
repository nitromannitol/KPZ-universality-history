
\section{The weakest condition on layer bounds}\label{sec:layers}

\subsection{Proof of the theorem on layer bounds}

Only the sizes of the tolerances in individual layers are given. A homogeneity condition on these data is sufficient if it gives the claimed equivalence for \emph{every} independent array within the tolerances. We prove optimality in this order. It is essential to distinguish this assertion from necessity on any one array of laws.

\begin{proof}
Fix $C$ and write $s_{n,i}$ for the nonincreasing rearrangement of $r_{n,j}/a$, $|j|\le Cn$, padded by zeros. The compactness condition reads
\begin{equation}\label{layerbudget}
  \sup_n\sum_i s_{n,i}<\infty,\qquad
             \lim_{k\to\infty}\sup_n\sum_{i>k}s_{n,i}=0 .
\end{equation}
Indeed the two tests give finite nets by truncation and finite-dimensional boundedness. Conversely a finite net gives uniform smallness of the tails by taking a common truncation of its finitely many elements. We assume the individual tolerances are finite and nonnegative.

\step{Sufficiency}
Couple independently at all sites to copies $\xi_z$ of the reference law. By \eqref{layerbudget}, for each fixed $\epsilon>0$ at most a bounded number of layers have $r_{n,j}>\epsilon a$. Thus \eqref{Lindeberg} implies $y^5\PP(|\xi|>y)\to0$. Indeed on the remaining layers each site has probability of absolute reward above $\epsilon a$ at least $\PP(|\xi|>2\epsilon a)$, and there are still order $a^5$ such sites in a fixed window. Use the fixed-law equivalence in Section~\ref{sec:array}. The homogeneous limit applies to $\xi$.

On any fixed moving window let
\[
            M_n=a^{-1}\max_z|X_{n,z}-\xi_z|.
\]
Then $M_n\pto0$ by \eqref{Lindeberg} for both arrays. The absolute scaled change on all paths in the window is bounded by
\begin{equation}\label{cutlist}
                 k M_n+\sum_{i>k}s_{n,i}
\end{equation}
for every $k$, hence tends to zero in probability. This transfers the restricted aggregates simultaneously for all pairs. On unrestricted paths the total change is at most $a\sum_i s_{n,i}$. Thus Lemma~\ref{escapeconverse} for the fixed law and its tight lower bound on any compact set of separated pairs allow both fields to be restricted to a common fixed window with arbitrarily small limiting error. Indeed use a negative threshold larger in magnitude than that lower loss bound plus twice the bound on the sum and two. This proves sufficiency by interpolation. Necessity is the paid update argument in the Lindeberg question.

\step{An unbounded largest entry}
For both failures of \eqref{layerbudget} take independent uniform $[0,1]$ reference rewards. Use $v=1/2$ or any other fixed interior velocity. Work on subsequences witnessing failure at a fixed $C$. Elsewhere leave the array unchanged.

First let $r_{n,j_n}/a\to\infty$ at some $|j_n|\le Cn$. Pass to a subsequence so $j_n/n$ converges. Choose $R_n\to\infty$ with $R_n=o(a)$ and $a R_n^2=o(r_{n,j_n})$. Use the points nearest the moving axis at layers $j_n-n,j_n+n$ as endpoints. On layer $j_n$ use the sites with $R_n\le u_z\le R_n+1$. Independently at each such site add $K a R_n^2$ with probability $a^{-2}$, otherwise zero, for a fixed $K$ chosen below. This respects the bounds for large $n$. Condition \eqref{Lindeberg} holds since the modified sites leave each compact moving window. Even over the entire plane the maximum individual exceedance probability tends to zero.

With probability tending to $e^{-1}$ no addition occurs, leaving the original tight score in the usual units. If at least one occurs choose the first by station using only the addition variables. Conditional on these variables the original field is fresh. The aggregate through the chosen site, before the addition and after subtracting the original plane, is at least
\[
                     -C_1 a R_n^2-O_{\PP}(a)
\]
by the same two-chord estimate as in \eqref{detourfar}, since $R_n/a\to0$. Choose $K>C_1+1$. The two alternatives, each of probability bounded away from zero, then preclude tightness at these converging arguments for any deterministic centering whatsoever. The addition on any path is $o(n)$, so even the macroscopic shape is unchanged.

\step{A persistent sum in small entries}
Suppose now the largest entries are bounded but \eqref{layerbudget} fails. On a subsequence there are $\epsilon_n\downarrow0$ and $c>0$ such that
\begin{equation}\label{diffuse}
                \sum_{|j|\le Cn}\min(r_{n,j}/a,\epsilon_n)\ge 2c.
\end{equation}
Indeed if the full sums are unbounded, truncation at any fixed $\epsilon>0$ retains a positive fraction of the total by the bound on the largest entry. Otherwise, for arbitrarily large $k$ the sum after $k$ entries is bounded below on a subsequence while $s_{n,k+1}\le C_2/(k+1)$ by the bounded full sums. This proves \eqref{diffuse} by diagonal choice.

Use deterministic additions constant throughout their respective layers, between zero and $\min(r_{n,j},\epsilon_n a)$, summing to $c a$, and zero outside the indicated interval. They preserve \eqref{Lindeberg}, the individual variances and the macroscopic shape. Take one pair on the moving axis with time interval containing all these layers, for example the interval of layers from $-\lceil(C+1)n\rceil$ to $\lceil(C+1)n\rceil$. Take a second pair with identical integer displacement translated far enough along the moving axis that it encounters no additions, shifting by a bounded multiple of $n$ in time and rounding the corresponding spatial shift. The original scores at the two pairs have identical laws. Their new scores differ in law by exactly the deterministic translation $ca$. This difference survives subtraction of any plane and any fixed positive multipliers. The target landscape gives identical marginals to the two limiting pairs by translation invariance, an impossibility.
\end{proof}

For small tolerances this has a simple form. If $\max_{|j|\le Cn} r_{n,j}=o(a)$ for each $C$, the exact guarantee is $\sum_{|j|\le Cn}r_{n,j}=o(a)$. Indeed the first $k$ terms in \eqref{layerbudget} then vanish at every fixed $k$. For a single common bound $r_n$ this says $r_n=o(n^{-2/3})$. The obstruction in \eqref{diffuse} already applies at a nonzero constant times $n^{-2/3}$.

