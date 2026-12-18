# 113 · Núcleos de BD y del paisaje dirigido

15 de diciembre de 2026, versión 1. Se verifican propiedades comunes de cualquier límite de BD y del paisaje de Dauvergne, Ortmann y Virág. Se usan 001 v2 §1, 088 v1 §§1 y 6, 089 v1 §§1–2, 091 v1 §§1–6 y 112 v1 §§1–5. Se desarrolla revisiones/comparacion_paisaje.md v1 §§1–2, 8 y 10, con antecedente en los capítulos 70 y 73–75 de ../avances/auditoria_kpz/prueba/. El diseño de los tubos distingue los saltos bilaterales de la última pasada browniana. El resultado de esta nota todavía no identifica la ley.

## 1. Propiedades a verificar

En $\mathcal D=\{(x,s;y,t)\in\mathbb R^4:s<t\}$ consideramos un campo real continuo $P$, estacionario por traslación temporal común y por traslación espacial común. Sus restricciones a intervalos temporales deterministas de interiores disjuntos son conjuntamente independientes. Se pide casi seguramente para todos los parámetros
$$
        P(x,s;y,t)=\max_z\{P(x,s;z,u)+P(z,u;y,t)\},
                         \qquad s<u<t.
 \tag{827}
$$
Sea $P_d=P(\cdot,0;\cdot,d)$ y, para $d>0$, sea $C$ el núcleo en unidades de la duración,
$$
 C(x;y)=d^{-1/3}P_d(d^{2/3}x;d^{2/3}y),\qquad
 C h(y)=\sup_x\{h(x)+C(x;y)\}.
$$
Usaremos el mismo convenio de acción con cualquier núcleo. Para un perfil finito sea $X_h=Ch-h$. Escribimos $\beta$ para un browniano bilateral de varianza dos por unidad, anclado en cero e independiente de los núcleos, y $X=X_\beta$. Verificaremos las siguientes tres condiciones.

**Parábola.** En todo cuadrado $I\times J$ de lados de longitud uno, para todo $p\ge1$ fijo,
$$
       \left\|\sup_{I\times J}|C(x;y)+(x-y)^2|\right\|_p\le C_p,
 \tag{828}
$$
con constante independiente de la posición y de $d$.

**Equilibrio y flujo.** Para $g_u(x)=\beta(x)+2ux$ y $u\in\mathbb R$,
$$
           (Cg_u)^\circ\ \stackrel{\rm ley}=\ g_u,\qquad
                    \mathbb E X_{g_u}(0)=u^2 .
 \tag{829}
$$
El círculo resta el valor en cero.

**Dependencia espacial.** Para cada $0<d\le1$, toda lista finita de centros $y$ y $D\ge1$, existe una familia $\xi_y$ acoplada con el núcleo, el conjunto independiente de $\beta$. Para grupos de centros a distancias entre grupos mayores que $2D$ las respectivas familias de $\xi$ son conjuntamente independientes. Con $\xi_y$ y los incrementos de $\beta$ en $[y-D,y+D]$ se puede calcular una variable $\widehat X(y)\in[-D,D]$ tal que
$$
           \mathbb P\{\widehat X(y)\ne X(y)\}\le C_p D^{-p}
                           \qquad(p\ge1).
 \tag{830}
$$
El error es por centro, uniforme en $d,D$ y la lista. La igualdad requerida es exacta en el acoplamiento salvo el error de probabilidad. Se puede elegir un acoplamiento distinto para cada lista y para cada $D$.

## 2. Recorte con parábola

Llamamos rápido en $L\ge1$ a un error de módulo a lo sumo $C_p L^{-p}$ para todo $p$ fijo. Sea $V\ge1$ un control con todas las normas fijas uniformemente acotadas, que puede cambiar al aplicar las estimaciones. De (828) sigue para cada ancla determinista $(x_*,y_*)$
$$
       |C(x;y)+(x-y)^2|
             \le V(1+|x-x_*|+|y-y_*|)^{1/4}
                      \quad (x,y\in\mathbb R).
 \tag{831}
$$
Se suman sobre los cuadrados unitarios de la malla anclada ahí los momentos de orden $p>8$ de los supremos divididos por el peso. En unidades originales, para $0<t\le T_0$ fijo y con ancla cero,
$$
 \begin{aligned}
  |P_t(x;y)+(x-y)^2/t|
    &\le V t^{1/3}\big(1+(|x|+|y|)/t^{2/3}\big)^{1/4}\\
    &\le C_{T_0} V(1+|x|+|y|)^{1/4}.
 \end{aligned}
$$
Las normas son uniformes en cada tiempo determinista. Los núcleos y sus traspuestos actúan continuamente en la variable de salida sobre perfiles continuos de crecimiento a lo sumo lineal, pues basta un compacto de orígenes para cada compacto de destinos.

Si $h=\beta+l$ con $l$ determinista de Lipschitz $\le K$, en (831) se usa el ancla $(y,y)$. La oferta en $x$ menos $h(y)$ está acotada por
$$
            -|x-y|^2+K|x-y|+V(1+|x-y|)^{3/4}
$$
por el máximo browniano en anillos diádicos en torno a $y$. En $x=y$ hay piso $-V$. Los radios de todos los ganadores y el módulo de $X_h(y)$ tienen todos los momentos uniformes en $y,d$ con constantes según $K$. Si se restringe el máximo a $|x-y|\le L$ y se trunca el resultado de la corriente a $[-L,L]$, se mantiene su valor con error de probabilidad rápido en $L$ y error rápido en cada norma fija. Este recorte por sí solo todavía usa todo el núcleo.

## 3. Campo de BD en unidades adaptadas

Con el precio $q$, dirección $c$, unidades $B,R$ y coeficiente $\chi$ de (817), sean
$$
 b=(\chi/2)^{1/3},\qquad a=b^2,\qquad D_T=aB,\qquad L_T=bR .
$$
Definimos la lectura a partir de la semilla de BD clásico, sin piso en inaccesibilidad,
$$
 \begin{aligned}
 i&=\lfloor cTs+L_T x\rfloor,\qquad
 j=\lfloor cTt+L_T y\rfloor,\\
 A_T(x,s;y,t)&=
       \frac{H_{Ts,Tt}(i,j)+q(j-i)-T(t-s)v(q)}{D_T}.
 \end{aligned}
 \tag{832}
$$
El Poisson de cada fila se extiende a tiempos reales. Se interpola con el piso sólo en $H$ como en 091 §5, cambiando las unidades por $a,b$. Por (657) el cambio del redondeo es despreciable y el error uniforme de la interpolación tiende a cero en probabilidad en cada compacto de $\mathcal D$, con acceso simultáneo en él salvo fallo de probabilidad tendiente a cero. Hay ajuste para convergencia uniforme local y todo límite $A$ satisface las propiedades hasta (827) por 091 §§5–6. Para la independencia se usan antes de interpolar las lecturas crudas de listas en los intervalos dados y luego continuidad.

Para verificar (828) y (829), fijemos $d>0$ y consideremos $S=dT$, con el mismo precio. Se tiene por (818)
$$
        B_S/B\to d^{1/3},\qquad
        Q_S(z)=d(B/B_S)Q_T(zB/B_S)\longrightarrow z^2/4
                               \quad\text{en } C^1_{\rm loc}.
$$
La ecuación (817) se conserva por este cambio de escala, pues los cocientes convergen y $W_\chi$ es browniano. En las unidades $aB_S,bR_S$ con $R_S=B_S^2$ la sección de duración $S$ converge pues al núcleo $C$ asociado a $A$ en duración $d$. Su ley puede de momento depender de $d$. En las unidades sin $a,b$ se aplica (819) en esa duración normalizada uno, con deriva $2ua/b$. Las identidades $\chi b/a^2=2$ y $a/b^2=1$ dan (829).

En el cuadrado $x=x_*+x_0$, $y=y_*+y_0$, $x_0,y_0\in[0,1]$, tomamos $m=y_*-x_*$ y $z=2bm$. Cambiamos a $\widehat q=q+z/B_S$ en el premio de esa sección. Para sus filas $i=\lfloor bR_S x\rfloor$, $j=\lfloor cS+bR_S y\rfloor$,
$$
 \begin{aligned}
 \frac{j-i-Sv'(\widehat q)}{R_S}
   &= b(m+y_0-x_0)-Q_S'(z)+o(1)
                  = b(y_0-x_0)+o(1),\\
 \frac{S[v(\widehat q)-v(q)]-(\widehat q-q)(j-i)}{aB_S}
   &=a^{-1}\big[Q_S(z)-zb(m+y_0-x_0)\big]+o(1)\\
   &=-m^2-2m(y_0-x_0)+o(1).
 \end{aligned}
 \tag{833}
$$
Se tiene $B_S(\widehat q)/B_S\to1$ por (818). El cambio de centro más $(x-y)^2$ deja $(y_0-x_0)^2+o(1)$. Para el centro $\widehat q$ se ha quedado en un compacto de desviaciones con radio final independiente de $m,d$. El premio normalizado en un vértice con piso tiene todas las normas uniformes por (622) y su oscilación en el cuadrado también por (625). En efecto en mallas diádicas hasta la fila individual la norma de orden $p>4$ del máximo de las diferencias entre vecinos al nivel $k$ se acota por $C_p 2^{(2/p-1/2)k}$, sumable. Por acceso y paso de momentos truncados se obtiene (828). Los umbrales físicos se toman para cada cuadrado y $d$ fijos. Las constantes de la estimación ya en el límite son uniformes.

## 4. El paisaje dirigido como referencia

Tomamos como segunda ley $\mathcal L$ el paisaje dirigido de [Dauvergne, Ortmann y Virág, *The directed landscape*, versión 7, definición 10.1, lema 10.2 y teorema 10.9](https://arxiv.org/pdf/1812.00309v7#page=53). Usamos la existencia, continuidad, simetrías, independencia en tiempos disjuntos y composición simultánea de esos resultados. La independencia de las restricciones completas se obtiene, para una lista finita de lecturas, componiendo sobre la partición por todos los tiempos de la lista, con supremos racionales por continuidad. Para bordes compartidos se puede aproximar desde el interior y para campos usar redes numerables. El núcleo $C$ tiene la ley de $\mathcal L_1$ por escala. Por traslación y cizalla $C(x;y)+(x-y)^2$ es estacionario en las dos variables con traslaciones independientes.

Por la [proposición 10.6 de la misma fuente](https://arxiv.org/pdf/1812.00309v7#page=58), en $[-m,m]^4\cap\mathcal D$, $m\ge2$, hay un control $V_m$ tal que
$$
 \begin{aligned}
 \left|\mathcal L(x,s;y,t)+\frac{(x-y)^2}{t-s}\right|
        &\le V_m(t-s)^{1/3}\log^{4/3}\frac{4m}{t-s},\\
                 \mathbb P(V_m>l)&\le C m^{12}e^{-a_0l^{3/2}}.
 \end{aligned}
 \tag{834}
$$
Aplicada en una caja fija a duración uno, con las simetrías da (828).

Tomamos el horizonte estacionario independiente de la losa de [Busani, Seppäläinen y Sorensen, *The stationary horizon and semi-infinite geodesics in the directed landscape*, versión 8, §§2.3–2.4 y teorema 2.1](https://arxiv.org/pdf/2203.13242v8#page=7). Su componente de índice $u$ es un browniano bilateral de varianza dos por unidad y deriva $2u$. Por la invariancia de ese teorema se obtiene la primera igualdad de (829). Para la segunda ponemos $m_t(u)=\mathbb E(\mathcal L_t g_u)(0)$. Es aditiva en $t$ por (827), invariancia de los incrementos e independencia temporal. Para estimarla escribimos $x=ut+t^{2/3}z$ en el máximo. Se tiene $2ux-x^2/t=u^2t-t^{1/3}z^2$. Tras restar $\beta(ut)$, de media cero, el incremento browniano dividido por $t^{1/3}$ es browniano en $z$. La envolvente (831) con ancla $(ut^{1/3},0)$, el piso en $z=0$ y el mismo recorte de §2 dan $|m_t(u)-u^2t|\le C t^{1/3}$. En múltiplos enteros de $t$ la aditividad da $m_t(u)=u^2t$. Basta $t=1$ por escala. La prueba no necesita independencia de los incrementos respecto del nivel de salida.

## 5. Acoplamiento por tubos

Para (830) basta construir, para la lista entera, copias $C^{[y]}$ con la ley marginal de $C$ y con independencia entre grupos distantes como en §1, de modo que
$$
       C^{[y]}(x;y)=C(x;y)
                    \quad\text{para todo } |x-y|\le D^{1/3}
 \tag{835}
$$
con error de probabilidad rápido en $D$ por destino. Se toma el conjunto independiente de $\beta$ y se usa como $\xi_y$ la sección de la copia. La corriente calculada con esa sección en la ventana de (835) y truncada a $[-D,D]$ cumple (830) por §2 en el original. Para $D$ acotado podemos usar variables constantes ajustando las cotas.

En ambos modelos construiremos las copias antes del límite. Se registra el original y las copias sobre una red numerable de parejas que contenga para cada destino una red densa de su intervalo de origen. Donde falte acceso en la aproximación se da un valor finito auxiliar común. El ajuste conjunto de los registros se deduce de sus marginales en este producto numerable y se extrae una subsucesión. Las leyes marginales determinan extensiones continuas casi seguras en el límite, y se conservan las independencias de grupos por convergencia de productos. La igualdad en la red de una ventana es una condición cerrada, así que una probabilidad de igualdad con límite superior $\ge1-e$ da (835) con probabilidad $\ge1-e$ por Portmanteau y continuidad. El acoplamiento puede adjuntarse al campo completo por desintegración respecto del núcleo. La ley de las sucesiones de valores y sus extensiones se trabaja en espacios borelianos estándar.

**Relojes de BD.** En la duración $S=dT$ mantenemos las marcas de
$$
              0<w\le S,\qquad |(i-cw)/(bR_S)-y|\le D
$$
en la copia de $y$ y completamos el exterior con un Poisson privado independiente para cada destino. Los grupos a distancias mayores que $2D$ emplean restricciones disjuntas del ruido original y ruidos privados independientes. Para el premio desde $|x-y|\le D^{1/3}$ hasta $y$, toda ruta que sale del tubo tiene diámetro en unidades de 091 al menos $bD-O(1/R_S)$. Por (655), con el eje trasladado al destino, su premio dividido por $aB_S$ es a lo sumo $CV-kD$ con $k>0$. La probabilidad de alguna salida con premio en esas unidades $\ge-kD/2$ es rápida en $D$.

En el límite (831) anclada en $(y,y)$ da un mínimo sobre la ventana de al menos $-D^{2/3}-V(1+D^{1/3})^{1/4}$. El fallo de un piso $-kD/3$ es rápido. Por aproximación uniforme, acceso y Portmanteau con margen, el fallo de un piso $-kD/2$ para el mínimo crudo tiene esa misma cota en límite superior. Esto se aplica al original y a la copia. En éxito las rutas que maximizan en ambos se quedan dentro, contando las dos caras de los saltos. Toda lista interior es realizable con el mismo premio en el otro ambiente pues sólo usa las marcas guardadas, incluso en retornos. Por tanto valen las igualdades necesarias en la red. La ventana de orígenes se ha elegido con pérdida parabólica $o(D)$ para compararla con el descuento lineal de las excursiones.

**Última pasada browniana.** Por escala basta construir las copias en duración uno para $\mathcal L$. Usamos el [teorema 1.5 de Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309v7#page=7). El ambiente consta de brownianos bilaterales estándar independientes por fila. Un camino va a la derecha por filas de índice no creciente, suma los incrementos horizontales y puede recorrer a coste cero las filas intermedias de un salto vertical. El punto $(x,s)$ corresponde a la abscisa $s+2xn^{-1/3}$ en la fila $-\lfloor ns\rfloor$. Denotamos por $P_n(x,s;y,t)$ el premio óptimo menos $2(t-s)\sqrt n+2(y-x)n^{1/6}$, multiplicada la diferencia por $n^{1/6}$. En un acoplamiento estos campos convergen uniformemente sobre cada compacto de $\mathcal D$ en probabilidad a $\mathcal L$.

En un punto de abscisa $w$ y fila $i$ ponemos $u=-i/n$, $z=(i+nw)/(2n^{2/3})$. La pareja $(z,u)$ devuelve exactamente el punto. Al bajar una fila $z$ cambia en módulo $1/(2n^{2/3})$. Si un óptimo con $|x-y|\le D/4$ desde $(x,0)$ a $(y,1)$ sale de $|z-y|\le D$, pasa por $D\le|z-y|\le D+1$, $0\le u\le1$. Lo prolongamos con dos óptimos, desde $(x,-1)$ y hasta $(y,2)$, y cortamos en ese paso. La aditividad de los incrementos aun dentro de una fila y la de los centros dan
$$
 \begin{aligned}
     P_n(x,-1;z,u)+P_n(z,u;y,2)
       &\ge P_n(x,-1;x,0)+P_n(x,0;y,1)\\
       &\quad+P_n(y,1;y,2).
 \end{aligned}
 \tag{836}
$$
El supremo de la diferencia izquierda menos derecha sobre estas consultas sólo usa compactos de duración entre uno y dos. En el límite la pérdida de parábola es al menos
$$
        \tfrac12\big[(z-x)^2+(z-y)^2\big]-(x-y)^2
                       \ge 23 D^2/32.
$$
Tras una traslación que envía $y$ a cero, la cota (834) con $m=D+2$ para los cinco residuos da probabilidad rápida de que ese supremo límite sea no negativo. Por convergencia en compactos, para $D,y$ fijos el límite superior de la probabilidad de salida tiene la misma cota. No se ha evaluado el campo en el borde de duración cero.

En la copia para $y$ guardamos en cada fila $0,-1,\ldots,-n$ los incrementos en el intervalo determinista $|z-y|\le D$ y completamos con incrementos privados independientes en el complemento y con filas privadas en las demás filas. Se reconstruyen las funciones anclándolas en cero. Guardar incrementos permite independizar grupos de destinos separados, pues los intervalos guardados de cada fila son disjuntos entre grupos. Se aplica (836) marginalmente a cada copia y al original con las prolongaciones en las respectivas filas completas. En éxito los máximos se realizan dentro del tubo común y coinciden. Para $D$ grande $D^{1/3}\le D/4$, con lo que se obtiene (835). Esto completa la verificación de (827)–(830) en ambos casos.

