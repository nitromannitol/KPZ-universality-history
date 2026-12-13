# Collision rate of two intervals of stationary slopes

Use the i.i.d. law of [117](../117-limits/proof.md), with an absolute moment $r>5$ and subcritical top mass. All slopes here can be taken from a fixed countable set. In the arriving coordinates of that work put
$$
  J_i^d(t)=H_{i+1}^d(t)-H_i^d(t),\quad
  p_i^d=(J_i^d)^+,\quad n_i^d=(J_i^d)^-,
  \qquad x^-=\max(0,-x).
$$
The fields have stationary differences, use the same weights, and $J_i^d$ is nondecreasing in $d$. Use $b(d)$, $v(d)=-b'(d)$ as in [149](../149-strict/proof.md), $m_0=\mathbb E\omega$ and $\sigma^2=\operatorname{Var}\omega$. Write
$$
      P(d)=b(d)+d-m_0,\qquad N(d)=b(d)-m_0.
$$
For a finite interval $I=(a,b_*]$ of positive length put
$$
 S_i(I)=p_i^{b_*}-p_i^a,\quad D_i(I)=n_i^a-n_i^{b_*},\quad
 M_i(I)=J_i^{b_*}-J_i^a=S_i(I)+D_i(I),\quad
                 v_I=\frac1{|I|}\int_I v(d)\,dd .
$$
The suppressed time is the same on both sides of each definition. The two nonnegative terms in $M$ are the amount staying at a station and the amount moving right in one update. No spatial moment estimate of the form (UM1) is assumed.

**Theorem.** With $I,L$ any two such intervals, at every time and for all integer $k$,
$$
 \mathbb E[D_i(I) S_{i+k}(L)]-
 \mathbb E[S_i(I) D_{i+k-1}(L)]
                     = |I||L|(v_I-v_L).                          \tag{SC1}
$$
In particular if $\sup I\le\inf L$,
$$
                  \mathbb E[D_i(I) S_{i+1}(L)]
                                  = |I||L|(v_I-v_L).              \tag{SC2}
$$
For $I=(d-h,d]$ and $L=(d,d+h]$ this rate equals
$$
           h\big[b(d+h)+b(d-h)-2b(d)\big]
                = h\int_0^h m(d,u)\,du,\qquad
          m(d,u)=v(d-u)-v(d+u).                                  \tag{SC3}
$$
A corresponding identity for the gradients themselves is, for $a\le b_*$,
$$
       \mathbb E[n_i^a p_{i+1}^{b_*}]
            = \sigma^2+N(a)P(b_*)-P(a)N(b_*).                     \tag{SC4}
$$
In particular $\mathbb E[n_i^a p_{i+1}^a]=\sigma^2$ at every label.

## 1. The stationary computation

Iteration of the common maximum update gives
$$
 J_i^d(t+1)=p_i^d(t)-n_{i-1}^d(t)
                              + W_{i+1}(t+1)-W_i(t+1).
$$
The fresh layer is independent of the preceding gradients by the representation of 117. Also $H_i^d(t+1)-H_i^d(t)=n_{i-1}^d(t)+W_i(t+1)$ has mean $b(d)$, so $\mathbb E n_i^d=N(d)$, $\mathbb E p_i^d=P(d)$. Thus
$$
 M_i(I,t+1)=S_i(I,t)+D_{i-1}(I,t),\qquad
          \mathbb E D_i(I)=|I|v_I,\quad
          \mathbb E S_i(I)=|I|(1-v_I).                            \tag{SC5}
$$
The finite second moments are supplied by 117. The fields of gradients are factors of a common i.i.d. array under station translations, hence their cross moments at diverging separation tend to the products of the means. This follows by approximating in second norm by functions of finitely many weights.

Let $U(k)=\mathbb E[D_i(I)S_{i+k}(L)]$, $V(k)=\mathbb E[S_i(I)D_{i+k}(L)]$. Compare $\mathbb E[M_i(I)M_{i+k}(L)]$ on two successive layers using (SC5) and the decomposition $M=S+D$. The two equal-type terms cancel by translation. This gives
$$
             U(k)+V(k)=U(k+1)+V(k-1).
$$
Thus $U(k)-V(k-1)$ is constant in $k$, evaluated at infinity by (SC5). This proves (SC1). For ordered intervals $S_i(I)D_i(L)=0$ pointwise. Indeed $S_i(I)>0$ requires $J_i^{\sup I}>0$, preventing any negative part on $L$. Take $k=1$ and integrate the derivative of $b$ to get (SC2) and (SC3).

For (SC4) put $U_*(k)=\mathbb E[n_i^a p_{i+k}^{b_*}]$ and $V_*(k)=\mathbb E[p_i^a n_{i+k}^{b_*}]$. The same calculation for $J_i^a J_{i+k}^{b_*}$ gives
$$
        U_*(k+1)-V_*(k) = U_*(k)-V_*(k-1)
              +\sigma^2(2\mathbf1_{k=0}-\mathbf1_{|k|=1}).
$$
Here the mixed terms have a minus sign in the product of gradients, and the noise covariance is the final summand. The left side is constant for $k\ge1$, with value $N(a)P(b_*)-P(a)N(b_*)$ at infinity. At $k=1$, $V_*(0)=0$ since $a\le b_*$. This proves (SC4).

## 2. Counting meetings in a region

For ordered $I,L$ on any finite slab $0\le t\le T$ there are measures of paths carrying their masses. Each path starts at some integer and at each step stays or moves one to the right. Use a path measure $\nu_I$ with mass $M_i(I,0)$ starting at $i$. From each station at each time use the two proportions $S_i/M_i,D_i/M_i$ for stay and move, with an arbitrary probability vector if the denominator is zero. This is a random measure defined given the whole field. Its mass at every station and cut is $M_i(I,t)$ by (SC5). Use the same rule for $L$ and the **product** of the two measures in this same field. Both are finite on paths through any given finite set of stations and cuts.

If the $I$ path is at the same station as the $L$ path, the next step with the $I$ path strictly to the left has zero mass. This uses $S_i(I)D_i(L)=0$. As the steps are zero or one, once the $I$ path is weakly to the right it remains so up to null sets. A pair strictly ordered with $I$ to the left that meets in the slab has a unique first meeting step. Just before it the stations are adjacent, with the $I$ path moving and the $L$ path staying. Conversely every such step has this interpretation, up to null sets, since the pair was strictly ordered before it.

For a finite deterministic set of station-time pairs $\mathcal R\subset\mathbb Z\times\{0,\ldots,T-1\}$ count meetings by the station of the moving path and the time just before the step. It follows that the product mass of meetings in this region is exactly
$$
             \sum_{(i,t)\in\mathcal R}D_i(I,t)S_{i+1}(L,t).
$$
In particular for any random subset of pairs starting strictly ordered and forced to meet in this region, of product mass $Y$,
$$
                     \mathbb E Y\le \#\mathcal R\,|I||L|(v_I-v_L).
                                                                    \tag{SC6}
$$
One can use any path measures with the same edge marginals. No independence of a forcing event from the mass is needed.

## 3. An exact formula along a transported level

There is a canonical alternative to random splitting. For $I=(a,b_*]$ let
$$
              E_i(I,t)=H_i^{b_*}(t)-H_i^a(t)
$$
with each profile pinned just once on the whole slab and updated without further subtraction. Differences of $E$ are stationary. Use the level intervals
$$
      C_i(I,t)=(E_i(I,t),E_{i+1}(I,t)] .
$$
For each fixed time these partition the line up to endpoints and empty intervals. In fact $E$ is nondecreasing with spatial increments $M_i$, and the ergodic theorem gives divergence to the two respective infinities since $\mathbb E M_i=|I|>0$. An update gives
$$
                  E_{i+1}(I,t+1)=E_i(I,t)+S_i(I,t).
$$
Thus the station $X_t(I,u)$ containing level $u$ stays or increases by one. Lebesgue measure of levels has the required edge marginals.

For $\sup I\le\inf L$ one has, for every $T\ge1$,
$$
\begin{split}
 &E_{X_T(I,u)+1}(L,T)-E_1(L,0)\ge0
                                \qquad\text{for a.e. }u\in C_0(I,0),\\
 &\mathbb E\int_{C_0(I,0)}
        \big(E_{X_T(I,u)+1}(L,T)-E_1(L,0)\big)\,du
                                      =T |I||L|(v_I-v_L).          \tag{SC7}
\end{split}
$$
Indeed all $L$ levels starting at stations $\le0$ finish weakly to the left of this $I$ level by the ordering after a meeting, also valid for pairs ordered that way initially. This proves the sign. The difference is exactly the Lebesgue mass of $L$ levels starting at stations $>0$ and ending weakly to the left of the $I$ level. These are precisely the pairs in §2 starting with the $I$ level at zero and meeting by $T$. The expected mass equals the sum of the expected meeting masses over times with the moving path at zero just before the step. To see this, split the first count according to the station $i$ of the moving path at each meeting step, translate by $-i$, and sum back over the initial station $-i$. The integrals of level lengths are translation invariant in law, since changing the pin just translates all levels of an interval by a common constant. Use (SC2) to obtain (SC7).

In the other order we have the companion identity
$$
\begin{split}
  & E_0(I,0)-E_{X_T(L,u)}(I,T)\ge0
                               \qquad\text{for a.e. }u\in C_0(L,0),\\
  &\mathbb E\int_{C_0(L,0)}
      \big(E_0(I,0)-E_{X_T(L,u)}(I,T)\big)\,du
                                      =T |I||L|(v_I-v_L).          \tag{SC8}
\end{split}
$$
Now all $I$ levels starting at stations $\ge0$ finish weakly to the right. Those initially strictly to the left that finish weakly to the right give the difference in (SC8). Translate using the initial station of the $L$ path and count the same meetings.

For comparison the mean distance traveled under this measure is exactly
$$
        \mathbb E\int_{C_0(I,0)} X_T(I,u)\,du=T |I|v_I.             \tag{SC9}
$$
Count moves of the $I$ paths by translation as in (SC7) and use (SC5). In particular, by (SC7) the mean change of the centered $L$ discrepancy from $(1,0)$ to $(X_T(I,u)+1,T)$ integrates to zero under this same measure, where centering subtracts $|L|(i-v_L t)$ from $E_i(L,t)$. The starting position and ending time in this formula are fixed. The ending station is selected by the other interval.

For the adjacent intervals of (SC3), the rate (SC2) divided by $h^3$ equals the symmetric second difference quotient of $b$ at $d$. Under (UM1) it converges to $b''(d)$ by [207](../207-regular-labels/proof.md). Without that assumption the identity still holds at each scale. The formulas alone give no uniform positive lower bound on this quotient. $\square$
