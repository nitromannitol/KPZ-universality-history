# OSBD a densidad fija · IV. Tasas de convergencia

Errores de potencia para la varianza, la ley del perfil y las presiones. Estimaciones cuantitativas de la cola derecha de la semilla.

## Resultados del cuarto tomo

En el equilibrio ordinario a pendiente $r$, a sitio y tiempo deterministas, ponemos $S_n=h_0-h_n$ y tomamos $B_n$ interpolado en los valores $(h_i-h_0+ri)/\sqrt n$ en $i/n$. Para todo compacto interior de pendientes existe $a>0$ tal que para $A>0$ fijo
$$
    \left|\frac{\operatorname{Var}S_n}{n}-\chi(r)\right|
       +d_{\rm BL}\left(\mathcal L(B_n),\mathcal L(\sqrt{\chi(r)}\mathcal B)\right)
                                 \le C_A n^{-a}.
$$
Aquí $\mathcal B$ es browniano bilateral estándar y $d_{\rm BL}$ es la distancia acotada Lipschitz con norma uniforme en $[-A,A]$. Se obtiene el ahorro de potencia en (T). Las funciones $\chi$ y $v''$ son localmente Hölder.

Con $c=v'(r)$ y $A(r)=\chi(r)^2v''(r)/24$, para algún $\epsilon>0$,
$$
 \begin{aligned}
   P(b,r)&=bv(r)+b^3 A(r)+O(b^{3+\epsilon}),\\
   L_c(b)&=bg(c)+b^3 A(r)+O(b^{3+\epsilon}).
 \end{aligned}
$$
Para $b>0$ suficientemente pequeño, $n/T=c$ y $X=T b^3\ge1$, la semilla cumple
$$
    \log\mathbb E e^{b[H(T,n)-Tg(c)]}
             =X A(r)+O\big(\log^2(2+X)+X b^\epsilon\big).
$$
Se incluyen las consecuencias para las desviaciones moderadas con desplazamiento transversal. Las estimaciones admiten pendientes y direcciones móviles en compactos interiores.
