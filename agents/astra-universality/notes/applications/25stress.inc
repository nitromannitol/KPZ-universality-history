
\subsection{An integer law with zero costs and infinite mean}\label{sec:stress}
Take the law suggested by Ahmed Bou-Rabee,
\begin{equation*}
 \PP(\tau=0)=1/4\,,\qquad
 \PP(\tau\geq k)=(3/4) k^{-1/8}\quad(k=1,2,\ldots)\,.
\end{equation*}
\noindent\proved This is a useful law since $1/4<1/2$. Its masses at positive integers are successive differences of the displayed tail. For $u\geq0$,
\begin{equation*}
 S(u)=\tfrac34(\lfloor u\rfloor+1)^{-1/8}\,,\qquad
 \E U_j^q<\infty\ \Longleftrightarrow\ 0<q<j/8\qquad(q>0)
\end{equation*}
by integration of $S^j$. Even a plane passage time between distinct vertices has infinite mean, by its first edge. In contrast $\PP(\tau\leq255)=5/8$, so the bounded crossings in Section~\ref{sec:tails} are available with $L=255$ once the cap exceeds 255.

\step{Conditional application}
Here is the dependence of Theorem~\ref{ufpp} on truncation for this law. As elsewhere, the estimates imported from the clean first-passage paper and the unified draft are unverified. Write $N_{\rm f}$ for the scale of the field and $M=\log^2(2+N_{\rm f})$. Use precisely $\tau\wedge M$ at every edge. The atom at zero persists, as do primary ties. The new cap atom has mass $\tfrac34\lceil M\rceil^{-1/8}$ and the mean cost grows as $\tfrac67 M^{7/8}$, by summing the tail to the integer part and bounding the last fraction. A bound uniform in the mean cost of a fixed coordinate path would be false.

\step{Section 15}
The time constant at infinite cap is defined in probability. The comparison \eqref{capsdiff} uses a common middle portion and deterministic attachments between finite caps before taking the limit in probability. It gives an error $O(N_{\rm f} e^{-cM})$ in the deterministic centering at bounded velocity and time. No expectation of the difference from the infinite-cap distance is taken. For a height $m$ between two fixed positive powers of $N_{\rm f}$ the same $M$ is admissible. In the proof of Proposition~\ref{uscale} put $D=\lceil m^{\delta}\rceil$, $0<\delta<1/128$. The good joining test costs $O(D+M D^{7/8})=O(D)$. The failure term in the exponential moment is at most $C\exp(M-cD^{1/4})=o(1)$. At heights below $4D$ the short median trial costs $O(M^2 D)=o(m^{1/16})$. Thus the replacements used for \eqref{openexp} and the median argument absorb the diverging cap. For comparisons to larger heights the cap stays fixed. The auxiliary $\bar B$ in the extension to all norms compares deterministic deficits. Proposition~\ref{urow} constructs the potential at the finite cap. The repair error in \eqref{utrim} at observation radius $N$ is $O(M\log(2+N))$.

\step{Sections 23 and 24}
Take $N$ between fixed positive powers of $N_{\rm f}$, $n=\lceil\sqrt{2N}\rceil$ and use $B_{\rm cap}=M$. The letter $B$ for the large, fixed bound on prices in Section~\ref{sec:ucompare} and the length $B_i$ in \eqref{uextwidth} have different meanings. All the local heights there and on both lists in Section~\ref{sec:uwindow} exceed a positive power of $n$. In particular $M\leq\log^3(2+T)$ eventually at these heights. A return of length $O(n^{\nu/2})$ costs $O(M n^{\nu/2})=o(n^\nu)$, also allowing the option costs up to $5M$. The errors $t_*$ in \eqref{usides} are smaller than the raw resolution $4n^\epsilon$, in turn $o(B_i)$ when $B_i\ge n^\delta$ and $\epsilon<\delta/3$. Ties in the two offers are covered by the end cells. The secondary lengths of Section~\ref{sec:utrans} make every loop strictly worse and select the paths consistently without changing any primary price. The density ratios in \eqref{uareas} allow atoms. In the fine report estimate $C M^2\#c\,A_i\le n^{4\zeta}$ since $\#c\le C n^{2\zeta}$ and $A_i\le C n^\zeta$.

At \eqref{freshinterval} the resampled open strip has independent copies of $\tau\wedge M$, including the atoms. The interval for the unrestricted winner to $F$ has already been fixed by the exterior and the value to $G$ computed with the strip forbidden. The bound is a concentration estimate on an interval of growing length. It uses no density of the price and no conditioning on the selected paths.

\step{Section 25}
At the reference cap $B=\log^2(2+N)$, $|J_i|\leq B$ and the Taylor remainder costs $O(k^2K_2 B^3/\sqrt N)$ before the choice of test parameters. Comparing radii uses \eqref{utwocaps}, and so does the return to $M$, since $M\asymp\log^2(2+N)$ in this range. The normalized error is at most $C\log^C(2+N)/\sqrt N$ in each fixed moment norm. The covariance $D(m)$ is the limit for capped rows. We have used no stationary row at infinite cap.

\step{Back to Section 13}
At a single endpoint, \eqref{armtail} with $a=N_{\rm f}^{1/3}$ and $u=\epsilon a$ gives
\begin{equation*}
 \PP(J>u)\leq C_\epsilon(a^{-j/8}+M^{9j/4}a^{-j/4})=o(1)\,.
\end{equation*}
Hence the conditional conclusion is joint convergence on finite lists and locally in measure. For lists the absolute moments of order $q>0$ converge for $q<j/8$ and are infinite for $q\geq j/8$. No locally uniform, H\"older or local $L^p$ convergence for $p\ge1$ is predicted in any convention, since $j/8\leq1/2<5p/(p+5)$.

\step{Direct check of the failure of tightness}
\proved This part uses no project input. On any product of positive-area rectangles with a time gap, take at least $c N_{\rm f}^{5/3}$ interior start sites separated by four lattice units as in Section~\ref{sec:tails}. The probability that all four first edges at one site exceed $N_{\rm f}^3$ is at least $c N_{\rm f}^{-3/2}$. The tests are independent, so except with probability at most $\exp(-c N_{\rm f}^{1/6})$ there is such a start. In all three conventions every distance from this start in the terminal rectangle exceeds $N_{\rm f}^3$. At each of at least $cN_{\rm f}^{5/3}$ terminal nodes the corresponding scaled absolute value is at least $c N_{\rm f}^{8/3}$ for any fixed positive units and deterministic centering bounded by $C N_{\rm f}$ in raw units. Choose one adjacent cell per node inside the product, keeping bounded multiplicity. The multilinear norm estimate of Section~\ref{sec:tails} gives a total $L^1$ norm at least
\begin{equation*}
 c N_{\rm f}^{5/3}N_{\rm f}^{-10/3} N_{\rm f}^{8/3}=c N_{\rm f}\,.
\end{equation*}
Thus these local norms diverge in probability, even though this argument uses a set of cells of volume tending to zero.

