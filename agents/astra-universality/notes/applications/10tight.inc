
\subsection{Spatial estimates on all long intervals}

Use $a=N^{1/3}$, $w=N^{2/3}$ and $O=(0,0)$. As in Section~\ref{sec:rows}, for $U=(i,s)$, $V=(j,t)$ set $x=(i-v_N s)/w$, $y=(j-v_N t)/w$ and $\theta=(t-s)/N$. Write $\sigma_l=S_{m_N+l/a}/a$, $\ell_l=L_{m_N+l/a}/a$ and $R=R_{m_N}/a$, also using the indicated superscripts for restricted scores. Then \eqref{penalty} and \eqref{reversepenalty} hold for the plane and both restricted scores by \eqref{uforce} and strict positivity of $P''$. Recall that the same original $P$ is used to center $R$ and $\sigma$.

For $T\geq1$, $p\geq1$ and each fixed $l$, we have for all sufficiently large $N$
\begin{equation}\label{ugrowth}
 \left\|\max_{|s|\leq TN,\, |x|\leq N^4}
       \frac{|\sigma_l(O,U)|}{(1+|x|)^{3/4}}\right\|_p
 \leq C_{T,p}(1+\sqrt{|l|})\,.
\end{equation}
Indeed the proof of \eqref{upar} with bounded $b$ now applies by Lemma~\ref{usharp}, using $B=2$ and height $\lceil TN\rceil$. Its $a_h,w_h$ are comparable to $a,w$ respectively. The estimate on the negative time part follows by stationarity and antisymmetry for each dyadic link. The shift in characteristic distance costs at most $C_T |l|w$ stations. Use the dyadic summation of \eqref{growrows} to conclude.


The moduli of $\sigma_l(O,\cdot)$ on each scaled compact grid are tight. Work as after \eqref{growrows} on the product grid using $i-\lfloor v_N s\rfloor$. A time difference of $k\ne0$ layers along this grid incurs an extra displacement of at most $2+C|l||k|/a$ from the new characteristic. By Lemma~\ref{usharp}, \eqref{momrow} and the cap bound on small displacements, the $p$-norm for an increment is bounded by $C_{T,p,l}$ times
\begin{equation*}
 (|k|/N)^{1/6}+(|d|/w)^{1/2}+N^{\delta_0/2-1/3}\,,
\end{equation*}
where $d$ is the spatial difference on the product grid in lattice units. Here the extra displacement costs at most $C_l\sqrt{|k|/N}$ after scaling, plus the displayed last error. At subdivision depth $j'$ up to the last depth $\log_2 N+O_T(1)$ each parent or neighbor link therefore costs $O(2^{-j'/6})$, including one-step links on a frozen coordinate. Taking maxima over $O(4^{j'})$ links and summing from a late depth proves the assertion for $p\geq24$.

We next prove \eqref{rawcompact} for $R^{\rm o}$, with the same form of constants, and tight spatial moduli for this score on each compact away from equal times. Take $|s|,|t|\leq TN$ and $\theta\geq\delta>0$. We spell out the changes from the directed argument.
\begin{enumerate}
\item Use \eqref{eventrows} on $|x|,|y|\leq N^4$ by \eqref{ugrowth}, with $l=0,\pm1,\pm Kr$ as in that argument. For $|x|\leq 2r$ we can ignore $|y|>N^4$ when looking for calibrated terminals, by \eqref{polycut} with $B=2$. A first hit at the upper row gives $\ell_l=0$, and after the initial repair $\ell_l^{\rm o}\geq-N^{-1/6}$ at that station for large $N$, by \eqref{usamerow} at exponent $1/10$. These events are simultaneous over the grid in use with the same upper limiting error $C_{T,p}r^{-p}$, by the rapid bounds.
\item At $l=0$, $|x|\leq r$, the calculation of \eqref{outsiderow} confines this hit to $|y|\leq 2r$. Consequently some open terminal there gives $R^{\rm o}\geq -Cr^{7/8}-N^{-1/6}$. For $|x|\leq2r$, with $l=Kr$ and $K$ large depending on $\delta$, \eqref{reversepenalty} as in Section~\ref{sec:rows} forces the hit strictly to the right of the terminal window. With $l=-Kr$ it is strictly to the left.
\item Open crossings satisfy \eqref{latticeorder}. Paths with reversed pairs of ends meet by planarity, and exchanging tails preserves the sum and stays in the open slab. Taking near optimizers suffices even when the supremum is not attained. For $U_1,U_2$ and $V$ as there, take $V'$ to be the right hit from $U_1$. Subtract the potential difference at $l=Kr$. Since $\ell_l^{\rm o}(U_1,V')\geq-N^{-1/6}$ and $\ell_l^{\rm o}(U_2,V')\leq0$,
\begin{equation*}
 R^{\rm o}(U_2,V)-R^{\rm o}(U_1,V)
 \leq \sigma_l(U_2,U_1)+l(x_2-x_1)+N^{-1/6}\,.
\end{equation*}
The left hit from $U_2$ gives the other bound. These prove the first spatial modulus. Reflect the lattice through the origin and interchange the endpoints. The joint law of open scores is unchanged in the reflected frame, so we have the second modulus as well. The reflected estimate also bounds the variation over the terminal window of radius $2r$ by $C_{T,\delta}r^2$ off a further error of upper limiting probability $C_{T,p}r^{-p}$. Comparing with the high terminal and using $R^{\rm o}\leq\sigma_0$ for the upper bound proves \eqref{rawcompact}.
\end{enumerate}

\subsection{Agreement of the three restrictions}
On the same compact sets,
\begin{equation}\label{uopen}
 0\leq R-R^{\rm c}\leq R-R^{\rm o}\pto0
 \qquad\text{uniformly in the endpoints}\,.
\end{equation}
Take paths of cost within one of the plane infimum. By the open lower bound and \eqref{ugrowth}, with arbitrarily high limiting probability the centered score of every such path less $\sigma_0(U,V)$ is at least $-M$ for a fixed $M$, throughout the compact. This difference in scaled units is additive on consecutive portions with arbitrary time order, and each contribution is nonpositive by dominance.

Take a visit to the initial row at station $k$. Use \eqref{usamerow} with exponent $1/10$ on the portion through that visit. Then $|k-i|\leq N^{1/10}+2Ma/u_0$ simultaneously. A visit to the last row similarly satisfies $|k-j|\leq N^{1/10}+2Ma/u_0$ using the last portion, with the fixed origin in \eqref{umax} at $j$ and the two slopes interchanged in the comparison if the sign changes. In particular all such shifts vanish on division by $w$.

Keep the portion from the last visit to the initial row before the first hit of the upper row, up to that hit. It is an open crossing. The two outside portions have total centered score bounded above in scaled units by the sum of their centered potential differences. Both tend to zero in probability uniformly by the spatial modulus of $\sigma_0$ on a slightly larger compact. The central portion has score at most the open score at the shifted stations. Apply the open spatial modulus, then let the prescribed probability error tend to zero. This proves \eqref{uopen}.


\subsection{Time and the limiting profiles}

\begin{proof}[Completion of the proof of Theorem~\ref{und}]
\step{Tightness}
For every intermediate layer $u$ the plane scores satisfy
\begin{equation*}
 \ell_0(U,V)=\sup_{k\in\Z}\{\ell_0(U,(k,u))+\ell_0((k,u),V)\}\,.
\end{equation*}
Every path hits the layer and both portions are admissible in the plane. Conversely every concatenation is allowed. The equality follows after taking suprema and using additivity of the potential. We also have $\max_k\ell_0(U,(k,u))=0$ by calibration. These statements hold also for gaps of one in either piece.

By \eqref{uopen} the plane scores have the spatial estimates just proved. In the short-interval argument using \eqref{transcut} take $e_N=0$ and use \eqref{ugrowth} in place of \eqref{growrows}. Indeed for bounded $x$, with $z=(k-v_N u)/w$, $0<(u-s)/N<\epsilon$, the upper bound for $|z|\leq N^4$ from \eqref{penalty} is again
\begin{equation*}
 C'(1+\sqrt l)(1+|z-x|)^{3/4}-l|z-x|+Cl^2\epsilon\,,
\end{equation*}
on an event of arbitrarily high limiting probability, using the appropriate sign of $l>0$. Beyond this polynomial window \eqref{polycut} gives a bound tending uniformly to $-\infty$. Thus for each fixed $\gamma>0$ a large $l$ followed by small $\epsilon$ excludes all $|z-x|\geq\gamma$ from near maximization, by nonpositivity of the second term in the supremum and the lower bound on the long interval. A calibrated first hit also lies in $|z-x|<\gamma$. These two comparisons give the first time modulus from the first spatial one just as after \eqref{transcut}. Reflection gives the other time modulus. Interpolation and \eqref{uopen} yield joint tightness and equality in every limit.


\step{The common field}
Consider a subsequential limit $K$. As for directed paths, common translations pass by rounding one lattice translation for both ends. Superadditivity follows from the plane law and order from the open law. Open scores on disjoint time intervals use disjoint edges since there are no horizontal edges on the bounding rows. Rounding the time faces consistently, we get the required independence.

For the single-pair estimate take $h=t-s$ in lattice units, $h/N\to\theta>0$, and choose $\mu$ with $P'(\mu)=(j-i)/h$. The Taylor calculation in the proof of Theorem~\ref{directed} applies verbatim. To bound $R_\mu/h^{1/3}$ for this pair, use \eqref{rawcompact} and \eqref{uopen} with duration unit $h$ and parameter $\mu$, translating the start to zero. The constants in the limiting estimate are uniform in $\theta$. In fact the preceding estimates still apply with duration unit $h$ and the same cost law for $N$, uniformly when $N^{1/2}\leq h\leq N^2$. The cap is then bounded by $(\log h)^{C_0+1}$ for large $h$, all polynomial ranges are contained in fixed enlarged ones in $N$, and the intercept error still beats every power. This argument uses only the estimates after Proposition~\ref{ucurve} with $P$ fixed. Passing to open tails and integrating as in Section~\ref{sec:rows} gives \eqref{one} with $\lambda=1/(2P''(m))$.

In Proposition~\ref{escape} use open crossings in $S^n$ and their restriction to the transverse strip in $S_r^n$. These lists use disjoint independent edges between the two groups. Take plane scores for $P^n$. An exit hits the required unit neighborhood because single steps change transverse position by $O_h(N^{-2/3})$ at fixed scale $h$ in that proposition. Use the first such visit for \eqref{exit} and a visit to the cut for \eqref{cut}. The two plane concatenations are always allowed. This proves condition 2.

\step{A possibly dependent input}
Consider the field with time and space reversed and the two points exchanged, using plane scores. It has the same law as the plane field. Take the row
\begin{equation*}
 X_N(k/w)=a^{-1}\big(H^{m_N}_0(-k)-H^{m_N}_0(0)+m_N k\big)\,,
\end{equation*}
with linear interpolation. The moduli of the potential proved above give tightness in $C(\R)$, and \eqref{umax} gives uniform integrability of compact suprema. By \eqref{pricepower} on $n=\lfloor Mw\rfloor$ for each fixed $M>0$, the same price argument as in Corollary~\ref{price} gives $X_N\tod B_{D(m)}$. Here one can change $D(m_N)$ to $D(m)$ by Corollary~\ref{ureplace}. We have made no independence assertion about this row and the reversed kernel.

For each $h>0$, put $s=-\lfloor Nh\rfloor$ and $U=(i,s)$. By calibration and dominance
\begin{align*}
 \max_{j\in\Z}\left\{X_N(-j/w)+R(U,(j,0))\right\}
   &=a^{-1}\big(H^{m_N}_s(i)-H^{m_N}_0(0)+sP(m_N)-m_N i\big)\,.
\end{align*}
The left side evolves $X_N$ through the reversed kernel to the reflected transverse position of $U$. The right side after pinning at the nearest station to zero in moving coordinates has the translated reflected row law, with pin error at most one mesh spacing. For each bounded set of the terminal positions the equality is unchanged on restricting to $|j|\leq 2rw$ with upper limiting failure probability at most $C_{h,p} r^{-p}$ for all sufficiently large $r$. Indeed the argument of \eqref{outsiderow} with \eqref{ugrowth} and \eqref{polycut} confines a calibrated first hit there.

For each fixed $h$ pass to a joint subsequential limit with this row. By time translation the limiting kernel can be coupled as $K_{-h,0}$ with an input $U_h$ of law $B_{D(m)}$. One may extend the coupling to the whole field by conditional distributions. Compact maxima pass to the limit. The full maximum in the limit is attained locally uniformly in a finite random window by \eqref{boxes} and \eqref{Ucost}, the latter by Brownian reflection. Increasing $r$ gives $\pin V_{0,h}U_h\law B_{D(m)}$. The coupling may vary with $h$. Proposition~\ref{past} now shows that $X_0$ in that proposition has this same Brownian law. In particular condition 3 holds with an independent input and condition 4 follows from Brownian increments. Theorem~\ref{ct} finishes the proof.
\end{proof}

