# Control independiente del primer encuentro en el adjunto

**Favorable para (I1)–(I14) y la adenda A–C.** Se puede eliminar la dinámica auxiliar de pares de los usos examinados. La deuda de (I8) es exactamente cero. El signo $F-G-z>0$ y el traslado de la marca del emisor son los adecuados. Hay un ajuste menor en la variante con (485) a la que alude §6, descrito en el punto 4. Queda aparte la adenda propia final, pendiente de revisión.

2026-12-15 07:23:18 -0300, Santiago de Chile. Examiné [piso_invertido v1](../fuentes/piso_invertido.md), SHA-256 `98dfb2ba5851e07ba33a15d2706f65cc572e52546226a753e4a1c7472d7bfd54`. No participé en esa propuesta. Ya había controlado las versiones con la regla de pares de [14](../capitulos/14_cruce.md) y [15](../capitulos/15_semilla.md). Trabajé de nuevo sobre la orientación física clásica. Los capítulos que cito a continuación tienen las huellas de la fuente y se comprobó que concuerdan. El modelo usa Poisson ordinarios de tasa uno en la recta, entradas deterministas en la losa, retornos al mismo reloj, adhesión lateral sin cobro y permanencia de premio uno. Los resultados son uniformes en el compacto interior con ampliaciones, para datos previamente fijados.

## 1. Transferir una ganadora

La transposición en (I1) exige invertir el **orden de las fechas**, sin reflexión espacial, intercambiando la cara inicial y final de la marca según [01 §§1–2](../capitulos/01_relojes.md). El núcleo sin piso conserva el vacío. El adjunto emite desde un único sitio. Por eso una inversión de orden espacial de dos listas fuerza encuentro y rige Monge.

A precio relativo $z$ fuera de los residuos de empate, los sitios con $P_i>Q_i+z$ preceden a los de la otra clase entre los viables. Las asignaciones de (I2) usan las posiciones **anteriores**. Basta el origen de cada paso utilizado para transferirlo y la nueva trayectoria puede omitir marcas. Un prefijo de ganadora combinada siempre tiene la prioridad correspondiente, pues una mejora allí seguiría su mismo sufijo. El camino de A trasladado ocupa la fila $i-1$ incluso si durante la espera cambió el extremo $k$ de la clase. Sólo interesa la asignación a la fecha de cada emisión. En el terminal,
$$
        q+f_{y-1}-f_y=\psi_0(y)-\psi_0(y-1).
$$
El de B no cambia. Esto prueba (I3), incluida la desaparición de una clase. Para la ley, cada colección finita de conteos destino sólo lee directamente un conjunto finito de fuentes más el auxiliar. La selección usa el pasado conjunto, y a todo instante da una inyección en esas fuentes. La exponencial del §2 tiene deriva nula por compensación y está acotada en el intervalo. Sus esperanzas condicionales prueban independencia de los incrementos de salida en cada familia finita. La ley conjunta con el ambiente viejo no necesita ninguna propiedad de independencia.

## 2. Distinguir una marca y abrir después el silencio

En una coincidencia de óptimas de las dos familias los valores de continuación con el precio terminal común son idénticos y se puede tomarlos en el mismo sufijo. En (I4) esto pone $\Delta=F-G$ en la clase de residuos de las diferencias de ofertas. A lo largo de una ganadora de A vale $P_i-Q_i\ge\Delta$. En la de B vale la desigualdad opuesta. Antes de la primera coincidencia, la igualdad en la segunda daría una óptima de A por el mismo sitio. Por integridad relativa, toda posición anterior de la elegida de B satisface $P_i-Q_i\le\Delta-1<z$ o $P_i=-\infty$.

Sólo puede saltar una de las dos al encontrarse, pues de usar ambas la marca ya habrían coincidido en el emisor. El orden antes del salto fija el vecino alcanzado y la dirección, incluso con múltiples empates dentro de cada familia. Los dos sitios vecinos tienen prioridades estrictas opuestas, por lo que el de A es el último izquierdo $k$.

* Si emite B desde $k+1$, la marca queda en $k+1$ y la ruta B llega a $d=k$. En la vieja realización $k+1$ conserva la prioridad derecha al subir una unidad ambas ofertas disponibles. La oferta nueva a $k+2$ desde ese emisor no crea una izquierda. El último izquierdo es $d$.
* Si emite A desde $k$, la marca se traslada a $k-1$, B espera en $d=k+1$ y A trasladada entra en $k$. En la vieja realización $k+1$ tiene prioridad izquierda y es el último de esa clase, aunque ya no haya ninguna derecha. Por eso hace falta conservar el auxiliar.

En la vieja realización, el silencio en $d-1,d,d+1$ mantiene el hueco en $d$. Para avanzar desde allí a la derecha una izquierda tendría que emitir en $d$, y no puede llegar una oferta nueva a $d$ sin emisión vecina. La óptima original de A espera. La oferta B justo después del encuentro en el ambiente trasladado es al menos $Q_{k+1}(u-)+z=P_k(u-)-g_0$. Se puede cobrar $m-1$ por permanencias y luego saltar a $d-1$ en la última emisión auxiliar. El sufijo trasladado de A cobra la misma cantidad que en la vieja. La oferta de B conserva su partida, por lo que ahora se suma $f_{y-1}-f_y$ **sin** el $q$ inicial de A. Éste da el término $-q$ de (I5). Con $m=2+\lceil\sup|q|\rceil$, $g_0<1/4$ y $\lambda\le1/4$, la mejora es al menos $1/2$. Si $q\le0$ se toman dos emisiones.

El instante distinguido no es una parada. En (1.5) se lo mantiene fijo junto con $j,d$, y se retrasa la familia posterior alcanzable. Conmutan las emisiones a distancia dos porque sólo actualizan por máximo un vecino común y ninguna lo lee como emisor. La clausura por sucesores preserva el orden de columnas iguales o vecinas y permite identificar las mismas cadenas después del cambio. Así se preserva el operador desde la cara posterior del punto hasta el final. En cada corte anterior, cada una de las dos familias tiene los mismos candidatos óptimos en posición, según suma de prefijo y continuación. Se recuperan en particular la **primera** fecha y el sitio de encuentro. El conteo en imagen no pierde multiplicidad, sin necesidad de mantener las trayectorias posteriores originales.

El jacobiano inverso a conteos por columna fijos es $(1-\tau/\rho)^{-N_\rho^+}\le\mathrm e$. Clasificar los órdenes y restringir la familia al evento de a lo sumo $l$ marcas requiere una caja de radio $l+2$, suficiente para detectar una primera salida o exceso de conteo. La imagen produce masa $\ge\zeta/(2\mathrm e)$ con el silencio. El auxiliar se usa después y tiene probabilidad $\ge\mathrm e^{-1}\tau^m/m!$ de dar las marcas. En el resto, (I3) hace no negativa la diferencia después de añadir $\lambda$. Sale (I7).

## 3. Deuda de la intervención

Después de retirar el punto las ofertas a izquierda y derecha del corte se leen como [11 §§1–2 y 5](../capitulos/11_contactos.md) en orientación física directa. Los prefijos adjuntos son el futuro físico estricto. La continuación $h$ es el perfil clásico desde $f$ con edad $T-u$. Se verifica
$$
          f_{x-1}-f_x=-q+\psi_0(x)-\psi_0(x-1),
$$
de modo que corresponde el compacto reflejado.


Antes de quitar el punto, $F=P_k+h_d$, $G=Q_{k+1}+h_d$, porque el emisor salta sin premio y el vecino espera sin premio. Sin el punto ambos máximos sólo pueden bajar y el de la familia que esperó conserva **la igualdad**. Así
$$
      \max(F^0-P_k,G^0-Q_{k+1})-h_d=0.
$$
Por contraste, la lectura del emisor sí puede perder al desaparecer la marca. No se requiere igualdad simultánea de las dos ofertas. En la realización con la marca el emisor habría podido permanecer con premio uno, por lo que incluso $h_d\ge h_j+1$. El orden estricto de las prioridades previas prueba $J_k$ en el caso $d=k$, y $J_{k+1}$ para las familias permutadas en el otro. Se usa en ambos el déficit ordinario $D_i$ de (11.1). No se paga el gradiente aleatorio de un sitio elegido.

La longitud de precios en (I4) se paga **antes** de omitir el requisito de marca distinguida. Tras ello ni (I8) ni el descarte dependen del precio. Para edad menor que $\rho$ la última frase de §11.5 sobre edades cortas da coste $C\rho$ a déficit cero y peso uno. Para edad mayor, $N_\rho^+$ se mide en las últimas $\rho\le1$ unidades de la evolución del perfil, disjuntas del futuro físico y del pasado anterior a la última unidad, o disponibles luego de una entrada determinista si falta edad. El exceso tiene probabilidad condicional $\le Ce^{-c l}$ por cono y conteo en radio $\lfloor l/10\rfloor$. Por (11.3) y [12 §§1–6](../capitulos/12_activacion.md) el descarte integrado cuesta $\le C'e^{-c'l}$. La elección de $\rho,l$ es previa al acoplamiento, uniforme en todos los tamaños y separaciones de los grupos. Esto da (I9).

## 4. El piso y las dependencias

Con $q=-r$, $f_y=-ry$, $\alpha_{-j}=-rj$, se recupera exactamente $H(y,-j)+r(-j-y)$ en la inversión y la corrección al pasar de $j$ a $j+1$ es $q$. Al restar $G+z$ el máximo combinado da $(X_j-z)^+$. Por eso la telescopía tiene signo positivo y $j=0$ se incorpora por Jensen. El corte físico de media edad de [05 §3](../capitulos/05_gradientes.md) usa un mismo perfil en ambos destinos y la regla extrema común. Si coincide el antepasado, se antepone una misma óptima a ese sitio y la primera intersección inversa ocurre a más tardar en $T/2$. La unión sobre $j$ aristas y Markov con $M_j\le M_n$ dejan probabilidad al menos $1/2$, o masa de precio $1/16$ en el intervalo propuesto. La compresión sólo necesita mantener (I4) y la primera marca.

Antes de activar se cuenta el descarte en un volumen $O(T^2)$ usando (1.5), con $\rho=1$ y $l=O(\log(2+T))$. Después de activar vale directamente (I9). Por reflexión y estacionariedad espacial se puede tomar $r\ge0$ para la primera norma y por lo tanto $m=2$. De la integral de $G_n-G_0$ se recuperan (I10) y (I11). El paso de (I11) a (13.2) por [03 §3](../capitulos/03_equilibrio.md) es en primera media a distancia fija y no requiere (13.1).

**Precisión en la variante.** Para (9.5) de [09 §2](../capitulos/09_facetas.md), huella `bade3ad96168`, la edad de comparación es del orden de $S^5$, así que con exponente $1/3$ cubre $aS+O(1)$. Si se cita en cambio (485) de [077 v1 §1](../../avances/077_losas.md), el exponente $1/6$ a esa misma edad sólo daría $O(S^{5/6})$. Basta tomar $N=\lceil S^8\rceil$ en lugar de $N=\lceil S^4\rceil$ para la telescopía en [09]. El promedio sigue $o(1)$, el error de acceso paga cualquier polinomio, el logaritmo no cambia de orden y se cubre el intervalo. En [la adenda a 143](../../revisiones/143.md) se tomó ya esa potencia.

El orden de prueba es válido. El piso logarítmico entra antes de (9.5). El [capítulo 10](../capitulos/10_travesias.md), huella `340ef6f6966a`, usa directamente (1.10)–(1.11), la forma y los conos en la rama clásica. Se pueden suprimir sus afirmaciones suplementarias para pares al igual que las de [11]–[12]. La prueba de (I11) y (I9) usa sólo (11.3) clásico ordinario con peso uno. Para la adenda posterior en cambio se conserva (13.1) de [13 §1](../capitulos/13_raiz.md), con los pesos y el **déficit trasladado** que requieren (6.5) y [12] §7. Es una distinción de alcance importante al abreviar la cadena.


## 5. Adenda A–C de la fuente

En (I12) los dos núcleos se calculan ahora con el **mismo** orden temporal. Una verificación alternativa consiste en usar $\mathcal B h(i)=\max(h_i+1,h_{i-1},h_{i+1})$. Por sustitución, $\mathcal B U_j=U_j^\dagger\mathcal B$ como en (219) de [038 v1 §1](../../avances/038_independencia.md). Con semilla en $x$ resulta
$$
 \max_{|a-y|\le1}\{H(x,a)+\mathbf1_{a=y}\}
   =\max_{|b-x|\le1}\{K(b,y)+\mathbf1_{b=x}\}.
$$
Esto implica (I12) aun en vacío. El argumento por palabras de la fuente llega directamente al mismo par de desigualdades. Una parte del error con piso cuesta un incremento unitario de destino en $H^+$, la otra uno de origen en $K^+$, que por (I1) vuelve a ser de destino en otro ambiente ordinario. Se usan (5.1), (5.3), el cono y Cauchy en fallo, sin circularidad en (15.1). En $O(L^2)=O(B^4)$ parejas se paga $O_p(B^{4/p-1})$ por el máximo normalizado, escogiendo aquí un orden auxiliar mayor que cuatro y que el pedido.

La comparación con los precios $q\pm b'h$ en (I14) usa [08 §§1–4](../capitulos/08_origenes.md), (13.1) y [14 §§5–6](../capitulos/14_cruce.md). Para $z<y$ el ganador de la recta de precio mayor hacia $y$ parte a izquierda de $x$ y cruza la ruta $x\to z$. Restar la corrección del precio mayor añade $b'h(y-z)$, con el signo indicado. Para $z>y$ se usa el precio menor.

Para el sitio $J$ de la adenda B el error afín es $-q(I-x)=-q(J-x)+q(J-I)$. Se paga $|q|$ por la segunda parte. La primera coincide con la de (I14) en la traspuesta a precio $-q$. Sólo se evalúa (I13) en $(x,y)$ determinista. La comparación en $J$ se extrae de un suceso simultáneo para todas las llegadas accesibles de la semilla $y$ en la traspuesta. La oscilación en radio $2b'L$ cuesta en cada orden fijo $C_p\sqrt{b'} B$ por (13.1). El umbral $(b')^{3/2} B$ deja un fallo de orden arbitrario. El coste crudo al final del rango de $b'$ se absorbe porque $B\ge d T^{1/4}$ y las normas del cono son de todo orden. Las uniones diádicas y por $O(l)$ filas de la fuente dan la segunda línea de (15.1). Para (15.5) hay que mantener el núcleo sin piso al aplicar (I12), como allí.

En [16 §§1–3](../capitulos/16_ceros.md) la identidad en ley de la traspuesta invierte el centro antes de reflejarlo. Tras reflexión y traslación se obtiene $(m_T-j,m_T-i)$ y queda el mismo desplazamiento físico $j-i$. En §16.3 las ofertas de la primera familia pertenecen a $ql+\mathbb Z$ y las de la segunda a $\mathbb Z$. Se conserva (I9) con $\lambda=0$ al pasar de $l$ a $l+1$. En cada elección determinista la primera familia todavía precede a la segunda. La unión de (15.5) fuera de compactos y la cota de primera norma quedan válidas por el mismo argumento en el núcleo adjunto. Sin destino común los certificados en $K$ son disjuntos ya en virtud del sitio común previo que exigiría una marca compartida.

Por tanto aplica [02 §5](../capitulos/02_diferenciabilidad.md) agotando cajas. Se conserva (16.3) y no se requiere un producto para marcas de la regla de pares.

**Comprobación finita auxiliar.** Enumeré todas las palabras de largo hasta seis en columnas $[-2,2]$ en cinco configuraciones de partidas y precios, 97.655 casos, con penalización $|y-1|/8$. En los 14.676 con destino común fijé $g_0=3/16$ y comprobé el emisor, último izquierdo, unicidad de $d$, deuda cero al retirar el punto y mejora de B al interponer las emisiones auxiliares inmediatamente después. En 7.360 saltaba B y en 7.316 saltaba A, incluidos 2.258 donde no quedaba ninguna derecha. No observé fallos. La enumeración es una prueba de consistencia de signos, separada del argumento para toda ley y horizonte.

---

## Adenda propia. Dos pisos adicionales

**Todas las distancias.** En la última unidad a edad $T\ge1$ pidamos silencio en $-1,1$. Fijados los relojes anteriores y los de las demás columnas, si la columna cero suena exactamente dos veces su altura final supera en uno la que tendría con una sola marca. Ambas posibilidades tienen probabilidades $\mathrm e^{-1}/2,\mathrm e^{-1}$. Las posiciones de los otros sitios no dependen del conteo en cero porque los dos vecinos están en silencio. Así para $n\ge1$
$$
        M_n\ge \tfrac12\mathrm e^{-3}
$$
por la triangular aplicada a los dos valores que difieren en uno. Este piso absorbe el sumando lineal en $2(4M_n+1)M_n$. Con la monotonía de $M_n$ y §6 de la fuente, para el compacto y $T$ grande,
$$
    M_n\ge c\max\{1,\tau\min(\sqrt n,T^{1/6})\},\qquad n\ge1,
$$
con $\tau=1/\log(2+T)$ antes de activar y $\tau=1$ después, ajustando $c$. Se aplica el cálculo original desde $n=2$ y para $n$ grande se detiene en $\lfloor c_0 T^{1/3}\rfloor$.

**Diferencias de varianzas.** Sin cambiar de ley, para cada $j\ge1$
$$
   \int_{\mathbb R}\big(G_{j+1}(z)-G_j(z)\big)\,dz
         =\tfrac12\big(\operatorname{Var} X_{j+1}
                            -\operatorname{Var} X_j\big).
$$
En efecto para $z\ge0$ se integra la parte positiva, y para $z<0$ la identidad $(x-z)^+=x-z+(z-x)^+$ permite integrar la negativa después de restar la media común y el término lineal. Hay integrabilidad por el cono. El integrando es no negativo en toda la recta por (I3). Para cada $1\le j<c_0 T^{1/3}$ basta conservar el intervalo de (I7) con $n=j+1$ para obtener un piso $c\tau^2$ para la **diferencia** de varianzas. El paso a equilibrio con $\tau=1$ usa (3.3) y la integrabilidad uniforme de los cuadrados para $j$ fijo por (5.1). Si $\eta_i$ son los gradientes estacionarios de la minimizante a precio $r$, por traslación queda
$$
   \operatorname{Var}(\eta_0)+2\sum_{k=1}^j
                   \operatorname{Cov}(\eta_0,\eta_k)\ge c,\qquad j\ge1.
$$
Esto no afirma el signo individual de cada covarianza. El caso de distancia uno se cubre además por el primer argumento. No se requiere el límite browniano.

