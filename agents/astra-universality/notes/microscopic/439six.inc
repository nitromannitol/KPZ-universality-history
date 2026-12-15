
\section{The upper sixth power}\label{sec:six}

Here we show that \eqref{tailpower} with $r=6$ needs no extra pressure test, including for logarithmic sums. We use the multiscale projection argument of \citet[Sections \texttt{sec:strict}, \texttt{sec:one-record}]{YV}. We give the proof in our setting. In particular the estimates do not assume a lower tail bound for the large positive rewards.

\subsection{Working at a fixed volume factor}

For this section only take
\[
              S_t=A_0 t^{1/4}+\max_{h\leq t}b_h
\]
with large fixed $A_0$. The choices of $p_*,K_*$ are made before $A_0$. We establish:
\begin{enumerate}
\item \eqref{lowpower}, \eqref{chargepower} with $\chi=0$, \eqref{widthtrue}, \eqref{ratios}, \eqref{volume}, \eqref{dwidth}, \eqref{grow}.
\item The scale selection of Proposition~\ref{mark} with \emph{no} condition on the size of $S_t/ t^{1/4}$, including the record rules and Corollary~\ref{regular}.
\item The joint test of item 2 of Proposition~\ref{boost} and \eqref{S1}, including the assertion on the three crossing tests in its proof.
\end{enumerate}

\begin{proof}
The proofs up to \eqref{wwfirst} apply since $p>4$, giving a constant independent of large $A_0$ for sufficiently large $t$ depending on $A_0$. Indeed the width argument takes the limit in the far target box at each fixed $t$ and uses \eqref{lowpower} with uniform constants on the hull. For \eqref{badstrip}--\eqref{bandhigh} take the clipping as in Proposition~\ref{powerstrip}. These constants are independent of $A_0$.

For $B=\delta S_t$, $\delta$ small and fixed, the volume factor in \eqref{pastloss} is at most $C\delta^{-6} A_0^{-4}$ at $w_t$. The count in \eqref{walkpower} works with this number replacing $t^{-\chi}$ if it is small enough. In particular for any fixed small $\epsilon_1>0$ we may arrange that except with probability at most $\epsilon_1 u^{-3}$ the total in \eqref{pathpower} is at most
\[
                    \epsilon_1 S_t (u+l+D)\,,
\]
by choosing first $\delta$ and then $A_0$. Thus \eqref{chargepower} holds with $\chi=0$, and the iteration with a fixed diameter bonus gives \eqref{centerwidth}, \eqref{widthtrue} as before. We can take the same comparison constants for all sufficiently large $A_0$. Hence \eqref{ratios}, \eqref{volume} and \eqref{dwidth} hold. For \eqref{grow}, on the sequence used for contradiction $S_s/(A_0 s^{1/4})\to\infty$ by the division into equal blocks. We can therefore take $\delta\to0$ there with $s w_s B^{-6}\to0$. Use for instance $\delta=(s w_s/S_s^6)^{1/12}$. The proof with $q$ fixed and bonus $\sqrt\delta$ now works as in Proposition~\ref{powerstrip}.

For item 2 the needed substitute for negligible artificial cost is
\begin{equation}\label{realheight}
                       \max_{h\leq t} b_h\geq c S_t
\end{equation}
for some $c>0$ depending on $A_0$. If $S_t\le 2 A_0 t^{1/4}$, \eqref{volume} and \eqref{dwidth} give $\Var(U_t(0)/S_t)\ge c_{A_0}>0$. The absolute moments of order $5/2$ are uniformly bounded by items already proved. Thus $\E|U_t(0)|\ge c'_{A_0} S_t$, whereas it is at most $2b_t$. In the other case \eqref{realheight} is immediate.

In the profiles retain only the requirement about shorter scales in \eqref{shortS}, deleting \eqref{negligible}. In Lemma~\ref{postrial} and Lemma~\ref{signs} choose $\tau$ by \eqref{realheight}, so still $\tau\ge c_0t$. In the former proof make $C S_a/s$ smaller than half the right side coefficient of \eqref{realheight}. Use that same coefficient instead of one in \eqref{negwin}. The window test at each $e s$ in the proof of \eqref{nocells} is available by $p>4$ and the order of limits. In counting lists at the end of Lemma~\ref{postrial}, exclude paths of variation greater than $C n$ by working first in cells of width $w_h$ for the slab duration $h$. As in the iteration for \eqref{centerwidth}, use the fixed bonus to pay for the variation, with an extra error probability $O(n^{-3})$ from \eqref{pathpower} for $u=n$. The passage to the narrower cells there costs a fixed factor in variation and an additive $O(n)$ since the two widths are comparable. This factor may depend on $A_0$.


For the list argument in \eqref{Vpositive}, keep the lower truncation $-M$ and also truncate the independent bounds above at $R>1$. Before truncation their upper tail in $s$ units at $z\geq1$ is bounded by $C z^{-3}$ by item 1. The expected maximum number exceeding $z$ on any list of variation at most $n$ is at most $C n z^{-3/2}$. Indeed the time indices and spatial indices of $k$ visits have at most $(Cn/k)^{2k}$ choices, by ordering the times and counting signed spatial differences, allowing both types of bound at each visit. Independence over the distinct slabs gives a summable geometric estimate beyond $C n z^{-3/2}$, using also the first term if $C n z^{-3/2}<1$. Integrating above $R$ bounds the expected total excess per step by $C R^{-1/2}$. Apply the exponential Markov argument to the bounded variables, using the original lower-truncated mean as an upper bound. Send the variation allowance $\lambda$ to zero at fixed $R$ after the two size limits, then $R$ to infinity. This gives \eqref{Vpositive}. Use symmetrization as in Lemma~\ref{powermark}. All remaining profile and selection arguments now work by the same proofs.

Item 3 follows from Proposition~\ref{powerchange} with two details. First $t S_t^{-p}$ still decays by a power, as needed in joining all pairs. Second, in the modified total choose $\epsilon_1$ small enough to pay the diameter term by the bonus and to have failure probability below $1/200$. This choice requires only the constants for the clipped upper estimate at the primed label and the comparison of $w'_t$ with $W'_t$. Neither depends on the retained-time estimates or on $A_0$. Increasing the constant in the high-probability upper bound absorbs the bounded remaining cost per slab. Thus there is no circular choice in taking $A_0$ sufficiently large at the outset.
\end{proof}


\subsection{Strict improvement by projection}

\begin{proposition}\label{strictsix}
Under \eqref{tailpower} with $r=6$, uniformly over the compact label range, for some $\delta_0>0$ at all large $t$,
\begin{equation}\label{strict6}
              W_t S_t^2/t\ge t^{\delta_0}\,,\qquad
                   \max_{h\le t} b_h\ge t^{1/4+\delta_0/8}\,.
\end{equation}
\end{proposition}
\begin{proof}
The second inequality follows from the first by \eqref{dwidth}. Write $V_t=W_t S_t^2/t$. If the first fails, by doubling and \eqref{volume} take $n\to\infty$ with $V_{2^n}=2^{o(n)}$. Mark with $\lambda=1/8$ from a fixed sufficiently large $k_0$ to $n$, and retain with $\gamma=\pi/4$. By $S_{2^n}\ge A_0 2^{n/4}$ and the record count, at least $c n$ indices are retained. By \eqref{S1}, at any retained duration $h$ we have $V_h\le C V_T$ for $T\ge h$. Thus on retained indices $\log_2 V_h$ is within a fixed distance of its running maximum over such indices. This maximum varies by $o(n)$.

Fix a large $K$ and a positive integer $m$. We can choose retained durations
\[
             T>h_1>g_1>h_2>g_2>\cdots>h_m>g_m
\]
all diverging, with $T/h_1,h_i/h_{i+1}\to\infty$, and
\begin{equation}\label{smallflat}
     V_{h_i}\asymp V_{g_i}\asymp V_T\,,\qquad K\le z_i=h_i/g_i\le C_K\,,
\end{equation}
where the comparison constants in the first assertion are independent of $K,m$. Indeed partition the dyadic indices into blocks of a fixed length $L$ much larger than $(1+\log K)/c$, discarding the $o(n)$ blocks in which the running maximum changes integer part. In the remaining blocks there are at least $c n/2$ retained indices altogether. A positive fraction of blocks therefore have two separated by at least $\log_2 K$. Some one integer part contains a diverging number of these blocks, giving the required spacings and also a last block for $T$.

For each $h=h_i,g=g_i,z=z_i$, the near equality of $V$'s and $W_g/S_g\le C W_h/S_h$ yield
\begin{equation}\label{glink}
                           S_h/S_g\le C z^{1/3}\,.
\end{equation}
Use $T/h$ successive slabs of duration $h$ with bins of width $W_h$ on the incoming faces, in moving coordinates in the range $[-D W_T,D W_T]$. In each bin $b$ require a score at least $(D+z^{2/3}c_1) S_h$ between every pair with entrance in the bin and moving displacement bounded by $D W_h$. Use only data within $C_D W_h$ of the moving bin center and in the given slab. This increasing event has probability
\begin{equation}\label{pricedboost}
                          p_b\ge e^{-C_D z}
\end{equation}
for small fixed $c_1>0$ and large $K$ depending on $D$. Indeed in the first and last quarters use item 2 of Proposition~\ref{boost} at $h$ to connect all the required stations to and from chosen stations within one of the bin center in moving position, with positive scores. In the middle half concatenate $z/2$ central connections following that center, by the same test at $g$, each gaining at least $S_g$. Use \eqref{glink}, independence and $W_g\le C W_h$. This construction uses the partition functions directly at prescribed cuts for sums.


For the indicator $I_b$ of this event set
\[
          n_i=\frac{T W_T}{h_i W_{h_i}}\,,\qquad
          Z_i=\frac1{\sqrt{n_i}}\sum_b(I_b/p_b-1)\,,\qquad
          Z=\sum_{i=1}^m z_i^{-2/3} Z_i \,.
\]
Choose $D$ to cover the constants in the three crossing tests for $U_T(0)$ at the original label. For a given bin the covariance with the corresponding summand $I_b/p_b-1$ is exactly the mean gain under conditioning. Couple monotonically and use the same mass inequality as in \eqref{S1}. Thus by \eqref{smallflat}
\[
       \E[U_T(0) Z_i]\ge c z_i^{2/3} S_{h_i}(T/h_i)/\sqrt{n_i}
                  \ge c' z_i^{2/3} S_T\,.
\]
In particular $\|Z\|_2\ge c m$ by the second moment bound. All constants in this lower bound are independent of $K,m$.

\step{A Gaussian upper estimate}
We include the argument of \citet[Lemma \texttt{lem:gauss}]{YV} since the order of limits is important. At each scale the bins can be colored with boundedly many colors giving independent supports per color. Thus $\|Z_i\|_2^2\le C_K$. Fix $i<m$ and write $V=\sum_{j>i}z_j^{-2/3}Z_j$. For a bin $b$ at scale $i$ let $V_b$ contain the terms of $V$ whose enclosing tubes intersect its tube. Every finer bin occurs in at most $C$ of these sums, by the common moving frame, the nested times and the width comparison. By nonnegative covariances,
\[
                 \sum_b\E V_b^2\le C\E V^2\le C\E Z^2\,.
\]
Write $X_b=\sqrt{n_i}V_b$, $\sigma_b^2=\E X_b^2$. Then uniformly in $b$ as the scale ratios tend to infinity,
\begin{equation}\label{condnorm}
             \E[X_b\mid I_b=1]\leq
                         C\sqrt{z_i}\,\sigma_b+o_{m,K}(1)\,.
\end{equation}


Indeed split the enclosing time slab into $M=h_i/h_{i+1}$ consecutive slabs of duration $h_{i+1}$. Their contributions to $X_b$ are independent and centered. For $j>i$ at most $C n_j/(M n_i)$ finer bins occur for scale $j$ in each. By expanding fourth moments within each color, the fourth norm of one contribution summed over all scales and colors is at most $C_{m,K}/\sqrt M$. Consequently $\sigma_b$ stays bounded at fixed $m,K$, and in expectations of $(X_b-u)^+$ one may replace $X_b$ by $\sigma_b$ times a standard normal with error $o_{m,K}(1)$ uniformly in $u$. To see this, smooth the test at scale $\epsilon$ by convolution with a smooth probability density supported in $[-\epsilon,\epsilon]$, making error at most $\epsilon$ and bounding the third derivative by $C/\epsilon^2$. Replace one contribution at a time by an independent normal of identical variance. Taylor expansion through order two costs at most $C_{m,K}\epsilon^{-2}M^{-1/2}$ in total by the norm estimate. Take $\epsilon=M^{-1/8}$. Now bound the conditional expectation by $u+p_b^{-1}\E(X_b-u)^+$ at $u=\sigma_b\sqrt{2\log(e/p_b)}$. Integrating the normal density and using \eqref{pricedboost} proves \eqref{condnorm}.

Terms outside $V_b$ are independent of $I_b$. Thus
\[
       \E[Z_i V]
           =n_i^{-1}\sum_b\E[X_b\mid I_b=1]
           \le C\sqrt{z_i}\,\|Z\|_2+o_{m,K}(1)
\]
by Cauchy--Schwarz and the sum of second moments. Expanding the full square gives
\[
        \|Z\|_2^2\le C_K m+C K^{-1/6}m\|Z\|_2+o_{m,K}(1)\,.
\]
Divide by $m\|Z\|_2$, take $n\to\infty$ first, then $m\to\infty$ with $K$ fixed, and finally $K\to\infty$. This contradicts the lower bound and proves \eqref{strict6}.
\end{proof}

