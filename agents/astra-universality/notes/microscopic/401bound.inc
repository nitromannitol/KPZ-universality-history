
\section{The comparison after summing over slabs}\label{sec:bound}

We give the estimates needed to turn Lemma~\ref{onelevel} into an identity with a small error. The first is a version of the passage to independent copies in \citet[Lemma \texttt{a:decouple}]{AP}. Our witnesses can be entire sets of variables in tubes.

\subsection{Disjoint sets of variables}

In this section the data consist of finitely many independent random elements. Within each element increasing events are positively associated. In a Poisson model we can use the independent restrictions to the cells of a finite partition, with configurations ordered by inclusion. We record the more general form of the comparison used for pairs of paths.

\begin{lemma}\label{disjoint}
Take a finite list of possible choices for each of $k$ tests. A choice specifies a set of coordinates and an increasing event determined by that set. Allow a fixed list of tuples of choices. The probability that some allowed tuple holds with pairwise disjoint specified sets is at most the probability that some such tuple holds when each test has its own independent array. In the last probability one may drop the disjointness and any of the compatibility restrictions.
\end{lemma}
\begin{proof}
First keep the disjointness restriction. Give the tests independent copies of one coordinate at a time. Conditional on all other coordinates the event before separating this coordinate is a union of at most $k$ increasing events of the one common element. Indeed group tuples using the coordinate by which test uses it. A successful tuple with no use makes the event certain both ways. The probability of the complement of this union is at least the product of the complementary probabilities by association. That product is the probability of the complement after making the copies independent. Iteration proves the result.
\end{proof}

In particular, for a path on a fine mesh we can use a specified region in each fine step, provided the entries restricted to these regions are no larger than the unrestricted ones and are increasing in the data there. Keep the same entrance labels and the same continuation when testing $U_J$. With the exterior fixed, disjoint regions in the slab certifying the two tests at level $u$ give probability at most $\PP_i(E_A)\PP_i(E_B)$. In applying the lemma we use only finitely many paths and finitely many prescribed regions per path. Overlapping regions can first be subdivided by all their boundaries. For increasing events depending on real-valued independent coordinates the association of one coordinate follows by writing the covariance as half the expectation of a product of differences between two independent copies. Association passes to the full product by conditioning one coordinate at a time. For Poisson configurations use \citet[Theorem 20.4]{LP}.

\begin{lemma}\label{twolevels}
Fix offsets in \eqref{UT} and a rectangle of lags and levels, fixed off the slab, of side lengths $L_1,L_2$. Suppose except on an event of conditional probability $\xi_i$ that simultaneous witnesses to
\begin{equation*}
                  F_A(l+\tau_*,u)\,,\qquad F_B(l-\tau_*,u)
\end{equation*}
give disjoint certificates as above for $E_A(l,u),E_B(l,u)$. Then the integral of the positive part on the right of \eqref{level} over this rectangle is at most $2\tau_* L_2+\xi_i L_1 L_2$.
\end{lemma}
\begin{proof}
The first tightened test lies in the original one since the post labels available for $A$ only decrease and the $A$ prefix does not use the lag. For $B$ both the set of stations and the value at retained stations can only decrease under the indicated change. Integrating the two losses in the lag costs at most $2\tau_*$ per level. Use Lemma~\ref{disjoint} for the tightened pair off the exception, retaining only the implication to disjoint occurrence. This last probability is bounded without conditioning on success of the implication.
\end{proof}

For clarity, the prefixes for the tightened tests keep their margins through the right face of the slab. At lag $l$ each beats all rival prefixes by at least $\tau_*$ along the whole prefix, including its end at this face. Indeed the tested post values have optimal prefixes irrespective of the continuation offsets. The same argument gives the two original entrance labels and the level tests at $l$. In particular two such prefixes cannot come close enough on a common fine cut for either prefix to be redirected to the other's station at loss less than $\tau_*$. A single redirection suffices. Thus if entries on the witness paths are computed in tubes of radius $d$ about their fine entrance stations, the redirection test at distance $2d$ on all these cuts suffices for Lemma~\ref{twolevels}. At the initial time of the experiment one can just impose that the groups are farther apart.

\subsection{The data needed for the error bound}

Define
\begin{equation*}
 Z_i(l)=\max_x\{D_i(x)+H_i(x+\rho\ind_{\{J_i(x)=B\}})\}\,.
\end{equation*}
Then $Z_0=\max(M_A,M_B^++l)$ and $Z_p=M$. At offsets $(0,\rho)$ the maximum of $T_A,T_B$ is $Z_{i+1}$. In the two $U$ formulas, replacing $K_i(x,y)$ by $K_i(x+e_J,y+e_J)$ gives $Z_i$ on taking the maximum. Each marginal retains its law by stationarity.

Fix a deterministic number $L\geq 10G$, set $g=G/40$ and use the rectangle
\begin{equation*}
             \mathcal D_L=[-L,L]\times[-3L,3L]
\end{equation*}
in $(l,u)$. We use three bounds, with a common number $\xi\in[0,1]$. Statements in probability over a slab are averaged over the exterior unless explicitly conditional.
\begin{enumerate}
\item For each slab, uniformly in $(l,u)\in\mathcal D_L$,
\begin{equation}\label{seplaw}
 \left|\PP(Z_i(l)>u)-\PP(\max_J U_J^{\dual}(l)>u)\right|\leq \xi
\end{equation}
at offsets $(0,\rho)$. A sufficient condition is that the two maxima may be computed using only data within transverse distance less than $\rho/2$ of the respective entrances, up to failure probabilities with sum at most $\xi$. Indeed condition on the exterior and restrict both experiments in this way. Since the two sets of translated entrances are separated by at least $\rho$, the restricted joint laws agree by stationarity and independence of the data on disjoint regions. This argument only needs equality of the maxima after restriction. It does not require that the two unrestricted members of the pair be separately approximated.
\item For each slab take estimates $M_J^0$ fixed off the slab, with $|M_J^0|\leq L/4$. Require except with probability at most $\xi$ that
\begin{equation}\label{exterior}
 |M_J-M_J^0|\leq g\quad(J=A,B)\,,\qquad
 |H_{i+1}(y+e)-H_{i+1}(y)|\leq g\quad(e=\pm \rho)
\end{equation}
at all possible destinations $y$ in \eqref{UT}. Require also
\begin{equation}\label{tailsL}
 \E[D^2\ind_{\{D>L/4\}}]\leq \xi L^2\,,
 \qquad D=\max(|M_A|,|M_B|,|M_B^+|)\,.
\end{equation}
One way to obtain the first two estimates in \eqref{exterior} is to verify stability under a single independent redraw. For example if the probability of a change exceeding $g$ in a given $M_J$ is at most $\xi'$, then its conditional median differs from the actual value by more than $g$ with probability at most $2\xi'$. Given the actual value outside this band, an independent redraw lies on the other side of the median with probability at least one half. Projecting the median to $[-L/4,L/4]$ costs at most the failure probability in \eqref{tailsL} with factor $16$.
\item For offsets $(0,\rho)$ impose the certificate implication of Lemma~\ref{twolevels} with $\E\xi_i\leq\xi$ on just the following part of $\mathcal D_L$, fixed off slab $i$,
\begin{equation}\label{nearbox}
             |l-\Delta^0|\leq 8g\,,\quad |u-M_A^0|\leq 11g\,,
       \qquad\Delta^0=M_A^0-M_B^0\,.
\end{equation}
\end{enumerate}


\begin{proposition}\label{comparison}
Suppose the three bounds hold. For a measurable test $\phi$ with $|\phi|\leq1$ define
\begin{equation*}
 \Rcal(\phi)=
   \int_\R \phi(l)
    \E\big[\max(M_A,M_B^++l)-\max(M_A,M_B+l)\big]\dd l\,.
\end{equation*}
There is a numerical constant $C$ such that
\begin{align}
 |\Rcal(1)|&\leq4G^2+Cp(\xi L^2+G\tau_*)\,,\label{roughresponse}\\
 \left|\Rcal(\phi)-\E\left[\phi(\Delta)\sum_i X_i\right]\right|
 &\leq C p(\xi L^2+G\tau_*+zG^2)+4G^3\Lip(\phi)\label{response}
\end{align}
for Lipschitz $\phi$ in the second estimate. Moreover
\begin{equation}\label{second}
             \Rcal(1)=\tfrac12 \E\big[(M_A-M_B^+)^2-\Delta^2\big]\,.
\end{equation}
\end{proposition}
\begin{proof}
\step{Truncation of the telescoping sum}
Use the common mean of $M_B,M_B^+$ to subtract the linear call $(l-\Delta)$ and its translated counterpart for $l>0$. In each term only the interval between zero and the threshold remains, with integral of absolute value half the square of the threshold. This proves integrability and \eqref{second}. Truncating to $|l|\leq L$ costs at most $4\xi L^2$ by \eqref{tailsL}. For these lags replace both maxima in the difference by their projections to $[-3L,3L]$ at integrated error $C\xi L^2$, again by \eqref{tailsL}. The difference now equals the integral in $u$ of the corresponding difference of exceedance indicators. Telescope in $i$, use \eqref{seplaw} and then \eqref{level}, initially at $z=0$.

\step{The correction for disjoint occurrence}
Condition off slab $i$. Write $\zeta$ for the conditional failure probability of \eqref{exterior}, $M^0=\max(M_A^0,M_B^0+l)$ and $\Delta^0=M_A^0-M_B^0$. On success,
\begin{equation*}
 M^0-2g\leq \max_J T_J\leq \max_J U_J\leq M^0+2g\,,\qquad
 U_J\leq M_J^0+l\ind_{\{J=B\}}+2g\,.
\end{equation*}
The positive part in \eqref{level} is bounded by $d_i$ and by $\PP_i(F_A\cap F_B)$. Also $d_i\leq\PP_i(E_A^c\cap E_B^c)$ by taking both complements. Thus this positive part is at most $\zeta$ for $u<M^0-2g$ or $u>M^0+2g$. For the remaining levels it is also at most $\zeta$ if $|l-\Delta^0|>8g$. Apply Lemma~\ref{twolevels} on \eqref{nearbox}. This bounds the expected integrated correction by $C(\xi L^2+\tau_* G)$. No translation is made in this term.

\step{Only levels close to the optimum contribute}
Translate the continuation separately in the assigned $B$ term of \eqref{weight} as described before \eqref{X}. Use the same rectangle and deterministic test of $l$. Recompute \eqref{exterior} in the ordinary field for each offset convention. The assigned group now has $U_J=C_i^J(l)\leq M$, so its weight is zero at $u\geq M$. Restrict to $u\geq M-G$. The discarded expectation is $O(\xi L^2)$ after integration for each slab. Indeed the contribution on failures of \eqref{exterior} satisfies this bound. On success, for $u<M-G$ one has $u<M^0-2g$. The first term of \eqref{weight} vanishes and the conditional expectation of the entire second term is bounded by $d_i\leq\zeta$ at each such level. Here the last deterministic level test is made with $M^0$, which is fixed under the conditional integral.

On the retained levels, change $\alpha_i(0)$ to $\alpha_i(z)$. By the same calculation as in Lemma~\ref{onelevel} the conditional expected decrease is at most $z$ per lag and level even after restriction. On success all positive retained weights are inside the exterior rectangle
\begin{equation*}
          |l-\Delta^0|\leq2G\,,\qquad |u-M_A^0|\leq2G
\end{equation*}
by the drop bound of Lemma~\ref{pathmass}. Thus the integrated change costs $C(zG^2+\xi L^2)$ per slab. Extend the integrals to the whole plane, since on success the retained support is already in $\mathcal D_L$ and the total retained weight per slab is bounded by $4G^2$. Finally the stricter lag test in \eqref{X} costs at most $16p G\tau_*$. Replacing $\phi(l)$ by $\phi(\Delta)$ costs at most $4G^3\Lip(\phi)$ by Lemma~\ref{pathmass}. This proves \eqref{response}. Use $z=0$ for \eqref{roughresponse}.
\end{proof}

