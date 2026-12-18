# Contacto exponencial uniforme a todas las edades

**14 de diciembre de 2026. Objetivo B.** Cerramos el supremo de [272] para aristas de dos destinos arbitrarios. Los déficits altos permiten usar bandas a horizontes muy grandes. Cambiamos la tolerancia para dominar el gradiente de signo negativo, cuya magnitud típica ya no está acotada en las unidades de las marcas.

## 1. Afirmaciones

Fijamos los dos destinos y los eventos de [273, §1], con $M=c^{-1/2}$ suficientemente grande, $\rho=r(c)$, $j_1=i+1$, $J_i$, precios $P_k,Q_k$ y $b_{i,k}$ de esa nota. Usamos la ley ordinaria, la medida $\mu_z$ y el peso $w$ de [272, (1)], en $-N<u<0$, para la elección $e_i=(P_{j_1}-P_i)^+$. Para $N>0$ arbitrario,
$$
                  \boxed{\displaystyle A=\sup_{z\ge0}
                                    \frac{\mu_z(1)}{w(z)}\le C .}  \tag{1}
$$
Los umbrales $z$ son enteros. La constante es independiente de $M,N$, de las posiciones de los destinos y de la separación de sus épocas.

Para las dos inserciones de [254, §1] a tiempo $u$, la coordenada del primer destino se llama $F$ y la del segundo $G$ como sus alturas. Usamos $X=h^{j_1i}-h^{j_1}$, $d=h^{ij_1}-h^{j_1i}$, los incrementos $f_i=1+\eta_i^+$ y el cono reciente $k_i$ de [254] con las dos puntas. Hay $d_0>0$ fijo tal que, en la misma uniformidad y con la menor época terminal trasladada a cero,
$$
 \boxed{\displaystyle
  \int_{-\infty}^0\mathbb E\sum_i{\bf1}_{\{X_F>0,\ d_G>d_F\}}
                  \exp\{d_0(f_i+f_{j_1}+k_i)\}\,du\le C .}         \tag{2}
$$
En los capítulos 09 y 15 de la auditoría interior se usa un cono de una punta, contenido en éste. No se impone un tope de edades dependiente de la separación.

Seguimos la prueba de (Aristas) de `../avances/auditoria_kpz/prueba/15_aristas.md`, 83f93389ec01586b, leída el 14 de diciembre, con la revisión `lecturas/arista_nueva.md`, 860f8c6e090241d2, de la versión 6c15b6af4a1193a4. Conservamos la inclusión precisada tras la revisión en el paso de asociación. Las pruebas relativas se obtienen de nuevo con [272]–[274]. No se usa la constante de (Aristas) en ningún compacto de precios.

## 2. Déficit alto y tolerancias

Por [273] basta probar el control de $z>M^{1/20}$. Para estos $z$ escribimos
$$
 \begin{aligned}
 h&=(2+z)^{100},\qquad g_0(x)=\lceil\exp[(\log(2+x))^4]\rceil,\\
 P&=g_0(h),\qquad W=10P,\qquad Z=W^4,\\
 L&=g_0(Z),\qquad a=L g_0(L),\qquad S=2a .
 \end{aligned}                                                       \tag{3}
$$
En estas fórmulas $h$ sin índice es un número y $P$ sin índice una duración. Se tiene $M\le h^{1/5}$. Para las escalas $s=P,L,a,S$ se cumple [274, (1)] porque $\sqrt{\log P}\ge\log^2 h$. En la notación de [274], $L_P,L_L,L_a$ dominan respectivamente cualquier potencia fija de $h,Z,L$. Además $\log S\le C\log^{64} h$.

Escribimos $\mu(X)=\int_{-N}^0\mathbb E\sum_i{\bf1}_{J_i}X_i\,du$. Un error en masa significa una cantidad de módulo $\le C_B A\exp(-(\log h)^B)$ para todo $B>0$ fijo a $M$ suficientemente grande según $B$. Se pueden pagar potencias fijas de $S$ y de $w(Z)$ aumentando $B$. Sobre $e_i\le Z,d_i\le Z$ tienen ese costo los siguientes fallos, simultáneamente en cualquier lista prefijada de longitud polinómica en $S$.

* Los de [274, (2)] para las escalas indicadas y antigüedades deterministas $\le S$, por [274, (4)]. Podemos relajar la tolerancia en altura de una escala $s$ a $\sqrt s/L_s^2$.
* Los de pruebas de los relojes de las últimas $S$ unidades con probabilidad pequeña a escala $h$, incluso con auxiliares independientes, por [272, (2)].
* Los excesos $|\eta_k|>h$ en filas prefijadas con antigüedades deterministas $\le S$, por [272, (4)] con $s=h^2,n=1$. En efecto $s\ge M^8$, $|\rho|\le2M$ y
$$
                        M^2(\log s)^{C_2}=o(h)
$$
para cualquier $C_2$ fijo. Al elegir el exponente de error se absorben $w(Z)$ y el costo de la antigüedad, ambos exponenciales en potencias del logaritmo de $h$. Este es el uso de la tolerancia ampliada.

Todas las listas de filas se fijan antes de considerar los relojes de la losa, pudiendo trasladarse con $i$. Cuando se seleccionen con esos relojes se usará una lista previa que las cubra. En los pagos con $e_i$ siempre se mantiene el futuro posterior a $u$.

## 3. Acercar los ganadores a la fila probada

Sea $Y=h_i(u)$. En $J_i$ definimos $E$ por $e_i\le z$ y
$$
 \begin{aligned}
 h_k(u)+b_{i,k}&\le Y-3h &&(|k-i|>W),\\
 h_k(u)&\le Y+Z,\quad b_{i,k}\le Z,\quad
 h_k(u)+b_{i,k}\le Y+Z &&(|k-i|\le W).
 \end{aligned}                                                       \tag{4}
$$
En particular $\mu(E)\le\mu_Z(1)\le A w(Z)$, donde en las integrales usamos los eventos también como indicadores. Se tiene
$$
                        \mu_z(1)\le C\mu(E)+\text{error}.          \tag{5}
$$
En efecto, añadimos en la banda de [274] hacia $(i,u)$, durante $P$, un Poisson independiente de tasa $\lambda=12h/P$. Con el déficit original $\le z$ y $e_i\le z$, salvo error, un óptimo está en la banda. Elegido antes de añadir, admite cobros extras de media $12h$, con probabilidad $\ge3/4$ de ganar al menos $6h$. La densidad de la ley aumentada respecto de la ordinaria en la banda es $e^{-\lambda V}(1+\lambda)^m$ en el conteo final $m$, con volumen $V$ tal que $\lambda^2 V\le C h^2/L_P^8$. Su logaritmo bajo la ley aumentada tiene media $O(\lambda^2 V)$. Superar $\log 2$ exige desvío al menos $d/\lambda$ y tiene probabilidad $\le C\exp(-d'\min((\lambda^2 V)^{-1},\lambda^{-1}))$, pequeña a escala $h$. El fallo se cobra antes del cambio con los auxiliares.

La banda cabe en el radio $2P$. Salvo fallo exponencial en $P$ de los relojes con auxiliares, ninguna altura exterior al radio $W$ mejora. Hacia la izquierda no se puede y a la derecha haría falta un avance desde $i+2P$ de al menos $8P$ en duración $P$, dominado por el cono a tasa dos. En la misma dominación cada camino de llegada en el radio $W$ cobra a lo sumo $40P$ marcas salvo el mismo tipo de fallo, por la cuenta de palabras. Imponiendo también los gradientes de módulo $\le h\le P$ en radio $60P$ a principio y fin de esa losa antes de añadir, el aumento de cada altura interior es $\le CP^2$ comparando con la vertical y los valores iniciales. Las diferencias anteriores con $Y$ eran $\le CP^2$. De $d_i\le z$ se sigue $b_{i,k}\le z+CP^2$ en ese radio. Las condiciones interiores de (4) quedan satisfechas y la ganancia de $6h$ basta en las exteriores. Así la masa con $E$ en el nuevo ambiente y densidad $\le2$ es $\ge (3/4)\mu_z(1)$ salvo error. Es a lo sumo $2\mu(E)$ al retirar las restricciones adicionales, por el cambio de ley a $i,u$ fijos y la invariancia del futuro. Esto prueba (5).

## 4. Elegir una lista y excluir competencia alejada

Fijamos entrada a $u-S$ y futuro posterior a $u$. Para llevar la altura hasta $(i,u)$, fijamos un orden medible de certificados, que especifican los tiempos, cobros, filas y pasos. Permitimos omitir permanencias, lo que no puede mejorar un óptimo. Elegimos el de mejor valor, y en empate el primero por una prioridad que no varíe al añadir marcas, por ejemplo longitud, palabra de decisiones y orden lexicográfico de tiempos. Hay una cantidad finita por el cono, incluyendo la lista vacía. Escribimos $\chi_0$ para la lista elegida.

Por Mecke múltiple se puede insertar primero una lista fija $\pi$ y medir en los relojes restantes, llamados fondo, el evento $E_\pi$ de que se cumpla $E$ y se elija $\pi$. Al integrar en las listas y las demás variables se recupera exactamente $\mu(E)$ por la elección única, contando listas en orden temporal con sus decisiones de camino. Con la lista fija $E_\pi$ es decreciente en el fondo. Se excluyen todos los certificados preferibles y en (4) $Y$ pasa a ser el valor fijo $Y_\pi$ de esa lista, quedando sólo cotas superiores para otras alturas. Esta propiedad se usa antes de imponer restricciones adicionales.

Dividimos $[u-S,u]$ en $S/L$ tramos de duración $L$ y en cada uno usamos cajas de anchura $\lceil R_L\rceil$ en la coordenada lateral $x-i+c(u-t)$ para la fila $x$ a tiempo $t$. Las paredes se toman en múltiplos de la anchura. Conservamos las cajas que tocan $[-4R_S,4R_S]$, cuya unión $\mathcal B$ tiene volumen $\le CS R_S$. De ellas retiramos las que tocan en sus cierres a $\pi$, incluyendo las dos filas en un avance y los dos lados de los cortes de tiempo. Sean $\mathcal U_\pi$ la unión retirada y $\mathcal R_\pi$ el resto. Se toman bordes semiabiertos para los conteos. No hay puntos de la lista en $\mathcal R_\pi$.

Decimos que $\pi$ es regular si se retiran $\le C_0$ cajas por tramo, con $C_0$ grande fijo. La masa de $E$ con $\chi_0$ irregular es un error. En efecto pedimos (2) de [274] para la duración $S$ hacia $i$ y para la duración $L$ en cada tramo y cada fila a distancia $\le 3S$ de $i$ al término del tramo. Todo prefijo del óptimo realiza allí la altura ordinaria, luego su rango lateral en un tramo es $\le2R_L+2$. Para una lista regular cada sección temporal de $\mathcal U_\pi$ tiene a lo sumo $C R_L$ filas.

Sea $Q_\pi$ la existencia de un camino de esa entrada a una fila de radio $W$ en $u$, con valor $\ge Y_\pi-2Z$ y con tiempo $\ge S/4$ en $\mathcal R_\pi$. Se permiten marcas de la lista. Se cumple
$$
                 \mu(E)\le4\mu(E,Q_{\chi_0}^c)+\text{error}.        \tag{6}
$$
Para cada lista fija aumentamos la tasa del fondo en $\mathcal R_\pi$ en $\lambda=40Z/S$. De valer $E_\pi,Q_\pi$ antes del cambio, se pueden agregar al certificado del competidor cobros de media $\ge10Z$. Una ganancia mayor que $3Z$ violaría la cota $h_k\le Y_\pi+Z$. Como $E_\pi$ es decreciente, en la ley aumentada
$$
           \Pr_+(E_\pi)\le\Pr(E_\pi,Q_\pi^c)+C e^{-dZ}\Pr(E_\pi).
$$
El último término integrado es un error ya que $\mu(E)\le A w(Z)$.

Para el miembro izquierdo integramos la densidad de la ley aumentada bajo la original. En $\mathcal R_\pi$ el conteo del fondo es el total con la lista. Para $\mathcal B$ y para cada caja se impone que el conteo original difiera del volumen $V$ en a lo sumo $(1+\sqrt V)(\log S)^{B_2}$. Son pruebas de relojes en cajas deterministas, con fallo de probabilidad $\le C e^{-d(\log S)^{B_2}}$ cada una por Chernoff. Hay una cantidad polinómica en $S$ y para cada exponente de error requerido elegimos $B_2$ suficientemente grande. Tras reintegrar, el costo de fallar bajo $E$ se paga por [272, (2)]. Para una lista regular se restan a lo sumo $C S/L$ cajas de volumen $\le C L R_L$ cada una. Así el logaritmo de la densidad en módulo vale a lo sumo
$$
 \begin{aligned}
 & C\lambda^2 S R_S+
     C\lambda(\log S)^{B_2}\left(\sqrt{S R_S}+(S/L)\sqrt{L R_L}\right)\\
 &\hspace{10mm}\le C Z^2 L_S^{-8}
            +C Z(\log S)^{B_2}(L_S^{-4}+L_L^{-4})=o(1).
 \end{aligned}
$$
Aquí $\log S=O(\log^4 L)$ y $L_L$ domina todo producto de potencias fijas de $\log S,Z$. La estimación simultánea se puede aplicar a las cajas elegidas por la lista sin imponer los conteos en la ley aumentada. Al reintegrar, el miembro izquierdo vale al menos $\mu(E)/2$ salvo error. Esto demuestra (6) con margen.

## 5. Competencia cercana sin cobrar la lista

Sea $Q'_\pi$ la existencia, en una de las dos mitades de duración $a$, de un camino que no cobra marcas de la lista, termina la mitad a distancia $\le3S$ de $i$, ocupa $\mathcal U_\pi$ por tiempo $\ge a/2$ y cumple
$$
                       H+\rho\Delta i-v(\rho)a\ge-\sqrt a/L_a^2.
$$
Éste implica la existencia en el fondo solo de un camino con las tres últimas propiedades, pues retirando la lista el camino sobrevive. Sólo se usa esta inclusión. En particular no se necesita que un camino del fondo siga evitando las marcas al reinsertar la lista. El evento del fondo solo es creciente. Para $\pi$ regular su probabilidad es pequeña a escala $a$ por [274, (3)], pues $CR_L\le L_a$ para $h$ grande y hay $O(S)$ destinos, con $S=2a$. Las secciones de la región son deterministas al fijar $\pi$.

Por asociación de los relojes de fondo, la probabilidad conjunta con $E_\pi$ se acota por el producto para cada lista regular. Se puede justificar la asociación proyectando a conteos en particiones finitas crecientes, con puntos uniformes acoplables por inclusión dentro de cada celda, y pasando al límite por convergencia de martingalas. La entrada, la lista y el futuro se fijaron antes de usarla. Tras la integración en Mecke se paga $\mu(E)\le A w(Z)$ por el factor decreciente y el costo de la irregularidad ya acotado. Por consiguiente
$$
                      \mu(E,Q'_{\chi_0})\le\text{error}.             \tag{7}
$$

## 6. Crecimiento forzado de un máximo lateral

Sobre $E$, salvo errores, se tiene $|h_{j_1}(u)-Y|\le h$. Pedimos [274, (2)] a duración $S$ para todo óptimo a una fila de radio $W$ de $i$, y para las dos mitades de duración $a$ hacia todas las filas posibles en radio $3S$ de $i$ al término de cada una. Los óptimos de duración $S$ considerados están en $\mathcal B$ porque $W=o(R_S)$, pasan por el radio $3S$ en la mitad y satisfacen la cota inferior del premio centrado de §5 en cada mitad por optimalidad desde el perfil de su corte.

Como en [273, §2] tomamos la primera clase $Q_k\le P_k+l$ y la segunda $Q_k>P_k+l$. En $u$ elegimos el entero $l$ más próximo a $Q_{j_1}-P_i$ entre los que ponen a $i$ en la primera y a $j_1$ en la segunda. Por $J_i$ existe, y la distancia es $\le Z+1$ por $b_{i,i},b_{i,j_1}\le Z$. Sean $M_l^F,M_l^G$ los máximos respectivos de $h_k+P_k,h_k+Q_k$ en esas dos clases al mover el corte. En $u$ se tiene $F-Y-P_i\in[0,Z]$, $G-Y-Q_{j_1}\in[-h,Z]$ y por tanto
$$
       |l-(G-F)|\le5Z,\qquad M_l^F(u)\ge F-Z,\qquad
                                        M_l^G(u)\ge G-2Z .          \tag{8}
$$
Los ganadores en ambas clases están a distancia $\le W$ de $i$, pues en el exterior el puntaje tras descontar el respectivo precio base es $\le Y-3h$, y las filas $i,j_1$ compiten con puntaje descontado $\ge Y-h$. Las alturas ordinarias de los ganadores son $\ge Y-2Z$ por los techos interiores de $b_{i,k}$.

En $E$ bajo los controles anteriores de banda y gradientes, con los dos eventos $Q_{\chi_0},Q'_{\chi_0}$ ausentes, alguno de los máximos debe crecer en $[u-S,u]$. Si ambos permanecieran constantes, desde un ganador de cada clase en $u-S$ se podrían seguir continuaciones óptimas a sus respectivos destinos. Estos caminos $\pi_F,\pi_G$ conservan su clasificación y realizan en cada corte las alturas ordinarias y los máximos de su lado, pues de lo contrario mejoraría el máximo posterior correspondiente. En particular llevan las alturas indicadas en $u$.

Si se puede ir de $\pi_F$ a $\pi_G$ en ese orden por un tramo de $\chi_0$ entre dos encuentros, el origen $k$ de $\pi_F$ puede obtener hacia $G$ el valor $M_l^G$ por empalme en las alturas ordinarias. Por su clasificación inicial,
$$
                M_l^G\le h_k(u-S)+Q_k(u-S)\le M_l^F+l .
$$
En el orden inverso se obtendría $M_l^G>M_l^F+l$ por la clasificación estricta del origen de $\pi_G$. Los encuentros se toman en los cortes inmediatamente previos o posteriores a cada marca, con ese orden. Si ambos caminos encontrasen a $\chi_0$ en cada mitad se realizarían los dos órdenes, lo cual es imposible. En alguna mitad uno de los dos caminos evita a $\chi_0$ y no cobra ninguna de sus marcas.

Ese camino tiene valor al menos $Y-2Z$ en $u$ y permanece en $\mathcal B$. Por ausencia de $Q_{\chi_0}$ pasa menos de $S/4$ en $\mathcal R_{\chi_0}$. Entonces en la mitad disjunta está en $\mathcal U_{\chi_0}$ por al menos $S/4=a/2$, lo que implica $Q'_{\chi_0}$. Esto concluye la contradicción.

## 7. Cierre y peso de contacto

Anclamos antes de $-N-S$. En una realización hay a lo sumo $10Z+1$ niveles en (8), pues $G-F$ es fijo. Por [273, §2] para cada nivel sólo hay una arista posible en cada corte. Para uno de los dos máximos hubo un aumento en las últimas $S$ unidades y el último de ellos llegó a la ventana de tamaño $2Z$ bajo la cota terminal. Hay a lo sumo $2Z+1$ aumentos de ese tipo por máximo y nivel, por monotonía e integralidad, incluido el primero si viene de $-\infty$. Los conos son finitos en el horizonte fijado. Cada aumento cubre una longitud de cortes de a lo sumo $S$. Por (5)–(8) esto implica
$$
                      \mu_z(1)\le C S Z^2+C'A/h,\qquad z>M^{1/20}.
$$
Las constantes son independientes de $z,M,N$ para $M$ grande. Como $\log(SZ^2)\le C(1+\log(2+z))^{64}$ por (3), se tiene $\sup_{z>M^{1/20}} S Z^2/w(z)\le C''$. Aumentando el umbral de $M$ queda $\mu_z(1)/w(z)\le C'''+A/2$ en este rango. Para los demás $z$ se aplica [273, (1)] con $\eta=1/2$ en el **mismo** peso y supremo. Como $A$ es finito a $N$ fijo, la absorción prueba (1).

Por último, para $X_F>0,\ d_G>d_F$, la comparación de [254, (4)] da con $b'=h_i(u)+f_i$
$$
       b'+P_i>F,\qquad d_F=(1+P_{j_1}-P_i)^+,\qquad
       1+b'+Q_{j_1}>G,\qquad
       d_G\le(1+Q_{j_1}-Q_i)^+,\qquad d_G\le f_i .
$$
Son desigualdades por separado en cada destino, válidas también si sus épocas son distintas. Se deduce $J_i$, $e_i\le f_i$ y $d_i\le f_i$ por la integralidad. En la clase $f_i+f_{j_1}+k_i=l$ basta el umbral $z=l$. Para $l$ grande alguna de $\eta_i^+,\eta_{j_1}^+,k_i$ supera $l/4$. Usamos [272, (3)] en antigüedad cero y [272, (2)] a duración uno con la cola exponencial de $k_i$ de [255, §3]. Por (1) la masa de la clase cuesta $\le C w(l)e^{-d l}$. Los $l$ acotados se pagan directamente con (1). Puesto que $\log w(l)=o(l)$ se suma con peso $e^{d_0 l}$ para $0<d_0<d$ y se envía $N\to\infty$ por convergencia monótona. Esto demuestra (2). $\square$
