
\section{The shape and equivalent normalizations}\label{sec:units}
We give the conversion to the two scales in \citet[Theorem with label \texttt{tails:canon}]{U}. We also record the joint limit with actual stationary differences at prescribed times. The proofs through Section 14 are for the implications under the stated hypotheses. The application in Section~\ref{sec:both} is conditional.

\subsection{Two definitions of the pressure}
For rational $x\in[0,1]$ let $f(x)$ be the limit of $\E G_h(hx)/h$ along multiples of its denominator. The limit exists and equals the supremum by superadditivity, using \eqref{count} and the trial along a deterministic path. Concatenation gives concavity on the rationals, hence a unique continuous extension to $(0,1)$. At the ends $f(0)=f(1)=\E\eta$. We have
\begin{equation}\label{shape}
 P(l)=\max_{x\in[0,1]}\{f(x)+lx\}\,,\qquad
 f(x)=\inf_{l\in\R}\{P(l)-lx\}\quad(0<x<1)\,.
\end{equation}
In fact the first identity and continuity up to the ends hold under \eqref{tails} without the row hypotheses.

To verify this, first clip $\eta$ to $[-R,R]$. For the clipped scores, replacing one independent layer changes the answer by at most $2R$. Thus the mean maximum of the upward deviations at the $h+1$ possible ends, including zero in the maximum, is $O(R\sqrt{h\log(2h)})$ by integration of the bounded differences inequality \citep[Theorem 1]{War}. This and the $\log(h+1)$ cost of replacing the aggregation by the largest score prove the first identity for the clipped law with a supremum over rational $x$. At a rational $x$ near an end use the same bound on each deterministic path. There are at most $e^{h e(x)}$ paths, where $e(x)=-x\log x-(1-x)\log(1-x)$ by the binomial formula. The excess over the clipped mean per step is at most $C R\sqrt{e(x)}+e(x)$ in the limit in $h$. This gives continuity.

The following errors vanish uniformly in $x,l$ on removing the cutoffs. Restoring the positive tail costs at most $C\int_R^\infty\sqrt{\PP(\eta>u)}\dd u$ per step by \eqref{count}. Restoring the negative tail costs at most $\E(-R-\eta)_+$ per step. Indeed use the optimizer with fixed tie order or the Gibbs measure for the floored score as a trial. The mass visiting one site is nondecreasing in its reward and the removed excess nonincreasing. Proceed as in \eqref{runsloss}, summing the expected masses on each layer to one. This applies to fixed and free ends. Passage to the limit proves the first identity with the maximum on the closed interval. A supporting line at each interior point now gives the second.

For nonconstant $\eta$ the first inequality of \eqref{contact} is automatic at every finite $m$. Indeed at duration $h$ end at station one. The two paths with change of station at the first and last step have disjoint interiors. The gain in mean over one path from taking the better is half the first absolute moment of the difference of two independent sums of $h-1$ rewards. It tends to infinity. To see this take the independent symmetric differences first and condition on their magnitudes. With probability tending to one at least $c h$ have magnitude greater than a fixed $c>0$. The conditional sum of independent random signs times these magnitudes, including all differences, has second moment the sum of their squares and fourth moment at most three times the square of its second moment. H\"older's inequality gives conditional first absolute moment at least the square root of the second moment divided by $\sqrt 3$. The gain pays $|m|$ for large $h$. Reflect for the other axis and use \eqref{press}. Thus the condition $q\geq0$ at $v$ means exactly that $-m$ is a supporting slope of $f$ there, by \eqref{shape} and a supporting line of $P$ of slope $v$.

\subsection{Units from a running maximum and the row}
Let
\begin{align*}
 d_*&=\E(\DL(0,0,0,1))_-\,,&
 A_T&=(1+b_T^*)/d_*\,,\\
 V(k)&=\Var(H_0(k)-H_0(0))\,,&
 C_T&=\min\{k\geq1: V(k)\geq 2A_T^2\}\,.
\end{align*}
The constant $d_*$ is finite and positive. Indeed by \citet[Lemma 4.1]{CLT} the expected supremum with an independent variance-two Brownian input is zero and the point scores are integrable. The expectation strictly increases from the start zero alone on adding start one, since conditionally on the two scores the extra input has unbounded upper support. Write $\Psi(x)=P(m)-mx-f(x)$.

\begin{corollary}\label{canon}
Under Theorem~\ref{row} we have
\begin{equation}\label{canonheight}
 b_T\sim b_T^*\sim d_* h_T\,,\qquad A_T\sim h_T\,,\qquad C_T\sim w_T\,.
\end{equation}
The field limits in Theorem~\ref{row} hold in units $T,C_T,A_T$, and locally uniformly in $x\in\R$,
\begin{equation}\label{quad}
 \frac T{h_T}q(x h_T/w_T)\to x^2/4\,,\qquad
 \frac T{h_T}\Psi(v+x w_T/T)\to x^2\,.
\end{equation}
Moreover, locally uniformly in $x$ as $b\downarrow0$,
\begin{equation*}
 q(bx)/q(b)\to x^2\,,\qquad \Psi(v+bx)/\Psi(v+b)\to x^2\,.
\end{equation*}
For $k\to\infty$ we have $V(\lfloor u k\rfloor)/V(k)\to u$ locally uniformly in $u\geq0$. The limits in \eqref{ratios} are locally uniform in $u>0$. If $\E\eta^2<\infty$, these assertions also hold with $V$ computed for the departure potential $H^{\rm dep}_s(i)=H_s(i)+\eta_{[s,i]}$.
\end{corollary}
\begin{proof}
For each sequence $l/T\to u>0$, the minimizing station $c_l$ stays in a bounded moving interval in units $w_T$ by \eqref{pbd}, Proposition~\ref{squares} and \eqref{rel}. Pass to a subsequence on which $(c_l-vl)/w_T\to x$. By the fixed-pair convergence and the uniform integrability in Proposition~\ref{pairs},
\begin{equation*}
 b_l/h_T\longrightarrow
 \E\big(u^{1/3}\DL(0,0,0,1)-x^2/u\big)_-\,.
\end{equation*}
This is minimized at zero. Comparing with the nearest station to $vl$ gives $b_l/h_T\to d_* u^{1/3}$ on every such sequence. For $l/T\to0$ use \eqref{scale}. This proves the first two assertions of \eqref{canonheight}, by taking a maximizing $l\leq T$, and proves the local uniformity of the first ratio in \eqref{ratios}.

The row convergence and bounded $p$th moments give $V(\lfloor u w_T\rfloor)/(2 h_T^2)\to u$ locally uniformly for $u\geq0$, by testing along converging arguments. Thus the first crossing $C_T$ is asymptotic to $w_T$, with no monotonicity needed of $V$. The sequence $C_T$ is nondecreasing and unbounded, and $C_{T+1}/C_T\to1$. Indeed the height threshold ratio tends to one and the same crossing proof works for $C_{T+1}$ on scale $w_T$. Similarly $C_{\lfloor uT\rfloor}/w_T\to u^{2/3}$ locally uniformly for $u>0$. Bracketing $k$ between $C_T$ and $C_{T+1}$ gives the variance ratio by the local uniform limit on scale $w_T$. Adding the departing rewards changes the standard deviations by at most $2\|\eta\|_2$, giving the last assertion. The unit change for field convergence uses the spatial dilation tending to one and a height multiplier tending to one. On local $L^r$ these act continuously by approximation by continuous functions on compact enlargements. In local convergence in measure use the same approximation with distance truncated at one.

Finally \eqref{qh} in \eqref{units} gives the first limit in \eqref{quad}, since $\lambda=B/R^2$ on each subsequence in \eqref{cluster}. By \eqref{shape} the second function in \eqref{quad} is the convex conjugate of the first. The supremum for $x$ in a compact interval is restricted to a common compact by two exterior secants, since the limiting slopes grow without bound in both signs. This gives the second limit. The positive argument scales $h_T/w_T$ and $w_T/T$ tend to zero with successive ratios tending to one. Taking their first crossings below $b$ proves the two quotient limits.
\end{proof}


\subsection{The stationary potential on the same rewards}
For $i=0,1$ let $Z^{(1)}_s(k)=Z_s(k)$ as in \eqref{opt} and $Z^{(0)}_s(k)=Z_s(k)+\eta_{[s,k]}$. The first field uses arrivals and the second departures. In the coordinates of \eqref{joint} let
\begin{equation*}
 \mathcal H^{(i)}_T((k-vs)/w_T,s/T)=(Z_s^{(i)}(k)-Z_0^{(i)}(0))/h_T
\end{equation*}
at each $[s,k]$. Use the same order of interpolation as for the score fields. To specify the limiting joint law with $\DL$ on each bounded box take a time $b>0$ strictly later than the box and the pin. Use a variance-two Brownian motion $B^b$ independent of the landscape at times up to $b$, and define
\begin{equation}\label{potential}
 Y^b(x,s)=\max_y\{\DL(x,s,y,b)+B^b(y)\}\,,\qquad
 \mathcal H(x,s)=Y^b(x,s)-Y^b(0,0)\,.
\end{equation}
The Brownian invariance and confinement in \citet[Lemma 4.1]{CLT}, together with composition, give consistent laws. Indeed evolving from a later time to $b$ and pinning gives such a Brownian row independent of the earlier slabs. The maximum is continuous locally for $s<b$ by restriction to compacts. For uniform restriction on boxes separated in time one can use the parabola bound of \citet[Corollary 10.7]{DOV}.

\begin{corollary}\label{surface}
Under Theorem~\ref{row} the surfaces $\mathcal H^{(i)}_T$ converge to $\mathcal H$ in \eqref{potential} jointly with the field limits of that theorem, on finite lists and in local convergence in measure. In each of the three topologies in the table there, applied to the surface variables and using a single fixed time for the second test, tightness of the surface is again equivalent to convergence and to the stated condition with $j=i+1$. All these convergences are joint when the corresponding tests hold.
\end{corollary}
\begin{proof}
Take the terminal layer $h=\lfloor b T\rfloor$ with pin $k_b=\lfloor vh\rfloor$ and define $R(k)=Z_h(k)-Z_h(k_b)$. Use at a starting site $U$ the comparison field
\begin{equation*}
 Y_T(U)=\frac1{h_T}\agg_k\{\bar K(U,[h,k])+R(k)\}\,.
\end{equation*}
It converges on the box, jointly with the four-layer field, to $Y^b$ and the landscape. Indeed $R$ is independent of all the relevant rewards, converges in the scaled coordinates to the Brownian input by \eqref{joint} and reflection, and has a sublinear upper bound at infinity in probability. More precisely, for each $\delta>0$,
\begin{equation*}
 \sup_k\{|R(k)|/h_T-\delta|k-k_b|/w_T\}
\end{equation*}
is tight by the oscillation estimate used in proving \eqref{freezero}. Here and below $k$ ranges over integral stations. Use Lemma~\ref{upper} on a slab of length a fixed multiple of $T$, shortening as in Section~\ref{sec:cont}, and take $\delta$ smaller than half the resulting diameter coefficient. Tightness of the field at $k_b$ then allows restriction to a compact terminal interval with uniformly vanishing error in probability as that interval grows. Within the compact interval use uniform convergence in law, since a maximum changes the answer by at most $O(\log(2T)/h_T)$. The same estimates and tightness also give this restriction for bounded changes of the starting site. 

The unpinned evolutions giving $Z^{(i)}(U)-Z_h(k_b)$ are the corresponding aggregations with $K^{i,0}$ by \eqref{opt}. We claim, uniformly on the box,
\begin{equation}\label{surfc}
 -o_{\PP}(1)\leq Y_T(U)-\frac{Z^{(i)}(U)-Z_h(k_b)}{h_T}
          \leq o_{\PP}(1)+C N_{i+1}(U)/a_T\,.
\end{equation}
For the left inequality use the same charged upper estimate on the arrival score, adding at most the positive initial reward if $i=0$. This discards contributions beyond a fixed large radius in comparison with $Y_T(U)$ itself, regardless of the lower tail of $Z^{(i)}(U)$. Indeed they are smaller than $Y_T(U)-1$ with arbitrarily high probability. Inside the radius use \eqref{above} with no point changes and \eqref{sites}. For the right inequality first use a maximizing station for the comparison on the compact terminal interval. Change it by at most one station to pay a terminal reward at least $-o_{\PP}(a_T)$ by \eqref{sites}, with a uniform negligible change to the comparison and input values. Then apply \eqref{below} for indices $i,1$ to the score omitting this terminal reward. At the terminal point all $N_2$ losses are negligible, and the bounded changes of points cost only the modulus of $\bar L_T$. This proves \eqref{surfc}.

Subtract the relation at zero, where the error tends to zero in probability. The estimates in Section~\ref{sec:endpoints} now give all sufficiency statements with just one endpoint. For necessity at a site with all $i+1$ first paid rewards below $-u$ use, before pinning, the upper comparison on $K^{i+1,0}$ in the same evolution and subtract $u/h_T$. The proof of the first inequality of \eqref{surfc} applies here also for index two, by cutting off the first unpaid step. Thus the same disjoint-site events and interpolation rectangles as in \eqref{spike} rule out tightness when the corresponding test fails. Since $b$ can be taken beyond every prescribed compact set of observations and the laws are consistent, this proves the joint assertions.
\end{proof}

