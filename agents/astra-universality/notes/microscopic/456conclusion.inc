
\subsection{Using the budget}

\begin{proof}[Proof of Theorem~\ref{fifthneed}]
In Proposition~\ref{finitebudget} take duration $T-1$, with the indicated lists of terminals and second starts, and fix $i=i_1$ as at the start of Section~\ref{sec:cancel}. For each summand use the coupling omitting row $s+1$ just described. In particular the mixed integral retains its law when evaluated on this probability space. In each integral we will restrict to eligible edges at several values of $b$ and to a separate mark region for each $b$.

Take $K>10(D_5+1)$ and use
\begin{equation}\label{pricedband}
               2K b\le\zeta\le3K b,\qquad
                  -K b\le d=\xi-\zeta\le K b .
\end{equation}
Here both marks are in $[K b,4K b]$. On an eligible edge, each marked term in each output is at least $F_q+(K-D_5)b$ and at most $F_q+(4K+D_5)b$ before centering. All the unmarked competitors together have score at most $F_q+b$. Thus at maxima they cannot win. For sums each start has at least half its mass on the two marks. Also the output after the shorter centering has absolute value at most $C_0 S_{T-1}$ for fixed large $C_0$, by $|M_q|\le BH$, $b\le c_1 H$ and the bounded change of plane. Fix this constant throughout the application of Proposition~\ref{finitebudget}.

Write $d_q=A_{q,s}(k)-A_{q,s}(k-1)$. By \eqref{bothmarks} and ordering,
\[
           -2D_5 b\le d_1\le d_2\le2D_5 b,\qquad
                 d_2-d_1=\beta_s(k-1)-\beta_s(k).
\]
For maxima $J$ equals one for $d_1<d<d_2$. For sums let $p_q$ be the total path fraction on the two marks for output $q$. Differentiating in the two prices gives
\[
   J=p_1p_2\big[\sigma(d-d_1)-\sigma(d-d_2)\big],
                 \qquad \sigma(x)=(1+e^{-x})^{-1}.
\]
Indeed the conditional mass on the first mark among the two is $\sigma(d-d_q)$. The difference in brackets is the integral of $\sigma'(d-y)$ over $d_1\le y\le d_2$. For each such $y$ the integral of $\sigma'(d-y)$ over $|d|\le Kb$ is bounded below by $\sigma(1)-\sigma(-1)>0$. Thus in both cases the integral in $d$ of $J$ on this interval is at least $c(d_2-d_1)$ uniformly, even for arbitrarily small positive differences.

In \eqref{pricedband} we have $W(\xi,\zeta)\ge\PP(\eta>4Kb)/2$ for large $b_1$. The linear change of variables preserves area. Integrating also over $\zeta$, summing over eligible edges and using \eqref{bracket}, we obtain an expected contribution at least
\[
                            c b^5\PP(\eta>4Kb)
\]
for each $b_1\le b\le c_1H$ and for each pair of terminal and second-start choices. In taking this lower bound we may of course keep the additional independent row in the probability space. No conditioning on its eligibility is used to compute the law of the mixed environment.

Now use $b=b_1 8^l$, integers $l\ge0$ in that range. The regions \eqref{pricedband} for one integral are disjoint. Averaging and applying \eqref{areaavg} with $\Gamma(T-1)\le C$ by \eqref{weakquad} proves
\[
                 \sum_{l:\ b_1 8^l\le c_1 H}
                  (b_1 8^l)^5\PP(\eta>4K b_1 8^l)\le C
\]
uniformly for large $T$. Let $T$ tend to infinity. On each interval $(4K b,32K b]$ the contribution to the fifth moment is bounded by $(32K b)^5\PP(\eta>4K b)$. This proves \eqref{fifth}, including the negative assertion by \eqref{weakfive}.
\end{proof}

\begin{corollary}\label{weakfailure}
At either temperature, even for a fixed law the individual test \eqref{Lindeberg} cannot suffice in all nonsaturated interior directions.
\end{corollary}
\begin{proof}
Take a nonnegative law with $\PP(\eta>u)=1/(u^5\log u)$ for $u\ge e$, putting any remaining mass at zero. The individual test holds by the fixed-law equivalence. The fifth moment is infinite by the tail integral. There is no finite upper endpoint, and Theorem~\ref{fifthneed} excludes the limit at every interior velocity.
\end{proof}

