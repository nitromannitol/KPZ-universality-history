
\section{Estimates for moving endpoints}\label{sec:moving}
Choose $0<u_*<u_0/100$ uniformly small. Extend $e$ by its two tangent lines at $\pm u_*$ outside $[-u_*,u_*]$, and use $D(t,y)=te(y/t)$ with this extension, continued by right limits at $t=0$. In $D$, the argument $y$ is always a transverse increment. We adapt the estimates in \citet[Lemmas \texttt{g:strip} and \texttt{g:cost}, Proposition \texttt{g:root}]{AP}. The construction below treats time endpoints on the two sides of an arrival separately.

\begin{proposition}\label{moving}
Fix $\eps\in(0,1/2)$, a line of velocity $v$ for the origin of $P$, and a time interval $I$ of length $h\geq1$. There is $Z_I\geq1$ with a uniform stretched exponential tail, depending only on the clocks on $I$, with the following properties. For states $X,Y$ at times in $I$ let
\begin{equation*}
 H_l=2+(|P(X)|+|P(Y)|)/W_l\,,\qquad
 E_l=C_\eps Q_l\big(Z_I+\log(2+h/l)+\log H_l\big)^{C_\eps}
 \quad(1\leq l\leq h)\,.
\end{equation*}
Write $w=P(Y)-P(X)$. For paths between these states, simultaneously for all endpoints, both conventions at a mark and either rule,
\begin{align}
 A(\pi)&\leq E_l-cD_v(\pi)/Q_l &&\text{for duration at most }l\,,\label{movelinear}\\
 A(\pi)&\leq E_l-(1-\eps)D(l,w)&&\text{for duration }l\,.\label{moveupper}
\end{align}
At duration at most one the number of used marks is at most $E_1$. At duration $l$ and $|w|\leq u_*l$,
\begin{equation}\label{movelower}
 \capK(X,Y)-l f(v)-p w\geq-E_l-(1+\eps)D(l,w)\,.
\end{equation}
For fixed $C_1$ and $h\leq n^{C_1}$, all pairs in \eqref{movelower} with $|P(X)|,|P(Y)|\leq n^{C_1}$ and $l\geq n^d$, $d>0$ fixed, are connected except with probability $C\exp(-c n^d)$.
\end{proposition}
\begin{proof}
The last assertion uses inward rounding of times to integers and the Poisson displacement laws with a fixed velocity margin. A polynomial number of such tests suffices. For the other assertions we first work on an interval of length $8s$ for durations $s\leq l\leq4s$, $s$ large. For \eqref{movelinear} allow all shorter paths as well. We can use independent extensions for estimates at the edges of $I$ since the claims themselves are tested inside $I$.

\step{The deterministic cost}
Suppose $|w|\leq u_*l$ and let $B\geq1$ be the least dyadic number with $|w|\leq B W_s$. Put $L_s(B)=s g_v(Bu_s)$. By \eqref{bothcost} and \eqref{costpower},
\begin{equation}\label{Dpower}
 cB^{\alpha_-} Q_s\leq L_s(B)\leq C B^{\alpha_+}Q_s\,,\qquad
 D(l,w)\leq C L_s(B)\,.
\end{equation}
For $B>1$, $D(l,w)\geq c L_s(B)$. Changes of $l,w$ by at most $d s,d B W_s$ change the cost by at most $C d L_s(B)$ for $d$ small. This applies also to the original cost before extension on this enlarged range. Indeed the absolute derivative of the unextended $e$ up to $2B u_s$ is at most $C g_v(B u_s)/(B u_s)$ by fixed factor secants, and the two derivatives of $D$ give the claim. The perturbed arguments remain in the compact enlargement.

\step{Joining a rectangle to one point}
Take a rectangle of time length $d s$ and transverse width $d W_s$, with small fixed $d>0$. Connect all states there to the column nearest the transverse center at time $4d s$ beyond its later face. Except with probability $C_d e^{-c_d s^c}$ all these connections are present. Outside this exception the chance that some best centered score is below $-C_d H Q_s$ is at most $C_d e^{-c_d H^\omega}$ for $H\geq1$. This last estimate means a bound on the intersection with presence of the tested connections constructed below.

Bisect both coordinates repeatedly to depth $J$ with $2^J\asymp d W_s$. Use the same rule to place the future point of each subrectangle. A join from level $j$ to its parent has duration comparable to $d s 2^{-j}$ and transverse increment at most $C(d W_s 2^{-j}+1)$. Join every state of each final rectangle to its future point. On these last joins round the starting time up to the next strictly later integer, waiting to it. The smallest durations are at least $c s/W_s$, a positive power of $s$ by \eqref{powerW}. All the chord velocities differ from $v$ by at most $C u_s$, also after rounding. Hence the tangent costs are at most $C d2^{-j}Q_s+C$ at level $j$ by \eqref{bothcost}, with the last joins counted at $j=J$. The fluctuation scale there is at most
\begin{equation*}
 C\big(Q_{d s2^{-j}}+\sqrt{d W_s2^{-j}+1}\big)
 \leq C_d 2^{-j\rho}Q_s\,,
\end{equation*}
by \eqref{triangle} and \eqref{timepower}. Use \eqref{pointtail} at thresholds $H2^{-j\rho/2}Q_s$ for the extra losses. At most $4^j$ joins at level $j$ give summable tails. At the last level the factor $2^{J\rho/2}$ absorbs the additional polynomial number of tests, by \eqref{powerW}. Summing on a branch gives the claimed bound, absorbing rounding and waiting. Absence of a join has the claimed exception by the Poisson displacement laws. Reverse the construction for a common point before the rectangle.

\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=.91cm,y=.74cm,>=Stealth]
\foreach \x in {0,8}{
\fill[blue!7] (\x,-1) rectangle ++(1,2);
\draw[blue!60!black] (\x,-1) rectangle ++(1,2);
\draw[blue!45!black] (\x+.5,-1)--++(0,2) (\x,0)--++(1,0);
}
\foreach \x in {-1.7,2.7,6.3,10.7}{\fill (\x,0) circle(2pt);}
\draw[blue!65!black,->,thick] (-1.7,0)--(.23,.67);
\draw[blue!65!black,->,thick] (.23,.67)--(3.5,.8)--(5.23,-.5)--(8.65,-.3);
\draw[blue!65!black,->,thick] (8.65,-.3)--(10.7,0);
\draw[dashed,->,thick] (.23,.67)--(2.7,0);
\draw[dashed,->,thick] (2.7,0)--(4.2,.24)--(5.1,.4)--(6.3,0);
\draw[dashed,->,thick] (6.3,0)--(8.65,-.3);
\foreach \x/\y in {.23/.67,8.65/-.3}{\fill (\x,\y) circle(2pt);}
\node[below] at (4.5,-1) {time};
\draw[->] (3.65,-1.64)--(5.35,-1.64);
\end{tikzpicture}
\caption{The upper bound extends an optimizer to outer points. The lower bound uses the dashed connections and a path between the inner points. The drawing uses transverse position and compresses the connection times.}
\end{figure}

\step{All the endpoint pairs}
For the cell $P(X)/W_s\in[i,i+1]$ and the dyadic $B$ above, at most $C_d(1+B)^2$ pairs of rectangles suffice. For each pair use the two inner points and the two outer points as drawn. The duration and displacement changes are at most $C d s,C d W_s+2$. The two new point scores have scales at most $C\sqrt B Q_s$ by \eqref{triangle}. Thus on presence of the required connections, extending an optimizer to the outer points gives an upper bound, and joining via the inner points gives a lower bound, with error relative to the original shape at most
\begin{equation*}
 C d L_s(B)+C_d H\sqrt B Q_s\,,
\end{equation*}
outside a stretched exponential exception in $H$ per rectangle pair. This uses \eqref{pointtail} at the fixed pairs, the preceding construction and the cost perturbation estimate. Include failures of presence in the exception for $H\leq C_d(1+s)^2$. Above this range the cap suffices below and \eqref{word} over the polynomial set of starting stations suffices above.

Take $d$ small in terms of $\eps$. For $B>1$ absorb $\sqrt B$ by a small multiple of $B^{\alpha_-}$ and a fixed power of $H$ using \eqref{Dpower}. For $B=1$ keep the whole error in the additive term. For $w\geq u_* l$ the extended cost corresponds to the tangent at $v+u_*$, and $D(l,w)\geq c l$. Use \eqref{freeupper} at slope $f'(v+u_*)$ and outward rounding of times to bound failures of \eqref{moveupper} with additive error $H Q_s$ by $C_\eps e^{-c_\eps(s+H)}$ per starting cell. Indeed there are polynomially many time and starting column choices, no endpoint restriction is needed and the time rounding costs $C$. For the transposed rule use the list comparison in Section~\ref{sec:model}, allowing three initial columns. Use the other tangent at negative displacements. The bound \eqref{movelinear} follows directly from \eqref{slabupper}. Bounded $s$, including the mark count at unit scale, uses \eqref{word} and the cap.

At dyadic $s$ cover the original interval by $C(1+h/s)$ overlapping windows. In these estimates take
\begin{equation*}
 H=z+C_2\big(\log(2+h/s)+\log(2+|i|+B)\big)^{C_2}\,,
\end{equation*}
with the $B$ term omitted when unneeded. The stretched exponential failures sum to $C e^{-c z^{\omega'}}$ for some $\omega'>0$ by taking $C_2$ large. Here $2+|i|+B\leq C H_l$ by the least choice of $B$ and the scale comparisons. Take the first positive integer $z$ giving the claimed estimates on $I$. They are measurable by testing rational times and one-sided limits in each bounded box and exhausting the space axis. Equivalently one can test each finite mark list over its intervals of allowable end times.
\end{proof}


\subsection{The gain from removing a bend}\label{sec:bend}
Let $\zeta<\zeta_2<1$ with $\zeta$ from Proposition~\ref{doubling}. For two consecutive pieces of equal duration $l$, transverse increments $w_1,w_2$, put
\begin{equation*}
 X=\frac{|w_1|}{W_l}\,,\qquad X'=\frac{|w_1+w_2|}{W_{2l}}\,.
\end{equation*}
The \textbf{slack} of a path for specified data is the best total minus its own total, including all offers. By substitution the slack for either a prescribed subpath's endpoints or the free suffix from a specified state is no larger than the original slack when such replacements are allowed.

\begin{lemma}\label{bend}
Suppose the upper estimates \eqref{moveupper} hold on the two pieces with errors $E_1,E_2$ and a connection with the lower estimate \eqref{movelower} is present between the outer endpoints with error $E_3$. There are $c_*>0$ and $\eps_*>0$ such that if $|w_1+w_2|\leq2 c_*l$, $\eps\leq\eps_*$, the combined slack for the outer endpoints is at most $b$ and $l$ is large, then
\begin{equation}\label{contraction}
 X\leq \zeta_2 X'+ C\left(1+\frac{b+E_1+E_2+E_3}{Q_l}\right)\,.
\end{equation}
Either piece can be used first.
\end{lemma}
\begin{proof}
Assume $X\geq\max(1,\zeta_2 X')$. Put $x=w_1/l$, $y=w_2/l$, $z=(x+y)/2$. We have $|z|\leq(\zeta/\zeta_2)|x|$ by the contraction of $u_l$. For $|x|\leq u_*/4$ the interval joining $x,y$ lies inside $[-u_*,u_*]$, has length at least $2(1-\zeta/\zeta_2)|x|$ and lies within $3|x|$ of zero. By the triangular integral of Section~\ref{sec:bracket}, $e(x)+e(y)-2e(z)$ integrates a tent of height at least $c|x|$ on the middle third against the translate of $\sigma$. This third has mass comparable to $\sigma([v-|x|,v+|x|])$ by finitely many adjacent comparisons. Thus the gap is at least $c g_v(|x|)$ and each term at most $C g_v(|x|)$. For $|x|\geq u_*/4$ use $e(x)\geq c |x|$ by convexity and take $c_*$ sufficiently small that $2e(z)\leq e(x)/4$. In both cases, taking $\eps_*$ small,
\begin{equation*}
 (1-\eps)l(e(x)+e(y))-(1+\eps)2l e(z)\geq c X Q_l\,,
\end{equation*}
by $g_v(Xu_l)\geq X g_v(u_l)$ in the first case. The left side is bounded above by the sum of the errors and slack.
\end{proof}

\begin{corollary}\label{coarse}
Fix $d>0$, $B\geq1$ and $C_0\geq1$. Except with probability smaller than every power of $n^{-1}$ the following holds simultaneously in a box of radius $n^B$ for the specified $v$. Consider paths from a prescribed station to a free end at slope $p$, of slack at most $(\log n)^{C_0}Q_{s_0}$, $s_0\geq n^d$. The start and terminal times and the starting station may vary in the box. For every piece of duration $s\geq s_0$,
\begin{equation}\label{coarsebd}
 D_v(\pi)\leq L_n W_s\,,\qquad |A(\pi)|\leq L_n Q_s\,.
\end{equation}
For a suffix of length at most $s_0$ its span and absolute score are at most $L_n W_{s_0},L_n Q_{s_0}$ respectively. Here $1\leq s_0\leq 2n^B$ and $L_n=C(\log n)^C$ as in Section~\ref{sec:shift}.
\end{corollary}
\begin{proof}
By \eqref{word} we may enlarge the box by a fixed factor for all visits. Use Proposition~\ref{moving} with $\eps\leq\eps_*$ and logarithmic bounds for $Z_I$. For a whole free suffix of length $T\geq n^d$ a central displacement gives best centered score at least $-L_n Q_T$. For shorter suffixes use the same test down to $n^{d'}$, $d'>0$ sufficiently small that $n^{d'}=O(Q_{n^d})$ by \eqref{timepower}, and staying below that duration. This proves the short suffix assertion by \eqref{movelinear}. Near-optimal suffixes of length $T\geq s_0$ have transverse span at most $L_n W_T$ by the same upper bound. This proves the displacement bound for pieces starting at that suffix's first point of length $s\geq T/2$.

For shorter pieces double from $s$ up to $[T/2,T]$ and iterate \eqref{contraction} down the list. Every additive error there is at most a fixed $L_n$ in the indicated units, and their geometric sum is at most $L_n/(1-\zeta_2)$. The parent velocity condition holds throughout by induction since $L_n u_s=o(1)$ uniformly for $s\geq n^d$ by \eqref{powerW}. This proves the displacement bound at each required duration. Now the centered lower estimate at the resulting chord costs at most $L_n Q_s$ by \eqref{Dpower}, including slack. The linear upper estimate gives the span and the other score bound.
\end{proof}

