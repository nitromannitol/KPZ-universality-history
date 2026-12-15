
\section{A change of the preferred start}\label{sec:cancel}

In this section assume field convergence again, so that \emph{both} lines of \eqref{weakquad} hold. In the ordinary departure experiment before any translations take $H=S_T$ and
\[
 i_1=-\lfloor w_0\rfloor,\qquad
 w_0\le j\le 2w_0,\qquad |a-vT|\le w_0,\qquad w_0=w(T).
\]
All constants below are uniform over these choices. Denote the two uncentered scores by $F_1,F_2$ and their centered versions by $M_1,M_2$. Put $i_2=j$. For a row $s$ write $A_{q,s}(x)$ for the uncentered prefix score from $i_q$ to station $x$ there, excluding the reward on row $s$. Thus
\[
               F_q=\bigoplus_x[A_{q,s}(x)+Z_s(x)] .
\]
For a real price $\lambda$ call a station left or right according as its first prefix or its second prefix plus $\lambda$ is larger. Ignore stations with neither prefix and omit the finite set of prices causing a tie at any station with both prefixes finite. Each row has the left stations before the right stations by path ordering. This use of a price requires no absence of ties among paths from one start.

\begin{lemma}\label{bulkdrop}
For some $0<\alpha<1/10$, $B<\infty$ and $p>0$, with probability at least $p$,
\begin{enumerate}
\item $|M_1|\vee |M_2|\le B H$,
\item at row $\lfloor\alpha T\rfloor$, each start has aggregate at most $F_q-H$ on paths of moving displacement at least $w_0/2$ in absolute value up to that row, measured at the row,
\item $D_{\lceil 3T/4\rceil}\le-H$ in \eqref{disjointcost}.
\end{enumerate}
\end{lemma}
\begin{proof}
First obtain item 3 with probability bounded below. Use Lemma~\ref{force} at $h=H$, with moving center zero, central time $T/2$, and cuts on rows nearest to $.01T$ and $.9T$. Take $M_0$ sufficiently large. The needed old estimates have arbitrarily high probability for large $M_0$ and then large $T$. Indeed use Section~\ref{sec:shell} with just one group, extending the environment on either side if necessary. For fixed $M_0$ a union over $O_{M_0}(H^5)$ sites costs $o(1)$ for any occurrence of \eqref{bigsite} exceeded, by \eqref{weakfive}. Lemma~\ref{shortrange} gives the clipped estimates. The unconditional probability of failed estimates in the refilled array is the same as before, so Markov's inequality gives the refill requirement.

Use stations following the original moving positions at the first cut and following the terminal moving position at the second. Require the two prefixes to stay in disjoint moving intervals of radius $w_0/2$ about their starts. If needed decrease the fixed fraction $.01$ in the first cut. The two prefix scores in those intervals are bounded below by $-C H$ with probability at least $9/10$, in centered units. Indeed the unrestricted scores in units of the cube root of their durations are tight by the assumed convergence. In \eqref{fifthcharge} the forbidden diameter in width units grows as the fraction to the power $-2/3$ by \eqref{weakquad}. Choose the fraction small after fixing the tightness bound in those units. This excludes the other paths with an arbitrarily large gap in the same units. For the two suffix scores use tightness alone. Here a reward at a cut can be included at cost $o_{\PP}(H)$. Thus \eqref{anchorzero} holds with probability at least $3/4$ after increasing $M_0$, by also bounding $M_q$ from above and using disjointness of the restricted prefixes. The radius and time requirements of the lemma hold, with $\tau<1/8$. Integrating \eqref{dropD} over the exterior now gives item 3 with a fixed positive probability.

Keep half this probability in reserve. Obtain item 1 by tightness. For item 2 use \eqref{fifthcharge} again at duration $\lfloor\alpha T\rfloor$ at the two starts, and at duration $T$ at the terminal to bound all suffixes. The upper bound on each prefix with the indicated displacement is at most
\[
                    -c\alpha^{-1/3}H+O_{\PP}(\alpha^{1/3}H)
\]
in the original centering, with tightness first at each fixed $\alpha$ and uniform in this order as $\alpha$ decreases. Specifying a station on the cut costs $O(\log T)$ for sums. Thus with $\alpha$ small the total failure probability of items 1 and 2 is less than the reserve. This proves the lemma.
\end{proof}


\subsection{Cancellation at one update}

Write $d_{t,k}$ for the normalized pair score of the first family in Section~\ref{sec:twoarms}. For each $\lambda$ consider the subfamily in which the first arm stays on left stations and the second on right stations up to and including row $t-1$, and the two meet at station $k$ on row $t$. Write $d^\lambda_{t,k}$ for its normalized score. This is indeed a disjoint prefix pair, with two unrestricted continuations from the same station.

\begin{lemma}\label{cancellation}
For some $b_0$ large, $c_0>0$ small and all $b_0\le b\le c_0 H$, except on an event of probability at most $p/4$, the event in Lemma~\ref{bulkdrop} implies the following simultaneously for almost every
\begin{equation}\label{pricerange}
              F_1-F_2-2b\le\lambda\le F_1-F_2-b .
\end{equation}
Some $t,k$ with $\lfloor\alpha T\rfloor<t\le\lceil 3T/4\rceil$ satisfy $d^\lambda_{t,k}\ge-10b$.
\end{lemma}

\begin{proof}
Write $w=\lambda+F_2-F_1$ and express values at a station in exponential coordinates. For sums the two prefix masses are
\[
           U_s(x)=e^{A_{1,s}(x)},\qquad V_s(x)=e^{\lambda+A_{2,s}(x)}.
\]
Put
\[
 L_s=\sum_x (U_s(x)-V_s(x))^+e^{Z_s(x)-F_1},\qquad
 R_s=\sum_x (V_s(x)-U_s(x))^+e^{Z_s(x)-F_1}.
\]
Both decrease weakly, and $L_s-R_s=1-e^w$. Indeed the signed difference propagates by the linear weighted update. At a child $k$ on row $t=s+1$, take the positive and negative masses sent by its parents, that is, the two parts of their differences multiplied by their respective $e^{\eta_{s,x}}$ and summed separately. Multiply the smaller incoming mass by $e^{Z_t(k)-F_1}$ and call the result $C_{t,k}$. Thus
\begin{equation}\label{cancelmass}
                        R_s-R_{s+1}=\sum_k C_{s+1,k}.
\end{equation}
Each surviving positive mass is bounded by the total from the first start along left stations only, by induction in the update. Likewise surviving negative masses use right stations and the second start with its price. Consequently
\begin{equation}\label{cancelbound}
           L_s R_s\le e^{w+D_s},\qquad
                     C_{t,k}^2\le e^{w+d^\lambda_{t,k}} .
\end{equation}
The second estimate multiplies the two incoming masses with continuations, using that the square of their minimum is bounded by the product.

For maxima retain the same $U_s,V_s$. Let $L_s$ be the largest $U_s(x)e^{Z_s(x)-F_1}$ on left stations, and $R_s$ the largest $V_s(x)e^{Z_s(x)-F_1}$ on right stations, with empty maxima zero. For the first start at a left station every realizing prefix stays on left stations, since a better priced prefix at any earlier visit would propagate along it. The corresponding assertion holds on the right. In particular $L_s=1$ since $w<0$, and $R_s$ is nonincreasing. The first inequality of \eqref{cancelbound} still holds. Whenever $R_s>R_{s+1}$ follow one winning right path for $R_s$ to the next station $k$. It must be left there. The first prefix through a left parent gives a strictly larger priced contribution there, with the same continuation. Thus the second bound in \eqref{cancelbound} holds with $C_{s+1,k}=R_s$ for this station.

Set $s_0=\lfloor\alpha T\rfloor$, $s_1=\lceil 3T/4\rceil$. On the event of Lemma~\ref{bulkdrop}, for prices in \eqref{pricerange},
\[
 R_{s_0}\ge e^w-2e^{-H},\qquad
                    R_{s_1}\le 2e^{-H}.
\]
Indeed at $s_0$ the two central windows are disjoint. The sum of the smaller of the two contributions with continuations is at most $2e^{-H}$ for sums. For maxima an optimal second-start path at this row must belong to the right, by the same bound on the first contribution there. At $s_1$ use \eqref{cancelbound} and $L_{s_1}\ge1/2$. Take $c_0<1/10$. For maxima the first drop below $e^{-3b}$ therefore proves the lemma.

For sums we have to rule out many small cancellations. For $l\ge b_0$ the expected number of positions and rows with $d_{t,k}\ge-2l$ is at most $C l^6$. This is Proposition~\ref{nearcount} with $h_N$ comparable to $l$ and at least $2l$ when $2l\le H$ (taking $b_0\ge h_*$), and the bound $C T^2$ otherwise. Thus
\[
      \E\sum_{t,k}\min(e^{-5b}, e^{d_{t,k}/2})
                      \le C b^6 e^{-5b}
\]
by counting first above $-10b$ and then on dyadic bands below. Except with probability at most $p/4$ this sum is below $e^{-3b}$ on increasing $b_0$. On this event some $C_{t,k}>e^{-5b}$ for each price in question by \eqref{cancelmass}, since otherwise the displayed sum bounds the total cancellation by \eqref{cancelbound} and $d^\lambda_{t,k}\le d_{t,k}$. This proves the result.
\end{proof}

