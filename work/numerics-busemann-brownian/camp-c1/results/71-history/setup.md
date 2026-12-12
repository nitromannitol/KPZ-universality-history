# Two experiments and their observations

Use independent uniform weights at $t_*$ in the convention of [63](../63-shift/proof.md). We recall the setup to specify what is observed. The horizontal, vertical and antidiagonal means are $a,b,d=a-b$, respectively, $v=t_*$ is the horizontal speed. Sites $(j,t)$ are in layer coordinates. Heights $H$ are defined up to translation, with the stationary update
$$
 H_j(t)=W_j(t)+\max(H_{j-1}(t-1),H_j(t-1)).
$$
Weights $W_j(t)$ are independent uniforms and independent of the preceding profile modulo translation. Use the two terminals $F=(0,0)$ and $G=(k,0)$ for $n\le k\le n^2$. Here $n$ is a large integer. One may translate all data simultaneously.

## 1. The two measures

For $\mu$ use the ordinary stationary process. Follow the maximizing predecessors of $F,G$ backwards to their first common vertex. Call it the center of the experiment for now. We will use cells whose centers can differ from this vertex. The age of this meeting is at least $k$. By [68, (C4)](../68-counts/proof.md), for each prescribed $D_0>0$ there is $K_0>4$ such that the age exceeds $n^{K_0}$ with probability at most $C n^{-D_0}$.

For the second measure use one source $O=(x,-s)$ per summand, the center of that summand, with $s\ge0$. At the transition into layer $-s$ give child $r\le x$ possible parents $r,r+1$ in layer $-s-1$, leaving the parents $r-1,r$ of each $r>x$ unchanged. Use the same weights as in the ordinary array and denote these heights by $H^O$ with a common earlier pin. Thus $x,x+1$ have identical possible parents, giving exactly (S1) of 63 with $u=W_x(-s)$ and $u'=W_{x+1}(-s)$. The success condition at this source is that $F,G$ use the two respective sites $x,x+1$ as ancestors in layer $-s$. Weight its indicator by
$$
 K_{\rm wt}(u,u')=\min(u,u')-u u'\ \in[0,1].
$$
By (S2), summed over all such $O$ this gives the measure $\mathcal D_{0k}$ on the terminal profile, of total mass at most $C\log^P(2+n)$ by [64, (L1)](../64-lift/proof.md). The age of a successful source is at least $k-1$ by reachability. Increase $K_0$ so that all ages above $n^{K_0}$ contribute at most $C n^{-D_0}$ by 64's additional bound, using $k\le n^2$. The weights of the two sites are part of the array in this representation, so the underlying product law is unchanged before multiplying by the indicated factor and indicator.

Almost surely all relevant maximizing choices with stationary inputs are unique, simultaneously for the countably many sources and vertices. Indeed differences at any two distinct sites in a given layer have continuous laws by conditioning on earlier layers. This applies also in the altered layer and thereafter. For fixed endpoints, two different paths between them must use different vertices in some intermediate layer, so their scores differ almost surely. At a modified transition there can be crossing edges between the two sites with identical sets of parents. The winning paths there have the same parent whenever they use those two children. All subsequent ordinary layers preserve order.

## 2. Scales and cells

Put $N=\lfloor\log_2 n\rfloor$. Use a principal band of dyadic exponents and, subsequently, a smaller band
$$
 [N/12,3N/20],\qquad [\zeta N,9\zeta N/5],
 \qquad 0<\zeta<1/48 .
 \tag{H1}
$$
The smaller band is only for reducing the second measure to a bounded density on the first band. Choices on the principal band will be uniform in $\zeta$. Fix $0<\lambda_0<1/3$. In either band, at least $c$ times the length of the band in indices belong to $\mathcal R_{\lambda_0}$ of [65, (E3)](../65-records/scales.md). This is the count in 65 with endpoint ratio $9/5$ in place of $2$. Indeed for a band starting at $m$ the lower width exponent at the right end is $(9/5)/2=9/10$, whereas the upper one at the left end is $2/3$, by (E9) and (L7). Thus the increase of the running maximum in the proof there is at least $c m$.

Keep indices in decreasing order, greedily imposing a fixed minimum separation $L_*$ sufficiently large that consecutive $T_i=2^{r_i}$ and $W_i=w_{T_i}$ decrease by factors at least eight, by (E5) of 65. Use $A_i=A_{T_i}$ and $d_i=2^{\lfloor\log_2 W_i\rfloor}$. Each band has at least $c$ times its length in retained levels with adjusted $c>0$. We use the indexing $0,\ldots,J$ on the principal band, followed by the smaller band. In particular $J\asymp\log n$. Larger gaps are allowed. All retained heights satisfy (E2) with the same parameters.

Use $\epsilon_x=1/64$, $h_i=T_i/8$, and for $v_n$ take the nearest multiple of $2/h_J$ to $v$. Then
$$
 \max_i |v_n-v|T_i/W_i
 \le C (1+N)^P 2^{(3/40-1/12)N}=o(1)
 \tag{H2}
$$
by (E9) of 65. The maximum includes the smaller band since its scales are below the principal ones. In the coordinates $(t,j-v_n t)$ take the half-open product grid of time length $h_i$ and space length $\epsilon_x d_i$ with zero a grid point on both axes. The cells are nested. For the **principal** band, the time and station coordinates $(t_c,j_c)$ of each cell center are integers for large $n$ by choice of $v_n$ and dyadic divisibility. For the smaller band use the same cells, rounding the center station to the nearest integer for the definition of the box. This rounding costs at most one station and does not change the cells.

At level $i$ let $D_i\ge2$ be fixed bounded deterministic radii, to be specified, with $D_i W_i$ decreasing by a factor of at least four per level. On the principal band the upper bound is independent of $\zeta$. For cell $c$ use local coordinates and box
$$
 s=t-t_c,\qquad X=(j-j_c-vs)/W_i,\qquad
 \mathcal B_c=\{-2T_i<s\le2T_i,\ |X|\le D_i\}.
 \tag{H3}
$$
The fresh weights are on the sites of this box. Its bottom cut is uncounted. The point in the cell has $|s|\le h_i/2$ and $|X|\le\epsilon_x/2+o(1)$. By (H2), all descendant boxes are nested within their ancestors. On the principal band translating by the time and station difference between same-level cell centers identifies the boxes and all principal descendant boxes and grids. In fact in grid coordinates the displacement is a multiple of the two cell lengths, which are multiples of the finer ones. No such translation assertion is needed for the smaller band.

Call a coarsest cell admissible if it meets
$$
 n/4\le -t\le n^{K_0},\qquad |j|\le n^{K_0+1}
 \tag{H4}
$$
and use all its descendants. Every box lies strictly between $-t_0'$ and zero, where $t_0'=\lceil n^{K_0+4}\rceil$. The numbers of cells and sources within these cells are bounded by a fixed polynomial. The source or meeting station is in the cone from $F$ and so within (H4) for every age in its time range. For $\mu$ give an exceptional flag if the meeting is outside the admissible cells, of probability $O(n^{-D_0})$. For the second measure retain all sources in the admissible cells and denote the resulting finite measure by $\nu$. Its omitted mass is $O(n^{-D_0})$. In particular there is **no** extra age or position restriction within a retained cell.

## 3. Histories and a bin for the terminal difference

Use the initial stationary profile at layer $-t_0'$ pinned to zero at station zero and all subsequent independent weights through time zero. The center and the terminal values are computed from this information in all admissible experiments. A failure to have a meeting by that initial layer is part of the exceptional flag. Choose
$$
 \ell=n^{-P_*}
$$
for a sufficiently large fixed exponent specified below. Both experiments report the bin $[z,z+\ell)$, $z\in\ell\mathbb Z$, of the terminal difference of the respective heights at $F,G$ in that order. At level $i$ report
$$
 \mathcal H_i
  =(\text{flag, initial profile},\ c_i,\ z,\
      \text{all subsequent weights outside }\mathcal B_{c_i}).
 \tag{H5}
$$
Here $c_i$ is the cell of the meeting or of the source, respectively. On the exceptional flag report the entire ordinary data at every level. The reports increase in information by nesting. We use the corresponding sigma fields, and also write $h$ for a realized history. No paths or exact sources are reported.

For a history $h$ off the exceptional flag with cell $c$ write $P_c$ for the fresh product law in $\mathcal B_c$. Define
$$
 \begin{split}
 a(h)&=P_c\{\text{ordinary first meeting in }c,\ 
                 H_F-H_G\in[z,z+\ell)\},\\
 b(h)&=\sum_{O\in c}\mathbb E_c\left[
   K_{\rm wt}\,\mathbf1_{\{\text{success at }O,\
                 H_F^O-H_G^O\in[z,z+\ell)\}}\right].
 \end{split}
 \tag{H6}
$$
The deterministic cell and bin reports have joint densities $a(h),b(h)$ under $\mu,\nu$ against counting measure on these two entries and the common product law of initial profile and exterior at each cell. This follows by restricting the original product law to each reported cell and bin, using that the sources are summed, and integrating just the interior. In particular the $\mu$-conditional law is the product inside conditioned on the event for $a$ at almost every such history. We do not assume that the $\nu$-reports are absolutely continuous with respect to the $\mu$-reports.

There is a useful crude bound
$$
 b(h)\le C T_i^2\ell .
 \tag{H7}
$$
Indeed both source sites are fresh. On source success their common unweighted parent maximum cancels, and
$$
 H_F^O-H_G^O=u-u'+L(x,F)-L(x+1,G),
$$
where $L$ uses ordinary scores **before** plane subtraction after the source layer. These are fixed conditional on all weights except $u,u'$. Impossible pairs contribute zero. One independent uniform suffices for the factor $\ell$, and the cell contains $O(T_i W_i)\le C T_i^2$ sites.

For $i'<i''$ let $c$ be the reported cell at $i'$ and consider
$$
 M_h=\sum_{c'\subset c}\delta_{c'}\otimes
          P_{\mathcal B_c\setminus\mathcal B_{c'}} ,
 \tag{H8}
$$
summing over its descendants at $i''$. For $y=(c',\omega)$ in this measure, the combined history $(h,y)$ specifies the report at $i''$. Then
$$
 a(h)=\int a(h,y)\,dM_h(y),\qquad
 b(h)=\int b(h,y)\,dM_h(y).
 \tag{H9}
$$
Indeed these are partitions by the finer cell for the ordinary meeting or for the source, using the same reported bin. The product law outside the finer box but within the larger one is used before imposing any test on the center. Regions for different $c'$ may overlap. The formulas hold for a truncated second measure given by multiplying the integrand of each summand in the full experiment by an additional measurable factor in $[0,1]$ and using the corresponding densities in both places.

## 4. A strictly bracketed bin

At a top cut $t_c+2T_i$ use the continuation value $L(j,Y)$ from any station to either terminal $Y$ in the actual later weights, omitting the cut and without plane subtraction. Write $\Delta(j)=L(j,F)-L(j,G)$ where both are finite. On that common interval of stations $\Delta$ is nonincreasing by the aligned-minus-crossed inequality of [68, Section 3](../68-counts/proof.md). If the two selected top sites are $j_F<j_G$ with both continuations finite, then
$$
 \Delta(j_F)>H_F-H_G>\Delta(j_G)
$$
for ordinary heights, and likewise with the source heights on source success for this cell. This follows by comparing the two sites in each maximum, with strictness by uniqueness. After a successful source, the two paths must be distinct at this top cut in either experiment, since going backwards after meeting they use the same predecessors. Top cuts are strictly later than the center.

Except for sets of $\mu$-probability and $\nu$-mass $O(n^{-D_0})$, at all levels on these finiteness conditions we have
$$
 \Delta(j_F)>z+\ell,\qquad
 \Delta(j_G)<z.
 \tag{H10}
$$
To see this, condition on all but the weight at a specified $j_F$ at a deterministic top cut, fixing also a possible source when needed. The two paths on the event of the specified distinct selected sites give a difference equal to this uniform plus a constant. Both continuation differences are independent of it. Failure of the strict margins puts this difference within $\ell$ of one of those two values, at probability at most $4\ell$ before imposing the center and success requirements. Use the union bound over cuts, distinct station pairs in the terminal cones, possible admissible cells and sources. All these numbers are polynomial in $n$, with fixed exponents depending only on $K_0$. For example all indices and times are in $[-2t_0',2t_0']$, and taking $P_*>D_0+20(K_0+5)$ suffices. For $\nu$ use $0\le K_{\rm wt}\le1$ before summing. This argument uses a real bin of positive length. It requires no conditioning on an exact real terminal difference.

