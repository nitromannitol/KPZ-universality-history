
\section{Determination of the fluctuation scale}\label{sec:fifthsize}

\begin{theorem}\label{fifthsize}
Assume \eqref{fifth} with unbounded positive support at a quadratic contact. Then
\begin{equation}\label{fifthsizecon}
                   S_t\asymp t^{1/3},\qquad w(t)\asymp t^{2/3}.
\end{equation}
In the notation of Section~\ref{sec:adjacent}, for any fixed $D>0$ and all large $T$,
\begin{equation}\label{actualgap}
  \E|X(a,i)-X(a,j)|^2\le C_D(j-i)
        \qquad (i<j,\ |i|,|j|,|a-vT|\le D w(T)).
\end{equation}
The same conclusions hold with arrival rewards and with the roles of starts and ends reversed.
\end{theorem}

\subsection{The second moment at fixed separations}

Put $s=S_T$, $w=w(T)$ and
\[
 V_T(D,k)=
    \max_{\substack{|a-vT|\le Dw\\0\le j\le k}}
                  \E|X(a,0)-X(a,j)|^2 .
\]
Take $D\ge1$ and integer $1\le k\le D w$. We first prove
\begin{equation}\label{boundV}
  V_T(D,k)\le C_D k+C_D k \frac{s}{w}\sqrt{V_T(D+4,k)} .
\end{equation}
Use \eqref{transport} with $g(x)=\Phi(x)=x$, starts $0,j$ with $1\le j\le k$. Denote $X(a,0)-X(a,j)$ by $\Delta_a^j$. Direct integration at time zero gives
\[
     2 I_0=\E[(\Delta_{a-1}^{j-1}+m)^2-(\Delta_{a-1}^j)^2].
\]
Indeed the primitive uses $X(a,1)+m$ as first argument, and translating both starts by one is equivalent in law to moving the terminal back one.

Average in $a$ on any interval $I$ of at least $w/2$ consecutive stations within $(D+2)w$ of $vT$. We claim
\begin{equation}\label{endbound}
 \left|\frac1{|I|}\sum_{a\in I}
                     (I_T-m\E\Delta_{a-1}^j)\right|
               \le C_D\frac{s}{w}\sqrt{V_T(D+4,k)} .
\end{equation}
As in the outside terms in Section~\ref{sec:adjacent}, freeze the gap at $\Delta_{a-1}^j$. Pathwise the error is at most
\[
        (\Delta_{a-1}^j-\Delta_a^j)
           \big(|X(a-1,j)+m-X(a,j)|+2\log 2\big)
\]
since the second coordinate rises to the aggregate at the two full spikes, then falls. The gap is nonincreasing in $a$. Its total variation on this interval, including the preceding point, has second norm at most $2\sqrt{V_T(D+4,k)}$ by the two ends. The supremum of the second factor has second norm at most $C_D s$ by Lemma~\ref{fivereg}. The frozen term after subtracting the indicated shift has sum
\[
             \sum_{a\in I}\Delta_{a-1}^j(X(a-1,j)-X(a,j)).
\]
Summation by parts and the same two bounds, including the endpoint products, prove \eqref{endbound}.

By \eqref{marktotal} and nonnegativity of the triangle term, $I_T-I_0\le C_D$. The remaining linear term in the average, proportional to
$\E(\Delta_{a-1}^{j-1}-\Delta_{a-1}^j)$, costs at most $C_D s/w$, by translation in the station and telescoping in $a$. Therefore
\[
 \frac1{|I|}\sum_{a\in I}\E[(\Delta_{a-1}^j)^2-(\Delta_{a-1}^{j-1})^2]
       \le C_D+C_D\frac{s}{w}\sqrt{V_T(D+4,k)} .
\]
Sum over $j$ up to any index at most $k$. For a prescribed terminal the positive part of the gap there is bounded above on replacing this terminal by any earlier station, and the negative part by any later station. Average on intervals of length $\lceil w\rceil$ on the two sides. This proves \eqref{boundV}.

In particular
\begin{equation}\label{limV}
                    \limsup_{T\to\infty} V_T(D,k)\le C_D k
                              \qquad(k\ge1).
\end{equation}
Here $k$ is held fixed. Indeed at each fixed larger window we have the crude $V_T\le C_D s^2\le C_D' T^2$ and $s/w\le C T^{-\eta/2}$ by \eqref{fivegrowth}. Iterate \eqref{boundV} a fixed number $r$ of times with $2/2^r<\eta/2$. All terms beyond the first tend to zero for each fixed $k$, since they contain the first factor $s/w$ and at most the $2^{-r}$ power of the crude bound on the last term. This proves \eqref{limV} with the constant from the first bound independent of $k$.


\subsection{Two starts give a lower bound on the gap}

We use a comparison with a path receiving a large positive score in a prescribed strip. Compare the localization in \citet[revision 0711d59, \texttt{tails:recordbox}]{Unew}. Here a common finite terminal sent to infinity suffices. We spell out how the mean needed for the comparison is obtained without assuming a stationary input.

Fix an integer $t$ and choose a much later time $N$ uniformly from the integers in $[T,2T]$. Independently choose $U$ uniformly from the integers in $[-w(T),w(T)]$, and put $a=\lfloor vN\rfloor+U$. These variables are independent of the environment. With departure rewards write $y_s=\lfloor vs\rfloor$ and set
\[
           Y_s(x)=K(x,s;a,N)-K(y_t,t;a,N) .
\]
All starting positions used below are fixed before $T$ tends to infinity. For each fixed $s,x$,
\begin{equation}\label{pinmean}
 \lim_{T\to\infty}\E Y_s(x)=0,\qquad
 \limsup_{T\to\infty}\E|Y_s(x+j)-Y_s(x)|^2\le C |j|
                            \quad(j\in\Z).
\end{equation}
Indeed in the expectation with duration $N-s$ replace the displacement by $\lfloor v(N-s)\rfloor+U$. The shift of the averaging interval costs at most $C_{s,x} S_T/w(T)$ by the first moments from Lemma~\ref{fivereg}, using a fixed window enlargement. Do this also for the pin. Averaging over $N$ leaves a difference bounded by $C_{t,s}S_T/T$. For the second assertion translate the starts and apply \eqref{limV} with a fixed enlarged $D$, independent of all the fixed offsets once $T$ is sufficiently large.

Suppose, towards a contradiction, that $\Gamma(t)\to\infty$ along an integer sequence. Put $j=\lceil D w(t)\rceil$ for a fixed $D$ to be chosen. For $x=0,j$,
\[
 Y_0(x)\ge K(x,0;x+y_t,t)+Y_t(x+y_t).
\]
For $Y_{-t}(y_{-t})$ use the link to the pin. By \eqref{pinmean} and Lemma~\ref{fivereg}, the upper limits in $T$ of the positive first moments of all three variables are at most
\[
                        C S_t+C\sqrt j .
\]
The square root is needed only at $j$. The constant here is independent of $D$. Indeed the lower comparisons bound the negative parts and the mean tends to zero. At each fixed $D$ we have $\sqrt j=o(S_t)$ along this sequence.

Choose a fixed $F$ sufficiently large that
$\limsup_T\PP(Y_0(j)>F S_t/2)<1/4$
for large $t$ in the sequence. By Lemma~\ref{fivereg} the link from $(0,0)$ to the pin has centered score at least $F S_t$ with probability at least $p>0$ in the strip
\[
                  0\le s<t,\qquad |z-vs|\le B w(t)
\]
for a fixed $B$. Call this event $A$. For the score from $j$, paths not visiting the strip use only data independent of $A$, also when subtracting the pin value. The restricted score is at most the unrestricted one. Consequently with probability at least $3p/4$ for large $T$ we have $Y_0(0)\ge F S_t$ on $A$ and this avoiding contribution to $Y_0(j)$ is at most $F S_t/2$.

We need two further estimates without conditioning on $A$. First, for some fixed $C_*$ depending on $B,p$,
\[
             \limsup_{T\to\infty}
             \PP\left(\sup_{(z,s)\ \mathrm{in\ the\ strip}}Y_s(z)
                       > C_* S_t\right)<p/10 .
\]
To see this search backwards from $t-1$ for the last exceedance, choosing a station by a fixed order. The event of stopping at $(z,s)$ uses only $N,U$ and the rows from $s$ onwards. The fresh link from $(y_{-t},-t)$ to it has score at least $-C_B S_t$ with conditional probability at least $1/2$ by Lemma~\ref{fivereg}, since its length is in $[t,2t]$. Concatenation and the bound on the positive first moment of $Y_{-t}(y_{-t})$ give the assertion.

Second, take $D$ large after these choices. By \eqref{fifthcharge} all prefixes from $j$ ending anywhere in the strip have score at most $-(C_*+F)S_t$ except with probability below $p/10$, by their moving displacement of at least $(D-B) w(t)$. Split each visiting path at its first hit. The logarithm of the number of possible hits is $O_B(\log t)=o(S_t)$. Hence with probability at least $p/2$ for large $t$ on the sequence and then large $T$,
\[
                   Y_0(0)-Y_0(j)\ge F S_t/3 .
\]
This contradicts \eqref{pinmean} since $S_t^2/j\to\infty$. The order of choices was $F$, then $B,p$, then $C_*$ and finally $D$. No probability conditional on a chosen strip was used in the two further estimates.

\begin{proof}[Conclusion of Theorem~\ref{fifthsize}]
We have $\Gamma(t)\asymp1$, which is \eqref{fifthsizecon} by its definition. Now the crude bound $V_T(D+4,k)\le C_D s^2$ in \eqref{boundV} proves \eqref{actualgap} for all the stated separations by translating the starts. Changing the payment convention for vertex rewards changes the score by the two endpoint rewards, with bounded second norm, and leaves $S_t$ unchanged since the marginal law at each displacement is the same. Reversing both axes exchanges the two end roles. This proves the theorem.
\end{proof}

