
\section*{An obstruction with bounded rewards}

\noindent\textbf{Proposition (proved).}
For both aggregations on steps $(0,1),(1,1)$ there are independent, uniformly bounded arrival rewards with smooth densities, all of mean zero and the same strictly positive variance, satisfying \eqref{Lindeberg}, for which
\[
                   \frac{G(0,0;n/2,n)-b_n}{n^{1/3}}
\]
is not tight along even $n$, for any deterministic $b_n$. The arrays differ from a fixed i.i.d.\ model only at $O(n^{3/4})$ sites, with no change of the limiting shape.

\begin{proof}
Let $W$ have a symmetric density $g^2$ for a nonnegative smooth function $g$ supported in $[-1/4,1/4]$ with $\int g^2=1$. Independently take $Y$ of one of the two laws
\[
 \begin{array}{c|cc|cc}
       &\multicolumn{2}{c|}{\text{values}}&\multicolumn{2}{c}{\text{probabilities}}\\
 \text{ordinary}&1&-256&256/257&1/257\\
 \text{special}&16&-16&1/2&1/2
 \end{array}
\]
and pay $Y+W$, using independent data at all sites. Both $Y$'s have mean zero and second moment $256$. Put $l=2\lfloor n^{3/4}/2\rfloor$. Use the special law just at
\[
             1\le t\le l,\qquad |x-t/2|\le 1/2\,.
\]
In a coupling with ordinary inputs everywhere, every finite score changes by at most $300l$, since a path pays once per layer. Thus the limiting shape is unchanged, including at nearby velocities. For the ordinary law existence is proved in Section~\ref{sec:pressure}. There is no top atom, and the strict curvature conclusion for this law also follows from the homogeneous theorem below. No curvature result is needed for this example.

Write $F_j=G(j,l;n/2,n)$ for $0\le j\le l$. Then with probability tending to one
\begin{equation}\tag{A}\label{pincont}
              \max_j F_j\le F_{l/2}+l/4\,.
\end{equation}
Indeed the mean of a score at fixed duration is concave in the integer displacement. Two starts $0,1$ and ordered ends $k,k+1$ give twice the mean at $k$ at least the sum of the means at $k-1,k+1$. Exchange tails at the first meeting of paths to reversed ends, giving an injection preserving total weight also for sums. Reflection about velocity $1/2$ makes the middle mean largest. All these continuations use only ordinary inputs. Changing one layer changes each score by at most $300$, so bounded differences \citep[Theorem 1]{War} and a union bound give an error at most $C(l+1)e^{-c l^2/n}$ in \eqref{pincont}.

Over the first $l$ steps there is a path ending at $l/2$ with score at least $7l/2$ with probability tending to one. At even times use the middle site, and in each intervening odd row take the better of the two special sites by $Y$. These choices are feasible in every two-step interval. The selected odd $Y$ has mean $8$, the even one mean zero and each selected $W$ mean zero. Apply the law of large numbers to the independent two-step rewards.

A path using at most $l/16$ special sites earns at most $(5/4+16/16)l$ up to time $l$. There are at most $2^l$ prefixes. Including their continuations, even the logarithm of their summed weights in the sum rule is at most
\[
          F_{l/2}+(9/4+\log 2+1/4)l < F_{l/2}+13l/4
\]
on \eqref{pincont}. The analogous upper bound for the maximum drops $\log2$. Thus with probability tending to one every maximizer uses more than $l/16$ special sites, and in the sum rule the corresponding paths carry at least $1-e^{-l/4}$ of the partition function.

Increase all special $W$'s by $d_n=n^{-19/48}$ in this same sample. Call the new score $G'$, the original $G$. On the preceding event
\[
                    G'-G\ge d_n l/16+\log(1-e^{-l/4})\,.
\]
The right side divided by $n^{1/3}$ tends to infinity. Yet the total variation distance of the input laws tends to zero. In fact
$\|g(\cdot-d_n)-g\|_2\le d_n\|g'\|_2$ by integration. For $k\le2l$ copies the inner product of the two square roots of the product densities is the $k$th power of the one-site inner product in $[0,1]$. Thus their squared distance is at most $k d_n^2\|g'\|_2^2$. Total variation is at most that distance before squaring, by factoring the difference of the densities and using Cauchy--Schwarz. This is $O(n^{-1/48})$. Appending the unchanged independent data and taking scores cannot increase total variation. If the centered and scaled $G$ were tight, so would be $G'$ with the same centering, contradicting the divergent difference in this coupling.
\end{proof}

\step{Why replacing one input at a time does not give this assertion}
The proposed theorem gives identical eligibility to the ordinary i.i.d.\ array and the changed array. The former has the limit by the theorem below, and even its first two moments at each input agree with those in the latter. A replacement by Gaussians with matching means and variances would lead to the very same Gaussian array. No estimate which makes the total replacement error vanish from these hypotheses can hold, even allowing separate deterministic centerings and fixed positive height units. The calculation exhibits the reason. Over just $l$ layers the score is sensitive to a simultaneous shift on $O(l)$ sites by order $l$ times that shift. The single-input tail condition gives no control of this cumulative sensitivity. This objection does not rule out replacements with extra control of the spatial distribution of the laws.

\step{Why the converse needs a visible input}
For a planar network allowing parallel steps, replace every incoming step of the ordinary law at $z$ by two copies. With independent $J_z$ equal to $n$ with probability $1/n$ and $1$ otherwise, give them the scores $\eta_z$ and $\eta_z-J_z$ for maxima. For sums subtract $\log(1+e^{-J_z})$ from both. Aggregation gives exactly the original kernel in both cases. The local vectors are independent over vertices and uniformly negligible in single-site probability. Their tail sum in \eqref{Lindeberg} grows as $n^{2/3}$, although the field converges by the homogeneous theorem below. Thus a converse for arbitrary local vectors must identify what the update actually measures. An example without parallel edges is the first-passage rule below, where all the choices out of a vertex must be expensive.
\clearpage
