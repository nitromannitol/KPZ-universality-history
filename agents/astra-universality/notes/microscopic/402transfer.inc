
\section{Comparison of the weights in two problems}\label{sec:transfer}

The formulas in Section~\ref{sec:intervals} use prefix comparisons and maxima. We next give a stability estimate with no hypothesis on how often prices are tied. It uses integration in the two variables $l,u$ and the regularization $z>0$. For the comparison of additive constants in the exterior data we follow \citet[Lemma \texttt{i:transfer}]{AP}.

\subsection{The candidates at one slab}

Use two experiments with common $\rho,G,\tau_*,z$ but possibly different numbers of cuts, offers and locations. Designate a slab and a cell of destinations in each experiment. The compared cells and slabs need not have the same indices. In a single experiment write $D_i^J(x)$ for the best prefix price to the entrance $x$ from group $J$, without lag, setting missing values equal to $-\infty$. For $e=0,\pm \rho$ a \textbf{candidate} is the value
\begin{equation}\label{candidate}
       D_i^J(x)+K_i(x,y)+H_{i+1}(y+e)-M_J\,.
\end{equation}
We can replace the slab by a redraw in this expression, keeping the original $M_J$ fixed. There is no label test in \eqref{candidate}.

Fix $e_0$ in $[0,G/100]$. Suppose that, for all three offsets and both groups, on matching subsets of the entrances and exits the following holds for the two original experiments.
\begin{enumerate}
\item The matching is by bijections between the respective subsets, common to all these tests. If a candidate on either side has value at least $-20G$, then its two stations are matched and its counterpart has value within $e_0$.
\item Among these matched destinations, membership in the designated cell and in the union of the cells preceding it agrees on the two sides.
\end{enumerate}
For the independently computed redraw probabilities in the two problems suppose one can couple the two redraws so item 1 also holds, except with probability $\zeta$. The matching can depend on the coupled redraws. Their two marginal laws, given both original experiments, must be the ordinary laws of the respective slabs.

\begin{lemma}\label{stable}
Under these assumptions, writing bars for the second experiment and suppressing the indices of the two cells, one has
\begin{equation}\label{cellerror}
 |X-\bar X|\leq C z^{-1}(G e_0+G^2\zeta)\,,\qquad
 |Y-\bar Y|\leq C e_0/G
\end{equation}
with a numerical $C$ for $0<z\leq1$. For $Y$ the requirement on redraws can be omitted.
\end{lemma}
\begin{proof}
Make the changes of variables
\begin{equation*}
               \lambda=l-\Delta\,,\qquad t=u-M_A
\end{equation*}
separately in the two original experiments. Now $u-M=t-\max(0,\lambda)$. For $X$ integrate over $[-G,G]^2$ with the common band condition by Lemma~\ref{pathmass}. For $Y$ use $[-2G,-G]\times[-4G,-3G]$. A candidate becomes an offer relative to $M_A$ by adding $\lambda$ for label $B$ and nothing for $A$. The same equations apply inside the redraw probabilities, since both changes of variables use the original maxima.

For $E_J$ one asks for a candidate above level $t$ after this addition, whose label wins at the entrance. A rival to that label can be tested using exactly the same step, offset and continuation. For $F_J$ one asks for a candidate above the level whose winning price at the exit has label $J$. Equivalently require that the candidate beat every rival prefix to that exit, using the same offset and continuation but allowing all entrances for the rival. If it does, a maximizing prefix from the designated group to the same exit suffices, since it also has that label at its entrance. These comparisons work also on any fixed set of destinations, and at the stricter lags in \eqref{X} and \eqref{Y}.

Each resulting existence test decreases with $t$. It decreases with $\lambda$ for $A$ and increases for $B$. A test true on one side is true on the other upon favoring its group by $3e_0$ in $\lambda$ and lowering $t$ by $2e_0$, off null lags. Indeed a candidate above threshold has its unadjusted value in \eqref{candidate} above $-8G$ even on these enlarged rectangles. A rival that could defeat it on the other side lies above $-20G$ there, since the lag in relative units has absolute value below $3G$. Thus both transfer and the change of a comparison costs at most $2e_0$. At $e_0=0$ use exact comparisons. This proves the assertion in both directions.

Slicing first in $\lambda$ and then in $t$, the integral of the absolute difference of the two indicators is bounded by $C G e_0$. Indeed in each coordinate a monotone indicator changes on a set no longer than the translation. Use the same argument for the existence of a witness in the designated cell and in the union of all earlier cells, at the stricter lag. The leftmost rule therefore costs only two more tests. All fixed Boolean combinations cost at most the sum of the individual bounds. For the probabilities in \eqref{weight} integrate over the coupling too, adding $C G^2\zeta$. This also bounds the integrated discrepancies of $d_i,b_i$, by the triangle inequality and boundedness of probabilities by one. The function
\begin{equation*}
          (d,b)\longmapsto \frac{\min(d,\max(z,b))}{\max(z,b)}
\end{equation*}
on nonnegative inputs is $C/z$-Lipschitz, by subtraction using that the numerator never exceeds the denominator. Combining the bounds proves \eqref{cellerror}, including division by $G^2$ for $Y$.
\end{proof}


\subsection{Comparing prices on two windows}

Here is a sufficient condition for item 1 that permits the data outside a neighborhood of the designated slab to be different. Fix two fine cuts, one at or before its entrance and one after its exit, in each experiment. Identify the intervening cuts and specified sets of their stations by translation. At the two outer cuts take matched nonempty windows. For each of the two initial groups let the best prefix prices on the first window, excluding lag, agree between the experiments to within $d$ after adding one constant $c_J$ to the first experiment. On the last window require the analogous assertion with one constant $c_*$ for the ordinary continuation prices. Require finite prices.

Allow a displacement $e$ at the slab exit without charge in the centered score. This means that at this cut the station is $y$ just before displacement and $y+e$ just after it. In the redraw, the slab data change only up to this displacement. Call a path from group $J$ relevant if it reaches total at least $M_J-20G$ before lag, allowing all three choices of $e$. In redraws use the same original threshold.

\begin{corollary}\label{windows}
Suppose that in each experiment all relevant paths visit the two indicated windows. Suppose between these cuts every relevant path uses only matched stations and steps, including the ends of a displacement. Require the same intervening entries on such steps in the two experiments. Then the original candidates satisfy item 1 with $e_0=4d$ provided $4d\leq G/100$. If the same holds under a coupling of redraws off an event of probability $\zeta$, it gives the required redraw comparison.
\end{corollary}
\begin{proof}
For the ordinary maximizing paths, transferring the intervening segment in both directions gives
\begin{equation*}
           |\bar M_J-M_J-c_J-c_*|\leq 2d\,.
\end{equation*}
For a candidate reaching the stated threshold, maximize with its entrance, exit and displacement fixed. Its optimizing path transfers, giving a lower bound on the other value within $4d$ after centering. If that other value is larger, it too reaches the threshold and the reverse comparison applies. This proof first compares the original maxima, so the same constants work for the coupled redraws.
\end{proof}

\subsection{How a cancellation of cell weights gives a common coefficient}

We state the algebra separately. The result applies to deterministic lists of cells, with zero assigned outside these lists. Use a second independent experiment, denoted by bars, with the same $G$ and $\rho$. Both experiments use the comparison estimates of Proposition~\ref{comparison}. Write $o$ for a pair consisting of a slab and a destination cell and $\mathcal O$ for a list of such pairs. Suppose
\begin{align}
 \E\left[1-\sum_{o\in\mathcal O} Y_o\right]&\leq\varepsilon\,,
  &\E\sum_{o\notin\mathcal O}X_o&\leq\varepsilon G^2\label{retain}
\end{align}
in both experiments. For clarity $\bar{\mathcal O}$ may have a different size and its experiment may have different offers. Set
\begin{equation*}
          \Gamma=\frac1\rho\sum_{\bar o\in\bar{\mathcal O}}\E\bar X_{\bar o}\,.
\end{equation*}
If $|\phi|\leq1$ is Lipschitz and
\begin{equation}\label{exchange}
 \left|\sum_{o\in\mathcal O,\,\bar o\in\bar{\mathcal O}}
 \E\big[\phi(\Delta)(X_o\bar Y_{\bar o}-Y_o\bar X_{\bar o})\big]\right|
       \leq \varepsilon G^2\,,
\end{equation}
then $0\leq \rho\Gamma\leq4G^2$ and
\begin{equation}\label{resultresponse}
 \left|\Rcal(\phi)-\rho\Gamma\,\E\phi(\Delta)\right|
 \leq C\big(\varepsilon G^2+p(\xi L^2+G\tau_*+zG^2)+G^3\Lip(\phi)\big)\,.
\end{equation}
Indeed the first bound follows from Lemma~\ref{pathmass}. In \eqref{response} drop the omitted cells and multiply the retained expectation by the independent expected sum of the barred $Y$ weights, paying at most $5\varepsilon G^2$. Use \eqref{exchange}, then independence and \eqref{retain} for the unbarred $Y$ sum. This gives \eqref{resultresponse}. The geometric problem left by this calculation is to prove \eqref{retain} and \eqref{exchange} with a power error.

