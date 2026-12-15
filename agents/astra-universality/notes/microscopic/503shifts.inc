
\section{Signed sums of the shifts}\label{sec:signed}

For an interval $I=(l,k]$ of layers and a number $u$ define
\[
  B(I,u)=a^{-1}\sum_{j\in I}(b_j(u)-c_n),\quad
  \Omega(I,\rho)=a^{-1}\sum_{j\in I}
        \sup_{\substack{|w|,|w'|\le C'\\ |w-w'|\le\rho}}
                    |b_j(w)-b_j(w')|.
\]
Here $C'$ is a fixed enlargement, chosen as needed. In \eqref{homarray} one may use real or integer endpoints, with the same meaning for the sum. The bounds in the theorem apply on every fixed enlargement.

\begin{proposition}\label{signedlaw}
Assume \eqref{basetest}. For $G^b$, the field convergence of the array criterion holds exactly under \eqref{homarray}. More precisely if it holds using a plane with bounded coefficients $b^{\,0}_n,d^{\,0}_n$ and fixed positive multipliers $A',H'$, then
\[
  c_n=b^{\,0}_n-f(v)\ \text{ works in \eqref{homarray}},\qquad
       a(d^{\,0}_n-f'(v))\to0,\quad A'=A,\quad H'=H,
\]
where $A,H$ are those for the fixed law.
\end{proposition}

\begin{proof}
\step{Sufficiency}
Take the fixed-law plane with $c_n$ added to its time coefficient. We prove convergence of the difference from the normalized fixed-law score to zero in probability uniformly over each compact family of grid pairs. First restrict to paths in $|u|\le R$, with $R$ fixed and large. This costs $o(1)$ in both normalized scores with arbitrarily high probability by the restriction argument in Proposition~\ref{jumps} with no jumps, since $B(I,0)=o(1)$. Within this window the absolute gain over the fixed law in units of $a$ is at most $o(1)+L_{C,R}$, for some fixed $L_{C,R}$, by \eqref{sumshiftvar}. For any fixed $\rho>0$ use item 2 of Lemma~\ref{paydistance} with sufficiently small $\delta$. We may keep just the paths whose positions within $\delta n$ time steps always differ by less than $\rho$ in moving coordinates. Indeed take $M$ greater than twice $L_{C,R}$ plus four and a high-probability lower loss bound for the restricted fixed-law score. This gives the assertion for both aggregations.

Divide the layers of each remaining path into at most $2+4C/\delta$ intervals of length at most $\delta n$. In each, evaluate its shifts at the first moving position of that piece. The sum of all errors divided by $a$ is at most $\Omega(I,\rho)$ with $C'>R+1$. The sum of the resulting $B$ terms tends uniformly to zero by \eqref{homarray} at fixed $\delta$. The same comparison holds for a logarithmic sum by bounding the ratio of the weights of every kept path. Take $\rho$ small using the spatial modulus after $R$ has been chosen, then $\delta$ small, and finally $n$ large. This proves the assertion. Interpolation preserves the comparison after a fixed enlargement.

\step{Necessity. Short intervals}
Put $c_n=b^{\,0}_n-f(v)$ and $\Delta_n=a(d^{\,0}_n-f'(v))$. Let $Y$ and $Y^0$ denote the centered scores in preliminary units using respectively the assumed plane for $G^b$ and the fixed-law plane for $G^0$. At both ends of an interval $I$ of length between $\delta n/2$ and $\delta n$, take grid positions nearest the same $|u|\le C$ in moving coordinates, using $|l|,|k|\le Cn$. For every fixed $0<\rho<1$, Corollary~\ref{tinyescape} applies to both problems. With upper limiting exception probability $O_{C,\rho}(\delta^{12})$, on their original coupling we therefore have
\begin{equation}\label{centeredcompare}
             |Y-Y^0-B(I,u)|\le\Omega(I,\rho)+o(1)
\end{equation}
with $C'=C+2$. The spatial plane correction is $O(|\Delta_n|/a^2)=o(1)$ by boundedness of the coefficients. Every kept path can be compared individually, since the two restrictions are identical.

Let $\chi=\DL(0,0;0,1)$. All its positive absolute moments are finite by \citet[Corollary 10.7]{DOV} and its variance is positive. Indeed $\PP(\chi>0)>0$ by Section~\ref{sec:original}. A positive constant law is impossible since composition dominates the sum at the two half durations through station zero, with each term equal to $2^{-1/3}$ times that constant by scaling.

For $t=|I|/n$ we claim, uniformly as above at fixed $\rho$ and fixed sufficiently small $\delta$,
\begin{align}
   |H'-H|t^{1/3}\sqrt{\Var\chi}
      &\le \Omega(I,\rho)+C_{C,\rho}\delta^3+o(1),\label{recoverunits}\\
   |B(I,u)-(H'-H)t^{1/3}\E\chi|
      &\le \Omega(I,\rho)+C_{C,\rho}\delta^3+o(1).\label{recoverinterval}
\end{align}
Here is the justification without a moment assumption on $Y$. Take any sequence of intervals and positions and pass to a subsequence on which the times, $u$, $t$ and $\Omega(I,\rho)$ converge. The latter is bounded uniformly for all small $\rho$ by the local modulus. Also pass to joint distributional limits $Y_*,Y_*^0$, whose marginal laws are $H't_*^{1/3}\chi$ and $Ht_*^{1/3}\chi$ by \citet[Lemma 10.2]{DOV}, with $t_*$ the limiting duration. By tightness and \eqref{centeredcompare}, $B(I,u)$ stays bounded. Its subsequential limits are bounded by a constant independent of small $\delta$, by the common marginal tail bounds in the limit and success probability above $3/4$. Call one limit $B_*$. The closed event inequality gives $|Y_*-Y_*^0-B_*|\le\lim\Omega(I,\rho)$ outside probability $O_{C,\rho}(\delta^{12})$. On the exception the second norm with its indicator is at most $C_{C,\rho}\delta^3$ by the marginal fourth moments and H\"older's inequality. Thus the second norm of the difference is bounded by the sum of the two errors. This bounds both the absolute mean and the difference of the standard deviations, since standard deviation is distance in second norm to constants. This proves both estimates by subsequences.

\step{Necessity. Summing before refining}
For $\delta=1/m$ divide $[0,n]$ into $2m-1$ almost equal integer intervals, for $m\ge2$. At fixed sufficiently small $\rho$ the sum of the $\Omega$ terms is bounded uniformly. Use \eqref{recoverunits} on an interval where this term is at most $C/m$. Send $n$ to infinity and then $m$ to infinity. Since $t\ge1/(2m)$, we get $H'=H$.

For any requested endpoints in \eqref{homarray}, subtract two sums from a common initial layer nearest $-(C+2)n$. Partition each longer interval into almost equal pieces of lengths in $[\delta n/2,\delta n]$ for $n$ large, using $\delta<1/2$ and the enlarged time window. This is possible, for example by taking the number of pieces nearest to the total length divided by $3\delta n/4$. There are $O_C(1/\delta)$ pieces. In summing \eqref{recoverinterval} each layer enters at most twice. The $\delta^3$ errors cost $O_{C,\rho}(\delta^2)$. Send $n$ to infinity, then $\delta$ to zero and then $\rho$ to zero, using the local spatial modulus. This proves \eqref{homarray}, including for endpoints depending on $n$.

Sufficiency now gives the limit centered with the same time coefficient and spatial coefficient $f'(v)$. Comparing it with the assumed limit at moving displacements $1,-1$ and duration one first gives $\Delta_n=O(1)$ by tightness. For any limiting value $\Delta$ the marginal laws must satisfy
\[
             H\chi-H/A^2\mp\Delta
                    \ \law\ H\chi-H/(A')^2 ,
\]
by the skew symmetry of \citet[Lemma 10.2]{DOV}. Hence $\Delta=0$ and $A'=A$.
\end{proof}

\begin{proof}[Proof of the independent array theorem]
Proposition~\ref{jumps} allows the jumps and coupling errors to be removed in either direction, with \eqref{basetest} in force. Proposition~\ref{signedlaw} then proves both implications. This also proves the version with \eqref{sitecouple}--\eqref{clearway}. No assumption of uniform negligibility at a single site was needed.
\end{proof}

