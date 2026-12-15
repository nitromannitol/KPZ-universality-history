
\section{A finite interval with room to clip}\label{sec:finitepower}

Return to \eqref{tailpower}, \eqref{betareg} and the artificial term $t^\beta$ with coefficient one. All scales and labels are computed for the \emph{original} law. We will run the matrix proof with one clipped law at each large size, retaining the original centering, and quantify the error in returning to the actual law. This will also let us localize the condition on the label.

Suppose for a fixed $c_0>0$ and $\epsilon_0>0$, $\beta+\epsilon_0<1/3$, that up to a horizon $H$ we have
\begin{equation}\label{room}
                  S_l\ge c_0 l^{\beta+\epsilon_0}\qquad(1\le l\le H)\,.
\end{equation}
In this section $H$ may be infinite. We can decrease either constant. All estimates will be uniform with these constants fixed, including when the label varies. Either of the following conditions at one label suffices for $H=\infty$.
\begin{enumerate}
\item $r\ge6$, by Proposition~\ref{strictsix} after choosing $\beta$ sufficiently close to $1/4$ from above.
\item For some $1\le\sigma<r-4$,
\begin{equation}\label{symmpower}
             P(m+h)+P(m-h)-2P(m)\ge c h^{1+\sigma}
                        \qquad(0<h\le c)\,.
\end{equation}
Indeed by \eqref{oneq}, \eqref{aglob} and $a_t\ge c/S_t$ from \eqref{dwidth} we have $t\le C S_t^{2+\sigma}$. Choose $\beta$ also below $1/(2+\sigma)$, decreasing $\sigma$ only if the hypothesis permits. Here one can use item 1 if $r\ge6$, so in item 2 we need only $\sigma<2$, for which $1/p<1/(2+\sigma)$.
\end{enumerate}
Neither \eqref{room} nor a test on a stationary row will be needed in the statement of the result.

\subsection{A neighborhood at a retained scale}

If $t\le H$ is large and retained and $|m'-m|\le D a_t$, then \eqref{room} holds at $m'$ up to $t^{1+\epsilon_1}$ with changed constants, for some fixed $\epsilon_1>0$. In fact for $1\le l\le t$ one has
\begin{equation}\label{allsmaller}
                     S'_l\asymp_D S_l\,.
\end{equation}
The upper bound follows by evaluating the original preferred displacements at $m'$, as in \eqref{movetilt}, using $a_t\le C a_l$, \eqref{qtop} and $(l/t)S_t\le C S_l$. For the other direction first take $l\le c_D t$ so that $D a_t\le\epsilon a_l$, by \eqref{pastpower} and the comparisons following it, with arbitrarily small fixed $\epsilon$. At each $j\le l$ the new preferred displacement $y$ obeys $|y-vj|\le C W_l$. Indeed the expected centered score at $m'$ is at least $-C S_l$ with an absolute constant, by the just proved argument using \eqref{oneq} at $l$. Hence
\[
       j\psi_m(y/j)\le C S_l+\epsilon a_l |y-vj|\,.
\]
The dilation bound for the sublevel at depth $S_l/l$ yields $|y-vj|\le W_l(1+j\psi_m(y/j)/S_l)$, so the claimed bound follows by absorption. Changing back costs at most $C\epsilon S_l$ in the upper bound for the negative part since $q\ge0$. Thus $S'_l\ge S_l/2$. Bounded lengths have the comparison by the artificial term and bounded means. The rest of \eqref{allsmaller} follows by doubling. Above $t$ use monotonicity and $(1+\epsilon_1)(\beta+\epsilon_0/2)<\beta+\epsilon_0$.


\subsection{One clipped law across a range}

Choose a small fixed $\tau>0$, then $0<\omega\ll\tau$. At a large size $n$ put
\begin{equation}\label{cliplaw}
        n^{-2\tau}S_n\le B\le n^{-\tau}S_n\,,\qquad
        \eta^{[B]}=(-B)\vee(\eta\wedge B)\,.
\end{equation}
We always subtract the same plane as on the original law and use original scales. Write $K^{[B]},U^{[B]}$ for scores with these rewards. In the next lemma the size $n$ need only have \eqref{room} through $n$. Estimates using a retained time assume that it was selected with $k\ge2k_0$ as before. Use fixed parameters of retention, allowing finitely many choices.

\begin{lemma}\label{working}
On durations $h$ in $[n^{1-\omega},n^{1+\omega}]$ the following estimates hold, allowing fixed constant factors in the range.
\begin{enumerate}
\item At the original label, and also at labels $m'=m+z$ with $|z|\le D a_t$ at a retained $t$ in this range, we have \eqref{charge} for clipped scores, in the corresponding original units. For $s\ge S'_h$ and a fixed feasible pair with $\PP(K'_h(y)\ge -s)\ge p_0>0$, \eqref{pointtail} holds for the clipped score at that threshold. We have
\begin{equation}\label{shortmom}
          \big\|U_h'^{[B]}(0)-U'_h(0)\big\|_2
                       \le C n^{-c} S'_h
\end{equation}
with $c>0$ independent of sufficiently small $\omega$.
\item Item 2 of Proposition~\ref{boost}, Lemma~\ref{allcuts} and Proposition~\ref{bigbox} hold for the clipped scores in the original units. In the last assertion require $Jt$ to be within the upper end of the range up to fixed factors.
\end{enumerate}
\end{lemma}
\begin{proof}
By \eqref{change}, doubling and \eqref{ratios} the primed heights and widths in this range differ from $S_n,W_n$ by factors between $c_D n^{-3\omega}$ and $C_D n^{3\omega}$. This includes the unprimed case. In particular
\begin{equation}\label{budgetB}
       B/S'_h+ n^{1+\omega} B^{-p}
                      +n^{1+\omega} W'_h B^{-r}
             \le C_D n^{-c}
\end{equation}
also in the unprimed units, for some $c=c(\tau)>0$. Use $W_n\le C S_n^2$ and choose $2r\tau<\min(\beta(r-2)-1,\beta p-1)\min(1,r/p)/4$, then $\omega<\tau/100$.

For the upper test of Lemma~\ref{badstrip}, the floor increases each tested maximum by at most $o(S'_h)$ in first norm by the proof of Lemma~\ref{powerlow}. The family of paths here is fixed by the displacement and confinement restrictions of each test. Omit a test if the family is empty. Thus \eqref{tests} holds in the clipped law with the positive threshold doubled and the magnitude of the negative one halved, starting with half the allowed error. To keep the numerical slack in the proof of Proposition~\ref{charged}, one may instead use changes of at most $H/10^4$ in this step, with $H$ as in that proof. The segments in the bands for logarithmic sums have gain at least $H/4-O(\log h)$ and the upward overshoot at most $H/16$ on the backward sample with conditional probability at least $1/2$. In the crossing calculation take $0.9H$ as the loss per completed piece and the threshold for a positive first charge, keeping $2H$ as its unit. These margins give \eqref{charge}.


Consider a successful original pair. Outside probability less than $p_0/8$ it retains score at least $-s-1$ using only paths with moving diameter at most $C_{p_0} (s/S'_h) W'_h$, by \eqref{chargepower}. Apply \eqref{pathpower} at the ceiling $B$ with $u=1$ to that path family, using \eqref{budgetB}. The loss is at most $C_{p_0} B s/S'_h=o(s)$ with probability tending to one. Raising the floor can only increase the result. Hence there is a clipped trial at $-2s$ with probability at least $p_0/2$. Use the upper test for prefixes and suffixes and Lemma~\ref{lowergraph}, since the jumps of the negative prefix are at most $B+C$. This proves the asserted lower estimate.

For \eqref{shortmom}, the upper clipping alone costs at most $C B$ off an exceptional event of probability $O(n^{-c})$ if in \eqref{pathpower} all relevant diameters are bounded. More precisely use $L=n^{c'}$ instead, with small $c'>0$. Outside probability $O(n^{-c''})$ for some $c''>0$ the original free trial is above $-L S'_h$, all paths outside moving radius $C L W'_h$ contribute below $-2L S'_h$ in aggregate, and the upper clipping costs at most $C' L B$ on the remaining paths. Use \eqref{lowpower}, \eqref{chargepower} and \eqref{pathpower} at $u=L$, paying for the final station entropy. The increase from the floor alone has first norm at most $C h B^{1-p}$ by \eqref{roughfloor}. Squeeze between these one-sided changes. Both the original and clipped free values have bounded $5/2$ moments in $S'_h$ units by the tail bounds, so H\"older on this exceptional event and Markov's inequality on the floor gain prove \eqref{shortmom}, using $c'$ below half the exponent in \eqref{budgetB}.


The positive test on all pairs in one strip at the original label was proved in Proposition~\ref{powerchange}. The probability of any upper clipping there tends to zero by \eqref{budgetB}. For Lemma~\ref{allcuts}, we also need lower estimates on the shorter hull links down to length $l=1$. They hold at threshold $C(S_l+B)$:
\begin{equation}\label{clippedlink}
     \PP\{K_l^{[B]}(y)<-u(S_l+B)\}\le C e^{-cu}
                \qquad (y\text{ in the hull of }I_l,\ u\ge1)\,.
\end{equation}
Indeed before clipping choose the joint success and prefix and suffix tests at threshold $C S_l$ as in Lemma~\ref{powerlow}. Confine to a fixed multiple of $W_l$ on the successful pair with a loss of at most one in score, by \eqref{chargepower}. Since $W_l\le C W_h$ for $l\le h$ by \eqref{ratios}, there is no upper clipping in this tube with probability tending uniformly to one by \eqref{budgetB}. The floor effect on the tested suprema is $o(B)$ in first norm. Now apply Lemma~\ref{lowergraph} using $C(S_l+B)$ also for the jumps. Increase constants at bounded durations by the simple deterministic bound with the floor.


Use the dyadic chains of Proposition~\ref{boost} and Lemma~\ref{allcuts} starting at one. In original units allow each link of length $l$ a loss
\[
                 C z \log^2(2+t/l)(S_l+B)\,.
\]
The chains use boundedly many choices in the middle slab between prescribed time faces, covered by \eqref{anycost} and item 1. For the links there are polynomially many tests in $1+t/l$ including first links. Their probabilities sum by \eqref{clippedlink}. The total loss in $S_t$ units is $O(z)$ by \eqref{geosum} down to one and $B\log^4 t=o(S_t)$. Each grid step has moving displacement $O(W_l)$, and again confinement can be imposed on the combined pairs at once by \eqref{charge} in item 1. This proves Lemma~\ref{allcuts}.

For Lemma~\ref{longpair}, the convex dual estimate \eqref{dualg} remains on the original law, including the centering. Its consequence for the mean at $p_0=F'(x/j)$ gives the same upper bound on the original expected negative part, using \eqref{chargepower} at that label. Apply item 1 with $s$ there equal to a sufficiently large multiple of $j^{1-\eta} S_t$, which dominates the new height by \eqref{movetilt}, and use Markov's inequality on the original loss for the probability hypothesis. This proves \eqref{chordtail} for the clipped rule. The covering in Proposition~\ref{bigbox} now gives both estimates since the primed upper tests use only durations of order $Jt$.
\end{proof}

