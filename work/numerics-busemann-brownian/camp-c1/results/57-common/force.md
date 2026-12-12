# Deterministic prefix estimates

Assume the conditions of [the construction](setup.md). Terminal and intermediate comparisons use the prices of [55](../55-center/prices.md).

**Proposition 1.** In each of the two completions the following hold.

* At every site of $J_0$ the actual ancestor at the input of the first rank interval lies in its near window. The relative heights and order on $J_0$ agree in the two experiments.
* For every site of $J_L$ or $J_R$ its actual path between $s_0$ and $s_1$ starts in $J_0$ and stays in the shared region. At the input of the last rank interval its site belongs to the window on its own side. Across the middle interval its endpoints meet the conditions of [56, Theorem 2](../56-merger/middle.md). We have
$$
 |\widehat H(l,s_1)-P_*|\le B_{\rm pre}\quad(l\in J_L\cup J_R).
 \tag{CM4}
$$
Here and below the local time in a profile notation indicates the corresponding original time in the definition of $\widehat H$.
* For a competing path take the entire segment from its first contact to its last contact with the box, in the sense of (CX8), then keep just the part earlier than $s_1$. If nonempty, that part satisfies
$$
 e(\pi_{\rm pre})\ge P_*-B_{\rm pre}+(b/2)d(\pi_{\rm pre}).
 \tag{CM5}
$$
For an empty part the inequality with diameter zero also holds. This assertion is for a full competitor to $F$ or $G$. In particular the cut $s_1$ can occur with the path far outside the box.

**Proof.** Here is the lower bound on a concatenation of pieces. Use (CM1) on ordinary intervals, including a portion of any such interval. If a pulse is used, its full piece costs at least
$$
 p_j-2ab+b\,d(\pi_j)
$$
since its diameter is at most $2a$, with the appropriate free price on that side. For a pulse missed entirely in time its cost contribution is zero. On any other pulse piece we have a lower bound as in (CM1) with constant one, by (RT5)–(RT6), in the following applications.

Indeed if the piece is the full interval, this holds on not using it, including when it visits both cores of a double pulse. If just part of it occurs, a time cut strictly inside a pulse in these comparisons must be a lateral contact with the box. Neither of the artificial cuts $s_0,s_1$ nor a time face cuts the interior of a pulse. The lateral cut is within two stations of the face, outside all the tubes by (CM2). Thus if a core is visited the path must leave its tube on that piece, as required by (RT6). Endpoint coincidences with interval boundaries can use either assignment of a zero-duration portion of a walk, whose normalized charge is at least $b$ times its diameter for large $w$, by downstream movement and $\lambda>0$. One can equivalently include the whole portion on the relevant side of that cut.

In all these applications the concatenation starts within $|x|\le D+1$, there are at most seven pieces and the sum of position coefficients is at most $7\omega<b/2$. By (RT3) we obtain
$$
 e(\pi_{\rm pre})\ge
   \sum_{\rm used}p_j -B_2+(b/2)d(\pi_{\rm pre}),
 \qquad B_2=4B_{\rm reg}+10+7\omega(D+1).
 \tag{CM6}
$$
The same formula applies if we stop at $s_0$. 
For (CM5) the sum on used pulses is at least $P_*-1$ even if the list of used pulses is empty, since omitted prices are negative. Also $B_2+1\le B_{\rm pre}$. Thus (CM5) follows. This argument also treats intermediate comparisons to sites $l$ at $s_0,s_1$ if we bound their charged heights below by (CM6) minus $B_0$, by the first-contact comparison of 55.

For a site at $s_0$ the ordinary candidate using the first pulse at its free price has charged height at most
$$
 B_0+p_0+2B_{\rm reg}.
$$
Use a bottom site near zero, the connection to the free-price input, then the connection from its output to the specified terminal of the first rank interval. All are admissible extended paths because of the corresponding upper bounds and the unchanged bottom heights. Missing the first pulse gives a strict excess by (CM6) and the gain choice. Using it places the site at the rank input in the prescribed near window. The actual path on this rank interval stays inside the shared region by (CM1)–(CM2) since it is calibrated. By [56, Lemma 1](../56-merger/local.md) the first assertion follows.

Now consider either terminal window at $s_1$. Use all three pulses at their free prices with the last tube on the chosen side, connecting in the ordinary intervals between them and starting at a bottom site near zero. This gives
$$
 \widehat H(l,s_1)\le P_*+B_0+3 B_{\rm reg}+2 .
 \tag{CM7}
$$
Again these are extended candidates. By (CM6) the selected path uses every pulse. If it missed one it would have lower bound $P_*+F-1-B_2-B_0$ when some are used, and $-B_2-B_0$ when none is used. Both contradict (CM7). The resulting lower bound also proves (CM4).

The last tube used must be on the specified side. Otherwise the last rank interval costs more than $10 B_{\rm pre}$. On the preceding pieces the same argument as (CM6), starting at first contact and with a used pulse, gives cost at least $P_*-1-B_2$. This contradicts (CM7) after adding the prefix price bounded below by $-B_0$. All three used pulses lie inside the shared region. In particular the path at $s_0$ is in $J_0$ and the middle endpoints are in the near windows at zero and on the specified side. The whole middle portion and the last rank portion stay inside the shared region by (CM1), (CM2), the upper bounds and calibration. This proves all assertions. $\square$


## The common observations

Choose $l_L,l_R$ the departures nearest the centers of $J_L,J_R$, and put
$$
 U=H^{\rm new}_{l_L}(s_1),\qquad V=H^{\rm new}_{l_R}(s_1),
 \qquad \chi_0=\mathbf1_{\{l_R\prec l_L\}},\qquad
 m^\circ=U-V-\chi_0 .
$$
Use original times when evaluating these heights. Let $j_L,j_R$ be the two reference stations. Let $r_l$ on each window be the height of $l$ minus its reference height.

**Corollary 2.** Under the conditions of Proposition 1 the two configurations on $J_L\cup J_R$ agree up to a common height translation with the same restricted order. The actual paths from these sites back to $s_0$ coincide after the indicated translation. All sites in each window have the same ancestor at time $h+\tau$, distinct from the other window's ancestor. For any cross pair the order is the same as for $l_L,l_R$, with the same path meeting if it occurs before $h+\tau$ and after $s_0$. In particular the two experiments have the same event that this meeting is in a given common descendant cell $d$. Also $\chi_0,m^\circ$ are common and
$$
 \begin{split}
 |m^\circ-\lambda(j_R-j_L)|&\le (2B_{\rm pre}+1)\sqrt w,\\
 |r_l+\lambda(j(l)-j_\iota)|&\le 2B_{\rm pre}\sqrt w
                       \qquad(l\in J_\iota,\ \iota=L,R).
 \end{split} \tag{CM8}
$$
The lists $(r_l)$ within the two windows can be obtained from just the last restricted rank rectangles. The first difference $U-V$ is not required from those rectangles.

**Proof.** Apply [56, Lemma 1](../56-merger/local.md) first to the first rank interval as in Proposition 1, then to the whole common region between $s_0$ and $s_1$ with inputs in $J_0$. Actual winners are included, so the relative heights, order and selected paths are common. Apply the same lemma separately to both last restricted rectangles. This gives the common ancestors within each window, and the two ancestor sites are in disjoint near windows at $h+\tau$. The order between paths with distinct ancestors is inherited from the order of those ancestors, by [35](../35-order/ancestors.md) or (WO1). Once the two representatives of a cross pair are traced to $h+\tau$ their earlier paths are the same for all choices of the pair. All descendant time ranges are strictly between $s_0$ and $h+\tau$, so membership of the meeting in any specified descendant is common. The bounds follow by subtracting (CM4) for two sites and $0\le\chi_0\le1$. The relative lists come from subtracting integer components in any available common row of each rank rectangle, by 56. $\square$

On the event of Theorem 2 of 56 for a common auxiliary word on $I$, the two reference paths meet inside $c$. Indeed Proposition 1 verifies exactly the required incoming and outgoing positions there, as well as containment in the common region. Thus there is one common descendant cell $d$ containing this meeting. This conclusion uses the auxiliary event only to ensure a positive lower mass. Agreement of the events and marks in Corollary 2 does not require that event.

