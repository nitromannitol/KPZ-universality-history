
\section{An integral for two adjacent rewards}\label{sec:adjacent}

Continue with the hypotheses of Lemma~\ref{anglefive} and $H=S_T$, $T$ integer. Use \emph{departure} rewards for two ordered starts $i<j$ on row zero and one terminal $a$ on row $T$. All moving positions are within $D w(T)$ of zero, with $D$ fixed. Thus the paths are feasible with order $T$ to spare at large $T$. Write $Z_t(k)$ for the uncentered value from station $k$ on row $t$ to this terminal, including the departure reward, with terminal value zero at $a$ and $-\infty$ elsewhere. Write
\[
       X(a,i)= Z_0(i)+m(a-i)-TP(m),\qquad
       \Delta_a=X(a,i)-X(a,j).
\]

For the finite mixed update see \citet[Lemma \texttt{lem:r4-finitebudget}]{YV}. We state it in the orientation used for the disjoint pair bound. At row $t=0,\ldots,T-1$ put
\[
            y_k=Z_{t+1}(k),\qquad Y_k=y_k\oplus y_{k+1}\,.
\]
For the mixed update at $k$ take the following entries on row $t$:
\begin{equation}\label{mixed}
 \big(Y_{z+1}+\eta_{t,z}\big)_{z<k-1}\,,\qquad
 Y_k+\xi\,,\qquad Y_k+\zeta\,,\qquad
 \big(Y_z+\eta_{t,z}\big)_{z>k}.
\end{equation}
Use the original earlier rows, producing two centered values $X_1^*,X_2^*$ from $i,j$ respectively. Define $J(\xi,\zeta)$ to be their Jacobian determinant in that order of variables. Use $J=0$ on any nondifferentiability set. This determinant is nonnegative almost everywhere. For maxima it is one if and only if the two starts strictly choose their respective marked sites over the other two classes (the other site and all unmarked paths), off a null set. For logarithmic sums the sign follows by differentiating and using ordering of the two columns of prefix partition functions. Write
\[
 W(\xi,\zeta)=\PP(\eta\le\min(\xi,\zeta))\,
                               \PP(\eta>\max(\xi,\zeta))\,.
\]


\begin{proposition}\label{finitebudget}
Fix $i$, and use intervals $I,J_0$ of consecutive stations for $a,j$ respectively, each containing at least $c w(T)$ stations and satisfying the preceding requirements. For any fixed $C_0$,
\begin{equation}\label{areaavg}
 \frac{1}{|I||J_0|}\sum_{a\in I,j\in J_0}
     \sum_{t,k}\E\int_{\R^2}
       W(\xi,\zeta)J(\xi,\zeta)
       \ind_{\{|X_1^*|\vee|X_2^*|\le C_0 H\}}
                         \dd\xi\dd\zeta
                  \le C \Gamma(T)\,.
\end{equation}
More generally \eqref{transport} below holds with any smooth $g,\Phi$ vanishing at zero with derivatives in $[0,1]$, including $g(x)=\Phi(x)=x$. The sum of expected triangle terms in that formula is at most $C$ for \emph{each} $i,j,a$.
\end{proposition}
\begin{proof}
Take $L=2(C_0+1)H$ and smooth $g,\Phi$ vanishing at zero with derivatives in $[0,1]$ equal to one on $[-L,L]$ and zero off $[-2L,2L]$. Write $\phi=\Phi'$. Integrate the form
\[
                  g(X_1-X_2)\dd\Phi(X_2)
\]
on the centered outputs. For the translation on row $t$ replace each $Z_t(k)$ by $Z_t(k+1)$ in increasing order, moving one coordinate at a time along a straight segment, and propagate through all earlier rows. Write $I_t$ for the expected integral. Only finite cones are needed. Begin with finite terminal values $-N_0$ off the spike and take limits for each fixed $T$.


\step{The area identity}
As the coordinate $y_k$ runs from $u=y_k$ to $w=y_{k+1}$ the two affected bases on row $t$ are
\[
             u\oplus r,\qquad s\oplus w,\qquad r=s.
\]
First separate these moves, changing $r$ and then $s$ from $u$ to $w$. In the $(r,s)$ plane this ordered path followed by the diagonal in reverse encloses the triangle with vertices $(u,u),(w,u),(w,w)$ counterclockwise for either sign of the change. It adds the integral of
\[
                  g'(X_1-X_2)\phi(X_2)
\]
times the output Jacobian on that triangle, by Green's formula \citep[Theorem GT.24]{Green}. Here each base carries its own departure reward. For maxima the formula follows also by subdivision into affine pieces, with tangential derivatives agreeing on shared edges. In this case the area term vanishes: on a rise the second base is constant throughout and on a fall the first is constant. In either case the two successive changes at each single station now combine to a change from $Y_z+\eta_{t,z}$ to $Y_{z+1}+\eta_{t,z}$, by the primitive on one coordinate.

Direct translation on row $t$ takes the final noise instead from $z+1$. For clarity, decompose each single-coordinate integral into removing its old noise, moving the base and adding its final noise. The expected base integrals agree since all remaining noises have the independent law. Pair addition at $k-1$ with removal at $k$. The two bases are then both $Y_k$, and off the pair the other entries have the same law in the two constructions, as in \eqref{mixed}. Write $P_1\dd\xi+P_2\dd\zeta$ for the form pulled back to the two mark variables and $U,V$ for independent rewards. The direct expectation minus that after separating the moves is, for this pair,
\[
         \E\left[\int_U^V P_1(\xi,V)\dd\xi+
                    \int_U^V P_2(U,\zeta)\dd\zeta\right].
\]


Indeed direct addition duplicates $V$ instead of adding $U$, and the initial pair before direct removal is distributed as $(U,U)$ instead of $(U,V)$. The conditional law off this pair is unaffected. Interchanging $U,V$ and averaging gives half the clockwise integral round their square. Half the coverage probability at $(\xi,\zeta)$ is $W$ off the atom lines. Thus with $\Theta_{t,k}$ the indicated nonnegative triangle integral,
\begin{equation}\label{transport}
 \sum_{t,k}\E\int W J g'(X_1^*-X_2^*)\phi(X_2^*)\dd\xi\dd\zeta
                = I_T-I_0+\sum_{t,k}\E\Theta_{t,k}\,.
\end{equation}

For the limiting operation, in both the triangle and the mixed update the base at $z$ always permits the successor $z+1$. At each start and cut there is a path using this step since the required total number of steps to the right is positive. Thus output denominators, when using exponentials, stay bounded away from zero for fixed other data and fixed marks. The mark kernel has finite integral $\E(U-V)^2/2$, the Jacobians in the marked variables are at most one and there are finitely many relevant stations. The triangle limit for sums is justified below. At the outside translations only the increase at $a-1$ and decrease at $a$ on the terminal row, and changes of the two specified starts on the initial row, matter. Terminal changes have a full reachable spike throughout. They converge, including their integrals, by monotone parametrization of each moving output (or direct integration using its exponential mass). For maxima the full spike or a fixed other winning class makes terms at the barrier eventually irrelevant. These observations justify the outside and mixed terms of \eqref{transport}, also for laws with atoms.


\step{Outside terms}
Path ordering gives $\Delta_{a-1}\ge\Delta_a$. In $I_T$ the moving gap stays between these two values since each start uses the two spikes with the same added prices. The net changes go from $X(a,j)$ to $X(a-1,j)+m$ in the second coordinate. Thus
\[
 I_T=\E\!\left[g(\Delta_{a-1})
       \{\Phi(X(a-1,j)+m)-\Phi(X(a,j))\}\right]+e_{a,j},
 \qquad
 |e_{a,j}|\le 8L\E[g(\Delta_{a-1})-g(\Delta_a)]
\]
by the two monotone parts. In $I_0$, station $i$ has already moved when $j$ moves, so
\[
 I_0=\E\int_{X(a,j)}^{X(a,j+1)+m}
                   g(X(a,i+1)+m-s)\phi(s)\dd s .
\]
Split the first difference at $X(a-1,j)$ and the second integral at $X(a,j+1)$. Apart from the shifts by $m$ we have a total bound $C L^2(|I|+|J_0|)$. Indeed in the first sum over $a$ use summation by parts, including telescoping the errors, since $g(\Delta_a)$ is monotone and both functions are bounded by $2L$. In the second sum over $j$ the integrals telescope with a primitive bounded by $8L^2$. By translation the remaining terms agree up to $m^2/2$ per pair: translate the first by one station, then compare $g(X(a,i+1)-X(a,j+1))$ to the integrand's $g$ on the last interval of length $|m|$. Thus the averaged outside terms are bounded by $C(1+H^2/w(T))\le C'\Gamma(T)$. For the unbounded functions allowed in the statement one may first cut off the derivatives outside $[-L,L]$ with $L\to\infty$ at fixed $T$. On the two outside translations the absolute integrals are bounded by $C$ times one plus the squares of the maximum absolute centered values at the starts and ends tested, since on the terminal translation the best of the two spikes costs at most an extra $\log 2$. These have finite expectation. For the mixed terms use the integrability of $W$, and for the triangles use the bound below. This proves the assertions for maxima.


\step{The two moving bases for sums}
Use uncentered quantities for the Jacobian. Put $P_z=\eta_{t,z}$ and write $A_1(z),A_2(z)$ for the two prefix logarithms up to row $t$, excluding that row. Define
\[
 c_z(\lambda)= A_1(z)\oplus(\lambda+A_2(z)),\qquad
 b_z(\lambda)=\partial_\lambda c_z(\lambda),\qquad
 G_k(\lambda)=b_k(\lambda)-b_{k-1}(\lambda).
\]
The $b_z$ are nondecreasing by ordering, with range in $[0,1]$. Use only adjacent columns each reachable from at least one start, as otherwise the Jacobian vanishes. Inaccessible columns may be bridged by any nondecreasing extension of the $b_z$. Put $U_-=u\oplus r$, $U_+=s\oplus w$ in the triangle, and
\[
 V_-=c_{k-1}+P_{k-1}+U_-,\qquad
 V_+=c_k+P_k+U_+ .
\]
Use $Z$ for the aggregate of the two outputs after adding $\lambda$ to the second, before centering, so $Z$ aggregates these two terms and the competitors. The triangle Jacobian is
\begin{equation}\label{jacsoft}
       \frac{\partial U_-}{\partial r}
       \frac{\partial U_+}{\partial s}
        \int_{\R}G_k(\lambda)\exp(V_-+V_+-2Z)\dd\lambda\,.
\end{equation}
Indeed $G_k e^{c_{k-1}+c_k}$ is the determinant of the two-by-two prefix partition functions times $e^\lambda$. For two unpriced outputs $Q_1,Q_2$ we have $\int_{\R}e^{\lambda-2Z}\dd\lambda=e^{-Q_1-Q_2}$, giving the formula by differentiation.


Let $y_*=\max(u,w)$. In coordinates $r-y_*,s-y_*$ the product of the two leading derivatives in \eqref{jacsoft} is at most
$\exp(-\max(|r-y_*|,|s-y_*|))$ throughout the triangle. Indeed on a rise $s\le r\le w$ and the second derivative factor is at most $e^{s-w}$; on a fall use the first and $r\le s\le u$. Thus its integral is bounded by two, and the part where either base differs from $y_*$ by more than $a\ge2$ costs at most $C e^{-a/2}$. This proves also the limiting assertion for the triangle integrals. The Jacobian before multiplication by the two derivatives is bounded by one, so dominated convergence applies in the translated coordinates. If $y_*=-\infty$ in the limit, both marked base contributions vanish at fixed translated coordinates by the feasible successor comparison. Use zero for this triangle.

\step{One fewer row}
Delete the payment on row $t$ and retain just the step from $z$ to $z+1$ at that update. With the later environment translated, for each fixed $t$ this gives the ordinary experiment of duration $T-1$ and terminal $a-1$, with row $t$ fresh for the comparison. In particular the relevant law of the two pieces joined at the cut is the ordinary law, with continuation values $y_{z+1}$. Put
\[
 F_i^0=\bigoplus_z\{A_i(z)+y_{z+1}\}\quad(i=1,2),\qquad
                   Z^0=F_1^0\oplus(\lambda+F_2^0).
\]
The subscript here indexes the starts rather than their stations. We have $Z\ge Z^0-D$ with
\[
           D=\sum_z e^{c_z+y_{z+1}-Z^0}P_z^-\,.
\]
Indeed the mixed bases during the triangle still include these successors. Restrict to them and use Jensen. Given the other rows at fixed $\lambda$,
$\PP(D>a)\le C a^{-5}$ for $a\ge1$ by taking the expectation of the excess above $a/2$ and using \eqref{weakfive}.


For $u_0\ge1$ let $E_{t,k}^\lambda(u_0)$ denote
\[
     |c_k-c_{k-1}|\le u_0,\qquad
     \min(c_k,c_{k-1})+y_*\ge Z^0-u_0
\]
in the shorter experiment. Require $c_{k-1},c_k,y_*$ finite in this test. Since $Z\ge\max(V_-,V_+)$, the exponential in \eqref{jacsoft} is at most one. Outside this test for $u_0\ge100$, if $D$, $|P_{k-1}|$, $|P_k|$ and the two errors relative to $y_*$ are below $u_0/10$, it is at most $e^{-u_0/2}$. This follows by bounding either $|V_--V_+|$ below or $\min(V_-,V_+)$ above relative to $Z$. Using the derivative integral and averaging the fresh row gives
\begin{equation}\label{anglearea}
 \sum_{t,k}\E\Theta_{t,k}
 \le C\sum_{u_0=1,2,4,\ldots}u_0^{-5}
        \E\sum_{t,k}\int G_k(\lambda)
                      \ind_{E_{t,k}^\lambda(u_0)}\dd\lambda .
\end{equation}
Indeed split according to the first successful dyadic threshold for the shorter experiment, using failure at half this threshold for the larger values. The right side uses one ordinary shorter experiment for all $t$ by linearity of expectation, regardless of the different shortenings in \eqref{transport}.


\step{Integration in the price}
We prove the count in \eqref{anglearea} is $O(u_0^4)$. This is the analogue here of \citet[Lemma \texttt{tails:occupation}]{U}. On one row the integral summed over $k$ is at most $C u_0$ pathwise. To see this put $z=\lambda+F_2^0-F_1^0$. In $|z|\le2u_0+2$ use $\sum_k G_k\le1$. Above that range a contribution requires at a station $x\in\{k-1,k\}$ with $y_{x+1}=y_*$ that
\[
                A_2(x)+y_{x+1}\ge F_2^0-u_0-\log 2\,.
\]
Indeed the aggregate term from the first start there is at most $F_1^0$. Choose the leftmost station $x_0$ satisfying this last display, independently of $\lambda$. Then $k\ge x_0$, and the sum of $G_k$ for $k>x_0$ is at most $1-b_{x_0}\le 2e^{u_0-z}$. For $k=x_0$ use that $G_k$ is the derivative of $c_k-c_{k-1}$, which must be in $[-u_0,u_0]$. Thus this term costs at most $2u_0$. For $z<-2u_0-2$ take the rightmost station satisfying the corresponding test from the first start, and treat its immediate right edge separately in the same way.


Let $\widehat d_{t,k}$ be the normalized score in the second family of Section~\ref{sec:twoarms} on this shorter experiment, with positions $k-1,k$ and continuing at $x$ as just chosen. By first-meeting cancellation in the prefix determinant,
\[
          G_k(\lambda)
          = e^{\widehat d_{t,k}+\lambda+F_1^0+F_2^0
                         -c_{k-1}-c_k-2y_*}
          \le e^{\widehat d_{t,k}+2u_0-|z|}
                       \quad\text{on }E_{t,k}^\lambda(u_0).
\]
For $\widehat d_{t,k}\ge-4u_0$, the expected number of rows with any such pair is $O(u_0^3)$ by Proposition~\ref{nearcount}, choosing $h_N$ comparable to and at least $\max(h_*,4u_0)$, or counting all rows if $T-1$ is too small. Indeed take the last scale above this threshold, using \eqref{stepbounds} and $t_N\le C h_N^3$ by \eqref{fivevol}. The per-row bound gives the required contribution. On $-2l\le\widehat d_{t,k}<-l$ for $l=4u_0,8u_0,\ldots$, the expected number of individual positions and rows is $O(l^5)$ by the same proposition using $t_Nw_N\le C h_N^5$ if $S_{T-1}\ge \max(h_*,2l)$, and $O(l^6)$ by counting the entire cones otherwise.

Integration costs at most $2 e^{2u_0-l}$ for each of these positions. This proves the $C u_0^4$ bound, and \eqref{anglearea} is summable. Formula \eqref{transport} now proves \eqref{areaavg}.
\end{proof}

