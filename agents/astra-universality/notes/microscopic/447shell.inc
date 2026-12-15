
\section{Estimates inside a short time interval}\label{sec:shell}

We give the probability estimates for the descent separately. When considering a given space-time point we will divide each time direction at distances $h^3,(h/R)^3,(h/R^2)^3,\ldots$ from it. A test at size $h$ will use data between successive divisions with a summable allowance for each interval. This will let us estimate a long list of failures despite the overlap of the boxes. Compare the tests of \citet[Section \texttt{sec:r4-sparse}]{YV}.

Write $R>2$ for a fixed large ratio, unrelated to the notation for a score in units of a selected scale. Fix
\[
       0<\delta<\min(10^{-4},\gamma/10)\,.
\]
Let $l=h R^{-k}$, $k\ge0$ an integer, $l\ge l_0$. In an interval of length at most $D l^3$ use a box of moving radius $D Lh^2$ and put
\begin{equation}\label{allowance}
       b_k=\frac{h L^{2-\delta}}{(1+k)^{10}},\qquad
       e_k=\frac{\epsilon h L^2}{(1+k)^2}\,,\qquad
       1+L l/h=J\,.
\end{equation}
Here $L\ge M$, $L/h\le c_0$ with $c_0$ small, $D$ fixed, $\epsilon>0$ arbitrarily small and $M,l_0$ sufficiently large. Use clipping at both $-b_k$ and $b_k$. We allow changes of the two clipping magnitudes by bounded factors throughout the box, deterministically specified. The constants can depend on those factors. We allow also one prescribed site removed. In upper tests give the removed site reward zero. In lower tests forbid this site in the open link. At the two ends of such links its value has no effect.


\begin{lemma}\label{shortrange}
Fix $D_1>0$. Choose $c_0$ sufficiently small depending on $D_1$ and the law only. For any $A<\infty$ the following tests hold except with probability
\begin{equation}\label{lighttail}
                          C_A(L R^k)^{-A}\,.
\end{equation}
\begin{enumerate}
\item All links with both ends in the box, using any convention for paying the ends, have centered score at most
\begin{equation}\label{planeallow}
                 -p x+d q(p)+e_k\qquad(|p|\le D_1 L/h)\,,
\end{equation}
where $d$ is duration and $x$ is moving displacement. For this upper test one may restrict to the box.
\item For duration $l^3/D\le d\le D l^3$ and velocity $y$ with $|y-v|\le D_1 L/h+10/d$, every open link with ends in the box has score at least
\begin{equation}\label{linkallow}
                          -d\psi_m(y)-e_k\,.
\end{equation}
Use only a spatial enlargement to radius $D' Lh^2$ for some fixed $D'$.
\end{enumerate}
The estimates in the tests themselves are deterministic given the rewards. In each test we can require them with any fixed smaller positive multiple of $e_k$.
\end{lemma}
\begin{proof}
Throughout, $M$ and $l_0$ can be increased after fixing all constants including $A$. By \eqref{allowance},
\begin{equation}\label{manyunits}
    b_k/V(l,J)\ge c (L R^k)^{\delta}\,,\qquad
    e_k/b_k=\epsilon L^\delta(1+k)^8\,.
\end{equation}
For the first inequality use separately $L\ge R^k$ and $L<R^k$ and absorb $(1+k)^{10}$ into a small power of $R^k$. In \eqref{smallangle} and Lemma~\ref{onehole} one can take the cube root of the actual length as the first argument and $1+L d^{1/3}/h$ as the second, with constants depending on $D$. Thus smallness of $c_0$ need not depend on $D$.


\step{Upper test}
At a fixed $p$ use the label $m+p$ and duration $t=\lceil D l^3\rceil$ (increase $D$ to at least two). Take the two uniform clippings most favorable for an upper estimate, extending the data as needed. Put the upper clipping aside momentarily. The proof of Lemma~\ref{badstrip} works at height $A_0=C b_k$ with $C$ large, with $I_t$ and its width defined at this height for the law with just the lower floor. Indeed the preferred stations of the original law remain available with the same probability. The free positive mean for every $s\le 2t$ at the original pressure is at most
\[
             S_{m+p,2t}+C t b_k^{1-p_1}\le C' b_k
\]
by the floor comparison of Lemma~\ref{powerlow}, with $p_1=499/100$. Here $p_1$ denotes a moment order, unrelated to the probability in \eqref{height}. The proof of \eqref{preferhull} uses just the ordering and the two probability tests at the ends of the interval, so applies to this enlarged hull as well. For \eqref{preferdisp}, concatenate the original preferred stations to land in the enlarged hull. These are all the uses of the height and the free estimates in the strip proof. In particular the probability test outside the new $I_t$ is for the law with the floor. Restore the upper clipping for \eqref{bandhigh} and the rest of Proposition~\ref{charged}, paying for the removed site and the choice of end conventions by $O(b_k)$. This gives the exponential upper test at height $A_0$.


The enlarged width dominates the ordinary width at $m+p$ and hence $c(l/J)^2$ by \eqref{smallangle}. Its frame differs from our moving frame by at most $C W_{m+p,t}+C t L/h$ over the interval, by \eqref{centerwidth} and the contact bound from \eqref{weakquad}. Thus a polynomial in $L R^k$ of the starting intervals suffices. Use a mesh for $p$ of spacing at most $c e_k/(L h^2)$, with both ends included. The function $q$ is $C L/h$-Lipschitz there by \eqref{weakquad}. This costs another polynomial factor and an arbitrarily small fraction of $e_k$ for small fixed $c$. The exponential estimate with threshold a constant times $e_k/b_k$ gives \eqref{lighttail}.

\step{Lower test for a fixed pair}
Take the least favorable uniform clippings for the lower estimate. In the whole enlarged box the probability of any upper clipping is at most
\[
          C L h^2 l^3 b_k^{-5}\le C L^{-9+5\delta}
                                R^{-3k}(1+k)^{50}\,.
\]
Thus for a prescribed long pair we can use Lemma~\ref{onehole}. It gives an upper bound $C\exp(-c e_k/b_k)$ for failure at an arbitrarily small fraction of $e_k$. If $h\le(LR^k)^{A_0'}$ for a fixed large $A_0'$, this proves the estimate even after a union over all pairs. It remains to consider $L R^k<h^\alpha$, where $\alpha>0$ can be arbitrarily small depending on $A$.


\step{Passing to all pairs}
Use dyadic lengths $s$ from $s_0\asymp h^{.06}$ to $s_1\asymp c(l/J)^3$, with $c>0$ fixed small. For a link of order $s$ use grids of time spacing $s$, moving spacing $\lfloor s^{2/3}\rfloor$, rounded to stations. Include the two adjacent stations to allow avoidance of the prescribed site. From each end go inward to the grid at $s_0$ and ascend these grids to $s_1$. Each step to a grid uses the first time on that grid at distance at least its spacing, and lands at the nearest station to the original chord, avoiding the forbidden site. This takes less than $4s_1$ steps in original time from each end. Choose $c$ so there is still a middle gap of length at least $d/2$. The displacement from speed $v$ across any link to a grid at $s$ is at most $C s^{2/3}$ by $s^{1/3} L/h\le C$. The middle link has ends on the coarsest grid. The number of possible such pairs is polynomial in $LR^k$. The fixed pair bound just proved applies to this link with increased constants. Its deterministic loss differs from $d\psi_m(y)$ by at most $C l/J$ by \eqref{weakquad} and convexity, which bound the change due to time by $Cs_1 (J/l)^2$ and due to space by $C s_1^{2/3}J/l$ in moving coordinates. These errors are $o(e_k)$ as $M\to\infty$ uniformly, by \eqref{manyunits}.


For the other links allocate also for the weight at each grid station a loss
\[
                        T_s=c' e_k (s/h^3)^{.0003}
\]
with $c'$ small. Their sum is at most $e_k/3$. The ratio $T_s/s^{1/3}$ is at least $c L^2(1+k)^{-2}(h^3/s)^{.33}$, so the deterministic losses $O(s^{1/3})$ fit. For $s>s_0$ apply \eqref{oneholeloss} at the scale $s^{1/3}$ with bounded second argument and $\epsilon=.0003$ there. Confinement in each local tube fits the allowed enlargement. We may discard the lower floor when doing so. There are at most $C L h^5 s^{-5/3}$ candidate links to this grid and the same bound on grid stations also at $s_0$, because a station on the preceding grid has only a bounded number of possible next stations. After this union the exponential terms sum to less than the bound in \eqref{lighttail} with a changed constant, by the stated lower bound on $T_s/s^{1/3}$. The remaining sum including the costs of the grid weights is at most
\[
                C L h^5\sum_s s^{-2/3} T_s^{-.9997 p_1}
                       \le C h^{-.01}
\]
for $\alpha$ sufficiently small. Indeed $s_0^{-2/3}\le C h^{-.04}$ and $T_s\ge h^{.9989}$ for large $h$. This is sufficient on our range.


For the two initial connections of length at most $2s_0$ we spend separately $e_k/10$ each. With failure at most $C L h^5 s_0^2 h^{-1.8p_1}$ there are no two sites of original reward below $-h^{.9}$ within $5s_0$ in space and time in the enlarged box. This follows by independence and a union bound. Choose a feasible path avoiding the one prescribed site as in Lemma~\ref{onehole}, using the interiority of these chords for large $h$. By the lower floor this costs at most $C s_0 h^{.9}+C b_k<e_k/10$. Decrease $\alpha$ so all the power errors in $h$ suffice for \eqref{lighttail}. This proves the lemma.
\end{proof}

