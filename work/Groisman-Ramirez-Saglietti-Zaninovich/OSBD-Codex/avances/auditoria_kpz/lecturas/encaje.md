# Segunda lectura independiente del encaje, los umbrales y la extinción

14 de diciembre de 2026, Santiago. Dictamen de la lectura adversarial de los textos originales, sin consultar otros informes. Doy por válidos los insumos de 01 a 06. La ley es la ordinaria de equilibrio, realizada en el pasado de los mismos relojes, con la excepción de las inserciones que se especifican. Las constantes son uniformes al variar determinísticamente $r$ en un compacto de $I$, con las ampliaciones interiores necesarias.

**Fallo.** Verifico (Desde-recta), (Dos-horizontes), (Encaje), (Local), (Laterales), (Gradiente), (Testigo), (Origen) y (Banda) de 07. Verifico (BalanceUmbral) de III.71 §1 para ambos desempates y la deducción de III.65 §4. De (Gradiente) y el balance para vecinos se sigue
$$
 \lambda_1(t)\le C(1+t)^{-1/3},\qquad
 \mathbb E M(t)\le C(1+t)^{-1/4}.
$$
El segundo paso admite una prueba sin corte logarítmico ni pérdida en el exponente indicado. Ninguna de estas deducciones requiere (CU), momentos espaciales de bloques ni el refuerzo de III.71 §2. La lectura no se extiende a ese refuerzo.

## Textos fijados

Las referencias a líneas corresponden a estos SHA-256. Las horas de modificación llevan el huso local $-03$ en diciembre de 2026. Los números 01 a 07 remiten a `avances/auditoria_kpz/prueba/` y los otros textos a `avances/objetivo_2/forma/`.

| Archivo | Día y hora | SHA-256 |
|---|---|---|
| 01_modelo.md | 14 18:43:33 | 93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9 |
| 02_apoyo.md | 14 18:35:39 | 17a5597754487839154366b695384d7c5163c20d041ed35a1bdf6c6d89bf6914 |
| 03_equilibrio.md | 14 18:43:54 | cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03 |
| 05_semilla.md | 14 18:47:41 | 97d1f8a88caf421aafc15850ac41c9ca46c32a2cab6ce8fa75eec44d342df11c |
| 06_velocidad.md | 14 18:54:04 | 854da77aad4e8c0db2a4fd0667c81f957ff320fa7e63e6fe49118dcb74d82012 |
| 07_encaje.md | 14 18:56:41 | 2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854 |
| umbral.md | 13 22:26:07 | acd0cdc4acf2cd1b6eeaf4fd78b6b690fe0bc5b8cf3af665db770a96591a1ebf |
| densidad.md | 13 21:51:06 | ecdaedf2562a14000b33e0d1a9a1253470ae46a12dee2161b6487cfbec7e9124 |

## 1. Rectas reales y límite en el acoplamiento común

En 07, líneas 3–20, tomo $n\ge0$ entero fijo. El estado real no exige una construcción de equilibrio adicional. En toda ventana finita de coordenadas y tiempos acotados, el cono de 01, líneas 7–22, permite fijar casi seguramente un intervalo inicial finito suficiente, independiente de los valores iniciales. Allí la evolución depende continuamente de ellos y el semigrupo conjunto es Feller.

Denoto por $X$ la evolución desde el gradiente constante $r$ y por $\xi$ la de $\mu_r$ con futuro común. A tiempo finito, $J_i(t)$ de la primera tiene la ley de $W_t(r)$, integrable por (Palabras). Conservación y traslación dan $\mathbb E X_i(t)=r$. Compensar el flujo da para la ley conjunta promediada $\nu_T$
$$
 \nu_T\mathcal C_c(X_0)
 =T^{-1}\mathbb E W_T(r)-cr\longrightarrow v(r)-cr=G(c).
$$
La coercividad da ajuste coordenada a coordenada y en el producto numerable. La otra marginal es fija. Todo límite del promedio es invariante por evolución común, por Feller y desplazamiento de la ventana de promedio. En un límite $\nu$, Fatou da $\nu\mathcal C_c(X_0)\le G(c)$. La desigualdad inversa de 03, líneas 12–18, usa sólo integrabilidad y el máximo con entrada media, aplicable sobre los reales. La igualdad implica integrabilidad uniforme a lo largo de la subsucesión convergente. En efecto convergen las medias y las truncaciones continuas del costo, y $|x|\le(\mathcal C_c(x)-1)/\min(c,1-c)$. Esto cierra la posible fuga de media.

La densidad de Birkhoff se preserva a tiempo fijo, pues $J_{\pm n}(t)/n\to0$ por traslación y suma de colas del primer momento. Al desintegrar según esa densidad la invariancia vale simultáneamente para un sistema numerable de cilindros con extremos racionales y tiempos racionales, y se extiende por continuidad por derecha usando tests continuos acotados. Cada componente tiene costo al menos $G(c)$, luego igualdad casi segura. La unicidad de 02, línea 101, fuerza densidad $r$. La segunda marginal ya tiene esa densidad.

Por 03, líneas 20–26, en el límite estacionario la pérdida por cancelación tiene esperanza cero, también al sumar sobre las marcas reales de una banda y un tiempo finitos por compensación. Si hubiera discrepancias opuestas en $i<j$ con probabilidad positiva, bastaría restringir ambas muestras a módulo $\le B$ en $[i,j]$ con $B$ entero grande. Prescribir en orden $B+1$ marcas en $i-1$, después $B+1$ en $i$, y así hasta $j-1$, sin otras en $[i-2,j]$, tiene probabilidad positiva. Cada fila de $i$ a $j-1$ está estrictamente positiva en ambas copias justo antes de su primer envío. A falta de cancelación previa, ese envío transmite íntegra la discrepancia llegada y conserva su signo. El primer envío de $j-1$ fuerza la cancelación. Así hay orden global casi seguro, con orientación posiblemente aleatoria. La densidad espacial de $|X-\xi|$ es entonces cero y Birkhoff da diagonalidad.

Por integrabilidad uniforme en cada subsucesión convergente, la media temporal de $a(t)=\mathbb E|X_0(t)-\xi_0(t)|$ tiende a cero. La identidad de cancelación se aplica también a la evolución sin promediar, con flujos integrables en intervalos acotados, y da $a(t)\downarrow0$. Al trasladar a $[-s,0]$ se obtiene $\mathbb E|Y_s^r(n)-S_n|\le n a(s)$ en los relojes del equilibrio por 03, línea 28. Para dos precios, el orden y las medias dan la distancia $n|z-z'|$ tanto para rectas como para equilibrios. La función de $r$ del error en primera norma es $2n$-Lipschitz para todo $s$. Esto acredita la red finita y el uso de precios convergentes con horizontes divergentes. El límite mantiene $n$ fijo, sin tasa.

## 2. Localización y exponentes del encaje

En 07, líneas 25–42, (Separar) se obtiene invirtiendo 06, líneas 3–9 y 198–204. Sea $W_a^y(z)$ el máximo con precio para desplazamientos hacia $y$ en una losa de duración $a$. En un óptimo largo de desplazamiento final $m$ en la losa común, la contribución en esa losa es exactamente $W_S^y(z)-W_{S-s}^{y-m}(z)$, con el segundo término en la losa previa. La corrección por la altura de la recta está incluida en el precio del desplazamiento. Basta el cono de la losa final para imponer $m\le3s$ salvo costo exponencial. Las filas del segundo término se ensayan todas, sin condicionar en la fila elegida. Para $S-s<1$ se domina el máximo por $(1+|z|)M_1$ de (Palabras), con un error determinista acotado al centrar.

La comparación al precio $R(v'(z_1)+l/4)$ da el primer límite de desplazamiento con $3\epsilon\le l(z'-z_1)/12$. La comparación inferior usa la otra secante y la misma $\epsilon$ reducida según (Separar). En 01, líneas 93–99, el exponente mínimo entre los ensayos es al menos $d\epsilon^2s^2/S$ porque $s\le S$, $\epsilon\le1$ y los precios están acotados. Se pagan $O(1+s)$ filas y prefactor $O(1+S)$ por ensayo. Si $a,b$ son las filas de corte correspondientes a los destinos $0,n$, entonces $a-b\ge sl/3-n>0$. El intercambio de colas da $h^1_n+h^2_0\ge h^1_0+h^2_n$, con los superiores indicando las entradas, para ambas asignaciones de horizontes.

En 07, líneas 46–78, pongo $q_k=(3/2)^k$. Con $P\ge4$, $P^{q_k-1}\ge2^k$ por $q_k-1\ge k/2$, luego $T_k l_k/4\ge T\delta/8$. La elección uniforme de $C_0$ absorbe $C\log^2(C/l_k)$ en $q_k\log P/12$. La cuenta exacta es
$$
 \frac{T_k^2}{T_{k+1}}P^{-q_k/12}
 = T P^{5q_k/12-1}
 = (T/P)^{7/12}T_k^{5/12}.
$$
Además $T_{k+1}/T_k^{3/2}=(P/T)^{1/2}$. Los prefactores polinómicos se absorben uniformemente. Un ensayo medible dentro del recinto retrocede desde ambos destinos hasta $T_{k+1}$ y declara fallo si alcanza el borde izquierdo. Esto se detecta con las marcas interiores y cuesta $Ce^{-dT_{k+1}}$ por el alcance. En otro caso compara directamente las rectas a los dos horizontes. Los dos signos usan cadenas en sentidos opuestos que convergen por una subsucesión común casi segura al mismo $S_n$. Para esta extracción se fijan primero $T,\delta,n,r$. El nulo puede depender de esos datos.

En 07, líneas 82–98, para $\delta$ fijo la suma de los costos locales es $\le C_\delta e^{-d_\delta T}$, usando la primera cota de (Local). A $T=C_\delta(1+n+x)$ los dos máximos afines de cada recta a tolerancia $x/2$ cuestan el exponente $d_\delta\min(x^2/n,x)$ y el prefactor se absorbe si $x>n$. Para $n=1$, $x\ge1$, $R=T_{k+1}$ cumple $R/x\asymp_\delta (T_k/T)^{3/2}$, y $5/12\ge(3/2)(2/9)$. La suma ponderada de (Testigo) converge por agrupación diádica ya que $R\gtrsim x$ y las razones de duraciones son al menos dos. A una marca real el ensayo debe excluir la marca consultada. La identidad de 01, líneas 113–119, permite integrar los nulos de cada consulta determinista en el pasado estricto.

## 3. Orígenes y banda para todas las trayectorias próximas

En 07, líneas 103–124, se descarta $m>3u$ por el cono. A ambos lados se obtiene
$$
 h_{-m}(-u)-h_{-m_0}(-u)\le z(m-m_0)+u^{3/4}.
$$
Para $m<m_0$ se aplica la mitad inferior del encaje al incremento opuesto. El horizonte $40u/\delta$ satisface $|m-m_0|\le4u$ y supera $P$ al aumentar $C_2$. Los exponentes son al menos $d\delta\sqrt u$ para (Afín) y $du^{5/12}$ para (Local). Como $\log(1/\delta)\le C_2^{-1/2}\sqrt{\log u}$, la unión sobre $O(u)$ filas con sus prefactores sigue costando $\le C e^{-du^{1/3}}$.

Con $a=c\pm\delta$, $b=c\pm3\delta/2$, $z=R(a)$ y $z'=R(b)$, el premio total por encima de la entrada en $-m_0$ es a lo sumo
$$
 uG(a)+(z'-z)(bu-m)+O(u^{3/4}).
$$
En ambas colas el producto es $\le-\delta u|z'-z|/2$. Por (Separar), aumentando $C_2$, su módulo supera $u^{7/8}$. El competidor en $-m_0$ dispone de $H\ge uG(a)-O(u^{3/4})$ por 05, líneas 3–10, que incluye el fallo de acceso. Queda excluida hasta la pérdida $u^{3/4}$.

En 07, línea 126, elegir $C_2d_0^2<1/2$ deja el umbral por debajo de $\sqrt T$ a $T$ grande. Para $u\ge\delta T\ge\sqrt T$, $u^{3/4}\ge T^{3/8}$. Al optimizar el prefijo hasta la misma fila en el corte sólo se reduce la pérdida del camino completo. Por ello (Origen) en los enteros indicados y en $T$ controla simultáneamente todos los caminos de la clase. Entre cortes la monotonía de fila añade a lo sumo una unidad a la tolerancia común $2\delta T$, y desde el primer entero hasta el destino el costo es $O(\delta T)$. Como $(\delta T)^{1/3}/T^{1/4}\to\infty$, la unión de los fallos da la excepción anunciada. La simultaneidad es en trayectorias y cortes del destino y horizonte fijados.

## 4. Proyección del umbral entero

En III.71, líneas 18–41, la entrada vuelve a ser el equilibrio **entero**, aun para precio real. Para el salto de nivel $\ell$ proyectamos $B_\ell=\mathbf1_{\{Z>\ell\}}$ sobre las marcas reveladas desde cero hacia atrás. La versión continua a derecha incluye la marca de corte, mientras la lista antes del salto usa el intervalo abierto en el corte. A tiempos deterministas la entrada anclada independiente tiene ley $\mu_r$. Por estacionariedad la misma función de las listas da la proyección en todos esos tiempos. Revelar una marca de $i$ equivale a aplicar al principio la actualización de $h_i$ en el promedio de la entrada. Un cambio de ancla no afecta $Z$.

Una comprobación directa de la energía evita una hipótesis de representación de martingalas. Hasta antigüedad $L$ la proyección es escalonada con saltos potenciales $g_{i\ell}$ de módulo a lo sumo uno. El número de marcas activas tiene media finita por (Inserción), pues el soporte previsible tiene tamaño medio $\le2(1+s)$ a antigüedad $s$. En particiones deterministas de $[u,L]$ la suma esperada de cuadrados de incrementos es la diferencia de segundos momentos por ortogonalidad. Al refinar, la suma converge a la de cuadrados de saltos, dominada por el número de marcas activas. Aplicar (Inserción) en tiempo inverso y luego $L\uparrow\infty$ da (EnergiaUmbral), por la cota de la varianza residual en $u$. No se necesita que esa varianza tenga una tasa de decaimiento.

Si $i<j$ y $Q_i,P_j$ son finitos, el cruce garantiza también $P_i,Q_j$ finitos y $P_i+Q_j\ge Q_i+P_j$. Esto prueba el orden de $d_i$ incluso con accesos parciales. Si $d_i>\ell$, toda mejora de $G$ mediante $i$ ofrece a $F$ una opción superior al nuevo $G+\ell$, luego el indicador sólo puede aumentar. Con $d_i\le\ell$ sólo puede disminuir. Cuando $k=I_0<b=I_m$ se tienen los siguientes dos casos.

* Para mínimos, $k$ no maximiza $G$, de modo que $d_k>Z=\ell\ge d_b$. Insertar en $k$ aumenta $F$ al menos en uno y activa el indicador.
* Para máximos, $b$ no maximiza $F$, de modo que $d_k\ge Z>\ell=Z-1\ge d_b$ por integralidad. Insertar en $b$ aumenta $G$ al menos en uno y apaga el indicador.

Si $0<b-k\le R$, la última fila del lado $d_i>\ell$ está en $[k,b-1]$, la primera del lado $d_i\le\ell$ en $[k+1,b]$. Así la fila elegida está en un intervalo de $R$ enteros determinado por los relojes y $\ell$. Los huecos en el soporte no aumentan ese número. El signo fijo permite sumar $|g_{i\ell}|$ sobre esa lista y Cauchy–Schwarz da $\sqrt{R E_\ell(s)}$. La regla extrema es consistente entre cortes porque al propagar etiquetas de origen ordenadas cada empate selecciona el extremo correspondiente, preservando el orden. Dos trayectorias reunidas siguen juntas hacia el pasado. Por ello $\lambda_m$ es no creciente, y por traslación e integrabilidad del cono $\mathbb E(I_m-I_0)=m$ sin condicionar. Integrar entre $t/2$ y $t$ y aplicar Cauchy–Schwarz en tiempo da (BalanceUmbral),
$$
 \lambda_m(t)\le m/R+\sqrt{2R/t}\sum_{\ell\in\mathbb Z}\sqrt{R_\ell(t/2)}.
$$

Para $m=1$, (Gradiente) da $R_\ell(u)\le\operatorname{Var}B_\ell\le C e^{-d|\ell|}$, usando el complemento para $\ell<0$. Se suman las raíces y se toma $R=\lceil t^{1/3}\rceil$ a $t\ge1$. Resulta la cota anunciada de $\lambda_1$.

## 5. De la supervivencia de un origen a la extinción media

En III.65, líneas 5–13 y 97–104, escribo $u=t-1$ para $t\ge3$. Sea $B_k$ el evento de que algún destino de tiempo $u$ tenga antepasado mínimo $k$ en cero. El conjunto de tales destinos es un intervalo finito si no es vacío, por orden y alcance hacia adelante. Contar su extremo derecho y trasladar da
$$
 \mathbb P(B_0)=\sum_y\mathbb P(I_y=0<I_{y+1})
 =\sum_y\mathbb P(I_0=-y<I_1)=\lambda_1(u).
$$
Para cada marca real $\xi$ de la fila cero en $[-1,0]$ sea $L_\xi$ la máxima pérdida en tiempo $u$ al retirarla. La diferencia máxima es no creciente por contracción del máximo. Por (Inserción) y traslación temporal,
$$
 \mathbb E M(t)\le\int_{-1}^0\mathbb E M(u-s)\,ds
 =\mathbb E\sum_\xi L_\xi .
$$
La comparación usa el mismo estado anterior a la marca. Si $L_\xi>0$, algún destino pierde altura y todos sus óptimos originales desde $-1$ cobran la marca. El de desempate mínimo atraviesa en cero una fila $k\in[0,D]$, donde $D$ es el alcance hacia adelante desde $(0,-1)$ hasta cero. Por consistencia vale $B_k$ en la configuración ordinaria. En particular, con $A=\sum_\xi f(\eta_0(\xi-))$,
$$
 \sum_\xi L_\xi\le A\sum_{k\ge0}\mathbf1_{\{D\ge k\}}\mathbf1_{B_k}.
$$
Para $N$ el número de marcas de la unidad, $A^q\le N^{q-1}\sum_\xi f(\eta_0(\xi-))^q$. Mecke y Cauchy–Schwarz acotan su media por $\| (1+N)^{q-1}\|_2\,\|f(\eta_0)^q\|_2$, finita uniformemente por (Gradiente). Usar Hölder con exponentes $8,8,4/3$ da directamente
$$
 \mathbb E M(t)\le \|A\|_8\,\lambda_1(u)^{3/4}
       \sum_{k\ge0}\mathbb P\{\operatorname{Pois}(1)\ge k\}^{1/8}
 \le C(1+t)^{-1/4}.
$$
La suma converge por la cola factorial. No se condicionó el evento de supervivencia en el cono ni en las amplitudes. Para tiempos menores basta la media de la amplitud inicial. Más generalmente, con exponentes $2/\epsilon,2/\epsilon,1/(1-\epsilon)$ se obtiene $C_\epsilon\lambda_1(t-1)^{1-\epsilon}$ para cada $0<\epsilon<1$. Esto verifica también el paso original de III.65 con su exponente anterior si se parte de la cota allí usada.
