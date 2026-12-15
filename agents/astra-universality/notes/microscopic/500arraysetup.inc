
\section{The array criterion}\label{sec:array}

We prove the assertion on signed shifts and allow further changes of the individual laws. We explain first two decisions in its formulation. Throughout these sections $a=n^{1/3}$ and
\[
              u_z=(x-vj)/a^2,\qquad z=(x,j),\qquad
              D_n(C)=\{z: |j|\le Cn,\ |u_z|\le C\}.
\]
Take the field as in the homogeneous theorem, with a time coefficient $b^{\,0}_n$ and a spatial coefficient $d^{\,0}_n$ allowed to depend on $n$, both bounded. We keep $v$ fixed throughout. When we use the \emph{preliminary units}, take $A=H=1$ there. Thus the target with general fixed multipliers $A,H>0$ reads $H\DL(x/A,s;y/A,t)$ in preliminary units.

\step{How far to test}
At distance $r$ in the $u$ coordinate a detour of duration of order $n$ has deterministic loss of order $a r^2$. An input of size $y>a$ must therefore be tested out to distance of order $\sqrt{y/a}$. This can be much larger than a fixed window. For example, add $6n$ to a uniform $[0,1]$ reward independently with probability $n^{-2}$ at each site. These laws are identical throughout each experiment and \eqref{Lindeberg} holds. For even $n$, between $(0,0)$ and $(n/2,n)$ the set of possible paid sites has size $(1+n/2)^2-1$, by counting the two kinds of step. With probability tending to $e^{-1/4}$ none has the addition and the score is at most $(1+\log 2)n$. Otherwise it is at least $6n$. Thus no deterministic centering gives tightness. No condition comparing the laws at different sites of the same experiment that accepts all constant arrays can repair this example.

\step{What homogeneity means here}
A change constant on a time layer adds exactly that amount to any score crossing the layer, for either operation. Thus one must allow cancellation of successive changes. The question is whether cancellation on straight lines still works when a path can change station to profit by the changes. The spatial modulus in the statement will let us compare a path on each short time interval to a single line. The proof of necessity also uses short intervals, in the opposite order of limits. We take $n$ to infinity before summing errors over a partition and refining it.

\subsection{More general individual laws}

Here are precise allowances in the proof. Set $j$-th layer shifts $b_j(u)$ as in the statement. At each site sample a coupling of $\xi_z$ with a real error $E_z$, independently over sites. The $\xi_z$ have the fixed law $\xi$. Independently of all these pairs sample independent real $J_z$ with $J_z=0$ or $|J_z|\ge a$, requiring $\PP(J_z=0)$ bounded below by a positive constant on each $D_n(C)$. Use
\begin{equation}\label{sitecouple}
                    X_{n,z}=\xi_z+b_j(u_z)+E_z+J_z\,.
\end{equation}
For the shifts one can weaken \eqref{spatialmod}. Take the supremum there over $|u|,|w|\le C$ only and assume, writing $V_j(R)=\sup_{|u|\le R}|b_j(u)-b_j(0)|$, that
\begin{equation}\label{subquadratic}
 \lim_{R_0\to\infty}\limsup_n\sup_{R_0\le R\le C a}
      \frac1{a R^2}\sum_{|j|\le Cn} V_j(R)=0 .
\end{equation}
Indeed \eqref{spatialmod} gives a bound $O_C(a(1+R))$ for the numerator sum by subdivision at any fixed sufficiently small mesh. With just the local modulus this sum is still $O_{C,R}(a)$ for each fixed $R$.

For \eqref{sitecouple} all that is required is existence of these couplings of the individual laws. They may change with $z$ and $n$. We use the conventions
\[
 B_n(C)=\{(x,j):|x|,|j|\le C n\},\qquad
 q_z=\PP(J_z<0).
\]
For every fixed $C\ge1$ impose the following conditions.
\begin{enumerate}
\item For deterministic bounds $e_z\ge0$,
\begin{equation}\label{thinerror}
 \sum_{z\in B_n(C)}\PP(|E_z|>e_z)=o(1),\qquad
     \sup_{\pi\subset B_n(C)}\sum_{z\in\pi}e_z=o(a).
\end{equation}
Use all directed paths in the box, including singletons.
\item For every $y\ge a$ put $r=\sqrt{y/a}$ and $p_z=\PP(y\le J_z<2y)$. Require uniformly
\begin{equation}\label{bandcompare}
   \sum_{z\in B_n(C),\, |u_z|>r}\frac{r^2}{u_z^2}p_z
              \le C'\sum_{z\in B_n(C'),\, |u_z|\le r}p_z
\end{equation}
for a fixed $C'\ge C$ depending on $C$. It suffices to use $y=2^i a$, $i=0,1,\ldots$.
\item Whenever the sum in \eqref{Lindeberg} tends to zero on every fixed box, assume
\begin{equation}\label{clearway}
              \liminf_n\inf_{\pi\subset B_n(C)}\prod_{z\in\pi}(1-q_z)>0.
\end{equation}
\end{enumerate}
The conclusions are unchanged. Only sufficiency uses \eqref{bandcompare}. Only necessity uses \eqref{clearway}. For the laws in that assertion, \eqref{thinerror} holds with zero error. For \eqref{bandcompare}, at each $j$ there are at most $C_1 a^2 2^k r$ sites at distances between $2^k r$ and $2^{k+1}r$. The estimate follows by summing $2^{-k}$, since the inner sum can use the $c a^2 r$ sites at distance at most $r$, enlarging the box by a fixed factor. If the outer sum is nonzero then $r\le 2Ca$. We verify \eqref{clearway} below.


\subsection{Separating the tests}

Write
\[
       \mathcal T_n(C,\epsilon)=
       \sum_{z\in B_n(C)}
           \PP\{J_z>\epsilon a(1+u_z^2)\}.
\]
In the setting of \eqref{sitecouple} and \eqref{thinerror}, condition \eqref{arraycount} is equivalent to
\begin{align}
 y^5\PP(\xi^- >y)&\longrightarrow0,\label{basetest}\\
 \sum_{z\in D_n(C)}\PP(J_z\ne0)&\longrightarrow0,\label{nearjump}\\
             \mathcal T_n(C,\epsilon)&\longrightarrow0\label{farjump}
\end{align}
for all fixed $C,\epsilon>0$. Indeed even \eqref{Lindeberg} alone implies \eqref{nearjump}. First, uniformly for $z\in D_n(C)$, $b_j(u_z)=o(a)$. Otherwise at a violating site take $J_z=0$, $|\xi_z|$ at most a large fixed constant and $|E_z|\le e_z$. This has probability bounded away from zero, contrary to \eqref{Lindeberg}. Thus $b_j(0)=o(a)$ uniformly as well, by rounding to a grid position and using the local spatial modulus. On $J_z\ne0$ and $|\xi_z|\le a/4$, $|X_{n,z}|>a/2$ for large $n$, outside the exceptional events of \eqref{thinerror}. By independence the first two events have intersection probability at least $\PP(J_z\ne0)/2$. Here $D_n(C)\subset B_n(2C)$ for $C\ge1$ and large $n$. The triangle inequality on this box and the fixed-law equivalence following \eqref{Lindeberg} give \eqref{basetest}. When the $J_z$ have common law on each layer, \eqref{nearjump} implies even $\sum_{|j|\le Cn}\PP(J_{n,j}\ne0)=o(a^{-2})$, proving \eqref{clearway}.

Over $B_n(C)$ we now have $\sup_z|b_j(u_z)|/(a(1+u_z^2))\to0$, by using \eqref{subquadratic} with $R=|u_z|$ off any large fixed window. For \eqref{farjump} use the same independence argument on the event $|\xi_z|\le\epsilon a/4$ and halve $\epsilon$ in \eqref{arraycount}. Conversely the only remaining contribution to \eqref{arraycount} outside compact moving windows comes from the positive tail of $\xi$. Its sum even over all stations with $|j|\le Cn$ is at most
\[
           C_{\epsilon,C} n a^2 a^{-6}=o(1)
\]
by summing $(1+u_z^2)^{-6}$. On the compact windows use \eqref{basetest} and \eqref{nearjump}. These arguments use $\max_{z\in B_n(C)}e_z=o(a)$, a consequence of \eqref{thinerror}.

In particular for any fixed law of the inputs on the lattice, with no prior tail assumption, \eqref{arraycount} is precisely the weak fifth-power test
\[
                        y^5\PP(|X|>y)\longrightarrow0 .
\]
For sufficiency use the last summation with exponent five and a vanishing prefactor. For necessity restrict to the inner box.
If the input law is common on each layer but can change with $n,j$, the positive part of \eqref{arraycount} is equivalent to
\begin{equation}\label{halfpower}
 a^2 \sum_{|j|\le Cn}\E\left[
    \ind_{\{X_{n,0,j}>\epsilon a\}}
       \min\left(a,\sqrt{X_{n,0,j}^+/a}\right)\right]\longrightarrow0
                \qquad(C,\epsilon>0).
\end{equation}
To see this, at any given value $y>\epsilon a$ the number of stations satisfying $y>\epsilon a(1+u_z^2)$ in the box is at most $C_{\epsilon,C}a^2\min(a,\sqrt{y/a})$. Replacing $\epsilon$ by $\epsilon/2$ and $C$ by $2C+2$ in the test, the reverse bound with a positive constant holds as well. Integrate using the common law on that layer. The negative term uses just $a^2$ times the sum of the corresponding probabilities.

\begin{lemma}\label{smallexcess}
Under \eqref{bandcompare} and \eqref{farjump}, for every fixed $C$,
\begin{equation}\label{jumpbudget}
       \sum_{z\in B_n(C)}\frac{J_z^+}{a(1+u_z^2)}
                              \pto 0 .
\end{equation}
\end{lemma}
\begin{proof}
Truncate each summand at one. On $y\le J_z<2y$, $y=2^i a$, its expectation is at most $p_z$ on $|u_z|\le r$ and $2p_z r^2/u_z^2$ outside. Sum \eqref{bandcompare} over $i$. On the inner set $J_z\ge a r^2\ge a(1+u_z^2)/2$, and the mark bands are disjoint. Thus the sum of the truncated expectations is at most $(1+2C')\mathcal T_n(C',1/3)$. The probability of any truncation and the truncated sum both tend to zero.
\end{proof}

