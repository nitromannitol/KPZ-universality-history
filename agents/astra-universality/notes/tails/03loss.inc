
\section{Large negative rewards}\label{sec:loss}
We prove a lower estimate from a trial of fixed positive probability. For the scale $s=\eps a$ below it is useful that the constant in the exponential bound is independent of the fixed choice of $\eps$.

\begin{lemma}\label{lower}
Fix $0<\eps\leq1$, $s=\eps a$, $B\geq1$, $\beta>0$. Take a deterministic feasible pair at duration $h\leq T$, $h\geq1$. Suppose with probability at least $\beta$ its score is at least $-B s$ and every prefix score from its start and suffix score to its end is at most $B s$. Then there is a tube of radius $C_{\eps,B,\beta} a^2$ about the line of speed $v$ from the start in which the score $K^{\rm in}$ satisfies
\begin{equation}\label{neglaw}
 (K^{\rm in})_-\leq s X+E\,,\qquad
 \PP(X>z)\leq C_{B,\beta} e^{-c_{B,\beta} z}\,,\qquad
 \E E\leq C_{\eps,B,\beta} a^{1-\nu}
\end{equation}
for nonnegative $X,E$ and $\nu=(\sigma-1)/8$. The assertions hold for $z\geq1$ and $T$ sufficiently large depending on the displayed parameters.
\end{lemma}

\subsection{The lower tail with a floor}
Work in the reachable graph of the pair, translated to start at zero. Split each paid vertex into two joined by its reward edge, putting the deterministic terms $-P(m)$ and $m-P(m)$ on the two possible jumps. A path begins and ends just after a reward edge, paying arrivals. We first modify the rewards. Let
\begin{equation*}
 k_*=\left\lceil\frac{6}{\sigma-1}\right\rceil\,,\qquad L=\lceil a^{1+\nu}\rceil\,,\qquad
 \phi([r,x])=\frac{s}{100 k_*^2}\min\left(1,\frac{(|x-vr|-C_0a^2)_+}{L}\right)\,.
\end{equation*}
Use the weight
\begin{equation*}
  \widetilde\eta_z=\max(-s,\min(\eta_z,\xi s))-\phi(z)
\end{equation*}
at each paid site $z$, where $0<\xi<1$ is a small fixed constant to be specified. The ramp in the cost confines paths while permitting a change of one station along a short run. Write $F$ for the resulting centered score and $f$ for the modified additive weight of a segment, including deterministic terms.

With probability at least $\beta/2$ there is a path law $\mu$ from the start to the end with
\begin{equation}\label{seg}
 \mu\{\pi:\pi\text{ contains }\gamma\}\leq e^{B_1 s+f(\gamma)}
\end{equation}
for every segment $\gamma$, with $B_1=3B+5$. For a maximum require a point mass. Indeed Lemmas~\ref{window} and~\ref{upper} bound the unrestricted score for leaving $|x-vr|\leq C_0a^2$ above by $-(B+1)s$ except with probability at most $\beta/4$ if $C_0$ is large. The ceiling changes no reward in this tube except with probability $o(1)$ by \eqref{tails} and $T a^2\leq a^5$. Use the maximizing path or Gibbs law restricted to this tube in the original environment, before raising the floor. The restricted score is at least $-Bs-1$ on the remaining trial. The bound \eqref{seg} follows by multiplying the two outer weights and the segment weight and dividing by the total. Just before a reward edge the prefix ends with one of at most two deterministic jumps. A suffix can be extended backwards over a deterministic jump. These changes in the two bounds are $O(1)$. Raising the floor only increases the right hand side for segments used by this law.

We recall the negative-band argument of \citet[proof of the estimate labelled \texttt{pc:bk}]{U}. For a vertex $x$ of the split graph let $D(x)$ be minus the score of all prefixes to it. Its forward increases along an edge are at most $2s$ for large $T$, by the lower bound on edge weights. Suppose $F<-k(B_1+12)s$. Put $J=(B_1+12)s$. In every band $[jJ,(j+1)J)$, $0\leq j<k$, each path has a segment entirely in the band whose endpoints $x,y$ have $D(y)-D(x)\geq(B_1+6)s$. Stop at the first level at least $(j+1)J-3s$ and go back to the last value below $jJ+3s$. The two-unit bound on increases ensures both endpoints lie in the band.

The edges with both ends in this band alone certify failure of \eqref{seg}. Indeed for each such pair the sum of the exponential weights of the segments in the band is at most $\exp(D(x)-D(y))$ for the polymer, by prepending all prefixes to $x$. For a maximum each individual exponential has this bound. These segment weights do not change on modifying other coordinates. Summing \eqref{seg} over the pairs and segments in the polymer case would give total probability at most $C T^4 e^{-6s}<1$, and a point mass fails the bound in the maximum case. The sets of random edges for the $k$ bands are disjoint. The failure is decreasing and open in the effective rewards by compactness of the finite probability simplex, using the closed subset of point masses when required. The product inequality in Section~\ref{sec:strip} applies. In detail, use the worst completion for failure, setting unobserved rewards at their possible upper endpoints. Certificates persist under sufficiently close approximation since failure is open, using binary quantiles rounded up for the other coordinates. It follows that
\begin{equation}\label{floor}
 \PP(F<-k(B_1+12)s)\leq(1-\beta/2)^k\qquad(k\geq1)\,.
\end{equation}


\subsection{Confinement and straight runs}
For the rest of the proof let $\mu$ denote the maximizing point mass with a fixed tie order, or the Gibbs law, in the modified environment on the full graph. Write $\mu(g)$ for a path average and put
\begin{equation*}
 D_\pi=\sum_{z\in\pi}(-s-\eta_z)_+\,,\qquad D=\mu(D_\pi)
\end{equation*}
over paid sites. We will show
\begin{equation}\label{err}
 \E D\leq C_{\eps,B,\beta} a^{1-\nu}\,.
\end{equation}

Put $P_0=100\sigma/(\sigma-1)$. The following estimates through the bound with a bonus for straight steps hold jointly except on an event of probability at most $C_{\eps,B,\beta}a^{-P_0}$. The positive rewards with ceiling $\xi s$ on every path from the start have sum at most $C(T+a\log a)$. To see this, apply \eqref{count} at dyadic $u\geq1$ up to $a$ with allowance $C(Tu^{-5/2}+\log a)$, and sum the weighted counts. By \eqref{floor}, $F\geq-C_{\eps,B,\beta} a\log a$. Consequently
\begin{equation}\label{conf}
 \mu\{\exists [r,x]\in\pi: |x-vr|>C_1 a^2\}\leq e^{-a^2}
\end{equation}
for $C_1$ sufficiently large depending on $\eps,B,\beta$. Each such path would pay $s/(100 k_*^2)$ at least $(C_1-C_0-1)a^2$ times since a step changes the moving coordinate by at most one. This can dominate the positive bound, the deterministic terms, $T\log2$ and $2a^2$, using $T\leq a^3$. In particular there is a deterministic path inside this enlarged tube, since there is a positive probability trial in the inner one.

We also impose the following bounds simultaneously on all axial stretches of at most $4k_*L$ sites in and within $4k_*L$ sites of the reachable graph. Put $u_0=\E\eta$ and $Y_z=\max(-s,\min(\eta_z,\xi s))$. For each such stretch $I'$,
\begin{equation}\label{axial}
 \sum_{z\in I'}(Y_z-u_0)\leq s/(100 k_*)\,,\qquad
 \sum_{z\in I'}(Y_z-u_0)\geq -s/(100 k_*)
 \quad\text{if every $\eta_z$ on $I'$ is at least $-\xi s$}\,.
\end{equation}
The upper estimate is unconditional on the stretch. For the lower one raise the floor temporarily to $-\xi s$. In both estimates the difference of the means per site is $O_\xi(s^{1-\sigma})$ and the variances are at most $C s^{2-\sigma}$, by the finite $\sigma$-moment. Take $A=1000 k_*(P_0+20)$, $\xi=(\sigma-1)/(100 A)$ and $\theta=A\log(a)/s$. For the respective signs the centered summand $Y$ has upper bound $2\xi s$. The bound $e^x\leq1+x+x^2 e^{x_+}$ gives
\begin{equation*}
  \log\E e^{\theta Y}\leq C\theta^2 s^{2-\sigma} a^{2A\xi}\,,\qquad
  L\theta^2 s^{2-\sigma} a^{2A\xi}=o(1)\,.
\end{equation*}
Indeed $1+\nu-\sigma+2A\xi<0$. Since $Ls^{1-\sigma}=o(s)$ the failure probability is at most $C a^{-P_0-20}$ per stretch, enough for the polynomial number $O((T+L)^4)$ of tests.

Let $N(\pi)$ count the sites in maximal runs of at least $L$ successive identical steps, counting the arrival site of each step. In each such run mark consecutive disjoint groups of $L$ steps starting at its beginning. If $J(\pi)$ groups result then $N(\pi)\leq2LJ(\pi)$. In the environment with just the ceiling $\xi s$ the centered sum on each group is at most $-g L$ with a fixed $g>0$ by \eqref{contact}, \eqref{axial} and $s=o(L)$. The centered scores of all complementary intervals in this environment are bounded above by $C a\log a$ with the same exceptional probability order, by the exponential part of Lemma~\ref{upper} and a union over at most $C(T+1)^2$ initial sites. For specified $j$ groups, their cut times, positions and directions, aggregate the complementary pieces freely. Counting the possible data costs $C(j+1)\log(2T)$. Summing over $j$ and using $a\log a=o(L)$ shows that the centered score with ceiling alone and with bonus $g L J(\pi)/2$ inside the aggregation is at most $C a\log a$.

Evaluate this score on the law $\mu$. Relative to the modified environment the additive change is at least $g L J(\pi)/2-D_\pi$. For the polymer use $\log\mu(e^f)\geq\mu(f)$ for the actual change $f$. Thus $F+g L\mu(J)/2-D\leq C a\log a$. On the exceptional event use $N\leq T$ and on its complement use the lower bound on $F$. We obtain
\begin{equation}\label{runs}
 \E\mu(N)\leq C_{\eps,B,\beta}(a\log a+\E D)\,.
\end{equation}


\subsection{Disjoint replacements near a site}
On a path let a site be exceptional if it is within $k_* L$ steps of either end or within $k_* L$ steps of a run of at least $L$ identical steps. Their total number is at most $C_{k_*}(L+N+1)$ since there are at most $N/L$ such runs. For each site $z$ the $\mu$-mass of paths through it on which it is exceptional is nondecreasing in its reward with all other rewards fixed. The relative weights of paths using that site do not change among themselves. The fixed tie order gives the same assertion for a maximum. The mean of the product of the excess and this mass is at most the product of their means by the product inequality for oppositely monotone variables \citep[Theorem 6.3]{Her}. Thus the total contribution from these sites to $\E D$ is bounded by
\begin{equation}\label{runsloss}
 C_{\eps,B,\beta}s^{1-\sigma}(L+1+a\log a+\E D)
\end{equation}
by \eqref{runs} and the finite $\sigma$-moment.

For each other paid site $z$ we give $k_*$ possible replacements of a piece of path. Use the original lattice axes $e_1,e_2$. For $1\leq j\leq k_*$ go back from $z$ until the $j$th horizontal step has been undone, and go forward to the end of the $j$th vertical step after $z$. Each search takes at most $k_* L$ steps since each $L$ consecutive steps in the search range contain both types. Relative to $z$ the two sites found have coordinates $(-j,-d)$ and $(k,j)$ with $d,k\geq0$. Replace the word between them by all vertical steps and then all horizontal steps. Its new interior lies in
\begin{equation*}
 S_j(z)=\{z+(-j,l):-k_*L\leq l\leq j\}
       \ \cup\ \{z+(l,j):-j\leq l\leq k_* L\}\,.
\end{equation*}
The sets for different $j$ are disjoint, deterministic and exclude $z$. Indeed the vertical part for a larger $j$ is strictly to the left of the earlier horizontal part, and the new horizontal part strictly above the earlier vertical part.

\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=.55cm,y=.44cm,>=Stealth]
\draw[gray!40] (-4,-5) grid (6,4);
\draw[black,very thick,->] (-3,-5)--(-2,-5)--(-2,-2)--(-1,-2)--(-1,0)--(0,0)--(2,0)--(2,1)--(3,1)--(3,2)--(5,2)--(5,3);
\foreach \i/\j/\k in {1/0/2,2/-2/3,3/-5/5}{
 \draw[blue!70!black,thick,dashed,->] (-\i,\j)--(-\i,\i)--(\k,\i);
 \draw[fill=white] (-\i,\j) circle(2pt) (\k,\i) circle(2pt);
}
\fill (0,0) circle(3pt);
\node[below] at (0,0) {$z$};
\end{tikzpicture}
\caption{The first three replacements of a path through $z$. The dashed pieces avoid $z$ in disjoint sets of sites, each reached by changing only a short word of steps.}
\end{figure}

Suppose $\eta_z<-s$ and one $S_j(z)$ has no reward below $-\xi s$. On \eqref{axial} this replacement increases the modified score by at least $s/2$. Indeed the old interior without $z$ splits into at most $4j+2$ axial stretches by isolating the $j$ horizontal and $j$ vertical steps used in the two searches. The new interior uses at most two stretches. Thus the loss relative to exchanging their mean rewards is at most $(4j+4)s/(100 k_*)$. Replacing $-s$ by $u_0$ gains $s+u_0$. The two paths differ by at most $j$ stations at each time, so the total change in $\phi$ costs at most $2 k_* L j s/(100 k_*^2 L)$. With $z$ and the old word on both sides specified, the replacement is injective. The number of old words over all searches is bounded by $C_{k_*}(1+L)^{2k_*+2}$ by specifying lengths and the positions of the two groups of distinguished steps. The $\mu$-mass of the indicated paths is therefore zero for maxima and at most $C_{k_*}(1+L)^{2k_*+2}e^{-s/2}$ for polymers.

The event that every $S_j(z)$ contains a reward below $-\xi s$ is independent of $\eta_z$ and has probability at most $(C_{k_*,\xi} L s^{-\sigma})^{k_*}$. On \eqref{conf} it suffices to count sites in the enlarged tube, at most $C_{\eps,B,\beta} T a^2$ sites. Dropping the path probabilities here gives expected excess at most
\begin{equation}\label{manyflags}
 C_{\eps,B,\beta}T a^2 (L s^{-\sigma})^{k_*}s^{1-\sigma}
       \leq C_{\eps,B,\beta}a^{5-7 k_*(\sigma-1)/8+1-\sigma}
       \leq C_{\eps,B,\beta}\,.
\end{equation}
The errors from the preceding exponentially small masses are negligible since the sum of all excesses in the graph has $\sigma$-norm at most $C(T+1)^2$. This norm and H\"older's inequality also bound the contribution of the earlier event of probability $O_{\eps,B,\beta}(a^{-P_0})$ by $O_{\eps,B,\beta}(a^{-94})$. Combining \eqref{runsloss} and \eqref{manyflags}, absorb the term with $\E D$ in \eqref{runsloss} and use $s^{1-\sigma}L=O_\eps(a^{1-7\nu})$. This proves \eqref{err}.

On \eqref{conf} restrict $\mu$ to the paths in that tube and normalize. Its mass before normalization is at least $1/2$, so the original score in the tube is at least $F-\log2-2D$ by the conditional exponential mean inequality. For a maximum the chosen path itself gives this bound. On failure of \eqref{conf} use a deterministic path in the tube, of negative part bounded in $\sigma$-norm by $C(T+1)$. Its contribution in expectation is $O_{\eps,B,\beta}(a^{-97})$. Equations \eqref{floor} and \eqref{err} now give \eqref{neglaw}, completing the proof of Lemma~\ref{lower}.
