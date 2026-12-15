
\subsection{A gap between continuations}

For the ordinary experiment use the last common vertex as fork when it exists. Let $P_1(t),P_2(t)$ denote the stations of the last visits to level $t$ on the selected paths to $F,G$, after their fork. Use levels strictly above its row and below $T$. For a mark the fork is at the center, so all continuations from such levels staying above are ordinary. Let $L_t(x,Y)$ be the maximum negative cost to terminal $Y$ from $(x,t)$, staying strictly above $t$ after the first step. Define
\begin{equation}\label{ugap}
 D_t(x)=L_t(x,F)-L_t(x,G)\,,\qquad
 B_t=D_t(P_1(t))-D_t(P_2(t))\,.
\end{equation}
The function $D_t$ is nonincreasing and $P_1(t)<P_2(t)$ by planarity above the last visits. The raw difference of terminal rewards, negative prices to $F$ minus negative prices to $G$, lies between the two values by following either prefix and testing the opposite continuation. The two margins are nondecreasing in $t$. Indeed one may reach the next last visit along the original path and then optimize to the other terminal. Thus $B_t$ is nondecreasing.

\begin{proposition}\label{udelayed}
Suppose $n\leq G-F\leq n^2$ and $0<\sigma<1/2$. For some $\delta,c>0$, at every level at least $12R$ above the fork and below $T$, with $R=\lceil n^\sigma\rceil$,
\begin{equation}\label{uwide}
 B_t>n^\delta
\end{equation}
except on ordinary probability and absolute marked mass $O(n^{-c})$. In the ordinary case test only pairs with a common vertex.
\end{proposition}

\begin{proof}
We use the opening and short interval arguments of Corollary L8.2, Proposition L8.6 and Proposition F13.9 of \citet{U}. Take $\tau\in(0,\sigma/10)$, $U=n^\tau$, $0<3\lambda<\tau/16$ and $r=\lceil n^\lambda\rceil$. We can decrease $\lambda$ and then take $\delta$ smaller.


\step{The distance at a step of increase}
For some small $\epsilon>0$, if $B_t\leq n^\epsilon$ and $B_{t+1}>B_t$ in the indicated range, then the two last visits at $t$ have separation at most $w_r$, except on an inverse power in both measures.

To prove this consider a margin increasing strictly and take the corresponding path up to $t$ followed by its best cross continuation. It loses at most $n^\epsilon$ against the opposite optimum. It cannot meet its own original path above level $t+C N_*(1+n^\epsilon)+2$ on the continuation. Indeed both paths can be transferred to near winners on the ordinary array by correcting the seam in their lower parts. Any later return to $t+1$ after such a meeting is excluded by Lemma~\ref{uwalk}. Switching to the original prefix through the meeting would therefore give an optimal cross continuation through the next last visit, contradicting the strict increase. The original segment is admissible above $t$ and minimizes to the meeting, so no increase of cost occurs even in the presence of ties.

Suppose the separation exceeds $w_r$. Choose a dyadic $r'\geq n^\lambda/2$ at which it is comparable to $w_{r'}$, by bounded ratios and growth in \eqref{upower}, enlarging the polynomial range if needed. Use the meshes
\begin{equation*}
 L=\lfloor r'n^{-2b\lambda}\rfloor\,,\quad
 H=\lfloor L n^{-b\lambda}\rfloor\,,\quad
 J=\lfloor r'n^{-B_1 b\lambda}\rfloor\,,\quad
 s=\lfloor r'n^{-\lambda/2}\rfloor\,,
\end{equation*}
where $B_1>5+4/\kappa$, $b$ is sufficiently small and $\epsilon$ is then small compared with $\lambda$. We may ignore horizons $T<c' n$ by the fork depth bound. At least $4L$ levels remain to the observations. Otherwise the cross path and the opposite selected path end together and the last $4L$ levels, or all $T$ if shorter, force separation at most $C N_* w_{4L}=o(w_{r'})$ by Lemma~\ref{uwalk}. Here and below that lemma is applied after seam conversion, with the loss small compared to $A_{\lfloor s/4\rfloor}$ and, in the shorter case, to $A_T$.

Over the next $3L$ levels the cross path therefore stays away from the opposite path by a fixed multiple of $w_{r'}$. Over the middle $L$ levels it is disjoint from the originating arm by the preceding argument. By separation at $H$ and oscillation over $J$, a mesh strip as in Proposition~\ref{urecordcount} contains the cross path with fixed proportional clearance and is avoided by both selected paths. Indeed the interval is inset, with all visits covered by the return bound. The corresponding portions and the whole strip are above the seam.

\step{Counting strips relative to the weight}
Use the specific description in the proof of Corollary L8.2. Order the occupied time cells of length $r'$ for approaches at radius $r'$ of the two selected arms above level $12R$ relative to the fork. Use a sufficiently large fixed factor in the distance test. By part 1 of Proposition~\ref{urecordcount}, the ordinal of the cell containing $t$ is at most $C n^a$ with $a>0$ as small as desired. For $r'>T$ there are at most two cells. This applies to the two actual arms since seam conversion keeps these portions unchanged. Use the first approach in that cell and its moving position rounded at width $w_{r'}$. Given this description, there are at most $n^{C_{B_1} b\lambda}$ choices of the mesh strip by the oscillation over the cell and \eqref{upower}, taking $N_*$ small enough. The mesh of times can start at the beginning of the cell. For fixed ordinal, descriptions of the cell and rounded position, including the exact first approach level, are disjoint events determined by the two selected paths.

For fixed description and mesh strip let $E$ require the selected paths to give this description and avoid the strip, and require the meeting or the specified success at the mark, including the sign of the determinant. Fix also the mark variables in the latter case. Use only descriptions with the strip above the seam, where the two options see the ordinary coordinates. In the ordinary case use the full selected paths for avoidance. The event $E$ is decreasing in strip rewards, since decreasing them preserves both selected paths exactly under our common secondary rule. Let $Z$ sum the centered return indicators in the proof of Lemma~\ref{uclip} for $l=\lfloor J/s\rfloor$ slabs, with at most $N_0\leq C(1+w_H/w_s)$ bins at each cut. Then
\begin{equation*}
 |\E[\ind_E Z]|\leq C_{M'}\sqrt{l N_0\log n}\,\PP(E)+O(n^{-M'})
\end{equation*}
for every fixed $M'$, by the bounded overlap exponential estimate of Corollary L8.2. This estimate holds also conditionally on the mark variables because they are away from the strip. Every covariance has nonpositive sign. On the event with the stated competitor, at least half the slabs give changes that raise the competitor above the selected price in reward units, since $n^\epsilon=o(A_s)$ and its portion scores meet the list bound. This forces failure of $E$, as no avoiding path can improve. Thus, just as in the covariance proof of Lemma~\ref{uclip}, the probability of the indicated part of $E$ is at most
\begin{equation*}
 C_{M'}\sqrt{(N_0/l)\log n}\,\PP(E)+O(n^{-M'})
\end{equation*}
apart from list and walk failures that can be charged on the original arrays. Here $l\geq n^{\lambda/3}$ and $N_0/l\leq C n^{B_1 b\lambda} l^{-\kappa}$. The integral at a mark uses a fixed multiplier in absolute value on success conditional on its two varied costs, by \eqref{uareas}. Sum first over the disjoint descriptions at fixed ordinal and fixed mesh choice index, and then over mesh indices, ordinals and dyadic heights. The additive errors permit a polynomial union with arbitrarily large $M'$. Choose $b$ small enough in terms of $\kappa,B_1$, then $a$ small in terms of $\kappa\lambda$, and use Corollary~\ref{umarkmass} with still smaller exponent. This proves the distance assertion in both measures.


\step{Listing the candidate crossings}
At $T-1$ one has $B_{T-1}\geq c(G-F)$ off rapid errors. Both last stations are within $N_*$ of their own terminals by Lemma~\ref{useam}. The cross continuations use the top horizontal row to reach the other observation, so the length lower bound applies to them, while the two own continuations together cost at most $C B(1+N_*)$. If \eqref{uwide} fails, let $t$ be the unique step with
\begin{equation*}
 B_t\leq n^\delta<B_{t+1}
\end{equation*}
for $0<\delta<\min(\epsilon,\lambda)$. It is at least $12R$ above the fork. The separation is at most $w_r$, outside the just estimated errors, so at least $10R$ levels remain by Lemma~\ref{useam} and $G-F\geq n$.

Use a time cell of length $R$ with first level $b_0$ containing $t$ and a moving cell of width $w_R$ containing $P_1(t)$. We describe a list determined by the ordinary data above $b_0-4R$, as in Figure~\ref{fig:ulist}. At four levels $b_0+jR$ for $j=-3,-2,3,4$ use windows of radius $N_* w_R$ in the same frame around the spatial cell. We can list the relevant central pieces of all selected paths as in Lemma L8.4. Here are the details with secondary lengths.

On the first and last of the three intervals use the open connector matrices of Lemma~\ref{urank}, with entries consisting of negative cost and negative secondary length ordered lexicographically. The additive decomposition uses only ordered group operations. The length of a strict chain of positive mixed differences is bounded by the disjoint optimizer count for primary cost, by switching at a common vertex. For the actual paths take the two open connectors from the last lower visits before the first upper hits to those hits. The intervening pieces lie strictly between the two outer levels by the return bound. Their four end stations are in the windows by Lemma~\ref{uwalk}. For each choice of one additive term per connector list one best intervening piece with the two resulting price lists at its ends, allowing the entire open region between the outer levels. For terms attaining the actual connector entries, each competing middle choice extends to a walk between the original outer stations with at least the resulting priced value after restoring the outer additive terms. Its value cannot be better than that of the original, and equality forces the same walk by strict improvement on erasing loops and uniqueness with secondary lengths. This proves inclusion of the actual pieces. The count of pairs of listed pieces is at most $n^{a_0}$ with each prescribed polynomial accuracy for each fixed $a_0>0$, by the moments in Lemma~\ref{urank}, first choosing the order high and then the exponent in $N_*$ small. The deterministic count is polynomial.

Keep disjoint pieces and use the last visits for levels in the time cell and the following level. Require that each part from one last visit to the next followed by an optimal own continuation realizes that arm's earlier last-departure value. All such tests hold on the actual pair by the return bound and optimality. They imply monotonicity of the two terms of $B_t$ with their respective signs by following the same part for the cross trial. Hence each pair supplies at most one threshold crossing. If the first station is in the designated cell and the separation at most $w_r$, record the level, both stations and the number
\begin{equation*}
 d_0=D_t(P_1(t))\,.
\end{equation*}
The actual last visits at these levels are on the listed pieces by the return bound. The difference of the actual terminal rewards is within $n^\delta$ of $d_0$.

Call a listed entry active if in the ordinary array two walks through the indicated stations to the respective terminals lose at most $C_* U$ each and are disjoint from those visits onwards. For each fixed $C_*$ the number of active entries is at most $C n^{a_0}$ outside arbitrarily small polynomial errors. Indeed apply Proposition~\ref{urecordcount} with counting exponent $a_0/2$ to count the cells and the preceding list estimate with the same reduced exponent to count their entries. The exponent $\tau$ is smaller than $\sigma/10$.


\begin{figure}[tbp]
\centering
\begin{tikzpicture}[x=.88cm,y=.51cm,>=Stealth]
 \fill[blue!9] (-2,-3) rectangle (2,-2);
 \fill[blue!9] (-2,3) rectangle (2,4);
 \fill[orange!18] (-2,-6) rectangle (2,-5.35);
 \fill[gray!16] (-.54,0) rectangle (.54,1);
 \foreach \y in {-6,-5.35,-3,-2,0,1,3,4}
   {\draw[gray!70] (-2,\y)--(2,\y);}
 \draw[gray!90!black,dashed] (-2.35,-4)--(2.35,-4);
 \draw[thick,blue!70!black] (-.7,-6.5)--(-.88,-5.9)--(-.73,-5.45)
  --(-1,-4.45)--(-.84,-3.8)--(-1.2,-3)--(-.7,-2)--(-.91,-1.5)
  --(-.6,-1.6)--(-.7,-1)--(-.2,.6)--(-1.27,3)--(-1.05,4)--(-1.35,4.7);
 \draw[thick,orange!80!black] (1.5,-6.5)--(1.16,-5.9)--(1.03,-5.2)
  --(1.32,-4.8)--(1,-3)--(1.27,-2)--(.4,-.8)--(.22,.6)
  --(.6,1.7)--(.4,1.55)--(.95,3)--(.72,4)--(1,4.7);
 \draw[very thick] (-.2,.6)--(.22,.6);
 \node[left] at (-2,-5.675) {$[a,a+h]$};
 \node[left] at (-2.35,-4) {$b_0-4R$};
 \node[left] at (-2,-2.5) {$b_0+[-3,-2]R$};
 \node[left] at (-2,.5) {$b_0+[0,1]R$};
 \node[left] at (-2,3.5) {$b_0+[3,4]R$};
 \node[right] at (2.1,-5.675) {resample};
 \node[right] at (2.1,-2.5) {lower connector};
 \node[right] at (2.1,3.5) {upper connector};
 \draw[<-] (.35,.6)--(2.1,.6) node[right] {test at $t$};
\end{tikzpicture}
\caption{Listing crossings for Proposition~\ref{udelayed}, in moving coordinates. The two connectors bound the number of middle pieces. The last visits at the crossing level are on these pieces. The continuation test and the list use only data above the dashed line. The earlier interval below this line is enlarged for visibility.}\label{fig:ulist}
\end{figure}

\step{An earlier independent interval}
Set $a=b_0-6R$ and $h=\lfloor n^{\tau/2}\rfloor$. Every actual crossing just described implies the following ordinary event for an entry. The ordinary terminal reward difference is within $n^{3\lambda}$ of $d_0$, and the two walks witnessing activity lose at most $n^{3\lambda}$ and are also disjoint at all visits on the $h$ levels after $a$. This follows by converting the two marked winners at the seam. These visits lie above it and after the fork by the depth margin and Lemma~\ref{useam}. In particular $a+h<b_0-4R$. We bound the sum over the entries of the probabilities of these ordinary events, retaining only errors of arbitrarily high inverse powers in the unconditioned arrays.

Replace the open edges between levels $a$ and $a+h$ independently to form a reference array. The entire list in this cell is unchanged. Splice each witness at its first bottom and last top visits by an open crossing in the reference array. Use the reverse comparison on reference optimizers. The endpoint displacements in moving coordinates are at most $N_* w_h$, and the portions replaced and the links have modulus in score at most $N_*' A_h$ by Lemma~\ref{uwalk}, with $\lambda$ as chosen. This comparison uses only ordinary arrays and allows loops. It preserves the designated visits at the entry and the disjoint suffixes by the return bound. Consequently the entry is active in the reference array, since the losses are at most $N_*' A_h=o(U)$. Moreover, the first lower hit for the first actual witness is on a reference walk to $F$ losing at most $N_*' A_h$. Let $D=\lceil h n^\rho\rceil$ for small fixed $\rho>0$. Since $A_h/A_D\leq C n^{-\kappa\rho/2}$, part 2 of Proposition~\ref{urecordcount} puts all such lower hits in boundedly many cells of width $w_D$ in the reference array. Take the polynomial lower height exponent in that proposition below $\tau/2$. We imposed the estimates in both arrays before conditioning, so only a polynomial count is paid for their exceptions.

Condition on the exterior and reference data for this interval. On its middle half use separation at $H=\lfloor h n^{-\rho}\rfloor$ and then oscillation at $J=\lfloor h n^{-B_1\rho}\rfloor$. A mesh strip at this resolution contains the first witness with clearance proportional to $w_H$ and is avoided by the second. By the reference starting list, the whole-interval displacement estimate and \eqref{upower}, there are at most $n^{C_{B_1}\rho}$ choices independent of the fresh data. For a fixed strip condition further on the fresh costs outside it. Use as target the ordinary maximum reward to $G$ avoiding this strip plus $d_0$. The avoidance value is within $n^{3\lambda}$ of the unrestricted one on the necessary event. For the maximum to $F$ use Lemma~\ref{uclip} with this target,
\begin{equation*}
 s'=\lfloor \sqrt h\rfloor\,,\qquad
 l=\lfloor J/s'\rfloor\,,\qquad
 N_0/l\leq C n^{B_1\rho}l^{-\kappa}\,.
\end{equation*}
The tolerance is $O(n^{3\lambda})=o(A_{s'})$ by $3\lambda<\tau/16$ and \eqref{upower}. Return losses obey the same estimate with a sufficiently small extra power. Also $l A_{s'}\gg N_* A_{ls'}$, so the required portion test holds. Taking $\rho$ small enough, the resulting probability after the mesh union is at most $C n^{-c_1}$ for some fixed $c_1>0$. The unused factors $N_*,N_*'$ can be taken after $\rho$ has been chosen.

For each given time cell the cost of the reference activity test is its actual probability under ordinary data, since this cell's list uses only unchanged upper rows. Thus summing these conditional bounds over entries and cells gives at most $C n^{a_0-c_1}$ plus rapid errors, by the expected count of active entries. Different cells need no common redraw. Take $a_0<c_1/4$. For marked crossings the ordinary event just bounded concerns the same ordinary array for all marks. Apply Corollary~\ref{umarkmass} with exponent $c_1/4$ and absorb the exceptional masses. Together with the distance assertion this proves the proposition.
\end{proof}

