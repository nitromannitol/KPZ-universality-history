
\subsection{Counting each circuit once}

For these rules an exact input criterion is possible if the
sample size is allowed to depend on what we see. Allow arbitrary
finite tolls $H_m\ge0$ and any probabilities $0\le q_m\le 2^{-m-40}$
per label with the same bit construction. Use $p_m=q_m^{4m}$ as before. At the dual origin read
its label. If this is $(m,0)$ check the one indicated square and
record $Y=H_m$ if complete. Record $Y=0$ in every other case.
This experiment reads an almost surely finite number of inputs
with an exponential tail on their number. There is no fixed
bound on that number.

Take the grid points $K_n$ in a fixed positive-area rectangle of
moving coordinates $(x,s)$ with the scalings of the theorem,
and a common terminal $w_n$ at a later rescaled time separated
by a fixed gap. Write $x\sim y$ for lattice neighbors and put
\[
 \Delta_n=\max_{x\sim y,\ x,y\in K_n}
            |T(x,w_n)-T(y,w_n)|.
\]
The same comparison holds with any fixed affine centering.

\begin{theorem}\label{prop:circuit}
At any fixed velocity the following are equivalent.
\begin{enumerate}
\item The fixed-unit directed landscape limit holds.
\item $n^{-1/3}\Delta_n\to0$ in probability.
\item $u^5\PP(Y>u)=u^5\sum_{m:H_m>u}p_m\to0$.
\end{enumerate}
When the test passes the limit is joint with the base rule,
in the same units and with the same limiting field.
\end{theorem}

\begin{proof}
Continuity gives the second assertion from the first, enlarging
the compact for any change of units. For necessity of the third
take $n=\lfloor u^3\rfloor$. Ignore $m>\sqrt u$
since $u^5\sum_{m>\sqrt u}p_m\to0$. Count complete squares with
$H_m>u$ at the remaining sizes, using all lower left corners
in a strictly smaller moving rectangle. The expectation is at
least $c u^5\sum_{m\le\sqrt u:H_m>u}p_m$. Distinct indicators
have nonpositive covariance by the disjointness or incompatibility
of the data. The probability of a positive count is therefore at
least the expectation divided by one plus the expectation, by
Cauchy--Schwarz. At the two ends of the first exit edge of an
optimal path from inside such a square the difference of the
two costs to $w_n$ is exactly the cost of that edge. Both ends
are in $K_n$. Thus a positive count forces $\Delta_n>u$,
proving necessity.

Suppose now that the third assertion holds. Take $u=n^{1/3}$,
$L=\lceil\log(2+u)\rceil$ and $S(t)=\sum_{m:H_m>t}p_m$.
The probability of any complete square of side larger than $L$
enclosing a station of interest is at most
$Cu^5\sum_{m>L}m^2p_m=o(1)$. For the remaining sizes possible
origins lie in a box enlarged by $L$, with $O(u^5)$ sites in
total. Thus the chance of any single toll above $\epsilon u$
is at most $C u^5 S(\epsilon u)\to0$.
The probability a station of interest is inside two distinct
complete squares each of toll above $u/L^2$ is bounded, after
summing over stations, by
\[
           C u^5 L^4 S(u/L^2)^2=o(1).
\]
Indeed each specified side length permits at most $L^2$ origins
per station, and joint probabilities are bounded by products.
Two different squares of the same size enclosing the same station
would meet at a dual vertex and cannot both be complete. Thus at
most $L$ tolls contribute at each station on the remaining event.
Their sum is at most $\epsilon u+u/L$. Let $\epsilon$ tend to
zero in \eqref{walldistance}, using the result on both endpoint
boxes. This proves the first assertion.
\end{proof}

\step{Two ways of overcounting or undercounting}
Even $u^5\PP(T(0,e_1)>u)\to0$ would demand too much for the
landscape limit. Keep the original $q_m$ and change the toll
to $(m p_m)^{-1/5}$. The tail test of
Theorem~\ref{prop:circuit} holds. Indeed the tolls increase,
$p_{m+1}/p_m<1/2$ and the tail starting with the first toll above
$u$ is at most twice the corresponding $p_m$. But for a fixed
primal edge there are $2m$ mutually exclusive placements of a
complete square of size $m$ crossing it. Such a square separates
the two neighbors and forces their distance to be at least $H_m$.
At $u=H_m/2$ the test on this distance fails.

In the other direction, independently randomizing the radius of
the escape test with an exponential tail still misses the original
obstruction \eqref{tolls}. For fixed radius $k$ put $b=(2k+1)^2$.
If the escape cost exceeds $u>4b$, deleting crossings of toll
above $u/(2b)$ must prevent escape. The even-degree argument
gives a complete square of side at most $2k+2$ inside the
enlarged box. Hence
\[
 u^5\PP(E_k^- >u)
     \le C(1+k)^2 b^5\sum_{m\le 2k+2}p_m H_m^5
     \le C'(1+k)^{17}.
\]
The bound also holds for $u\le 4b$ by increasing the constant.
At any fixed $k$ the left side vanishes eventually. Dominated
convergence now proves the claim. The stopping rule defining $Y$
uses the input itself to decide where to look.
