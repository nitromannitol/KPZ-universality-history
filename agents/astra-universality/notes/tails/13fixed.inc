
\section{Fixed units from a rate for one row}\label{sec:rate}
The next result uses a quantitative version of the row assumption in \textbf{I}. We adapt the two-interval identity of \citet[proof of Theorem with label \texttt{tails:fixed}]{U}. Truncating the increment changes at two exterior sites separately from the central value permits the first-moment remainder of Lemma~\ref{lower}. We need no fourth moments of the scores or even second moments at a paid site.

Suppose that for some $D>0$ and $\kappa>0$, at each large integral radius $n$ there is a coupling of the unreflected centered row $Z_0-Z_0(0)$ and a two-sided Brownian motion $X$ of variance rate $D$ with
\begin{equation}\label{approx}
 \PP\left\{\max_{|j|\leq n}|Z_0(j)-Z_0(0)-X(j)|> n^{1/2-\kappa}\right\}\leq C n^{-\kappa}\,.
\end{equation}
Each coupling may be chosen separately. The same estimate for $Z_0^{(0)}$ implies \eqref{approx} for $Z_0$ with a possibly smaller $\kappa$ if $\E|\eta|^{2+\delta}<\infty$ for some $\delta>0$, by a union bound.

\begin{theorem}\label{rate}
Under the assumptions of Theorem~\ref{row} and \eqref{approx}, there is a constant $0<Q<\infty$ such that
\begin{equation*}
 \E X_r(1)^2\longrightarrow D\,,\qquad
 q(b)\sim Q b^2/2\,,\qquad \Psi(v+b)\sim b^2/(2Q)
\end{equation*}
as $r\to\infty$ and $b\to0$. Thus the fixed units \eqref{fixed} work for all conclusions of Theorem~\ref{row} and Corollary~\ref{surface}.
\end{theorem}
\begin{proof}
The variance convergence follows by uniform integrability. Write $a=a_T$ and $w=a^2$. For a positive integer $L$ restrict paths from a given site to moving distance at most $L$ from its initial moving coordinate at every step. Put $\ell=\lfloor vT\rfloor$. Take the centered score from zero with terminal input $X(j-\ell)+u(j-\ell)$ at station $j$, independent of the slab. Write $d(T,L)$ for the second derivative at $u=0$ of its expectation. The choice of $\ell$ only affects the expectation by an affine function by stationary increments. Write $Y$ for the same restricted output at $u=0$ divided by $a$. Then
\begin{equation}\label{cov}
 \frac{d(T,L)}{a^3}=D^{-2}\Cov(Y,I^2)\,,\qquad I=(X(l)-X(-l))/a\,,\quad l\geq L+2\,,
\end{equation}
for each integral $l$ in the display. Indeed translating the Brownian increments on $[-l,l]$ by drift $u$ gives density $\exp\{u a I/D-l u^2/D\}$. At fixed $T$ the output at zero drift is bounded in absolute value by an integrable function of the rewards plus a finite maximum of Brownian absolute values, so the differentiation is valid. We use the identity also for restrictions specified separately in the two halves of an interval, taking $l$ to cover the terminal sites.

Take a small $\epsilon>0$ to be specified and put $M=T^\epsilon$, $L=\lceil M w\rceil$. We prove that $d_T=d(T,L)$ satisfies
\begin{equation}\label{rateclaims}
 d_{2T}=2d_T+O(a^3 M^{-1/2})\,,\qquad d_T/a^3-Q_T\to0\,.
\end{equation}

\step{Estimates in a tube}
Here and below use either duration $T$ or $2T$, taking all outputs in units $a$ and terminal offsets from a point at most two lattice sites from the characteristic. We state the estimates for one fixed start and subtract the Brownian value at the corresponding pin. The same argument applies to each translate. Let $r_0$ be a sufficiently large constant. Allow restrictions containing every path of moving diameter at most $r_0 w$ from the start. There is a bound on the absolute output of the form
\begin{equation}\label{abscov}
 C(U+E+G)\,,\qquad
 \PP(U>z)\leq C z^{-3}\,,\quad \E E\leq C a^{-\nu}\,,\quad
 \PP(G>z)\leq C e^{-cz}\qquad(z\geq1)\,.
\end{equation}
Here all three variables are nonnegative, $U,E$ depend only on the rewards, and $G$ only on the Brownian increments. Use in particular the floor loss of Lemma~\ref{lower} divided by $a$ for $E$. For a restriction containing all paths of diameter at most $r w$, $r\geq r_0$, its loss from the unrestricted output is at most
\begin{equation}\label{lossM}
 C\pos{U+E+G-cr}+C e^{-cra}\,.
\end{equation}
Indeed use Lemma~\ref{upper} with a diameter cost, reserving part for the terminal tilt, and Lemma~\ref{lower} at the preferred displacement with a sufficiently large fixed tube contained in the allowed paths. Use for $G$ a constant plus the supremum over displacements of the absolute Brownian input in scaled units less a small linear cost, as in Lemma~\ref{pinning}. For log sums first add $\log(2T+1)/a$ to count endpoints in the upper estimate. When the omitted terms are smaller in aggregate by at least $c r$ in these units they cost at most $C e^{-cra}$. This proves both bounds, also uniformly for scaled drifts $u a$ sufficiently small. Fixed changes of diameter and of the constant multiplying $r$ only change constants in these estimates.

It follows that for $l\leq C r w$, and $I$ in \eqref{cov}, the expectation of \eqref{lossM} times $r+I^2$ is at most
\begin{equation}\label{shellcov}
 C(r^{-1}+r a^{-\nu})\,.
\end{equation}
Split the positive part into three positive parts at $cr/3$ each. Use independence of $I$ from $(U,E)$, integration of the cubic tail, and Cauchy--Schwarz for $G$ with $\|I^2\|_2\leq C r$. This also bounds the cost with the same weight of truncating outputs at $\pm r$ or truncating a difference of two such outputs there. Moreover if $r\leq C M$ the probability of an error in \eqref{lossM} exceeding $C e^{-cra}$ is $O(r^{-3})$ on taking $M^4 a^{-\nu}\leq1$, which we henceforth require. For $r=M$ the outputs or their differences truncated to $[-M,M]$ have bounded $5/2$-norm and fourth moment at most $C M$, by \eqref{abscov}. In the latter assertion use $\E(E\wedge M)^4\leq M^3\E E$.

\step{The limiting derivative}
Along a subsequence in \eqref{cluster}, fix a large $r$ and restrict only the terminal displacement to $r w$ about $\ell$. In height units $a$ with input drift $u=z/a$, the output at zero converges in law to
\begin{equation*}
 \max_{|x|\leq r}\{B\DL(0,0,x/R,1)+X(x)+z x\}\,,
\end{equation*}
jointly with the Brownian input in these units. This uses the open comparison at fixed times in Section~\ref{sec:id}, including testing the better of two terminal neighbors for arrivals, and Brownian scaling. The covariance in \eqref{cov} passes to the limit at this fixed $r$, taking $l=\lceil r w\rceil+2$, by \eqref{abscov}, independence and the moment estimates for $I$ used in \eqref{shellcov}. Its limit divided by $D^2$ is the second derivative at zero of the expectation in this display.

To compare the derivative at the terminal restriction to $d_T/a^3$, first use a full tube of radius $\lceil r w\rceil$, then double its radius up to $L$ with a final ratio at most two. At each step use \eqref{cov} with the larger domain and \eqref{shellcov} to compare the two restrictions through the unrestricted output. The sum is $O(r^{-1}+M a^{-\nu})$. For the continuum expectation the second derivatives converge to that for the unrestricted maximum. Indeed take differences of successive dyadic terminal restrictions under Gaussian translation. The first two density derivatives relative to the tilted law have second norms bounded by $C\sqrt r,Cr$, and the maxima agree outside an event of probability $C e^{-cr}$ uniformly for $|z|\leq1$ by \citet[Lemma 4.1]{CLT}. Their fourth moments are uniformly bounded by the same lemma and the parabolic bound there. Summing the differentiated differences gives the assertion. The unrestricted expectation is $z^2/(4\lambda)$ with $\lambda=B/R^2$ by the same lemma and $D R=2B^2$. This gives $d_T/a^3\to1/(2\lambda)$ on the subsequence and proves the second assertion of \eqref{rateclaims} by \eqref{qh}.

\step{A coupling after one interval}
For the comparison at $2T$, give the first $T$ steps the pin $\ell$ at the cut and the second $T$ steps the pin $2\ell$ at the end. Measure stations relative to these pins. Write $B_i=X(i)/a$ for the scaled input. Write $Y_i$ for the scaled output of the second interval with this input and moving restriction $L$ from station $i$ at the cut. Thus $Y_i-B_i$ uses only rewards within this tube and Brownian increments at distance at most $L+2$ from $i$. Use $Y^\infty$ for the unrestricted version. Independently of the first slab one can couple the pinned unrestricted output to $B'_i=X'(i)/a$ for another Brownian motion of rate $D$ so that for some $c_0>0$ independent of sufficiently small $\epsilon$,
\begin{equation}\label{outapprox}
 \PP\left\{\max_{|i|\leq 10L}
   |Y_i^\infty-Y_0^\infty-B'_i|>T^{-c_0}\right\}\leq C T^{-c_0}\,.
\end{equation}
Here are the uniformity details. Couple the input to the actual stationary row pinned at $2\ell$ on $|i|\leq N=\lceil T^\delta w\rceil$ by \eqref{approx}, for a small fixed $\delta>0$. Use $\epsilon<\delta/10$. The normalized coupling error and failure probability are bounded by a negative power of $T$ by $a\geq T^{1/4}$ and sufficiently small $\delta$ depending on $\kappa$. The actual row has the required independence from the second slab. By \eqref{opt} the corresponding unrestricted output pinned at $\ell$ is the centered stationary row in law. Couple this pinned output to $B'$ on the same radius with the same error. Both couplings can be realized by sampling conditional on the indicated variables.

For either terminal input, the contribution of $|i|>N$ in terminal coordinates is below $-c T^\delta$ in scaled units simultaneously for all the tested starting positions except with probability bounded by a negative power independent of small $\epsilon$. Use Lemma~\ref{upper} on $O(1+M)$ starting cells at threshold a small constant times $T^\delta$, and the $p$th moment of the terminal oscillation on dyadic shells starting at $N$. The costs are $O((1+M)T^{-3\delta})$ and $O(T^{-\delta p/2})$, respectively. At the central start the actual output is at least $-c T^\delta/4$ except with polynomially small error by the preferred trial and the row moment. Its oscillation over the starting window is at most $c T^\delta/4$ with the same qualification, by stationarity and the bound $C\sqrt{M+1}$ in scaled $p$-norm. Thus the restriction loses at most $C e^{-c' a T^\delta}$ there and throughout the window. For the Brownian input the inside score now has the same lower bound up to the coupling error by the Lipschitz property. Hence the restriction can be removed for both inputs. Repinning costs at most twice the error, proving \eqref{outapprox}.


\step{Exterior increments}
For a scaled input $b$ at the cut let $f(b)$ be the scaled output of the first slab from zero with restriction $L$. Write $F=f(Y-Y_0)$ and $F'=f(B')$. Then $F+Y_0$ is the centered double output in units $a$ with both piece restrictions. This family contains all paths of diameter at most $L$ and stays in a tube of radius $2L$. The single tube used in $d_{2T}$ has comparable radius by \eqref{rel}. Thus by \eqref{cov} and \eqref{shellcov},
\begin{equation}\label{difference}
 \frac{d_{2T}-d_T}{a^3}
   = D^{-2}\Cov(F,I^2)+O(M^{-1})\,,\qquad I=B_{10L}-B_{-10L}\,.
\end{equation}
Indeed one can first compare the double derivatives using a Brownian interval long enough for both restrictions and then use the displayed $I$ for the two piece restrictions. In \eqref{shellcov} the larger interval still has length $O(Mw)$. On the other hand $d_T/a^3=D^{-2}\Cov(F',(I')^2)$ for $I'=B'_{10L}-B'_{-10L}$.

Let $[s]_M=\max(-M,\min(s,M))$ and put
\begin{equation*}
 J=I+\Delta\,,\qquad
 \Delta=[Y_{10L}-B_{10L}]_M-[Y_{-10L}-B_{-10L}]_M\,.
\end{equation*}
Then
\begin{equation}\label{outer}
 \Cov([F]_M,I^2)=\Cov([F]_M,J^2)\,.
\end{equation}
In fact $\E\Delta=0$ by translation. The pinned inputs used by $F$ depend on Brownian increments within $[-3L,3L]$ and second-slab rewards in disjoint tubes from those for $\Delta$. Thus $\Delta$ is independent of $(F,B_{5L}-B_{-5L})$, and $(\Delta,I-(B_{5L}-B_{-5L}))$ is independent of $F$. Expand the square to obtain \eqref{outer}.

\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=.51cm,y=.72cm]
\draw[gray!70] (-12,0)--(12,0) (-12,2)--(12,2) (-12,4)--(12,4);
\foreach \x in {-10,10}{
 \filldraw[fill=blue!8,draw=blue!70!black] (\x-1,2) rectangle (\x+1,4);
 \draw[blue!80!black,very thick] (\x-1,4)--(\x+1,4);
 \fill[blue!80!black] (\x,2) circle(2pt);
 \node[below] at (\x,2) {$Y_{\x L}$};
}
\filldraw[fill=gray!15,draw=black] (-1,0) rectangle (1,2);
\filldraw[fill=gray!15,draw=black] (-2,2) rectangle (2,4);
\draw[thick] (-2,4)--(2,4);
\draw[thick] (-1,2)--(1,2);
\fill (0,0) circle(2pt);
\node at (0,1) {$f$};
\node at (0,3) {$Y$};
\foreach \x in {-5,5}{
 \draw (\x,3.9)--(\x,4.1);
 \node[above] at (\x,4.1) {$\x L$};
}
\node[above] at (0,4.1) {$0$};
\draw[<->] (-5,4.9)--(5,4.9);
\node[above] at (0,4.9) {$B_{5L}-B_{-5L}$};
\foreach \y/\s in {0/0,2/T,4/{2T}} \node[right] at (12,\y) {$\s$};
\end{tikzpicture}
\caption{The central value uses a tube in the first slab and a union of tubes in the second, shown in gray. The two increments in $\Delta$ use the blue tubes and Brownian increments on the two blue intervals. Bounded rounding of the boundaries is suppressed.}
\end{figure}

We now compare $\Cov([F]_M,J^2)$ and $\Cov([F']_M,(I')^2)$. With probability at least $1-C M^{-3}$ we have
\begin{equation*}
 |F-F'|+|J-I'|\leq M^{-6}
\end{equation*}
on choosing $\epsilon>0$ sufficiently small depending on $c_0,\nu$. For $J$ remove the truncations and restrictions at its two sites using \eqref{abscov} and \eqref{lossM}, and apply \eqref{outapprox}. For $F$ release the second slab at zero and in $F+Y_0$. The latter change is bounded by the difference between the fully unrestricted double score and the score with both restrictions. Thus \eqref{lossM} controls this change with just one test from the origin. Now \eqref{outapprox} and the Lipschitz bound give the required comparison. Take for instance $8\epsilon<c_0$ in addition to the preceding requirements.

For the contribution of the exceptional event, the products $[F]_M J^2$ and $[F']_M (I')^2$ have second norms at most $C M$. For terms using only $I$ or $I'$ in the square this follows by H\"older from the bounded $5/2$-norms of $[F]_M,[F']_M$ and Gaussian moments. For $[F]_M\Delta^2$ use independence and the fourth moment bound $C M$ on $\Delta$. Use $J^2\leq2I^2+2\Delta^2$. These estimates apply also to the individual factors with respective second norms $C,C M$. Cauchy--Schwarz now bounds the covariance error by $C M^{-1/2}$, since on success the squared arguments differ by at most $M^{-6}(|J|+|I'|)$. Finally \eqref{shellcov} permits removing the truncations of $F,F'$ in the covariances against $I^2,(I')^2$ at cost $O(M^{-1})$. Together with \eqref{difference} and \eqref{outer} this proves the first assertion of \eqref{rateclaims}.

\step{Summation}
By \eqref{scale} with exponents approaching $1/3$, $a_T^3=T^{1+o(1)}$. Thus $d_T/T$ converges along dyadic times with error $O(T^{-\epsilon/3})$ by the first assertion of \eqref{rateclaims}. Its limit $Q$ is strictly positive by the second assertion and the bounds on $Q_T$, since $d_T/T=T^{o(1)}$. Now along the same times $2a_T^2 q(1/a_T)\to Q$. By \eqref{qh} and the bounds on $Q_T$ this gives $a_T^2 q(z/a_T)\to Qz^2/2$ uniformly for $z$ in every compact interval. Successive dyadic ratios of $a_T$ are bounded by two, so taking first crossings proves the desired asymptotic of $q$ at all small arguments. Taking convex conjugates as in \eqref{quad} proves the expansion for $\Psi$.
\end{proof}
