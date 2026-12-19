# Tasa de distribución para dos perfiles variables

**13 de diciembre de 2026.** Aplicamos la traslación de la hoja y la separación de salidas a la serie de sustituciones de [75]. Se conserva la potencia de la estimación con salida fija incluso para dos perfiles semicontinuos superiores arbitrarios.

## 1. Resultado

En todo el dominio de [66, §2], para $0<\gamma<1/2$ y $\nu\ge1$ fijos se tiene
$$
      \sup_z|\Pr(M_Q\le z)-\Pr(M_P\le z)|
                                 \le C_{\nu,\gamma,R,B}\ell^{-\gamma}.
                                                                    \tag{1}
$$
Las dos puntas pueden variar. La cota es uniforme en los dos perfiles de prueba de [66, §2]. Para el núcleo de OSBD se conservan las selecciones, convenciones, duraciones y centros de ese capítulo, incluidas las perturbaciones y el uso de la altura cruda. Como en [75, §1] se incluyen las visitas y el libre de Poisson con sus propias tangentes, sin perturbaciones. Para la estimación de leyes los dos perfiles de prueba se fijan de antemano o condicionando en datos que conservan la ley de cada ambiente. Los perfiles de reinicio de OSBD entre semilla y plano admiten selección medible con los relojes.

Por ejemplo, para toda lista finita de salidas $y_i$ y umbrales $z_i$ y una entrada común $f_1$, la diferencia de probabilidades de
$$
               \sup_x(f_1(x)+Q(x,y_i))\le z_i
                                       \quad\text{para todo }i
$$
y de las mismas condiciones para $P$ es $O_{\nu,\gamma,R,B}(\ell^{-\gamma})$, sin costo por la longitud de la lista, por [66, §2]. El resultado también cubre infinitas salidas con un perfil de umbrales cuyo negativo es semicontinuo superior con máximo real. No se comparan en (1) rectángulos de distribución para datos iniciales distintos en cada salida.

## 2. Serie de sustituciones y selección de celdas

Tomemos $J$ de [75, §2] con $\gamma_J>\gamma$ y elijamos $\eta$ como en [77, (1)], exigiendo además
$$
        10^4(p_0+\nu+1)\eta<\gamma_J-\gamma .                   \tag{2}
$$
Escribimos $m$ para la altura de observación y trabajamos con $I_m$, los perfiles $f(x)=s_m f_1(x/w_m), g_0(y)=s_m f_2(y/w_m)$ y los núcleos en desplazamientos físicos de [77, §1]. Comenzamos con las visitas o el libre de Poisson como ley real. Para $m\le m_b$ se aplican [75, (5)] al cuadrado fijo y [63, (1)], o la proyección de [66, §3] para el dominio de un solo par a alturas chicas, como en [75, §3]. La restricción de una punta fija no se usa en ese paso.
Para $m>m_b$ consideramos $M(l)$ como en [75, §3] admitiendo la segunda punta variable. Explícitamente,
$$
   M(l)=\frac1{s_m}\max_{x,y\in I_m,\,u}
     \{f(x)+ C_{0,m-l}(x,u)+ P^{\rm c}_{m-l,l}(u,y)+g_0(y)\}.
$$
El primer núcleo es real crudo centrado, el segundo browniano centrado en las mismas coordenadas físicas. Se exigen tiempos no decrecientes y una pieza de altura cero identifica sus dos extremos, con valor cero. Se usan realizaciones independientes de las filas de ambos tipos. Se permiten las inviabilidades. El máximo se realiza en los dominios compactos de puntas y cortes dentro de una ventana de tamaño polinómico. Para ver la medibilidad se separa por los números de marcas y su orden temporal conjunto fuera del nulo de coincidencias. En cada caso hay una lista finita de cadenas posibles con condiciones cerradas de pertenencia a los intervalos. El último paso browniano es continuo en las puntas y conductores por parametrización en un simplex fijo. Por extracción de maximizadores se tiene semicontinuidad superior dentro de cada caso, incluyendo el valor $-\infty$.

Partimos de $l=m$, pasamos de $l>m_b$ a $d=\lfloor l/2\rfloor$ y al llegar a $l\le m_b$ pasamos a cero. Escribamos $n=m-l$. En cada sustitución con $l>m_b$ se toma $q=l-d$ y se escribe todo en tres bandas de alturas $n,q,d$. Se conserva el prefijo real de altura $n$, se cambia la banda de altura $q$ de browniana a real y se deja la última browniana. Si $n>0$ tenemos $n\ge l$, en particular $n\ge m/2$. En el paso final a cero se cambia toda la banda de altura $l$. Siempre $l\ge m_b/3$ y en las comparaciones de tres bandas $d,q\ge m_b/3$.

Fijemos primero una comparación con $n>0$. Revelamos el prefijo de $n$ filas y formamos las celdas activas de [77, (3)]. Salvo fallo de potencia arbitraria, **en los dos términos de la comparación** el máximo se obtiene con salida $y$ en la unión de las celdas activas. Para $M(l)$, por [77, (6)] y la viabilidad simultánea, antes de la división por $s_m$ el valor optimizado con $y$ fijo y sin sumar $g_0$ difiere de $F_n(y)$ en $\le C\ell^{4\eta}s_l$. Para $M(d)$ se aplica primero esa misma cota con prefijo $n+q$ y altura $d$, y luego con prefijo $n$ y altura $q$ en la ley real pura. Para $M(0)$ en el paso final se usa directamente la ley real pura. Así cada valor finito con $y$ fijo, después de sumar $g_0$, difiere de $A_l(y)$ en $\le C'\ell^{4\eta}s_l$. Esto da la afirmación porque $2C'\ell^{4\eta}<T$. Las estimaciones son simultáneas para las puntas de entrada y salida en el compacto y cubren los prefijos elegidos en la construcción.

Para $n=0$ omitimos esta selección y usamos todo $I_m$ como único grupo de salidas. No hay datos de prefijo.
## 3. Grupos y copias

Formamos los grupos $G$ de [78, §1]. Podemos retirar el evento en que alguno de sus intervalos $J_G$ supera $\ell^{128\eta}w_l$ por [78, (1)]. Este evento depende sólo del prefijo. Para el grupo único en $n=0$ el control es determinista para $\ell$ grande. En cada grupo se permite la salida $y$ en todo $J_G$ y se restringen los desplazamientos de los cortes interiores tras $n$ y $n+q$ filas al intervalo
$$
                       I_G=J_G+[-\ell^{9\eta}w_l,\ell^{9\eta}w_l] .
$$
En el cambio final sólo existe el corte tras $n$ filas. Si $n=0$, la primera entrada está en $I_m$.

Salvo fallo de potencia arbitraria, maximizar sobre los grupos con estos dominios da el máximo original. Por §2 basta retener una trayectoria óptima con salida en algún $J_G$. En el caso de tres bandas, para cada $x,y$ originales se puede trasladar el origen por $y$ y aplicar [74, (8)] simultánea, pues $|x-y|\le 2R w_m$. Los dos cortes están a desplazamientos de $y$ de módulo $\le\ell^{8\eta}w_q$. Para el cambio final se usa [74, (7)] con $d=l$ en ambos productos. El conjunto ampliado de salidas $J_G$ sigue dentro del dominio original. La restricción no agrega trayectorias y retiene las requeridas. Se usa ahora el piso cero en las piezas reales. En efecto en el prefijo si está presente se tiene $n\ge m/2$ y $I_G\subset I_m+[-\ell^{9\eta}w_l,\ell^{9\eta}w_l]$, luego las duraciones son comparables con $n\lambda$. En las restantes bandas de altura $j=q,d$ o $l$ según el paso, se tiene $j\ge l/3$ y
$$
                      |I_G|/w_j\le \ell^{130\eta}=:U .
$$
Por tanto las duraciones también son comparables con las propias, y sirve [74, (2)] para pagar la inviabilidad en todas las piezas simultáneamente.

En las bandas posteriores al prefijo aplicamos [78, §2] sobre los intervalos $I_G$ para reemplazar los núcleos por copias independientes de grupo a grupo. Las ampliaciones de [78, (2)] son disjuntas pues $\operatorname{dist}(J_G,J_{G'})\ge \ell^{12\eta}w_l$ y $w_j\le w_l$. Tras fijar el prefijo las listas son deterministas e independientes de estas bandas. Hay a lo sumo un número polinómico de grupos, así que el costo es de potencia arbitraria. Cada una de las leyes de la comparación se aproxima por separado. En los cálculos siguientes usamos las nuevas leyes sin condicionar en los sucesos de que las restricciones o las copias hayan dado el resultado correcto.

## 4. Comparación condicional

Fijemos el prefijo en que se cumple la cota de diámetros y un grupo $G$. En las tres bandas pasamos a las unidades $s_q,w_q$ con origen espacial en el centro de $I_G$. La entrada para la pieza que se sustituye es la dada por $F_n$ en $I_G$ en las nuevas unidades, o por $f$ extendido por $-\infty$ desde $I_m$ cuando $n=0$. Para $n>0$ se toma $F_n(u)=\max_{x\in I_m}\{ f(x)+\widetilde C_{0,n}(x,u)\}$ en todo $I_G$, incluso para $u$ fuera de $I_m$. La última pieza produce en $I_G$ el perfil obtenido de maximizar en $J_G$ sumando $g_0$, también pasado a las unidades nuevas. Es continuo y finito pues cada grupo contiene al menos una salida con $g_0$ finito. En unidades $s_d,w_d$ el núcleo que lo produce tiene ley $P_d$, en un cuadrado de lado $\le U$. Puesto que $32(U+1)\le d^{1/3}$, su ley al sumar una constante $t$ varía en $\le C U^4 |t|$ por [76, (1)]. Por imagen y cambio de unidades, la ley del perfil final en unidades $s_q$ varía al trasladarlo por $t$ en
$$
                          \le C U^4 (s_q/s_d)|t|\le C' U^4 |t| .
$$
El perfil es independiente de la pieza que se cambia. La ley de ésta cambia en distancia de [29, (1)] en a lo sumo $C\ell^{-\gamma_J} U^{p_0}$ por [77, (2)], usando su primera desigualdad. Por [73, (3)] la diferencia condicional de funciones de distribución del máximo de este grupo es a lo sumo
$$
                            C\ell^{-\gamma_J} U^{p_0+4}.        \tag{3}
$$
El cambio de unidades del umbral es común a ambos términos y no influye en la cota uniforme.

En la última comparación se acoplan los dos núcleos de la banda de altura $l$ en unidades $s_l,w_l$ por [75, (5)] independientemente del prefijo. En el cuadrado del grupo el costo uniforme es $\le C_A\ell^{-\gamma_J} U$ salvo fallo de potencia arbitraria. Por [63, (1)] el máximo de la referencia contra los perfiles en el grupo tiene densidad $\le C U^2$, ya que $U l^{-1/3}=o(1)$. El costo de distribución se acota de nuevo por (3) con una constante mayor y un fallo $O_A(\ell^{-A})$.
## 5. Suma

En las copias, tras fijar el prefijo, la función de distribución del máximo global restringido es el producto de las funciones de distribución de los grupos. La diferencia entre dos productos de números en $[0,1]$ es en módulo a lo sumo la suma de los módulos de las diferencias. Para cada comparación se puede por tanto pagar (3) por el número de grupos del mismo prefijo. Al retirar el condicionamiento usamos [77, (4)] y reincorporamos las excepciones de §§2–4. El costo total para visitas o libre de Poisson es
$$
 C\log(2+\ell)\,\ell^{-\gamma_J+130(p_0+4)\eta+600\nu\eta}
                         + O_A(\ell^{-A})=O(\ell^{-\gamma})
$$
por (2). Se mantuvo la independencia condicional dentro de cada comparación. No se requiere realizar todas las sustituciones en un mismo acoplamiento.

Esto demuestra (1) para las leyes reales puras con o sin piso cero. Para el paso a OSBD se aplica [61, (1)] en toda la ventana y se usa la cota de densidad de [63, (1)] contra los **dos** perfiles originales, con la misma traslación de umbrales de [75, §4]. El costo en (1) es $O_A(\log(2+\ell)/s_m)+O_A(\ell^{-A})=O(\ell^{-\gamma})$. Se pueden usar los centros de medias del plano para OSBD o visitas como en [75, §5]. La transferencia es simultánea para los perfiles de reinicio. La uniformidad en los datos de prueba en (1) es una cota sobre las leyes comparadas para cada par de datos.
