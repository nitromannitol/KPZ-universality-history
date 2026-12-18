# Revisión independiente de [296] · Ahorro positivo de dos vecinas

**15 de diciembre de 2026 UTC. Dictamen favorable con [294] y [295] como insumos de revisión separada.** Revisé [296](296_expansion_del_ahorro_positivo_de_dos_vecinas.md), SHA-256 2c1c2df1f88b3a7fdb12d9d7ea893ae074ba72640cf44f2eb51be6f0ed6ecae7. Se sostienen (1) para los dos signos en el vértice, (2) para la parte positiva en la raíz de [160] y (3) con constantes uniformes en los tres umbrales. No encontré una implicación inválida. En §5 preciso el índice de la pareja y el alcance de la afirmación sobre el logaritmo.

## 1. Ley y permanencia sobre una barrera

Tomé [294, §§2–4](294_estados_en_el_corte_y_leyes_separadas_de_los_signos.md), c28b9e9480cf3a27, y [295, (2) y §4](295_retorno_con_una_cola_vacia_en_el_vertice.md), 602849bc200f8730. Aquí y en lo sucesivo, los identificadores cortos son prefijos SHA-256. Con $a=b=0$ las dos mitades son independientes, en ambas $i_0=j_0=y_0=0$, y la caída de $R$ en cero cuenta una unidad sin etiqueta. A $x=0$ se usa la ley crítica definida por la transformada de [294, (4)]. No se condiciona directamente en un valor de masa nula de [294, (1)].

Sea $H=H_q$ de [294, (3)], prolongada por cero para $j<0$. Si se empieza en $j\ge\rho\ge0$, la traslación $j\mapsto j-\rho$ conserva las reglas de transición hasta la muerte al cruzar la barrera. La armonicidad se aplica también en $j=\rho$ y en $i=0$, donde $E$ produce un descenso de $j$. Bajo la transformada por $H$ es martingala
$$
 {\bf1}_{\{\inf_{0\le v\le t}j(v)\ge\rho\}}\,
 \frac{H(i(t),j(t)-\rho)}{H(i(t),j(t))}.
$$
En efecto la densidad cancela el denominador y queda la martingala ordinaria trasladada, integrable en cada intervalo finito por el crecimiento cuadrático y los momentos del número de saltos. El cuarto reloj no modifica $(i,j)$.

Para comprobar la normalización en el infinito pongo $n=j+1$ y $S_l=\sum_{h=0}^{l-1}q^h$. La concavidad discreta da $S_l\ge lS_n/n$ para $0\le l\le n$. Por ello, cuando $j\ge\rho$,
$$
 H(i,j)\ge \left((n+1)/2+i\right)S_n,\qquad
 0\le H(i,j)-H(i,j-\rho)\le \rho S_n+i(\rho/n)S_n .
$$
La pérdida relativa es a lo sumo $2\rho/n$ uniformemente en $i,q$. La convergencia $j(t)\to\infty$ de [295, §4] vale desde cualquier estado. En un plazo fijo la palabra $P^{i+j}N^i$ desde el vértice llega a $(i,j)$ con probabilidad positiva bajo la transformada. Se aplica Markov en ese plazo y se usa la autonomía de las tres letras. Así, por convergencia acotada, la martingala anterior tiene esperanza inicial igual a la probabilidad de permanencia perpetua. Esto da (4), incluida $\rho=0$. Si $j<\rho$ ambos lados de (4) son cero.

## 2. Reducción a la ventana y ganancia de un vaciado

Usé los conteos de [293, (2)](293_corte_libre_y_dos_colas_con_etiquetas_de_visita.md), 88223dc73b50c656, y las reglas por mitades de [294, (8)]. Pongo $h_-=0$, $h_+=1$ y $J=h_\pm+j$ en la orientación hacia afuera. En un mismo semieje, para una etiqueta de $Q$ en $v$ seguida de una de $P$ en $w$, el costo exacto es
$$
 h_\pm+j(v)+P(w-)-P(v)
     =h_\pm+j(w-)+Q(w-)-Q(v).
$$
Los dos conteos intermedios excluyen las etiquetas de los extremos. La igualdad proviene de $j=P-Q$ y prueba las dos minoraciones por déficit necesarias para descartar una pareja con etiqueta exterior. En el pasado la etiqueta de $Q$ es la segunda visita en tiempo físico. En el cruce, para cada primera etiqueta de $P$ se tiene $W^\pm=P^\pm(w-)\ge j^\pm(w-)$. El costo $W^-+1+W^+$ domina ambos déficits, incluso cuando uno de esos primeros tiempos cae fuera. Si falta una etiqueta en la ventana se puede usar mínimo vacío infinito para esa opción. La prueba para una visita usa directamente los lados $v$ y $w-$ indicados. Por eso, **sobre la permanencia exterior**, ninguna opción omitida cambia el test conjunto cuando $r,s\le k$. Se conserva incluso la igualdad con el umbral. Los bordes deterministas $u,2u$ no son épocas de salto casi seguramente.

Sea $G_t$ la permanencia exterior a partir de $t$ en ambas mitades y $T_t$ el test de etiquetas limitado a la ventana. Entonces
$$
 \mathcal E\cap G_t=T_t\cap G_t,\qquad
 (\mathcal E\cap G_{2u})\setminus(\mathcal E\cap G_u)
   =T_{2u}\cap G_{2u}\cap
     \{\exists\,\pm,\ v\in[u,2u]\colon J^\pm(v)<k\}.
$$
Sólo después de este reemplazo se integra $G_t$ dado el prefijo. En cada lado, la densidad [294, (4)] multiplicada por (4) de [296] da el numerador trasladado de (5), pues $H(0,0)=1$. Se exige todavía la supervivencia ordinaria desde el inicio. Esto justifica la representación positiva de $A_u$ con horizonte único $2u$. La convergencia $F_u\uparrow F$ usa la variante sin vaciado de [295, (2)].

Si en el suceso diferencia hay una época baja, puede tomarse en un intervalo de constancia. Con $i>0$ ya hubo un $N$. El último $Q$ hasta esa época es etiquetado, pues un $Q$ sin etiqueta deja $i=0$ y sólo un nuevo $N$ puede volverlo positivo. Con $y>0$ la primera $P$ posterior debe ser etiquetada y existe a más tardar al recuperar $J\ge k$ antes o en $2u$. En la fórmula de costo anterior no hubo otro $Q$ desde $v$ hasta la época baja ni otra $P$ desde ella hasta $w$. El costo es exactamente el $J$ bajo de esa época. Esto contradice $d'_{12}\ge k$ y exige $iy=0$. Para $k=1$ no hay época baja en la mitad futura. En las demás situaciones se puede mayorar el nivel de $j$ por $k$ en [295, (2)] y sumar las dos probabilidades sin condicionar en las etiquetas. La otra cota de (6) sigue de $F\le\Pr(d'_{12}\ge k)$ y [294, (6)].

Como control finito complementario enumeré las 216 palabras supervivientes de longitud cinco en las cuatro letras desde el vértice. Para las 46 656 parejas recorrí las marcas en orden físico con caída central sin etiqueta. Calculé los déficits de las visitas simples y el mínimo sobre pares ordenados cobrando las caídas intermedias. Los comparé con la regla por mitades al retener de cero a cinco letras por lado, truncando ambos resultados al menor déficit exterior y comparando sin truncamiento en la palabra completa. No hubo discrepancias en las 279 936 comparaciones. También verifiqué que ninguna época con ambas colas positivas tenía déficit estrictamente menor que el mínimo del costo doble y los dos déficits terminales. La justificación para ventanas arbitrarias es la anterior.

## 3. Diferenciación con el mismo horizonte

A horizonte $t=2u$ la supervivencia, el test de etiquetas y la visita baja dependen de las palabras y sus tiempos, sin dependencia explícita de $x$. Las cuatro cuentas de tasa variable son $P,E$ en cada mitad. Los relojes $N,N'$ mantienen tasa uno. Respecto de los relojes unitarios cada monomio no nulo del peso completo es un múltiplo no negativo, independiente de $x$, de
$$
 w_v(x)=(1+x)^{m-v}e^{-4xt},\qquad
 0\le v\le j^-+j^+\le m .
$$
La última desigualdad se sigue de $i+j=P-E$ en cada mitad. Si un argumento trasladado es negativo el peso y sus derivadas son idénticamente cero. En los demás casos
$$
 (\log w_v)'=\frac{m-4(1+x)t-v}{1+x},\qquad
 (\log w_v)''=-\frac{m-v}{(1+x)^2}.
$$
Así $|w_v'|\le W w_v$, $|w_v''|\le (W^2+m)w_v\le C W^2w_v$, ya que $m\le8t+|m-4(1+x)t|$ y $t\ge1$. La suma conserva la cota relativa. A $t$ fijo un polinomio en $m$ por $2^m$, con constante dependiente de $t$, domina hasta dos derivadas. Se justifican también las laterales.

Bajo los relojes ordinarios de tasas $\mu,\mu,1,1$ por lado, sea
$$
 S=\sqrt t+|m-4\mu t|+\sum_\pm|P^\pm(t)-E^\pm(t)|.
$$
En la supervivencia $W\le S$ y el producto de (5) es $\le CS^4$. Los momentos centrados de Poisson dan $\mathbb E S^{lp+4}\le C_p t^{lp/2+2}$, uniformemente en $1\le\mu\le2$ para $l=1,2$. Para acotar este momento basta conservar la supervivencia hasta dominar el peso y después omitir también ese indicador. Hölder en la medida positiva ponderada de (5) conserva la masa del test $A_u$ con exponente $1-1/p$, exactamente (7). El mismo argumento para $F_1$ y [294, (6)] dan la cota exponencial de sus dos derivadas, reduciendo el exponente de la exponencial.

## 4. Suma de ventanas y resto

Con $x\le u^{-1/2}$, interpolando las dos cotas de (6) y usando $p=256$, la potencia que se resta a $l/2$ en (7) es
$$
 \frac9{16}\frac{127}{128}\frac{255}{256}-\frac2{256}
       =\frac{287369}{524288}
       =\frac{17}{32}+\frac{8841}{524288}.
$$
Queda margen para (8), con una exponencial en $k$ tras absorber el polinomio. Las escalas son diádicas. Las primeras derivadas en cero son entonces absolutamente sumables y para $u\le x^{-2}$ el segmento entero de Taylor está en el rango de (8). La suma de los restos es $O(e^{-dk}x^2(x^{-2})^{15/32})$. La cola de términos lineales en cero cuesta $O(e^{-dk}x(x^{-2})^{-1/32})$. Ambas potencias de $x$ son $17/16$.

En la cola $u>x^{-2}$ también para $A_u(0)$ vale $u^{-1/16}\le x^{1/8}$ con el $x>0$ externo. La suma de las dos colas de valores tiene exponente $(9/8)(127/128)=1143/1024$, superior en $55/1024$ al requerido. Se obtiene (3) y la serie (9) sin postular derivabilidad de una suma de horizontes infinitos en todo $[0,1]$. A orden cero se usa la serie telescópica de probabilidades, de términos no negativos y total $\le Ce^{-dk}$.

## 5. Signos, coeficientes y alcance

Para $m=d'_1,n=d'_2,d=d'_{12}$ se tiene $d\ge\max(m,n)$. La diagonal $r+s=d+1$ en $[1,m]\times[1,n]$ tiene tantos puntos como enteros en $[d+1-n,m]$, es decir $(m+n-d)^+$. Su contribución requiere la diferencia de colas en $r+s-1$ y $r+s$, en ese orden. Como $(Z')^-=(Z')^++d-m-n$, la segunda suma de §4 tiene los tres signos correctos. Los eventos marginales de $m,n$ a nivel $k$ ya implican $d\ge k$. Todos los índices usados satisfacen $r,s\le k$, con $O(k)$ sumandos para cada $k$. La exponencial de (3) y (8) permite las sumas absolutas en umbrales y horizontes, para valores y coeficientes. El factor $q^4=(1+x)^{-4}$ aporta $-4A_\pm$, además de $\Lambda_\pm(B^0)$.

En (2) leo la pareja central determinista $i=\lfloor M/2\rfloor$, $M=\lceil\ell^{120}\rceil$, duración $M\ell$ y convenio de [142, §1](142_reduccion_a_una_pareja_de_vecinas.md), b6e1f399152abcd5, como en [160, §1 y (1)](160_tasa_de_raiz_cuadrada_en_la_ley_de_una_pareja.md), 1372af17861c2b17. Conviene imprimir ese índice en (2) si se cita aisladamente. La extensión de [160] por comparación de alturas se anuncia allí sólo para la media con signo. Aquí basta la convergencia por partes de la raíz indicada con las constantes de [147, (1)](147_coeficiente_de_interaccion_entre_vecinas.md), f93c535cc799e160. Por [294, (7)] se identifica $A_+=J_*^+$. El error de transferencia $O(\ell^{-4})$ para $j^+$ cuesta $O(\ell^{-6})$ en la media y el resto de (1) cuesta $\ell^{-2}x^{17/16}=\ell^{-5/2-1/32}$.

En [265, (1)–(2)](265_forma_con_el_grupo_interior_y_corrimiento_logaritmico.md), afb4f0a5c0201a82, el centro suma $\ell^{-2}(j-J_*)$ con $j=j^+-j^-$. La contribución positiva a ese ajuste empieza con $+B_+\ell^{-5/2}$, sin afirmación de que $B_+$ sea estrictamente positivo o distinto de cero. El vértice de la parte negativa entra con signo opuesto. El argumento excluye un logaritmo en esas dos piezas al orden indicado. No trata las sumas de los semiejes abiertos de [294, (7)], el grupo de mayor separación ni la cancelación total con el término explícito de [265].
