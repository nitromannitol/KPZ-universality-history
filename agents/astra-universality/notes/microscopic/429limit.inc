\subsection{Limit at the chosen label}

Let $\Gamma^{\rm rev}$ denote the coefficient of Proposition~\ref{twostart} for the rule after reflecting both axes and reversing paths. Reversal in the Poisson rules may interchange the two conventions at time cuts. This has no effect at deterministic times. Recall that the pressure and the contact are unchanged. Define
\begin{equation}\label{mult}
       D_m=2\Gamma^{\rm rev}(m)\,,\qquad
       H_m=(D_m^2 P''(m)/2)^{1/3}\,,\qquad
       A_m=2H_m^2/D_m\,.
\end{equation}
For first passage use the corresponding coefficient at the cap in use.

\begin{theorem}\label{fieldbase}
With the rules and tail bounds of Section~\ref{sec:rules} and labels as in Sections~\ref{sec:costs}, \ref{sec:pressure} and \ref{sec:projection}, we have
\begin{equation}\label{fieldresult}
   \big(H_m^{-1}\K^n_{s,t}(A_m x,A_m y)\big)_{(x,s,y,t)\in\D}
          \tod \big(\DL(x,s;y,t)\big)_{(x,s,y,t)\in\D}
\end{equation}
for the directed landscape of \citet[Definition 10.1 and Theorem 10.9]{DOV}. The convergence holds in $c^{\lambda'}_{\rm loc}$ for every $0\le\lambda'<1$, with convergence of all positive moments of the norms on each compact set. The label can vary in the stated compact intervals. In the undirected rule this assertion uses admissible finite caps and the three choices of paths jointly, with a common limit.
\end{theorem}


\begin{proof}
It suffices to work on subsequences on which $D_m\to D_*$ and $P''(m)\to C_*$ for strictly positive finite limits. Such further subsequences always exist by \eqref{sigmapos} and \eqref{curvp}. Check hypotheses 1 to 5 of \citet[Theorem 1.1]{CLT}, using open strips for the undirected rule.

\step{The scores}
Tightness follows from Proposition~\ref{modulus}. Common translations in these coordinates cost only roundings of a physical translation in both coordinates, with vanishing errors in probability by that proposition. Use common integer time layers rounding each face in a finite list. Then intervals with disjoint interiors use independent data, also for open crossings since horizontal edges of the cut levels are unused. In directed steps use a single convention throughout for which end of a step carries its reward. Order on the integer grid follows by Lemma~\ref{tubeorder} with restrictions removed, using monotone rounding. Thus the corresponding tests hold.

For composition split the interval at the given interior time, using the rounded faces. For directed steps with maxima and for both Poisson rules the composition is exact using all intermediate positions. Indeed one can concatenate at a common position, splitting the kinetic integral in the point rule. The deterministic cut almost surely contains no Poisson marks. The positions can be restricted to a large compact interval with arbitrarily small upper limiting failure probability by \eqref{charge} and the whole score lower bound. Indeed a path reaching outside has moving diameter at least the distance from the prescribed initial position. In logarithmic sums maximizing at the cut costs at most $C\log n$ in original units by counting the positions. The same restriction applies since by \eqref{charge} the entire sum over paths leaving the interval is negligible compared to the total, first for large fixed interval and then large $n$. For an open undirected optimizer cut at the first visit to the chosen level. The two pieces give a trial in the plane. Their endpoints are in a bounded moving range except with arbitrarily small upper limiting probability by the same argument. On each piece the plane and open scores differ by $o(n^{1/3})$ in probability uniformly on that range by the proof of Proposition~\ref{modulus}. The reverse comparison follows by concatenation. Passing to the continuous interpolations on compact cuts uses Proposition~\ref{modulus} and the vanishing mesh, as in \citet[Section 8.3]{CLT}.

\step{One duration}
Take $u_n(t)=t^{1/3}$ and $w_n(t)=t^{2/3}$. In the normalized coordinates at fixed duration $t>0$ use a rounded physical duration $l$ nearest to $nt$. Thus the physical units are equivalent with ratios tending to one to $l^{1/3},l^{2/3}$ for score and space. Apply \eqref{charge} to a starting interval of normalized length two and Lemma~\ref{allcuts} for bounded normalized displacements, using \eqref{cubicscale} at a comparable retained time. This gives the two bounds of hypothesis 2 with stretched exponential upper limiting tails, including a linear penalty for displacement. The continuity and approximation estimates permit these bounds on the interpolations, with a fixed enlargement of the testing intervals. All constants are independent of the fixed $t$ and translated testing intervals.


For a section ending at a single normalized position $y$ with starting positions in $[y-r^{1/4},y+r^{1/4}]$ use a strip of radius $r$ in these coordinates, for fixed large $r$. The scores at these pairs are at least $-C r^{1/2}$ in normalized units except with upper limiting probability $C_p r^{-p}$ for every $p>0$. Indeed change to the labels whose contact velocities give normalized displacements equal to each of the $O(1+r^{1/4})$ nearest integers to the required changes. These labels exist at all large $n$ in the enlarged interval by \eqref{curvp}. Lemma~\ref{allcuts} covers each resulting bounded moving box, with a uniform stretched exponential tail. Returning to the reference label costs at most $C(1+r^{1/2})$ by Taylor's formula for $f$, including rounding errors, since the changes of velocity and of label are at most $C l^{-1/3}(1+r^{1/4})$.

Paths leaving the strip have score at most $-c r$ except with the same type of error by the terminal version of \eqref{charge}, including the log sum of such paths. Use simple paths for open costs. Thus restricting the data to the strip changes the scores by at most $r^{-p}$ in normalized units with the required upper limiting error, including in the logarithmic case. Use zero if a restricted entry is absent. The data may include a bounded number of additional station spacings for incident edges or clock moves. Disjoint groups of strips for sections separated by at least $3r$ are independent at large $n$. The result for hypothesis 3 now follows with exponent $1/4$ and linear dependence on the number of sections by a union bound. One can make the comparisons on finite lists with bounds independent of their lengths within each section, then use tightness as in \citet[Section 8.3]{CLT}.

\step{The profile}
Take the independent input $R_n=\sqrt{D_m}\B$. It has stationary increments and satisfies the moment bound by \eqref{sigmapos} and the Gaussian supremum estimate of Section~\ref{sec:calibration}. The clipped prediction test holds by independence and symmetry. Its increment at one is nondegenerate uniformly by \eqref{sigmapos}, and $w_n=u_n^2$. This also gives hypothesis 5.


We verify invariance of the pinned law. On a further subsequence let the field tend weakly to $\K$ for local uniform convergence. We use the compactness and mapping theorems in \citet[p.~1, Results 3 to 5]{Lot}. For fixed $t>0$ put
\begin{equation*}
       X(y)=\sup_x\{\sqrt{D_*}\B(x)+\K_{0,t}(x,y)\}\,,
\end{equation*}
with independent input. This maximum is attained and can be restricted on finite lists to a compact interval except with arbitrarily small probability. Indeed the bounds of hypothesis 2 pass to the limit by the open event inequality, and summation over unit intervals gives a random constant minus a fixed positive multiple of $|x-y|$ at each $y$. The Brownian motion is sublinear by the estimate for $Z'$ in Section~\ref{sec:calibration}.

Apply Lemma~\ref{BMtest} in the reversed rule with physical duration $l$ and arguments $x_i=-y_i/t^{2/3}$ for distinct fixed $y_i$. The reversed starts $p_i$ correspond to original terminal stations $a-p_i$ where $a$ is the nearest integer to $vl$. Their scaled moving positions tend to $y_i$. A reversed end $k$ corresponds to an original start $a-k$ at time zero. Its Brownian input, after multiplication by $(l/n)^{1/3}$, has the law of
\begin{equation*}
               \sqrt{D_m}\B\left(\frac{vl-k}{n^{2/3}}\right)
\end{equation*}
by scaling and reflection. This differs from the desired evaluation only by the rounding of $vl$. For the scores we use reflection of both axes about this time interval, which preserves the centered displacement. Thus the list of $Z_l(p_i)$ in that lemma multiplied by $(l/n)^{1/3}$ converges in law to the list $X(y_i)$. On each fixed compact cut this follows from Proposition~\ref{modulus}, the dense station grid and joint convergence with the independent input. The extra value is irrelevant with probability tending to one. Remove the compact restriction by the two localization statements. Second moments of these lists are uniformly bounded by Lemma~\ref{BMtest}.


Consequently \eqref{output} with prices $t^{-1/3}c_i$, followed by Brownian scaling, gives
\begin{equation*}
           \E\max_i\{c_i+X(y_i)\}
                =\E\max_i\{c_i+\sqrt{D_*}\B(y_i)\}\,.
\end{equation*}
Include zero and differentiate on the right in its price. By bounded convergence the right derivative is the probability that the zero offer, including its price, is at least every other offer. All joint distribution functions of the pinned list follow. Thus $X-X(0)$ has the required Brownian law on finite lists. Passing first on compact cuts and then increasing them proves the two-limit invariance test of hypothesis 4. Indeed on a fixed list the limiting bounded Lipschitz distance to the desired law vanishes with the cutoff, uniformly over subsequential limits by the preceding uniform envelopes. Equivalently one can use the uniform localization of the actual outputs in Lemma~\ref{BMtest}.

\step{Units}
In the convention of \citet[Theorem 1.1]{CLT}, the increment statistic is $D_m$ by the normal characteristic function. For the other statistic use the parabolic test of Section 8.4 there. At each fixed $x$ use the label with contact at the actual velocity for $(0,0;x,1)$ after rounding. Lemma~\ref{allcuts} and \eqref{charge} give a common upper limiting tail for the absolute centered score at this label, independent of fixed $x$. Returning to the original label adds $-x^2/(2C_*)+o(1)$ in the scaled units by \eqref{curvp}. Thus the second statistic tends to $1/(2C_*)$. This gives precisely \eqref{mult} and proves \eqref{fieldresult} for local uniform convergence.


By Proposition~\ref{modulus} this convergence holds in all the claimed spaces with moment convergence by uniform integrability. To see uniqueness of the law on the smaller spaces, embed each little H\"older space on a compact set as a closed subspace of the product of continuous functions there and on its square, using the difference quotient extended by zero on the diagonal. Use a countable compact exhaustion. This gives separable complete metric spaces whose Borel laws are determined by evaluation on countable dense sets. The same proposition gives the assertion of joint convergence at the finite caps.
\end{proof}

