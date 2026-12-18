# Retirar por etapas las visitas próximas al corte

**15 de diciembre de 2026. Objetivo A.** En la escala crítica de [369] se puede aumentar el hueco en una progresión geométrica. Al calcular una diferencia de dos interacciones, el número de visitas que se retiran es entonces comparable al hueco disponible en esa comparación.

## 1. Alcance de la diferencia de dos grupos

En [368, §1] con la raíz y los selectores de [367], se puede usar
$$
      \ell^{4/5}\le H\le\ell^{13/10},\qquad
      \ell^{3/5}\le m\le\min(H/4,\ell^{6/5}),\qquad
      \ell^{3/5}\le R\le\min(\ell,H).
$$
Si $H>\ell$ exigimos además $R\ge\ell^{18/25}$. La fórmula [368, (1)] se mantiene con
$$
                   P_R=\min(1,q_H(R/H)^{1/3}) .                  \tag{1}
$$
El intervalo $A^-$ se obtiene retirando las últimas $R$ filas de $A$, ambos con tamaños entre $H/4$ y $H$, e igual condición de tamaño sobre $J$. Las distancias desde la frontera $f$ a los extremos más lejanos de los grupos son $\le C_0 H$, con $m$ filas libres a cada lado. Como en [368, §1], son deterministas los grupos y los pasos $d,e$ con $\sqrt\ell\,\ell^\eta\le\min(d,e)$, $B\le\ell^{-\eta}\min(d,e)$, $\max(d,e)\le s_m\ell^{-\eta}$, $T_d\le1$.

En el intervalo original de [367] basta verificar el cambio de extremo inferior de $R$ cuando $H\le\ell$. En efecto para todo $\ell^{4/5}\le H\le\ell$, en [367, (3)] se puede tomar
$b_*=\lfloor\ell^{1/10}\rfloor$ gracias a [138, (1)] con $q_H\le1$ y pérdida menor que $1/100$. La duración de [367, (4)] sigue valiendo ya que $b_*/s_h$ pierde una potencia en toda la prueba. En las filas a distancia $\le\ell^{1/20}$ del último requisito de $A^-$ se emplea [341, (2)] en la banda de radio $\lfloor R/40\rfloor$, exactamente como en [367, §§3–4]. El factor adicional al sumar su precio es a lo sumo
$$
           C\ell^{1/20}(1+b_*)^4/R\le C\ell^{-3/20}.
$$
En las restantes se usan las bandas libres de [367, §4], de radio al menos $\ell^{1/30}$ dado que $m\ge\ell^{3/5}$. La suma de las dos progresiones a potencia $-2/3$ se acota igual por $C R^{1/3}$. La lista de celdas usa el acierto en la raíz reducida con déficit $\le K s_H$ y ancho $w_H\ell^\zeta$ como en [367, §3]. Allí sólo hace falta que $M=\lceil\ell^{120}\rceil$ sea de grado fijo suficientemente grande frente a $H$, que $s_H$ domine $b_*$ y que $H$ sea de potencia. Con esto valen [367, (1)–(2)] para el intervalo ampliado hasta $\ell$.

Para $\ell<H\le\ell^{23/20}$ se usan directamente ambos resultados de [367]. Si $H>\ell^{23/20}$ tenemos
$$
    q_H(R/H)^{1/3}\ge\ell^{(2\cdot3/20-7/25)/3}>1 ,
$$
y la probabilidad de soporte se acota por uno. Todavía necesitamos la amplitud de [367, (2)]. En cada nodo del corredor, la pérdida del óptimo con $A^-$ frente al libre del prefijo a ese nodo es $\le\ell^{1/3}$ por [138, (1)] con $q_H\le\ell^{3/10}$. Como $R\ge\ell^{18/25}$, [08, (2)] da pendiente comparable en el tramo de $R$ filas entre sus propios cortes. Se imponen allí todas las visitas, sin mover los demás tramos, por [138, (1)] a precio $\le\ell^\xi$ con cualquier $\xi>0$ prefijado, porque $R\le\ell$. Todas estas verificaciones son simultáneas salvo fallo de potencia arbitraria.

En [368, §§2–4] se conserva el cargo común al variar $A^-$ en $R$ filas ya que $R/\ell\le1$. Los márgenes de [152], [336] y [349] se cumplen pues $H\le\ell^{13/10}$, $m\le H/4$ y $m\le\ell^{6/5}$ en el uso de [152]. Además $m^3/H\ge\ell^{1/2}$, suficiente en [348, §5]. En el uso de [338] y [346] para el peso de la diferencia se necesita $|C^-(x_j)-C^+(x_j)|\le\ell^\xi$ en los nodos, y la constancia del recorte en las fibras de todos los pasos. La primera está comprobada, la segunda sigue de [124] a tope $B$ exactamente como en [368, §3]. El costo de soporte usa los nodos originales seleccionados y la cota recién probada. Así [368, (1)] da la conclusión en todo el intervalo.

## 2. Suma desde el hueco inicial

Sea $x=\log_\ell H-1\in[-1/5,3/10]$ y supongamos
$$
  -2/5<y< Y_*<\min(0,x),\qquad
             y>-7/25 \text{ si } x>0 .
$$
Suponemos márgenes fijos en las desigualdades estrictas. Tomamos $A,J$ de [129, (3)] fuera de la esquina de ancho $l=\lfloor\ell^{1+y}/16\rfloor$, con longitudes en $[7H/16,H/2]$ y hueco entre ellos de $l$ o $2l$ filas. Sea $R_j=2^j l$ para $j=0,\ldots,N-1$, con $R_{N-1}$ la mayor cantidad de esa forma $\le\ell^{1+Y_*}/16$. Definimos $A_0=A$ y retiramos de $A_j$ las $R_j$ filas finales para obtener $A_{j+1}$. Se tiene
$$
  \delta(A,J)=\delta(A_N,J)+
         \sum_{j=0}^{N-1}\{\delta(A_j,J)-\delta(A_{j+1},J)\}.       \tag{2}
$$
La primera contribución admite $m_*\asymp\ell^{1+Y_*}$ filas libres a cada lado de su propia frontera, y en el sumando $j$ se puede usar $m_j=\lfloor R_j/4\rfloor$ en la frontera situada a mitad del hueco antes de retirar $R_j$. En efecto se han retirado $R_j-l$ filas en los pasos anteriores. En el último grupo se retiran en total menos de $2R_{N-1}=o(H)$ filas y las longitudes siguen siendo $\ge H/4$. Ponemos $Y_j=y+j\log_\ell 2$, de modo que $R_j\asymp\ell^{1+Y_j}$ con constantes uniformes, $Y_j\in[y,Y_*+O(1/\log\ell)]$. El redondeo superior de $Y_j$ se puede evitar usando $R_j$ mismo para definir el exponente, a costo del mismo error en el extremo inferior. Por los márgenes, los tamaños entran en §1.

Fijemos $0<\Gamma<2/3$ y definamos para cada $Y$ utilizado
$$
 \begin{aligned}
 u&=\min(0,x),\qquad p=\max(0,x)/2,\qquad
    \sigma(Y)=5/6+Y/3,\qquad \Delta(Y)=\Gamma+u-Y/3,\\
 a(Y)&=\Delta(Y)/4,\qquad
 d=s_m\ell^{-a(Y)-\theta},\qquad e=s_m\ell^{-1/10},\\
 D(Y)&=\sigma(Y)-a(Y),\qquad z(Y)=p+5/6+x/3-2D(Y).
 \end{aligned}
$$
Se entiende $m\asymp\ell^{1+Y}$ en cada aplicación. Pedimos $\Delta(Y)\ge0$, $z(Y)<0$ y $\min(D(Y),\sigma(Y)-1/10)>\max(1/2,2p)$, con márgenes fijos en las estrictas. Usamos el mismo orden fijo $n\ge2$, con $\theta,\xi>0$ tan pequeños como se necesite. Con esto se cumplen las condiciones sobre $d,e$ de §1 y de [350, §3] en esta zona. Los errores de redondeo en potencias aportan sólo constantes. En todos los niveles de (2) se pueden usar cargos y mallas propios.

La contribución de [350, (3)] que interesa es $q_HT_d(d/s_m)Q_H H^{-2/3}$ con $Q_H=\ell^u$, desde la suma simple. Al dividir por $P_H=q_H\ell^{-5/6-\Gamma}$ su exponente sin pérdidas es
$$
           I(Y)=z(Y)-a(Y)+5/6+\Gamma+u-2(1+x)/3 .
$$
Para el término alejado de (2) da $I(Y_*)=I(y)-3(Y_*-y)/4$. En cada diferencia de (2) se usa §1. Esto da, en lugar de $I(Y_j)$,
$$
     I(Y_j)-p-u+\min(0,(2x+Y_j)/3).
$$
En efecto $b_0/b$ lleva exponente $-p$ y el de (1) es $\min(0,(2x+Y_j)/3)$. La expresión es decreciente en $Y_j$, pues $I'(Y)=-3/4$ y la última pendiente es a lo sumo $1/3$. Así basta tomar el máximo de
$$
          I(y)-3(Y_*-y)/4,\qquad
          I(y)-p-u+\min(0,(2x+y)/3).                            \tag{3}
$$

Los demás términos se acotan por los de [350, (3)–(4)] con $Y=y$ en todos los pasos. Aquí se usa el reemplazo de duración (4) de esa nota en **todo** el intervalo, supuesto que se cumplen los márgenes de §1. En efecto el precio restante de [368, (1)] sólo mejora por $b_0/b$ en el término de $1/s_H$ o es el mismo que en [350]. Al crecer $Y$, la potencia de $T_d$ decrece con pendiente $-5/6$, la de $d/s_m$ sólo aumenta con pendiente $1/12$ y la de $T'_e$ decrece con pendiente $-2/3$. Los factores $L_H(d/s_m)^4$ y $(b/s_m)(d/s_m)^4$ tienen potencia constante. Todas las otras potencias, incluyendo las de $L_H b/d$, $L_H T_d^n$ y las de duración, no aumentan. En (2) se suman $O(\log\ell)$ costos. Estos y las pérdidas por $\theta,\xi$ se absorben en una potencia arbitraria al fijar $n$. $\square$
