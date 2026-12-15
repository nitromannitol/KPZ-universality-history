
\section{Scales and stationary increments for useful costs}\label{sec:uscales}

We prove the initial estimates needed to study a stationary row at a large cap. At each single finite cap we can use the first theorem in Section F12 of \citet{U}. Its constants may depend on moments which tend to infinity with the cap. We need the estimates at heights at which the cap is admissible, uniformly there. We give the changes to the proofs in M and Section F12. We can keep one common cap in each argument about random scores.

\subsection{Open crossings}

For a finite cap $B$ put $A_*=\mu_B(1,0)$, $f(v)=-\mu_B(v,1)$ and $b(d)=\sup_v(f(v)-dv)$. A label $d$ will satisfy $|d|\leq A_*-\rho_*$ for a fixed $\rho_*>0$. Write $\psi_d(v)=b(d)+dv-f(v)$ and $\ell_d(s)$ for the length of $\{\psi_d\leq s\}$. Each maximizer $v(d)$ in the definition of $b(d)$ is called a contact. By the norm bounds the contacts are bounded, $b(d)\leq-c<0$ uniformly and $(-d,-b(d))$ is a supporting functional for the norm, with
\begin{equation}\label{usupport}
 \mu_B(x,t)+dx+b(d)t\geq0\,.
\end{equation}
Indeed this follows by homogeneity for $t>0$. At $t\leq0$ use $\mu_B(x,t)\geq A_*|x|$, and use $\mu_B(v,1)\geq A_*\max(|v|,1)$ in the other assertions. In fact the left side is at least $c(|x|+|t|)$ when $t\leq0$ or $|x|\geq C_1t$ for large fixed $C_1$.

Write $R(\pi)$ for the negative cost of a path minus $dx+b(d)t$ at displacement $(x,t)$. Let $S_{s,t}(i,j)$ denote the open cost from $(i,s)$ to $(j,t)$ at this cap. Use the scales of M2.5, with $m$ now denoting a height,
\begin{align*}
 R_i^m(y)&=-S_{0,m}(i,y)-d(y-i)-mb(d)\,,&
 U_i^m&=\max_y R_i^m(y)\,,\\
 a_m(y)&=-\E R_0^m(y)\,,&
 e_m&=\min_y a_m(y)=a_m(j_m)\,,\\
 d_m&=\E|U_0^m|\,,&
 A_m&=m^\xi+e_m+d_m\,,\qquad \xi=1/16\,,\\
 w_m[V]&=\#\{y:a_m(y)\leq2V\}\,,&
 w_m&=w_m[A_m]\,.
\end{align*}
Use the least minimizer $j_m$, and take $m\geq2$ except for scores and $d_m$, for which we include identity and vertical crossings at heights zero and one, allowing score $-\infty$ for inaccessible pairs. All path optima use simple paths with an arbitrary measurable choice among ties.

\begin{proposition}\label{uscale}
At all sufficiently large $m$ with $B$ admissible at $m$ the following estimates hold uniformly.
\begin{enumerate}
\item With $\nu_0=j_m/m$, $u(i,t)=i-\nu_0t$, $A_m\leq V\leq H_0m$ for fixed $H_0$, $W=w_m[V]$ and $\gamma\in\R$, take the simple paths inside the slab $0\leq t\leq 2m$ starting with $|u-\gamma|\leq W$. Then
\begin{align}
 \PP\left\{\sup_\pi\left(\frac{R(\pi)}{V}
       +c\frac{\diam_u\pi}{W}\right)>z\right\}
     &\leq Ce^{-cz}\qquad(z\geq0)\,,\label{udiam}\\
 \PP\{X<-t(A_m+\E|X|)\}
     &\leq Ce^{-ct}\qquad(t\geq1)\,,\label{ulow}
\end{align}
where $\diam_u$ denotes the range of $u$ on the path and $X=U_0^m$ or $R_0^m(y)$ at every station $y$.
\item For positive constants $c,C,\zeta,\eta$, with the preceding range of budgets,
\begin{align}
 A_m&\leq C\sqrt m\log^C(2+m)\,,&
 A_m^2w_m&\geq cm\,,& w_m&\geq cm^{1/3}\,,\nonumber\\
 w_m/A_m&\geq c m^\zeta\,,&
 W&\asymp m\ell_d(V/m)\,,\label{uwidth}
\end{align}
and
\begin{equation}\label{ucenter}
 |mx-j_m|\leq C W(1+m\psi_d(x)/V)\qquad (x\in\R)\,.
\end{equation}
For $N\geq m$, at the same cap,
\begin{equation}\label{uratio}
 c\leq\frac{A_N}{A_m}\leq C(N/m)^{1-\eta}\,,
 \quad c\leq\frac{w_N}{w_m}\leq CN/m\,,
 \quad \frac{w_N}{A_N}\geq c\frac{w_m}{A_m}\,.
\end{equation}
\item The norms $\mu_B$ for all $B\in[B_0,\infty]$ have H\"older gradients on the unit circle with common constants and exponent $\omega>0$.
\end{enumerate}
\end{proposition}


\begin{proof}
\step{Trials inside thin slabs}
Fix $0<\delta<\xi/8$. We first give a replacement for the mean and tail bounds on prescribed coordinate trials used in M4. Set $D=\lceil m^\delta\rceil$. In a strip of interior rows $1,\ldots,r-1$ with $r\geq4D$, join two sites on these rows at coordinate displacement of length at most $D$. There is a trial of cost $\leq CD$ inside the strip and within distance $C'D$ of the initial site, with failure probability at most $C e^{-c D^{1/4}}$. Apply Lemma~\ref{ujoin} at radius $D$ with parameter $D^{-1/8}$, using straight traces to distance $\lceil C_1D^{7/8}\rceil$ on the respective rows. The attachments have total cost $O(BD^{7/8})=O(D)$. Even on failure use a coordinate trial at cost $BD$ for the indicated coordinate displacement. Therefore the least cost $Z$ in this box satisfies $\E e^{Z/D}\leq C$.

Divide longer coordinate segments into pieces of length $D$ and one shorter piece. The trials at positions of the same residue modulo a fixed sufficiently large integer are independent, by their spatial restriction. Hence the exponential moment of the sum divided by $C'D$ for a segment of length $l$ is at most $C^{1+l/D}$ by H\"older's inequality. In particular, for $r\geq4D$, with $i,j$ arbitrary,
\begin{equation}\label{openexp}
 \PP\{S_{0,r}(i,j)>C t(r+|j-i|)\}
       \leq C\exp(-c t(r+|j-i|)/D)\qquad(t\geq1)\,.
\end{equation}
Use two coordinate segments and the two mandatory steps, with a union bound and $B=o(D)$. Also, with rapid error at $m$ all horizontal connections of length $l$ on the first and last interior rows in polynomial boxes can be made at cost $C(l+D)$, by using just the initial trial bounds for all pieces. The connections can visit other interior rows.

For an arbitrary path $\pi$ between rows $s<t$ take the piece $\pi^\circ$ between its last bottom visit before its first top hit and that hit. Let $B_\pi$ be the sum of absolute horizontal displacements of the omitted parts. The estimates (M4.2) and (M4.3) in the following form now hold in polynomial boxes with rapid error,
\begin{equation}\label{hittransfer}
 R(\pi)\leq R(\pi^\circ)-cB_\pi+CD\,,
 \qquad R_{\rm open}\geq R(\pi^\circ)-C(B_\pi+D)\quad(t-s\geq4D)\,,
\end{equation}
where the first holds at every height and $R_{\rm open}$ is the maximal open score between the original endpoints. Only the endpoints and the two visits have to lie in the box. Indeed by \eqref{lowuniform} and the cone bound after \eqref{usupport}, paths of displacement $(x,h)$ with $h\leq0$ or $|x|\geq C_1 h$ score at most $-c(|x|+|h|)+CD$. Use nonnegativity at distances below $D$. For the second inequality replace the two end steps by mandatory steps at the required stations, join inside and erase loops.

\step{The means}
We have $a_m(y)\geq m\psi_d(y/m)$ by \eqref{absbias}. At $|y|\geq C m$ this is at least $c|y|$, and
\begin{equation}\label{farfree}
 \PP(R_0^m(y)>-c'|y|)\leq Ce^{-c'|y|}\,,
\end{equation}
by \eqref{lowuniform}. Together with the deterministic vertical trial of cost $\leq Bm$ this gives attainment and integrability of the free score and optimizing displacement. The same assertions hold for smaller heights, also with just the bound $B$. The stopped traversal argument of M4.1 applies with \eqref{lowuniform} and \eqref{usupport}. In particular $\E U_0^r\leq0$,
\begin{equation}\label{usubadd}
 B_r'=r^\xi+e_r+\E(U_0^r)^-\leq A_r\leq 2B_r'\quad(r\geq2)\,,
\end{equation}
and each summand of $B_r'$ is subadditive, by concatenation above a selected station. We distinguish $B_r'$ from the cap $B$.

To bound $A_m$, take the nearest station to $mv(d)$ and the plane optimizer there as in M2.5. Its score is at least $-C\sqrt m\log^C(2+m)$ by \eqref{adequate}. Throughout a box of radius $C'm$ all scores are at most $C\sqrt m\log^C(2+m)$ by the same estimate and \eqref{usupport}. The plane optimizer lies in that box by \eqref{longcheap}, all with rapid error. Thus $B_\pi\leq C\sqrt m\log^C(2+m)$ by the first part of \eqref{hittransfer}, and the second gives the same bound for the negative part of the open score. The trial bound $O(Bm)$ suffices on failure. For the free positive part use the box upper estimate and sum \eqref{farfree} outside against $C(m+|y|)$. This proves the first estimate in \eqref{uwidth}.

The function $a_m$ is discretely convex by the open ordered crossing inequality of M2.4 and translation invariance. Its first differences are bounded by $C+B$ up to a fixed factor by changing the last step, and are bounded uniformly on $|y|\leq C_2m$ for each fixed $C_2$. For the latter use $0\leq a_m\leq C_3 m$ throughout $|y|\leq (C_2+1)m$ by \eqref{openexp}, and take secants. Hence $|j_m|\leq Cm$ and $cV\leq W\leq Cm$ for $A_m\leq V\leq H_0m$, using the growth at infinity. These are the estimates in (M4.1) with a possibly larger power of the logarithm. At unrestricted $V\geq A_m$, extending the interval defining $W$ by one station still gives mean deficits $O(V)$ since $B=o(A_m)$.


\step{A tail from a fixed probability}
The proof of the first theorem of Section F12 of \citet{U}, paragraphs on the bound before comparing widths and on bands, gives
\begin{align}
 \max_{r\leq4m}d_r&\leq C A_m\,,\label{dall}\\
 \PP(R_0^r(y)\geq-H)\geq\alpha
 \quad&\Longrightarrow\quad
 \PP(R_0^r(y)<-t(H+A_m))\leq C_\alpha e^{-c_\alpha t}\,,\label{bandlow}
\end{align}
for $4D\leq r\leq4m$, $H\geq0$, $\alpha>0$, $t\geq1$ in \eqref{bandlow}. To check this transfer, the first and last visits to row $r$ on the crossing at height $8m$ use the horizontal estimate preceding \eqref{hittransfer}, with error $O(D)$. The height $8m$ path is confined to a polynomial box with rapid error by \eqref{longcheap} and a trial costing $O(Bm)$. Thus the Jensen argument there gives \eqref{dall}, using \eqref{usubadd} and including small $r$. In particular stopping at the first large free score and appending an independent free crossing shows that
\begin{equation*}
 \PP\{\max_{l\leq4m}U_0^l>z A_m\}\leq C/z\qquad(z\geq1)\,.
\end{equation*}
For $|y|\leq C_4 m$ this bounds every prefix and reversed suffix of a successful simple crossing as there, using the same polynomial confinement and horizontal estimate. Thus with probability at least $\alpha/2$ there is a crossing in the finite box with no segment scoring below $-C_\alpha(H+A_m)$. The edge bound $B+C=o(A_m)$ ensures disjoint bands of the required width for the opposite event. The disjoint certificates are for failure of this crossing test and use strict inequalities as in the cited proof, including at atoms. This gives \eqref{bandlow} in the stated box. For $|y|>C_4m$ with $C_4$ sufficiently large, \eqref{farfree} at height $r$ forces $H\geq c|y|$ for large $m$, and \eqref{openexp} gives the asserted bound. This is the only change in the band argument for far stations. Take $r=m$, $H=2\E|R_0^m(y)|$ for \eqref{ulow}, testing also $y=j_m$ for the free case.


\step{Following the exit argument of M4}
Use \eqref{bandlow} as in Section F12 to obtain (M4.8) at $r=m$, by integrating to bound $a_m(y)$. This and \eqref{dall} give (M4.9). The proof of (M4.10) at $4D\leq r\leq m$ uses \eqref{bandlow} with $H=CA_m$ and $\alpha=1/32$. For $r<4D$, a median free displacement $k_r$ has absolute value at most $C B r$ by the vertical trial and \eqref{farfree} at $r$ (take $k_1=0$). Thus the deterministic trial to $k_r$ costs at most $C B^2 D=o(A_m)$. This supplies the mean bound needed for the additivity argument modulo $m$ there.

Now apply M4.5 to obtain \eqref{udiam}. For (M4.11) the extra affordable station uses the bound $C V$ just proved. In extending paths at both ends use (M4.10), the height comparisons and the stopped traversal. In the test for a large transverse displacement, the only use of (M4.3), the displacement has magnitude at least $c L W$ and score at least $-L^{3/4} V$ for a large constant $L$ (called $D$ there). Since $W\geq cV$ and $D=o(V)$ in our notation, the cone estimate forces height at least $c' L W\geq4D$, with rapid error at fixed sufficiently large $L$. Thus \eqref{hittransfer} suffices. The remaining disjoint occurrence and summation argument is unchanged.

The proof of (M4.14) by lowering costs on disjoint triples of tiles in Section F12 gives $A_m^2 w_m\geq cm$, hence $w_m\geq c m^{1/3}$. Its hypotheses are \eqref{udiam}, $w_m\geq c A_m$, the good tiles in Lemma~\ref{capsall}, and positive probability to sample a cost below $a+\epsilon/2$ with $\epsilon$ from those tiles. All hold uniformly. The selected path segments for replacement are between interior vertices since the triples containing the endpoints are omitted and the boundary vertices have degree one.

Use (M4.15) through (M4.17) for \eqref{ucenter} and the assertion about $\ell_d$ in \eqref{uwidth}. Those proofs use the disjoint occurrence estimate of M4.5 with \eqref{udiam}, \eqref{hittransfer}, \eqref{adequate} and \eqref{longcheap}. In the limit with the number of exits tending to infinity at fixed $m$ the cap stays fixed. To compare $m$ to each $N\geq m$, (M4.10) at $N$ and \eqref{dall} there give $A_m\leq C A_N$. Conversely use this bound up to $\lceil N/m\rceil m$ from $N$, and \eqref{usubadd}, giving $A_N\leq C(N/m) A_m$. The width and ratio comparisons in \eqref{uratio} follow exactly as in (M4.18), by contraction of convex sublevels and monotonicity. No change of cap occurs.


\step{Two uses of a short strip}
For the strict improvement on the linear growth bound for $A_N/A_m$ and for the power estimate on $w_m/A_m$ use M5 with the argument of Section F12 under the heading on two small mean deficits. Here are the details about uniformity.

First, on every sequence with $m^\xi+d_m=o(A_m)$, at a common cap admissible at $m$, one cannot have for each small fixed $\epsilon>0$ a height $h\leq m$ with $A_h\leq\epsilon A_m$, $w_h\geq c_\epsilon w_m$ and with the cap also admissible at $h\to\infty$. Indeed (M4.8) localizes crossings scoring at least $-\epsilon A_m$ to $O(w_m)$ stations except with probability at most $1/2$. Such crossings exist with probability tending to one. By positive association of failure events, some fixed interval of $w_h$ stations must then succeed with probability tending to one, using the bounded cover as in Section F12. Append the independent crossing to a common target $y$ from the reflected affordable interval at height $h$. The expected loss in score is at most $2A_h$ and the expected negative part at most $3A_h$. By \eqref{bandlow} with $r=m+h$, $H=\epsilon A_m+6A_h$, $\alpha=1/3$, the negative part of $R_0^{m+h}(y)$ has second moment at most $C A_m^2$. Thus
\begin{equation*}
 e_{m+h}\leq\epsilon A_m+2A_h+o(A_m)\,,
 \qquad d_{m+h}\leq2(d_m+d_h)\,.
\end{equation*}
The latter follows from the subadditive summand in \eqref{usubadd}. This contradicts $A_m\leq C A_{m+h}$ for small enough fixed $\epsilon$.

For (M5.1) take the supremum of $B'_{K m}/(K B'_m)$ over $m$ large and caps admissible at $m$. A strict bound below one at a fixed power of two $K$ suffices, since admissibility persists at larger heights. Otherwise for $K=k^2$ along powers of two $k\to\infty$, take sequences with the ratio tending to one. The upper bound in \eqref{uwidth} still forces $m\geq k$ eventually. Hence the proof in M5 with $n=km$ uses only the same admissible cap at all its fixed dyadic multiples of $n$. It uses \eqref{ulow} and the impossibility of (M4.16) obtained from the exit argument above. In the case $b^*=0$ there, apply the preceding short strip argument at $n$ with $h=\tau n$ for small fixed dyadic $\tau>0$, as in Section F12. This proves the first bound in \eqref{uratio}.

For the power lower bound on $w_N/A_N$ use a putative sequence $w_N/A_N=N^{o(1)}$ with $B$ admissible at $N$. Then $A_N\geq N^{1/3-o(1)}$. At the record levels $K^j\in[N^{1/10},N^{1/5}]$ of M5 the first powers of two $m_j$ with $A_{m_j}\geq K^j$ satisfy $N^{1/12}\leq m_j\leq N$ for large $N$. Indeed $A_r\leq C B r$ by \eqref{usubadd} and coordinate trials, and the last power of two below $N$ suffices by the cost bound in \eqref{uratio}. Thus all estimates used in the selection of the block with small variation, and on that block, apply at this cap with enlarged admissibility constants fixed before $K$ is chosen. In particular $w_{m_j}/A_{m_j}\leq C w_N/A_N$.

Use the proof of (M5.2)--(M5.7). At slopes tending to the label boundary in the connection argument following (M5.4), the horizontal trials of length between $r$ and $2r$ with $r$ of order $(m\ell_d(A_m/m))^{1/3}$ have mean excess $O(\sqrt r\log^C(2+r))$ even when restricted to balls of radius $C'r$. Indeed $r$ is at least a fixed power of $N$, so use \eqref{adequate}, \eqref{longcheap} and the bound $2Br$ on failure. This still gives error $o(m\ell_d(A_m/m))$ there, including the two vertical attachments. In (M5.5) for a side with $\alpha_\sigma=0$ use \eqref{bandlow} at $m/2\leq r\leq2m$ to exclude a positive limiting chance of score at least $-T'A_m$ at $a_r(z_0)/A_m\to\infty$. After (M5.5) use the short strip argument again with $m=m_{j_*}$, $h=m_{j_*-a}$ for fixed large $a$. As checked in Section F12 the ratios $A_h/A_m$ and $w_h/w_m$ are then comparable to $K^{-a}$. This gives $\liminf d_m/A_m>0$ there. All remaining estimates for the successive exits use heights comparable to $m$ and (M4.15), \eqref{udiam}, \eqref{ulow} and \eqref{hittransfer}. The contradiction after (M5.7) therefore proves \eqref{uwidth} with some $\zeta>0$.

\step{All caps}
For each $B\in[B_0,\infty]$ take $\bar B=\min(B,\log^2(2+m))$. On bounded velocity intervals, including all contacts at a fixed positive label margin, the functions $\psi_d$ at $B$ and $\bar B$ differ by less than every inverse power of $m$ by \eqref{capsdiff}. In this comparison the margin at $\bar B$ can be halved. In the last argument of M5 take $m=\lceil h^{-2/\zeta}\rceil$ as there, using the exponent for this smaller margin and these caps. Use the interval $J$ spanned by stations divided by $m$ in the definition of $w_m$ at $\bar B$. On $J$ the deficit at $B$ is at most $3A_m/m$ with $A_m$ taken at $\bar B$. Hence the supporting slope bound on its middle half is still $C A_m/w_m\leq C h^2$. The same separation argument yields differentiability and the H\"older estimate at the original margin. The family of norms is compact on the unit circle by \eqref{capsdiff} and
\begin{equation*}
 \mu_B\leq\mu_{B'}\leq (B'/B)\mu_B\qquad(B\leq B'<\infty)\,.
\end{equation*}
Thus the uniform margin on $|v|\leq1$ and the passage to all directions in the last paragraph of M5 apply. This proves the proposition.
\end{proof}


