
\section{What an affine interval would imply}\label{sec:face}

\begin{proposition}\label{affine}
Suppose the contacts of $m$ contain an interval of positive length.
For every closed subinterval $[a,b]$ of positive length in its
interior,
\begin{equation}\label{smallloss}
       \max_{ah\le j\le bh}(-\E K_h(j))=o(\sqrt h)\,.
\end{equation}
The maximum is over integer stations. This conclusion uses no
association.
\end{proposition}

\begin{proof}
Choose interior contacts $v_-<a<b<v_+$.
Set
\[
 R_t=1+\max\{-\E K_h(j):1\le h\le t,\ ah\le j\le bh\}
\]
with empty maximum zero. All the terms are nonnegative by
\eqref{firstorder}. If \eqref{smallloss} fails, there are arbitrarily
large integers $t$ at which, with a fixed $c_0>0$,
\begin{equation}\label{recordR}
 R_t\ge c_0\sqrt t,\qquad R_h\le(h/t)^{1/4}R_t\quad(1\le h\le t).
\end{equation}
Indeed at a violating index maximize $R_h/h^{1/4}$ up to that index.
The resulting indices diverge and satisfy both inequalities. Work
along this sequence. For large $t$ the maximum defining $R_t$ is
attained at duration $t$ by the strict inequality $R_{t-1}<R_t$.

\step{Two good displacements}
Fix $0<\rho<1$. For every integer $H$ with $\rho t\le H\le t$
we claim that there are displacements $j_-\le aH$ and $j_+\ge bH$
in $[0,H]$ with
\begin{equation}\label{bothwings}
        \max(-\E K_H(j_-),-\E K_H(j_+))=o(R_t)
\end{equation}
uniformly over this range. Suppose for instance that on a subsequence
all $j\ge bH$ have loss at least $\epsilon R_t$, $\epsilon>0$ fixed.

Take $l=\lfloor\delta H\rfloor$, $h=H-2l$, with $\delta>0$ a small
constant, to be fixed. Divide space into consecutive equal cells of
integer length $d=\lfloor(b-a)l/10\rfloor$ indexed by $\Z$, using
$[id,(i+1)d)$ for cell $i$. Let $Z_{ij}$ be the maximum of the
centered scores over pairs of stations in cells $i,j$ at the two
ends of a slab of length $h$. Keep only possible transitions.
Choose a number $b'\in(b,v_+)$. Call a transition large if
$(j-i)d\ge b'h$. For $\delta$ sufficiently small, extending a
large transition by two links of length $l$ with velocities in
$[a,b]$ always gives displacement at least $bH$, since
$b'h-d+2al>bH$.

\step{Extensions}
For a fixed transition choose deterministic stations $u,w$ and
$k=\lfloor\sqrt H\rfloor$ such that all the translations
$(u+r,w+r)$, $0\le r<k$, can be linked to the two cells in the
outer slabs of length $l$. Every station in either cell must be usable
with every translation, at velocities in $[a,b]$. For example, align
the middle translation with the two cell centers using displacement
$(a+b)l/2$ at each end, rounding to integers. The slack exceeds
$d+k+2$ for large $H$. Thus $J=w-u$ is an admissible displacement,
at least $bH$ for a large transition.

Choose stations attaining $Z_{ij}$ from the middle slab alone.
Attach the $2k$ prescribed links from and to these stations.
Their average cost $D$ is the negative of the sum of their centered
scores divided by $k$. Given the middle slab,
\[
       \E[D\mid\text{middle}]\le 2R_l,\qquad
       \Var(D\mid\text{middle})\le C l .
\]
Use the first bound in \eqref{varav} at $k=1$ and the triangle
inequality in second norm. All links use fresh data, although they
need not be independent of each other. Concatenation for each
translation gives $Z_{ij}\le Z+D$, where $Z$ is the average of
the whole scores with law $Z_{H,J,k}$. For sums only the terms
passing through the two chosen stations are needed.

Fix $\alpha>0$ small compared with $\epsilon$ and the distances
between the speeds, before choosing $\delta$. By \eqref{recordR}
and the conditional bounds, $\PP(D\le\alpha R_t\mid\text{middle})
\ge1/2$ when $\delta$ is sufficiently small. Thus for $z>0$,
\begin{align}
 \PP\{Z_{ij}>\E K_H(J)+(\alpha+z)R_t\}
 &\le 2\PP\{Z-\E Z>zR_t\}\nonumber\\
 &\le \min(o_t(1),Cz^{-4}),\label{smallcell}
\end{align}
where the first entry tends to zero for each fixed $z$, uniformly
over the cells, by \eqref{varav}. This argument uses no independence
of $Z$ and $D$. Crucially, one success of the middle slab can be
used for the \emph{entire} translated average.

\step{All successive choices}
On each of $N$ consecutive slabs of length $h$ put
\[
 Y_{ij}=(Z_{ij}/R_t-\alpha+
                       \epsilon\ind_{\{\text{large}\}})^+.
\]
These nonnegative errors have the tail bound \eqref{smallcell} by
the loss assumption at $H$ and $\E K_H(J)\le0$. All cells on the
same slab may be dependent. Starting at station zero, the expected
maximum of the sum of these errors over possible lists of $N$
transitions is $o_t(1)N$, uniformly in $N$. Indeed at threshold $z$,
denote the upper probability bound by $p_t(z)$. To record $r$ exceedances
choose $r$ slab indices and $r$ nondecreasing entrance indices between
zero and $C_\delta N$, since the station is nondecreasing. Each exit
has at most $C_\delta$ choices. Independence between slabs gives
probability at most
\[
             \min\{1,(C_\delta N\sqrt{p_t(z)}/r)^{2r}\}.
\]
Sum in $r$ as in Lemma~\ref{av} and integrate in $z$. Dominated
convergence applies with the majorant $C_\delta\min(1,z^{-2})$.

To reach $\lfloor v_+ Nh\rfloor$ a positive fraction $\beta$ of
the transitions must be large for $N$ large. Indeed the total cell
displacement differs from $v_+Nh$ by at most $d+1$, a small transition
advances less than $b'h$ and any advance is at most $h+d\le2h$.
We can use $\beta=(v_+-b')/4$, independent of small $\delta$.
Bounding the score by the sum along a best list, and for logarithmic
sums counting at most $(h+1)^N$ lists of intermediate stations
from a fixed start, gives
\[
 \frac{\E K_{Nh}(\lfloor v_+Nh\rfloor)}{N R_t}
 \le \alpha-\epsilon\beta+o_t(1)+\frac{\log(h+1)}{R_t}.
\]
Choose $\alpha<\epsilon\beta/3$, then $\delta$, then $t$ large.
Sending $N$ to infinity contradicts \eqref{firstorder} at the contact
$v_+$. Reflection of stations, replacing each increment $i$ by
$1-i$, handles the other side. This proves \eqref{bothwings}.

\step{Filling the interval}
Choose an integer $D_0$ with $(b-a)D_0>3$ and then a large integer
$M>D_0$. Put $H=\lfloor t/M\rfloor$, $L=t-(M-D_0)H$. For every
$j/t\in[a,b]$ one can reach $j$ by $M-D_0$ displacements taken from
$\{j_-,j_+\}$ at length $H$, followed by one displacement in
$[aL,bL]$ at length $L$. Indeed, as the number of $j_+$'s runs from
zero to $M-D_0$, the required remaining displacement decreases from
at least $aL$ to at most $bL$ in steps at most $H<(b-a)L$.
Apply \eqref{bothwings} with $\rho=1/(2M)$ and concatenate. At the
maximizing $j$ this yields
\[
             R_t-1\le o_M(R_t)+R_L .
\]
Here $o_M(R_t)/R_t\to0$ as $t\to\infty$ for fixed $M$.
Divide by $R_t$ and use \eqref{recordR}. We obtain
$1\le(D_0/M)^{1/4}$, a contradiction.
\end{proof}

\begin{proof}[Completion of the proof of Theorem~\ref{faces}]
Suppose an affine interval has an interior point $x$ with $f(x)<s(x)$.
Use the label $m$ given by minus its slope. We will compare two starts
at the same time in a very long problem directed towards $x$.
Use the box of terminal sites and the centered score $F$ in
\citet[Sections 7.1--7.5]{M}, including the two adjacent terminals
with independent extra prices for logarithmic sums. Write brackets
for the mean over the input and terminal choices there. The conclusions
we need are
\begin{align}
 \langle F(p)-F(q)\rangle&\longrightarrow0,\label{targetmean}\\
 \liminf\langle|F(p)-F(q)|\rangle&\ge c\sqrt j
       \quad\text{if $p,q$ are on one row at distance $j\ge j_0$}.
       \label{targetabs}
\end{align}
The limits are taken with the starts fixed, first sending the terminal
distance to infinity and then the relative box width to zero.
We detail why the proofs of (7.10) and the preceding estimates there
apply beyond the associated case.

Differentiability at $x$ suffices for the first assertion by translation
of the terminal box and summation on its boundary. For maxima the
insertion in Section 7.2 reads independent pairs in time order, assigning
both entries to the same new site before seeing either one. The only
strictness it requires is
$\PP\{\eta_i>P(m)-im+\epsilon\}>0$ for some $i$ and $\epsilon>0$.
This follows from $f(x)<(1-x)b_0+xb_1$ by taking the weighted average
of the two thresholds. For sums the translation of offers and the
triangle identity in Section 7.3 likewise use only independence between
pairs. In the proof of (7.9) in Section 7.4, the only use of association
is to preclude constancy of $e^{\eta_0}+e^{m+\eta_1}$. Indeed two
independent offers with nonnegative coefficient vectors $(u_0,u_1)$
and $(u_1,u_2)$ on $(e^{\eta_0},e^{m+\eta_1})$ can be a.s.\ equal
with $\sum u_i=1$ only if both are the same positive constant.
Independent vectors as linear forms force the pair to be deterministic,
and proportional ones must coincide, forcing $u_0=u_1=u_2$. Either
case gives constancy. But a tilt with constant total mass has just
one contact by the binomial argument following Lemma~\ref{support}.
The present $m$ has a whole interval of contacts. Thus the strict
comparison holds for this fixed tilt. The remaining comparison with
a lazy random walk in Section 7.5 uses no assumption on the pair.
This proves \eqref{targetabs}. No approximation of a corner by other
slopes is needed here.

Take $j_1,j_2$ at the two extremes of $[ah,bh]\cap\Z$ in
Proposition~\ref{affine}, and put $F_i=F(j_i,h)$. Concatenation gives
\[
      F(0,0)\ge\max_i\{K_h(j_i)+F_i\}.
\]
The right side uses just a maximum even for a sum. For
$i=1,2$ the targets are reachable from these starts for a sufficiently
distant box. Taking brackets, using $\max(A,B)=(A+B+|A-B|)/2$,
\eqref{targetmean} and \eqref{targetabs}, gives
\[
 c\sqrt{j_2-j_1}\le
       -\E K_h(j_1)-\E K_h(j_2)+\E|K_h(j_1)-K_h(j_2)|.
\]
The last term need not be small by \eqref{smallloss} alone.
For each $j_i$ one has $\E K_h(j_i)^+=o(\sqrt h)$ by the following
short use of extensions. Choose $[a,b]$ strictly inside a slightly
larger closed interval of contacts in the interior of the face.
Take $l=\lfloor\delta h\rfloor$ and extend the prescribed pair at
both ends using $k=\lfloor\sqrt h\rfloor$ translations and velocities
in the larger interval. As in the extension argument the average
link cost has mean $o_\delta(\sqrt h)$ by \eqref{smallloss}, for
fixed $\delta$, and standard deviation at most $C\sqrt{\delta h}$.
The whole average has nonpositive mean and standard deviation
$o_\delta(\sqrt h)$ by \eqref{varav}. Thus
$\limsup_h\E K_h(j_i)^+/\sqrt h\le C\sqrt\delta$.
Sending $\delta$ to zero proves the assertion. Together with
\eqref{smallloss} this makes the entire right side $o(\sqrt h)$, an
impossibility.

Consequently every interior point of an affine interval is saturated.
For sums, two distinct interior points on a segment would give the
same supporting $m$. If they are saturated, each minimizing tilt in
\eqref{ceiling} is also a supporting label of $f$ at the point, since
$f\le s$. This forces $m$ and hence the same binomial mean at both
points, a contradiction. Equivalently the argument with
\eqref{targetabs} for sums works on every nontrivial face.
\end{proof}

\begin{corollary}[A single direction test]\label{assoc}
\proved Assume $\PP(\max(\eta_0,\eta_1)>u)=O(u^{-6})$
with arbitrary dependence in the pair. At each interior speed
convergence to the directed landscape with fixed positive units
holds if and only if the test of Theorem~\ref{thm:allpairs}
passes and $u^5\PP(D>u)\to0$ for $D$ in \eqref{pairtail}.
In that case $f$ is locally
$C^{2,\alpha}$ for some $\alpha>0$ with $f''(v)<0$.
\end{corollary}

\begin{proof}
Necessity follows from Theorem~\ref{th:localnecessary}
and saturation. The weak fifth tail implies $\E D^2<\infty$.
Use \citet[Theorem~1]{Powers} for sufficiency and the
shape. With an exponential moment on gains this also
follows from \citet[Theorem~1]{Losses}, using
\citet[Theorem~1]{Pairs} at each finite floor. The latter proof uses
Theorem~\ref{faces} and Lemma~\ref{support} of this paper and
the rate formula of Theorem~\ref{thm:kshape}. All three results
are independent of this corollary.

For comparison, under \eqref{exp}, when bounded
increasing functions of the pair
have nonnegative covariance the original proof of \citet{M}
suffices. For sums, if the tilted total is constant, both terms
are bounded and their covariance is the negative of the variance
of either. Association forces both constant. For maxima, any
other contact at a label supporting a passing speed would give
an affine interval saturated up to that speed by continuity.
This rules out even a second contact on the axis and gives the
test of \citet[Lemma~41.2]{M}.
\end{proof}
