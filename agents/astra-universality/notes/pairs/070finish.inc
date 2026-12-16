
\section{Conclusion of the proof}\label{pfinish}

\begin{proof}[Proof of Theorem~\ref{presult}]
Fix a velocity with $f(v)<s(v)$. Take a compact interval
of labels containing its supporting interval in the
interior, enlarged slightly within \eqref{pstrict} as in
Section~\ref{pcondition}. We check the order of application
of M. All estimates are uniform on these intervals.

\step{Scales and displacement}
Use the directed rule of M, Sections~1 and 3.1, taking
a site pair as one independent input. The bounded reward
tests after clipping, deterministic path lower bound and
path counts use the exponential moment. Sections~4--5
therefore apply by the disjoint occurrence argument at the
beginning of this paper. Proposition~\ref{pprojection}
gives the variance comparison of Section~6. Use
Section~\ref{pcondition} for M, Sections~7--12,
including Proposition~\ref{plong} for changes of label.
M, Section~13, uses the two variance comparisons and
convexity for the supporting labels. Section~14 concerns
the undirected rule. In
Sections~15--17 the uniform estimates for a chord use
the preceding bounds and independence in separated time
slabs. The motion estimate is deterministic. The matrix
comparison uses the last common vertex, cutting in time
and, for sums, the bound on the number of possible cut
stations. These steps do not separate the two rewards
at a site. They give the hypotheses for
Proposition~\ref{psplit}. Its proof replaces the order
arguments of M, Sections~18--21. Keep the same displacement
$\rho$, lag tolerance $\tau_*$ and level scale $G$.
In Section~22 use the arrival rule for the two free scores
in Lemma~22.1 and throughout the proof of Proposition~22.3.
Its conclusion is a bound on $S_t^2/W_t$ and hence holds
for both conventions. It gives the supply of retained
times by the same count. M, Sections~23--24, use independent
time intervals, the chord estimates and deterministic
joining. This verifies all inputs used in
Sections~\ref{pcount} and \ref{pnoise}.

\step{Meetings and the comparison of two offers}
Use M, Section~25, with Proposition~\ref{pfirst}. The
displacement and score bounds (25.2)--(25.3) preceding it
use concatenation and independent intervals. Omit
Section~26 on Poisson forcing. Use Section~27 through the
negative mean as explained after Proposition~\ref{pcommon}.
Propositions~\ref{psep} and \ref{pcommon} give the two
conclusions of Sections~28--30 needed later. In Section~31
all bounds on the assigned masses, the tightened lag
implication and the bound after moving a station are
unchanged by Proposition~\ref{psplit}. The use of the
meeting conclusion there is for one set of initial
offers and the common continuation. In Section~32 use
the first two moments from Proposition~\ref{pfirst}
in the nested conditioning, and
Propositions~\ref{psep} and \ref{pcommon} with the
restricted cylinder for the tests within one group.
Use Section~\ref{plines} for Sections~33--35, including
the stability of the two regularized coefficients from
Proposition~\ref{psplit} in the exchange of weights.
This proves M, Theorem~35.1, for each orientation.

\step{From the free profile to the field}
M, Sections~36--37, now give the comparison to Brownian
prices, including the nonzero lower bound using the
negative free mean. They use the preceding two-offer
theorem, the moment and localization bounds and independent
continuations. The Gaussian calculation, second difference
iteration and interpolation of retained scales of M,
Section~38, therefore give M, Theorem~38.2 and
Corollary~38.3. In particular $P''$ is locally H\"older
and strictly positive and
\[
              P'(m)=v,\qquad f'(v)=-m,\qquad
                         f''(v)=-1/P''(m)
\]
at the unique supporting label $m$. The modulus argument
of M, Section~39, uses these bounds, disjoint time slabs,
the step bound and the upper and lower estimates already
checked. Its proof for logarithmic sums uses the same
conditional path probabilities given their cut states.
Finally apply the proof of M, Theorem~40.2. Composition
costs at most the logarithm of the number of cut stations.
Disjoint strips read disjoint sets of pairs. The comparison
with Brownian data in that proof uses the reversed rule
as well, available here. Thus with the coefficient of
M, Proposition~36.1, for that reversed rule, put
\[
         D_m=2\Gamma^{\rm rev}(m),\qquad
         H=(D_m^2P''(m)/2)^{1/3},\qquad A=2H^2/D_m .
\]
Both are positive by the bounds there. These are (40.3)
of M, giving exactly the stated field limit.
\end{proof}

