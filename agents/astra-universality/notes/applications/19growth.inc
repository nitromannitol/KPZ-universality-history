
\section{Open crossings for useful costs}\label{sec:uevents}

We derive the open slab estimates used in the comparison of expected maxima. All estimates are uniform for admissible caps and labels at a fixed positive margin. The velocity $\rho=v(d)$ is now unique. We use the argument with independent open crossings of Section F12 of \citet{U}, giving details for the cutoffs and the two ends of a path. We can omit the projections in M8.4.

\subsection{Both powers and a prescribed pair}

\begin{lemma}\label{uboth}
There are $0<\kappa<1/4$ and $C<\infty$ such that for $h$ sufficiently large, $B$ admissible at $h$ and $T\geq h$,
\begin{equation}\label{upower}
 c(T/h)^\kappa\leq w_T/w_h\leq C(T/h)^{1-\kappa}\,,
 \qquad A_h^2\asymp w_h\geq c\sqrt h\,.
\end{equation}
At $B$ admissible at large $T$, put $A=A_T$, $W=w_T$. Uniformly for $D\geq2$, $T\geq h\geq\max(2,T/D)$ and $|y-\rho h|\leq DW$,
\begin{equation}\label{ulink}
 \|R_0^h(y)\|_p\leq C_p D^P A
 \qquad(1\leq p<\infty)\,,
\end{equation}
with $P$ independent of $p$.
\end{lemma}

\begin{proof}
The assertion on $A_h$ follows from \eqref{uallvar} and $A_h^2 w_h\geq ch$. Every sufficiently large height at an admissible cap is a record for $\alpha=1/8$ with common constant, by \eqref{uallvar} and \eqref{uratio} on the range from its power $1/100$ and \eqref{utrivial} before that. Thus we can iterate \eqref{usubcontract} from $h$ through powers of a sufficiently large fixed integer multiple. Indeed $s_{Lh}\leq s_h/2$ for every $h$ and fixed large $L$ by \eqref{uratio}. Using \eqref{uwidth} to compare $w_t/t$ with $\ell_d(s_t)$ at the two ends and \eqref{uratio} on the last bounded ratio gives the upper power in \eqref{upower}. This also gives $W/T\leq CT^{-\kappa'}$ for some $\kappa'>0$ by taking $h=\lceil\sqrt T\rceil$ with enlarged admissibility constants.

For the lower power suppose $w_T/w_h$ stays bounded along $T/h\to\infty$. Then $h\to\infty$ and $A_T\asymp A_h$. By \eqref{udiam}, \eqref{ulow} and \eqref{ucenter} the open optimizer from zero to $j_T$ has probability at least $1/2$ of satisfying all the following tests with fixed large $C_1$. It stays within $C_1 W$ of the line of velocity $\rho$ through zero, scores at least $-C_1 A$, and every prefix and suffix scores at most $C_1 A$. For the suffix use rotation by a half turn and reversal. Between each pair of consecutive multiples of $h$ through $T$, extract the open crossing from the last lower visit before the first upper hit to that hit. By \eqref{ulossprob} with fixed parameters, each such slab has probability bounded below of forcing a loss greater than $4C_1 A$ for every crossing from a start in the tube. These events use disjoint edge sets. The presence of even one is impossible on the stated tests by adding the prefix and suffix bounds. This contradicts independence as the number of slabs tends to infinity. Hence for some fixed integer $L$, $w_{Lh}\geq2w_h$ uniformly. Iteration and \eqref{uratio} give the lower power.

\step{A bound at small displacement from $\rho T$}
We show that
\begin{equation}\label{ucentralmean}
 |y-\rho T|\leq c_0 W\quad\Longrightarrow\quad a_T(y)\leq C A\,.
\end{equation}
Take $c_0>0$ so small that $T\psi_d\leq A$ within $2c_0W/T$ of $\rho$. This follows by integrating \eqref{urecslope} to a possible first exit. Suppose $a_T(y)>MA$ with $M>1$ and let $\sigma=\operatorname{sgn}(y-j_T)\ne0$. Take $e=d-\sigma L A/W$ at fixed large $L$ and write $V=A_T(e)$, $W'=w_T(e)$. At $x'=(y+\sigma c_0 W)/T$ use $T\psi_e(x')\geq0$ and the affine change of deficit. Thus for $\sigma(z-y)\leq0$,
\begin{equation*}
 a_T(z;e)\geq T\psi_e(z/T)
 \geq (c_0L-1)A+(LA/W)|z-y|\,.
\end{equation*}
On the other side the same bound follows by discrete convexity from $y$. Indeed $|y-j_T|\leq C W$ by \eqref{ucenter}, so the original outgoing slopes are at least $(M-1)A/(CW)$ in direction $\sigma$. Take $M\geq1+2CL$. At the new label the bound implies $V\geq(c_0L-1)A$ and $(LA/W)W'\leq C V$ by counting stations with $a_T(z;e)\leq2V$, using $W'\to\infty$. But $W'\asymp V^2$, so $V\leq C A/L$ with constant independent of $L$. This is impossible for large fixed $L$, proving \eqref{ucentralmean}.

By free domination $\E|R_0^T(y)|\leq a_T(y)+2d_T$. Thus \eqref{ucentralmean}, \eqref{udiam} and \eqref{ulow} give \eqref{ulink} in the central range of \eqref{ucentralmean}. For general $D$, choose $m=\lceil (C_2D)^{P_1}\rceil$ with $P_1>2/\kappa$ and $C_2$ sufficiently large, using the exponent for caps admissible at heights down to $\sqrt T$. If $T\geq C_3 (mD)^2$, divide $h$ into $m$ nearly equal integer durations $l\geq\sqrt T$ and round the given chord at these cuts. For each piece,
\begin{equation*}
 |y'-\rho l|\leq 1+2DW/m\leq c_0 w_l\,,
\end{equation*}
by \eqref{upower}, since $w_l\geq c W (mD)^{-1+\kappa}$. Use \eqref{ucentralmean} on these pieces and concatenate, giving $a_h(y)\leq C m A$ by \eqref{uratio}. Apply the two tails at $h$ as above. For smaller $T$ use a coordinate trial in the open slab and nonnegative costs, since $T$, $B$ and $|y|$ are bounded by fixed powers of $D$ up to constants. This proves \eqref{ulink}.
\end{proof}

