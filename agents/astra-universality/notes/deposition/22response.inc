
\section{Moving one group of starts by one column}\label{sec:response}
Use the transposed rule, so a move can be made only at its ringing source. Continue to subtract the tangent at $v$, with $p=f'(v)$. Define the spatial process by
\begin{equation}\label{profile}
 F_{N,p}(x)=\max_{\pi:x\to y} A(\pi)\qquad\text{at duration }N\,,
\end{equation}
using the maximum over all ends $y$. This process is stationary. By reversal and reflection it has the joint law in $x$ of $H_N^p(-x)+px-Nb(p)$ for the ordinary process. We abbreviate it to $F(x)$ when $N,p$ are fixed.

For real $n$ large put $Q=Q_n$, $W=W_n$. Use exponents $0<\xi<1/100$, $0<\tau_0<\rho\xi$ chosen below. Consider
\begin{equation}\label{groups}
 n^{1+\xi}\leq N\leq3 n^{1+\xi}\,,\qquad
 I_A,I_B\subset[-n^{\tau_0}W,n^{\tau_0}W]\cap\Z\,,\qquad
 \min I_B-\max I_A\geq n^{-\tau_0} W\,,
\end{equation}
with both groups nonempty. For arbitrary deterministic real offers $f_J$ on $I_J$ define
\begin{equation*}
 M_J=\max_{x\in I_J}(f_J(x)+F(x))\,,\qquad
 M_B^+=\max_{x\in I_B}(f_B(x)+F(x+1))\,,\qquad
 \Delta=M_A-M_B\,.
\end{equation*}
For $\|\phi\|_\infty,\Lip\phi\leq1$ let
\begin{equation}\label{callint}
 \rr(\phi)=\int_\R \phi(l/Q)\,
 \E[\max(M_A,M_B^++l)-\max(M_A,M_B+l)]\dd l\,.
\end{equation}
The expectation is inside the integral. Indeed we have the call remainder identity
\begin{equation}\label{remainder}
 \int_\R\big((z+l)^+-l^+-z\ind_{\{l>0\}}\big)\dd l=z^2/2\,,
\end{equation}
with nonnegative integrand. This gives absolute integrability after taking expectations, since $M_B^+$ and $M_B$ have equal means.

\begin{theorem}\label{response}
There are fixed choices of $\xi,\tau_0$ as above, $\theta>0$ and numbers $\Gamma_{n,v}\geq0$ such that uniformly for the indicated data,
\begin{equation}\label{responseeq}
 |\rr(\phi)-\Gamma_{n,v}\E\phi(\Delta/Q)|\leq C n^{-\theta}\,.
\end{equation}
\end{theorem}

The response strategy is due to Armstrong. We adapt the comparison in his archived planar manuscript \citep[Theorem \texttt{h:response}]{AP} needed here. Its proof occupies the following sections. First we express the left experiment as an integral of losses at individual marks. Their total on one realization has moments bounded by powers of a logarithm. We compare it with a second experiment which marks the first meeting of optimizers. We will show how to exchange the two marks in independent realizations. The endpoint offers and time horizons in that exchange need not agree. The Poisson calculation requires just the same tangent in the two problems.

Normalize $\max f_A=\max f_B=0$, which only translates the lag and the test in \eqref{responseeq}. All maxima then have fixed moments bounded polynomially in $n$ by \eqref{word} and staying from a start with zero offer. Use lag $l$ on $B$ and let $M=\max(M_A,M_B+l)$. A path of an individual class is evaluated without lag unless indicated.

\subsection{Two weights at a site}
At each cut let $D^J(x)$ be the best centered prefix total of class $J$ ending at $x$, with initial offer but without lag. Set $D(x)=\max(D^A(x),D^B(x)+l)$ and label each reachable station by its winning group. Ignore the finitely many lags of ties in this finite reachable diagram. The labels are ordered by \eqref{monge}. Every prefix realizing a strict label has it at all earlier states along that prefix by substitution. Let $H(x)$ be the best centered continuation from a cut to the free end.

For a mark at $i$, take $D$ before and $H$ after. Let $\alpha(x)$ be the pre-mark label and $\beta(y)$ the post-mark label. For each allowed step $x\to y$ let $a_{xy}$ be its reward minus $p(y-x)$, with silent waiting allowed. For $e=(e_A,e_B)$ with $e_B=e_A+1$ set
\begin{align}
 P_J(e)&=\max_{x\to y:\alpha(x)=J}
          \{D(x)+a_{xy}+H(y+e_J)\}\,,\nonumber\\
 T(e)&=\max_{x\to y:\alpha(x)=\beta(y)}
          \{D(x)+a_{xy}+H(y+e_{\alpha(x)})\}\,.\label{prepost}
\end{align}
Use only reachable states and $-\infty$ for an empty maximum. Thus $T$ takes the best prefix at each post-mark state, then shifts according to its label. Define
\begin{equation*}
 R^A=(P_A(0,1)-T(0,1))^+\,,\qquad
 R^B=(P_B(-1,0)-T(-1,0))^+\,.
\end{equation*}
To allow exact comparisons even on exceptional samples let $L_*=(\log n)^{C_*}$, with $C_*$ a sufficiently large fixed constant. Define $\widehat R^J$ by truncating both maxima in the difference from below at $M-L_*$.

A \textbf{site} $o=(j,i)$ consists of the marks of column $i$ in $[j,j+1)\cap[0,N]$, $j$ a nonnegative integer less than $N$. Its first weight is
\begin{equation*}
 X_o=\sum_{\text{marks at }o}\int_{\Delta-L_*}^{\Delta+L_*}
       (\widehat R^A+\widehat R^B)\dd l\,.
\end{equation*}
Choose optimizing paths for $M_A,M_B$ by the same secondary rewards of Section~\ref{sec:count}, including independent continuous rewards at their starts. From a common state they continue identically. Define $Y_o$ to be one if their first common state is just after a mark at $o$, and zero otherwise. A first meeting is of this form since the starts differ. We count the ringing station even if the meeting is at its neighbor.

\begin{proposition}\label{total}
For some $c>0$ and every fixed $k\geq1$,
\begin{align}
 \left\|\sum_o(X_o+Y_o)\right\|_k&\leq C_k(\log n)^{C_k}\,,\label{totalmass}\\
 \rr(\phi)&=\sum_o\E[X_o\phi(\Delta/Q)]+O(n^{-c})\,.\label{fullresponse}
\end{align}
\end{proposition}
\begin{proof}
We use \eqref{call} in the reversed orientation, with the separation into two weights as in \citet[Proposition \texttt{i:tel}]{AP}.

\step{Moving through a mark}
At a cut take the maximum of $D(x)+H(x+e_{\alpha(x)})$ with $e=(0,1)$. Its initial and final values are the two maxima of \eqref{callint} in their stated order. Between marks it stays constant since the time centerings of prefix and suffix add to a constant. The expectation of its total decrease is
\begin{equation}\label{telescope}
 \E\sum_{\text{marks}}\big(\max_J P_J(0,1)-T(0,1)\big)\,,
\end{equation}
for almost every lag. Indeed use Poisson insertion, with prefix before and continuation after the inserted mark. The post-mark value is $T$. In the pre-mark value a mark at column $i$ acts on the continuation at source $i$ alone. Subtract the value without that mark separately in each comparison. By the ordering of labels at most one reachable $x$ has $x+e_{\alpha(x)}=i$. Reindexing the pre-mark differences by this $x$ gives exactly their sum with the mark acting at $x$ before displacement, keeping its old label on every option. The reason is that the rewards $a_{xy}$ are translation invariant and all other entries in the maximum wait. This yields the first maximum of \eqref{telescope} after undoing insertion, with the post-mark sum unchanged. The effective marks lie in the reachable graph and its unit translates. Its random radius and the number of such marks have finite moments by \eqref{word}, bounding counts on deterministic intervals up to each possible radius. Continuations from those stations and their neighbors have the same polynomial moment bounds by another application of \eqref{word} and summation. These bounds also hold with one forced mark. Thus insertion and summation apply.

At most one destination has incoming steps with two strict labels, since only one source moves and the labels are ordered. Hence at most one class gives positive excess over $T$. Split the excess into positive parts, and in the second part use insertion to translate the whole post-mark continuation by one column, independent of the prefix. Its law is stationary so this replaces $(0,1)$ there by $(-1,0)$. Undo insertion. Thus \eqref{telescope} equals $\E\sum(R^A+R^B)$ at this lag.

\step{Disjoint losses in a bounded interval}
Let $G$ bound all $|H(y\pm1)-H(y)|$ on the cuts immediately after reachable marks at all reachable $y$. Include also every pair of a mark and a station both in the space window $[-n^4,n^4]$ during the experiment, testing at the cut just after the mark. Use the least nonnegative such bound. For each fixed $k$,
\begin{equation}\label{Gmom}
 \|G\|_k\leq C_k(\log n)^{C_k}\,,\qquad
 \PP(G>L_*/10)\leq C_D n^{-D}\quad(D>0)\,.
\end{equation}
In the polynomial box use \eqref{logincrement} by time reversal with \eqref{adjoint}, or insert one mark and use \eqref{spatialmax} on the independent continuation. The reachable diagram is inside it outside a word exception of exponentially small probability. The polynomial moment bounds just proved absorb this exception. Choose $C_*$ large enough for these tails.

Fix the lag. At each cut let $B_J$ be the best total including lag through a state with label $J$, using the unshifted continuation. Each $B_J$ is nonincreasing in time because a later optimal prefix with this label already has it earlier. Their maximum stays $M$. For $e_J=0$ the value of $B_J$ immediately before a mark is $P_J(e)$. The value $T(e)$ is at least both the post-mark value of $B_J$ and $M-G$ at a reachable mark. At an unreachable source the contributions vanish. A positive $R^J$ therefore requires a strict drop of $B_J$, which is possible only for the class with smaller lagged individual maximum. Its deficit at the initial cut is $|l-\Delta|$. Thus contributions require $|l-\Delta|\leq G$ and their sum over all marks at this lag charges disjoint losses in $[M-G,M]$. In particular
\begin{equation}\label{pathmass}
 \sum_o(X_o+Y_o)\leq1+\sum_{\text{marks}}\int_\R (R^A+R^B)\dd l\leq1+2G^2\,.
\end{equation}
This proves \eqref{totalmass}. The truncations cost less than every power of $n^{-1}$ in expected integral by \eqref{Gmom}. Replacing $\phi(l/Q)$ by $\phi(\Delta/Q)$ costs at most $2\E G^3/Q$ by \eqref{pathmass} and the support bound, proving \eqref{fullresponse} by \eqref{timepower}.
\end{proof}

A positive $X_o$ supplies a mark and two paths meeting just after it, with disjoint prefixes before that mark and slack at most $G$ for their individual classes. Indeed a positive $R^J$ must use a destination won by the other label. Its two possible predecessors of different labels are neighbors, the moving source and the waiting destination. The strict prefixes are disjoint. Continue both by a best unshifted suffix at the common destination. The first lagged total is at least $M-G$ and the other is at least as large, proving the claim. A positive $Y_o$ gives such a pair directly with zero slack. In either case the $A$ path lies strictly to the left of the $B$ path until the mark.

