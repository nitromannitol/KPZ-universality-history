
\subsection{All endpoints and subintervals}\label{sec:ureg}

We record the bounds from M8.5--M8.7 that follow before the high crossing test. This also specifies the uniformity used below. Write $x=(i-\rho t-b_0)/W$ at a vertex $(i,t)$ for an arbitrary origin $b_0$. Use a deterministic interval of $T$ levels of height difference, with $B$ admissible at $T$.

\begin{proposition}\label{umod}
For $D\geq2$, take the open or plane scores $K$ in this interval, at $|x|\leq D$ for both endpoints and duration at least $\max(2,T/D)$. For some $\theta>0$ and $P<\infty$, for every $1\leq p<\infty$,
\begin{equation}\label{uallends}
 \left\|\sup_u |K(u)|+\sup_{u\ne u'}
       \frac{|K(u)-K(u')|}{|u-u'|_1^\theta}\right\|_p
       \leq C_p D^P A\,,
\end{equation}
where $u$ lists the two pairs of coordinates $(x,t/T)$. Simultaneously for all walks within the interval, with $l$ equal to one plus the range of their levels, for either endpoint $x_e$,
\begin{equation}\label{upiece}
 R(\pi)/A\leq C Y(l/T)^\theta\log(2+|x_e|)
       -c(T/l)^\theta\diam_x\pi\,.
\end{equation}
Here $Y\geq1$ has a uniform stretched exponential tail, and an exponential tail suffices for simple paths.
\end{proposition}

\begin{proof}
\step{Paths}
For \eqref{upiece} apply (M8.29). Indeed \eqref{upower} and \eqref{uallvar} give, at $T^{1/32}\leq h\leq T$,
\begin{equation}\label{usmall}
 A_h/A+\Delta_T/\Delta_h\leq C(h/T)^{\kappa/2}\,,\qquad
 (W/T)/(w_h/h)\leq C(h/T)^\kappa\,,
\end{equation}
for a common $\kappa>0$. As there, cover the ranges $h/2<l\leq h$ by slabs of height $2h$, doubling from $\lceil T^{1/32}\rceil$ and including all smaller $l$ in the first group. In each group for $x_e$ in one unit interval there are only polynomially many tests in $1+T/h$ in \eqref{udiam}. For either end the frame change is $O(w_h)$ in raw units by \eqref{ucenter}. Summing with thresholds $C z\log((2+|x_e|)(2+T/h))$ and reducing the exponent in \eqref{usmall} gives \eqref{upiece} for simple paths with exponential tail, since $h/T\leq C(l/T)^{31/32}$. For walks split at the farthest transverse distance from the tested endpoint and erase loops on each part. The retained diameter on the adjacent part is at least half the original one. The extra $\log(1+\diam_x\pi)$ from testing the other part at the split is absorbed by half the retained penalty with at most a squared multiplier, proving the assertion.

\step{Nearby slopes}
We give explicitly the comparisons used in (M8.17) and (M8.19)--(M8.21). At each admissible $U$ let $R_*=w_U/U$ and $\Delta_*=\Delta_U$. For $|e-d|\leq10\gamma\Delta_*$ with fixed small $\gamma>0$, the scales at $U$ are comparable for $d,e$ by (M8.2), and $|v(e)-\rho|\leq CR_*$. For $0<u\leq\gamma$, $|e-d|\leq4\gamma\Delta_*$,
\begin{equation*}
 v(e-u\Delta_*)-v(e+u\Delta_*)\geq c u^P R_*\,.
\end{equation*}
Indeed choose $h=\lceil U(C_1/u)^{2/\kappa}\rceil$. The derivatives $f'$ in the middle half of the affordable interval at $h,e$ in speed units belong to $[e-u\Delta_*,e+u\Delta_*]$, by secants using $\psi_e\leq2A_h(e)/h$ and $\Delta_h(e)\leq C\Delta_*(h/U)^{-\kappa/2}$. The length is at least $c w_U/h$ by \eqref{uratio}. Inversion proves the claim. We also have
\begin{equation}\label{useparate}
 w_h(e)/h\leq C R_*(h/U)^{-\kappa}\qquad(h\geq U)\,,
\end{equation}
by \eqref{upower}. Thus every $e=d-\sigma r\Delta_*$ with $r\in[\gamma,2\gamma]$ gives $cR_*\leq\sigma(v(e)-\rho)\leq CR_*$ for $\sigma=\pm1$. For (M8.21) take $r_l=\gamma+\gamma/(l+1)$. Successive speeds are separated by at least $c R_*(l+1)^{-2P}$ and by $c R_*$ from those with $r\in[\gamma/4,\gamma/2]$. This proves all the comparisons there with $4\varepsilon'<\kappa$ and small $c'$ by \eqref{useparate}. For (M8.17) take $U$ a dyadic height of order $T(CL)^{-2/\kappa}$ for $L\geq2$, $T$ larger than a sufficiently large power of $CL$. By \eqref{usmall} we have $U\geq\sqrt T$, $U\leq T/L$, $R_*\geq L W/T$ on increasing $C$ and the threshold on $T$.

\step{Rays}
Equations (M8.23)--(M8.26) hold here. For the spatial oscillation at each admissible height $h$ we can use
\begin{equation*}
 \left\|\osc_{[a,a+k]} Z^{B,d}\right\|_p\leq
 C_p A_h\left((k/w_h)^{1/8}+(k/w_h)^{1/2}\right)\,,
\end{equation*}
for all integer $k\geq1$, by \eqref{uallvar} for $k\geq h^{1/32}$ and the bound $C B k$ below. This gives (M8.25) even without its factor $1+h/U$ by summing over shells, for every $\beta'>1/2$. For a single reference vertex on each of two rows separated by $h$, with displacement $j_h$, the centered height difference is bounded below by the open score, of negative part $O(A_h)$ in all fixed moment norms. Allow $w_h$ consecutive terminals about the reference terminal. On the event of (M8.25) for the two reference vertices with parameter $z\geq1$, and with the open lower bound $-zA_h$, each calibrated segment to its first earlier hit has score at least
\begin{equation*}
 -C z A_h(1+D'/w_h)^{\beta'}\,,
\end{equation*}
in upward orientation, where $D'$ is its transverse diameter in the $j_h/h$ frame. With rapid error in $h$, these segments stay within $h$ levels of the terminal, by the ray cone estimate in Proposition~\ref{urow} and Corollary~\ref{angsum}. A longer radial excursion to distance $r\geq C h$ has probability at most $C_b r^{-b}$ for every $b$ by the same cone test at radius $r$, where the cap is still admissible. Thus \eqref{udiam} gives
\begin{equation*}
 D'\leq C z^{1/(1-\beta')} w_h\,,
\end{equation*}
except with probability $C_b(z^{-b}+h^{-b})$. By \eqref{ucenter} this is (M8.26). It also gives the bounds in every moment norm for a single ray and the centered reference difference in units $w_h,A_h$, using the radial tail on cone failure and the deterministic $C B h$ bound on the latter difference. To integrate at arbitrarily large $z$ use the inequalities with error $C_b z^{-b}$ on the event of the cone test. This proves (M8.24) by \eqref{usmall} when $h\geq T^{1/32}$. At smaller heights use the radial test from $C T^{1/32}$ and the deterministic bound. In all cases use \eqref{ucenter} and the oscillation estimate to move the reference station to the nearest one on the line of speed $\rho$.

\step{Regularity}
We can now apply the proof of (M8.27). Its estimate for one pair is \eqref{ulink}. For spatial variations on two prescribed levels the two nearby labels at $U$ chosen with $L=(CD)^{M_1}$ give first hits on opposite sides of the window, using \eqref{useparate} and (M8.26) just proved. All scale changes are polynomial in $D$, since $T/U$ is. The repair of Proposition~\ref{urow} costs $C B\log^2(2+T)=O(T^{\xi/2})$ with rapid error. For all chords of bounded speed in that proof the gradient lies at a positive label margin by compactness and strict convexity, so this repair applies. Open ordered crossings bound the terminal variations by the two potential increments as in M8.7. Those spatial H\"older bounds follow from the oscillation estimate by the dyadic proof there. The argument with increasing radii to remove the exceptional event uses only the deterministic trial for $T$ bounded by a power of the radius.

For the time variations, use \eqref{usmall} and the trial to $j_h$ at the intervening duration $h$ from $T^{1/32}$ onwards. For smaller $h$ use vertical steps at cost at most $Bh$, with transverse error $O(h)$, including $h=1$. The opposite comparison at the first hit uses \eqref{upiece}, then the plane to open repair for the suffix on the event of bounded speed. The required power decay of $W/T$ was proved after \eqref{upower}. The spatial estimate at the random hit, subdivision of the four endpoint coordinates and absorption of the repair in the modulus at the mesh are now exactly the last arguments of M8.7, using $A\geq cT^{1/4}$ and $W\leq CT$. This proves \eqref{uallends} in both geometries.
\end{proof}

