
\section{Counting contacts between two searches}\label{sec:contacts}

To prove a variance estimate for the row, we compare two minima with different starting vertices. A lag added at the second vertex makes the choice of starting vertex strict at all other sites for almost every lag. A change of one starting vertex will later be realized by moving only a part of the environment. The errors involve contacts between the two regions where the respective starting vertices win. We need a bound on the number of contacts integrated over lags, independently of the separation and the height of the rectangle.

The contact and translation arguments follow the proof for bounded useful costs in \citet[Section F12]{U}. We use geometric distance for locating contacts, and test separately whether the two regions are also near in passage cost. We give the details since errors that grow with the cap in this part would affect the exponents in the proof below.

\subsection{Set-up in a closed rectangle}

Take $k$ large, $B$ admissible at $k$, a label $d$ at margin $\rho_*$ and $L=\lceil k^b\rceil$ for fixed $b>4$. Increase the lower bound on $b$ when indicated. Write coordinates in order of station and depth, so that depth increases downwards. Use the induced graph on
\begin{equation*}
 \Lambda=\big([-L^2,L^2]\times[0,L]\big)\cap\Z^2\,,
\end{equation*}
with the same undirected costs at cap $B$, and denote its distance by $T$. For $k^{1/4}\leq j\leq k$, start at one of the two \textbf{roots} $o=(0,0)$ and $z=(j,0)$, with prices $0$ and $dj+s$, respectively. The lag $s$ will be integrated over $[-\kappa j,\kappa j]$ for fixed $0<\kappa<\rho_*/8$. End anywhere on the side at depth $L$ with additional price $-d i$ at station $i$. Put
\begin{align*}
 D(p)&=\min\{T(o,p),dj+s+T(z,p)\}\,,\\
 V(p)&=\min_i \{T(p,(i,L))-di\}\,,\qquad
 U=U_j(s)=\min_p\{D(p)+V(p)\}\,.
\end{align*}
A route will mean a walk from a root to the terminal side, its price including both charges. A site is red if the strict choice in $D$ is the first root, blue for the second. Given the field, ties are confined to finitely many lags and can be ignored under the integral. On a minimizing prefix to a site with strict choice every site has that same strict choice, by concatenation.

A \textbf{contact} of allowance $h\geq1$ at $p$ means
\begin{equation}\label{geocontact}
 D(p)+V(p)\leq U+h
 \quad\text{and each color occurs within distance $h$ of $p$ in maximum norm}\,.
\end{equation}
Write $\mathcal C_h$ for these sites and define
\begin{equation}\label{intJ}
 J(h)=\int_{-\kappa j}^{\kappa j}\E\,\#\mathcal C_h\dd s\,.
\end{equation}
We allow events in the counts to use additional independent variables at fixed sites or edges. All estimates are uniform over $k,j,B,d$, with constants allowed to depend on the law, the admissibility constants, the margin, $\kappa$ and $b$. In particular the deterministic number of sites times the integration length is at most $C k^{3b+1}$. We use rapid errors after integration as well as before it.

\begin{lemma}\label{loccontact}
With rapid error the following hold simultaneously over the indicated lags. Routes of price at most $U+k^{1/32}$ lie within distance $C L$ of the origin. All $p\in\mathcal C_h$ with $1\leq h\leq k^{1/32}$ are at least $c k^{1/8}$ from the depth-zero side and both lateral sides.
\end{lemma}

\begin{proof}
First localize from each root separately with its own free terminal by the argument of Proposition~\ref{urow}, allowing a loss $k^{1/32}$. This applies to the stated routes since each is within that loss for its own root. The rounded contact trial fits inside $\Lambda$ with rapid error, by the confinement in that proof. A walk that leaves a box of radius $C L$ contains an initial portion reaching that radius. Loop erasure up to that visit and \eqref{longcheap} exclude the event since all eligible terminals have displacement $O(L)$ and hence the whole cost is $O(L)$. The normalized support deficit for the full chord is $O(L^{-1/2}\log^C(2+L))$ by \eqref{adequate}, including the allowed loss. Thus its gradient approaches
\begin{equation*}
 p_d^\downarrow=(d,-b(d))\,,
\end{equation*}
in depth coordinates. Gradients sufficiently close to $p_d^\downarrow$ imply a depth increase of at least a fixed fraction of chord length by \eqref{usupport} after reflection in the horizontal line.

By \eqref{lowuniform}, $T(o,z)>(|d|+2\kappa)j$ with rapid error, so all sites within $3 k^{1/8}$ of either root have its color, by the triangle inequality and $B k^{1/8}=o(j)$. Contacts thus lie at distance at least $2k^{1/8}$ from either root. Take a route attaining $D(p)+V(p)$ through such a contact. Its portion to $p$ has diameter at least $2k^{1/8}$. Apply Corollary~\ref{angsum} from scale $r_0=k^{1/8}$ at all sites, with $u_r=r^{-1/8}$, $E=k^{1/32}$ and $F$ larger than the diameter bound in units of $L$. The gradient error is $o(1)$ with rapid error probability. The depth claim follows, and localization gives the lateral bounds.
\end{proof}


\subsection{Ordering and a change in a small box}

\begin{lemma}\label{ordercontact}
Suppose $p,q$ satisfy $D+V\leq U+H$ and each has both colors within $T$-distance $H$. Then
\begin{equation}\label{corder}
 T(p,q)\leq |D(p)-D(q)|+20H\,.
\end{equation}
For each fixed field the lags at which some such single site exists lie in an interval of length at most $6H$.
\end{lemma}

\begin{proof}
At one site a minimizing prefix to a witness of either color followed by a connection to the site and a minimizing tail has price at most $U+3H$, since $D$ is $1$-Lipschitz for $T$. Hence the individual minima including their respective starting prices differ by at most $3H$. Only the second one varies with the lag, at rate one.

Suppose \eqref{corder} fails. The two closed $T$-balls of radius $4H$ are disjoint and connected. At $x$ on either prefix to a witness for $p$ we have
\begin{equation*}
 D(x)\leq D(p)+2H-T(p,x)\,,
\end{equation*}
and at $x$ on a minimizing tail from $p$,
\begin{equation*}
 D(x)\geq D(p)-H+T(p,x)\,.
\end{equation*}
The same inequalities hold at $q$. By the triangle inequality no such arm can meet the opposite ball, a prefix and a tail at the same center can meet only inside its ball, and a prefix and tail for different centers cannot meet. Both roots lie outside both balls because each has a prefix to each ball. Keep prefixes strictly before first entrance, and tails strictly after last exit. Join the tails along the exterior of the terminal side, using an edge to a ball if a tail ends in its ball, and using an exterior neighbor if the two terminals coincide.

This gives three disjoint connected sets, the prefixes of each color and the joined tails, each adjacent to both balls. The two colors are disjoint by strictness. A further vertex in the exterior face can be joined to the two roots and the exterior arc of the tails, since the arc can be drawn immediately along the terminal side. This produces a $K_{3,3}$ minor in a planar graph, contrary to \citet[Theorem 4.4.6]{Die}.
\end{proof}


\begin{lemma}\label{uerase}
Let $1\leq h\leq u\leq k^{1/80}$. For each $p,s$ let $\mathcal B_p$ be an event determined by variables within distance $u$ of $p$, of probability at most $\epsilon$, allowing dependence of the test on $s$. There are fixed positive constants $c,C$ and a large fixed integer $A$ such that
\begin{equation}\label{ueraseineq}
 \int_{-\kappa j}^{\kappa j}\E\sum_{p\in\mathcal C_h}\ind_{\mathcal B_p}\dd s
 \leq C\epsilon
  \sum_{v=\lceil4u\rceil(4A)^i\leq k^{1/40},\ i\geq0}
   v^2 e^{-c v\ind_{\{i>0\}}} J(Cv)
    +O_M(k^{-M})\,,
\end{equation}
for every $M$. Local variables on edges may use a further unit of distance at their endpoints.
\end{lemma}

\begin{proof}
Use Lemma~\ref{loccontact} to discard centers closer than $c k^{1/8}$ to the top or sides at rapid cost. For each other center, at the indicated radii $v$ use the following tests on the annulus with distances from $v$ to $Av$.
\begin{enumerate}
\item There is a connected set $S$ of total cost at most $C_1 v$ separating distances below $v$ from those above $2v$, lying between distances $v$ and $2v$. If the terminal side is within $2v$ the set meets it.
\item Every traversal from radius $Av$ to $2v$ in that annulus costs at least $c_1 A v$.
\end{enumerate}
Use the crossing construction of Lemma~\ref{arm}, clipped at the terminal side, and \eqref{longcheap} after erasing loops. The vertical crossings reach the terminal side whenever required. Take $A$ so large that $c_1 A>C_1+1$, with $c_1$ uniform for $A\geq4$. Failure has probability at most $Ce^{-cv}$. The probability of no success through the last radius is rapidly small, by that last test alone.

At the first success keep all costs having both endpoints at distance at least $v$, and vary the rest arbitrarily among nonnegative costs. The least arrival price at $S$ is unchanged, by first arrival from outside. On a strict prefix to either witness take a point at radius $Av$ before first reaching $S$. Its arrival is strictly below the least price at $S$, since the cost still to pay is at least $c_1Av$ and all arrivals at $S$ are within $C_1v$ of the minimum. Thus its color is preserved for every filling. The prefix to that point has unchanged cost and no competitor touching the altered part can arrive so cheaply.

A route using the interior can be restored in every filling by connecting its first and last visits to $S$ inside that set. If the suffix after the last visit uses the interior then its terminal is within $2v$, and we can finish at a terminal vertex of $S$ instead, with terminal price change at most $4|d|v$. This increases the price by at most $C v$. Consequently $U$ changes by at most $C v$ in either direction. Apply the same replacement to the route through $p$ attaining $D(p)+V(p)$. Its first visit $q$ to $S$ therefore satisfies \eqref{geocontact} in every filling at allowance $C v$ with $C$ sufficiently large. The two witnesses at radius $Av$ are within $(A+2)v$ of $q$. This change of the center avoids a demand on the cost of reaching $p$ in the new filling.

For fixed $v$ and exterior data, the local event is independent of the preceding annulus failure if $i>0$, and both use only the interior variables. Their joint probability is bounded by $C\epsilon e^{-c v\ind_{\{i>0\}}}$, since the preceding scale is $v/(4A)$. If the specified contact and first success are possible, a fresh independent filling has a contact of allowance $Cv$ within $2v$ with probability one by the preceding argument. Thus the conditional count at $p$ is bounded by the displayed probability factor times the conditional expected number of such contacts in that square. This argument also follows by integrating over two independent fillings given the exterior. The multiplicity on summing over $p$ is at most $C v^2$. Integrate over the lag and sum over $v$ to obtain \eqref{ueraseineq}.
\end{proof}


\begin{lemma}\label{ugeotime}
For $h\leq k^{1/80}/10$ each contact at $p$ has both colors within $T$-distance $C h$ except for a local failure at $p$ of probability at most $C e^{-c h}$ within radius $6h$, and the common exceptional event of Lemma~\ref{loccontact}.
\end{lemma}

\begin{proof}
Use the first annulus test of the preceding proof with $v=\lceil 2h\rceil$ and the root separation there. The strict prefixes to the two witnesses meet $S$. The route through $p$ attaining $D(p)+V(p)$ also meets $S$ before reaching $p$. Replace from the first to the last visit as above, or finish on $S$ if the path still visits the interior after the last hit. The removed part through $p$ has cost at most $C h$ since the route is within $h$ of optimal. Moving inside $S$ costs at most $C h$ more. This proves the claim.
\end{proof}


