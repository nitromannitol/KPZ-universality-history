\subsection{Bounding the cost scale above}

\begin{lemma}\label{uaupper}
At caps admissible at $H$ and labels at fixed positive margin, $A_H\leq C\sqrt{w_H}$.
\end{lemma}

\begin{proof}
\step{Selecting a height with a common cap for the comparisons}
At two arbitrary admissible caps at $h$, both at least $\log^2(2+h)$, the values of $A_h$ differ by at most $C\log^C(2+h)$ and those of $w_h$ have bounded ratio at a common label of fixed positive margin. Indeed compare open scores by the two sets of Lemma~\ref{arm} at the smaller cap, using deterministic attachments after the two mandatory edges as in \eqref{utwocaps}. This applies to all $|y|\leq C_1 h$ with rapid error by \eqref{longcheap} and coordinate trials. More distant endpoints of the free optimizer can be excluded with rapid error by \eqref{farfree} and \eqref{openexp}. On failure the bounded negative parts for the fixed scores here and the free score cost at most $C (1+B)h$ at cap $B$. Positive tails at the more distant endpoints sum by \eqref{farfree}. Use also \eqref{capsdiff} for the changes of the intercepts. This proves the assertion on $A_h$. Its relative error is $o(1)$ by the artificial term, so the comparison of widths follows by \eqref{uwidth} and contraction of the sublevels, since on bounded speeds the two deficits differ by less than every inverse power of $h$.

Suppose the lemma fails along heights tending to infinity. For each cap on this sequence take the modified rule of using cap $B_h=\min(B,\log^2(2+h))$ at height $h$, from a fixed sufficiently large $h_0$ onwards. The label retains at least half its margin throughout, by \eqref{capsdiff}. Maximize $A_h/\sqrt{w_h}$ in this rule from $h_0$ up to the height of failure, and call the maximizing height $H$. The maxima tend to infinity by the cap comparison. Hence $H\to\infty$, since bounded heights in this rule give bounded ratios. Keep now the single cap $B_H$. Put
\begin{equation*}
 W=w_H\,,\qquad A=A_H\,,\qquad D=A/\sqrt W\to\infty\,.
\end{equation*}
For all $H^{1/100}\leq h\leq H$ we have $A_h/\sqrt{w_h}\leq C D$ by the same comparison, since either the two caps agree or both are at least $\log^2(2+h)$ and admissible at $h$. Thus $H$ satisfies \eqref{urecord} with $\alpha=1/8$ by \eqref{uratio} and \eqref{utrivial}.


\step{Oscillation of the stationary profile}
Let $Z$ denote the centered row at this cap. For $r\geq W^{1/8}$ the cap is admissible at $r$ and $m(r)\geq c r\geq H^{1/100}$ eventually. By \eqref{upropmom},
\begin{equation*}
 \|Z(r)\|_8\leq C A\max\big((r/W)^{1/2},(r/W)^\beta\big)\,.
\end{equation*}
Indeed for $m(r)\leq H$ use the preceding ratio bound and $w_{m(r)}\asymp r$. For $m(r)>H$ use \eqref{uaexp}. Interpolating with the upper bound on the variance in \eqref{prevariance}, we get
\begin{equation*}
 \|Z(r)\|_4\leq C D^{-1/3} A\max\big((r/W)^{1/2},(r/W)^\beta\big)\,.
\end{equation*}
For $r\geq W$ this holds also for the maximum absolute value over $[-r,r]$. In fact pad to dyadic lengths and use stationary increments. For subdivision depth $i$ the loss in fourth norm is $O(2^{i/4})$ against decay at least $2^{-i/2}$. Stop at mesh between $W^{1/8}$ and $2W^{1/8}$ and bound the remaining oscillation by $C B_H W^{1/8}=o(D^{-1/3} A)$ by direct trials. This proves the maximal bound.


\step{Comparison in two disjoint strips}
We give the comparison of Section F12 of \citet{U} using the preceding oscillation estimate. Take the negative of the stationary potential at $(-i,-t)$ in the centrally reflected environment and subtract $di+b(d)t$, obtaining a centered forward potential $Z^\to(i,t)$. Its row increments obey the same oscillation estimates. Put $j=j_H$ and
\begin{equation*}
 F_i=Z^\to(j,H)-Z^\to(i,0)\,,\qquad
 P(y)=Z^\to(j,H)-Z^\to(y,H)\,.
\end{equation*}
Then $F_i\geq R_i^H(y)+P(y)$ for all $y$. If $Y_i$ is the first hit of row $H$ by the reflected calibrated ray, then for each fixed $L_0$ uniformly over $|i|\leq L_0 W$,
\begin{equation*}
 F_i\leq R_i^H(Y_i)+P(Y_i)+o_{\PP}(A)\,,
\end{equation*}
by the angular estimate and open repair in Proposition~\ref{urow}.


The oscillation of $F_i/A$ tends to zero in probability on this interval, as does $\sup_{|y-j|\leq C W}|P(y)|/A$ at fixed $C$. Moreover for every $\epsilon>0$,
\begin{equation*}
 \sup_y\big\{|P(y)|/A-\epsilon |y-j|/W\big\}_+\pto0\,,
\end{equation*}
by the maximal bound and Markov's inequality on shells with radii $2^i W$, since $D^{-1/3}\sum_{i\geq0}2^{-i(1-\beta)}\to0$. Test $F_0$ at $j$ for a tight lower bound in units of $A$ using \eqref{ulow}. At each of the starts the right side of
\begin{equation*}
 R_i^H(y)/A\leq O_{\PP}(1)-c |y-j|/W\,,
\end{equation*}
is a common bound by \eqref{udiam} and a bounded cover of the starts. With $\epsilon<c$ the two inequalities for $F_i$ now put all $Y_i$ within $O_{\PP}(W)$ of $j$. Thus the scores $R_i^H(Y_i)/A$ are bounded below in probability uniformly over these starts, and the free optimizers must be within $O_{\PP}(W)$ as well. It follows that $\max_i |F_i-U_i^H|/A\pto0$ on the same window.

The variables $U_0^H/A$ are uniformly integrable by \eqref{udiam} and \eqref{ulow}. For fixed large $L_1$, restrict all trials from $0$ and $\lceil4L_1 W\rceil$ to their respective tubes of radius $L_1 W$ around lines of speed $j/H$. The two restricted scores are independent copies. The probability of changing either score is arbitrarily small uniformly for large $H$ as $L_1\to\infty$, by \eqref{udiam} and \eqref{ulow}. The unrestricted normalized difference tends to zero for each fixed $L_1$ by the oscillation just proved. Hence for each weak subsequential limit of $U_0^H/A$, two independent copies agree almost surely. Indeed couple each of two independent unrestricted scores to its own restricted one, and use the preceding difference estimate for the product law of the restricted pair. The limit is therefore a constant, nonpositive by uniform integrability and \eqref{usubadd} with the nonpositive free mean. It cannot be strictly negative by (M4.16), since the same oscillation holds on every fixed multiple of $W$. We conclude $d_H/A\to0$ on this sequence, contrary to \eqref{udlarge}.
\end{proof}


\subsection{Improved regularity and the linear variance lower bound}

\begin{proof}[Proof of Theorem~\ref{utightvar}]
\step{A lower bound on sublevel lengths}
At an admissible cap,
\begin{equation*}
 h A_h^2\leq C A_h^4 w_h\leq C' w_h^3\,,
\end{equation*}
by \eqref{uwidth} and Lemma~\ref{uaupper}. Hence $\ell_d(s_h)\geq c s_h^{2/3}$. For an arbitrary cap $B$ including infinity and small $s>0$, put $T=\lfloor s^{-1/2}\rfloor$ and work at $\bar B=\min(B,\log^2(2+T))$. It is admissible at all heights $\geq T$. The first dyadic height $h\geq T$ with $s_h\leq s/2$ has $s_h\asymp s$ by \eqref{uratio}, since the first dyadic height in range has $s_h\geq h^{\xi-1}\gg s$. The sublevel at $s_h$ is contained in the sublevel at $s$ at the original cap by \eqref{capsdiff}. This proves $\ell_d(s)\geq c s^{2/3}$ for all caps.

At two velocities $x<y$ with slopes differing by $u>0$ at the prescribed margin, use the middle label $d$. The support inequalities at $x,y$ give
\begin{equation*}
 c s^{2/3}\leq \ell_d(s)\leq y-x+4s/u\,.
\end{equation*}
Take $s=c_0 u^3$ for small fixed $c_0$, using the uniform bound on $u$. This gives $u\leq C\sqrt{y-x}$ and hence the claimed exponent on the whole circle by the charts of Proposition~\ref{uscale}.

\step{An upper bound on sublevel lengths}
At a record $h$ with $\alpha=1/8$, \eqref{urecslope} and \eqref{uwidth} bound the absolute derivative of $\psi_d$ at both endpoints of $\{\psi_d\leq s_h\}$ by $C s_h/\ell_d(s_h)$. By convexity the derivative between them obeys the same bound. Hence
\begin{equation}\label{usubcontract}
 \ell_d(s_h/2)\leq(1-c)\ell_d(s_h)\,,
\end{equation}
since leaving either endpoint for the smaller sublevel requires moving a fixed fraction of the length.

Take $B$ admissible at $T$, set $L_*=\exp(C_* S(T))$ for large fixed $C_*$, and put $n=\lfloor\log_{L_*} w_T\rfloor$. Take integers $n/2\leq j\leq n$. For each, take the first height $t\leq T$ with $w_t\geq L_*^j$ and maximize $A_h/w_h^{1/8}$ over $2\leq h\leq t$. For large $T$, $L_*^j\geq w_T^{1/3}\geq c T^{1/9}$. Thus $t\geq T^{1/10}$ by \eqref{smallcap}, and $w_t\asymp L_*^j$ by \eqref{uratio}. The ratio at $t$ is at least
\begin{equation*}
 c L_*^{3j/8}\exp(-C S(T))\,,
\end{equation*}
by \eqref{uaexp}, so the maximizing record $h=h_j$ exceeds $T^{1/100}$ by \eqref{smallcap}. Therefore Lemma~\ref{uaupper} at $h$ yields, for sufficiently large $C_*$,
\begin{equation*}
 L_*^{j-1/2}\leq w_{h_j}\leq C L_*^j\,.
\end{equation*}
The constants in the estimates up to here may use heights down to $T^{1/100}$ with enlarged admissibility constants independent of $C_*$. The records are increasing by \eqref{uratio} and their successive height ratios are at least $c L_*^{1/2}$. Thus the corresponding $s_{h_j}$ decrease at least twofold for large $T$, again by \eqref{uratio}. As $s_T\leq C s_{h_n}$, iteration of \eqref{usubcontract} and contraction of convex sublevels give
\begin{equation}\label{usubsmall}
 \frac{w_T}{T}\leq C\ell_d(s_T)\leq C\exp(-c(\log\log T)^2)\,.
\end{equation}
Here there are at least $c(\log\log T)^2$ indices by $w_T\geq cT^{1/3}$, and the first sublevel length is bounded by coercivity.


For every cap now use $T=\lfloor s^{-1/2}\rfloor$ and $\bar B$ as in the lower bound. The deficit at $\bar B$ on the original sublevel at $s$ is at most $2s<s_T$ by \eqref{capsdiff} and $s_T\geq T^{\xi-1}$. Applying \eqref{usubsmall} at $\bar B$ gives uniformly over all caps
\begin{equation*}
 \ell_d(s)\leq C\exp(-c(\log|\log s|)^2)\,.
\end{equation*}
This excludes a contact interval at an interior label. By the fixed margin on the charts $|v|\leq1$ this implies strict convexity of all the norm balls. Indeed a boundary segment would contain a smaller segment in a chart with a common support.


\step{All directions and conclusion}
By compactness of the family of norms and strict convexity, a pair as in \eqref{straighttest} must have $|x-y|\to0$ uniformly as $a'\downarrow0$. Otherwise take simultaneous subsequential limits of the norms, directions and bounded supporting functionals. A limiting functional would support its norm at two distinct directions. By symmetry write $y=(v,1)$, $|v|\leq1$, so $x_2\geq1/2$ for sufficiently small $a'$. With $d=f'(v)$ at the common margin, we have
\begin{equation*}
 x_2 \psi_d(x_1/x_2)=\mu_B(x)-g(y)\cdot x\leq a'\,.
\end{equation*}
The two speeds lie in a single sublevel at $2a'$, and normalization of $(w,1)$ to maximum norm one is Lipschitz on this bounded range. This proves \eqref{straighttest}.

The second assertion of Proposition~\ref{uvariance} now gives the linear lower bound in \eqref{uallvar}. Use this in the argument after \eqref{upropmom} at $k=\lfloor c_0 w_h\rfloor$ to obtain $A_h^2\geq c w_h$. Lemma~\ref{uaupper} gives the reverse bound and \eqref{upropmom} gives $\|Z^{B,d}(k)\|_p\leq C_p\sqrt k$ at admissible caps. Apply dyadic chaining to $[-h,h]$ for $p>2$, stopping at mesh of order $h^{1/4}$. All larger lengths use admissible caps, the series has ratio $2^{-1/2+1/p}<1$ and the residual is $O(Bh^{1/4})$. This proves the maximal estimate, reducing $p$ if necessary.
\end{proof}

