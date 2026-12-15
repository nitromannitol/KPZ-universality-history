
\subsection{An integrated lower bound}

For a terminal pair and one fixed sign take the ordinary measure on the last common vertex and the marked measure with weights $(\pm W_p)_+$ from \eqref{uareas}, using that sign throughout. A report records a cell and all data outside its mask. Its reference measure counts cells and takes product law outside. Denote the densities by $a,b$ respectively, integrating the data inside the mask. For the ordinary one require a last common vertex in that cell. For the marked one sum over options centered there. For one history use the notation $a^0,b^0$ for these densities and $a,b$ for the refined ones, with refinement measure $N$ counting children and drawing newly revealed data. The two integrals of $a,b$ against $N$ equal $a^0,b^0$, by partition and independent sampling. No division by the probability of an individual report is intended.

\begin{proposition}\label{urelative}
Suppose the preceding hypotheses hold with $B_i\geq n^\delta$, $\epsilon<\delta/3$. Then
\begin{equation}\label{uself}
 a^0\geq c\lambda_i\,.
\end{equation}
For two such histories at aligned cells, there is a common measure $\lambda_0$ and common nonnegative functions $\mathfrak a,\mathfrak b$ with $c_*\leq\int\mathfrak a\dd\lambda_0\leq1$ such that for each history separately and every $d'\geq0$,
\begin{equation}\label{urefine}
 \int |b-d'a|\dd N\ \geq\ c\lambda_i
 \left(\int|\mathfrak b-d'\mathfrak a|\dd\lambda_0
             -C n^{-\delta/2}(1+d')\right)\,.
\end{equation}
Here $M_1$ in the unrestricted tests is sufficiently large depending on the polynomial counts and scales. For \eqref{uself} a single cell without prescribed children suffices.
\end{proposition}


\begin{proof}
We adapt the integration in Section L9.3 of \citet{U}. Count children and integrate the prefix law outside each child mask, restricted to the common visible event in both histories. This defines $\lambda_0$. Form $\mathfrak a,\mathfrak b$ by averaging the corresponding tests between the gates over that child's hidden data, without the choice of side. For the ordinary test use the last common vertex of the two selected segments from the lower gate to the upper gates. For the marked test evaluate the signed option on those segments and then take its prescribed positive part. Use the same secondary lengths at matching addresses. We can truncate every proposed weight at $n$ and clip the proposed $m^\star$ to $[-BA/2,BA/2]$. On actual good arrays these do not change a test. On filling each child the full prefix law is the same. Thus summing the ordinary tests after recombination gives at most one. It gives one on the full ordinary prefix event above with the actual length and localization bounds. Indeed the two first-hit optimizers at the reference stations have the required windows at both ends of $I$ by the neighboring rewards. Their last common vertex is in \eqref{uin} and is the one on the common segments. This proves the bounds on $\int\mathfrak a$.

Fix the visible prefix including the data outside the child and the first suffix draw on success. In particular $s'$ is fixed and neither the suffix tests nor the distribution of $q$ on them uses the hidden data. Divide the range of \eqref{usuffix} into cells of raw length $H'=4 n^\epsilon$, dropping incomplete end cells away from all intervals of interest. On each complete cell take a submeasure of the successful link draw of mass $c_1 H'/A$ by multiplying by a number in $[0,1]$. Use the middle half in \eqref{usuffix} to handle half-open cells. This choice is measurable by integrating over the fresh edges for each of finitely many cells. It is common to all $m^\star$ at this fixed prefix and first draw. The range covers $[m^\star-s',m^\star]$ with excess larger than $H'+t_*$ at either end, since $B\geq1000(1+B_0)$.

For each hidden draw and each option the indicator in \eqref{usides} integrates to
\begin{equation*}
 c_1 s'/A+O(H'/A)\,,
\end{equation*}
using only the uncertain cells at the two ends. If necessary use a default indicator obeying the same sandwich on actual failures. Even at the ends the desired test requires its corresponding local test between gates. The difference from the true product rule on the unrestricted failures costs after integration at most $O(n^{-M})(1+d')$ for prescribed $M$, since all restrictions have densities at most one relative to the fresh draw and the number and sizes of the proposed and actual terms are polynomial. Take $M_1$ sufficiently large. This bound includes defaults for inadmissible data.

Bring the absolute value outside the integration over this submeasure for a lower bound. Up to these integrated errors we obtain at each such first draw
\begin{equation*}
 \frac{c_1 s'}{A}
 \left(|\mathfrak b-d'\mathfrak a|-
       C\frac{H'}{s'}(\mathfrak b+d'\mathfrak a)\right)\,.
\end{equation*}
Use $\mathfrak b+d'\mathfrak a\leq|\mathfrak b-d'\mathfrak a|+2d'\mathfrak a$ and $H'/s'=O(n^{-2\delta/3})$. Take the positive part of the lower bound for the proposed tests before using $s'/A\geq\lambda_i$. Integrating over the first draw of uniformly positive probability and then over $\lambda_0$ gives \eqref{urefine}, since $\lambda_i$ is bounded below by an inverse power. With just the ordinary test we get \eqref{uself} by the lower bound for $\int\mathfrak a$. For a single history take two copies and use singleton children with fixed lattice margins containing their auxiliary coordinates.
\end{proof}

