
\section{Comparing successive observations}\label{sec:observations}
This section and the next compare one short step in two evolutions. We give details because the dependence bound \eqref{mix} concerns bounded Lipschitz tests, while a choice of where to observe next can be discontinuous. We follow the two boundary increment calculation of \citet[Section C13]{U}, adding independent errors to the observed values as in \citet[Section 65.4]{SP}. The errors will be removed in an integral over a common height.

In this section $\Pi$ denotes one of $P,Q,Q^\top$ at duration $h$, where $h\downarrow0$. Let
\begin{equation*}
 \delta=h^{13/20}\,,\qquad g=\delta/2\,,\qquad l=h^{79/120}\,,\qquad
 \rho=h^{53/80}\,.
\end{equation*}
Thus $h^{2/3}\ll\rho\ll l\ll g$ with ratios going to zero as powers. Write $\os$ for a quantity bounded by $C_A h^A$ for every fixed $A>0$. All bounds below are uniform over deterministic lists with at most $h^{-12}$ sites. The constants may depend on the fixed laws and the indicated moment orders. Write $\tv$ for total variation, the supremum of differences on events.

In this section and the next we use Lemma~\ref{cost} for $P,Q$ and their transposes at $0<t\leq T+1$ for any fixed $T>0$ in units $u=t^{1/3}$ and $w=t^{2/3}$. Its proof uses only \eqref{envelope}, which follows from \eqref{boxes}. Lemmas~\ref{standard} and \ref{ref} give the required bounds with constants depending on $T$. For this estimate \eqref{envelope} applies in both orders of the variables. We need no spatial independence estimate for $P^\top$. Here $H=1$ and a drift of Lipschitz constant $d$ has normalized constant $dt^{1/3}$. We take this at most $b/4$, using the smaller applicable $b$. A bounded density relative to such an input multiplies the probability estimates by at most its bound when the input is independent of the field.

\subsection{Separation at a cut}
Put $\Delta(x)=(\Pi_h B)(x)-B(x)$. Its $p$-norm is at most $C_p h^{1/3}$ for each $p\geq1$ by Lemmas~\ref{cost}, \ref{standard} and \ref{ref}. We will use these facts.
\begin{enumerate}
\item Restrict the supremum for each change to starts within $\rho/2$ of its site. All changes are preserved except with probability $\os$. This holds also for a bounded Lipschitz deterministic addition to $B$, with fixed bound on the Lipschitz constant. Consequently replacing increments outside these neighborhoods preserves the changes to this precision when both inputs have the prescribed kind of law.
\item If groups of sites lie in disjoint intervals at distance at least $2\rho$ from the intervening cuts, one may replace their change vectors and the Brownian increments within each interval by independent groups at cost $\os$ in tests bounded by one that have Lipschitz constants at most a fixed power of $h^{-1}$ in the changes. The tests may be measurable in the Brownian increments. We need at most three groups.
\end{enumerate}
For the first assertion, apply Lemma~\ref{cost} with normalized drift of order $h^{1/3}$ and use $\rho/h^{2/3}=h^{-1/240}$. For the second, restrict further to normalized section radius $(\rho/h^{2/3})^\alpha$, taking the smaller exponent if necessary. The same argument applies. After subtraction of the input at the site, the restricted changes use only increments in their own interval. Conditional on the Brownian path, the restricted changes are $h^{1/3}$-Lipschitz in the section array for the supremum norm. Apply \eqref{mix} at normalized separation parameter $\rho/h^{2/3}$, first for one group against the others and then within the remaining marginal. After independence of the section arrays use independent Brownian increments across the cuts. The polynomial losses are absorbed by choosing $m$ large enough. Restore the unrestricted changes in each marginal. In products involving fixed powers of $\Delta$ and increments of length at most one, truncate these factors at $h^{-1}$ and use the uniform bounds of every order to discard the tails. Thus the decoupling also applies coefficient by coefficient to polynomials in these variables, with coefficients given by the tests above.

\subsection{The two ends of a set of observations}
Let $Y=\Pi_hB$. For a finite nonempty set $I$ with $p=\min I$ and $q=\max I$ define
\begin{align*}
 U_d&=Y(p)-B(p-d)\,,& V_d&=B(q+d)-Y(q)\,,\\
 Z&=(Y(x)-Y(p))_{x\in I}\,,& B_I&=(B(x)-B(p))_{x\in I}\,.
\end{align*}
Use superscripts to specify a kernel when needed. In particular the laws of $U_d,V_d$ do not depend on $p,q$. Let $(\xi_x)_{x\in I}$ be independent centered normals of standard deviation $h^{100}$, independent of everything else, and let $\xi_I^0=(\xi_x-\xi_p)_{x\in I}$.

\begin{lemma}\label{outer}
Consider the triple
\begin{equation*}
 (U_g+\xi_p,\ Z+\xi_I^0,\ V_g-\xi_q)\,,
\end{equation*}
whose law has total variation distance $O(h^{90})$ from the product of the laws of $U_g$, $B_I+\xi_I^0$ and $V_g$. For two choices $\Pi,\Pi'$ the laws of $U_g^\Pi$ and $-V_g^{\Pi'}$ have total variation distance $\os$.
\end{lemma}
\begin{proof}
\step{Moments at the shorter distance}
Use formal series with equality $\simeq$ meaning that every fixed coefficient agrees up to $\os$. All coefficients below are bounded. No exponential moment of a score is needed. For $|\phi|\leq1$ with Lipschitz constant bounded by a fixed power of $h^{-1}$ set
\begin{align*}
 \Psi_+(u)&=\E e^{uU_l-lu^2}\,,\qquad \Psi_-(v)=\E e^{vV_l-lv^2}\,,\\
 F_\phi(u,v)&=\E\left[\phi(Z)e^{uU_l+vV_l-l(u^2+v^2)}\right]\,.
\end{align*}
The output increments on $[p-2l,p]$ and $[q,q+2l]$ are independent centered normals of variance $4l$, independent of $Z$, by \eqref{Pcurrent}. They equal
\begin{equation*}
 U_l+\big(B(p-l)-Y(p-2l)\big)\quad\text{and}\quad
 V_l+\big(Y(q+2l)-B(q+l)\big)\,.
\end{equation*}
Split the input at $p-l$ and $q+l$. The two bracketed variables have the laws of $V_l$ and $U_l$ by stationarity. Decoupling the three pieces, as justified above, and dividing the joint series by $\exp(2l(u^2+v^2))$ gives
\begin{equation}\label{formal}
 F_\phi(u,v) \Psi_-(u)\Psi_+(v)\simeq\E\phi(B_I)\,.
\end{equation}
This identity is uniform for the indicated test class, also for $p=q$.

Take $p=q$ and $\phi=1$. Then $U_l+V_l=B(p+l)-B(p-l)$, so $F_1(z,z)=1$ and $\Psi_+(z)\Psi_-(z)\simeq1$. Differentiate \eqref{formal} in $u$ before setting $u=v=z$ to find
\begin{align}
 \frac{\Psi_+'(z)}{\Psi_+(z)}
 &\simeq-\frac{\Psi_-'(z)}{\Psi_-(z)}
 \simeq\partial_u F_1(z,z)\nonumber\\
 &=\E\left[\Delta(p)e^{z(B(p+l)-B(p-l))-2lz^2}\right]\,.\label{logder}
\end{align}
The omitted term $B(p)-B(p-l)-2lz$ has zero weighted mean. The last expectation is an actual smooth function of $z$ on $[-1,1]$. By the Cameron--Martin formula \citep[Theorem 4.44 and Exercise 4.29]{Hai} the density adds drift $2z$ on $[p-l,p+l]$. Extending this drift to the whole line changes the mean by $\os$ by the first separation assertion and Cauchy--Schwarz. By \eqref{Pcurrent} the full mean is $hz^2$. This agreement holds also for each fixed derivative at zero. All derivatives on the interval have uniform bounds by Gaussian moments and Cauchy--Schwarz. Use the forward difference for the $j$th derivative at step $h^A$. Its Taylor error is $O_j(h^A)$, and the error $\os$ in value remains of that order after division by $h^{Aj}$, for every $A>0$.

Formal inversion is valid for the series with constant coefficient one. Comparing coefficients in \eqref{logder} and then in \eqref{formal} gives
\begin{align}
 \Psi_+(z)&\simeq\exp(hz^3/3)\,,\qquad \Psi_-(z)\simeq\exp(-hz^3/3)\,,\nonumber\\
 \E[U_l^i V_l^j\phi(Z)]
 &=\E U_l^i\,\E V_l^j\,\E\phi(B_I)+\os\quad (i,j\geq0)\,.\label{mixed}
\end{align}
In particular the moments of $U_l^\Pi$ and $-V_l^{\Pi'}$ agree to this precision.

\step{Smoothing at the longer distance}
Resample input increments outside $[p-l,q+l]$, keeping the kernel. The shorter triple is unchanged with probability $1-\os$ and the resampled triple is independent of the two discarded increments of length $g-l$. Thus the triple at distance $g$ agrees to $\os$ in total variation with the triple at distance $l$ convolved at its two ends with independent centered normals of variance $2(g-l)$. The same holds for its individual outer marginals. The assertion with the added errors still holds, keeping the errors independent in this operation.

After this convolution, dropping $\xi_p,-\xi_q$ from the two outer coordinates costs at most $C h^{100}/\sqrt g$ in total variation, even keeping $\xi_I^0$ in the middle. Condition on the errors and use the $L^1$ norm of the derivative of the Gaussian density. Now average an arbitrary test of modulus at most one over both outer normals and the middle noise. Its derivatives of order $j$ in the outer variables are bounded by $C_jg^{-j/2}$ by scaling. As functions of $Z$ on the pinned subspace, the derivatives have Lipschitz constants at most $C_j g^{-j/2}|I|h^{-100}$. Indeed condition on $\xi_p$ and translate the independent Gaussian densities at the other sites one at a time. Taylor expand in the two outer variables around zero to degree $k-1$. The expected polynomials agree to $\os$ by \eqref{mixed}. Since $\|U_l\|_k+\|V_l\|_k\leq C_k\sqrt l$, each expected remainder is at most $C_k(l/g)^{k/2}$. Choose $k$ arbitrarily large, using $l/g=2h^{1/120}$. This proves the product estimate including the case of one site. The same one-dimensional convolution and Taylor estimate without noise proves the assertion comparing the two outer marginals.
\end{proof}

\subsection{Observations selected using earlier values}
Consider two experiments, for $\Pi,\Pi'$ as above,
\begin{equation}\label{signs}
 (+)\quad (Y,X)=(\Pi_h B,B)\,,\qquad
 (-)\quad (Y,X)=(B,-\Pi'_h(-B))\,.
\end{equation}
Divide an interval into consecutive closed cells of length $\delta$. Use a finite deterministic grid in each cell containing its endpoints, with at most $h^{-12}$ distinct sites in total. Add independent $\mathcal N(0,h^{200})$ errors to the levels of both processes at every site, using the same error for repeated observations of that process at a shared endpoint. We use tildes for noisy levels.

\begin{lemma}\label{alternate}
In both experiments observe the same prescribed process on the first cell. Subtract its noisy value at the left endpoint from both noisy processes throughout. After each observed cell use a common measurable rule depending only on past and present observations to continue with the same process on the next cell or to skip one cell and switch to the other process. Stop when no selected cell remains. The laws of the entire records, including decisions, have total variation distance $O(h^{60})$, uniformly over the grids and rules.
\end{lemma}
\begin{proof}
A maximal string of consecutive observed cells uses just one process $C$. If its union is $[p,q]$ with grid $I$, consider
\begin{equation*}
 L_C=\widetilde C(p)-B(p-g)\,,\qquad
 Z_C=(\widetilde C(x)-\widetilde C(p))_{x\in I}\,,\qquad
 M_C=B(q+g)-\widetilde C(q)\,.
\end{equation*}
For a deterministic string the joint law is within $O(h^{90})$ of a product. Its middle factor is the law of $B_I+\xi_I^0$. With $N$ denoting a centered normal of variance $2g$, the outer factors are given by the laws in the following table.
\begin{center}
\begin{tabular}{c c c c}
\toprule
$C$ & $B$ & $\Pi_hB$ & $-\Pi'_h(-B)$\\
\midrule
$L_C$ & $N$ & $U_g^\Pi$ & $-U_g^{\Pi'}$\\
$M_C$ & $N$ & $V_g^\Pi$ & $-V_g^{\Pi'}$\\
\bottomrule
\end{tabular}
\end{center}
For $B$ use independent increments and drop the errors on the outer normals at cost $O(h^{100}/\sqrt g)$. For the other two columns use Lemma~\ref{outer}, changing signs of the input and errors in the last column. If the next process is $C'$, then its string begins at $q+2g$. The increase from the last observation to the next one is exactly $M_C+L_{C'}$.

\begin{figure}[ht]
\centering
\begin{tikzpicture}[scale=.93,>=Stealth]
\foreach \x in {0,2,...,10} {\draw[gray!60] (\x,-.2)--(\x,1.8);}
\draw[very thick,blue!60!black] (0,1.5)--(4,1.5);
\draw[very thick,green!40!black] (6,0)--(10,0);
\node[left] at (0,1.5) {$C$};
\node[left] at (0,0) {$C'$};
\draw[dashed] (5,-.2)--(5,1.8);
\fill (5,.72) circle (2pt) node[left,xshift=-.14cm,fill=white,inner sep=.8pt] {$B(q+g)$};
\draw[->] (4,1.5)--(5,.72);
\node at (5.52,1.44) {$M_C$};
\draw[->] (5,.72)--(6,0);
\node at (4.43,.01) {$L_{C'}$};
\node[above] at (4,1.8) {$q$};
\node[above] at (6,1.8) {$q+2g$};
\node[above] at (2,1.8) {observed};
\node[above] at (8,1.8) {observed};
\end{tikzpicture}
\caption{A switch leaves one cell unobserved. The Brownian level at the middle of that cell cancels from the increase between observations.}
\end{figure}

Simulate using independent draws from the displayed product laws. Start the first string at zero. At a subsequent start use the previous right increment plus a fresh left increment to cross the skipped cell. At each start reveal a fresh Brownian path with the indicated pinned errors cell by cell until the rule ends this string. Then draw its right increment independently of the observations. The rule sees only the observations.

\step{Changing one string at a time}
Number the cells $1,\ldots,m$. Sample the original noisy pair once. Independently, for each possible starting cell $i$ and process $C$, draw a triple $(L^*_{i,C},Z^*_{i,C},M^*_{i,C})$ from the product law in the table, with the middle path drawn through cell $m$. Use independent triples at different indices. The restrictions of the middle path have the product law's required middle marginals, with one common error at each repeated endpoint.

Define the record $\mathcal R_j$ for $1\leq j\leq m+1$ as follows. At each start $i<j$ use the original triple for that process, revealing its middle part until the rule ends the string. Retain the actual $M_C$ at this end. At a start $i\geq j$ do the same with the independent starred triple, retaining its $M^*_{i,C}$. Use the retained right increment and the new left increment to make the jump, except at the first start, which is pinned to zero. Thus $\mathcal R_1$ is the simulation and $\mathcal R_{m+1}$ the actual record.

The records $\mathcal R_j,\mathcal R_{j+1}$ agree unless a string starts at $j$. Fix the process $C$ at such a start and a possible last cell $k\geq j$, with endpoints $p,q$ of the proposed string. For $j\geq3$ define $D_{j,C}$ to be the record through cell $j-2$ with its last right increment if the rule calls for this start, and a cemetery value otherwise. Running the rule through $j-2$ decides the start and the two records have the same $D_{j,C}$. All absolute levels cancel. Thus $D_{j,C}$ uses Brownian increments to the left of $p-g$, changes at sites at or to the left of $p-2g$, and their errors. The unstarred triple for $j,\ldots,k$ uses increments to the right of $p-g$ and changes at or to the right of $p$. For $j=1$ there is no history and the left increment is unused. No string starts at $j=2$.

The history and this deterministic triple can be made independent in law to error $\os$ in total variation. Indeed, for each bounded test first integrate the independent errors on all site levels on the two sides. For fixed Brownian increments, the result as a function of the changes has Lipschitz constant at most $C h^{-12}h^{-100}$ for a test bounded by one. This follows by translating the product density before computing the history or taking differences. The true levels at the midpoint used in the outer increments use only Brownian motion. Apply separation at $p-g$. Under the product law, replace the triple by its three independent factors at the stated cost.

More explicitly, for a test bounded by one, define $f_k(D,L,Z,M)$ to vanish at the cemetery value. Otherwise append the observations given by $L,Z$ to the history $D$ and run the rule. Set $f_k=0$ unless the string ends exactly at $k$, allowing the end of the interval. On this event integrate the test of the completed record over the simulated future using $M$ as the retained increment. The end decision uses no $M$. The contribution to the expectation for $\mathcal R_{j+1}$ is the expectation of $f_k$ on $D_{j,C}$ and the actual triple. The two replacements just proved change this by $O(h^{90})$ and give the expectation with the starred triple restricted to $k$. Summing these latter terms over $k$ gives exactly the contribution for $\mathcal R_j$ since one can use the same full starred middle path and the same independent right increment at all candidate ends. There is no division by the probability of a selected string. Write $\mu_j=\Law(\mathcal R_j)$. Summing first over the two processes and $k$, then over $j$, gives
\begin{equation*}
 \tv(\mu_1,\mu_{m+1})
 \leq\sum_{j=1}^m\tv(\mu_j,\mu_{j+1})
 \leq\sum_{j=1}^m 2C(m-j+1)h^{90}
 \leq 2C h^{66}\,.
\end{equation*}

Finally in a switch from $Y$ to $X$ the simulated increases have the laws of the independent sums $V_g^\Pi+N$ and $N-U_g^{\Pi'}$ in the two experiments. From $X$ to $Y$ they are $N+U_g^\Pi$ and $-V_g^{\Pi'}+N$. The distances are $\os$ by Lemma~\ref{outer}. Replacing the jumps successively adds at most $m$ times this bound, since applying a common observation rule contracts total variation. Thus the total variation distance for the two actual records is at most $4C h^{66}+m\os=O(h^{60})$.
\end{proof}
