
\section{Moving one set of starting offers}\label{sec:intervals}

We will compare the expected maximum for two groups of offers before and after moving the second group a distance $\rho$ to the right. The comparison is integrated over an additive change of all prices in the second group. We use the order of operations in the response argument of \citet{AP}, including the translation of the later data in one of the two terms. Here we move the displacement past a whole random matrix. Entries in this matrix can use many of the same variables. To handle this dependence we introduce an independent copy for one group and express the error from doing so by a conditional covariance. We prove all the comparisons used below.

\subsection{Two time meshes}

The space coordinate at each cut ranges over any fixed lattice of stations $\delta\Z$, $\delta>0$. Take a finite sequence of independent random matrices between consecutive cuts. An entry of a matrix is a score in $\R\cup\{-\infty\}$. Suppose that every row has a finite entry, that the set of possible displacements is bounded, and that a common translation of both station indices preserves the law of each matrix. A \textbf{path} specifies a station on each successive cut and has score the sum of its entries. Use only finite scores. Composition means maximizing this sum over intermediate stations. A matrix can itself have been computed by a different rule.

Assume the ordered inequality
\begin{equation}\label{order}
 K(a,c)+K(b,d)\geq K(a,d)+K(b,c)
                  \qquad(a\leq b,\ c\leq d)\,.
\end{equation}
It is preserved by composition. Indeed for two paths in the reversed order take their minimum and maximum positions on each cut. At a step where the order reverses, \eqref{order} pays for sorting the two assignments. The rest of the sum is unchanged.

Call the original cuts \textbf{fine cuts}. Select a subsequence containing the first and last cut and number it $0,\ldots,p$. Call these the \textbf{coarse cuts}. Let $K_i$ be the composed score from coarse cut $i$ to cut $i+1$. The data used in this interval are called slab $i$. A path with unrestricted terminal station has terminal offer zero. Write $H_i(x)$ for the best such continuation from station $x$ at coarse cut $i$.

Take two nonempty finite sets of starts $A<B$, meaning that every member of $A$ is smaller than each member of $B$. Each start has a deterministic real offer. A total includes the offer and the path score. Write $M_A,M_B$ for the two best totals, $M_B^+$ for the best after moving the starts in $B$ to the right by a fixed positive multiple $\rho$ of the spatial mesh carrying their offers, and
\begin{equation*}
       \Delta=M_A-M_B\,,\qquad M=M(l)=\max(M_A,M_B+l)\,.
\end{equation*}
We call $l\in\R$ the \textbf{lag}. At each reachable station keep the best prefix price including lag, and its winning label $A$ or $B$. At cut $i$ denote them by $D_i(x)$ and $J_i(x)$. Omit unreachable stations. Given the matrices these labels are strict outside a finite set of lags. All uses will be under integration in $l$. Null sets for redrawn matrices can be omitted by Fubini's theorem.

By \eqref{order} the labels are ordered, with $A$ on the left. Every optimal prefix has its final label throughout, by substitution. In particular, putting
\begin{equation*}
 C_i^J(l)=\max_{J_i(x)=J}\{D_i(x)+H_i(x)\}\,,\qquad J=A,B\,,
\end{equation*}
each $C_i^J$ is nonincreasing as $i$ increases, and their maximum stays $M$. Use $-\infty$ for an empty maximum. In $l$, the value $C_i^A(l)$ is nonincreasing and $C_i^B(l)-l$ nondecreasing.

\subsection{Replacing a common slab by two independent slabs}

Condition off slab $i$. Use two offsets $e_B=e_A+\rho$, first $(0,\rho)$ and later $(-\rho,0)$. In that order the unshifted groups are $A$ and $B$. With a common realization of the slab form
\begin{align}
 U_J &= \max_{x,y:\,J_i(x)=J}
       \{D_i(x)+K_i(x,y)+H_{i+1}(y+e_J)\}\,,\nonumber\\
 T_J &= \max_{y:\,J_{i+1}(y)=J}
       \{D_{i+1}(y)+H_{i+1}(y+e_J)\}\,.\label{UT}
\end{align}
Thus $T_J\leq U_J$. Put $E_J=\{U_J>u\}$ and $F_J=\{T_J>u\}$ at a level $u$. Use $\PP_i$ for probability over slab $i$ alone, including every variable required to compute its fine matrices. Assume its increasing events are positively associated and entries increase with its data in the weak sense. Thus $\PP_i(E_A\cap E_B)\geq\PP_i(E_A)\PP_i(E_B)$ since the preexisting labels in $E_J$ are fixed. Define
\begin{align*}
 d_i&=\PP_i(E_A\cap E_B)-\PP_i(E_A)\PP_i(E_B)\,,\\
 b_i&=\PP_i(E_A\cap E_B,\ (F_A\cap F_B)^c)\,,\\
 \alpha_i(z)&=\min\{1,d_i/\max(z,b_i)\}\qquad(0<z\leq1)\,.
\end{align*}
For $z=0$ use the same definition when $b_i>0$ and zero otherwise. Use the random weight
\begin{equation}\label{weight}
 \ind_{E_A\cup E_B}\ind_{(F_A\cup F_B)^c}
   +\alpha_i(z)\ind_{E_A\cap E_B}\ind_{(F_A\cap F_B)^c}\,.
\end{equation}
Assign all its mass to the first label in the list $A,B$ with $U_J>u\geq T_J$. If neither qualifies then the weight is zero. Denote the assigned weights by $b_i^J(l,u;z)$.

\begin{lemma}\label{onelevel}
Let $U_J^{\dual}$ be computed with separate independent copies of the slab for the two labels. Then
\begin{align}
 &\PP_i(\max_J U_J^{\dual}>u)-\PP_i(\max_J T_J>u)\nonumber\\
 &\quad=\E_i\sum_J b_i^J(l,u;z)
  +\big(\PP_i(F_A\cap F_B)-\PP_i(E_A)\PP_i(E_B)\big)_+ + e_i\,,
       \qquad 0\leq e_i\leq z\,.\label{level}
\end{align}
\end{lemma}
\begin{proof}
Changing the two $U$ tests from independent to common data decreases their union probability by $d_i$. Passing to the two $T$ tests loses the expectation of the first summand of \eqref{weight}. The second has expectation $\min(b_i,d_i)$ at $z=0$, and increasing $z$ from zero loses at most $z$. Finally $d_i-b_i=\PP_i(F_A\cap F_B)-\PP_i(E_A)\PP_i(E_B)$.
\end{proof}

The last positive part in \eqref{level} will be estimated by disjoint occurrence. The use of a fraction of the actual loss in \eqref{weight} is to have an upper bound after summing over all slabs in the \emph{same} realization.


\subsection{Weights on a common realization}

In every assigned $A$ weight take offsets $(0,\rho)$, and in every assigned $B$ weight take $(-\rho,0)$. In expectations with offsets $(0,\rho)$ we may do this for the $B$ weight by translating all data strictly after the slab. Indeed replacing the function $y\mapsto H_{i+1}(y)$ by $y\mapsto H_{i+1}(y-\rho)$ gives exactly the stated change, including the change in $\alpha_i(z)$ computed by integration over the same fresh slab. The data strictly after the slab are independent of earlier data. The change preserves the law. Take this step before introducing random integration bounds or multiplying by quantities depending on the later field.

With these conventions for its own weight, each label has
\begin{equation*}
       U_J=C_i^J(l)\,,\qquad T_J=C_{i+1}^J(l)\,.
\end{equation*}
Fix numbers $G>0$ and $0\leq\tau_*<G/10$. Put $s_A=1,s_B=-1$ and
\begin{align}
 X_i^J&=\iint b_i^J(l,u;z)\,
    \ind_{\{M-G\leq u\leq M\}}\ind_{\{C_i^J(l+2s_J\tau_*)>u\}}\dd u\dd l\,,
     \qquad X_i=X_i^A+X_i^B\,,\label{X}\\
 Y_i&=\frac{1}{G^2}\int_{\Delta-2G}^{\Delta-G}
       \int_{M_A-4G}^{M_A-3G}
       \ind_{\{C_i^B(l-2\tau_*)>u\geq C_{i+1}^B(l)\}}\dd u\dd l\,.\label{Y}
\end{align}
All these weights are nonnegative. There are no offsets in \eqref{Y}.

\begin{lemma}\label{pathmass}
The following estimates hold pathwise.
\begin{enumerate}
\item We have $\sum_i X_i\leq 4G^2$, and $|\Delta-l|\leq G$ in the nonzero integrands. Deleting the last indicator in \eqref{X} increases the sum by at most $16p G\tau_*$.
\item We have $\sum_iY_i\leq1$. If $C_p^B(l-2\tau_*)\leq M_A-4G$ for almost every $l$ in the range in \eqref{Y}, then $\sum_iY_i\geq1-2(p+1)\tau_*/G$.
\item At a positive integrand for label $J$ in \eqref{X}, or for $J=B$ in \eqref{Y}, take any destination $y$ at cut $i+1$ witnessing $C_i^J(l+2s_J\tau_*)>u$. There are two paths reaching that station and continuing together, of slack at most $4G$ for their respective groups before lag. At lag $l+s_J\tau_*$, through coarse cut $i$ on every fine cut, their prefixes are optimal with opposite labels and each beats every prefix from the opposite group to its own station by at least $\tau_*$.
\end{enumerate}
Here slack means the best total for the indicated problem minus the path total. A witness in item 3 uses a best prefix to its entrance at cut $i$, a step in $K_i$ and the ordinary continuation, with total above the indicated threshold.
\end{lemma}
\begin{proof}
At a fixed lag the winning group never drops. The other starts at $M-|\Delta-l|$ and its drops charge disjoint level intervals. In \eqref{X} their total length per lag is at most $G$, with cost at most two per level. The lag interval has length $2G$. On this support $M_A-G\leq u\leq M_A+G$. At fixed $u$ the tightening of each lag test removes an interval of length at most $2\tau_*$ by monotonicity. This gives the first bound on errors.

At $\tau_*=0$ the drops in \eqref{Y} also charge disjoint intervals and $C_0^B(l)=M_B+l\geq M_A-2G$. The hypothesis at the last cut therefore gives the full mass, except for the possible increase of $C_p^B$ on changing $l-2\tau_*$ to $l$. This and the $p$ tightened tests each cost at most $2\tau_*/G$, by the same slicing argument.

For the last assertion the indicated prefix wins at the entrance at the less favorable lag $l+2s_J\tau_*$. At the original lag $l$ the resulting total is still above $u$ and $C_{i+1}^J(l)\leq u$. Thus the other label owns $y$. Use its winning prefix to $y$, then the same ordinary continuation. Both totals at lag $l$ are above $u\geq M-4G$, which gives the slack bound. The prefix property at every earlier cut and the two changes to the intermediate lag give the margins.
\end{proof}

We may partition the destinations of each slab into ordered cells. Assign each positive integrand in \eqref{X} or \eqref{Y} to the leftmost cell containing a witness of item 3. Use $(i,I)$ for slab and cell, and $X_{i,I},Y_{i,I}$ for the resulting parts. This assignment uses all offers above the threshold and requires no choice among optimizers.

\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=1.05cm,y=.62cm,>=Stealth]
\fill[blue!6] (1,-2.25) rectangle (5,2.35);
\foreach \a in {1,5}{\draw[gray] (\a,-2.25)--(\a,2.35);}
\foreach \a in {2,3,4}{\draw[gray!60,dashed] (\a,-2.25)--(\a,2.35);}
\draw[very thick,blue!65!black] (-1,-1.3) node[left] {$A$}--(0,-1.5)--(1,-.65)--(2,-1.2)--(3,-.5)--(4,.2)--(5,.45);
\draw[very thick,orange!85!black] (-1,1.7) node[left] {$B$}--(0,1.3)--(1,1.5)--(2,1.2)--(3,.75)--(4,.6)--(5,.45);
\draw[very thick] (5,.45)--(6.3,.15)--(7,.5);
\fill (5,.45) circle(1.6pt) node[above right] {$y$};
\node at (1,-2.7){$i$};
\node at (5,-2.7){$i+1$};
\draw[->] (6,-2)--(7,-2) node[right]{time};
\end{tikzpicture}
\caption{Two paths witnessing a loss in a slab. They have opposite strict labels up to the left face. The test places the loss by the station $y$ on the right face.}
\end{figure}

