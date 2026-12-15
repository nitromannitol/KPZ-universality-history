
\section{Width from distant targets and a change at one site}\label{sec:out}

The first estimate for $W_t/S_t^2$ uses less than a stationary row. We give the calculation for independent outgoing pairs. For clocks we can test within one finite slab. The comparison for directed maxima uses the insertion argument of \citet[Part L]{U}, and for the sum we adapt their triangle identity at \texttt{eq:affinediscrete}. We average over a box of terminal sites, use two adjacent terminal offers for sums, and compare two choices of tilt by changing at most two pairs. No assumption about infinite optimal paths is made.

\begin{proposition}\label{directwidth}
Under the assumptions of Section~\ref{sec:projection}, for all large $t$,
\begin{align}
 W_t&\leq C S_t^2 &&\text{for directed steps}\,,\label{dwidth}\\
 W_t&\leq C\log t\, S_t^2 &&\text{for clocks}\,.\label{cwidth}
\end{align}
In particular for these rules $S_t\geq c(t/\log t)^{1/4}$.
\end{proposition}

\begin{proof}[Clock case]
In \eqref{preferhull} we have the lower tail \eqref{pointtail} at every station. By \eqref{charge} and this tail, on the whole interval each station passes the test $\PP(|K_t(y)|\leq C S_t)\geq3/4$ with fixed $C$. The chance of absence is exponentially small on this interior interval. Choose three station intervals, one of starts and two ordered disjoint intervals of ends, each of length at least $w_t/6$ with all displacements in that interval. Apply \citet[Proposition 3.1]{BD} with $d=-m$, $b=P(m)$. It gives $w_t/\log t\leq C S_t^2$. Use \eqref{widthtrue} and \eqref{volume}.
\end{proof}

\subsection{A finite box of terminal sites}

For directed steps use departure pairs, since only prescribed pairs of ends enter the definition of $w_t,S_t$. Write $[n,k]$ for station $k$ at time $n$. A step $e_i$ increases time by one and station by $i$. For now take $f$ differentiable at an interior $v$, $m=-f'(v)$, and write $p_i=P(m)-im$. Thus the centered rewards are $\eta_i-p_i$. At a starting site $V$ take the centered score $F(V)$ to $[n,k]$ for maxima. For sums take the logarithmic sum to $[n,k],[n,k+1]$ with independent extra scores $J,J'$ uniform on $[0,1]$, kept fixed across the entire box and independent of the array. The box is
\begin{equation*}
                   |n-N|\leq\delta N\,,\qquad |k-Nv|\leq\delta N\,.
\end{equation*}
Brackets $\langle\cdot\rangle$ denote expectation and uniform average over this box. Small errors tend to zero for $N\to\infty$ followed by $\delta\downarrow0$, with all starts and all offers fixed.

For each fixed finite set of starts and each fixed enlargement by a bounded number of lattice steps,
\begin{equation}\label{boxmean}
      \E\sup_{V,n,k}|K(V,[n,k])|=o(\delta N)\,,
\end{equation}
where $K$ with two site arguments denotes \eqref{basicK}. Indeed at such velocities the tangent error in $f$ is $o(\delta)$ by differentiability, and the remaining mean discrepancy and random deviations are $o(N)$ by \eqref{lshape2} and its proof, taking the same union bounds for the additional $O(N)$ times. This also holds for $F$, or a maximum over the fixed starts with bounded additive offers. Thus averaging the change from a fixed shift of a start gives $o(1)$ by translating the box and using the bound on the boundary. In particular for starts $A=[0,0]$, $B=[0,j]$ with fixed $j\geq1$, writing $X_j=F(B)-F(A)$, we have $\langle X_j\rangle=o(1)$.

Let $b(s)=\log(1+e^s)$ and $h_j(s)=\langle b(s+X_j)\rangle$. The use of $b$ for a test function here is local to this section. We prove for some $\gamma\in(0,1/4]$,
\begin{equation}\label{walk}
 h_{j+1}(s)\geq(1-2\gamma)h_j(s)
             +\gamma h_j(s-1)+\gamma h_j(s+1)-o(1)\,.
\end{equation}
We specify uniformity in $\gamma$ as we go. This will be used for fixed $j,s$ only.


\subsection{Insertion for maxima}

Allow $B=[r-u,r]$ for positive integers $r,u$ and write $X_{r,u}=F(B)-F(A)$, $C_{r,u}(s)=\langle(s+X_{r,u})^+\rangle$. For either tie rule consistent across all sites the winning start for the two offers $0,s$ is ordered on each time face. Indeed when the later start appears the left and right reachable sets are disjoint and ordered, since $r,u\geq1$. A winner at a new site inherits its label from a parent. The leftmost right label cannot move left, and when the two families overlap this boundary advances by at most one.

For a terminal site in the enlarged box let $J_{n,k}$ be the indicator of a right win. Then $\sum_k |J_{n+1,k}-J_{n,k}|\leq1$ on the box and each row has total variation at most one. It follows by summation by parts that multiplying a one-step terminal difference of a score as in \eqref{boxmean} by $J_{n,k}$ still leaves average $o(1)$. Indeed both boundary terms and total variation cost at most $C\delta N$ times the supremum in \eqref{boxmean}, before division by the box cardinality. This works also for step $e_1$ by using a horizontal and a time difference. It permits the multiplier and the score to be dependent.

We claim that for $\Psi_i(z)=\E(\eta_i-p_i-z)^+$,
\begin{align}
 C_{r,u+1}(s)-C_{r,u}(s)&\geq
     \langle\ind_{\{s+X_{r,u}\leq0\}}\Psi_0(-s-X_{r,u})\rangle-o(1)\,,\label{insert1}\\
 C_{r+1,u}(s)-C_{r,u}(s)&\geq
     \langle\ind_{\{s+X_{r,u}\geq0\}}\Psi_1(s+X_{r,u})\rangle-o(1)\,.\label{insert2}
\end{align}
To prove \eqref{insert1} prefer the left label at ties. Read the reachable sites of the old array in increasing times up to the last terminal time needed. Use the same outgoing pair at the same site of a new array on the left, and at the site one time step earlier in the same column on the right. No two assignments coincide since the first right station cannot move left. This includes the period when only one source is present. The assignment is decided before the pair is read. Equivalently start with a fresh independent table at all new addresses and take the pairs at the assigned addresses for the old sites as they are read. This gives the product law for both arrays and leaves the unassigned addresses fresh given the old search.

Use $A,B-e_0$ as new starts with the same offers. Denote the old and new best totals by $M,M'$. On a left target its winning path transfers. An optimizer from $B$ has one change of label from right to left. Indeed after the first change the left prefix can match or beat the path there, and hence also on every later part of that optimal path, by optimality of its prefixes from $B$. The step of the change must be $e_0$ from the first right column. At the old departure site of this step the new address was never assigned. The right pair at this column was moved one layer earlier, and the new left label on the next layer stays there. Inserting the fresh $e_0$ step between the transferred portions gives
\begin{equation*}
        M'-M\geq (s+X_{r,u}+\eta_0^{\rm fresh}-p_0)^+\,.
\end{equation*}
On a right target the winning path transfers to the preceding time in that column, so $M'-M$ is at least the time difference of $M'$ at the terminal site. This term with its indicator averages to $o(1)$ as above. Subtracting the contribution of $A$ in expectation proves \eqref{insert1}.

For \eqref{insert2} prefer the right label at ties and move the left sites back by $e_1$. This is the reflected construction with the roles of the two axes and starts exchanged. It gives the gain on right targets and the terminal difference in direction $e_1$ on left targets. Restoring the first source by translating both new sources by $e_1$ changes the average by $o(1)$ by \eqref{boxmean}, as does subtracting the shifted first-source value.

Suppose $\Psi_i(a)\geq c_1$ for one $i$ with $a,c_1>0$. Go from $(j,j)$ to $(j+1,j+1)$, taking that step first and discarding the nonnegative contribution of the second. Convolve the inequalities in $s$ with $b''$, whose convolution with the positive part is $b$. The errors are bounded by $o(1)+C|s|/(\delta N)$ by the same boundary estimates. Since $|(\log b'')'|\leq1$, integrating over the one-sided interval of length $a$ gives
\begin{equation*}
       h_{j+1}(s)-h_j(s)\geq a c_1 e^{-a}h_j''(s)-o(1)\,.
\end{equation*}
For $|z|\leq1$ we have $h_j''(s+z)\leq e h_j''(s)$, so this proves \eqref{walk} with $\gamma$ depending only on $a,c_1$.


\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=.93cm,y=.6cm,>=Stealth]
\foreach \d/\xs/\xx in {0/1.8/1.2,5.4/1.8/1.2} {
 \begin{scope}[xshift=\d cm]
 \foreach \y in {0,1,2,3,4}{\draw[gray!42] (-.3,\y)--(3.3,\y);}
 \end{scope}
}
\foreach \x/\y in {2/0,3/0,2/1,3/1,2/2,3/2,3/3,3/4}{\fill[orange!80!black](\x,\y) circle(1.6pt);}
\foreach \x/\y in {0/0,1/0,0/1,1/1,0/2,1/2,0/3,1/3,2/3,0/4,1/4,2/4}{\fill[blue](\x,\y) circle(1.6pt);}
\draw[very thick,orange!85!black] (2,0)--(2,3);
\draw[very thick,blue!65!black] (2,3)--(2,4);
\draw[gray,->] (3.55,2)--(4.7,2);
\begin{scope}[xshift=5.4cm]
\draw[gray!42] (-.3,-1)--(3.3,-1);
\foreach \x/\y in {2/0,3/0,2/1,3/1,2/2,3/2,3/3,3/4}{\fill[orange!80!black](\x,\y-1) circle(1.6pt);}
\foreach \x/\y in {0/0,1/0,0/1,1/1,0/2,1/2,0/3,1/3,2/3,0/4,1/4,2/4}{\fill[blue](\x,\y) circle(1.6pt);}
\draw[very thick,orange!85!black] (2,-1)--(2,2);
\draw[very thick,blue!65!black] (2,3)--(2,4);
\draw[line width=1.5pt,green!40!black,->] (2,2)--(2,3);
\draw[green!40!black] (2,2) circle(3pt);
\end{scope}
\end{tikzpicture}
\caption{The right label is orange. Moving its sites down opens an address at the point where a path from the right first enters the blue region. The green step uses the unassigned pair.}
\end{figure}

\subsection{Translation for sums}

Return to $A=[0,0]$, $B=[0,j]$ and the two terminal offers. On row $t$ let $y_l$ be the exponential of the continuation from station $l$, including the centered rewards, with zero for an unreachable target. For $|d|\leq1$ change each entry $y_l$ to $e^d y_{l+1}$, one at a time in decreasing order of $l$. Write $L,R$ for the logarithms of the outputs at $A,B$ from the changing row, propagated through the unchanged earlier steps. Write $I_t^d$ for the integral on this path of
\begin{equation*}
                        b'(s+R-L)\dd L\,.
\end{equation*}
Only finitely many entries matter. At a move at $l$ on row $t+1$, let the two parents $l-1,l$ instead take separate offers
\begin{equation*}
 y+\alpha(e^d z-y)\,,\qquad y+\gamma'(e^d z-y)\,,
 \qquad y=y_l\,,\quad z=y_{l+1}\,,\quad 0\leq\alpha\leq\gamma'\leq1\,.
\end{equation*}
Here $y_l$ denotes the original entry. All other coordinates are at their values during the move. Let $Z_L,Z_R$ be the two resulting sums before taking logarithms, and $D$ the determinant of the two columns of coefficients of the two offers in these sums, in the stated order. We have $D\geq0$ by exchanging suffixes at the first common vertex up to and including the parent row. All pairs in reversed order meet. The coefficients include the weights of the specified edges from the parents.

On the triangle these logarithms are finite. In fact on a row at time $t'\geq1$ the old support is $[k-n+t',k+1]\cap\Z$, and the new one its translate by $-1$. Each intersects the reachable interval from either start in at least two sites, as the target velocities are uniformly interior at large $N$ and small $\delta$. If there is no unchanged positive contribution at a move then the moving entry is positive in both lists, with both offers positive throughout. At cut zero both starts have positive entries. For each fixed $N$ the total variation in either logarithm has finite mean. Along each coordinate segment it is monotone between finite endpoint values controlled by a deterministic constant plus the sum of the absolute rewards on a finite cone. The same argument holds for the sides with the two offers separate.

Let $\mu_d$ be the sum over the moves on all rows $1,\ldots,n$ of the following integrals, averaged with the brackets,
\begin{equation}\label{tri}
  \iint b''(s+\log Z_R-\log Z_L)
       \frac{(e^d z-y)^2 D}{Z_L Z_R}\dd\alpha\dd\gamma'\,.
\end{equation}
We claim
\begin{equation}\label{trieq}
     \mu_d=\langle I_0^d-I_n^d\rangle
          =h_{j+1}(s+d)-h_j(s)-d h_j'(s)+o(1)\,.
\end{equation}


Indeed replace a diagonal move by moving the right parent's offer followed by the left one's. Closing by the diagonal gives a clockwise triangle. The exterior derivative in $L,R$ is $-b''(s+R-L)\dd L\wedge\dd R$, and the Jacobian of $(L,R)$ is $(e^d z-y)^2D/(Z_LZ_R)$. Thus the increase in the integral is \eqref{tri} by Green's formula \citep[Theorem GT.24]{Green}. For each parent, its two consecutive changes combine since the integral on one coordinate is a difference of primitives. The parent moves from its old value to the update computed with both children translated and its own outgoing pair. This gives the same expected integral as moving it to the actual translated value, which uses the next pair. Indeed at each endpoint of its move separately, the used pairs in this parent row are distinct in the actual translation, and also distinct and of the same law in the replacement. They are independent of the children and of earlier rows. To express the primitive one may take base value one in the moving coordinate so the two outputs remain positive. Its integrability follows from the same finite cone bound. The sum of the new integrals thus has expectation that of $I_t^d$. This proves the first identity in \eqref{trieq} by summing.

At cut zero the second start moves first. Write $V^+=[0,i+1]$ for $V=[0,i]$. Only the move of $L$ contributes, giving
\begin{equation*}
       I_0^d=b(s+d+F(B^+)-F(A))-b(s+F(B^+)-F(A^+))\,.
\end{equation*}
Translate the second term spatially by one and use \eqref{boxmean} on the boundary to obtain the stated difference of $h$'s up to $o(1)$.

For the final cut let $a_i=K(B,[n,i])-K(A,[n,i])$ for the single terminal site. The sequence is increasing in the weak sense by the ordered inequality. Throughout the terminal changes $R-L$ is between $a_{k-1}$ and $a_{k+1}$ by taking weighted averages before the logarithm. The oscillation of $b'(s+\cdot)$ on this interval sums to at most two over $k$ at fixed $n$. The total variation of $L$ on the three moves is bounded by a constant times one plus the supremum in \eqref{boxmean}, since at least one terminal offer of bounded log size survives at each end of each move. Thus, with a subscript on $F$ specifying the terminal station,
\begin{equation*}
   \langle I_n^d\rangle
       =\langle b'(s+X_j)[d+F_{k-1}(A)-F_k(A)]\rangle+o(1)
       =d h_j'(s)+o(1)\,.
\end{equation*}
In the last equality use summation by parts in $k$. The multipliers are nondecreasing since the two terminal intervals at successive stations are ordered with just one shared point. This finishes \eqref{trieq}.


\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=1.05cm,y=.85cm,>=Stealth]
  \foreach \x in {0,1,2,3}{\fill (\x,2.5) circle(1.4pt);}
  \foreach \x in {0,1,2}{
   \draw[gray] (\x,0)--(\x,2.5) (\x,0)--(\x+1,2.5);
   \fill (\x,0) circle(1.4pt);}
  \draw[very thick,blue,->] (0,0)--(1,2.5);
  \draw[very thick,orange!80!black,->] (1,0)--(1,2.5);
  \node[above] at (1,2.5) {$y$};
  \node[above] at (2,2.5) {$z$};
  \node[below] at (0,0) {$l-1$};
  \node[below] at (1,0) {$l$};
  \begin{scope}[xshift=5cm]
   \fill[blue!6] (0,0)--(0,2.4)--(2.4,2.4)--cycle;
   \draw[very thick,orange!80!black,->] (0,0)--node[left] {$\gamma'$} (0,2.4);
   \draw[very thick,blue,->] (0,2.4)--node[above] {$\alpha$} (2.4,2.4);
   \draw[thick,dashed,->] (2.4,2.4)--(0,0);
   \node[below] at (0,0) {$(0,0)$};
   \node[right] at (2.4,2.4) {$(1,1)$};
  \end{scope}
\end{tikzpicture}
\caption{Two parents of one entry. Moving the two uses separately instead of together adds the integral around the indicated triangle.}
\end{figure}


\subsection{Changing two pairs}

We prove $\mu_d\leq C\mu_0$ uniformly for $|d|\leq1$ and bounded labels at a fixed associated nonconstant law. For a move on a nonterminal row, every other offer on the row uses neither $y$ nor $z$. Condition on all earlier data, all data from the following row onwards and the remaining pairs on the row being changed. We have
\begin{equation*}
     y=X_0 A_1+X_1 B_1\,,\qquad z=X_1 A_2+X_2 B_2\,,
\end{equation*}
where $(A_i,B_i)$ are two independent copies of $(e^{\eta_0-p_0},e^{\eta_1-p_1})$, and the $X_i$ are nonnegative fixed child values. Their sum can be used as the unit for $y,z$, so take it to be one, omitting the zero case which contributes nothing.

Uniformly over these triples, the conditional probability of
\begin{equation}\label{sepvalues}
                  |y-z|\geq c\,,\qquad \max(y,z)\leq C
\end{equation}
is at least $c>0$ for suitable constants. Otherwise pass to limiting triples and labels and couple using the same pairs, obtaining almost surely equal independent linear combinations, hence both constant. Neither can be zero since otherwise all three coefficients are zero. If $(X_0,X_1),(X_1,X_2)$ are linearly independent in the limit, the two entries of the reward pair must both be constant. If proportional, equality of the same positive constant forces the factor to be one. Then the three coefficients are equal and $A_i+B_i$ is constant. This also forces both entries constant by association, since the two summands would be bounded with nonnegative covariance. These contradictions prove \eqref{sepvalues}. On the terminal row the only case with two nonzero entries uses the independent uniform log offers, and the same separation estimate holds with unit one.

Put $M=\max(y,z)$ in the chosen units. Skip zero $M$. If $|y-z|\geq M/4$ keep both. Otherwise, for $M$ below a fixed large threshold redraw both pairs requiring \eqref{sepvalues}. Above that threshold redraw only the smaller entry's pair requiring a value at most $M/4$. The probability for this is bounded below uniformly since the new value is bounded by the larger of the two fresh weights. Use the same procedure on the terminal offers. With probability at least $c$ the resulting entries $y',z'$ satisfy
\begin{align*}
 |y'-z'|&\geq c'\max(M,y',z')\,,\\
 r_i:=\frac{Z_i(0;y',z')}{Z_i(d;y,z)}
       &\leq C'\max(M,y',z')/M\qquad(i=L,R)\,.
\end{align*}
Here $Z_i$ includes the current values of all other offers for the indicated $d$. These other offers change by factors between $e^{-1}$ and $e$. In the redraw case the old two interpolated offers were at least $3M/(4e)$ at all parameters. In the keep case the direct comparison by $e$ works even if one entry is zero.

The ratio of the new $b''$ factor divided by the two output sums to its old value with the same division is at least
\begin{equation*}
          \frac{\min(r_L/r_R,r_R/r_L)}{r_Lr_R}
                   =\frac{1}{\max(r_L,r_R)^2}\,,
\end{equation*}
since $|(\log b'')'|\leq1$. The determinant is unchanged and the new squared numerator pays for this factor up to a constant. Integrate over the triangle and the randomness. For the upper bound by $\mu_0$, treat keeping both, redrawing both and redrawing either one separately, dropping the selection and success tests. Each prescribed operation then preserves the law. This proves the comparison.

Take $C\geq2$. By \eqref{trieq} and averaging over $d=\pm1$,
\begin{equation*}
 \nf12[h_{j+1}(s+1)+h_{j+1}(s-1)]-h_j(s)
              \leq C[h_{j+1}(s)-h_j(s)]+o(1)\,.
\end{equation*}
At $d=0$, \eqref{trieq} gives $h_{j+1}\geq h_j-o(1)$ also at the two shifted arguments. This proves \eqref{walk} with $\gamma=1/(2C)$.


\subsection{Return to the prescribed slab}

At a differentiability point, iteration of \eqref{walk} gives, for all fixed $j\geq j_0$,
\begin{equation}\label{farabs}
        \liminf\langle|F([0,j])-F([0,0])|\rangle\geq c\sqrt j\,.
\end{equation}
Indeed $h_1(s)\geq b(s)-o(1)$ by Jensen's inequality and the vanishing mean difference. Thus at zero the lower limit of $h_j$ dominates the expectation of $b$ after $j-1$ independent steps of sizes $1,-1,0$ and probabilities $\gamma,\gamma,1-2\gamma$. Use $b(x)\geq x^+$ and \citet[Theorem 3.4.1]{Dur} for a positive chance to exceed $c\sqrt j$ for all large $j$, then use $b(x)\leq\log2+|x|$. The constants depend only on the common $\gamma$, which we may decrease to a fixed smaller value by convexity. Fixed translations of the starts preserve \eqref{farabs} and the vanishing mean by \eqref{boxmean}.

Fix now one of our labels $m$ and a contact $v$, possibly a point of nondifferentiability of $f$. Approximate the two extreme supporting labels at $v$ by labels at differentiability points tending to it from the corresponding sides. This uses the one-sided derivative properties in \citet[Appendix C, Section 2]{Pol}. Use a mixture of the two boxes with fixed probabilities giving $m$ as limiting mean label. The limiting mean pressure is $P(m)$ since $P(m')=f(v)+m'v$ on this interval of labels.

The constants in \eqref{farabs} can be fixed uniformly over the required approximations, on taking them sufficiently close to the given directions. Indeed the contacts stay uniformly interior and all the labels are bounded by the local secant bounds on $f$. For sums use the uniform comparison just proved. For maxima, at every supporting label $m'$ at $v$ the thresholds $p_i'=P(m')-im'$ satisfy
\begin{equation*}
       (1-v)p_0'+v p_1'=f(v)<(1-v)b_0^++v b_1^+\,.
\end{equation*}
At least one reward therefore has positive probability of exceeding its threshold by a positive amount. Compactness of the triples of original label, contact and supporting label and continuity of $\E(\eta_i-p_i'-a)^+$ allow common $a,c_1>0$ for the maximum over $i$. This persists at the approximating pairs.

\begin{proof}[Proof of \eqref{dwidth}]
Take $x<y$ the extremes of $I_t$ and $j=y-x$, fixing $t$ while taking the bracket limits and then sending the approximations of the supporting labels to the limits. Use $\langle\cdot\rangle$ now including the mixture. At each component with label $m'$ use
\begin{equation*}
  \widehat F([h,z])=F([h,z])+(m'-m)z+(P(m)-P(m'))h\,.
\end{equation*}
Every mean difference of $\widehat F$ between fixed sites tends to zero, by the choice of mixture. Also the lower limit of the mean absolute difference on row $t$ at stations $x,y$ is at least $c\sqrt j/2$ for $j\geq j_0$. Indeed in each component shifting the difference by a constant loses at most a factor two and $o(1)$ by the triangle inequality, Jensen's inequality and the vanishing original mean. But
\begin{align*}
 \widehat F([0,0])-\widehat F([t,x])
      \geq \max\{K_t(x),K_t(y)+\widehat F([t,y])-\widehat F([t,x])\}\,.
\end{align*}
The left side has vanishing mean and the right side is at least the positive part of the displayed difference on row $t$ minus $K_t(x)^-+K_t(y)^-$, with the sum of losses subtracted. These losses have mean at most $CS_t$ by \eqref{pointtail}. Thus $\sqrt j\leq CS_t$ also for bounded $j$ by increasing the constant. Use \eqref{widthtrue} and then \eqref{volume}.
\end{proof}

